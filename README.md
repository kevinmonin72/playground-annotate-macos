# Playground Annotate — macOS

Annotate your screenshots directly from Claude Code terminal.

## Workflow

1. `Cmd+Shift+4` — take a screenshot
2. Drag it into Claude Code terminal + Enter
3. Annotation GUI opens — click on zones, type your notes
4. **"Envoyer & Executer"** — injected and executed in Claude Code

## Behavior

- Image only + Enter → annotator opens
- Image + text + Enter → sent directly to Claude (no annotation)
- Works in any Claude Code conversation

## Installation

```bash
git clone https://github.com/kevinmonin/playground-annotate-macos
cd playground-annotate-macos
chmod +x install.sh && ./install.sh
```

## Prerequisites

- macOS 12+
- Claude Code CLI
- Python 3.10+
- Homebrew
