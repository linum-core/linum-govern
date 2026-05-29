#!/usr/bin/env bash
# Shared helpers for linum-govern ask-gates.
# Source AFTER capturing stdin into LG_INPUT:  LG_INPUT="$(cat)"; source .../lib/state.sh
# All gates emit a PreToolUse permission decision and exit 0 (ask-gates never hard-fail).

lg_project_dir() { printf '%s' "${CLAUDE_PROJECT_DIR:-$PWD}"; }
lg_govern_dir()  { printf '%s' "$(lg_project_dir)/.claude/linum-govern"; }
lg_config()      { printf '%s' "$(lg_govern_dir)/config.json"; }
lg_state_dir()   { printf '%s' "$(lg_govern_dir)/state"; }
lg_have_config() { [ -f "$(lg_config)" ]; }

# JSON-encode a string for safe embedding in the decision payload.
lg_json_str() { python3 -c 'import json,sys;print(json.dumps(sys.argv[1]))' "$1" 2>/dev/null || printf '"%s"' "$1"; }

# Emit decision: $1 = allow|ask|deny ; $2 = reason. Always exits 0.
lg_decide() {
  printf '{"hookSpecificOutput":{"hookEventName":"PreToolUse","permissionDecision":"%s","permissionDecisionReason":%s}}\n' \
    "$1" "$(lg_json_str "$2")"
  exit 0
}

# Extract a top-level field from the captured stdin JSON.
lg_field() { python3 -c 'import json,sys
try:
    d=json.load(sys.stdin)
    print(d.get(sys.argv[1],""))
except Exception:
    print("")' "$1" <<<"$LG_INPUT"; }

# Extract a field nested under tool_input.
lg_tool_input_field() { python3 -c 'import json,sys
try:
    d=json.load(sys.stdin)
    print((d.get("tool_input") or {}).get(sys.argv[1],""))
except Exception:
    print("")' "$1" <<<"$LG_INPUT"; }

# True if a dev-authorized bypass marker exists for gate $1 (plan|approval|delivery).
lg_bypassed() { [ -f "$(lg_state_dir)/bypass-$1" ]; }

# True if path $1 is inside .claude/linum-govern/ (governance bookkeeping is always allowed).
lg_is_govern_path() { case "$1" in *"/.claude/linum-govern/"*|*".claude/linum-govern/"*) return 0;; *) return 1;; esac; }

# True if file $1 matches any glob in config.criticalFileGlobs.
lg_is_critical() { python3 -c '
import json,sys,fnmatch,os
cfg=sys.argv[1]; path=sys.argv[2]
try:
    globs=json.load(open(cfg)).get("criticalFileGlobs",[])
except Exception:
    globs=[]
base=os.path.basename(path)
sys.exit(0 if any(fnmatch.fnmatch(path,g) or fnmatch.fnmatch(base,g) for g in globs) else 1)
' "$(lg_config)" "$1"; }

# Idempotency: returns 0 first time a (gate,payload) is seen within a 2s window, 1 on dup.
# Prevents a duplicate registration of the SAME gate from asking twice. Keyed by gate name
# so distinct gates (plan vs approval) are never suppressed against each other.
lg_first_seen() {
  local gate="$1" payload="$2" sdir key f now t
  sdir="$(lg_state_dir)/.sentinels"; mkdir -p "$sdir" 2>/dev/null
  key="$gate-$(printf '%s' "$gate:$payload" | python3 -c 'import sys,hashlib;print(hashlib.md5(sys.stdin.buffer.read()).hexdigest())' 2>/dev/null || printf '%s' "$gate")"
  f="$sdir/$key"; now=$(date +%s)
  if [ -f "$f" ]; then t=$(cat "$f" 2>/dev/null || echo 0); [ $((now - t)) -lt 2 ] && return 1; fi
  printf '%s' "$now" >"$f"; return 0
}
