#!/usr/bin/env bash
# Register Telegram Dictator's signed SetupScope MCP server in Claude Code
set -euo pipefail

DICT_BIN="/Applications/Dictator.app/Contents/Helpers/dictator"
if [[ ! -x "$DICT_BIN" ]]; then
  echo "Error: Dictator.app not found at /Applications/Dictator.app"
  echo "Download from https://macos.telegram.org/dictator/"
  exit 1
fi

claude mcp add dictator "$DICT_BIN" mcp
echo "Done. Open Claude Code and ask: 'Run dictator doctor and finish setting up Dictator.'"
