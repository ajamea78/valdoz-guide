# Valdoz Guide

A pure Markdown, zero-bloat project conductor for **Google Antigravity**.

Valdoz Guide replaces heavy Python/SCAR scaffolding with lightweight `.agents/` rules and progressive milestone skills that keep every project grounded, verifiable, and strictly user-approved.

## Structure

- `.agents/rules/valdoz-guardrails.md` — Always-on guardrails (workspace scan first, zero hallucination, 1 question at a time, hard approval gates, progressive skill loading).
- `.agents/skills/valdoz-conductor/SKILL.md` — Session-start workspace scanner and 5-milestone roadmap mapper.
- `.agents/skills/milestone-intake/SKILL.md` — Adaptive discovery → `BLUEPRINT.md`.
- `.agents/skills/milestone-brand-ui/SKILL.md` — Design research & `.agents/preview/brand-board.html`.
- `.agents/skills/milestone-architecture/SKILL.md` — Schema, API contracts, folder tree & build slices.
- `.agents/skills/milestone-infra-sec/SKILL.md` — Per-repo GitHub SSH/identity binding, hosting/storage, `.env.example`, RBAC/RLS & validation.
- `.agents/skills/milestone-build-qa/SKILL.md` — Slice-by-slice build, verification & gated `git push`.
- `scripts/install.sh` — One-command installer for new or existing projects.

## Quick Install

From your target project root:

```bash
bash /path/to/valdoz-guide/scripts/install.sh .
```
