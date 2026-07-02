# Release Policy

## Versioning

Use semantic versioning:
- `MAJOR`: breaking structure or workflow changes.
- `MINOR`: backward-compatible framework additions.
- `PATCH`: backward-compatible fixes and wording/tooling improvements.

## Release Checklist

1. Update `VERSION`.
2. Append release notes to `CHANGELOG.md`.
3. Add migration notes in `MIGRATION.md`.
4. Validate bootstrap script: `bash -n scripts/init_wiki.sh`.
5. Commit and tag release.

## Tag Convention

- `vX.Y.Z` (example: `v1.1.0`).

## Backport Guidance

When updating existing wiki instances:
- Prioritize `schema/`, `.github/skills/`, `scripts/`, and tooling docs.
- Avoid overwriting domain content under `wiki/` unless explicitly intended.