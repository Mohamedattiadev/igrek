#!/bin/sh
# Igrek plugin, /igrek:why <file>: asks the Igrek on this computer why a file looks the way it does
# (each change's commit, the session that made it and the request before it) and prints the answer.
[ -n "$1" ] || { echo "Name a file: /igrek:why <file>"; exit 0; }
PORT=${IGREK_PUBLIC_PORT:-${IGREK_PORT:-7777}}
KEY=$(cat "${IGREK_HOME:-$HOME/.igrek}/session.key" 2>/dev/null) || { echo "Igrek has not run on this computer."; exit 0; }
command -v curl >/dev/null 2>&1 || { echo "curl is missing."; exit 0; }
curl -s -m 10 -G -H "Host: localhost:$PORT" -H "Cookie: igrek_session=$KEY" \
  --data-urlencode "cwd=${CLAUDE_PROJECT_DIR:-$PWD}" --data-urlencode "path=$1" \
  "http://127.0.0.1:$PORT/api/why" 2>/dev/null || echo "Igrek is not running: start it and ask again."
