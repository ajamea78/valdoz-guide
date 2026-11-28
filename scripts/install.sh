#!/usr/bin/env bash
set -euo pipefail

# Valdoz Guide — One-Command Installer
# Supports both GitHub repo layout (.agents/) and packaged Agensi ZIP layout (rules/, skills/).

INSTALL_PRO=false
TARGET_DIR=""

for arg in "$@"; do
  case "$arg" in
    --pro)
      INSTALL_PRO=true
      ;;
    -h|--help)
      echo "Usage: bash install.sh [--pro] [target_dir]"
      exit 0
      ;;
    *)
      if [ -n "$TARGET_DIR" ]; then
        echo "Error: Unexpected argument '$arg'" >&2
        exit 1
      fi
      TARGET_DIR="$arg"
      ;;
  esac
done

TARGET_DIR="${TARGET_DIR:-.}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"

if [ -d "$REPO_ROOT/.agents/rules" ] && [ -d "$REPO_ROOT/.agents/skills" ]; then
  RULES_SRC="$REPO_ROOT/.agents/rules"
  SKILLS_SRC="$REPO_ROOT/.agents/skills"
elif [ -d "$REPO_ROOT/rules" ] && [ -d "$REPO_ROOT/skills" ]; then
  RULES_SRC="$REPO_ROOT/rules"
  SKILLS_SRC="$REPO_ROOT/skills"
else
  echo "Error: Could not find rules/skills directories under $REPO_ROOT" >&2
  exit 1
fi

mkdir -p "$TARGET_DIR/.agents/rules" "$TARGET_DIR/.agents/skills"

cp -r "$RULES_SRC/"* "$TARGET_DIR/.agents/rules/"
cp -r "$SKILLS_SRC/"* "$TARGET_DIR/.agents/skills/"

# In packaged Agensi ZIPs, valdoz-conductor is placed at root SKILL.md
if [ -f "$REPO_ROOT/SKILL.md" ] && [ ! -d "$TARGET_DIR/.agents/skills/valdoz-conductor" ]; then
  mkdir -p "$TARGET_DIR/.agents/skills/valdoz-conductor"
  cp "$REPO_ROOT/SKILL.md" "$TARGET_DIR/.agents/skills/valdoz-conductor/SKILL.md"
fi

if [ "$INSTALL_PRO" = true ]; then
  if [ -d "$REPO_ROOT/pro/.agents/skills" ]; then
    cp -r "$REPO_ROOT/pro/.agents/skills/"* "$TARGET_DIR/.agents/skills/"
  else
    echo "Warning: --pro specified, but pro/.agents/skills/ not found in $REPO_ROOT" >&2
  fi
fi

if [ -f "$REPO_ROOT/AGENTS.md" ]; then
  cp "$REPO_ROOT/AGENTS.md" "$TARGET_DIR/AGENTS.md"
fi

echo "Valdoz Guide installed into: $TARGET_DIR/.agents/ (and $TARGET_DIR/AGENTS.md)"
echo "Start your coding agent session and run valdoz-conductor to scan your workspace."
