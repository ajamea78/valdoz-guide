---
name: valdoz-conductor
description: Scans the workspace at session start, maps the 5-milestone Valdoz Guide roadmap, and confirms the active starting milestone.
---

# Valdoz Conductor

Run this skill at the beginning of every session before taking any action.

## Step 1: Workspace Scan
Inspect the workspace to determine project state:
1. **Blueprint**: Check for `BLUEPRINT.md`.
2. **Specs**: Check for Gemini / AI Studio `.md` specs, PRDs, or design docs.
3. **Codebase**: Check for existing application files (`package.json`, `pyproject.toml`, `src/`, etc.).
4. **Brand Assets**: Check for `.agents/preview/brand-board.html`, logos, or style guides.
5. **Git & SSH**: Check `git status`, `git remote -v`, local `git config user.name` / `user.email`, and `~/.ssh/config` host aliases.

## Step 2: Map the 5-Milestone Roadmap
Present the current status against the 5 milestones:
1. **Milestone 1 — Intake (`milestone-intake`)**: Discovery & `BLUEPRINT.md`
2. **Milestone 2 — Brand & UI (`milestone-brand-ui`)**: Visual identity & `.agents/preview/brand-board.html`
3. **Milestone 3 — Architecture (`milestone-architecture`)**: Schema, API contracts, folder tree & build slices
4. **Milestone 4 — Infra & Security (`milestone-infra-sec`)**: Per-repo GitHub binding, hosting/storage, `.env.example`, RBAC/RLS & validation
5. **Milestone 5 — Build & QA (`milestone-build-qa`)**: Slice-by-slice implementation, verification & gated git push

## Step 3: Confirm Starting Milestone
- Summarize what was found in the scan.
- Recommend the next logical milestone (e.g., Milestone 1 if no `BLUEPRINT.md`, or the first incomplete milestone).
- Ask the user to confirm before loading that milestone's `SKILL.md`.
