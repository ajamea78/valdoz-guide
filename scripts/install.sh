#!/usr/bin/env bash
set -euo pipefail

# Valdoz Guide — One-Command Installer
# Copies .agents/rules and .agents/skills into the target project directory.

TARGET_DIR="${1:-.}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"

mkdir -p "$TARGET_DIR/.agents/rules" "$TARGET_DIR/.agents/skills"

cp -r "$REPO_ROOT/.agents/rules/"* "$TARGET_DIR/.agents/rules/"
cp -r "$REPO_ROOT/.agents/skills/"* "$TARGET_DIR/.agents/skills/"

echo "Valdoz Guide installed into: $TARGET_DIR/.agents/"
echo "Start your Antigravity session and it will automatically scan your workspace."
