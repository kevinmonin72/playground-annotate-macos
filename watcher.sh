#!/bin/bash
LOG="/Users/kevinmonin/playground/watcher.log"
ANNOTATE="/Users/kevinmonin/.local/bin/annotate"
WATCH_DIR="/Users/kevinmonin/Pictures/Screenshots"
SEEN="/tmp/playground_seen.txt"
TIMESTAMP="/tmp/playground_ts"

echo "[watcher] $(date) START pid=$$" >> "$LOG"
touch "$TIMESTAMP"
touch "$SEEN"

while true; do
    sleep 2

    while IFS= read -r file; do
        [ -f "$file" ] || continue
        grep -qxF "$file" "$SEEN" && continue

        echo "$file" >> "$SEEN"
        echo "[watcher] DETECTED: $file" >> "$LOG"
        sleep 0.5

        escaped_file="${file//\'/\'\\\'\'}"
        /usr/bin/osascript << OSASCRIPT >> "$LOG" 2>&1
tell application "Terminal"
    activate
    do script "$ANNOTATE '${escaped_file}'"
end tell
OSASCRIPT
        echo "[watcher] Done" >> "$LOG"

    done < <(find "$WATCH_DIR" -name "*.png" -newer "$TIMESTAMP" 2>/dev/null)
done
