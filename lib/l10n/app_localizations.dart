import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_it.dart';
import 'app_localizations_nl.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppL10n
/// returned by `AppL10n.of(context)`.
///
/// Applications need to include `AppL10n.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppL10n.localizationsDelegates,
///   supportedLocales: AppL10n.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppL10n.supportedLocales
/// property.
abstract class AppL10n {
  AppL10n(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppL10n? of(BuildContext context) {
    return Localizations.of<AppL10n>(context, AppL10n);
  }

  static const LocalizationsDelegate<AppL10n> delegate = _AppL10nDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('nl'),
    Locale('en'),
    Locale('es'),
    Locale('de'),
    Locale('it'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Music Player'**
  String get appTitle;

  /// No description provided for @navSongs.
  ///
  /// In en, this message translates to:
  /// **'Songs'**
  String get navSongs;

  /// No description provided for @navPlaylists.
  ///
  /// In en, this message translates to:
  /// **'Playlists'**
  String get navPlaylists;

  /// No description provided for @tooltipRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get tooltipRefresh;

  /// No description provided for @tooltipShuffleAll.
  ///
  /// In en, this message translates to:
  /// **'Shuffle all'**
  String get tooltipShuffleAll;

  /// No description provided for @searchHint.
  ///
  /// In en, this message translates to:
  /// **'Search songs...'**
  String get searchHint;

  /// No description provided for @filterLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get filterLanguage;

  /// No description provided for @filterGenre.
  ///
  /// In en, this message translates to:
  /// **'Genre'**
  String get filterGenre;

  /// No description provided for @allLanguage.
  ///
  /// In en, this message translates to:
  /// **'All languages'**
  String get allLanguage;

  /// No description provided for @allGenre.
  ///
  /// In en, this message translates to:
  /// **'All genres'**
  String get allGenre;

  /// No description provided for @noSongsFound.
  ///
  /// In en, this message translates to:
  /// **'No songs found'**
  String get noSongsFound;

  /// No description provided for @offlineBanner.
  ///
  /// In en, this message translates to:
  /// **'Offline — cached songs'**
  String get offlineBanner;

  /// No description provided for @noInternet.
  ///
  /// In en, this message translates to:
  /// **'No internet connection'**
  String get noInternet;

  /// No description provided for @addedToQueue.
  ///
  /// In en, this message translates to:
  /// **'{title} added to queue'**
  String addedToQueue(String title);

  /// No description provided for @tooltipDownload.
  ///
  /// In en, this message translates to:
  /// **'Save offline'**
  String get tooltipDownload;

  /// No description provided for @tooltipDeleteDownload.
  ///
  /// In en, this message translates to:
  /// **'Remove download'**
  String get tooltipDeleteDownload;

  /// No description provided for @offlineBadge.
  ///
  /// In en, this message translates to:
  /// **'Available offline'**
  String get offlineBadge;

  /// No description provided for @btnAddToQueue.
  ///
  /// In en, this message translates to:
  /// **'Add to queue'**
  String get btnAddToQueue;

  /// No description provided for @likedSongs.
  ///
  /// In en, this message translates to:
  /// **'Liked Songs'**
  String get likedSongs;

  /// No description provided for @noLikedSongs.
  ///
  /// In en, this message translates to:
  /// **'No liked songs yet'**
  String get noLikedSongs;

  /// No description provided for @tooltipLike.
  ///
  /// In en, this message translates to:
  /// **'Like'**
  String get tooltipLike;

  /// No description provided for @tooltipUnlike.
  ///
  /// In en, this message translates to:
  /// **'Remove like'**
  String get tooltipUnlike;

  /// No description provided for @recentlyPlayed.
  ///
  /// In en, this message translates to:
  /// **'Recently played'**
  String get recentlyPlayed;

  /// No description provided for @tooltipSleepTimer.
  ///
  /// In en, this message translates to:
  /// **'Sleep timer'**
  String get tooltipSleepTimer;

  /// No description provided for @sleepTimerOff.
  ///
  /// In en, this message translates to:
  /// **'Turn off timer'**
  String get sleepTimerOff;

  /// No description provided for @playbackSection.
  ///
  /// In en, this message translates to:
  /// **'Playback'**
  String get playbackSection;

  /// No description provided for @shuffleContinueAll.
  ///
  /// In en, this message translates to:
  /// **'Continue with all songs'**
  String get shuffleContinueAll;

  /// No description provided for @shuffleContinueAllSubtitle.
  ///
  /// In en, this message translates to:
  /// **'When shuffle has played every song in a category, continue with your whole library'**
  String get shuffleContinueAllSubtitle;

  /// No description provided for @crossfade.
  ///
  /// In en, this message translates to:
  /// **'Crossfade'**
  String get crossfade;

  /// No description provided for @crossfadeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Fade out the end of a track and fade in the next'**
  String get crossfadeSubtitle;

  /// No description provided for @crossfadeDuration.
  ///
  /// In en, this message translates to:
  /// **'Crossfade duration'**
  String get crossfadeDuration;

  /// No description provided for @songAdded.
  ///
  /// In en, this message translates to:
  /// **'{title} added'**
  String songAdded(String title);

  /// No description provided for @queue.
  ///
  /// In en, this message translates to:
  /// **'Queue'**
  String get queue;

  /// No description provided for @lyrics.
  ///
  /// In en, this message translates to:
  /// **'Lyrics'**
  String get lyrics;

  /// No description provided for @btnPlay.
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get btnPlay;

  /// No description provided for @btnPause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get btnPause;

  /// No description provided for @nowPlaying.
  ///
  /// In en, this message translates to:
  /// **'Now playing'**
  String get nowPlaying;

  /// No description provided for @tooltipQueue.
  ///
  /// In en, this message translates to:
  /// **'Queue'**
  String get tooltipQueue;

  /// No description provided for @clearQueue.
  ///
  /// In en, this message translates to:
  /// **'Clear queue'**
  String get clearQueue;

  /// No description provided for @emptyQueue.
  ///
  /// In en, this message translates to:
  /// **'No songs in the queue'**
  String get emptyQueue;

  /// No description provided for @sectionNowPlaying.
  ///
  /// In en, this message translates to:
  /// **'Now playing'**
  String get sectionNowPlaying;

  /// No description provided for @sectionQueue.
  ///
  /// In en, this message translates to:
  /// **'Queue ({count})'**
  String sectionQueue(int count);

  /// No description provided for @sectionUpNext.
  ///
  /// In en, this message translates to:
  /// **'Up next'**
  String get sectionUpNext;

  /// No description provided for @adminLogin.
  ///
  /// In en, this message translates to:
  /// **'Admin Login'**
  String get adminLogin;

  /// No description provided for @adminSubtitle.
  ///
  /// In en, this message translates to:
  /// **'For administrators only'**
  String get adminSubtitle;

  /// No description provided for @tooltipAdminLogout.
  ///
  /// In en, this message translates to:
  /// **'Admin logout'**
  String get tooltipAdminLogout;

  /// No description provided for @tooltipAdminLogin.
  ///
  /// In en, this message translates to:
  /// **'Admin login'**
  String get tooltipAdminLogin;

  /// No description provided for @hintEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get hintEmail;

  /// No description provided for @hintPassword.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get hintPassword;

  /// No description provided for @btnSignIn.
  ///
  /// In en, this message translates to:
  /// **'Sign In'**
  String get btnSignIn;

  /// No description provided for @errorFillAll.
  ///
  /// In en, this message translates to:
  /// **'Please fill in all fields'**
  String get errorFillAll;

  /// No description provided for @mfaTotp.
  ///
  /// In en, this message translates to:
  /// **'Enter your authenticator app code'**
  String get mfaTotp;

  /// No description provided for @mfaEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter the code sent to your email'**
  String get mfaEmail;

  /// No description provided for @hint6digit.
  ///
  /// In en, this message translates to:
  /// **'6-digit code'**
  String get hint6digit;

  /// No description provided for @btnVerify.
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get btnVerify;

  /// No description provided for @backToLogin.
  ///
  /// In en, this message translates to:
  /// **'← Back to login'**
  String get backToLogin;

  /// No description provided for @noPlaylists.
  ///
  /// In en, this message translates to:
  /// **'No playlists yet'**
  String get noPlaylists;

  /// No description provided for @songCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 song} other{{count} songs}}'**
  String songCount(int count);

  /// No description provided for @tooltipPlayAll.
  ///
  /// In en, this message translates to:
  /// **'Play all'**
  String get tooltipPlayAll;

  /// No description provided for @tooltipShuffle.
  ///
  /// In en, this message translates to:
  /// **'Shuffle'**
  String get tooltipShuffle;

  /// No description provided for @noSongsInPlaylist.
  ///
  /// In en, this message translates to:
  /// **'No songs in this playlist'**
  String get noSongsInPlaylist;

  /// No description provided for @errorCannotLoad.
  ///
  /// In en, this message translates to:
  /// **'Song could not be loaded'**
  String get errorCannotLoad;

  /// No description provided for @languagePicker.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languagePicker;

  /// No description provided for @langNl.
  ///
  /// In en, this message translates to:
  /// **'Dutch'**
  String get langNl;

  /// No description provided for @langEn.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get langEn;

  /// No description provided for @langEs.
  ///
  /// In en, this message translates to:
  /// **'Spanish'**
  String get langEs;

  /// No description provided for @langDe.
  ///
  /// In en, this message translates to:
  /// **'German'**
  String get langDe;

  /// No description provided for @langIt.
  ///
  /// In en, this message translates to:
  /// **'Italian'**
  String get langIt;

  /// No description provided for @navSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navSettings;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @appearanceSection.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearanceSection;

  /// No description provided for @languageSection.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageSection;

  /// No description provided for @storageSection.
  ///
  /// In en, this message translates to:
  /// **'Storage'**
  String get storageSection;

  /// No description provided for @themeMode.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get themeMode;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get themeSystem;

  /// No description provided for @translateLyrics.
  ///
  /// In en, this message translates to:
  /// **'Translate'**
  String get translateLyrics;

  /// No description provided for @translating.
  ///
  /// In en, this message translates to:
  /// **'Translating...'**
  String get translating;

  /// No description provided for @translateTo.
  ///
  /// In en, this message translates to:
  /// **'Translate to'**
  String get translateTo;

  /// No description provided for @translateError.
  ///
  /// In en, this message translates to:
  /// **'Translation failed'**
  String get translateError;

  /// No description provided for @originalLyrics.
  ///
  /// In en, this message translates to:
  /// **'Original'**
  String get originalLyrics;

  /// No description provided for @translatedLyrics.
  ///
  /// In en, this message translates to:
  /// **'Translation'**
  String get translatedLyrics;

  /// No description provided for @clearCache.
  ///
  /// In en, this message translates to:
  /// **'Clear cache'**
  String get clearCache;

  /// No description provided for @cacheCleared.
  ///
  /// In en, this message translates to:
  /// **'Cache cleared'**
  String get cacheCleared;

  /// No description provided for @songCache.
  ///
  /// In en, this message translates to:
  /// **'Song list cache'**
  String get songCache;

  /// No description provided for @songCacheSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Refreshed once a day and used when offline'**
  String get songCacheSubtitle;

  /// No description provided for @showOriginal.
  ///
  /// In en, this message translates to:
  /// **'Show original'**
  String get showOriginal;

  /// No description provided for @translationDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Translation may be inaccurate and contain errors'**
  String get translationDisclaimer;

  /// No description provided for @tooltipShare.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get tooltipShare;

  /// No description provided for @shareLinkCopied.
  ///
  /// In en, this message translates to:
  /// **'Link copied!'**
  String get shareLinkCopied;

  /// No description provided for @downloadsHeader.
  ///
  /// In en, this message translates to:
  /// **'Downloads'**
  String get downloadsHeader;

  /// No description provided for @noDownloads.
  ///
  /// In en, this message translates to:
  /// **'No downloaded songs'**
  String get noDownloads;

  /// No description provided for @downloadRemoved.
  ///
  /// In en, this message translates to:
  /// **'Removed from downloads'**
  String get downloadRemoved;

  /// No description provided for @navLive.
  ///
  /// In en, this message translates to:
  /// **'Live'**
  String get navLive;

  /// No description provided for @liveListening.
  ///
  /// In en, this message translates to:
  /// **'Live Listening'**
  String get liveListening;

  /// No description provided for @createRoom.
  ///
  /// In en, this message translates to:
  /// **'Start Listening Party'**
  String get createRoom;

  /// No description provided for @joinRoom.
  ///
  /// In en, this message translates to:
  /// **'Join a Room'**
  String get joinRoom;

  /// No description provided for @roomCode.
  ///
  /// In en, this message translates to:
  /// **'Room Code'**
  String get roomCode;

  /// No description provided for @enterRoomCode.
  ///
  /// In en, this message translates to:
  /// **'Enter invite code'**
  String get enterRoomCode;

  /// No description provided for @participants.
  ///
  /// In en, this message translates to:
  /// **'Participants'**
  String get participants;

  /// No description provided for @noParticipants.
  ///
  /// In en, this message translates to:
  /// **'No participants yet'**
  String get noParticipants;

  /// No description provided for @host.
  ///
  /// In en, this message translates to:
  /// **'Host'**
  String get host;

  /// No description provided for @nowPlayingLabel.
  ///
  /// In en, this message translates to:
  /// **'NOW PLAYING'**
  String get nowPlayingLabel;

  /// No description provided for @noSongPlaying.
  ///
  /// In en, this message translates to:
  /// **'No song selected'**
  String get noSongPlaying;

  /// No description provided for @leaveRoom.
  ///
  /// In en, this message translates to:
  /// **'Leave'**
  String get leaveRoom;

  /// No description provided for @endRoom.
  ///
  /// In en, this message translates to:
  /// **'End Party'**
  String get endRoom;

  /// No description provided for @endRoomConfirm.
  ///
  /// In en, this message translates to:
  /// **'This will end the party for all listeners.'**
  String get endRoomConfirm;

  /// No description provided for @syncNow.
  ///
  /// In en, this message translates to:
  /// **'Sync Now'**
  String get syncNow;

  /// No description provided for @inviteCode.
  ///
  /// In en, this message translates to:
  /// **'INVITE CODE'**
  String get inviteCode;

  /// No description provided for @roomCodeCopied.
  ///
  /// In en, this message translates to:
  /// **'Room code copied!'**
  String get roomCodeCopied;

  /// No description provided for @hostControls.
  ///
  /// In en, this message translates to:
  /// **'HOST CONTROLS'**
  String get hostControls;

  /// No description provided for @transferHost.
  ///
  /// In en, this message translates to:
  /// **'Make host'**
  String get transferHost;

  /// No description provided for @roomEnded.
  ///
  /// In en, this message translates to:
  /// **'The listening party has ended'**
  String get roomEnded;

  /// No description provided for @controlledByHost.
  ///
  /// In en, this message translates to:
  /// **'Controlled by host'**
  String get controlledByHost;

  /// No description provided for @menuSongInfo.
  ///
  /// In en, this message translates to:
  /// **'Song info'**
  String get menuSongInfo;

  /// No description provided for @downloadAll.
  ///
  /// In en, this message translates to:
  /// **'Download all'**
  String get downloadAll;

  /// No description provided for @deleteAllDownloads.
  ///
  /// In en, this message translates to:
  /// **'Delete all downloads'**
  String get deleteAllDownloads;

  /// No description provided for @allDownloadsRemoved.
  ///
  /// In en, this message translates to:
  /// **'All downloads removed'**
  String get allDownloadsRemoved;

  /// No description provided for @downloadingActive.
  ///
  /// In en, this message translates to:
  /// **'Downloading'**
  String get downloadingActive;

  /// No description provided for @aboutSection.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get aboutSection;

  /// No description provided for @githubReleases.
  ///
  /// In en, this message translates to:
  /// **'GitHub Releases'**
  String get githubReleases;

  /// No description provided for @updateAvailable.
  ///
  /// In en, this message translates to:
  /// **'Update available'**
  String get updateAvailable;

  /// No description provided for @roomChat.
  ///
  /// In en, this message translates to:
  /// **'Chat'**
  String get roomChat;

  /// No description provided for @chatHint.
  ///
  /// In en, this message translates to:
  /// **'Message…'**
  String get chatHint;

  /// No description provided for @chatSend.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get chatSend;

  /// No description provided for @recentRooms.
  ///
  /// In en, this message translates to:
  /// **'Recent rooms'**
  String get recentRooms;

  /// No description provided for @rejoin.
  ///
  /// In en, this message translates to:
  /// **'Rejoin'**
  String get rejoin;

  /// No description provided for @continueListening.
  ///
  /// In en, this message translates to:
  /// **'Continue listening'**
  String get continueListening;

  /// No description provided for @onThisDay.
  ///
  /// In en, this message translates to:
  /// **'On this day'**
  String get onThisDay;

  /// No description provided for @editLyricsLrc.
  ///
  /// In en, this message translates to:
  /// **'Edit synced lyrics (LRC)'**
  String get editLyricsLrc;

  /// No description provided for @lyricsLrcHint.
  ///
  /// In en, this message translates to:
  /// **'Paste LRC-formatted lyrics here, e.g.\n[00:12.30] First line'**
  String get lyricsLrcHint;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @shareAsImage.
  ///
  /// In en, this message translates to:
  /// **'Share as image'**
  String get shareAsImage;

  /// No description provided for @lyricsSaved.
  ///
  /// In en, this message translates to:
  /// **'Lyrics saved'**
  String get lyricsSaved;

  /// No description provided for @lyricsSaveError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save lyrics'**
  String get lyricsSaveError;

  /// No description provided for @syncLyricsTool.
  ///
  /// In en, this message translates to:
  /// **'Sync line by line'**
  String get syncLyricsTool;

  /// No description provided for @syncLyricsHelp.
  ///
  /// In en, this message translates to:
  /// **'Play the song and tap the button exactly when each line starts. Tap a line to select it, tap its time to jump there.'**
  String get syncLyricsHelp;

  /// No description provided for @syncSetTime.
  ///
  /// In en, this message translates to:
  /// **'Set time'**
  String get syncSetTime;

  /// No description provided for @syncUndo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get syncUndo;

  /// No description provided for @syncDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get syncDone;

  /// No description provided for @syncPlaySongHint.
  ///
  /// In en, this message translates to:
  /// **'Play this song to sync along with it'**
  String get syncPlaySongHint;

  /// No description provided for @syncPlaySong.
  ///
  /// In en, this message translates to:
  /// **'Play song'**
  String get syncPlaySong;

  /// No description provided for @syncNoLines.
  ///
  /// In en, this message translates to:
  /// **'Type or paste the lyric lines first (one per line), then open the sync tool.'**
  String get syncNoLines;

  /// No description provided for @syncProgress.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} lines synced'**
  String syncProgress(int done, int total);

  /// No description provided for @syncClearTime.
  ///
  /// In en, this message translates to:
  /// **'Clear time'**
  String get syncClearTime;

  /// No description provided for @smartPlaylists.
  ///
  /// In en, this message translates to:
  /// **'Made for you'**
  String get smartPlaylists;

  /// No description provided for @smartMostPlayed.
  ///
  /// In en, this message translates to:
  /// **'Most played'**
  String get smartMostPlayed;

  /// No description provided for @smartMostPlayedDesc.
  ///
  /// In en, this message translates to:
  /// **'The songs you play the most'**
  String get smartMostPlayedDesc;

  /// No description provided for @smartForgottenFavorites.
  ///
  /// In en, this message translates to:
  /// **'Forgotten favorites'**
  String get smartForgottenFavorites;

  /// No description provided for @smartForgottenFavoritesDesc.
  ///
  /// In en, this message translates to:
  /// **'Liked songs you haven\'t played in a month'**
  String get smartForgottenFavoritesDesc;

  /// No description provided for @smartNeverPlayed.
  ///
  /// In en, this message translates to:
  /// **'Never played'**
  String get smartNeverPlayed;

  /// No description provided for @smartNeverPlayedDesc.
  ///
  /// In en, this message translates to:
  /// **'Songs you haven\'t heard yet'**
  String get smartNeverPlayedDesc;

  /// No description provided for @smartNewThisYear.
  ///
  /// In en, this message translates to:
  /// **'New in {year}'**
  String smartNewThisYear(String year);

  /// No description provided for @smartNewThisYearDesc.
  ///
  /// In en, this message translates to:
  /// **'Songs released this year'**
  String get smartNewThisYearDesc;

  /// No description provided for @smartGenreMix.
  ///
  /// In en, this message translates to:
  /// **'{genre} mix'**
  String smartGenreMix(String genre);

  /// No description provided for @smartGenreMixDesc.
  ///
  /// In en, this message translates to:
  /// **'Everything from your most played genre'**
  String get smartGenreMixDesc;

  /// No description provided for @navLocal.
  ///
  /// In en, this message translates to:
  /// **'On device'**
  String get navLocal;

  /// No description provided for @localSongsTab.
  ///
  /// In en, this message translates to:
  /// **'Songs'**
  String get localSongsTab;

  /// No description provided for @localPlaylistsTab.
  ///
  /// In en, this message translates to:
  /// **'Playlists'**
  String get localPlaylistsTab;

  /// No description provided for @localScan.
  ///
  /// In en, this message translates to:
  /// **'Scan device'**
  String get localScan;

  /// No description provided for @localScanning.
  ///
  /// In en, this message translates to:
  /// **'Scanning…'**
  String get localScanning;

  /// No description provided for @localScanDone.
  ///
  /// In en, this message translates to:
  /// **'{count} new songs found'**
  String localScanDone(int count);

  /// No description provided for @localPermissionDenied.
  ///
  /// In en, this message translates to:
  /// **'No access to storage. Allow access in the system settings.'**
  String get localPermissionDenied;

  /// No description provided for @localScanError.
  ///
  /// In en, this message translates to:
  /// **'Scanning failed'**
  String get localScanError;

  /// No description provided for @localEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No local music yet'**
  String get localEmptyTitle;

  /// No description provided for @localEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Scan your device to find audio files. They stay on your device and are kept separate from the cloud music.'**
  String get localEmptyBody;

  /// No description provided for @localSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search on device…'**
  String get localSearchHint;

  /// No description provided for @localUnknownArtist.
  ///
  /// In en, this message translates to:
  /// **'Unknown artist'**
  String get localUnknownArtist;

  /// No description provided for @localRename.
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get localRename;

  /// No description provided for @localFieldTitle.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get localFieldTitle;

  /// No description provided for @localFieldArtist.
  ///
  /// In en, this message translates to:
  /// **'Artist'**
  String get localFieldArtist;

  /// No description provided for @localRenameFile.
  ///
  /// In en, this message translates to:
  /// **'Also rename the file on the device'**
  String get localRenameFile;

  /// No description provided for @localRenameDone.
  ///
  /// In en, this message translates to:
  /// **'Name changed'**
  String get localRenameDone;

  /// No description provided for @localRenameExists.
  ///
  /// In en, this message translates to:
  /// **'A file with this name already exists'**
  String get localRenameExists;

  /// No description provided for @localRenameFailed.
  ///
  /// In en, this message translates to:
  /// **'The file could not be renamed'**
  String get localRenameFailed;

  /// No description provided for @localAddToPlaylist.
  ///
  /// In en, this message translates to:
  /// **'Add to playlist'**
  String get localAddToPlaylist;

  /// No description provided for @localNewPlaylist.
  ///
  /// In en, this message translates to:
  /// **'New playlist'**
  String get localNewPlaylist;

  /// No description provided for @localPlaylistName.
  ///
  /// In en, this message translates to:
  /// **'Playlist name'**
  String get localPlaylistName;

  /// No description provided for @localCreate.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get localCreate;

  /// No description provided for @localCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get localCancel;

  /// No description provided for @localAddedToPlaylist.
  ///
  /// In en, this message translates to:
  /// **'Added to {name}'**
  String localAddedToPlaylist(String name);

  /// No description provided for @localAlreadyInPlaylist.
  ///
  /// In en, this message translates to:
  /// **'Already in {name}'**
  String localAlreadyInPlaylist(String name);

  /// No description provided for @localNoPlaylists.
  ///
  /// In en, this message translates to:
  /// **'No local playlists yet'**
  String get localNoPlaylists;

  /// No description provided for @localPlaylistEmpty.
  ///
  /// In en, this message translates to:
  /// **'This playlist is empty. Add songs from the Songs tab.'**
  String get localPlaylistEmpty;

  /// No description provided for @localNotShareable.
  ///
  /// In en, this message translates to:
  /// **'Only on this device — local playlists can\'t be shared'**
  String get localNotShareable;

  /// No description provided for @localRenamePlaylist.
  ///
  /// In en, this message translates to:
  /// **'Rename playlist'**
  String get localRenamePlaylist;

  /// No description provided for @localDeletePlaylist.
  ///
  /// In en, this message translates to:
  /// **'Delete playlist'**
  String get localDeletePlaylist;

  /// No description provided for @localDeletePlaylistConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete \"{name}\"? The audio files stay on your device.'**
  String localDeletePlaylistConfirm(String name);

  /// No description provided for @localRemoveFromPlaylist.
  ///
  /// In en, this message translates to:
  /// **'Remove from playlist'**
  String get localRemoveFromPlaylist;

  /// No description provided for @localPlay.
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get localPlay;

  /// No description provided for @localShuffle.
  ///
  /// In en, this message translates to:
  /// **'Shuffle'**
  String get localShuffle;

  /// No description provided for @localOnDevice.
  ///
  /// In en, this message translates to:
  /// **'On this device'**
  String get localOnDevice;

  /// No description provided for @localIosHint.
  ///
  /// In en, this message translates to:
  /// **'Put audio files in the Music Player folder via the Files app, then scan.'**
  String get localIosHint;

  /// No description provided for @localExcludeFolder.
  ///
  /// In en, this message translates to:
  /// **'Exclude folder'**
  String get localExcludeFolder;

  /// No description provided for @localExcludeFolderConfirm.
  ///
  /// In en, this message translates to:
  /// **'Exclude \"{folder}\"? Songs in this folder and its subfolders will no longer be shown. The files stay on your device.'**
  String localExcludeFolderConfirm(String folder);

  /// No description provided for @localFolderExcluded.
  ///
  /// In en, this message translates to:
  /// **'Folder excluded — {count} songs hidden'**
  String localFolderExcluded(int count);

  /// No description provided for @localDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get localDelete;

  /// No description provided for @localDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete \"{title}\"?'**
  String localDeleteTitle(String title);

  /// No description provided for @localRemoveFromLibrary.
  ///
  /// In en, this message translates to:
  /// **'Remove from library'**
  String get localRemoveFromLibrary;

  /// No description provided for @localRemoveFromLibraryDesc.
  ///
  /// In en, this message translates to:
  /// **'The file stays on your device'**
  String get localRemoveFromLibraryDesc;

  /// No description provided for @localDeleteFromDevice.
  ///
  /// In en, this message translates to:
  /// **'Delete from device'**
  String get localDeleteFromDevice;

  /// No description provided for @localDeleteFromDeviceDesc.
  ///
  /// In en, this message translates to:
  /// **'The file is permanently deleted'**
  String get localDeleteFromDeviceDesc;

  /// No description provided for @localRemovedFromLibrary.
  ///
  /// In en, this message translates to:
  /// **'Removed from library'**
  String get localRemovedFromLibrary;

  /// No description provided for @localDeletedFromDevice.
  ///
  /// In en, this message translates to:
  /// **'File deleted from device'**
  String get localDeletedFromDevice;

  /// No description provided for @localDeleteFailed.
  ///
  /// In en, this message translates to:
  /// **'The file could not be deleted'**
  String get localDeleteFailed;

  /// No description provided for @localSettingsSection.
  ///
  /// In en, this message translates to:
  /// **'Local music'**
  String get localSettingsSection;

  /// No description provided for @localFolders.
  ///
  /// In en, this message translates to:
  /// **'Folders'**
  String get localFolders;

  /// No description provided for @localFoldersDesc.
  ///
  /// In en, this message translates to:
  /// **'{count} excluded'**
  String localFoldersDesc(int count);

  /// No description provided for @localFoldersEmpty.
  ///
  /// In en, this message translates to:
  /// **'No folders yet — scan your device first'**
  String get localFoldersEmpty;

  /// No description provided for @localExcludedLabel.
  ///
  /// In en, this message translates to:
  /// **'Excluded'**
  String get localExcludedLabel;

  /// No description provided for @localHiddenSongs.
  ///
  /// In en, this message translates to:
  /// **'Hidden songs'**
  String get localHiddenSongs;

  /// No description provided for @localHiddenSongsDesc.
  ///
  /// In en, this message translates to:
  /// **'{count} hidden'**
  String localHiddenSongsDesc(int count);

  /// No description provided for @localHiddenEmpty.
  ///
  /// In en, this message translates to:
  /// **'No hidden songs'**
  String get localHiddenEmpty;

  /// No description provided for @localRestore.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get localRestore;

  /// No description provided for @localRestored.
  ///
  /// In en, this message translates to:
  /// **'Restored — the song comes back after the next scan'**
  String get localRestored;
}

class _AppL10nDelegate extends LocalizationsDelegate<AppL10n> {
  const _AppL10nDelegate();

  @override
  Future<AppL10n> load(Locale locale) {
    return SynchronousFuture<AppL10n>(lookupAppL10n(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['de', 'en', 'es', 'it', 'nl'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppL10nDelegate old) => false;
}

AppL10n lookupAppL10n(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppL10nDe();
    case 'en':
      return AppL10nEn();
    case 'es':
      return AppL10nEs();
    case 'it':
      return AppL10nIt();
    case 'nl':
      return AppL10nNl();
  }

  throw FlutterError(
    'AppL10n.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
