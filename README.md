# Valdoz Guide

A pure Markdown, zero-bloat project conductor for **Google Antigravity**, **Claude Code**, **Cursor**, **Codex CLI**, **Gemini CLI**, **GitHub Copilot**, and **Windsurf**.

Valdoz Guide replaces heavy Python/SCAR scaffolding with lightweight `.agents/` rules, universal `AGENTS.md` guardrails, and progressive milestone skills that keep every project grounded, verifiable, and strictly user-approved.

## Cross-Agent Compatibility

- **Universal Rules**: Root `AGENTS.md` mirrors `.agents/rules/valdoz-guardrails.md` so any `AGENTS.md`-aware coding agent enforces the same workspace-scan-first, zero-hallucination, 1-question-at-a-time, and approval-gate rules.
- **Standard Skills**: Every `SKILL.md` under `.agents/skills/` uses standard `name` + `description` YAML frontmatter compatible with Antigravity and Agensi.io.

## Open-Core Tiers (Agensi.io)

### Core (Free)
- `AGENTS.md` & `.agents/rules/valdoz-guardrails.md` — Always-on guardrails.
- `valdoz-conductor` — Session-start workspace scanner & 5-milestone roadmap mapper.
- `milestone-intake` — Adaptive 1-question-at-a-time discovery → `BLUEPRINT.md`.
- `scripts/install.sh`, `README.md`, `LICENSE`.

### Pro (Paid Bundle)
Includes everything in **Core**, plus:
- `milestone-brand-ui` + `assets/brand-board-template.html` — 3-direction SVG logo, palette, typography & mini-UI comparison board.
- `milestone-architecture` — Data schema, API contracts, folder tree & dependency-ordered build slices.
- `milestone-infra-sec` — Per-repo GitHub SSH/identity binding, dynamic hosting/storage, `.env.example`, RBAC/RLS & input validation.
- `milestone-build-qa` — Slice-by-slice build, verification & gated `git push`.
- `github-setup` — Multi-account GitHub SSH & local `.git/config` helper.

## Quick Install

From your target project root:

```bash
bash "/path/to/valdoz-guide/scripts/install.sh" .
```

## Packaging for Agensi.io

```bash
bash scripts/package-agensi.sh
```

Outputs clean standalone folders (and `.zip` archives if `zip` is installed) under `dist/valdoz-guide-core` and `dist/valdoz-guide-pro`.
