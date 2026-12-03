#!/bin/sh
# Igrek plugin MCP server: starts Igrek's own MCP server (project memory, search, wiki, sessions) the way
# the Igrek on this computer wrote down in its bin folder. Igrek never ran here: it ends at once, so
# Claude Code lists the server as not started and goes on without its tools.
# A chat Igrek itself started already has these tools; a second copy would only double the tool list.
[ -n "$IGREK_INTERNAL$IGREK_CHAT" ] && exit 0
LAUNCHER="${IGREK_HOME:-$HOME/.igrek}/bin/igrek-mcp.sh"
[ -f "$LAUNCHER" ] || exit 0
exec sh "$LAUNCHER"
