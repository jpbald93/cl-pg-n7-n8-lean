#!/bin/bash
# tests/tamper.sh — six planted defects for PaperCLPG78.
# Each defect is applied to a copy, the module is typechecked, and the mutant MUST be rejected.
set -u
export PATH="$HOME/.elan/bin:$PATH"
cd "$(dirname "$0")/.." || exit 1
mkdir -p checks/evidence
LOG=checks/evidence/tamper_last.log
: > "$LOG"
log() { printf '%s\n' "$*" >> "$LOG"; }
FAILED=0

mutate() {
  local f="$1" expr="$2"
  cp "$f" "$f.bak"
  python3 - "$f" "$expr" <<'PY'
import sys
f, expr = sys.argv[1], sys.argv[2]
s = open(f).read()
t = eval(expr, {}, {"s": s})
assert t != s, "mutation did not change the file"
open(f, "w").write(t)
PY
  if [ $? -ne 0 ]; then log "MUTATION-FAILED-TO-APPLY $f"; FAILED=1; cp "$f.bak" "$f"; rm -f "$f.bak"; return 1; fi
}

check() {
  local name="$1" f="$2" expr="$3"
  mutate "$f" "$expr" || return
  out=$(lake env lean "$f" 2>&1); rc=$?
  if [ "$rc" -eq 0 ]; then
    log "NOT OK $name survived"; log "$(printf '%s\n' "$out" | tail -15)"
    echo "NOT OK $name survived"; FAILED=1
  else
    log "ok $name rejected (exit $rc)"; log "$(printf '%s\n' "$out" | tail -6)"
    echo "ok $name rejected"
  fi
  cp "$f.bak" "$f"; rm -f "$f.bak"
}

M=Segre/Moments.lean
F=Segre/Farkas.lean
C=Segre/CameronLieblerPG48.lean
B=Segre/Bridge.lean

# 1. theta identity: q^3 -> q^2.
check "th3q_sub_th2q" "$M" \
  "s.replace('th3q q - th2q q = q ^ 3 := by', 'th3q q - th2q q = q ^ 2 := by', 1)"

# 2. solid second moment: C^2 -> C on the right.
check "global_solid_second" "$M" \
  "s.replace('T2 = q ^ 3 * S2 + th2q q * C ^ 2 := by', 'T2 = q ^ 3 * S2 + th2q q * C := by', 1)"

# 3. sieve8: 9 -> 8 in the residue.
check "sieve8" "$C" \
  "s.replace('(D % 73 = 0 ∨ D % 73 = 9)', '(D % 73 = 0 ∨ D % 73 = 8)', 1)"

# 4. trivial section table: one point count off by one.
check "triv_r1_x1" "$C" \
  "s.replace('[(q ^ 2 + q + 1, 1), (q ^ 3, 0)]', '[(q ^ 2 + q + 1, 1), (q ^ 3 - 1, 0)]', 1)"

# 5. Theorem D(b): 31 -> 30.
check "theoremD_8" "$F" \
  "s.replace('= [22, 25, 27, 28, 29, 31] := by', '= [22, 25, 27, 28, 29, 30] := by', 1)"

# 6. bridge: soundness with the wrong trivial table.
check "S8b_sound" "$B" \
  "s.replace('x ∈ trivial8 r ∨ r ∈ R 8 x := by', 'x ∈ trivial7 r ∨ r ∈ R 8 x := by', 1)"

if [ "$FAILED" -eq 0 ]; then
  echo "ALL 6 TAMPERING TESTS REJECTED"
else
  echo "TAMPERING TESTS FAILED"; exit 1
fi
