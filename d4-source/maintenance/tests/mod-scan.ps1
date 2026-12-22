# Run from the project root with PowerShell 7 and JDK 17.
param([string]$jdk=(Join-Path $env:JAVA_HOME "bin"))
$ErrorActionPreference='Stop'
$work='build/checks/perfaudit'
$src='maintenance/java/ModVault.java'
$null=New-Item -ItemType Directory -Force "$work/maintenance/java"
Copy-Item -LiteralPath $src -Destination "$work/$src"
git -c core.autocrlf=false apply --reverse "--directory=$work" maintenance/tests/mod-patterns.patch
if ($LASTEXITCODE) {throw 'Patch does not match optimized source'}
$result=@{}
foreach ($name in 'baseline','optimized') {
    $classes="$work/$name-classes"
    $file=if ($name -eq 'baseline') {"$work/$src"} else {$src}
    & "$jdk/javac.exe" -encoding UTF-8 -d $classes $file maintenance/java/ModMirror.java maintenance/tests/ModInstallChecks.java maintenance/tests/ModScanAllocation.java
    if ($LASTEXITCODE) {throw "Compilation failed for $name"}
    & "$jdk/java.exe" -Xmx32m -cp $classes com.thegwchr.fuzzy.ModInstallChecks $work
    if ($LASTEXITCODE) {throw "Mod install failed for $name"}
    $bytes=& "$jdk/java.exe" -Xmx32m -cp $classes com.thegwchr.fuzzy.ModScanAllocation $work
    if ($LASTEXITCODE) {throw "Scan failed for $name"}
    $result[$name]=[long]$bytes
}
$result | ConvertTo-Json | Tee-Object -FilePath "$work/mod-scan.json"
if ($result.optimized -ge $result.baseline) {throw 'No allocation reduction measured'}
