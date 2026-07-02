#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
VERSION_FILE="$ROOT_DIR/VERSION"

if [[ $# -ne 1 ]]; then
  echo "Usage: scripts/bump_version.sh <major|minor|patch|X.Y.Z>"
  exit 1
fi

current="$(cat "$VERSION_FILE")"
target="$1"

if [[ "$target" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
  next="$target"
else
  IFS='.' read -r major minor patch <<< "$current"
  case "$target" in
    major)
      major=$((major + 1)); minor=0; patch=0
      ;;
    minor)
      minor=$((minor + 1)); patch=0
      ;;
    patch)
      patch=$((patch + 1))
      ;;
    *)
      echo "Invalid target: $target"
      echo "Use major|minor|patch or explicit X.Y.Z"
      exit 1
      ;;
  esac
  next="$major.$minor.$patch"
fi

echo "$next" > "$VERSION_FILE"
echo "Version updated: $current -> $next"
