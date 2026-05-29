#!/usr/bin/env bash
# linum-govern APPROVAL GATE (ask). PreToolUse: Edit|Write|MultiEdit.
# Asks the dev to validate edits to critical files (auth, contracts, architecture, infra).
set -euo pipefail
LG_INPUT="$(cat)"
LIB="${CLAUDE_PLUGIN_ROOT:-$(cd "$(dirname "$0")/.." && pwd)}/hooks/lib/state.sh"
# shellcheck source=/dev/null
source "$LIB"

file="$(lg_tool_input_field file_path)"
[ -z "$file" ] && lg_decide allow ""

# Governance bookkeeping is always allowed.
lg_is_govern_path "$file" && lg_decide allow ""

# No config -> plan-gate already nags about init; stay out of the way here.
lg_have_config || lg_decide allow ""

# Only act on critical files.
lg_is_critical "$file" || lg_decide allow ""

# Dedupe duplicate same-gate fire.
lg_first_seen approval "$file" || lg_decide allow ""

# Recorded bypass or active per-change approval.
lg_bypassed approval && lg_decide allow "linum-govern: approval gate bypassed by dev (recorded in state/)."
[ -f "$(lg_state_dir)/approval-active" ] && lg_decide allow ""

lg_decide ask "APPROVAL GATE: '$file' matches a critical-file glob (auth / contracts / architecture / infra / public API). Changes here can break boundaries or contracts. Confirm the change and intended behavior. (Grant for this change set: /govern approve-change.)"
