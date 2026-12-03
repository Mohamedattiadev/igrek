---
description: Why a file looks the way it does - each change's commit, the session that made it and the request that came before it, from the Igrek running on this computer. Use when the user asks why a file or some lines changed, who changed them, or what they were asked to do.
argument-hint: <file>
allowed-tools: Bash(sh *)
---

Igrek's change history for `$ARGUMENTS`:

!`sh "${CLAUDE_PLUGIN_ROOT}/scripts/why.sh" "$ARGUMENTS"`

Answer the user's question from this history in a few short lines: which change matters, what was asked
then and by whom. Name commits by their short hash. If the history says Igrek is not running or the folder
is not a project, say that in one line and stop.
