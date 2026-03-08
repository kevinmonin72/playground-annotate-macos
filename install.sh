#!/bin/bash
# Installation Playground Annotate - macOS
set -e

echo "Installation Playground Annotate..."

# 1. Dependencies
brew install python-tk fswatch 2>/dev/null || true
pip3 install pillow tkinterdnd2 2>/dev/null || pip install pillow tkinterdnd2

# 2. Copy files
mkdir -p ~/playground
cp annotate.py ~/playground/annotate.py
cp watcher.sh ~/playground/watcher.sh
chmod +x ~/playground/watcher.sh

# 3. Wrapper
mkdir -p ~/.local/bin
cat > ~/.local/bin/annotate << 'EOF'
#!/bin/bash
python3 ~/playground/annotate.py "$@"
EOF
chmod +x ~/.local/bin/annotate

# 4. Claude Code hook
mkdir -p ~/.claude/hooks
cp hooks/prompt-image-intercept.sh ~/.claude/hooks/
chmod +x ~/.claude/hooks/prompt-image-intercept.sh

# 5. Configure Claude Code settings.json
python3 - << 'PYEOF'
import json, os
settings_path = os.path.expanduser("~/.claude/settings.json")
settings = {}
if os.path.exists(settings_path):
    with open(settings_path) as f:
        settings = json.load(f)
settings.setdefault("hooks", {})["UserPromptSubmit"] = [
    {"hooks": [{"type": "command", "command": "~/.claude/hooks/prompt-image-intercept.sh"}]}
]
with open(settings_path, "w") as f:
    json.dump(settings, f, indent=2)
print("Hook Claude Code configured")
PYEOF

# 6. Screenshots directory
defaults write com.apple.screencapture location ~/Pictures/Screenshots
mkdir -p ~/Pictures/Screenshots

echo "Installation complete!"
echo "Usage: Drag a screenshot into Claude Code + Enter"
