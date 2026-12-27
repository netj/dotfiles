#!/usr/bin/env bash
# Set my preferences in Claude Code's user settings, keeping all its other keys
# Usage: claude-settings.tool [SETTINGS_JSON]
# Author: Jaeho Shin <netj@sparcs.org>
# Created: 2026-12-26
set -eu

settings=${1:-${CLAUDE_CONFIG_DIR:-$HOME/.claude}/settings.json}

# the keys to set; objects merge recursively, other values (arrays too) replace
wanted='{
    "leftArrowOpensAgents": false
}'

mkdir -p "$(dirname "$settings")"
[ -s "$settings" ] || echo '{}' >"$settings"
old=$(jq -S . "$settings")
new=$(jq -S --argjson wanted "$wanted" '. * $wanted' "$settings")
if [ "$old" = "$new" ]; then
    echo "$settings: up to date"
else
    diff <(echo "$old") <(echo "$new") || true
    cp -p "$settings" "$settings~"
    # overwrite in place to keep the file's mode, and the link if it is one
    jq --argjson wanted "$wanted" '. * $wanted' "$settings~" >"$settings"
    echo "$settings: updated (previous one kept as $settings~)"
fi
