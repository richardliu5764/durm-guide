#!/usr/bin/env bash
#
# Install the Google Stitch skill as a PERSONAL (user-level) Claude Code skill,
# making it available across ALL projects on this machine.
#
# Personal skills live in ~/.claude/skills/<name>/SKILL.md and are loaded by
# Claude Code at session startup for every project you open.
#
# Usage:
#   ./install.sh            # copy into ~/.claude/skills/google-stitch
#   ./install.sh --link     # symlink instead (auto-updates when this repo changes)
#
set -euo pipefail

SRC_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DEST_ROOT="${HOME}/.claude/skills"
DEST_DIR="${DEST_ROOT}/google-stitch"

mkdir -p "${DEST_ROOT}"

if [[ "${1:-}" == "--link" ]]; then
  rm -rf "${DEST_DIR}"
  ln -s "${SRC_DIR}" "${DEST_DIR}"
  echo "Symlinked ${DEST_DIR} -> ${SRC_DIR}"
else
  mkdir -p "${DEST_DIR}"
  cp "${SRC_DIR}/SKILL.md" "${DEST_DIR}/SKILL.md"
  echo "Installed SKILL.md to ${DEST_DIR}"
fi

echo
echo "Done. Restart Claude Code (start a new session) to load the skill."
echo "It will auto-trigger on design requests, or run it explicitly with: /google-stitch"
