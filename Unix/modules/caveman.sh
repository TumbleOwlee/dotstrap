#!/bin/bash
# caveman as Claude Code plugin.

module caveman --no-minimal --desc "caveman Claude Code plugin" --deps "claude"

function caveman_install {
    if claude plugin marketplace list --json | grep -q '"name": *"caveman"'; then
        run claude plugin marketplace update caveman
    else
        run claude plugin marketplace add JuliusBrussee/caveman
    fi
    if ! claude_has_plugin caveman@caveman; then
        run claude plugin install --scope user caveman@caveman
    fi
}
