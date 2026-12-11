#!/usr/bin/env bash
# Download a short video (Instagram Reel / TikTok / any yt-dlp-supported URL) and
# hand it to the vendored `watch` skill (Gemini engine) for a timestamped summary.
# Usage: fetch_and_watch.sh <url> [extra watch.py args]
# Optional: COOKIES_FILE=/path/cookies.txt  (Instagram often needs a logged-in session)
set -euo pipefail
URL="${1:?usage: fetch_and_watch.sh <url> [watch.py args]}"; shift || true
HERE="$(cd "$(dirname "$0")" && pwd)"
WATCH="$HERE/../../watch/scripts/watch.py"
OUT="${TMPDIR:-/tmp}/learn-short-video"; mkdir -p "$OUT"
ARGS=(-f "mp4/best[height<=720]/best" --max-filesize 100M --no-playlist -o "$OUT/%(id)s.%(ext)s" --print after_move:filepath)
[ -n "${COOKIES_FILE:-}" ] && ARGS+=(--cookies "$COOKIES_FILE")
FILE="$(yt-dlp "${ARGS[@]}" "$URL" | tail -1)"
[ -f "$FILE" ] || { echo "download failed: no file produced for $URL" >&2; exit 2; }
echo "[learn-short-video] downloaded: $FILE" >&2
python3 "$WATCH" "$FILE" --engine gemini "$@"
