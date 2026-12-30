#!/usr/bin/env bash

# Installs the commit-msg hook in a Git repository.
#
# Usage:
#   ./install.sh                     installs in the current folder's repository
#   ./install.sh path/to/repository  installs in another repository

set -e

if [ "$1" = "-h" ] || [ "$1" = "--help" ]; then
    sed -n '3,7p' "$0" | sed 's/^# \{0,1\}//'
    exit 0
fi

SCRIPT_DIR=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
HOOK_SOURCE="$SCRIPT_DIR/commit-msg.sh"
TARGET=${1:-.}

if [ ! -f "$HOOK_SOURCE" ]; then
    echo "ERROR: commit-msg.sh not found in $SCRIPT_DIR"
    exit 1
fi

if ! git -C "$TARGET" rev-parse --git-dir > /dev/null 2>&1; then
    echo "ERROR: '$TARGET' is not a Git repository."
    exit 1
fi

# Git resolves the hooks path (it respects core.hooksPath and worktrees),
# relative to the repository folder.
HOOKS_DIR=$(git -C "$TARGET" rev-parse --git-path hooks)
case $HOOKS_DIR in
    /* | [A-Za-z]:*) ;;
    *) HOOKS_DIR="$TARGET/$HOOKS_DIR" ;;
esac

HOOK_DEST="$HOOKS_DIR/commit-msg"

mkdir -p "$HOOKS_DIR"

if [ -f "$HOOK_DEST" ] && ! cmp -s "$HOOK_SOURCE" "$HOOK_DEST"; then
    cp "$HOOK_DEST" "$HOOK_DEST.bak"
    echo "A different commit-msg hook already existed. Backup saved to: $HOOK_DEST.bak"
fi

cp "$HOOK_SOURCE" "$HOOK_DEST"
chmod +x "$HOOK_DEST"

echo "Hook installed at: $HOOK_DEST"
echo "Test it with: git commit --allow-empty -m \"message outside the pattern\" (it should be blocked)"
