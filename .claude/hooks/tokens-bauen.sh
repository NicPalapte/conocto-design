#!/usr/bin/env bash
# PostToolUse (Edit|Write): nach einer Änderung an tokens/tokens.json sofort tokens/tokens.css
# neu erzeugen, damit beide nie auseinanderlaufen (tokens.css nie von Hand, siehe CLAUDE.md).
set -u
eingabe=$(cat)
if command -v jq >/dev/null 2>&1; then
  pfad=$(printf '%s' "$eingabe" | jq -r '.tool_input.file_path // empty')
elif command -v python3 >/dev/null 2>&1; then
  pfad=$(printf '%s' "$eingabe" | python3 -c \
    'import json,sys; print((json.load(sys.stdin).get("tool_input") or {}).get("file_path") or "")')
else
  exit 0
fi
case "$pfad" in
  tokens/tokens.json | */tokens/tokens.json) ;;
  *) exit 0 ;;
esac
cd "${CLAUDE_PROJECT_DIR:-.}" || exit 0
if ! ausgabe=$(npm run --silent tokens 2>&1); then
  printf 'npm run tokens ist fehlgeschlagen – tokens/tokens.json prüfen:\n%s\n' "$ausgabe" >&2
  exit 2
fi
exit 0
