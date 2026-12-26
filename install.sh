#!/bin/sh
set -eu

SKILL_NAME=academic-phrasebank-skill
LEGACY_SKILL_NAME=academic-phrasebank-assistant
OLDER_LEGACY_SKILL_NAME=sci-academic-writing
SCRIPT_DIR=$(CDPATH='' cd -P -- "$(dirname -- "$0")" && pwd)
SOURCE_DIR="$SCRIPT_DIR/$SKILL_NAME"
FILES="$SCRIPT_DIR/skill-files.txt"

fail() {
  echo "$*" >&2
  exit 1
}

canonical_root() {
  case "$1" in ''|.|/|-*) fail "Unsafe install root: $1" ;; esac
  mkdir -p "$1" || exit 1
  root=$(CDPATH='' cd -P -- "$1" && pwd) || exit 1
  [ "$root" != / ] || fail "Unsafe install root: $1"
  printf '%s\n' "$root"
}

codex=$(canonical_root "${CODEX_SKILLS_DIR:-${CODEX_HOME:-$HOME/.codex}/skills}")
claude=$(canonical_root "${CLAUDE_SKILLS_DIR:-${CLAUDE_HOME:-$HOME/.claude}/skills}")
for root in "$codex" "$claude"; do
  for name in "$SKILL_NAME" "$LEGACY_SKILL_NAME" "$OLDER_LEGACY_SKILL_NAME"; do
    for path in "$codex" "$claude" "$SOURCE_DIR"; do
      case "$path/" in "$root/$name/"*) fail "Overlapping installation: $path" ;; esac
    done
  done
  if [ -e "$root/$SKILL_NAME" ] && [ ! -d "$root/$SKILL_NAME" ]; then
    fail "Expected a skill directory in $root"
  fi
  [ ! -L "$root/$SKILL_NAME" ] || fail "Refusing to replace a linked skill in $root"
done

stage() {
  next=$1/next
  mkdir -p "$next/agents" "$next/docs" "$next/references" "$next/scripts"
  while IFS= read -r file || [ -n "$file" ]; do
    case "$file" in
      *..*|*[!a-zA-Z0-9./_-]*|*/*/*) fail "Invalid skill path: $file" ;;
      SKILL.md|agents/openai.yaml|docs/*.md|references/*.md|scripts/check_preservation.py) ;;
      *) fail "Unexpected skill path: $file" ;;
    esac
    source_file=$SOURCE_DIR/$file
    [ -f "$source_file" ] && [ -s "$source_file" ] && [ ! -L "$source_file" ] &&
      [ ! -L "${source_file%/*}" ] || fail "Invalid skill source: $source_file"
    [ ! -e "$next/$file" ] || fail "Duplicate skill path: $file"
    cp "$source_file" "$next/$file"
    cmp -s "$source_file" "$next/$file" || fail "Incomplete copy: $file"
  done < "$FILES"
  for file in SKILL.md agents/openai.yaml docs/introduction.md docs/tutorial.md \
      references/index.md references/revision-framework.md references/source-coverage.md \
      scripts/check_preservation.py; do
    [ -s "$next/$file" ] || fail "Missing required file: $file"
  done
  # Match literal Markdown backticks in the reference index.
  # shellcheck disable=SC2016
  sed -n 's/^- `\([a-z0-9-]*\.md\)`:.*/\1/p' "$next/references/index.md" > "$1/routes"
  [ -s "$1/routes" ] || fail "Empty reference index"
  while IFS= read -r page; do
    [ -s "$next/references/$page" ] || fail "Missing reference: $page"
  done < "$1/routes"
}

swap() {
  target=$1/$SKILL_NAME
  if [ -e "$target" ]; then
    mv "$target" "$2/previous"
  fi
  mv "$2/next" "$target"
}

# A missing staged tree means it has already been moved into place.
cleanup() {
  [ -n "$2" ] || return 0
  target=$1/$SKILL_NAME
  if [ "$complete" = no ]; then
    if [ ! -d "$2/next" ] && [ -f "$2/routes" ]; then
      mv "$target" "$2/next" || return 1
    fi
    if [ -e "$2/previous" ]; then
      mv "$2/previous" "$target" || return 1
    fi
  fi
  rm -rf "$2"
}

finish() {
  trap - EXIT
  trap '' HUP INT TERM
  cleanup "$claude" "$second" || echo "Inspect retained backup: $second" >&2
  cleanup "$codex" "$first" || echo "Inspect retained backup: $first" >&2
}

[ -s "$FILES" ] && [ ! -L "$FILES" ] && [ ! -L "$SOURCE_DIR" ] || fail "Invalid installation source"
first=
second=
complete=no
trap finish EXIT
trap 'exit 1' HUP INT TERM
first=$(mktemp -d "$codex/.$SKILL_NAME.XXXXXX")
stage "$first"
if [ "$codex" != "$claude" ]; then
  second=$(mktemp -d "$claude/.$SKILL_NAME.XXXXXX")
  stage "$second"
fi
swap "$codex" "$first"
if [ -n "$second" ]; then
  swap "$claude" "$second"
fi
complete=yes

for root in "$codex" "$claude"; do
  rm -rf "${root:?}/$LEGACY_SKILL_NAME" "${root:?}/$OLDER_LEGACY_SKILL_NAME"
  echo "Installed $SKILL_NAME -> $root/$SKILL_NAME"
  [ "$codex" != "$claude" ] || break
done
echo "Done. Invoke with \$$SKILL_NAME in Codex or Claude Code."
