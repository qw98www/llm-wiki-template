---
name: llm-wiki-external-collection-ingest
description: Use when adding a new external source folder to this wiki.
argument-hint: '<external folder path> [collection-id]'
---

# External Collection Ingest

## Procedure

1. Inspect external folder contents and file types.
2. Create `raw/collections/<collection-id>/EXTERNAL_SOURCE.md`.
3. Create `sources/collections/<collection-id>/` metadata and item indexes.
4. Run deterministic extraction scripts under `tools/`.
5. Create or update `wiki/collections/<Collection Name>.md`.
6. Compile extracted facts into reusable pages under `wiki/products/`, `wiki/concepts/`, and `wiki/playbooks/`.
7. Update `wiki/index.md` and append `wiki/log.md`.

Do not stop at extraction; ingest is complete only after wiki synthesis pages are updated.
