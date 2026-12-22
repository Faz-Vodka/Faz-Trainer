#!/usr/bin/env bash
set -euo pipefail
T="$HOME/faz-tools"; mkdir -p "$T/sdk/cmdline-tools"; cd "$T"
if [ ! -x sdk/cmdline-tools/latest/bin/sdkmanager ]; then
  curl -fL -o ct.zip https://dl.google.com/android/repository/commandlinetools-linux-11076708_latest.zip
  unzip -q ct.zip -d sdk/cmdline-tools && mv sdk/cmdline-tools/cmdline-tools sdk/cmdline-tools/latest
fi
yes | sdk/cmdline-tools/latest/bin/sdkmanager --licenses >/dev/null || true
sdk/cmdline-tools/latest/bin/sdkmanager "platforms;android-36" "build-tools;36.0.0"
curl -fL -o apktool.jar https://github.com/iBotPeaches/Apktool/releases/download/v3.0.3/apktool_3.0.3.jar
echo "Setup selesai."
