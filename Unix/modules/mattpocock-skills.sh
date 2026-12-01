#!/bin/bash
# mattpocock-skills as Claude Code plugin.

module mattpocock-skills --no-minimal --desc "mattpocock-skills Claude Code plugin" --deps "claude"

function mattpocock_skills_install {
    # A fresh Claude Code installation may not know the official marketplace yet
    if claude plugin marketplace list --json | grep -q '"name": *"claude-plugins-official"'; then
        run claude plugin marketplace update claude-plugins-official
    else
        run claude plugin marketplace add anthropics/claude-plugins-official
    fi
    if ! claude_has_plugin mattpocock-skills@claude-plugins-official; then
        run claude plugin install --scope user mattpocock-skills@claude-plugins-official
    fi
}
