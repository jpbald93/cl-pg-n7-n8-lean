# LEAN BATTERY — PaperCLPG78

Pin `dbdce5293200405e237ee1fa189d4ccbf3fe834e` (the v9 tree: 4 modules + root, 720 body lines and
4 in the root, 85 declarations — 63 theorems and lemmas, 22 definitions). Gate, axioms, sweep and
tamper: `lean/checks/evidence/gate_last.log`, 2026-12-10, from this deposit's own unpack. Layers 4–8:
`leancheck` run 2026-12-10 04:18 on the same 63-theorem tree (at `ab92fad`; `dbdce5` is comments only) (on jack).

| layer | result |
|---|---|
| 1 gate | `PASS (63 declarations, standard axioms only)`; forbidden-token scan clean; build 1489 jobs on the default target (1490 with the check targets) exit 0; 23 of the 63 print no axiom |
| 2 tamper | 6 of 6 planted defects rejected (`th3q_sub_th2q`, `global_solid_second`, `sieve8`, `triv_r1_x1`, `theoremD_8`, `S8b_sound`), tree restored |
| 3 sweep | 116 `Segre` constants, 0 non-standard |
| 4 mutations | 248 generated, 242 rejected, 6 survived |
| 5 contradiction | 0 contradictory, 24 consistent, 39 hypothesis-free |
| 6 ablation | 43 needed, 0 unused, 0 skipped, controls compile |
| 7 linter | 0 warnings (4 library files, 0 scratch) |
| 8 satisfiability | 42 of 63 certified; 21 unresolved |
| 9 inventory | 23 notions, 3 has-bridge, 20 NO-BRIDGE by name; hand classification in `LAYER10_BRIDGES.md` |

## The six mutation survivors, classified

| declaration | mutation | why it survives | verdict |
|---|---|---|---|
| `S8_empty` | `S8 8 = []` → `S8 9 = []` | `S8 9` is also empty (no residue 9 for q = 8) | equivalent on the domain |
| `S8mod_empty` | same | same | equivalent |
| `S8b_empty` | same | same | equivalent |
| `S8_sub_S8mod` | `∀ r ∈ range 9` → `range 10` | `S8 9 = []`, so the extra case is vacuous | vacuous extension |
| `XD_sound` | `(q*q+1)/2` → `(q*q+2)/2` | the upper bound is weakened, not equal: at q = 8 the natural-number endpoint moves from 32 to 33; membership in `XD` still implies the weaker conclusion, so no false claim follows | weakened true bound; no claim depends on the weakened form |
| `nine_points` | `9 * 820 < 7381` → `9 * 820 < 7382` | both are true; the used value 7381 is θ₄ for q = 9, and the weaker true inequality proves nothing more | weakened true fact; no claim depends on the weakened form |

None of the six touches a substantive claim; no theorem is left unmutated in a way that hides a defect
(the battery reports 63 theorems and 248 mutants; the per-theorem list is in its report). The three
`decide` tables `S9E_table`, `S9F_table`, `S9G_table` produce no mutants (the harness records them as
"manual look"): their content is the residue lists themselves, checked by `decide`.

## Unresolved satisfiability (21)

The 21 are the declarations with hypotheses that the harness could not instantiate automatically. Each has
an inhabited hypothesis by construction (the paper supplies witnesses: classes for the moment lemmas, the
q = 7 and q = 8 tables for the bridge lemmas, the identity matrix for Farkas); the harness is recorded as
unresolved, not as passed. (The previous 19 belonged to the 57-theorem tree.)

## Pin chain

`015f9aa` → `7f31cb2`: comments only, after the second review round (`LEAN_PIN_DIFF.md`).
`7f31cb2` → `23c09dc`: the four q = 9 declarations (`sieve9`, `sieve9_of_moment`, `S9E_table`,
`S9F_table`) are added; this is new content, not a restatement.
`23c09dc` → `d2c9764`: docstrings only (`S9E_table`/`S9F_table` descriptions, stale section numbers).
`d2c9764` → `ab92fad`: the Marshall rows (`S9G_table`, `line_sum_mod3`, `lineTypes9_marshall`,
`marshallPairs9_table`, `B_bound`, `nine_points`, and the definitions `lineTypes9`, `marshallPairs9`),
with docstrings in this paper's numbering; `ab92fad` → `dbdce5` is docstrings only (`LEAN_PIN_DIFF.md`).

At `dbdce5` (comments identical to `ab92fad`), from the deposit's unpack: `lake build` passes (1489 jobs on the default target; 1490 with
the check targets), `gate.sh` reports `PASS (63 declarations, standard axioms only)` with `SWEEP 116
constants, 0 nonstandard`, `Check.lean` prints 23 axiom-free declarations and 40 on
`propext`/`Classical.choice`/`Quot.sound`, and `tests/tamper.sh` rejects 6 of 6.

The earlier figures — 213/208/5 and 35/53 on the 53-theorem tree, 227/222/5 and 38/57 on the 57-theorem
tree — are superseded and kept only in `REVIEW_TRIAGE.md` as history.
