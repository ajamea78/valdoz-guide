#!/usr/bin/env bash
set -euo pipefail

# Valdoz Guide — Agensi.io Open-Core Packager
# Builds Agensi-compliant Core and Pro packages under dist/ with SKILL.md at the ZIP root.

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
DIST_DIR="$REPO_ROOT/dist"
CORE_DIR="$DIST_DIR/valdoz-guide-core"
PRO_DIR="$DIST_DIR/valdoz-guide-pro"

rm -rf "$CORE_DIR" "$PRO_DIR" "$DIST_DIR/valdoz-guide-core.zip" "$DIST_DIR/valdoz-guide-pro.zip"
mkdir -p "$CORE_DIR/rules" "$CORE_DIR/skills" "$CORE_DIR/scripts"
mkdir -p "$PRO_DIR/rules" "$PRO_DIR/skills" "$PRO_DIR/assets" "$PRO_DIR/scripts"

# --- Core Tier (Free) ---
cp "$REPO_ROOT/.agents/skills/valdoz-conductor/SKILL.md" "$CORE_DIR/SKILL.md"
sed -i '0,/^name: .*/s//name: valdoz-guide-core/' "$CORE_DIR/SKILL.md"
cp "$REPO_ROOT/AGENTS.md" "$CORE_DIR/"
cp "$REPO_ROOT/README.md" "$CORE_DIR/"
cp "$REPO_ROOT/LICENSE" "$CORE_DIR/"
cp "$REPO_ROOT/scripts/install.sh" "$CORE_DIR/scripts/"
cp "$REPO_ROOT/.agents/rules/valdoz-guardrails.md" "$CORE_DIR/rules/"
cp -r "$REPO_ROOT/.agents/skills/milestone-intake" "$CORE_DIR/skills/"
cp -r "$REPO_ROOT/.agents/skills/github-setup" "$CORE_DIR/skills/"
rm -rf "$CORE_DIR/skills/valdoz-conductor"

# Append packaged relative paths to Core root SKILL.md
cat >> "$CORE_DIR/SKILL.md" <<'EOF'

## Packaged Paths (Core)
- Guardrails: `rules/valdoz-guardrails.md`
- Milestone 1 (Intake): `skills/milestone-intake/SKILL.md`
- GitHub Setup: `skills/github-setup/SKILL.md`
EOF

# --- Pro Tier (Full 5-Milestone Suite + Visual Assets + Multi-GitHub) ---
cp "$REPO_ROOT/.agents/skills/valdoz-conductor/SKILL.md" "$PRO_DIR/SKILL.md"
sed -i '0,/^name: .*/s//name: valdoz-guide-pro/' "$PRO_DIR/SKILL.md"
cp "$REPO_ROOT/AGENTS.md" "$PRO_DIR/"
cp "$REPO_ROOT/README.md" "$PRO_DIR/"
cp "$REPO_ROOT/LICENSE" "$PRO_DIR/"
cp "$REPO_ROOT/scripts/install.sh" "$PRO_DIR/scripts/"
cp "$REPO_ROOT/.agents/rules/valdoz-guardrails.md" "$PRO_DIR/rules/"
cp -r "$REPO_ROOT/.agents/skills/"* "$PRO_DIR/skills/"
if [ -d "$REPO_ROOT/pro/.agents/skills" ]; then
  cp -r "$REPO_ROOT/pro/.agents/skills/"* "$PRO_DIR/skills/"
fi
rm -rf "$PRO_DIR/skills/valdoz-conductor"
if [ -d "$REPO_ROOT/pro/.agents/skills/milestone-brand-ui/assets" ]; then
  cp -r "$REPO_ROOT/pro/.agents/skills/milestone-brand-ui/assets/"* "$PRO_DIR/assets/"
fi

# Append packaged relative paths to Pro root SKILL.md
cat >> "$PRO_DIR/SKILL.md" <<'EOF'

## Packaged Paths (Pro)
- Guardrails: `rules/valdoz-guardrails.md`
- Milestone 1 (Intake): `skills/milestone-intake/SKILL.md`
- Milestone 2 (Brand & UI): `skills/milestone-brand-ui/SKILL.md`
  - Starter Templates: `assets/brand-board-template.html`, `assets/saas-app-board.html`, `assets/storefront-editorial-board.html`
- Milestone 3 (Architecture): `skills/milestone-architecture/SKILL.md`
- Milestone 4 (Infra & Security): `skills/milestone-infra-sec/SKILL.md`
- Milestone 5 (Build & QA): `skills/milestone-build-qa/SKILL.md`
- GitHub Setup: `skills/github-setup/SKILL.md`
EOF

# Build ZIP archives with SKILL.md at the ZIP root
if command -v zip >/dev/null 2>&1; then
  (cd "$CORE_DIR" && zip -rq "$DIST_DIR/valdoz-guide-core.zip" .)
  (cd "$PRO_DIR" && zip -rq "$DIST_DIR/valdoz-guide-pro.zip" .)
  echo "Created ZIP archives in: $DIST_DIR/"
fi

echo "Packaged Core -> $CORE_DIR"
echo "Packaged Pro  -> $PRO_DIR"
