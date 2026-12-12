import 'dart:async';
import 'dart:io';
import 'dart:math';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:home_widget/home_widget.dart';
import 'package:just_audio/just_audio.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/song.dart';
import 'audio_handler.dart';
import 'download_service.dart';
import 'history_service.dart';
import 'recently_played_service.dart';

const _shuffleKey = 'shuffle_mode';
const _shuffleContinueAllKey = 'shuffle_continue_all';
const _crossfadeEnabledKey = 'crossfade_enabled';
const _crossfadeSecondsKey = 'crossfade_seconds';
const _defaultCrossfadeSeconds = 4;

class PlayerService extends ChangeNotifier {
  final MusicAudioHandler _handler;
  final DownloadService? _downloadService;
  final HistoryService? _historyService;
  final RecentlyPlayedService? _recentlyPlayedService;
  final Future<List<Song>> Function()? _libraryLoader;
  final _rng = Random();
  final _errorController = StreamController<String>.broadcast();

  Song? _currentSong;
  List<Song> _playlist = [];
  int _currentIndex = 0;
  bool _shuffleMode = false;
  bool _lastWidgetPlaying = false;
  DateTime _lastWidgetProgressPush = DateTime.fromMillisecondsSinceEpoch(0);
  DateTime _lastHistoryPush = DateTime.fromMillisecondsSinceEpoch(0);

  // Wachtrij: songs die voor de volgende playlist-song spelen
  final List<Song> _queue = [];

  // Smart shuffle: gevulde zak met indices; huidige song staat altijd achteraan
  final List<int> _shuffleBag = [];

  // Historie van gespeelde playlist-indices, zodat "vorige" in shuffle-mode
  // echt teruggaat naar wat er speelde in plaats van een willekeurig nummer.
  final List<int> _history = [];
  static const _maxHistory = 100;

  // Smart shuffle "doorgaan met alle nummers": zodra elk nummer uit de
  // huidige categorie (genre-filter, playlist, ...) gespeeld is, schakelt
  // shuffle automatisch over naar de hele bibliotheek.
  bool shuffleContinueAll = true;
  List<Song>? _library;
  Future<List<Song>>? _libraryLoading;
  // Ids van de categorie waarmee de shuffle begon (null = niet uitgebreid).
  Set<int>? _expandedFrom;

  // Slaaptimer
  Timer? _sleepTimerTicker;
  Duration? _sleepTimerRemaining;

  // Crossfade: fade-out over de laatste [crossfadeSeconds] van een nummer,
  // fade-in over de eerste [crossfadeSeconds] van het volgende. Geen echte
  // overlap (zie player_service.dart's enige AudioPlayer-instantie, die aan
  // de lockscreen-notificatie gekoppeld is).
  Timer? _fadeTicker;
  bool _fadingOut = false;
  bool crossfadeEnabled = false;
  int crossfadeSeconds = _defaultCrossfadeSeconds;

  Song? get currentSong => _currentSong;
  bool get isPlaying => _player.playing;
  bool get shuffleMode => _shuffleMode;
  Duration? get sleepTimerRemaining => _sleepTimerRemaining;
  Stream<Duration> get positionStream => _player.positionStream;
  Stream<Duration?> get durationStream => _player.durationStream;
  Duration get position => _player.position;
  Duration? get duration => _player.duration;
  Stream<String> get errorStream => _errorController.stream;
  List<Song> get queue => List.unmodifiable(_queue);

  /// Volgende songs in playlist na huidige (shuffle-volgorde of sequentieel).
  List<Song> get upcomingInPlaylist {
    if (_playlist.isEmpty) return [];
    if (_shuffleMode) {
      return _shuffleBag.map((i) => _playlist[i]).toList();
    }
    final result = <Song>[];
    for (var i = 1; i < _playlist.length && result.length < 20; i++) {
      final idx = (_currentIndex + i) % _playlist.length;
      result.add(_playlist[idx]);
    }
    return result;
  }

  AudioPlayer get _player => _handler.player;

  PlayerService({
    MusicAudioHandler? handler,
    DownloadService? downloadService,
    HistoryService? historyService,
    RecentlyPlayedService? recentlyPlayedService,
    Future<List<Song>> Function()? libraryLoader,
  })  : _handler = handler ?? MusicAudioHandler(),
        _libraryLoader = libraryLoader,
        _downloadService = downloadService,
        _historyService = historyService,
        _recentlyPlayedService = recentlyPlayedService {
    _handler.onSkipToNext = () => playNext();
    _handler.onSkipToPrevious = () => playPrevious();
    _handler.onSetShuffle = _applyShuffleFromSystem;
    _player.playerStateStream.listen((state) {
      if (state.processingState == ProcessingState.completed) {
        playNext();
      }
      notifyListeners();
      // Update the home-screen widget when play/pause is toggled externally
      // (via widget button, headphones, lock screen) — not just from togglePlayPause().
      if (state.playing != _lastWidgetPlaying) {
        _lastWidgetPlaying = state.playing;
        unawaited(_updateHomeWidget());
      }
    });
    _player.positionStream.listen((position) {
      notifyListeners();
      _maybePushWidgetProgress();
      _maybeSaveHistoryPosition();
      _maybeStartCrossfadeOut(position);
    });
    _loadShuffleMode();
    _loadCrossfadeSettings();
    _loadShuffleContinueAll();
    unawaited(_prepareFallbackArt());
  }

  /// Kopieert het app-logo naar een tijdelijk bestand zodat de lockscreen-
  /// notificatie het kan tonen als een nummer geen eigen artwork heeft.
  Future<void> _prepareFallbackArt() async {
    try {
      final data = await rootBundle.load('assets/logo.png');
      final dir = await getTemporaryDirectory();
      final file = File('${dir.path}/fallback_art.png');
      await file.writeAsBytes(data.buffer.asUint8List(), flush: true);
      _handler.fallbackArtUri = Uri.file(file.path);
    } catch (_) {
      // Geen logo beschikbaar (bijv. in tests) — notificatie valt terug op
      // het standaard witte vlak.
    }
  }

  /// Ververst de widget-progressbar hooguit elke 5 seconden tijdens afspelen.
  void _maybePushWidgetProgress() {
    if (!_player.playing) return;
    final now = DateTime.now();
    if (now.difference(_lastWidgetProgressPush) < const Duration(seconds: 5)) {
      return;
    }
    _lastWidgetProgressPush = now;
    unawaited(_updateHomeWidget());
  }

  /// Persists the resume position for the current song at most every 5s.
  void _maybeSaveHistoryPosition() {
    if (!_player.playing ||
        _currentSong == null ||
        _currentSong!.isLocal ||
        _historyService == null) {
      return;
    }
    final now = DateTime.now();
    if (now.difference(_lastHistoryPush) < const Duration(seconds: 5)) return;
    _lastHistoryPush = now;
    unawaited(_historyService.updatePosition(_currentSong!.id, _player.position));
  }

  Future<void> _loadShuffleMode() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getBool(_shuffleKey);
    if (saved != null && saved != _shuffleMode) {
      _shuffleMode = saved;
      notifyListeners();
    }
  }

  Future<void> _saveShuffleMode() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_shuffleKey, _shuffleMode);
  }

  /// Whether the current shuffle has been widened to the whole library.
  bool get shuffleExpandedToAll => _expandedFrom != null;

  Future<void> _loadShuffleContinueAll() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getBool(_shuffleContinueAllKey);
    if (saved != null && saved != shuffleContinueAll) {
      shuffleContinueAll = saved;
      notifyListeners();
    }
  }

  Future<void> setShuffleContinueAll(bool value) async {
    shuffleContinueAll = value;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_shuffleContinueAllKey, value);
  }

  /// Haalt de volledige (cloud-)bibliotheek één keer op en houdt die vast.
  Future<List<Song>> _ensureLibrary() {
    final cached = _library;
    if (cached != null && cached.isNotEmpty) return Future.value(cached);
    final loader = _libraryLoader;
    if (loader == null) return Future.value(const <Song>[]);
    return _libraryLoading ??= loader()
        .then((songs) => _library = songs)
        .catchError((_) => <Song>[])
        .whenComplete(() => _libraryLoading = null);
  }

  /// Breidt de shuffle uit naar de hele bibliotheek wanneer elk nummer uit de
  /// huidige categorie gespeeld is. Geeft `true` als de zak opnieuw gevuld is.
  Future<bool> _tryExpandToLibrary() async {
    if (!shuffleContinueAll || _expandedFrom != null) return false;
    // Lokale muziek blijft gescheiden van de cloud-bibliotheek.
    if (_playlist.isEmpty || _playlist.any((s) => s.isLocal)) return false;
    final library = await _ensureLibrary();
    final categoryIds = {for (final s in _playlist) s.id};
    final fresh = library.where((s) => !categoryIds.contains(s.id)).toList();
    if (fresh.isEmpty) return false; // categorie was al de hele bibliotheek

    final current = _playlist[_currentIndex];
    final rest = library.where((s) => categoryIds.contains(s.id)).toList();
    _playlist = [...fresh, ...rest];
    // Oude indices kloppen niet meer met de nieuwe playlist.
    _history.clear();
    final idx = _playlist.indexWhere((s) => s.id == current.id);
    _currentIndex = idx >= 0 ? idx : 0;
    _expandedFrom = categoryIds;

    // Eerst alle nog niet gehoorde nummers, pas daarna de categorie opnieuw.
    final freshIdx = List.generate(fresh.length, (i) => i)..shuffle(_rng);
    final restIdx = List.generate(rest.length, (i) => fresh.length + i)
      ..shuffle(_rng);
    if (restIdx.remove(_currentIndex)) restIdx.add(_currentIndex);
    _shuffleBag
      ..clear()
      ..addAll(freshIdx)
      ..addAll(restIdx);
    return true;
  }

  /// Vult de shuffle-zak met alle playlist-indices, huidige index altijd achteraan.
  void _fillShuffleBag() {
    final indices = List.generate(_playlist.length, (i) => i)..shuffle(_rng);
    if (indices.remove(_currentIndex)) indices.add(_currentIndex);
    _shuffleBag.addAll(indices);
  }

  /// Laadt en speelt een nummer af vanuit een externe sync (bijv. livestream).
  Future<void> loadAndPlaySong(Song song) => _loadAndPlay(song);

  /// Laadt en speelt een nummer af zonder playlist-state te wijzigen.
  Future<void> _loadAndPlay(Song song) async {
    _currentSong = song;
    _handler.setMediaItem(song);
    // Lokale nummers blijven gescheiden van de cloud-muziek: ze komen niet
    // in "recent gespeeld" of de luistergeschiedenis (smart playlists).
    if (!song.isLocal) {
      unawaited(_recentlyPlayedService?.recordPlay(song));
    }
    _fadingOut = false;
    _fadeTicker?.cancel();
    notifyListeners();
    if (!song.isLocal) unawaited(_historyService?.recordPlay(song.id));
    try {
      final localPath = song.isLocal
          ? song.audioUrl
          : _downloadService?.getLocalPath(song.id);
      if (song.isLocal) {
        await _player.setFilePath(localPath!);
      } else if (localPath != null && File(localPath).existsSync()) {
        await _player.setFilePath(localPath);
      } else {
        await _player.setUrl(song.audioUrl);
      }
      if (crossfadeEnabled) {
        await _safeSetVolume(0);
        await _player.play();
        _fade(from: 0, to: 1, duration: Duration(seconds: crossfadeSeconds));
      } else {
        await _safeSetVolume(1);
        await _player.play();
      }
    } catch (_) {
      _errorController.add('errorCannotLoad');
    }
    notifyListeners();
    unawaited(_updateHomeWidget());
  }

  /// Volume changes are a non-essential nicety for crossfade — if setVolume
  /// fails (e.g. platform quirk, or not stubbed in a test double) playback
  /// must still start, so failures here are swallowed rather than bubbling
  /// up into the caller's try/catch and skipping play().
  Future<void> _safeSetVolume(double volume) async {
    try {
      await _player.setVolume(volume);
    } catch (_) {}
  }

  /// Speelt een nummer af vanuit de UI (bijv. tik op song card).
  Future<void> playSong(Song song, List<Song> playlist, int index) async {
    if (_currentSong?.id == song.id) {
      await togglePlayPause();
      return;
    }
    _playlist = playlist;
    _currentIndex = index;
    _history.clear();
    _expandedFrom = null;
    if (_shuffleMode) {
      _shuffleBag.clear();
      _fillShuffleBag();
      _shuffleBag.remove(index);
    }
    await _loadAndPlay(song);
  }

  Future<void> togglePlayPause() async {
    if (_player.playing) {
      await _player.pause();
    } else {
      await _player.play();
    }
    notifyListeners();
    unawaited(_updateHomeWidget());
  }

  /// Speelt het volgende nummer: wachtrij eerst, daarna playlist (smart shuffle).
  Future<void> playNext() async {
    if (_queue.isNotEmpty) {
      final next = _queue.removeAt(0);
      notifyListeners();
      await _loadAndPlay(next);
      return;
    }
    if (_playlist.isEmpty) return;

    int nextIdx;
    if (_shuffleMode) {
      _history.add(_currentIndex);
      if (_history.length > _maxHistory) _history.removeAt(0);
      if (_shuffleBag.isEmpty) {
        // Categorie helemaal afgespeeld: door met alle nummers, anders opnieuw.
        if (!await _tryExpandToLibrary()) _fillShuffleBag();
      }
      nextIdx = _shuffleBag.removeAt(0);
      // Laatste nummer van de categorie: bibliotheek alvast ophalen zodat de
      // overgang naar "alle nummers" direct gaat.
      if (_shuffleBag.isEmpty && shuffleContinueAll && _expandedFrom == null) {
        unawaited(_ensureLibrary());
      }
    } else {
      nextIdx = (_currentIndex + 1) % _playlist.length;
    }
    _currentIndex = nextIdx;
    await _loadAndPlay(_playlist[nextIdx]);
  }

  Future<void> playPrevious() async {
    if (_playlist.isEmpty) return;
    if (_shuffleMode && _history.isNotEmpty) {
      // Ga terug naar wat er echt speelde; het huidige nummer komt vooraan in
      // de zak zodat "volgende" weer terugkeert naar waar de gebruiker was.
      final prev = _history.removeLast();
      _shuffleBag.insert(0, _currentIndex);
      _currentIndex = prev;
      await _loadAndPlay(_playlist[prev]);
      return;
    }
    final prev = _currentIndex > 0 ? _currentIndex - 1 : _playlist.length - 1;
    _currentIndex = prev;
    await _loadAndPlay(_playlist[prev]);
  }

  // ── Wachtrij ────────────────────────────────────────────────────────────────

  void addToQueue(Song song) {
    _queue.add(song);
    notifyListeners();
  }

  void removeFromQueue(int index) {
    if (index >= 0 && index < _queue.length) {
      _queue.removeAt(index);
      notifyListeners();
    }
  }

  void clearQueue() {
    _queue.clear();
    notifyListeners();
  }

  // ── Shuffle ──────────────────────────────────────────────────────────────────

  void toggleShuffle() {
    _shuffleMode = !_shuffleMode;
    if (_shuffleMode && _playlist.isNotEmpty) {
      _shuffleBag.clear();
      _fillShuffleBag();
      _shuffleBag.remove(_currentIndex);
    } else {
      _shuffleBag.clear();
    }
    _saveShuffleMode();
    _handler.updateShuffleState(_shuffleMode);
    unawaited(_updateHomeWidget());
    notifyListeners();
  }

  /// Called by MusicAudioHandler when the system (notification shuffle button
  /// or KEYCODE_MEDIA_SHUFFLE from the home widget) requests a specific state.
  void _applyShuffleFromSystem(bool value) {
    if (_shuffleMode == value) return;
    _shuffleMode = value;
    if (_shuffleMode && _playlist.isNotEmpty) {
      _shuffleBag.clear();
      _fillShuffleBag();
      _shuffleBag.remove(_currentIndex);
    } else {
      _shuffleBag.clear();
    }
    _saveShuffleMode();
    _handler.updateShuffleState(_shuffleMode);
    unawaited(_updateHomeWidget());
    notifyListeners();
  }

  Future<void> shufflePlay(List<Song> playlist) async {
    if (playlist.isEmpty) return;
    _queue.clear();
    _shuffleBag.clear();
    _history.clear();
    _shuffleMode = true;
    _saveShuffleMode();
    _handler.updateShuffleState(true);
    _playlist = playlist;
    _expandedFrom = null;
    final startIdx = _rng.nextInt(playlist.length);
    _currentIndex = startIdx;
    _fillShuffleBag();
    _shuffleBag.remove(startIdx);
    await _loadAndPlay(playlist[startIdx]);
  }

  Future<void> seek(Duration position) async {
    await _player.seek(position);
    unawaited(_updateHomeWidget());
  }

  // ── Slaaptimer ──────────────────────────────────────────────────────────────

  void startSleepTimer(Duration duration) {
    _sleepTimerTicker?.cancel();
    _sleepTimerRemaining = duration;
    notifyListeners();
    _sleepTimerTicker = Timer.periodic(const Duration(seconds: 1), (timer) {
      final remaining = _sleepTimerRemaining;
      if (remaining == null) {
        timer.cancel();
        return;
      }
      final next = remaining - const Duration(seconds: 1);
      if (next <= Duration.zero) {
        timer.cancel();
        _sleepTimerTicker = null;
        _sleepTimerRemaining = null;
        _player.pause();
      } else {
        _sleepTimerRemaining = next;
      }
      notifyListeners();
    });
  }

  void cancelSleepTimer() {
    _sleepTimerTicker?.cancel();
    _sleepTimerTicker = null;
    _sleepTimerRemaining = null;
    notifyListeners();
  }

  // ── Crossfade ───────────────────────────────────────────────────────────────

  Future<void> _loadCrossfadeSettings() async {
    final prefs = await SharedPreferences.getInstance();
    final enabled = prefs.getBool(_crossfadeEnabledKey);
    final seconds = prefs.getInt(_crossfadeSecondsKey);
    var changed = false;
    if (enabled != null && enabled != crossfadeEnabled) {
      crossfadeEnabled = enabled;
      changed = true;
    }
    if (seconds != null && seconds != crossfadeSeconds) {
      crossfadeSeconds = seconds;
      changed = true;
    }
    if (changed) notifyListeners();
  }

  Future<void> setCrossfadeEnabled(bool value) async {
    crossfadeEnabled = value;
    if (!value) {
      _fadeTicker?.cancel();
      _fadingOut = false;
      unawaited(_safeSetVolume(1));
    }
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_crossfadeEnabledKey, value);
  }

  Future<void> setCrossfadeSeconds(int seconds) async {
    crossfadeSeconds = seconds;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_crossfadeSecondsKey, seconds);
  }

  /// Start het uitfaden van het huidige nummer zodra het minder dan
  /// [crossfadeSeconds] resterende speeltijd heeft; het volgende nummer faded
  /// vervolgens weer in vanuit `_loadAndPlay`. Geen echte overlap — zie de
  /// toelichting bij de velden hierboven.
  void _maybeStartCrossfadeOut(Duration position) {
    if (!crossfadeEnabled || _fadingOut) return;
    final total = _player.duration;
    if (total == null) return;
    final remaining = total - position;
    if (remaining <= Duration.zero) return;
    if (remaining > Duration(seconds: crossfadeSeconds)) return;
    _fadingOut = true;
    _fade(from: 1, to: 0, duration: remaining);
  }

  void _fade({
    required double from,
    required double to,
    required Duration duration,
  }) {
    _fadeTicker?.cancel();
    if (duration <= Duration.zero) {
      unawaited(_safeSetVolume(to.clamp(0.0, 1.0).toDouble()));
      return;
    }
    const steps = 20;
    final stepMs =
        (duration.inMilliseconds / steps).round().clamp(1, 1 << 30).toInt();
    var i = 0;
    _fadeTicker = Timer.periodic(Duration(milliseconds: stepMs), (timer) {
      i++;
      final v = from + (to - from) * (i / steps);
      unawaited(_safeSetVolume(v.clamp(0.0, 1.0).toDouble()));
      if (i >= steps) timer.cancel();
    });
  }

  // ── Home-screen widget ───────────────────────────────────────────────────────

  /// Pushes current playback state to the Android home-screen widget.
  /// Called only on song/play-state changes, not on every position tick.
  Future<void> _updateHomeWidget() async {
    try {
      final song = _currentSong;
      await HomeWidget.saveWidgetData<String>('title',  song?.title  ?? '');
      await HomeWidget.saveWidgetData<String>('artist', song?.artist ?? '');
      await HomeWidget.saveWidgetData<bool>('is_playing', _player.playing);
      await HomeWidget.saveWidgetData<bool>('shuffle_mode', _shuffleMode);
      final durationSecs =
          _player.duration?.inSeconds ?? song?.duration ?? 0;
      await HomeWidget.saveWidgetData<int>(
          'position', _player.position.inSeconds);
      await HomeWidget.saveWidgetData<int>('duration', durationSecs);

      // Cache album art to a local file so the widget can display it.
      if (song?.imageUrl != null) {
        await _cacheArtForWidget(song!.imageUrl!);
      } else {
        await HomeWidget.saveWidgetData<String>('art_path', '');
      }

      await HomeWidget.updateWidget(
        androidName: 'NowPlayingWidgetProvider',
      );
    } catch (_) {
      // Widget update is non-critical; swallow all errors.
    }
  }

  Future<void> _cacheArtForWidget(String url) async {
    try {
      final dir  = await getTemporaryDirectory();
      // Filename includes the URL hash so a new song gets fresh art.
      final file = File('${dir.path}/widget_art_${url.hashCode}.jpg');
      if (!file.existsSync()) {
        final client   = HttpClient();
        final request  = await client.getUrl(Uri.parse(url));
        final response = await request.close();
        final bytes    = <int>[];
        await for (final chunk in response) {
          bytes.addAll(chunk);
        }
        client.close();
        await file.writeAsBytes(bytes);
      }
      await HomeWidget.saveWidgetData<String>('art_path', file.path);
    } catch (_) {
      await HomeWidget.saveWidgetData<String>('art_path', '');
    }
  }

  @override
  void dispose() {
    _sleepTimerTicker?.cancel();
    _fadeTicker?.cancel();
    _errorController.close();
    // just_audio calls disposeAllPlayers() internally which is unimplemented on
    // Windows/Linux/macOS desktop — swallow any MissingPluginException.
    try {
      _player.dispose();
    } catch (_) {}
    super.dispose();
  }
}
