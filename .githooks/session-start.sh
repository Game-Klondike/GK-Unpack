#!/bin/sh
# © 2026 Game Klondike. All rights reserved.
# SessionStart hook: brand author + shared git hooks for this repo. Canonical copy: GK-Core scripts/git-hooks/.
cd "${CLAUDE_PROJECT_DIR:-.}" 2>/dev/null || exit 0
git rev-parse --git-dir >/dev/null 2>&1 || exit 0
git config user.name 'Game Klondike'
git config user.email '338345709+gameklondike@users.noreply.github.com'
[ -d .githooks ] && { chmod +x .githooks/* 2>/dev/null; git config core.hooksPath .githooks; }
exit 0
