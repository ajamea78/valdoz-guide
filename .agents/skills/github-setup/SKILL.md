---
name: github-setup
description: Inspects ~/.ssh/config host aliases, asks which GitHub account should own the project, and configures local .git/config and origin remote.
---

# GitHub Multi-Account Setup

Run this skill whenever initializing or binding a project's GitHub repository.

## Step 1: Audit SSH & Git
1. Read `~/.ssh/config` to list configured GitHub host aliases (e.g., `github-ajamea78`, `github-work`).
2. Check `git status` and `git remote -v` in the current workspace.

## Step 2: Ask One Question
Ask the user:
> **Which of your GitHub accounts should own this project, and what is the repository name?**
- List the discovered SSH host aliases from `~/.ssh/config` as options, with a **Recommended Default**.

## Step 3: Bind Local Git Identity & Remote
Once confirmed:
1. Initialize git if needed: `git init -b main`
2. Set **local** identity (never global):
   - `git config user.name "<Name>"`
   - `git config user.email "<Account Email>"`
3. Bind `origin` using the matched SSH host alias:
   - `git remote add origin git@<ssh-host-alias>:<username>/<repo>.git`
4. Verify with `ssh -T git@<ssh-host-alias>` and `git remote -v`.

## Step 4: Approval Gate
- Never run `git push` without explicit user approval.
