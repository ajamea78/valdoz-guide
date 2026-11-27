---
name: milestone-intake
description: Adaptive 1-question-at-a-time discovery covering project type, users, workflows, integrations, target GitHub account/repo, and hosting/frontend/backend/storage preferences, producing BLUEPRINT.md.
---

# Milestone 1: Intake & Blueprint

## Goal
Produce a complete, zero-hallucination `BLUEPRINT.md` traced strictly to user answers and approved recommendations.

## Rules
- Ask **one question at a time** with an opinionated **Recommended Default**.
- Skip questions already answered by existing specs (e.g., Gemini/AI Studio `.md` files) — instead, confirm your extracted summary.

## Discovery Checklist
Cover these areas sequentially:
1. **Project Type & Core Problem**: What are we building and why?
2. **Target Users & Roles**: Who uses it and what permissions exist?
3. **Core Workflows**: Primary user journeys (MVP scope vs. later).
4. **Integrations & AI/APIs**: External services, auth providers, or LLMs.
5. **Target GitHub Account & Repo**: Which GitHub account/org, repo name, and SSH host alias?
6. **Hosting, Frontend, Backend & Storage**: Preferred stack and deployment targets (e.g., Vercel, Supabase, Namecheap shared hosting, Firebase, Cloudflare, etc.).

## Output
- Write `BLUEPRINT.md` at the workspace root.
- Present a concise summary and ask for **Milestone 1 sign-off** before proceeding to `milestone-brand-ui`.
