#!/usr/bin/env bash
# FPS=0 : pakai libd4ext asli. LUDASHI=1 : nama paket com.ludashi.benchmark.
set -euo pipefail
cd "$(dirname "$0")"
T="$HOME/faz-tools"; BT="$T/sdk/build-tools/36.0.0"; AJ="$T/sdk/platforms/android-36/android.jar"
NDK="$T/sdk/ndk/27.3.13750724"
[ -f "$T/apktool.jar" ] && [ -f "$AJ" ] || bash setup.sh
APK=input/original.apk
[ -f "$APK" ] || { echo "Taruh APK asli di $APK"; exit 1; }
# Opsional: PKG=nama.paket  LABEL="Nama di HP"  NAMA=nama-file-apk
DEF=com.d4trainer.gtav; [ "${LUDASHI:-0}" = 1 ] && DEF=com.ludashi.benchmark
PKG="${PKG:-$DEF}"
[[ "$PKG" =~ ^[a-zA-Z][a-zA-Z0-9_]*(\.[a-zA-Z][a-zA-Z0-9_]*)+$ ]] || { echo "Nama paket tidak valid: $PKG"; exit 1; }
LABEL="${LABEL:-Grand Theft Auto V}"
OUT="out/${NAMA:-FazTrainer-$(date +%m%d-%H%M%S)}.apk"
[ ! -e "$OUT" ] || { echo "$OUT sudah ada, pakai NAMA lain"; exit 1; }
rm -rf work; mkdir -p work/classes work/dex out

java -jar "$T/apktool.jar" d -f "$APK" -o work/app
bash brand.sh
python3 menu.py
python3 geser.py
python3 tetap.py
python3 tinggi.py
python3 resize.py
python3 drag.py
M=work/app/AndroidManifest.xml
sed -i "s/package=\"com\.d4trainer\.gtav\"/package=\"$PKG\"/; s/FazTrainer/$LABEL/g" "$M"
# Authority & izin ikut nama paket, supaya bisa dipasang berdampingan.
sed -i -E "/android:authorities=|<permission |<uses-permission /s/com\.d4trainer\.gtav\./$PKG./g" "$M"
sed -i "s|</application>|<provider android:name=\"com.d4trainer.overlay.FazHudInit\" android:authorities=\"$PKG.fazhud\" android:exported=\"false\" android:process=\":game\"/></application>|" "$M"
sed -i "s|</application>|<activity android:name=\"com.d4trainer.overlay.FazImport\" android:exported=\"false\"/></application>|" "$M"
python3 vodka.py
mkdir -p work/app/assets/fazfonts && cp fonts/* work/app/assets/fazfonts/
for d in icons/*; do cp "$d"/*.png "work/app/res/$(basename "$d")/"; done

if [ "${FPS:-1}" = 1 ]; then
  [ -d "$NDK" ] || "$T/sdk/cmdline-tools/latest/bin/sdkmanager" "ndk;27.3.13750724"
  python3 fps.py
  python3 vkprobe.py
  python3 vkfx.py
  python3 vkdepth.py
  python3 fgcek.py
  python3 fg2.py
  python3 fg4.py
  LS="${LSFG:-/workspaces/lsfg}"; LB="${LSFG_BUILD:-/workspaces/lsfg-build}"
  CXX="$NDK/toolchains/llvm/prebuilt/linux-x86_64/bin/clang++"
  DX="$LS/thirdparty/dxbc/include"
  FGF="--target=aarch64-linux-android29 -std=c++20 -O2 -fPIC -fvisibility=hidden -I$LS/include -I$LS/src -I$DX/dxbc -I$DX/spirv -I$DX/util -I$DX/dxvk -I$LS/thirdparty/pe-parse/pe-parser-library/include -I$LS/thirdparty/volk -I$LS/framegen/public -DVK_USE_PLATFORM_ANDROID_KHR"
  "$CXX" $FGF -c faz_fg.cpp -o work/faz_fg.o
  "$CXX" $FGF -c "$LS/src/extract/trans.cpp" -o work/trans.o
  LIBFG="$(find "$LB" -name liblsfg-vk-framegen.a | head -1)"; LIBVOLK="$(find "$LB" -name libvolk.a | head -1)"
  LIBDXBC="$(find "$LB" -name libdxbc.a | head -1)"; LIBPE="$(find "$LB" -name libpe-parse.a | head -1)"
  "$NDK/shader-tools/linux-x86_64/glslc" -O -mfmt=c faz_enb.comp -o work/faz_enb_spv.inc
  "$NDK/toolchains/llvm/prebuilt/linux-x86_64/bin/clang++" --target=aarch64-linux-android29 -shared -std=c++17 -O2 -fPIC \
    -fvisibility=hidden -ffunction-sections -fdata-sections -fno-rtti -fno-exceptions -static-libstdc++ \
    -Wl,--gc-sections -Wl,--no-undefined -Wl,--exclude-libs,ALL -Wl,-z,max-page-size=16384 -Wl,-z,common-page-size=16384 -Wl,-s \
    work/libd4ext_faz.cpp work/faz_fg.o work/trans.o "$LIBFG" "$LIBVOLK" "$LIBDXBC" "$LIBPE" -llog -ldl -landroid -o work/app/lib/arm64-v8a/libd4ext.so
fi

javac -source 8 -target 8 -implicit:none -sourcepath d4-source/api:stub -cp "$AJ" -d work/classes hud/*.java
"$BT/d8" --min-api 26 --lib "$AJ" --output work/dex $(find work/classes -name '*.class')
java -Xmx1g -jar "$T/apktool.jar" b -j 1 work/app -o work/unsigned.apk
unzip -Z1 work/unsigned.apk > work/list.txt
N=2; while grep -qx "classes$N.dex" work/list.txt; do N=$((N+1)); done
cp work/dex/classes.dex "work/classes$N.dex"
(cd work && zip -q unsigned.apk "classes$N.dex")

"$BT/zipalign" -P 16 -f 4 work/unsigned.apk work/aligned.apk
[ -f faz.keystore ] || keytool -genkeypair -keystore faz.keystore -storepass fazfaz123 -keypass fazfaz123 -alias faz -keyalg RSA -keysize 2048 -validity 10000 -dname CN=FazTrainer
KS="--ks faz.keystore --ks-pass pass:fazfaz123"; [ "${LUDASHI:-0}" = 1 ] && KS="--ks vodfa.p12 --ks-key-alias vodfa --ks-pass pass:vodfa123"
"$BT/apksigner" sign $KS --out "$OUT" work/aligned.apk
"$BT/apksigner" verify "$OUT"
echo "Jadi: $OUT (paket $PKG)"
