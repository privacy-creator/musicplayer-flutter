// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppL10nEs extends AppL10n {
  AppL10nEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Music Player';

  @override
  String get navSongs => 'Canciones';

  @override
  String get navPlaylists => 'Listas';

  @override
  String get tooltipRefresh => 'Actualizar';

  @override
  String get tooltipShuffleAll => 'Mezclar todo';

  @override
  String get searchHint => 'Buscar canciones...';

  @override
  String get filterLanguage => 'Idioma';

  @override
  String get filterGenre => 'Género';

  @override
  String get allLanguage => 'Todos los idiomas';

  @override
  String get allGenre => 'Todos los géneros';

  @override
  String get noSongsFound => 'No se encontraron canciones';

  @override
  String get offlineBanner => 'Sin conexión — canciones en caché';

  @override
  String get noInternet => 'Sin conexión a internet';

  @override
  String addedToQueue(String title) {
    return '$title añadida a la cola';
  }

  @override
  String get tooltipDownload => 'Guardar sin conexión';

  @override
  String get tooltipDeleteDownload => 'Eliminar descarga';

  @override
  String get offlineBadge => 'Disponible sin conexión';

  @override
  String get btnAddToQueue => 'Añadir a la cola';

  @override
  String get likedSongs => 'Me gusta';

  @override
  String get noLikedSongs => 'Aún no hay canciones con me gusta';

  @override
  String get tooltipLike => 'Me gusta';

  @override
  String get tooltipUnlike => 'Quitar me gusta';

  @override
  String get recentlyPlayed => 'Reproducido recientemente';

  @override
  String get tooltipSleepTimer => 'Temporizador de apagado';

  @override
  String get sleepTimerOff => 'Desactivar temporizador';

  @override
  String get playbackSection => 'Reproducción';

  @override
  String get shuffleContinueAll => 'Continuar con todas las canciones';

  @override
  String get shuffleContinueAllSubtitle =>
      'Cuando el modo aleatorio haya reproducido todas las canciones de una categoría, continuar con toda tu biblioteca';

  @override
  String get crossfade => 'Crossfade';

  @override
  String get crossfadeSubtitle =>
      'Atenúa el final de una canción y sube el volumen de la siguiente';

  @override
  String get crossfadeDuration => 'Duración del crossfade';

  @override
  String songAdded(String title) {
    return '$title añadida';
  }

  @override
  String get queue => 'Cola';

  @override
  String get lyrics => 'Letra';

  @override
  String get btnPlay => 'Reproducir';

  @override
  String get btnPause => 'Pausar';

  @override
  String get nowPlaying => 'Reproduciendo ahora';

  @override
  String get tooltipQueue => 'Cola';

  @override
  String get clearQueue => 'Vaciar cola';

  @override
  String get emptyQueue => 'No hay canciones en la cola';

  @override
  String get sectionNowPlaying => 'Reproduciendo ahora';

  @override
  String sectionQueue(int count) {
    return 'Cola ($count)';
  }

  @override
  String get sectionUpNext => 'A continuación';

  @override
  String get adminLogin => 'Admin Login';

  @override
  String get adminSubtitle => 'Solo para administradores';

  @override
  String get tooltipAdminLogout => 'Cerrar sesión admin';

  @override
  String get tooltipAdminLogin => 'Admin login';

  @override
  String get hintEmail => 'Correo electrónico';

  @override
  String get hintPassword => 'Contraseña';

  @override
  String get btnSignIn => 'Iniciar sesión';

  @override
  String get errorFillAll => 'Por favor complete todos los campos';

  @override
  String get mfaTotp => 'Ingresa tu código de autenticación';

  @override
  String get mfaEmail => 'Ingresa el código enviado a tu correo';

  @override
  String get hint6digit => 'Código de 6 dígitos';

  @override
  String get btnVerify => 'Verificar';

  @override
  String get backToLogin => '← Volver al inicio de sesión';

  @override
  String get noPlaylists => 'Aún no hay listas';

  @override
  String songCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count canciones',
      one: '1 canción',
    );
    return '$_temp0';
  }

  @override
  String get tooltipPlayAll => 'Reproducir todo';

  @override
  String get tooltipShuffle => 'Mezclar';

  @override
  String get noSongsInPlaylist => 'No hay canciones en esta lista';

  @override
  String get errorCannotLoad => 'No se pudo cargar la canción';

  @override
  String get languagePicker => 'Idioma';

  @override
  String get langNl => 'Holandés';

  @override
  String get langEn => 'Inglés';

  @override
  String get langEs => 'Español';

  @override
  String get langDe => 'Alemán';

  @override
  String get langIt => 'Italiano';

  @override
  String get navSettings => 'Configuración';

  @override
  String get settingsTitle => 'Configuración';

  @override
  String get appearanceSection => 'Apariencia';

  @override
  String get languageSection => 'Idioma';

  @override
  String get storageSection => 'Almacenamiento';

  @override
  String get themeMode => 'Tema';

  @override
  String get themeDark => 'Oscuro';

  @override
  String get themeLight => 'Claro';

  @override
  String get themeSystem => 'Predeterminado del sistema';

  @override
  String get translateLyrics => 'Traducir';

  @override
  String get translating => 'Traduciendo...';

  @override
  String get translateTo => 'Traducir a';

  @override
  String get translateError => 'Error de traducción';

  @override
  String get originalLyrics => 'Original';

  @override
  String get translatedLyrics => 'Traducción';

  @override
  String get clearCache => 'Limpiar caché';

  @override
  String get cacheCleared => 'Caché eliminado';

  @override
  String get songCache => 'Caché de canciones';

  @override
  String get songCacheSubtitle =>
      'Se actualiza una vez al día y se usa sin conexión';

  @override
  String get showOriginal => 'Mostrar original';

  @override
  String get translationDisclaimer =>
      'La traducción puede ser inexacta y contener errores';

  @override
  String get tooltipShare => 'Compartir';

  @override
  String get shareLinkCopied => '¡Enlace copiado!';

  @override
  String get downloadsHeader => 'Descargas';

  @override
  String get noDownloads => 'Sin canciones descargadas';

  @override
  String get downloadRemoved => 'Eliminado de las descargas';

  @override
  String get navLive => 'En vivo';

  @override
  String get liveListening => 'Escucha en vivo';

  @override
  String get createRoom => 'Iniciar fiesta de escucha';

  @override
  String get joinRoom => 'Unirse a una sala';

  @override
  String get roomCode => 'Código de sala';

  @override
  String get enterRoomCode => 'Ingresa el código de invitación';

  @override
  String get participants => 'Participantes';

  @override
  String get noParticipants => 'Aún no hay participantes';

  @override
  String get host => 'Anfitrión';

  @override
  String get nowPlayingLabel => 'REPRODUCIENDO AHORA';

  @override
  String get noSongPlaying => 'Ninguna canción seleccionada';

  @override
  String get leaveRoom => 'Salir';

  @override
  String get endRoom => 'Terminar fiesta';

  @override
  String get endRoomConfirm =>
      'Esto terminará la fiesta para todos los oyentes.';

  @override
  String get syncNow => 'Sincronizar ahora';

  @override
  String get inviteCode => 'CÓDIGO DE INVITACIÓN';

  @override
  String get roomCodeCopied => '¡Código copiado!';

  @override
  String get hostControls => 'CONTROLES DEL ANFITRIÓN';

  @override
  String get transferHost => 'Hacer anfitrión';

  @override
  String get roomEnded => 'La fiesta de escucha ha terminado';

  @override
  String get controlledByHost => 'Controlado por el anfitrión';

  @override
  String get menuSongInfo => 'Info de la canción';

  @override
  String get downloadAll => 'Descargar todo';

  @override
  String get deleteAllDownloads => 'Eliminar todas las descargas';

  @override
  String get allDownloadsRemoved => 'Todas las descargas eliminadas';

  @override
  String get downloadingActive => 'Descargando';

  @override
  String get aboutSection => 'Acerca de';

  @override
  String get githubReleases => 'GitHub Releases';

  @override
  String get updateAvailable => 'Actualización disponible';

  @override
  String get roomChat => 'Chat';

  @override
  String get chatHint => 'Mensaje…';

  @override
  String get chatSend => 'Enviar';

  @override
  String get recentRooms => 'Salas recientes';

  @override
  String get rejoin => 'Volver a unirse';

  @override
  String get continueListening => 'Seguir escuchando';

  @override
  String get onThisDay => 'Un día como hoy';

  @override
  String get editLyricsLrc => 'Editar letra sincronizada (LRC)';

  @override
  String get lyricsLrcHint =>
      'Pega aquí la letra en formato LRC, p. ej.\n[00:12.30] Primera línea';

  @override
  String get save => 'Guardar';

  @override
  String get shareAsImage => 'Compartir como imagen';

  @override
  String get lyricsSaved => 'Letra guardada';

  @override
  String get lyricsSaveError => 'No se pudo guardar la letra';

  @override
  String get syncLyricsTool => 'Sincronizar línea a línea';

  @override
  String get syncLyricsHelp =>
      'Reproduce la canción y pulsa el botón justo cuando empiece cada línea. Toca una línea para seleccionarla y toca su tiempo para saltar allí.';

  @override
  String get syncSetTime => 'Marcar tiempo';

  @override
  String get syncUndo => 'Deshacer';

  @override
  String get syncDone => 'Listo';

  @override
  String get syncPlaySongHint =>
      'Reproduce esta canción para sincronizar con ella';

  @override
  String get syncPlaySong => 'Reproducir canción';

  @override
  String get syncNoLines =>
      'Escribe o pega primero las líneas de la letra (una por línea) y luego abre la herramienta.';

  @override
  String syncProgress(int done, int total) {
    return '$done de $total líneas sincronizadas';
  }

  @override
  String get syncClearTime => 'Borrar tiempo';

  @override
  String get smartPlaylists => 'Hecho para ti';

  @override
  String get smartMostPlayed => 'Más escuchadas';

  @override
  String get smartMostPlayedDesc => 'Las canciones que más escuchas';

  @override
  String get smartForgottenFavorites => 'Favoritas olvidadas';

  @override
  String get smartForgottenFavoritesDesc =>
      'Canciones que te gustan y no escuchas desde hace un mes';

  @override
  String get smartNeverPlayed => 'Nunca escuchadas';

  @override
  String get smartNeverPlayedDesc => 'Canciones que aún no has escuchado';

  @override
  String smartNewThisYear(String year) {
    return 'Novedades de $year';
  }

  @override
  String get smartNewThisYearDesc => 'Canciones de este año';

  @override
  String smartGenreMix(String genre) {
    return 'Mix de $genre';
  }

  @override
  String get smartGenreMixDesc => 'Todo de tu género más escuchado';

  @override
  String get navLocal => 'En el dispositivo';

  @override
  String get localSongsTab => 'Canciones';

  @override
  String get localPlaylistsTab => 'Listas';

  @override
  String get localScan => 'Escanear dispositivo';

  @override
  String get localScanning => 'Escaneando…';

  @override
  String localScanDone(int count) {
    return '$count canciones nuevas encontradas';
  }

  @override
  String get localPermissionDenied =>
      'Sin acceso al almacenamiento. Permite el acceso en los ajustes del sistema.';

  @override
  String get localScanError => 'Error al escanear';

  @override
  String get localEmptyTitle => 'Aún no hay música local';

  @override
  String get localEmptyBody =>
      'Escanea tu dispositivo para encontrar archivos de audio. Se quedan en tu dispositivo y separados de la música en la nube.';

  @override
  String get localSearchHint => 'Buscar en el dispositivo…';

  @override
  String get localUnknownArtist => 'Artista desconocido';

  @override
  String get localRename => 'Cambiar nombre';

  @override
  String get localFieldTitle => 'Título';

  @override
  String get localFieldArtist => 'Artista';

  @override
  String get localRenameFile =>
      'Cambiar también el nombre del archivo en el dispositivo';

  @override
  String get localRenameDone => 'Nombre cambiado';

  @override
  String get localRenameExists => 'Ya existe un archivo con este nombre';

  @override
  String get localRenameFailed => 'No se pudo cambiar el nombre del archivo';

  @override
  String get localAddToPlaylist => 'Añadir a lista';

  @override
  String get localNewPlaylist => 'Nueva lista';

  @override
  String get localPlaylistName => 'Nombre de la lista';

  @override
  String get localCreate => 'Crear';

  @override
  String get localCancel => 'Cancelar';

  @override
  String localAddedToPlaylist(String name) {
    return 'Añadida a $name';
  }

  @override
  String localAlreadyInPlaylist(String name) {
    return 'Ya está en $name';
  }

  @override
  String get localNoPlaylists => 'Aún no hay listas locales';

  @override
  String get localPlaylistEmpty =>
      'Esta lista está vacía. Añade canciones desde la pestaña Canciones.';

  @override
  String get localNotShareable =>
      'Solo en este dispositivo — las listas locales no se pueden compartir';

  @override
  String get localRenamePlaylist => 'Cambiar nombre de la lista';

  @override
  String get localDeletePlaylist => 'Eliminar lista';

  @override
  String localDeletePlaylistConfirm(String name) {
    return '¿Eliminar \"$name\"? Los archivos de audio se quedan en tu dispositivo.';
  }

  @override
  String get localRemoveFromPlaylist => 'Quitar de la lista';

  @override
  String get localPlay => 'Reproducir';

  @override
  String get localShuffle => 'Aleatorio';

  @override
  String get localOnDevice => 'En este dispositivo';

  @override
  String get localIosHint =>
      'Pon archivos de audio en la carpeta Music Player con la app Archivos y luego escanea.';

  @override
  String get localExcludeFolder => 'Excluir carpeta';

  @override
  String localExcludeFolderConfirm(String folder) {
    return '¿Excluir \"$folder\"? Las canciones de esta carpeta y sus subcarpetas ya no se mostrarán. Los archivos se quedan en tu dispositivo.';
  }

  @override
  String localFolderExcluded(int count) {
    return 'Carpeta excluida — $count canciones ocultas';
  }

  @override
  String get localDelete => 'Eliminar';

  @override
  String localDeleteTitle(String title) {
    return '¿Eliminar \"$title\"?';
  }

  @override
  String get localRemoveFromLibrary => 'Quitar de la biblioteca';

  @override
  String get localRemoveFromLibraryDesc =>
      'El archivo se queda en tu dispositivo';

  @override
  String get localDeleteFromDevice => 'Eliminar del dispositivo';

  @override
  String get localDeleteFromDeviceDesc =>
      'El archivo se elimina definitivamente';

  @override
  String get localRemovedFromLibrary => 'Quitada de la biblioteca';

  @override
  String get localDeletedFromDevice => 'Archivo eliminado del dispositivo';

  @override
  String get localDeleteFailed => 'No se pudo eliminar el archivo';

  @override
  String get localSettingsSection => 'Música local';

  @override
  String get localFolders => 'Carpetas';

  @override
  String localFoldersDesc(int count) {
    return '$count excluidas';
  }

  @override
  String get localFoldersEmpty =>
      'Aún no hay carpetas — escanea primero tu dispositivo';

  @override
  String get localExcludedLabel => 'Excluida';

  @override
  String get localHiddenSongs => 'Canciones ocultas';

  @override
  String localHiddenSongsDesc(int count) {
    return '$count ocultas';
  }

  @override
  String get localHiddenEmpty => 'No hay canciones ocultas';

  @override
  String get localRestore => 'Restaurar';

  @override
  String get localRestored =>
      'Restaurada — la canción vuelve tras el próximo escaneo';
}
