---
name: milestone-architecture
description: Locks data schema, API contracts, folder tree, and dependency-ordered build slices in BLUEPRINT.md.
---

# Milestone 3: Architecture

## Goal
Define the exact technical blueprint so implementation is predictable and sliceable.

## Process
1. **Data Schema**: Define tables/collections, fields, types, relationships, and indexes.
2. **API Contracts**: Define endpoints/actions, request/response shapes, and error codes.
3. **Folder Tree**: Define the exact repository directory and file structure.
4. **Dependency-Ordered Build Slices**: Break the MVP into vertical slices (e.g., Slice 1: Auth & Shell, Slice 2: Core CRUD, etc.), ordered by dependency.

## Rules
- Propose each section with an opinionated **Recommended Default** and confirm with the user.
- Record the approved architecture in `BLUEPRINT.md`.
- Request **Milestone 3 sign-off** before proceeding to `milestone-infra-sec`.
