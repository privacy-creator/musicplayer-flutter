# Changelog

All release notes are written in English.

---

## [2.8.0] — 2026-12-12

### Added
- **Smart shuffle continues with all songs** — when shuffle has played every song in a category (a genre/language filter or a playlist), it now automatically continues with the rest of your library: first all songs you haven't heard yet, and only then the songs from the category again. The library is fetched in the background during the last song, so the switch is seamless. Local music is never mixed with the cloud library.
- **Setting: Continue with all songs** — under Settings → Playback you can turn this off; shuffle then reshuffles the category and starts over. On by default.

---

## [2.7.1] — 2026-11-25

### Fixed
- **Lyrics on the Now Playing screen** — the lyrics no longer sit in a differently coloured grey box with an empty strip and line above the header; they now blend into the screen background.
- **Share lyrics as image** — the shared image now starts at the lyrics header, without the empty space and divider above it.

---

## [2.7.0] — 2026-11-19

### Added
- **Delete local songs** — choose between **Remove from library** (the file stays on your device and won't come back on the next scan) and **Delete from device** (the file is permanently deleted). Deleted songs are also removed from your local playlists.
- **Exclude folders** — exclude a song's folder (including subfolders) straight from its menu. Excluded folders are skipped when scanning; folders with a similar name (e.g. `/MusicExtra` next to `/Music`) are not affected.
- **Local music in Settings** — a new section with:
  - **Scan device**, showing the number of local songs.
  - **Folders** — every folder with local music, with a switch to exclude it or bring it back (bringing it back rescans right away).
  - **Hidden songs** — restore songs you removed from the library.

### Changed
- The On device tab now uses the same menus as the rest of the app: the app-wide menu at the top right (Settings, admin login) with Scan device, Shuffle all and Folders, and a bottom sheet with all options for each song. The local playlist menu and "Add to playlist" sheet use the same style.

### Tests
- New tests for hiding, restoring and deleting local songs, excluding and including folders, the folders and hidden songs screens, the new menus and the Local music section in Settings.

---

## [2.6.1] — 2026-11-19

### Fixed
- **Scanning on device found nothing in a private space, work profile or secondary user** — the scan now asks Android for the correct storage location of the current user (e.g. `/storage/emulated/11` instead of `/storage/emulated/0`), including SD cards and USB storage.

### Tests
- New tests for resolving the storage root of the main user, private spaces and SD cards.

---

## [2.6.0] — 2026-11-19

### Added
- **On device** — a new tab for music stored on your device, kept completely separate from the cloud music:
  - **Scan your device** for audio files (mp3, flac, m4a, ogg, opus, wav and more). Scanning runs in the background; hidden folders, app data and tiny system sounds are skipped. Rescanning removes files that are gone and keeps names you changed.
  - **Play local files** directly from your device — nothing is uploaded or copied. Search, shuffle and add to queue work as usual.
  - **Rename** a local song (title and artist), optionally also renaming the file on the device.
  - **Local playlists** — create, rename and delete playlists of local songs. Local playlists only exist on this device and can't be shared.
- Android: the app can request "All files access" (with a fallback to audio-only access) to find music anywhere on the device. iOS: put audio files in the Music Player folder via the Files app. macOS: your Music folder is scanned.

### Changed
- Local songs don't appear in recently played, listening history or smart playlists, and are never sent to a Listening Party.
- The player hides like, lyrics and download options for local songs.

### Tests
- New tests for the local library (scanning, permissions, renaming files, local playlists, persistence), the file scanner, local playback and the new screens.

---

## [2.5.0] — 2026-11-05

### Added
- **Smart playlists ("Made for you")** — the Playlists screen now has a row of automatically generated playlists, built from your listening history and liked songs on this device:
  - **Most played** — the songs you play the most.
  - **Genre mix** — every song from your most played genre.
  - **Forgotten favorites** — liked songs you haven't played in over a month.
  - **New in this year** — songs released this year.
  - **Never played** — songs you haven't heard yet.
- Listening history now keeps a play count per song (existing history counts as one play).

### Changed
- **Search history only shows while the keyboard is open** — it no longer stays visible after closing the keyboard with the back button.

### Tests
- New tests for the smart playlist rules and the history play count.

---

## [2.4.0] — 2026-10-13

### Added
- **Synced (LRC) lyrics** — songs can now have time-synced lyrics. During playback the current line is highlighted and auto-scrolls; lyrics can also be shared as an image.
- **Sync lyrics line by line** — new tap-along tool in the LRC editor: play the song and tap "Set time" as each line starts, instead of typing timestamps by hand. Tap a line to re-time it, tap a timestamp to jump there, fine-tune by ±0.1s, clear or undo. Lines that are timed out of order are highlighted in red, and unsynced lines are kept so you can finish later.
- **Live Listening chat & presence** — rooms now have a chat, live join/leave indicators, and a list of recently joined rooms in the lobby. Nicknames are shown in the participants list.
- **On this day** — the Songs screen shows songs you listened to on this date in earlier years (stored locally on the device).
- **Web app polish** — improved PWA name, description, and theme color.

### Changed
- **"Continue listening" removed from the Songs screen** — it was taking up too much space above the song grid. Recently played songs remain available on the Queue screen.

### Tests
- New tests for the LRC parser, the line-by-line sync logic, the sync screen, and the LRC editor integration.

---

## [2.3.1] — 2026-08-06

### Changed
- **Recently played moved to the Queue screen** — it was crowding the Songs screen alongside search, filters, and search history; it now lives on the Queue tab instead, which shows it even when the queue itself is empty.

---

## [2.3.0] — 2026-08-06

### Added
- **Liked songs** — tap the heart on a song card, song detail, or the player to like it. Liked songs get their own pinned "Liked Songs" playlist on the Playlists tab.
- **Recently played** — shows songs you've recently played so you can jump back to them.
- **Sleep timer** — new moon icon in the full-screen player; pick a preset (5/15/30/45/60 min) and playback pauses automatically when it runs out.
- **Search history** — recent search terms show as tappable chips when you focus the (empty) search field.
- **Crossfade** — new Settings → Playback section. When enabled, the end of a track fades out and the next fades in, with a configurable duration (2/4/6/8s). This is a fade transition, not a true overlapping crossfade — the audio player is tied to a single lock-screen/notification session, so only one track plays at a time.

### Tests
- New test coverage for liked songs, recently played, search history, and the player's sleep timer and crossfade volume ramp (using `fake_async` to drive timers deterministically).

---

## [2.2.2] — 2026-07-14

### Fixed
- **Android updates failing with "App not installed"** — release APKs were signed with a throwaway debug key that changed on every CI run, so Android rejected each new version as an update. Releases are now signed with a fixed upload keystore (via GitHub secrets), so future updates install normally.
  - **One-time action required:** because the signing key changed, updating from any older version requires uninstalling the app once and installing v2.2.2 fresh. Downloads and settings on the device are reset by the uninstall. After that, updates work in place again.

---

## [2.2.0] — 2026-07-13

### Added
- **Shuffle history** — pressing "previous" in shuffle mode now returns to the songs that actually played, in reverse order. Pressing "next" afterwards takes you forward again to where you were.
- **Download a whole playlist** — new download button in the playlist screen saves every song in the playlist for offline playback; it shows a spinner while downloading and a checkmark once everything is stored.
- **Song cache toggle** — new switch in Settings → Storage to disable the offline song list cache. Turning it off also wipes the stored cache.
- **Daily cache refresh** — the cached song list is refreshed automatically once a day, so offline data stays at most a day behind the server.
- **Progress bar on the home-screen widget** — a slim progress bar below the controls shows the playback position, updated every few seconds while playing.

### Changed
- **Lock-screen artwork fallback** — songs without artwork now show the app logo on the lock screen and in the media notification instead of a blank square. The home-screen widget uses the app logo as placeholder too.
- **Lock-screen progress** — the media notification now picks up the real track duration from the player, so the progress bar and seeking stay accurate even when the server reports a wrong duration.
- **Widget artwork refresh** — the home-screen widget no longer keeps showing the artwork of the first played song; art is cached per song.

### Fixed
- **macOS release build** — the macOS CI job now selects the latest stable Xcode, fixing the `connectivity_plus` build failure (`NWPath.isUltraConstrained`).

### Tests
- New test coverage for shuffle history, playlist download-all, the songs cache (toggle, staleness, offline fallback), lock-screen media item updates, and the widget progress data.

---

## [1.9.0] — 2026-07-01

### Changed
- **Spotify-style bottom sheets** — all action menus (song cards, song detail, player, global app bar) now open as a full-width bottom sheet instead of a small popup. Each sheet shows a song header with thumbnail, title, and artist.
- **Song card menu** — the three separate overlay buttons (share, queue, info) on each song card are replaced by a single ⋮ button that opens the new bottom sheet.

### Added
- **Download option in song card menu** — save or remove a song from offline storage directly from the song card bottom sheet.
- **"Download all" in the global menu** — download all currently visible songs in one tap. When a filter is active the label shows the count, e.g. *Download all (5)*.
- **Download progress banner** — a slim banner with a progress bar appears at the top of the Songs screen while downloads are in progress, and disappears automatically when all downloads finish.
- **Delete all downloads** — new option in Settings → Downloads to remove all downloaded songs at once, with a confirmation dialog.

---

## [1.8.0] — 2026-06-17

### Added
- **Share function** — share songs directly from the player and song detail screen.
- **Translation disclaimer** — disclaimer shown when using the lyrics translation feature.

### Tests
- Increased test coverage to 85%+.

---

## [0.6.0-alpha] — 2026-06-05

### Added
- **Settings screen** — accessible via the ⋮ menu in the app bar. Houses language selection, theme mode, and storage options.
- **Theme mode** — choose between System default, Light, and Dark inside Settings. The chosen mode is persisted across restarts.
- **Light theme** — full Material 3 light theme alongside the existing dark theme.
- **Lyrics translation** — tap the "Translate" button in the lyrics section of the song detail screen or the full-screen player to translate lyrics into the current app language. Uses the free [MyMemory](https://mymemory.translated.net/) REST API — no Google Play Services required.
  - Translations are cached in SharedPreferences and can be cleared from Settings → Storage → Clear cache.
  - A "Show original" toggle switches back to the original lyrics without re-fetching.
- **Shared `LyricsSection` widget** — lyrics display (including translation controls) is now a reusable widget shared between `SongDetailScreen` and `PlayerDetailScreen`.
- **`ThemeService`** — new `ChangeNotifier`-based service for persisting and broadcasting the selected `ThemeMode`.
- **`TranslationService`** — service wrapping the MyMemory translation API with per-song/per-language caching.

### Changed
- Language picker moved from the ⋮ popup menu into the Settings screen.
- App bar actions (⋮ menu) now shows "Settings" and "Admin login/logout" only — cleaner and less crowded.
- Hardcoded dark theme colors replaced with a proper `ThemeData` system (`theme` + `darkTheme` + `themeMode`) — colors now adapt to the active theme.
- Splash/loading screen spinner and icon now use theme primary color instead of hardcoded green.
- Navigation bar selected icon now uses `Theme.colorScheme.primary` instead of hardcoded `#1DB954`.
- Version bumped to `0.6.0+6`.

### Tests
- Added `test/services/theme_service_test.dart` (10 cases).
- Added `test/services/translation_service_test.dart` (4 cases).
- Added `test/screens/settings_screen_test.dart` (10 widget tests).

---

## [0.5.0] — 2026-05-xx

Initial tracked release. Core music player functionality with Dutch/English/Spanish localization, offline download support, playlist management, queue, and admin login.
