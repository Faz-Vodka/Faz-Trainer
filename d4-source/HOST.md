# Android host integration

[README](README.md) · [Full guide](GUIDE.md)

## 1. Establish a compatible baseline

Use an Android ARM64 host you are authorized to modify. Keep a clean copy of the project and record the hashes of its original libraries before merging anything. The host supplies the launcher, storage access, archive adapter, rendering, process management, services, resources and game engine binaries.

D4 Trainer 2.6 checks the ARM64 profiles for game data versions 1.73.0 and 1.61.1. Keep both supported libraries in the host. An unknown library must never receive offsets intended for another build.

## 2. Merge the extension

1. Run `Build.ps1` with the optional Apktool argument. Use the output directory printed by that run.
2. Place the generated `libd4ext.so` in the host's `lib/arm64-v8a/` directory.
3. Start from the release Smali included here. Overlay only matching classes regenerated from `maintenance/java/`. Compare classes by their fully qualified names. Keep the other host classes and hand-edited Smali.
4. Check for duplicate class declarations across all DEX files. Avoid adding the entire generated DEX alongside existing definitions.
5. Keep `api/`, `build/*/all/` and test classes out of the application. These contain compile-time placeholders or test code.

## 3. Connect the launcher

- Call `D4TBootstrap.onLauncherCreate` during launcher initialization.
- On a normal launch, let `ModsToggleManager` finish synchronizing changes. Run the callback wrapped by `LaunchCheck.afterSync` before opening the game.
- Resume an existing game session through `GameVersionDetector.buildGameLaunchIntent`. No activation service or receipt is required.
- Preserve local `EngineCheck` compatibility checks and the existing single-player restrictions.
- Preserve the manual Lowest, Low, Default, Ultra and Custom paths from the 2.5.1 build 40 baseline. Do not apply a second graphics profile or a profile-specific FPS cap.
- Supply the host archive implementation, including the Rpf7Tfit2Loader interface implementation. The declaration in api/ is for compilation only.

### Generate the 2.6 launcher overlay

The included delta targets the decoded **D4 2.5.1 build 40** host. It only covers changes to six launcher classes. You need a matching baseline. A different decoder or a modified project can change its hashes. Use Python 3.9+ from the archive root with a new output directory.

```powershell
python integration/launcher.py C:\work\d4-251-40 C:\work\d4-26-overlay
```

The utility reads the old files, normalizes line endings to LF, verifies SHA-256 before and after applying each set of edits, then writes a separate overlay. It leaves the input unchanged. Inspect the output and merge its smali/ folder into your working copy. If a hash differs, inspect the host code manually. Each JSON edit contains a zero-based first line, an exclusive end line and the replacement lines, relative to the original input.

- LauncherActivity and its option listeners connect preset selection, enabled rows, resolution recommendations, FPS, language and music to the trainer module.
- LauncherMusic releases playback resources when muted. Tr and GtaFrontend's option row apply launcher translations.
- Preserve the host's settings storage and the distinction between launcher, trainer and game language. Custom restores manual graphics and texture values. A chosen resolution remains independent.
- The official release uses versionName 2.6, versionCode 40 and assets/build-stamp 1797820442. Update these fields separately in your working copy. Version code alone cannot distinguish it from 2.5.1 build 40.

## 4. Validate the host

Build and sign your own test APK with your own key. Verify its manifest, ABI, signatures, DEX checksums and native library alignment. An update to an existing installation requires a compatible signing identity. Use a separate test installation for a differently signed build.

Test an offline cold launch, a warm resume, a clean session and a session with mods. Check the vehicle menu in single-player, switch graphics presets, and uninstall one of two packages sharing an RPF. Verify the remaining package and the original archive before releasing.

No signing key or permission to redistribute host software is supplied here.
