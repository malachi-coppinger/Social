#!/bin/bash
set -euo pipefail

# Only relevant on Claude Code on the web (ephemeral remote containers).
if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

# TIMELINER_MCP_TOKEN must be set as an environment variable on this
# environment's configuration (claude.ai/code) — never committed to git.
if [ -z "${TIMELINER_MCP_TOKEN:-}" ]; then
  echo "TIMELINER_MCP_TOKEN not set; skipping timeliner MCP registration" >&2
  exit 0
fi

claude mcp remove timeliner >/dev/null 2>&1 || true
claude mcp add --transport http timeliner https://timeliner.io/api/mcp \
  --header "Authorization: Bearer ${TIMELINER_MCP_TOKEN}" >/dev/null
