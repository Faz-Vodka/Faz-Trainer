# Developer guide

This guide covers the source archive, the build process, host integration and practical tests. For a quick overview, open README.md. For integration details, read HOST.md. CHANGELOG.md lists the changes for 2.6.

## 1. GNU General Public License v3.0 only

The original D4 Trainer contributions in this archive are licensed under **GNU GPL version 3 only** (GPL-3.0-only). You can run, study and modify the code. If you distribute a modified version, keep the required notices, identify and date your changes, and license the entire covered work under GPLv3. If you distribute binaries, provide the Corresponding Source as required by section 6.

### Sharing source code

- **Unchanged source.** Include the full license text and keep the copyright, licensing and warranty notices intact.
- **Modified source.** Clearly state that you changed the code and give the relevant date. For example, if you change ModMirror.java, describe the change and record its date in the distributed work. Follow the additional requirements of section 5, including any applicable interface notices.

### Sharing a compiled build

For an online download under section 6(d), give recipients equivalent access to the matching Corresponding Source at no extra charge. Put clear source download instructions next to the binary. Include the source and scripts required to build and install the covered work, as defined in section 1. A ZIP for a different revision may omit changes in your binary.

Before distributing a combined application, check the rights and compatibility of all components. The trainer archive alone may be insufficient for a complete host build. Read sections 4–6 of LICENSE for the full distribution requirements and sections 15–16 for warranty and liability terms.

This archive grants no rights to game assets, trademarks or third-party software.

### What the archive contains

Each source archive is self-contained for compiling the supplied trainer modules with the required tools. A complete Android game application still requires a compatible host. The host supplies the app manifest, user interface resources, lifecycle integration, game files, native engine libraries and any binary-only components.

Do not install a source ZIP in Mods Manager. Players should use a signed application package and their compatible game data.

## 2. Find the right source file

| Goal | Start with |
|---|---|
| Import routing and Direct or Separated options | `maintenance/java/ModMethods.java` |
| ZIP validation, file limits and storage operations | `maintenance/java/ModVault.java` |
| Shared archive composition, transaction journal and recovery | `maintenance/java/ModMirror.java` |
| Startup checks and DLC table inspection | `maintenance/java/LaunchCheck.java` and `PackCheck.java` |
| Vehicle menu and engine support | `VehicleSpawnerGridPanel.java`, `EngineCheck.java`, `D4ExtBridge.java` |
| Speedometer, boost controls and HUD placement | `NitroSpeedoHud.java` |
| Memory monitoring and crash diagnostics | `GamePressure.java` and `CrashNotes.java` |
| Native game integration | `maintenance/native/libd4ext_dual.cpp` and its headers |
| Release classes without current Java equivalents | `smali_classes2/` and `smali_classes3/` |

Short Java filenames in this table refer to the `maintenance/java/` directory. The English documentation preserves code identifiers and interface labels so you can search for them. Localization tables still contain the languages used by the application.

## 3. Prepare your workstation

The included build script targets Windows and PowerShell 7. The release environment used JDK 17, Android SDK Platform 37.0, Build Tools 36.0.0 and NDK r27d. Optional Smali generation used Apktool 3.0.3. Node.js is required for the separate JavaScript simulations.

Extract the entire ZIP before running any command. Choose a short, writable directory. Open PowerShell in the directory containing Build.ps1. Set the paths below to match the actual folders on your machine.

```powershell
$Sdk = "$env:LOCALAPPDATA\Android\Sdk"
$Jdk = "C:\Program Files\Java\jdk-17"
$Ndk = "$Sdk\ndk\android-ndk-r27d"
$Clang = "$Ndk\toolchains\llvm\prebuilt\windows-x86_64\bin\clang++.exe"
$Required = @(
    "$Jdk\bin\java.exe"
    "$Jdk\bin\javac.exe"
    "$Jdk\bin\jar.exe"
    "$Sdk\platforms\android-37.0\android.jar"
    "$Sdk\build-tools\36.0.0\lib\d8.jar"
    $Clang
)
foreach ($Path in $Required) {
    if (!(Test-Path -LiteralPath $Path)) { Write-Warning $Path }
}
```

If the check prints a warning, correct that path before continuing. The JDK and NDK variables point to the roots of those installations. If your SDK uses a different platform directory name, supply that directory name with the `-Platform` argument.

## 4. Build and inspect the outputs

For the Java and native modules, run the following command.

```powershell
.\Build.ps1 -Sdk $Sdk -Jdk $Jdk -Ndk $Ndk
```

To export Smali as well, use the following command instead. Change the JAR path if necessary.

```powershell
.\Build.ps1 -Sdk $Sdk -Jdk $Jdk -Ndk $Ndk -Apktool "C:\apktool\apktool.jar"
```

Each run creates a separate directory under `build/`. The final `PASS` line identifies that run. If a command fails, stop and read the first compiler or test error. A partially populated output directory does not indicate success.

| Output inside the run directory | Purpose |
|---|---|
| `all/` | Temporary compilation classpath, including placeholders |
| `main/` and `input.jar` | Main Java classes compiled for D8 |
| `dex/classes.dex` | Generated DEX containing the main Java module |
| `smali_classes3/` | Optional export of the generated module for class-level merging |
| `libd4ext.so` | Native ARM64 trainer extension |
| `tests/` | Host-side test classes |

The script compiles dependencies first, recompiles the main Java set separately and passes only the main set to D8. Clang builds the native module. The final stage runs mod installation checks using a 32 MiB JVM heap, then runs graphics and stability checks in separate JVMs. That number is a test setting and says nothing about the memory needed to play the game.

## 5. Integrate without losing host changes

1. Keep a clean copy of your authorized host project. Make a separate working copy and record the existing version and signing identity.
2. Follow HOST.md for the launcher sequence, graphics flags and native library placement.
3. Match classes by their full package name. The Smali distributed in this archive includes direct changes that may be absent from companion Java sources. Preserve unrelated classes when overlaying regenerated code.
4. Never package the `api/` stubs, temporary `all/` output, test classes, development logs or signing secrets. Do not add a second copy of a class already present in another DEX.
5. Build the complete host using its own packaging process. Sign with your authorized key and test on an isolated installation. The archive contains no release key.

A build that only needs the supplied extension can stop after section 4. The build script does not produce an installable APK.

## 6. Understand the two mod installation modes

**Direct Installation** backs up and changes files at their game locations. Turning off a separate overlay does not undo a Direct installation. Use the manager's uninstall flow or a known-good backup before calling a test session clean.

**Separate Mod Directory** places changes under the mods directory. For compatible edits, packages can share one active archive. The original game archive stays outside the edit path. If a user already supplied a modified archive, the manager tracks its original state so it can be restored when the last managed edit is removed.

For example, package A edits one entry in update.rpf and package B edits another. Install A and B, remove A, then verify B still works. Remove B and compare the restored archive with the copy that existed before A. Run the same test with reversed removal order. Check that an overlapping replacement triggers a conflict and preserves the previous edit.

| Installer check | Earlier limit | 2.6 limit |
|---|---:|---:|
| Managed Separated packages | 32 | 256 |
| Files per package on the affected path | 1,024 | 4,096 |
| Explicit ZIP entries | 4,096 | 16,384 |

The ZIP entry count can include folders and metadata. The installer also checks file paths, format, free space, dependencies and overlapping changes. PC scripts requiring Script Hook V or .NET remain unsupported. A higher package limit does not guarantee that a device can load every combination.

### Storage failures

A device can reject the atomic file move option even when it supports a local rename. The installer tries that rename before reporting failure. Moving between storage volumes or writing to a protected folder can still fail. Do not delete a working archive or the transaction journal to force an installation. Check storage access, available space and the full source and destination paths. Use a disposable test folder for interrupted installation tests.

## 7. Check performance and stability

Both supported engine profiles retain control of streamed model lifetime and the streaming budget. The trainer still monitors memory pressure and can release unused heap pages. This change addresses a potential contributor to crashes during map cleanup. The engine can still encounter damaged or incompatible assets.

Custom keeps the manual settings. The other eight options lock the graphics and texture rows. Auto uses hardware hints, free memory, existing benchmark data and recent mod information. The seven fixed presets run from Endurance through Maximum. Recommended resolution follows the screen aspect ratio. Manual resolution, FPS, V-Sync and Low Memory Mode are independent. Test explicit command-line overrides separately.

Use GraphicsProfileChecks for resolution, textures and profile selection. The optional GraphicsParity instrumentation needs a compatible Android host. StabilityChecks uses synthetic archives. The included desktop Handler, Looper and SystemClock are test doubles only. They cannot verify Android timing or the UI thread.

To run the memory simulation after setting the variables in section 3, use the following command.

```powershell
node maintenance/tests/pressure25.mjs $Clang
```

For a useful device comparison, keep resolution, graphics preset, route, vehicle and weather constant. Start at a similar device temperature. Test clean data first, then add one pack at a time. Record frame time spikes, peak memory, elapsed play time and the last action before failure. Simulated checks cannot measure a phone's FPS.

## 8. Diagnose common problems

### The build cannot find an Android class

Check the SDK platform folder and android.jar. Confirm that the entire archive was extracted and that the api and support directories are present. For native compiler errors, verify the NDK root and the Windows Clang path.

### The launcher reports native bridge disabled

Open **Settings → About → Target Build Fingerprint** in a single-player session. The local engine check examines the base APK, any split packages and the installed library directory. Keep both supported ARM64 libraries available.

- **MISSING** means the expected file could not be located.
- **UNREADABLE** indicates a read failure. Check the installation and retry after the package update has completed.
- **MISMATCH** indicates that the library differs from the supported profile. Restore a compatible installation.
- **MATCH** confirms the library check. If vehicle spawning still fails, capture the vehicle name, selected data version and error message.

### Startup fails with a Community Stats message

Check the active update.rpf and DLC overrides. Compare the same game data with mods disabled and any Direct changes restored. The crash signature identifies a loading stage. It does not identify the exact file responsible.

### A Dismemberment resource is missing

Inspect the complete pack and all relevant `dlc*.rpf` parts. Restore a matching pack or remove its registration through the manager. The launcher can warn when readable archive tables show a required resource is missing. An unreadable table is inconclusive.

### A crash occurs during travel or a character change

Record the precise area, the active model and recent asset changes. Reproduce with matching unmodified data. A skeleton cleanup failure alone cannot identify a specific hair, clothing or vehicle mod.

## 9. Release checklist

- Verify a cold launch without a network connection and a warm resume.
- Test a clean session and a session with representative mod packages.
- Compare Direct backup and rollback, Separated removal, duplicate targets and storage errors.
- Check Vehicle Spawner in single-player and confirm that an incompatible library remains blocked.
- Verify Low and Lowest settings, HUD placement, touch input and transitions between vehicles.
- Validate signatures, alignment, checksums and a direct update from a compatible signed release.

The 2.6 launcher upgrade was checked on an emulator from 2.5.1 build 40. The test retained manual Lowest and Very High settings. Full gameplay, audio output, long-session memory use and crash rates still require physical-device testing.

## 10. Report an issue

Include the trainer build, game data version, Android version, device model, RAM, graphics settings, installation method, active mods, reproduction steps and time of occurrence. Attach the matching crash report after removing personal information. Include the clean-data result and fingerprint status when available. Never send signing keys, account credentials or full game assets.
