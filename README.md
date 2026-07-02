# LLM Wiki Template

A reusable starter template for building a local-first LLM Wiki.

This template intentionally contains framework only:
- directory structure
- schema and workflows
- automation skill prompts
- bootstrap scripts

It does not contain domain knowledge, customer data, or source materials.

## Quick Start

1. Clone this template repository.
2. Run `scripts/init_wiki.sh`.
3. Set your domain name and repository-local paths.
4. Start adding sources into `raw/` and `sources/`.
5. Maintain synthesized pages in `wiki/`.

## Versioning

- Current template version is stored in `VERSION`.
- Release notes are tracked in `CHANGELOG.md`.
- Upgrade steps are tracked in `MIGRATION.md`.
- Release policy is documented in `RELEASE.md`.

To bump version quickly:

```bash
scripts/bump_version.sh patch
```

## Core Principle

Use `raw/` and `sources/` as evidence/provenance layers.
Use `wiki/` as the durable knowledge layer for routine query.
