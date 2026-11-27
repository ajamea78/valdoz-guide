---
name: milestone-build-qa
description: Builds one approved vertical slice at a time, runs build/type/test verification, pauses for user approval, and only stages/commits/pushes to the verified GitHub account after explicit sign-off.
---

# Milestone 5: Build & QA

## Goal
Implement the application one vertical slice at a time with strict verification and gated git operations.

## Process (Per Slice)
1. **Pre-Code Gate**: Confirm the next vertical slice from `BLUEPRINT.md` and get explicit approval before creating/editing application code.
2. **Implement Slice**: Build only the approved slice—no unrequested features or refactors.
3. **Verify**: Run build, typecheck, lint, and tests. Fix any failures before reporting.
4. **Slice Review Gate**: Present the diff/summary and test results to the user for approval.
5. **Gated Git Push**:
   - Verify local `git config user.name`, `user.email`, and `git remote -v` match `BLUEPRINT.md`.
   - Only stage, commit, and `git push` after **explicit user sign-off**.
