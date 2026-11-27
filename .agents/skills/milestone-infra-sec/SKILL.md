---
name: milestone-infra-sec
description: Configures per-repo GitHub account binding, dynamic frontend/backend/storage deployment architecture, .env.example, RBAC/RLS, and input validation.
---

# Milestone 4: Infrastructure & Security

## Goal
Bind the repository to the exact GitHub identity, lock deployment/storage architecture, and establish security baselines.

## Process
1. **Per-Repo GitHub Account Binding**:
   - Inspect `~/.ssh/config` host aliases and match the target GitHub account from `BLUEPRINT.md`.
   - Set local `git config user.name` and `git config user.email` (never global unless requested).
   - Configure `git remote origin` using the matched SSH host alias.
2. **Deployment & Storage Architecture**:
   - Lock frontend, backend, and storage targets strictly per project needs (e.g., Vercel, Supabase, Namecheap shared hosting, Firebase, Cloudflare, S3/R2).
3. **Environment & Secrets**:
   - Create `.env.example` with all required keys (never commit real secrets).
4. **Security Baseline**:
   - Define RBAC / Row-Level Security (RLS) policies and input validation rules.
5. **Approval Gate**:
   - Update `BLUEPRINT.md` and request **Milestone 4 sign-off** before proceeding to `milestone-build-qa`.
