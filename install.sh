#!/bin/sh
set -eu
export LC_ALL=C

SKILL_NAME=academic-phrasebank-skill
LEGACY_SKILL_NAME=academic-phrasebank-assistant
OLDER_LEGACY_SKILL_NAME=sci-academic-writing
LOCK=.$SKILL_NAME.lock

fail() {
  printf '%s\n' "$*" >&2
  exit 1
}

CDPATH='' cd -P . || exit 1
case "$PWD$0" in *[[:cntrl:]]*) fail "Unsafe working directory or installer path" ;; esac
SCRIPT_DIR=$(CDPATH='' cd -P -- "$(dirname -- "$0")" && pwd)
SOURCE_DIR=$SCRIPT_DIR/$SKILL_NAME
FILES=$SCRIPT_DIR/skill-files.txt

# Conservatively reject case aliases of managed paths, including missing ones.
fold() {
  printf '%s\n' "$1" | tr '[:upper:]' '[:lower:]'
}

# Resolve existing components physically and missing ones lexically. Do not
# create a second root inside a managed directory before checking overlap.
canonical_root() {
  case "$1" in ''|.|/|-*|*[[:cntrl:]]*) fail "Unsafe install root: $1" ;; esac
  case "$1" in /*) rest=${1#/} ;; *) rest=$PWD/$1 ;; esac
  dir=/
  while [ -n "$rest" ]; do
    part=${rest%%/*}
    case "$rest" in */*) rest=${rest#*/} ;; *) rest= ;; esac
    case "$part" in
      ''|.) continue ;;
      ..) dir=${dir%/*}; dir=${dir:-/}; continue ;;
    esac
    child=${dir%/}/$part
    if [ -L "$child" ]; then
      # Resolve one hop at a time: an alias outside both roots can depend on
      # another link inside a directory that this upgrade will retire.
      [ -d "$child" ] || fail "Invalid directory link: $child"
      if [ "${2:-}" = check ]; then check_overlap "$child"; fi
      link=$(readlink -n "$child" && printf .) || exit 1
      link=${link%.}
      case "$link" in
        *[[:cntrl:]]*) fail "Unsafe directory link: $child" ;;
        /*) dir=/ ;;
      esac
      rest=$link/$rest
    elif [ -e "$child" ] && [ ! -d "$child" ]; then
      fail "Expected a directory: $child"
    else
      dir=$child
    fi
  done
  case "$dir" in /|*[[:cntrl:]]*) fail "Unsafe install root: $1" ;; esac
  printf '%s\n' "$dir"
}

check_overlap() {
  candidate=$(fold "$1")
  for parent in "$codex_key" "$claude_key"; do
    for name in "$SKILL_NAME" "$LEGACY_SKILL_NAME" "$OLDER_LEGACY_SKILL_NAME" "$LOCK"; do
      case "$candidate/" in "$parent/$name/"*) fail "Overlapping installation: $1" ;; esac
    done
  done
}

check_root() {
  resolved=$(canonical_root "$1" check) || exit 1
  [ "$resolved" = "$2" ] || fail "Changed install root: $1"
  check_overlap "$resolved"
  case "$candidate/" in "$source_key/"*) fail "Install root inside skill source: $resolved" ;; esac
  for name in "$SKILL_NAME" "$LEGACY_SKILL_NAME" "$OLDER_LEGACY_SKILL_NAME" "$LOCK"; do
    if [ -L "$resolved/$name" ] || { [ -e "$resolved/$name" ] && [ ! -d "$resolved/$name" ]; }; then
      fail "Refusing to replace a linked or non-directory path: $resolved/$name"
    fi
  done
}

check_file() {
  [ -f "$1" ] && [ -s "$1" ] && [ ! -L "$1" ] && [ ! -L "${1%/*}" ] ||
    fail "Invalid skill source: $1"
}

# Derive the exact file set from the public entry points and reference index.
# Never interpret unvalidated manifest text as a path, even in a partial copy.
check_manifest() {
  index=$SOURCE_DIR/references/index.md
  check_file "$index"
  # shellcheck disable=SC2016
  sed -n 's/^- `\([a-z0-9-][a-z0-9-]*\.md\)`:.*/references\/\1/p' "$index" > "$1/routes"
  grep -qxF 'references/revision-framework.md' "$1/routes" || fail "Missing revision framework route"
  printf '%s\n' SKILL.md agents/openai.yaml docs/introduction.md docs/tutorial.md \
    references/index.md references/source-coverage.md scripts/check_preservation.py >> "$1/routes"
  sort "$1/routes" > "$1/expected"
  sort -cu "$1/expected" || fail "Duplicate reference route"
  sort "$FILES" > "$1/listed"
  cmp -s "$1/expected" "$1/listed" || fail "Invalid skill-files.txt: missing, duplicate or unexpected files"
}

stage() {
  next=$1/next
  mkdir -p "$next/agents" "$next/docs" "$next/references" "$next/scripts"
  while IFS= read -r file; do
    check_file "$2/$file"
    cp "$2/$file" "$next/$file"
    cmp -s "$2/$file" "$next/$file" || fail "Incomplete copy: $file"
  done < "$first/expected"
  # Record that next may be moved. A missing next before this point is not a swap.
  : > "$1/ready"
}

swap() {
  if [ -d "$1/$SKILL_NAME" ]; then
    mv "$1/$SKILL_NAME" "$2/previous"
  fi
  mv "$2/next" "$1/$SKILL_NAME"
  for name in "$LEGACY_SKILL_NAME" "$OLDER_LEGACY_SKILL_NAME"; do
    if [ -d "$1/$name" ]; then
      mv "$1/$name" "$2/$name"
    fi
  done
}

restore() {
  [ -d "$1" ] || return 0
  [ ! -e "$2" ] && [ ! -L "$2" ] && mv "$1" "$2"
}

cleanup() {
  [ -n "$2" ] || return 0
  failed=no
  if [ "$complete" = no ] && [ -f "$2/ready" ]; then
    for name in "$OLDER_LEGACY_SKILL_NAME" "$LEGACY_SKILL_NAME"; do
      restore "$2/$name" "$1/$name" || failed=yes
    done
    if [ ! -d "$2/next" ]; then
      mv "$1/$SKILL_NAME" "$2/next" || failed=yes
    fi
    restore "$2/previous" "$1/$SKILL_NAME" || failed=yes
  fi
  if [ "$failed" = yes ] || ! rm -rf "$2"; then
    printf 'Inspect retained backup: %s\n' "$2" >&2
    status=1
  fi
}

finish() {
  status=$?
  trap - EXIT
  trap '' HUP INT TERM
  cleanup "$claude" "$second"
  cleanup "$codex" "$first"
  if [ "$complete" = yes ] && [ "$status" -ne 0 ]; then
    printf 'Installation committed; cleanup incomplete. Check the paths above.\n' >&2
  elif [ "$complete" = yes ]; then
    printf 'Installed %s -> %s\n' "$SKILL_NAME" "$codex/$SKILL_NAME"
    if [ -n "$second" ]; then
      printf 'Installed %s -> %s\n' "$SKILL_NAME" "$claude/$SKILL_NAME"
    fi
    printf 'Done. Invoke with $%s in Codex or /%s in Claude Code.\n' "$SKILL_NAME" "$SKILL_NAME"
  fi
  exit "$status"
}

check_file "$FILES"
[ ! -L "$SOURCE_DIR" ] || fail "Linked skill source: $SOURCE_DIR"
codex_arg=${CODEX_SKILLS_DIR:-${CODEX_HOME:-$HOME/.codex}/skills}
claude_arg=${CLAUDE_SKILLS_DIR:-${CLAUDE_HOME:-$HOME/.claude}/skills}
codex=$(canonical_root "$codex_arg")
claude=$(canonical_root "$claude_arg")
codex_key=$(fold "$codex")
claude_key=$(fold "$claude")
source_key=$(fold "$SOURCE_DIR")
check_overlap "$SOURCE_DIR"
check_root "$codex_arg" "$codex"
check_root "$claude_arg" "$claude"
first=
second=
complete=no
trap finish EXIT
mkdir -p "$codex" "$claude"
# The private staging directory is also the lock. Defer signals until the
# corresponding variable records which lock we actually acquired.
interrupted=no
trap 'interrupted=yes' HUP INT TERM
mkdir -m 700 "$codex/$LOCK" || fail "Cannot acquire install lock: $codex/$LOCK"
first=$codex/$LOCK
if [ ! "$codex" -ef "$claude" ]; then
  mkdir -m 700 "$claude/$LOCK" || fail "Cannot acquire install lock: $claude/$LOCK"
  second=$claude/$LOCK
fi
trap 'exit 1' HUP INT TERM
[ "$interrupted" = no ] || exit 1
check_manifest "$first"
stage "$first" "$SOURCE_DIR"
if [ -n "$second" ]; then
  stage "$second" "$first/next"
fi
swap "$codex" "$first"
if [ -n "$second" ]; then
  swap "$claude" "$second"
fi
complete=yes
