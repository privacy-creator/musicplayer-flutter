// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppL10nIt extends AppL10n {
  AppL10nIt([String locale = 'it']) : super(locale);

  @override
  String get appTitle => 'Music Player';

  @override
  String get navSongs => 'Brani';

  @override
  String get navPlaylists => 'Playlist';

  @override
  String get tooltipRefresh => 'Aggiorna';

  @override
  String get tooltipShuffleAll => 'Mescola tutto';

  @override
  String get searchHint => 'Cerca brani...';

  @override
  String get filterLanguage => 'Lingua';

  @override
  String get filterGenre => 'Genere';

  @override
  String get allLanguage => 'Tutte le lingue';

  @override
  String get allGenre => 'Tutti i generi';

  @override
  String get noSongsFound => 'Nessun brano trovato';

  @override
  String get offlineBanner => 'Offline — brani in cache';

  @override
  String get noInternet => 'Nessuna connessione internet';

  @override
  String addedToQueue(String title) {
    return '$title aggiunto alla coda';
  }

  @override
  String get tooltipDownload => 'Salva offline';

  @override
  String get tooltipDeleteDownload => 'Rimuovi download';

  @override
  String get offlineBadge => 'Disponibile offline';

  @override
  String get btnAddToQueue => 'Aggiungi alla coda';

  @override
  String get likedSongs => 'Brani che mi piacciono';

  @override
  String get noLikedSongs => 'Nessun brano preferito ancora';

  @override
  String get tooltipLike => 'Mi piace';

  @override
  String get tooltipUnlike => 'Rimuovi mi piace';

  @override
  String get recentlyPlayed => 'Riprodotti di recente';

  @override
  String get tooltipSleepTimer => 'Timer di spegnimento';

  @override
  String get sleepTimerOff => 'Disattiva timer';

  @override
  String get playbackSection => 'Riproduzione';

  @override
  String get shuffleContinueAll => 'Continua con tutti i brani';

  @override
  String get shuffleContinueAllSubtitle =>
      'Quando la riproduzione casuale ha suonato tutti i brani di una categoria, continua con tutta la libreria';

  @override
  String get crossfade => 'Crossfade';

  @override
  String get crossfadeSubtitle =>
      'Dissolve la fine di un brano e apre il successivo in dissolvenza';

  @override
  String get crossfadeDuration => 'Durata crossfade';

  @override
  String songAdded(String title) {
    return '$title aggiunto';
  }

  @override
  String get queue => 'Coda';

  @override
  String get lyrics => 'Testo';

  @override
  String get btnPlay => 'Riproduci';

  @override
  String get btnPause => 'Pausa';

  @override
  String get nowPlaying => 'In riproduzione';

  @override
  String get tooltipQueue => 'Coda';

  @override
  String get clearQueue => 'Svuota coda';

  @override
  String get emptyQueue => 'Nessun brano nella coda';

  @override
  String get sectionNowPlaying => 'In riproduzione';

  @override
  String sectionQueue(int count) {
    return 'Coda ($count)';
  }

  @override
  String get sectionUpNext => 'Successivo';

  @override
  String get adminLogin => 'Accesso admin';

  @override
  String get adminSubtitle => 'Solo per amministratori';

  @override
  String get tooltipAdminLogout => 'Disconnetti admin';

  @override
  String get tooltipAdminLogin => 'Accesso admin';

  @override
  String get hintEmail => 'Email';

  @override
  String get hintPassword => 'Password';

  @override
  String get btnSignIn => 'Accedi';

  @override
  String get errorFillAll => 'Compila tutti i campi';

  @override
  String get mfaTotp => 'Inserisci il codice dell\'app di autenticazione';

  @override
  String get mfaEmail => 'Inserisci il codice inviato alla tua email';

  @override
  String get hint6digit => 'Codice a 6 cifre';

  @override
  String get btnVerify => 'Verifica';

  @override
  String get backToLogin => '← Torna al login';

  @override
  String get noPlaylists => 'Nessuna playlist ancora';

  @override
  String songCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count brani',
      one: '1 brano',
    );
    return '$_temp0';
  }

  @override
  String get tooltipPlayAll => 'Riproduci tutto';

  @override
  String get tooltipShuffle => 'Mescola';

  @override
  String get noSongsInPlaylist => 'Nessun brano in questa playlist';

  @override
  String get errorCannotLoad => 'Impossibile caricare il brano';

  @override
  String get languagePicker => 'Lingua';

  @override
  String get langNl => 'Olandese';

  @override
  String get langEn => 'Inglese';

  @override
  String get langEs => 'Spagnolo';

  @override
  String get langDe => 'Tedesco';

  @override
  String get langIt => 'Italiano';

  @override
  String get navSettings => 'Impostazioni';

  @override
  String get settingsTitle => 'Impostazioni';

  @override
  String get appearanceSection => 'Aspetto';

  @override
  String get languageSection => 'Lingua';

  @override
  String get storageSection => 'Archiviazione';

  @override
  String get themeMode => 'Tema';

  @override
  String get themeDark => 'Scuro';

  @override
  String get themeLight => 'Chiaro';

  @override
  String get themeSystem => 'Predefinito di sistema';

  @override
  String get translateLyrics => 'Traduci';

  @override
  String get translating => 'Traduzione in corso...';

  @override
  String get translateTo => 'Traduci in';

  @override
  String get translateError => 'Traduzione fallita';

  @override
  String get originalLyrics => 'Originale';

  @override
  String get translatedLyrics => 'Traduzione';

  @override
  String get clearCache => 'Svuota cache';

  @override
  String get cacheCleared => 'Cache svuotata';

  @override
  String get songCache => 'Cache dei brani';

  @override
  String get songCacheSubtitle =>
      'Aggiornata una volta al giorno e usata offline';

  @override
  String get showOriginal => 'Mostra originale';

  @override
  String get translationDisclaimer =>
      'La traduzione potrebbe essere imprecisa e contenere errori';

  @override
  String get tooltipShare => 'Condividi';

  @override
  String get shareLinkCopied => 'Link copiato!';

  @override
  String get downloadsHeader => 'Download';

  @override
  String get noDownloads => 'Nessun brano scaricato';

  @override
  String get downloadRemoved => 'Rimosso dai download';

  @override
  String get navLive => 'Live';

  @override
  String get liveListening => 'Ascolto dal vivo';

  @override
  String get createRoom => 'Avvia party di ascolto';

  @override
  String get joinRoom => 'Unisciti a una stanza';

  @override
  String get roomCode => 'Codice stanza';

  @override
  String get enterRoomCode => 'Inserisci il codice invito';

  @override
  String get participants => 'Partecipanti';

  @override
  String get noParticipants => 'Nessun partecipante ancora';

  @override
  String get host => 'Host';

  @override
  String get nowPlayingLabel => 'IN RIPRODUZIONE';

  @override
  String get noSongPlaying => 'Nessun brano selezionato';

  @override
  String get leaveRoom => 'Esci';

  @override
  String get endRoom => 'Termina party';

  @override
  String get endRoomConfirm =>
      'Questo terminerà il party per tutti gli ascoltatori.';

  @override
  String get syncNow => 'Sincronizza ora';

  @override
  String get inviteCode => 'CODICE INVITO';

  @override
  String get roomCodeCopied => 'Codice copiato!';

  @override
  String get hostControls => 'CONTROLLI HOST';

  @override
  String get transferHost => 'Rendi host';

  @override
  String get roomEnded => 'Il party di ascolto è terminato';

  @override
  String get controlledByHost => 'Controllato dall\'host';

  @override
  String get menuSongInfo => 'Info brano';

  @override
  String get downloadAll => 'Scarica tutto';

  @override
  String get deleteAllDownloads => 'Elimina tutti i download';

  @override
  String get allDownloadsRemoved => 'Tutti i download eliminati';

  @override
  String get downloadingActive => 'Download in corso';

  @override
  String get aboutSection => 'Informazioni';

  @override
  String get githubReleases => 'GitHub Releases';

  @override
  String get updateAvailable => 'Aggiornamento disponibile';

  @override
  String get roomChat => 'Chat';

  @override
  String get chatHint => 'Messaggio…';

  @override
  String get chatSend => 'Invia';

  @override
  String get recentRooms => 'Stanze recenti';

  @override
  String get rejoin => 'Rientra';

  @override
  String get continueListening => 'Continua ad ascoltare';

  @override
  String get onThisDay => 'In questo giorno';

  @override
  String get editLyricsLrc => 'Modifica testo sincronizzato (LRC)';

  @override
  String get lyricsLrcHint =>
      'Incolla qui il testo in formato LRC, es.\n[00:12.30] Prima riga';

  @override
  String get save => 'Salva';

  @override
  String get shareAsImage => 'Condividi come immagine';

  @override
  String get lyricsSaved => 'Testo salvato';

  @override
  String get lyricsSaveError => 'Impossibile salvare il testo';

  @override
  String get syncLyricsTool => 'Sincronizza riga per riga';

  @override
  String get syncLyricsHelp =>
      'Riproduci il brano e tocca il pulsante esattamente quando inizia ogni riga. Tocca una riga per selezionarla, tocca il suo tempo per saltare lì.';

  @override
  String get syncSetTime => 'Imposta tempo';

  @override
  String get syncUndo => 'Annulla';

  @override
  String get syncDone => 'Fatto';

  @override
  String get syncPlaySongHint => 'Riproduci questo brano per sincronizzarti';

  @override
  String get syncPlaySong => 'Riproduci brano';

  @override
  String get syncNoLines =>
      'Scrivi o incolla prima le righe del testo (una per riga), poi apri lo strumento.';

  @override
  String syncProgress(int done, int total) {
    return '$done di $total righe sincronizzate';
  }

  @override
  String get syncClearTime => 'Cancella tempo';

  @override
  String get smartPlaylists => 'Fatto per te';

  @override
  String get smartMostPlayed => 'Più ascoltati';

  @override
  String get smartMostPlayedDesc => 'I brani che ascolti di più';

  @override
  String get smartForgottenFavorites => 'Preferiti dimenticati';

  @override
  String get smartForgottenFavoritesDesc =>
      'Brani che ti piacciono e non ascolti da un mese';

  @override
  String get smartNeverPlayed => 'Mai ascoltati';

  @override
  String get smartNeverPlayedDesc => 'Brani che non hai ancora sentito';

  @override
  String smartNewThisYear(String year) {
    return 'Novità del $year';
  }

  @override
  String get smartNewThisYearDesc => 'Brani di quest\'anno';

  @override
  String smartGenreMix(String genre) {
    return 'Mix $genre';
  }

  @override
  String get smartGenreMixDesc => 'Tutto dal tuo genere più ascoltato';

  @override
  String get navLocal => 'Sul dispositivo';

  @override
  String get localSongsTab => 'Brani';

  @override
  String get localPlaylistsTab => 'Playlist';

  @override
  String get localScan => 'Scansiona dispositivo';

  @override
  String get localScanning => 'Scansione in corso…';

  @override
  String localScanDone(int count) {
    return '$count nuovi brani trovati';
  }

  @override
  String get localPermissionDenied =>
      'Nessun accesso alla memoria. Consenti l\'accesso nelle impostazioni di sistema.';

  @override
  String get localScanError => 'Scansione non riuscita';

  @override
  String get localEmptyTitle => 'Ancora nessuna musica locale';

  @override
  String get localEmptyBody =>
      'Scansiona il dispositivo per trovare file audio. Restano sul tuo dispositivo, separati dalla musica nel cloud.';

  @override
  String get localSearchHint => 'Cerca sul dispositivo…';

  @override
  String get localUnknownArtist => 'Artista sconosciuto';

  @override
  String get localRename => 'Rinomina';

  @override
  String get localFieldTitle => 'Titolo';

  @override
  String get localFieldArtist => 'Artista';

  @override
  String get localRenameFile => 'Rinomina anche il file sul dispositivo';

  @override
  String get localRenameDone => 'Nome modificato';

  @override
  String get localRenameExists => 'Esiste già un file con questo nome';

  @override
  String get localRenameFailed => 'Impossibile rinominare il file';

  @override
  String get localAddToPlaylist => 'Aggiungi a playlist';

  @override
  String get localNewPlaylist => 'Nuova playlist';

  @override
  String get localPlaylistName => 'Nome playlist';

  @override
  String get localCreate => 'Crea';

  @override
  String get localCancel => 'Annulla';

  @override
  String localAddedToPlaylist(String name) {
    return 'Aggiunto a $name';
  }

  @override
  String localAlreadyInPlaylist(String name) {
    return 'Già in $name';
  }

  @override
  String get localNoPlaylists => 'Ancora nessuna playlist locale';

  @override
  String get localPlaylistEmpty =>
      'Questa playlist è vuota. Aggiungi brani dalla scheda Brani.';

  @override
  String get localNotShareable =>
      'Solo su questo dispositivo — le playlist locali non si possono condividere';

  @override
  String get localRenamePlaylist => 'Rinomina playlist';

  @override
  String get localDeletePlaylist => 'Elimina playlist';

  @override
  String localDeletePlaylistConfirm(String name) {
    return 'Eliminare \"$name\"? I file audio restano sul tuo dispositivo.';
  }

  @override
  String get localRemoveFromPlaylist => 'Rimuovi dalla playlist';

  @override
  String get localPlay => 'Riproduci';

  @override
  String get localShuffle => 'Casuale';

  @override
  String get localOnDevice => 'Su questo dispositivo';

  @override
  String get localIosHint =>
      'Metti i file audio nella cartella Music Player tramite l\'app File, poi scansiona.';

  @override
  String get localExcludeFolder => 'Escludi cartella';

  @override
  String localExcludeFolderConfirm(String folder) {
    return 'Escludere \"$folder\"? I brani in questa cartella e nelle sottocartelle non verranno più mostrati. I file restano sul tuo dispositivo.';
  }

  @override
  String localFolderExcluded(int count) {
    return 'Cartella esclusa — $count brani nascosti';
  }

  @override
  String get localDelete => 'Elimina';

  @override
  String localDeleteTitle(String title) {
    return 'Eliminare \"$title\"?';
  }

  @override
  String get localRemoveFromLibrary => 'Rimuovi dalla libreria';

  @override
  String get localRemoveFromLibraryDesc => 'Il file resta sul tuo dispositivo';

  @override
  String get localDeleteFromDevice => 'Elimina dal dispositivo';

  @override
  String get localDeleteFromDeviceDesc =>
      'Il file viene eliminato definitivamente';

  @override
  String get localRemovedFromLibrary => 'Rimosso dalla libreria';

  @override
  String get localDeletedFromDevice => 'File eliminato dal dispositivo';

  @override
  String get localDeleteFailed => 'Impossibile eliminare il file';

  @override
  String get localSettingsSection => 'Musica locale';

  @override
  String get localFolders => 'Cartelle';

  @override
  String localFoldersDesc(int count) {
    return '$count escluse';
  }

  @override
  String get localFoldersEmpty =>
      'Ancora nessuna cartella — prima scansiona il dispositivo';

  @override
  String get localExcludedLabel => 'Esclusa';

  @override
  String get localHiddenSongs => 'Brani nascosti';

  @override
  String localHiddenSongsDesc(int count) {
    return '$count nascosti';
  }

  @override
  String get localHiddenEmpty => 'Nessun brano nascosto';

  @override
  String get localRestore => 'Ripristina';

  @override
  String get localRestored =>
      'Ripristinato — il brano torna dopo la prossima scansione';
}
