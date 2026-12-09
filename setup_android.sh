#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

if [[ ! -d android ]]; then
  tmp=$(mktemp -d)
  trap 'rm -rf "$tmp"' EXIT
  flutter create --no-pub --platforms=android --org com.gravitystudio --project-name gravity_ai_studio "$tmp/gravity_ai_studio"
  cp -R "$tmp/gravity_ai_studio/android" .
  cp "$tmp/gravity_ai_studio/.metadata" .
fi

python3 - <<'PY'
from pathlib import Path
p=Path('android/app/src/main/AndroidManifest.xml')
s=p.read_text()
if 'android.permission.INTERNET' not in s:
    s=s.replace('<application','<uses-permission android:name="android.permission.INTERNET" />\n    <application',1)
s=s.replace('android:label="gravity_ai_studio"','android:label="Gravity AI Studio"')
p.write_text(s)
PY
