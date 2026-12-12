// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppL10nNl extends AppL10n {
  AppL10nNl([String locale = 'nl']) : super(locale);

  @override
  String get appTitle => 'Music Player';

  @override
  String get navSongs => 'Nummers';

  @override
  String get navPlaylists => 'Afspeellijsten';

  @override
  String get tooltipRefresh => 'Vernieuwen';

  @override
  String get tooltipShuffleAll => 'Alles shuffelen';

  @override
  String get searchHint => 'Zoek nummers...';

  @override
  String get filterLanguage => 'Taal';

  @override
  String get filterGenre => 'Genre';

  @override
  String get allLanguage => 'Alle talen';

  @override
  String get allGenre => 'Alle genres';

  @override
  String get noSongsFound => 'Geen nummers gevonden';

  @override
  String get offlineBanner => 'Offline — gecachede nummers';

  @override
  String get noInternet => 'Geen internetverbinding';

  @override
  String addedToQueue(String title) {
    return '$title toegevoegd aan wachtrij';
  }

  @override
  String get tooltipDownload => 'Offline opslaan';

  @override
  String get tooltipDeleteDownload => 'Download verwijderen';

  @override
  String get offlineBadge => 'Offline beschikbaar';

  @override
  String get btnAddToQueue => 'Aan wachtrij toevoegen';

  @override
  String get likedSongs => 'Leuke nummers';

  @override
  String get noLikedSongs => 'Nog geen leuke nummers';

  @override
  String get tooltipLike => 'Leuk vinden';

  @override
  String get tooltipUnlike => 'Niet meer leuk vinden';

  @override
  String get recentlyPlayed => 'Onlangs afgespeeld';

  @override
  String get tooltipSleepTimer => 'Slaaptimer';

  @override
  String get sleepTimerOff => 'Timer uitzetten';

  @override
  String get playbackSection => 'Afspelen';

  @override
  String get shuffleContinueAll => 'Doorgaan met alle nummers';

  @override
  String get shuffleContinueAllSubtitle =>
      'Als shuffle alle nummers uit een categorie heeft afgespeeld, ga verder met je hele bibliotheek';

  @override
  String get crossfade => 'Crossfade';

  @override
  String get crossfadeSubtitle =>
      'Faded het einde van een nummer uit en het volgende in';

  @override
  String get crossfadeDuration => 'Crossfade-duur';

  @override
  String songAdded(String title) {
    return '$title toegevoegd';
  }

  @override
  String get queue => 'Wachtrij';

  @override
  String get lyrics => 'Tekst';

  @override
  String get btnPlay => 'Play';

  @override
  String get btnPause => 'Pause';

  @override
  String get nowPlaying => 'Nu aan het afspelen';

  @override
  String get tooltipQueue => 'Wachtrij';

  @override
  String get clearQueue => 'Wis wachtrij';

  @override
  String get emptyQueue => 'Geen nummers in de wachtrij';

  @override
  String get sectionNowPlaying => 'Nu aan het afspelen';

  @override
  String sectionQueue(int count) {
    return 'Wachtrij ($count)';
  }

  @override
  String get sectionUpNext => 'Hierna';

  @override
  String get adminLogin => 'Admin Login';

  @override
  String get adminSubtitle => 'Alleen voor beheerders';

  @override
  String get tooltipAdminLogout => 'Admin uitloggen';

  @override
  String get tooltipAdminLogin => 'Admin login';

  @override
  String get hintEmail => 'E-mail';

  @override
  String get hintPassword => 'Wachtwoord';

  @override
  String get btnSignIn => 'Inloggen';

  @override
  String get errorFillAll => 'Vul alle velden in';

  @override
  String get mfaTotp => 'Voer je authenticator code in';

  @override
  String get mfaEmail => 'Voer de code in die naar je e-mail is gestuurd';

  @override
  String get hint6digit => '6-cijferige code';

  @override
  String get btnVerify => 'Verificeren';

  @override
  String get backToLogin => '← Terug naar login';

  @override
  String get noPlaylists => 'Nog geen afspeellijsten';

  @override
  String songCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nummers',
      one: '1 nummer',
    );
    return '$_temp0';
  }

  @override
  String get tooltipPlayAll => 'Alles afspelen';

  @override
  String get tooltipShuffle => 'Shuffelen';

  @override
  String get noSongsInPlaylist => 'Geen nummers in deze afspeellijst';

  @override
  String get errorCannotLoad => 'Nummer kan niet worden geladen';

  @override
  String get languagePicker => 'Taal';

  @override
  String get langNl => 'Nederlands';

  @override
  String get langEn => 'Engels';

  @override
  String get langEs => 'Spaans';

  @override
  String get langDe => 'Duits';

  @override
  String get langIt => 'Italiaans';

  @override
  String get navSettings => 'Instellingen';

  @override
  String get settingsTitle => 'Instellingen';

  @override
  String get appearanceSection => 'Weergave';

  @override
  String get languageSection => 'Taal';

  @override
  String get storageSection => 'Opslag';

  @override
  String get themeMode => 'Thema';

  @override
  String get themeDark => 'Donker';

  @override
  String get themeLight => 'Licht';

  @override
  String get themeSystem => 'Systeemstandaard';

  @override
  String get translateLyrics => 'Vertalen';

  @override
  String get translating => 'Vertalen...';

  @override
  String get translateTo => 'Vertalen naar';

  @override
  String get translateError => 'Vertaling mislukt';

  @override
  String get originalLyrics => 'Origineel';

  @override
  String get translatedLyrics => 'Vertaling';

  @override
  String get clearCache => 'Cache wissen';

  @override
  String get cacheCleared => 'Cache gewist';

  @override
  String get songCache => 'Nummerlijst-cache';

  @override
  String get songCacheSubtitle =>
      'Wordt dagelijks ververst en offline gebruikt';

  @override
  String get showOriginal => 'Origineel tonen';

  @override
  String get translationDisclaimer =>
      'Vertaling kan onnauwkeurig zijn en fouten bevatten';

  @override
  String get tooltipShare => 'Delen';

  @override
  String get shareLinkCopied => 'Link gekopieerd!';

  @override
  String get downloadsHeader => 'Downloads';

  @override
  String get noDownloads => 'Geen gedownloade nummers';

  @override
  String get downloadRemoved => 'Verwijderd uit downloads';

  @override
  String get navLive => 'Live';

  @override
  String get liveListening => 'Live Luisteren';

  @override
  String get createRoom => 'Luisterfeestje starten';

  @override
  String get joinRoom => 'Kamer joinen';

  @override
  String get roomCode => 'Kamercode';

  @override
  String get enterRoomCode => 'Voer uitnodigingscode in';

  @override
  String get participants => 'Deelnemers';

  @override
  String get noParticipants => 'Nog geen deelnemers';

  @override
  String get host => 'Host';

  @override
  String get nowPlayingLabel => 'NU BEZIG';

  @override
  String get noSongPlaying => 'Geen nummer geselecteerd';

  @override
  String get leaveRoom => 'Verlaten';

  @override
  String get endRoom => 'Feestje beëindigen';

  @override
  String get endRoomConfirm =>
      'Dit beëindigt het feestje voor alle luisteraars.';

  @override
  String get syncNow => 'Nu synchroniseren';

  @override
  String get inviteCode => 'UITNODIGINGSCODE';

  @override
  String get roomCodeCopied => 'Kamercode gekopieerd!';

  @override
  String get hostControls => 'HOSTBEDIENING';

  @override
  String get transferHost => 'Maak host';

  @override
  String get roomEnded => 'Het luisterfeestje is beëindigd';

  @override
  String get controlledByHost => 'Bestuurd door host';

  @override
  String get menuSongInfo => 'Nummer info';

  @override
  String get downloadAll => 'Alles downloaden';

  @override
  String get deleteAllDownloads => 'Alle downloads verwijderen';

  @override
  String get allDownloadsRemoved => 'Alle downloads verwijderd';

  @override
  String get downloadingActive => 'Bezig met downloaden';

  @override
  String get aboutSection => 'Over';

  @override
  String get githubReleases => 'GitHub Releases';

  @override
  String get updateAvailable => 'Update beschikbaar';

  @override
  String get roomChat => 'Chat';

  @override
  String get chatHint => 'Bericht…';

  @override
  String get chatSend => 'Verstuur';

  @override
  String get recentRooms => 'Recente rooms';

  @override
  String get rejoin => 'Opnieuw joinen';

  @override
  String get continueListening => 'Verder luisteren';

  @override
  String get onThisDay => 'Op deze dag';

  @override
  String get editLyricsLrc => 'Gesynchroniseerde lyrics bewerken (LRC)';

  @override
  String get lyricsLrcHint =>
      'Plak hier LRC-lyrics, bijv.\n[00:12.30] Eerste regel';

  @override
  String get save => 'Opslaan';

  @override
  String get shareAsImage => 'Delen als afbeelding';

  @override
  String get lyricsSaved => 'Lyrics opgeslagen';

  @override
  String get lyricsSaveError => 'Opslaan van lyrics mislukt';

  @override
  String get syncLyricsTool => 'Per regel synchroniseren';

  @override
  String get syncLyricsHelp =>
      'Speel het nummer af en tik op de knop precies wanneer elke regel begint. Tik op een regel om hem te selecteren, tik op de tijd om ernaartoe te springen.';

  @override
  String get syncSetTime => 'Tijd vastleggen';

  @override
  String get syncUndo => 'Ongedaan maken';

  @override
  String get syncDone => 'Klaar';

  @override
  String get syncPlaySongHint => 'Speel dit nummer af om mee te synchroniseren';

  @override
  String get syncPlaySong => 'Nummer afspelen';

  @override
  String get syncNoLines =>
      'Typ of plak eerst de regels van de tekst (één per regel) en open daarna de sync-tool.';

  @override
  String syncProgress(int done, int total) {
    return '$done van $total regels gesynchroniseerd';
  }

  @override
  String get syncClearTime => 'Tijd wissen';

  @override
  String get smartPlaylists => 'Voor jou gemaakt';

  @override
  String get smartMostPlayed => 'Meest gespeeld';

  @override
  String get smartMostPlayedDesc => 'De nummers die je het vaakst draait';

  @override
  String get smartForgottenFavorites => 'Vergeten favorieten';

  @override
  String get smartForgottenFavoritesDesc =>
      'Gelikete nummers die je al een maand niet hebt gehoord';

  @override
  String get smartNeverPlayed => 'Nog nooit gespeeld';

  @override
  String get smartNeverPlayedDesc => 'Nummers die je nog niet hebt gehoord';

  @override
  String smartNewThisYear(String year) {
    return 'Nieuw in $year';
  }

  @override
  String get smartNewThisYearDesc => 'Nummers van dit jaar';

  @override
  String smartGenreMix(String genre) {
    return '$genre-mix';
  }

  @override
  String get smartGenreMixDesc => 'Alles uit je meest gespeelde genre';

  @override
  String get navLocal => 'Op apparaat';

  @override
  String get localSongsTab => 'Nummers';

  @override
  String get localPlaylistsTab => 'Afspeellijsten';

  @override
  String get localScan => 'Apparaat scannen';

  @override
  String get localScanning => 'Bezig met scannen…';

  @override
  String localScanDone(int count) {
    return '$count nieuwe nummers gevonden';
  }

  @override
  String get localPermissionDenied =>
      'Geen toegang tot de opslag. Sta toegang toe in de systeeminstellingen.';

  @override
  String get localScanError => 'Scannen mislukt';

  @override
  String get localEmptyTitle => 'Nog geen lokale muziek';

  @override
  String get localEmptyBody =>
      'Scan je apparaat om audiobestanden te vinden. Ze blijven op je apparaat en staan los van de cloudmuziek.';

  @override
  String get localSearchHint => 'Zoek op apparaat…';

  @override
  String get localUnknownArtist => 'Onbekende artiest';

  @override
  String get localRename => 'Naam wijzigen';

  @override
  String get localFieldTitle => 'Titel';

  @override
  String get localFieldArtist => 'Artiest';

  @override
  String get localRenameFile => 'Ook het bestand op het apparaat hernoemen';

  @override
  String get localRenameDone => 'Naam gewijzigd';

  @override
  String get localRenameExists => 'Er bestaat al een bestand met deze naam';

  @override
  String get localRenameFailed => 'Het bestand kon niet worden hernoemd';

  @override
  String get localAddToPlaylist => 'Aan afspeellijst toevoegen';

  @override
  String get localNewPlaylist => 'Nieuwe afspeellijst';

  @override
  String get localPlaylistName => 'Naam afspeellijst';

  @override
  String get localCreate => 'Aanmaken';

  @override
  String get localCancel => 'Annuleren';

  @override
  String localAddedToPlaylist(String name) {
    return 'Toegevoegd aan $name';
  }

  @override
  String localAlreadyInPlaylist(String name) {
    return 'Staat al in $name';
  }

  @override
  String get localNoPlaylists => 'Nog geen lokale afspeellijsten';

  @override
  String get localPlaylistEmpty =>
      'Deze afspeellijst is leeg. Voeg nummers toe via het tabblad Nummers.';

  @override
  String get localNotShareable =>
      'Alleen op dit apparaat — lokale afspeellijsten kun je niet delen';

  @override
  String get localRenamePlaylist => 'Afspeellijst hernoemen';

  @override
  String get localDeletePlaylist => 'Afspeellijst verwijderen';

  @override
  String localDeletePlaylistConfirm(String name) {
    return '\"$name\" verwijderen? De audiobestanden blijven op je apparaat staan.';
  }

  @override
  String get localRemoveFromPlaylist => 'Uit afspeellijst verwijderen';

  @override
  String get localPlay => 'Afspelen';

  @override
  String get localShuffle => 'Shuffle';

  @override
  String get localOnDevice => 'Op dit apparaat';

  @override
  String get localIosHint =>
      'Zet audiobestanden via de Bestanden-app in de map Music Player en scan daarna.';

  @override
  String get localExcludeFolder => 'Map uitsluiten';

  @override
  String localExcludeFolderConfirm(String folder) {
    return '\"$folder\" uitsluiten? Nummers in deze map en submappen worden niet meer getoond. De bestanden blijven op je apparaat staan.';
  }

  @override
  String localFolderExcluded(int count) {
    return 'Map uitgesloten — $count nummers verborgen';
  }

  @override
  String get localDelete => 'Verwijderen';

  @override
  String localDeleteTitle(String title) {
    return '\"$title\" verwijderen?';
  }

  @override
  String get localRemoveFromLibrary => 'Uit bibliotheek verwijderen';

  @override
  String get localRemoveFromLibraryDesc =>
      'Het bestand blijft op je apparaat staan';

  @override
  String get localDeleteFromDevice => 'Van apparaat verwijderen';

  @override
  String get localDeleteFromDeviceDesc =>
      'Het bestand wordt definitief verwijderd';

  @override
  String get localRemovedFromLibrary => 'Uit bibliotheek verwijderd';

  @override
  String get localDeletedFromDevice => 'Bestand van apparaat verwijderd';

  @override
  String get localDeleteFailed => 'Het bestand kon niet worden verwijderd';

  @override
  String get localSettingsSection => 'Lokale muziek';

  @override
  String get localFolders => 'Mappen';

  @override
  String localFoldersDesc(int count) {
    return '$count uitgesloten';
  }

  @override
  String get localFoldersEmpty => 'Nog geen mappen — scan eerst je apparaat';

  @override
  String get localExcludedLabel => 'Uitgesloten';

  @override
  String get localHiddenSongs => 'Verborgen nummers';

  @override
  String localHiddenSongsDesc(int count) {
    return '$count verborgen';
  }

  @override
  String get localHiddenEmpty => 'Geen verborgen nummers';

  @override
  String get localRestore => 'Terugzetten';

  @override
  String get localRestored =>
      'Teruggezet — het nummer komt terug na de volgende scan';
}
