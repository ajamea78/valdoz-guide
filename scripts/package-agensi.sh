#!/usr/bin/env bash
set -euo pipefail

# Valdoz Guide — Agensi.io Open-Core Packager
# Builds clean standalone Core and Pro distributions under dist/ without .git or dev artifacts.

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
DIST_DIR="$REPO_ROOT/dist"
CORE_DIR="$DIST_DIR/valdoz-guide-core"
PRO_DIR="$DIST_DIR/valdoz-guide-pro"

rm -rf "$CORE_DIR" "$PRO_DIR"
mkdir -p "$CORE_DIR/.agents/rules" "$CORE_DIR/.agents/skills" "$CORE_DIR/scripts"
mkdir -p "$PRO_DIR/.agents/rules" "$PRO_DIR/.agents/skills" "$PRO_DIR/scripts"

# --- Core Tier (Free) ---
cp "$REPO_ROOT/AGENTS.md" "$CORE_DIR/"
cp "$REPO_ROOT/README.md" "$CORE_DIR/"
cp "$REPO_ROOT/LICENSE" "$CORE_DIR/"
cp "$REPO_ROOT/scripts/install.sh" "$CORE_DIR/scripts/"
cp "$REPO_ROOT/.agents/rules/valdoz-guardrails.md" "$CORE_DIR/.agents/rules/"
cp -r "$REPO_ROOT/.agents/skills/valdoz-conductor" "$CORE_DIR/.agents/skills/"
cp -r "$REPO_ROOT/.agents/skills/milestone-intake" "$CORE_DIR/.agents/skills/"

# --- Pro Tier (Full 5-Milestone Suite + Visual Assets + Multi-GitHub) ---
cp "$REPO_ROOT/AGENTS.md" "$PRO_DIR/"
cp "$REPO_ROOT/README.md" "$PRO_DIR/"
cp "$REPO_ROOT/LICENSE" "$PRO_DIR/"
cp "$REPO_ROOT/scripts/install.sh" "$PRO_DIR/scripts/"
cp "$REPO_ROOT/.agents/rules/valdoz-guardrails.md" "$PRO_DIR/.agents/rules/"
cp -r "$REPO_ROOT/.agents/skills/"* "$PRO_DIR/.agents/skills/"
if [ -d "$REPO_ROOT/pro/.agents/skills" ]; then
  cp -r "$REPO_ROOT/pro/.agents/skills/"* "$PRO_DIR/.agents/skills/"
fi

# Optional zip archives if `zip` is installed
if command -v zip >/dev/null 2>&1; then
  (cd "$DIST_DIR" && rm -f valdoz-guide-core.zip valdoz-guide-pro.zip && zip -rq valdoz-guide-core.zip valdoz-guide-core && zip -rq valdoz-guide-pro.zip valdoz-guide-pro)
  echo "Created ZIP archives in: $DIST_DIR/"
fi

echo "Packaged Core -> $CORE_DIR"
echo "Packaged Pro  -> $PRO_DIR"
