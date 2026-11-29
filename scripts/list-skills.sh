#!/usr/bin/env bash
set -euo pipefail

REPO="$(cd "$(dirname "$0")/.." && pwd)"

cd "$REPO"
shopt -s nullglob
skill_files=(skills/*/*/SKILL.md)
[ "${#skill_files[@]}" -gt 0 ] || exit 0
printf '%s\n' "${skill_files[@]}" | sort
