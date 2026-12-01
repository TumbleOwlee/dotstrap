#!/bin/bash
# Claude Code.

module claude --no-minimal --desc "Claude Code"

# The native installer puts claude into ~/.local/bin and updates it by itself
function claude_install {
    if ! command -v claude >/dev/null 2>&1; then
        download https://claude.ai/install.sh "$TMPDIR/claude-install.sh"
        run bash "$TMPDIR/claude-install.sh"
    fi
    add_command_to_path claude
}

# Return 0 if a plugin is installed in the user scope: claude_has_plugin <id>
function claude_has_plugin {
    claude plugin list --json | python3 -c '
import json, sys
sys.exit(not any(p.get("id") == sys.argv[1] and p.get("scope") == "user" for p in json.load(sys.stdin)))
' "$1"
}
