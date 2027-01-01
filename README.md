<img src="docs/logo.png" width="96" alt="Docket logo">

# Docket

A spare phone as a small desk display. It shows what your PC is playing, the lyrics as they are sung, and how hard the PC is working, over your own Wi-Fi.

![Docket: the app icon and name above the Home screen, with the current song, lyrics and PC usage](docs/social-preview.png)

## Screens

Swipe sideways for Home, Music, PC and Clock, and Stream once OBS is set up. Swipe up or down for more of each.

| | |
|---|---|
| ![Player with album cover and controls](docs/screenshots/player.png) | ![Synced lyrics](docs/screenshots/lyrics.png) |
| Player | Lyrics |
| ![CPU, GPU, memory, disk and network](docs/screenshots/pc.png) | ![CPU detail with a one minute graph](docs/screenshots/cpu.png) |
| PC | CPU |
| ![The apps using the most CPU, with their icons](docs/screenshots/top-apps.png) | ![Home with a red edge and a muted microphone button](docs/screenshots/mic.png) |
| Top apps | Microphone muted |
| ![A large clock](docs/screenshots/clock.png) | ![Home in dim red](docs/screenshots/night.png) |
| Clock | Night mode |

On the PC:

<img src="docs/screenshots/desktop.png" width="420" alt="The desktop app connected to a phone">

**Microphone:** the button in the bottom left corner mutes and unmutes your PC's microphone. The screen gets a red edge while it is muted.

**Volume:** the speaker button in the bottom right corner opens your PC's mixer, with the whole PC, the microphone and each app with its icon. Drag a bar to set a level, or tap the icon beside it to mute.

<img src="docs/screenshots/volume.png" width="520" alt="The volume mixer with sliders for the whole PC, the microphone and each app">

The pictures are from the Figma design, so the app may differ slightly.

## You need

- Windows 10 or 11
- Android 7 or newer (the iOS app has not been tried)
- Both on the same Wi-Fi
- For streaming: OBS Studio 28 or newer
- To build: [Flutter](https://docs.flutter.dev/get-started/install/windows) 3.41 or newer, and Visual Studio with "Desktop development with C++"

## Build

Windows app, in `build\windows\x64\runner\Release` (keep the whole folder together):

```powershell
flutter build windows --release
```

Android app, one APK for every phone, `build\app\outputs\flutter-apk\app-prod-release.apk` (signed with debug keys, so for your own phone):

```powershell
flutter build apk --release
```

Windows installer: install [Inno Setup 6](https://jrsoftware.org/isdl.php), build the Windows app, then open `installer\docket.iss` and press Compile. The setup file lands in `build\installer`.

iOS, on a Mac, after setting your signing team in `ios/Runner.xcworkspace`:

```sh
flutter build ios --release
```

### Dev copy

A second app called **Docket Dev**, with its own id (`com.callmepickle.docket.dev`), settings and pairing, so it can sit beside the real one. The commands above build the real one (`prod`). A dev APK is `app-dev-release.apk`.

Android and iOS:

```powershell
flutter build apk --release --flavor dev
```

Windows has no flavours in Flutter, so it takes a setting instead. The installer script then makes `DocketDevSetup-<version>.exe`:

```powershell
flutter build windows --release --dart-define=DOCKET_FLAVOR=dev
```

The same options work with `flutter run`. Both PC apps listen for the browser extension on the same port, so quit one before using YouTube Music with the other.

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

## Stream with OBS

The phone can switch scenes, start and end the stream, record, save clips, mute sounds and hide the camera. Needs [OBS Studio](https://obsproject.com) 28 or newer on the same PC.

| | |
|---|---|
| ![Live, with the stream time, the scenes and the sound and camera buttons](docs/screenshots/stream-live.png) | ![Offline and ready to start](docs/screenshots/stream-ready.png) |
| Live | Before going live |
| ![Every scene on one screen](docs/screenshots/stream-scenes.png) | ![OBS volume for the microphone and each source](docs/screenshots/stream-mixer.png) |
| All scenes (swipe up) | OBS mixer |

1. In OBS, open **Tools**, then **WebSocket Server Settings**, and tick **Enable WebSocket server**. Leave the port at 4455.
2. Press **Show Connect Info** and copy the server password.
3. In Docket on the PC, open **Settings**, then **Set up** next to OBS, paste the password and press **Connect**.

There you can also put the scenes in order, give them your own names, pictures and colours, and choose the sounds and camera that get a button.

| | |
|---|---|
| ![Choosing and ordering scenes, sounds and the camera on the PC](docs/screenshots/desktop-streaming.png) | ![Changing a scene's name, icon and colour](docs/screenshots/desktop-scene.png) |
| Scenes and sounds | Edit a scene |

- Hold the button to start or end the stream, so that a stray touch cannot.
- **Save clip** works while OBS's replay buffer runs. Turn it on in OBS under **Settings**, **Output**, then start it, or have it start with the stream.
- The button in the bottom left corner still mutes the PC's microphone. OBS's own levels are under **Mixer**.

## Privacy

- The phone and PC talk directly and encrypted, only after pairing.
- The extension talks only to your own PC (`127.0.0.1`, port 47801) and needs your key.
- Only the lyrics lookup uses the internet: title, artist, album and length go to [LRCLIB](https://lrclib.net).
- A paired phone can only control the song, change volumes, mute the microphone and see the busiest apps. Once you set up OBS, it can also control OBS, which includes starting your stream. It cannot run anything else on the PC.
- App names and icons are sent to your paired phone. File paths never leave the PC.
- Docket talks to OBS only on your own PC (`127.0.0.1`), and keeps its password in Windows' secure storage. The password is never sent to the phone.
- Nothing is sent while no phone is connected. OBS is then only read while Docket's settings for it are open.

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

## License

Docket is under the [MIT License](LICENSE). The typeface, Google Sans Flex, has its own [Open Font License](assets/fonts/OFL.txt).
