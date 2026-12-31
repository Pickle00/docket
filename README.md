<img src="docs/logo.png" width="96" alt="Docket logo">

# Docket

A spare phone as a small desk display. It shows what your PC is playing, the lyrics as they are sung, and how hard the PC is working, over your own Wi-Fi.

![Docket: the app icon and name above the Home screen, with the current song, lyrics and PC usage](docs/social-preview.png)

## Screens

Swipe sideways for Home, Music, PC and Clock. Swipe up or down for more of each.

| | |
|---|---|
| ![Player with album cover and controls](docs/screenshots/player.png) | ![Synced lyrics](docs/screenshots/lyrics.png) |
| Player | Lyrics |
| ![CPU, GPU, memory, disk and network](docs/screenshots/pc.png) | ![CPU detail with a one minute graph](docs/screenshots/cpu.png) |
| PC | CPU |
| ![A large clock](docs/screenshots/clock.png) | ![Home in dim red](docs/screenshots/night.png) |
| Clock | Night mode |

On the PC:

<img src="docs/screenshots/desktop.png" width="520" alt="The desktop app connected to a phone">

**Volume:** the speaker button in the corner of every screen opens your PC's mixer. Drag a bar to set the level of the whole PC or of one app, or tap the speaker beside it to mute.

<img src="docs/screenshots/volume.png" width="520" alt="The volume mixer with a master slider and one slider per app">

The pictures are from the Figma design, so the app may differ slightly.

## You need

- Windows 10 or 11
- Android 7 or newer (the iOS app has not been tried)
- Both on the same Wi-Fi
- To build: [Flutter](https://docs.flutter.dev/get-started/install/windows) 3.41 or newer, and Visual Studio with "Desktop development with C++"

## Build

Windows app, in `build\windows\x64\runner\Release` (keep the whole folder together):

```powershell
flutter build windows --release
```

Android app, one APK per processor type in `build\app\outputs\flutter-apk` (signed with debug keys, so for your own phone). Most phones need `app-arm64-v8a-release.apk`:

```powershell
flutter build apk --release --split-per-abi
```

Windows installer: install [Inno Setup 6](https://jrsoftware.org/isdl.php), build the Windows app, then open `installer\docket.iss` and press Compile. The setup file lands in `build\installer`.

iOS, on a Mac, after setting your signing team in `ios/Runner.xcworkspace`:

```sh
flutter build ios --release
```

## Connect your phone

1. On the phone, turn on **Visible to PCs** (it stays on for 5 minutes).
2. On the PC, pick your phone under **Find your phone**, or use **Add by address**.
3. If both screens show the same number, press **They match** on both.

You do this once. To start Docket with your PC, turn on **Start with Windows** in Settings.

## Music

**Spotify** works right away with the desktop app (not the web player).

**YouTube Music** needs the included browser extension, for Chrome or Edge:

1. In Docket on the PC, open **Settings**, then **Set up** next to YouTube Music.
2. Press **Show folder** and note where it is.
3. Open `chrome://extensions` or `edge://extensions` and turn on **Developer mode**.
4. Choose **Load unpacked** and pick that folder.
5. In Docket, press **Copy key**.
6. Click the Docket icon in the browser toolbar, paste the key and press **Save key**.
7. Play a song on [music.youtube.com](https://music.youtube.com). Reload the tab if it was already open.

Keep the folder where it is, because the browser loads the extension from there.

## Privacy

- The phone and PC talk directly and encrypted, only after pairing.
- The extension talks only to your own PC (`127.0.0.1`, port 47801) and needs your key.
- Only the lyrics lookup uses the internet: title, artist, album and length go to [LRCLIB](https://lrclib.net).
- A paired phone can only control the song and change volumes. It cannot run anything on the PC.
- Nothing is read or sent while no phone is connected.

## Development

```powershell
flutter run -d windows
```

The phone's side in a window, without a phone:

```powershell
flutter run -d windows --dart-define=DOCKET_ROLE=phone
```

After changing a model or a bloc:

```powershell
dart run build_runner build
```

More detail is in [the requirements](docs/REQUIREMENTS.md). The typeface is Google Sans Flex, under the [Open Font License](assets/fonts/OFL.txt).
