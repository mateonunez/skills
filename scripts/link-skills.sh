#!/usr/bin/env bash
set -euo pipefail

repo="$(cd "$(dirname "$0")/.." && pwd -P)"
dest="${1:-$HOME/.claude/skills}"
catalog="$("$repo/scripts/list-skills.sh")"
[ -n "$catalog" ] || exit 0

mkdir -p "$dest"
dest="$(cd "$dest" && pwd -P)"
case "$dest/" in
  "$repo/"*)
    printf 'Skill destination points inside the checkout: %s\n' "$dest" >&2
    exit 1
    ;;
esac

pending=()
conflict=0
while IFS= read -r skill_md; do
  src="$repo/${skill_md%/SKILL.md}"
  target="$dest/${src##*/}"
  if [ -L "$target" ] && [ "$target" -ef "$src" ]; then
    continue
  fi
  if [ -e "$target" ] || [ -L "$target" ]; then
    printf 'Existing skill needs review: %s\n' "$target" >&2
    conflict=1
  else
    pending+=("$src")
  fi
done <<< "$catalog"
[ "$conflict" -eq 0 ] || exit 1

for src in "${pending[@]+${pending[@]}}"; do
  target="$dest/${src##*/}"
  # Use the link syscall so a directory created after preflight stays untouched.
  perl -e 'symlink($ARGV[0], $ARGV[1]) or die "$ARGV[1]: $!\n"' "$src" "$target"
  printf 'linked %s -> %s\n' "${src##*/}" "$src"
done
