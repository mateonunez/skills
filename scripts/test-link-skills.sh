#!/usr/bin/env bash
set -euo pipefail

repo="$(cd "$(dirname "$0")/.." && pwd -P)"
scratch="$(mktemp -d)"
trap 'rm -rf -- "$scratch"' EXIT
dest="$scratch/skill catalog"

mkdir -p "$dest/review-the-diff"
printf 'installed by another source\n' > "$dest/review-the-diff/SKILL.md"
if "$repo/scripts/link-skills.sh" "$dest"; then
  echo 'Expected the linker to reject an existing skill directory' >&2
  exit 1
fi
[ "$(cat "$dest/review-the-diff/SKILL.md")" = 'installed by another source' ]
[ -z "$(find "$dest" -type l -print)" ]

rm "$dest/review-the-diff/SKILL.md"
rmdir "$dest/review-the-diff"
ln -s "$scratch/missing" "$dest/review-the-diff"
if "$repo/scripts/link-skills.sh" "$dest"; then
  echo 'Expected the linker to preserve a dangling link' >&2
  exit 1
fi
[ "$(readlink "$dest/review-the-diff")" = "$scratch/missing" ]
rm "$dest/review-the-diff"

"$repo/scripts/link-skills.sh" "$dest" > /dev/null
while IFS= read -r skill_md; do
  skill_dir="${skill_md%/SKILL.md}"
  [ "$dest/${skill_dir##*/}/SKILL.md" -ef "$repo/$skill_md" ]
done <<< "$("$repo/scripts/list-skills.sh")"
[ -z "$("$repo/scripts/link-skills.sh" "$dest")" ]
