#!/usr/bin/env bash
# linum-govern DELIVERY GATE (ask). PreToolUse: Bash.
# Asks the dev to validate delivery (commit / PR) when validation evidence is missing.
set -euo pipefail
LG_INPUT="$(cat)"
LIB="${CLAUDE_PLUGIN_ROOT:-$(cd "$(dirname "$0")/.." && pwd)}/hooks/lib/state.sh"
# shellcheck source=/dev/null
source "$LIB"

cmd="$(lg_tool_input_field command)"
[ -z "$cmd" ] && lg_decide allow ""

# Only act on delivery commands.
case "$cmd" in
  *"git commit"*|*"gh pr create"*) : ;;
  *) lg_decide allow "" ;;
esac

# No config -> governance inactive; stay out of the way.
lg_have_config || lg_decide allow ""

# Dedupe duplicate same-gate fire.
lg_first_seen delivery "$cmd" || lg_decide allow ""

# Recorded bypass.
lg_bypassed delivery && lg_decide allow "linum-govern: delivery gate bypassed by dev (recorded in state/)."

# Validation evidence for the active plan present?
if [ -f "$(lg_state_dir)/validation-evidence" ]; then
  lg_decide allow ""
fi

lg_decide ask "DELIVERY GATE: delivering without recorded validation evidence. The governed flow expects deterministic + crucial validations to pass (run /validate) before commit/PR. Confirm to deliver anyway, or run /validate first. (Bypass: /govern bypass delivery <reason>.)"
