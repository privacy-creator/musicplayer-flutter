// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppL10nDe extends AppL10n {
  AppL10nDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'Music Player';

  @override
  String get navSongs => 'Titel';

  @override
  String get navPlaylists => 'Wiedergabelisten';

  @override
  String get tooltipRefresh => 'Aktualisieren';

  @override
  String get tooltipShuffleAll => 'Alle mischen';

  @override
  String get searchHint => 'Titel suchen...';

  @override
  String get filterLanguage => 'Sprache';

  @override
  String get filterGenre => 'Genre';

  @override
  String get allLanguage => 'Alle Sprachen';

  @override
  String get allGenre => 'Alle Genres';

  @override
  String get noSongsFound => 'Keine Titel gefunden';

  @override
  String get offlineBanner => 'Offline — gecachte Titel';

  @override
  String get noInternet => 'Keine Internetverbindung';

  @override
  String addedToQueue(String title) {
    return '$title zur Warteschlange hinzugefügt';
  }

  @override
  String get tooltipDownload => 'Offline speichern';

  @override
  String get tooltipDeleteDownload => 'Download löschen';

  @override
  String get offlineBadge => 'Offline verfügbar';

  @override
  String get btnAddToQueue => 'Zur Warteschlange hinzufügen';

  @override
  String get likedSongs => 'Lieblingssongs';

  @override
  String get noLikedSongs => 'Noch keine Lieblingssongs';

  @override
  String get tooltipLike => 'Gefällt mir';

  @override
  String get tooltipUnlike => 'Gefällt mir entfernen';

  @override
  String get recentlyPlayed => 'Zuletzt gespielt';

  @override
  String get tooltipSleepTimer => 'Einschlaftimer';

  @override
  String get sleepTimerOff => 'Timer ausschalten';

  @override
  String get playbackSection => 'Wiedergabe';

  @override
  String get shuffleContinueAll => 'Mit allen Titeln fortfahren';

  @override
  String get shuffleContinueAllSubtitle =>
      'Wenn die Zufallswiedergabe alle Titel einer Kategorie gespielt hat, mit der ganzen Bibliothek weitermachen';

  @override
  String get crossfade => 'Crossfade';

  @override
  String get crossfadeSubtitle =>
      'Blendet das Ende eines Titels aus und den nächsten ein';

  @override
  String get crossfadeDuration => 'Crossfade-Dauer';

  @override
  String songAdded(String title) {
    return '$title hinzugefügt';
  }

  @override
  String get queue => 'Warteschlange';

  @override
  String get lyrics => 'Liedtext';

  @override
  String get btnPlay => 'Abspielen';

  @override
  String get btnPause => 'Pause';

  @override
  String get nowPlaying => 'Läuft gerade';

  @override
  String get tooltipQueue => 'Warteschlange';

  @override
  String get clearQueue => 'Warteschlange leeren';

  @override
  String get emptyQueue => 'Keine Titel in der Warteschlange';

  @override
  String get sectionNowPlaying => 'Läuft gerade';

  @override
  String sectionQueue(int count) {
    return 'Warteschlange ($count)';
  }

  @override
  String get sectionUpNext => 'Als nächstes';

  @override
  String get adminLogin => 'Admin-Login';

  @override
  String get adminSubtitle => 'Nur für Administratoren';

  @override
  String get tooltipAdminLogout => 'Admin abmelden';

  @override
  String get tooltipAdminLogin => 'Admin-Login';

  @override
  String get hintEmail => 'E-Mail';

  @override
  String get hintPassword => 'Passwort';

  @override
  String get btnSignIn => 'Anmelden';

  @override
  String get errorFillAll => 'Bitte alle Felder ausfüllen';

  @override
  String get mfaTotp => 'Authenticator-Code eingeben';

  @override
  String get mfaEmail => 'Code aus der E-Mail eingeben';

  @override
  String get hint6digit => '6-stelliger Code';

  @override
  String get btnVerify => 'Bestätigen';

  @override
  String get backToLogin => '← Zurück zur Anmeldung';

  @override
  String get noPlaylists => 'Noch keine Wiedergabelisten';

  @override
  String songCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Titel',
      one: '1 Titel',
    );
    return '$_temp0';
  }

  @override
  String get tooltipPlayAll => 'Alle abspielen';

  @override
  String get tooltipShuffle => 'Mischen';

  @override
  String get noSongsInPlaylist => 'Keine Titel in dieser Wiedergabeliste';

  @override
  String get errorCannotLoad => 'Titel konnte nicht geladen werden';

  @override
  String get languagePicker => 'Sprache';

  @override
  String get langNl => 'Niederländisch';

  @override
  String get langEn => 'Englisch';

  @override
  String get langEs => 'Spanisch';

  @override
  String get langDe => 'Deutsch';

  @override
  String get langIt => 'Italienisch';

  @override
  String get navSettings => 'Einstellungen';

  @override
  String get settingsTitle => 'Einstellungen';

  @override
  String get appearanceSection => 'Darstellung';

  @override
  String get languageSection => 'Sprache';

  @override
  String get storageSection => 'Speicher';

  @override
  String get themeMode => 'Design';

  @override
  String get themeDark => 'Dunkel';

  @override
  String get themeLight => 'Hell';

  @override
  String get themeSystem => 'Systemstandard';

  @override
  String get translateLyrics => 'Übersetzen';

  @override
  String get translating => 'Übersetze...';

  @override
  String get translateTo => 'Übersetzen in';

  @override
  String get translateError => 'Übersetzung fehlgeschlagen';

  @override
  String get originalLyrics => 'Original';

  @override
  String get translatedLyrics => 'Übersetzung';

  @override
  String get clearCache => 'Cache leeren';

  @override
  String get cacheCleared => 'Cache geleert';

  @override
  String get songCache => 'Songliste-Cache';

  @override
  String get songCacheSubtitle =>
      'Wird täglich aktualisiert und offline verwendet';

  @override
  String get showOriginal => 'Original anzeigen';

  @override
  String get translationDisclaimer =>
      'Die Übersetzung kann ungenau sein und Fehler enthalten';

  @override
  String get tooltipShare => 'Teilen';

  @override
  String get shareLinkCopied => 'Link kopiert!';

  @override
  String get downloadsHeader => 'Downloads';

  @override
  String get noDownloads => 'Keine heruntergeladenen Titel';

  @override
  String get downloadRemoved => 'Aus Downloads entfernt';

  @override
  String get navLive => 'Live';

  @override
  String get liveListening => 'Live zuhören';

  @override
  String get createRoom => 'Hörabend starten';

  @override
  String get joinRoom => 'Raum beitreten';

  @override
  String get roomCode => 'Raumcode';

  @override
  String get enterRoomCode => 'Einladungscode eingeben';

  @override
  String get participants => 'Teilnehmer';

  @override
  String get noParticipants => 'Noch keine Teilnehmer';

  @override
  String get host => 'Gastgeber';

  @override
  String get nowPlayingLabel => 'LÄUFT GERADE';

  @override
  String get noSongPlaying => 'Kein Titel ausgewählt';

  @override
  String get leaveRoom => 'Verlassen';

  @override
  String get endRoom => 'Abend beenden';

  @override
  String get endRoomConfirm => 'Damit wird der Abend für alle Zuhörer beendet.';

  @override
  String get syncNow => 'Jetzt synchronisieren';

  @override
  String get inviteCode => 'EINLADUNGSCODE';

  @override
  String get roomCodeCopied => 'Raumcode kopiert!';

  @override
  String get hostControls => 'GASTGEBER-STEUERUNG';

  @override
  String get transferHost => 'Zum Gastgeber machen';

  @override
  String get roomEnded => 'Der Hörabend ist beendet';

  @override
  String get controlledByHost => 'Wird vom Gastgeber gesteuert';

  @override
  String get menuSongInfo => 'Titelinfo';

  @override
  String get downloadAll => 'Alle herunterladen';

  @override
  String get deleteAllDownloads => 'Alle Downloads löschen';

  @override
  String get allDownloadsRemoved => 'Alle Downloads gelöscht';

  @override
  String get downloadingActive => 'Wird heruntergeladen';

  @override
  String get aboutSection => 'Über';

  @override
  String get githubReleases => 'GitHub Releases';

  @override
  String get updateAvailable => 'Update verfügbar';

  @override
  String get roomChat => 'Chat';

  @override
  String get chatHint => 'Nachricht…';

  @override
  String get chatSend => 'Senden';

  @override
  String get recentRooms => 'Zuletzt verwendete Rooms';

  @override
  String get rejoin => 'Erneut beitreten';

  @override
  String get continueListening => 'Weiterhören';

  @override
  String get onThisDay => 'An diesem Tag';

  @override
  String get editLyricsLrc => 'Synchronisierten Songtext bearbeiten (LRC)';

  @override
  String get lyricsLrcHint =>
      'Hier LRC-Songtext einfügen, z. B.\n[00:12.30] Erste Zeile';

  @override
  String get save => 'Speichern';

  @override
  String get shareAsImage => 'Als Bild teilen';

  @override
  String get lyricsSaved => 'Songtext gespeichert';

  @override
  String get lyricsSaveError => 'Songtext konnte nicht gespeichert werden';

  @override
  String get syncLyricsTool => 'Zeilenweise synchronisieren';

  @override
  String get syncLyricsHelp =>
      'Spiel den Song ab und tippe genau dann auf den Button, wenn eine Zeile beginnt. Tippe auf eine Zeile, um sie auszuwählen, und auf ihre Zeit, um dorthin zu springen.';

  @override
  String get syncSetTime => 'Zeit setzen';

  @override
  String get syncUndo => 'Rückgängig';

  @override
  String get syncDone => 'Fertig';

  @override
  String get syncPlaySongHint =>
      'Spiel diesen Song ab, um mitzusynchronisieren';

  @override
  String get syncPlaySong => 'Song abspielen';

  @override
  String get syncNoLines =>
      'Gib zuerst die Textzeilen ein (eine pro Zeile) und öffne dann das Sync-Tool.';

  @override
  String syncProgress(int done, int total) {
    return '$done von $total Zeilen synchronisiert';
  }

  @override
  String get syncClearTime => 'Zeit löschen';

  @override
  String get smartPlaylists => 'Für dich gemacht';

  @override
  String get smartMostPlayed => 'Meistgehört';

  @override
  String get smartMostPlayedDesc => 'Die Songs, die du am häufigsten hörst';

  @override
  String get smartForgottenFavorites => 'Vergessene Favoriten';

  @override
  String get smartForgottenFavoritesDesc =>
      'Gelikte Songs, die du seit einem Monat nicht gehört hast';

  @override
  String get smartNeverPlayed => 'Noch nie gehört';

  @override
  String get smartNeverPlayedDesc => 'Songs, die du noch nicht kennst';

  @override
  String smartNewThisYear(String year) {
    return 'Neu in $year';
  }

  @override
  String get smartNewThisYearDesc => 'Songs aus diesem Jahr';

  @override
  String smartGenreMix(String genre) {
    return '$genre-Mix';
  }

  @override
  String get smartGenreMixDesc => 'Alles aus deinem meistgehörten Genre';

  @override
  String get navLocal => 'Auf dem Gerät';

  @override
  String get localSongsTab => 'Titel';

  @override
  String get localPlaylistsTab => 'Playlists';

  @override
  String get localScan => 'Gerät scannen';

  @override
  String get localScanning => 'Wird gescannt…';

  @override
  String localScanDone(int count) {
    return '$count neue Titel gefunden';
  }

  @override
  String get localPermissionDenied =>
      'Kein Zugriff auf den Speicher. Erlaube den Zugriff in den Systemeinstellungen.';

  @override
  String get localScanError => 'Scan fehlgeschlagen';

  @override
  String get localEmptyTitle => 'Noch keine lokale Musik';

  @override
  String get localEmptyBody =>
      'Scanne dein Gerät nach Audiodateien. Sie bleiben auf deinem Gerät und getrennt von der Cloud-Musik.';

  @override
  String get localSearchHint => 'Auf dem Gerät suchen…';

  @override
  String get localUnknownArtist => 'Unbekannter Künstler';

  @override
  String get localRename => 'Umbenennen';

  @override
  String get localFieldTitle => 'Titel';

  @override
  String get localFieldArtist => 'Künstler';

  @override
  String get localRenameFile => 'Auch die Datei auf dem Gerät umbenennen';

  @override
  String get localRenameDone => 'Name geändert';

  @override
  String get localRenameExists =>
      'Eine Datei mit diesem Namen existiert bereits';

  @override
  String get localRenameFailed => 'Die Datei konnte nicht umbenannt werden';

  @override
  String get localAddToPlaylist => 'Zur Playlist hinzufügen';

  @override
  String get localNewPlaylist => 'Neue Playlist';

  @override
  String get localPlaylistName => 'Name der Playlist';

  @override
  String get localCreate => 'Erstellen';

  @override
  String get localCancel => 'Abbrechen';

  @override
  String localAddedToPlaylist(String name) {
    return 'Zu $name hinzugefügt';
  }

  @override
  String localAlreadyInPlaylist(String name) {
    return 'Bereits in $name';
  }

  @override
  String get localNoPlaylists => 'Noch keine lokalen Playlists';

  @override
  String get localPlaylistEmpty =>
      'Diese Playlist ist leer. Füge Titel über den Tab Titel hinzu.';

  @override
  String get localNotShareable =>
      'Nur auf diesem Gerät — lokale Playlists können nicht geteilt werden';

  @override
  String get localRenamePlaylist => 'Playlist umbenennen';

  @override
  String get localDeletePlaylist => 'Playlist löschen';

  @override
  String localDeletePlaylistConfirm(String name) {
    return '\"$name\" löschen? Die Audiodateien bleiben auf deinem Gerät.';
  }

  @override
  String get localRemoveFromPlaylist => 'Aus Playlist entfernen';

  @override
  String get localPlay => 'Abspielen';

  @override
  String get localShuffle => 'Zufällig';

  @override
  String get localOnDevice => 'Auf diesem Gerät';

  @override
  String get localIosHint =>
      'Lege Audiodateien über die Dateien-App im Ordner Music Player ab und scanne dann.';

  @override
  String get localExcludeFolder => 'Ordner ausschließen';

  @override
  String localExcludeFolderConfirm(String folder) {
    return '\"$folder\" ausschließen? Titel in diesem Ordner und seinen Unterordnern werden nicht mehr angezeigt. Die Dateien bleiben auf deinem Gerät.';
  }

  @override
  String localFolderExcluded(int count) {
    return 'Ordner ausgeschlossen — $count Titel ausgeblendet';
  }

  @override
  String get localDelete => 'Löschen';

  @override
  String localDeleteTitle(String title) {
    return '\"$title\" löschen?';
  }

  @override
  String get localRemoveFromLibrary => 'Aus der Bibliothek entfernen';

  @override
  String get localRemoveFromLibraryDesc => 'Die Datei bleibt auf deinem Gerät';

  @override
  String get localDeleteFromDevice => 'Vom Gerät löschen';

  @override
  String get localDeleteFromDeviceDesc => 'Die Datei wird endgültig gelöscht';

  @override
  String get localRemovedFromLibrary => 'Aus der Bibliothek entfernt';

  @override
  String get localDeletedFromDevice => 'Datei vom Gerät gelöscht';

  @override
  String get localDeleteFailed => 'Die Datei konnte nicht gelöscht werden';

  @override
  String get localSettingsSection => 'Lokale Musik';

  @override
  String get localFolders => 'Ordner';

  @override
  String localFoldersDesc(int count) {
    return '$count ausgeschlossen';
  }

  @override
  String get localFoldersEmpty =>
      'Noch keine Ordner — scanne zuerst dein Gerät';

  @override
  String get localExcludedLabel => 'Ausgeschlossen';

  @override
  String get localHiddenSongs => 'Ausgeblendete Titel';

  @override
  String localHiddenSongsDesc(int count) {
    return '$count ausgeblendet';
  }

  @override
  String get localHiddenEmpty => 'Keine ausgeblendeten Titel';

  @override
  String get localRestore => 'Wiederherstellen';

  @override
  String get localRestored =>
      'Wiederhergestellt — der Titel erscheint nach dem nächsten Scan wieder';
}
