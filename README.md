# Valdoz Guide

A pure Markdown, zero-bloat project conductor for **Google Antigravity**, **Claude Code**, **Cursor**, **Codex CLI**, **Gemini CLI**, **GitHub Copilot**, and **Windsurf**.

Valdoz Guide replaces heavy Python/SCAR scaffolding with lightweight `.agents/` rules, universal `AGENTS.md` guardrails, and progressive milestone skills that keep every project grounded, verifiable, and strictly user-approved.

## Cross-Agent Compatibility

- **Universal Router**: Root `AGENTS.md` routes `AGENTS.md`-aware coding agents (Codex CLI, Gemini CLI, etc.) to `.agents/rules/valdoz-guardrails.md` and `.agents/skills/valdoz-conductor/SKILL.md` without duplicating the full rulebook. Other harnesses (Claude Code, Cursor, Windsurf, GitHub Copilot) can point their instruction file to `AGENTS.md` or copy `SKILL.md`.
- **Standard Skills**: Every `SKILL.md` under `.agents/skills/` uses standard `name` + `description` YAML frontmatter compatible with Antigravity and Agensi.io.

## Free Core vs. Pro Suite

| Tier | Price | What's Included | Get It on Agensi |
|---|---|---|---|
| **Valdoz Guide Core** | **$0 (Free)** | Workspace scanner, 1-question-at-a-time `BLUEPRINT.md` intake, multi-account GitHub SSH binding, and hard approval gates. | [Get Core on Agensi](https://www.agensi.io/r/AKHALIL?utm_source=github) |
| **Valdoz Guide Pro** | **$14.99** | Everything in Core plus browser-previewable HTML/SVG Brand & UI Direction Boards (`brand-board-template.html`, `saas-app-board.html`, `storefront-editorial-board.html`), schema & API contracts, default-deny RBAC/RLS security baselines, and sequenced slice-by-slice QA gates. | [Get Pro on Agensi](https://www.agensi.io/r/AKHALIL?utm_source=github) |

## Quick Install

From your target project root (copies `.agents/rules/`, `.agents/skills/`, and `AGENTS.md`):

```bash
bash "/path/to/valdoz-guide/scripts/install.sh" .
```

If you have `pro/.agents/skills/` locally, pass `--pro` to include Pro milestone skills:

```bash
bash "/path/to/valdoz-guide/scripts/install.sh" --pro .
```

## Packaging for Agensi.io

```bash
bash scripts/package-agensi.sh
```

Outputs clean standalone folders (and `.zip` archives if `zip` is installed) under `dist/valdoz-guide-core` and `dist/valdoz-guide-pro`.
