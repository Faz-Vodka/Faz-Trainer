# PowerShell 7. Build the trainer extension, never the game or signing keys.
param([string]$Sdk=$env:ANDROID_SDK_ROOT,[string]$Jdk=$env:JAVA_HOME,
      [string]$Ndk,[string]$BuildTools='36.0.0',[string]$Platform='android-37.0',
      [string]$Apktool)
$ErrorActionPreference='Stop'
Push-Location $PSScriptRoot
try {
if (!$Ndk) {$Ndk=Join-Path $Sdk 'ndk/android-ndk-r27d'}
$clang="$Ndk/toolchains/llvm/prebuilt/windows-x86_64/bin/clang++.exe"
$jar="$Sdk/platforms/$Platform/android.jar"
$java="$Jdk/bin/java.exe"
$javac="$Jdk/bin/javac.exe"
$work=Join-Path $PSScriptRoot ('build/'+[guid]::NewGuid().ToString('N'))
$null=New-Item -Type Directory -Force "$work/all","$work/main","$work/dex","$work/tests"
function Check-BuildExit([string]$step) {if($LASTEXITCODE){throw "Failed $step"}}
$main=Get-ChildItem maintenance/java/*.java
$files=Get-ChildItem api,support,maintenance/java -Filter '*.java' -File -Recurse
& $javac -encoding UTF-8 -source 11 -target 11 -Xlint:none -classpath $jar -d "$work/all" $files.FullName
Check-BuildExit 'support'
# Never include the compile-only API in the generated DEX.
& $javac -encoding UTF-8 -source 11 -target 11 -Xlint:none -classpath "$work/all;$jar" -d "$work/main" $main.FullName
Check-BuildExit 'trainer'
& "$Jdk/bin/jar.exe" cf "$work/input.jar" -C "$work/main" .
Check-BuildExit 'jar'
& $java -cp "$Sdk/build-tools/$BuildTools/lib/d8.jar" com.android.tools.r8.D8 --min-api 29 --lib $jar --output "$work/dex" "$work/input.jar"
Check-BuildExit 'd8'
if ($Apktool) {
    & "$Jdk/bin/jar.exe" cf "$work/classes.zip" -C "$work/dex" classes.dex
    Check-BuildExit 'dex archive'
    & $javac -cp $Apktool -d "$work/tests" tools/BaksmaliRunner.java
    Check-BuildExit 'smali tool'
    & $java -cp "$work/tests;$Apktool" BaksmaliRunner "$work/classes.zip" "$work/dex/classes.dex" "$work/smali_classes3"
    Check-BuildExit 'smali'
}
& $clang --target=aarch64-linux-android29 -shared -std=c++17 -O2 -Wall -Wextra -fPIC -fvisibility=hidden -ffunction-sections -fdata-sections -fno-rtti -fno-exceptions -static-libstdc++ '-Wl,--gc-sections' '-Wl,--exclude-libs,ALL' '-Wl,-z,max-page-size=16384' '-Wl,-z,common-page-size=16384' '-Wl,-s' -llog -ldl -landroid maintenance/native/libd4ext_dual.cpp -o "$work/libd4ext.so"
Check-BuildExit 'ARM64'
$testCp="$work/tests;$work/main;$work/all;$jar"
$fixtures=Get-ChildItem tools/test/android/os/*.java
& $javac -encoding UTF-8 -cp $testCp -d "$work/tests" $fixtures.FullName maintenance/tests/ModInstallChecks.java maintenance/tests/GraphicsProfileChecks.java maintenance/tests/StabilityChecks.java maintenance/tests/HudAnimChecks.java maintenance/tests/UpdatePackageChecks.java maintenance/tests/UpdateChecks.java
Check-BuildExit 'test compilation'
# Run in a fresh directory so optional fixtures cannot read unrelated downloads.
Push-Location "$work/tests"
try {
    & $java -Xmx32m -cp "$work/tests;$work/main;$work/all" com.thegwchr.fuzzy.ModInstallChecks $work
    Check-BuildExit 'mod install'
    & $java -cp $testCp com.d4trainer.plus.GraphicsProfileChecks
    Check-BuildExit 'graphics'
    & $java -cp $testCp com.d4trainer.plus.StabilityChecks $work
    Check-BuildExit 'stability'
    & $java -cp $testCp com.thegwchr.fuzzy.UpdatePackageChecks
    Check-BuildExit 'installer'
    & $java -cp $testCp com.d4trainer.plus.UpdateChecks ..
    Check-BuildExit 'version, translation and HUD'
} finally { Pop-Location }
Write-Output "PASS $work"
} finally { Pop-Location }
