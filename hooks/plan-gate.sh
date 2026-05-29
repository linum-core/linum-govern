#!/usr/bin/env bash
# linum-govern PLAN GATE (ask). PreToolUse: Edit|Write|MultiEdit.
# Asks the dev to validate when an edit happens without an approved plan.
set -euo pipefail
LG_INPUT="$(cat)"
LIB="${CLAUDE_PLUGIN_ROOT:-$(cd "$(dirname "$0")/.." && pwd)}/hooks/lib/state.sh"
# shellcheck source=/dev/null
source "$LIB"

file="$(lg_tool_input_field file_path)"

# Governance bookkeeping (plans, state, config) is always allowed.
[ -n "$file" ] && lg_is_govern_path "$file" && lg_decide allow ""

# Dedupe a duplicate same-gate registration firing on the same edit.
lg_first_seen plan "$file" || lg_decide allow ""

# Explicit, recorded bypass.
lg_bypassed plan && lg_decide allow "linum-govern: plan gate bypassed by dev (recorded in state/)."

# Not initialized yet.
if ! lg_have_config; then
  lg_decide ask "linum-govern is not initialized in this repo. Run /init-linum before editing, or proceed if you understand governance is inactive."
fi

# Approved plan present?
if [ -f "$(lg_state_dir)/approved-plan" ]; then
  lg_decide allow ""
fi

lg_decide ask "PLAN GATE: editing '$file' without an approved plan. The governed flow expects /plan -> review -> /govern approve before implementation. Confirm to proceed anyway, or run /plan first. (Bypass: /govern bypass plan <reason>.)"
