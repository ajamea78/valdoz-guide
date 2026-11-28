---
name: valdoz-conductor
description: Scans the workspace at session start, maps the 5-milestone Valdoz Guide roadmap, and confirms the active starting milestone.
---

# Valdoz Conductor

Run this skill at the beginning of every session before taking any action.

## Step 1: Workspace Scan & Mode Detection
Inspect the workspace to determine project state:
1. **Mode Detection**: Detect whether this workspace is:
   - **New project** (empty or no `BLUEPRINT.md` and no app code)
   - **Ongoing project** (has `BLUEPRINT.md` and/or existing app code)
   - **Valdoz Guide itself** (contains `.agents/rules/valdoz-guardrails.md` and `scripts/install.sh`)
2. **Blueprint**: Check for `BLUEPRINT.md`.
3. **Specs**: Check for Gemini / AI Studio `.md` specs, PRDs, or design docs.
4. **Codebase**: Check for existing application files (`package.json`, `pyproject.toml`, `src/`, etc.).
5. **Brand Assets**: Check for `.agents/preview/brand-board.html`, logos, or style guides.
6. **Git & SSH**: Check `git status`, `git remote -v`, local `git config user.name` / `user.email`, and `~/.ssh/config` host aliases.

## Step 2: Map the 5-Milestone Roadmap
Present the current status against the 5 milestones:
1. **Milestone 1 — Intake (`milestone-intake`)**: Discovery & `BLUEPRINT.md`
2. **Milestone 2 — Brand & UI (`milestone-brand-ui`)**: Visual identity & `.agents/preview/brand-board.html`
3. **Milestone 3 — Architecture (`milestone-architecture`)**: Schema, API contracts, folder tree & build slices
4. **Milestone 4 — Infra & Security (`milestone-infra-sec`)**: Per-repo GitHub binding, hosting/storage, `.env.example`, RBAC/RLS & validation
5. **Milestone 5 — Build & QA (`milestone-build-qa`)**: Slice-by-slice implementation, verification & gated git push

## Step 3: Confirm Starting Milestone
- Summarize what was found in the scan.
- **Quick Question Bypass**: If the user only asked a targeted question about existing code, answer it directly after the scan without forcing a milestone transition.
- **API-Only / CLI Projects**: If the project has no UI/frontend, recommend skipping Milestone 2 (`milestone-brand-ui`) and moving directly from Milestone 1 to Milestone 3 (`milestone-architecture`).
- Otherwise, recommend the next logical milestone (e.g., Milestone 1 if no `BLUEPRINT.md`, or the first incomplete milestone) and ask the user to confirm before loading that milestone's `SKILL.md`.
