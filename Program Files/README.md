# Flow — V5.4.2 (source refactor)

A desktop emulator for the 800 × 480 Raspberry Pi touchscreen. This release reorganizes V5.4.1 without intentionally changing its interface or features.

## Run on Windows

Use the existing `%USERPROFILE%\FlowRuntime` environment. Double-click `run-windows.bat`, or open PowerShell in this folder and run:

```powershell
& "$HOME\FlowRuntime\Scripts\python.exe" main.py
```

No new dependencies are required. If the shared environment has not been created, use Python 3.12 to create it and install `requirements.txt`. Keep Smart App Control enabled.

## Source guide

- `main.py`: starts Qt, registers services and loads the UI.
- `backend/windows.py`: Windows-only Qt DLL search path fix.
- `backend/audio.py`: alarm sounds and monotonic stopwatch clock.
- `backend/spotify.py`: Spotify authorization, automatic reconnection, playback polling and commands.
- `backend/lyrics.py`: LRCLIB lookup, local LRC cache and timestamp parsing.
- `ui/Main.qml`: shared application state, timers, alarm scheduling, settings, navigation and dialogs.
- `ui/pages/`: individual screens. Edit these to redesign the interface.
- `ui/components/`: shared text, tiles, buttons, media buttons and alarm wheels.
- `assets/sounds/`: original alarm WAV files.

Each screen receives the application state through its `root` property. The shared controls that need state receive it through `flow`. Python services are exposed as `audio` and `spotify` in the QML context. The application keeps the same Qt settings organization, name and category as V5.4.1.

## Spotify

Register `http://127.0.0.1:8888/callback` in your Spotify developer app. Enter the client ID in the Music screen. Flow controls an existing Spotify playback device; independent playback on the Pi is not implemented here. Spotify permissions and account restrictions still apply.

Authorization files remain in your home directory (`.flow-spotify-token`, `.flow-spotify-config.json`). Never commit them. Synchronized lyrics are cached in `lyrics/` in the project directory; this folder is created as needed. A local LRC file named after the Spotify track ID can also be used.

## Validation and limitations

Python syntax and QML delimiter balance checked; live Qt startup and Spotify regression tests are still required. The Raspberry Pi hardware, real sensors and independent audio playback are not implemented by this refactor. Alarm and timer scheduling remain in QML and require the app to be running. Virtual gas readings still represent the original emulator model, not physical SGP40 readings.
