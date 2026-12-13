#!/bin/zsh
set -euo pipefail
root="$(cd -- "$(dirname -- "$0")/.." && pwd -P)"
app="$root/dist/桌面歌词浮层.app"
if [[ ! -x "$app/Contents/MacOS/DesktopLyricOverlay" || ! -x "$app/Contents/Resources/desktop-lyric-overlay" ]]; then
  "$root/scripts/build-app.sh"
fi
"$app/Contents/Resources/desktop-lyric-overlay" --lyrics-json --interval-ms 300 \
  | "$app/Contents/MacOS/DesktopLyricOverlay" --stdin
