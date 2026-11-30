#!/bin/bash
# Removes Claude Code and Gemini CLI setup from this machine.
# Run: bash ~/dotfiles/uninstall_claude_gemini.sh
# Dotfiles-repo wiring (setup scripts, config dirs, makesymlinks stanzas, rc lines)
# is removed separately as repo commits.

set -u

remove() {
    if [ -e "$1" ] || [ -L "$1" ]; then
        rm -rf "$1"
        echo "removed  $1"
    else
        echo "absent   $1"
    fi
}

echo "Removing Claude Code..."
remove "$HOME/.claude"
remove "$HOME/.claude.json"
remove "$HOME/.cache/claude"
remove "$HOME/.config/claude-code-vertex"
remove "$HOME/.ssh/.claude" # stray per-dir settings from Claude runs in ~/.ssh

echo "Removing Gemini CLI..."
remove "$HOME/.gemini"
if command -v npm >/dev/null 2>&1 && npm ls -g --depth=0 2>/dev/null | grep -q "@google/gemini-cli"; then
    npm uninstall -g @google/gemini-cli
else
    echo "absent   npm @google/gemini-cli"
fi

echo ""
echo "Done."
