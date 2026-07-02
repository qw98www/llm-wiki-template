---
name: llm-wiki-incremental-update
description: Use when an existing source folder changed and needs incremental wiki updates.
argument-hint: '<collection-id or source path>'
---

# Incremental Update

## Procedure

1. Diff current source against `manifest.json`.
2. Re-extract only added/changed files.
3. Rebuild item indexes and write new baseline manifest.
4. Update affected synthesized pages under `wiki/`.
5. Update `wiki/index.md` and `wiki/log.md`.
6. Move unresolved contradictions or weak evidence into `wiki/tensions/`.

Prefer deterministic checks for large updates. Use deep hash checks only when needed.
