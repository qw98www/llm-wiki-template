# LLM Wiki Schema (Template)

This file is the operating contract for any LLM maintaining this wiki.

## Domain

- Domain name: `Template Domain`

## Layers

- `raw/`: immutable source pointers or snapshots.
- `sources/`: extracted source bundles.
- `wiki/`: synthesized durable knowledge pages.
- `tools/`: deterministic extraction and validation scripts.

## Page Types

- `wiki/products/`
- `wiki/collections/`
- `wiki/concepts/`
- `wiki/scenarios/`
- `wiki/customers/`
- `wiki/playbooks/`
- `wiki/sources/`
- `wiki/questions/`
- `wiki/tensions/`

## Ingest Workflow

1. Ingest source into `raw/` and `sources/`.
2. Summarize source under `wiki/sources/`.
3. Update relevant synthesized pages.
4. Update `wiki/index.md`.
5. Append `wiki/log.md`.

Do not treat extraction alone as a complete ingest.
A source is complete only after key facts are compiled into linked pages under `wiki/`.

## Query Workflow

1. Read `wiki/index.md`.
2. Read relevant wiki pages.
3. Read `sources/` only when more evidence is needed.
4. Save durable answers into `wiki/questions/` or merge into topic pages.

## Self-Sufficiency Principle

`wiki/` should be rich enough that routine queries can be answered without opening `sources/`.
If a recurring question requires `sources/`, update the relevant `wiki/` page.
