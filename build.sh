#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
T="$HOME/faz-tools"; BT="$T/sdk/build-tools/36.0.0"; AJ="$T/sdk/platforms/android-36/android.jar"
[ -f "$T/apktool.jar" ] && [ -f "$AJ" ] || bash setup.sh
APK=input/original.apk
[ -f "$APK" ] || { echo "Taruh APK asli di $APK"; exit 1; }
rm -rf work out; mkdir -p work/classes work/dex out

java -jar "$T/apktool.jar" d -s -f "$APK" -o work/app
M=work/app/AndroidManifest.xml
sed -i 's/package="com\.d4trainer\.gtav"/package="com.ludashi.benchmark"/; s/Grand Theft Auto V/FazTrainer/g' "$M"
sed -i 's|</application>|<provider android:name="com.d4trainer.overlay.FazHudInit" android:authorities="com.ludashi.benchmark.fazhud" android:exported="false" android:process=":game"/></application>|' "$M"
grep -q FazHudInit "$M" && grep -q 'com.ludashi.benchmark"' "$M" || { echo "Manifest gagal diubah"; exit 1; }
for d in icons/*; do cp "$d"/*.png "work/app/res/$(basename "$d")/"; done

javac -source 8 -target 8 -cp "$AJ" -d work/classes hud/*.java
"$BT/d8" --min-api 26 --lib "$AJ" --output work/dex $(find work/classes -name '*.class')

java -jar "$T/apktool.jar" b work/app -o work/unsigned.apk
N=2; while unzip -l work/unsigned.apk | grep -q " classes$N.dex$"; do N=$((N+1)); done
cp work/dex/classes.dex "work/classes$N.dex"
(cd work && zip -q unsigned.apk "classes$N.dex")

"$BT/zipalign" -P 16 -f 4 work/unsigned.apk work/aligned.apk
[ -f faz.keystore ] || keytool -genkeypair -keystore faz.keystore -storepass fazfaz123 -keypass fazfaz123 -alias faz -keyalg RSA -keysize 2048 -validity 10000 -dname CN=FazTrainer
"$BT/apksigner" sign --ks faz.keystore --ks-pass pass:fazfaz123 --ks-key-alias faz --out out/FazTrainer.apk work/aligned.apk
"$BT/apksigner" verify out/FazTrainer.apk
echo "Jadi: out/FazTrainer.apk"
