# D4 Trainer 2.6 · Build 40

Android ARM64 trainer extension • Offline startup • Copyright (c) 2026 D4 Trainer contributors

## Start here

**Players** need the signed APK and compatible game data. A source ZIP contains development files. You do not need to install a ZIP alongside the APK.

**Developers** can build the Java module and native extension on Windows without game data. Creating a complete Android application also requires a compatible host. Read [HOST.md](HOST.md) before integrating any files.

- [Full guide](GUIDE.md) covers setup, installation modes, tests, troubleshooting and known limitations.
- [Offline reading view](GUIDE.html) opens in a browser without an internet connection.
- [Release notes](CHANGELOG.md) summarize the 2.6 changes. [Catatan rilis Indonesia](CHANGELOG-ID.md) includes earlier 2.5.1 improvements.

## What changed

The new [graphics selector](maintenance/java/GraphicsProfiles.java) separates the chosen profile from manual graphics, texture quality, frame limit and resolution. [LauncherText](maintenance/java/LauncherText.java) handles launcher labels. [GamePressure](maintenance/java/GamePressure.java) tracks low-memory conditions. See the [launcher integration instructions](HOST.md) to connect these changes.

## Quick build

Extract the archive to a short, writable directory. Open PowerShell 7 there. This example assumes JDK 17, Android SDK Platform 37.0, Build Tools 36.0.0 and NDK r27d. Adjust the paths to match your installation.

```powershell
$Sdk = "$env:LOCALAPPDATA\Android\Sdk"
$Jdk = "C:\Program Files\Java\jdk-17"
$Ndk = "$Sdk\ndk\android-ndk-r27d"
.\Build.ps1 -Sdk $Sdk -Jdk $Jdk -Ndk $Ndk
```

A successful run ends with `PASS` and the output directory. The main outputs are `libd4ext.so` and `dex/classes.dex`. Add `-Apktool C:\apktool\apktool.jar` to the build command to export Smali using Apktool 3.0.3.

## Source map

| Location | What to use it for |
|---|---|
| `maintenance/java/` | Main Java implementation, launcher checks, HUD, mod management and memory monitoring |
| `maintenance/native/` | C++ source for libd4ext, headers and shader data |
| `smali_classes2/` and `smali_classes3/` | Release implementation, including classes edited directly in Smali |
| `support/` | Companion sources for compilation. Some release changes exist only in Smali |
| `api/` | Compile-time declarations. Keep these out of the APK |
| `maintenance/tests/` | Automated checks and fixtures. Some need a host, device or external test data |
| `tools/` | DEX export helper and desktop test doubles for Android classes |
| `integration/` | D4 launcher edits and an optional Python 3 utility to generate an overlay for the matching host |

This archive excludes game assets, engine binaries, signing credentials, activation server files and user crash reports. Original sources for older binary-only native libraries are unavailable. The host supplies those components and its resource adapter.

## GNU General Public License v3.0 only

SPDX-License-Identifier: GPL-3.0-only

The original D4 Trainer contributions in this archive are licensed under **GNU GPL version 3 only** (GPL-3.0-only). You can run, study and modify the code. If you distribute a modified version, keep the required notices, identify and date your changes, and license the entire covered work under GPLv3. If you distribute binaries, provide the Corresponding Source as required by section 6.

Read [LICENSE](LICENSE) for the full terms.

This archive grants no rights to game assets, trademarks or third-party software.
