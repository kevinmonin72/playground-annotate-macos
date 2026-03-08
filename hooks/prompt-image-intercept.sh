#!/bin/bash
input=$(cat)
prompt=$(echo "$input" | python3 -c "import json,sys; print(json.load(sys.stdin).get('prompt','').strip())" 2>/dev/null)

if [[ -z "$prompt" ]]; then
    latest=$(ls -t /var/folders/t1/*/T/TemporaryItems/NSIRD_screencaptureui_*/*.png 2>/dev/null | head -1)
    [[ -z "$latest" ]] && latest=$(ls -t ~/Pictures/Screenshots/*.png 2>/dev/null | head -1)

    if [[ -n "$latest" ]]; then
        # Sauvegarde l'ID de la fenêtre Terminal active (Claude Code)
        /usr/bin/osascript -e 'tell application "Terminal" to set id of front window' > /tmp/claude_target_window.txt 2>/dev/null

        # Lance la GUI directement en background (pas de nouveau terminal)
        source /Users/kevinmonin/playground/.venv/bin/activate
        python /Users/kevinmonin/playground/annotate.py "$latest" &

        echo "Annotation en cours..."
        exit 2
    fi
fi
exit 0
