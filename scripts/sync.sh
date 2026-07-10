#!/usr/bin/env bash
# Run from the project root, after adding this repo as a submodule at .claude/shared:
#   git submodule add <url> .claude/shared
#
# Copies shared skills/agents/commands into the project's own .claude/ tree so Claude
# Code discovers them directly (it only reads .claude/skills, .claude/agents,
# .claude/commands — not arbitrary nested paths). This keeps .claude/ itself a normal,
# non-submodule directory, so the project can freely add its own skills/agents and a
# gitignored settings.local.json alongside the shared ones without touching this repo.
set -euo pipefail

SRC=".claude/shared"
DEST=".claude"

if [ ! -d "$SRC" ]; then
  echo "error: $SRC not found — add the submodule first: git submodule add <url> .claude/shared" >&2
  exit 1
fi

for kind in skills agents commands; do
  mkdir -p "$DEST/$kind"
  if [ -d "$SRC/$kind" ]; then
    cp -R "$SRC/$kind/." "$DEST/$kind/"
  fi
done

echo "Synced shared skills/agents/commands into $DEST/."
echo "These copies are generated — edit the originals in $SRC, then re-run this script. Don't hand-edit the copies, they'll be overwritten next sync."
