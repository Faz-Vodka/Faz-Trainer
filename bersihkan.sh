#!/usr/bin/env bash
# Memindahkan file yang tidak dipakai build ke arsip di LUAR repo (bisa dikembalikan).
set -euo pipefail
cd /workspaces/Faz-Trainer
[ -f build.sh ] && [ -f hud/FazVodka.java ] || { echo "Bukan folder proyek"; exit 1; }
ARSIP="/workspaces/arsip-faz-$(date +%m%d-%H%M%S)"
mkdir -p "$ARSIP"
shopt -s nullglob
for f in *.zip vlogo.py; do
  [ -f "$f" ] && mv -v -- "$f" "$ARSIP/"
done
# Hasil sementara, dibuat ulang otomatis oleh build.
rm -rf work __pycache__ build.log out/*.idsig
echo; echo "Arsip: $ARSIP ($(du -sh "$ARSIP" | cut -f1))"
echo "APK di out/ tidak disentuh:"; ls -lh out/*.apk 2>/dev/null || true
