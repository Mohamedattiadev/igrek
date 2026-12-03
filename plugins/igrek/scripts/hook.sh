#!/bin/sh
# Igrek plugin hook: hands Claude Code's hook payload to the Igrek on this computer and prints its answer.
# Igrek not running, no key or no curl: it stays silent, so Claude Code is never blocked.
[ -n "$IGREK_INTERNAL" ] && exit 0
# Igrek put its own hooks into this project already; running both would send every event twice.
grep -qs igrek-hook "${CLAUDE_PROJECT_DIR:-.}/.claude/settings.local.json" && exit 0
PORT=${IGREK_PUBLIC_PORT:-${IGREK_PORT:-7777}}
KEY=$(cat "${IGREK_HOME:-$HOME/.igrek}/session.key" 2>/dev/null) || exit 0
command -v curl >/dev/null 2>&1 || exit 0
curl -s -m 3 -X POST -H "Host: localhost:$PORT" -H "Cookie: igrek_session=$KEY" \
  -H "content-type: application/json" --data-binary @- "http://127.0.0.1:$PORT/api/hooks/$1" 2>/dev/null || true
