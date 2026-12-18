#!/usr/bin/env bash
# Claude Code hook: runs slop-check on the file Claude just edited.
# Wired up in .claude/settings.json (PostToolUse on Edit, Write, MultiEdit).
# Hits go back to Claude as feedback (exit 2); a clean file stays silent.

input=$(cat)
file=$(printf '%s' "$input" | tr -d '\n' | sed -n 's/.*"file_path"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p')
[ -z "$file" ] && exit 0
[ -f "$file" ] || exit 0

case "$file" in
  */node_modules/*|*/.git/*|*/dist/*|*/build/*|*/.next/*|*/vendor/*|*.min.*|*.lock|*package-lock.json|*UNSLOP.md|*slop-check.sh|*slop-hook.sh) exit 0 ;;
esac

root="${CLAUDE_PROJECT_DIR:-$(cd "$(dirname "$0")/.." && pwd)}"
out=$(bash "$root/scripts/slop-check.sh" "$file" 2>&1)

if printf '%s' "$out" | grep -q 'hit(s)'; then
  printf 'slop-check found hits in %s:\n%s\n' "$file" "$out" >&2
  exit 2
fi
exit 0
