# LEAN BATTERY — PaperCLPG78

Pin `7f31cb206391a486438b058b0efc9b0b82c71913` (comments-only change from `015f9aa`; see
`records/LEAN_PIN_DIFF.md`). Gate, axioms and sweep: `lean/checks/evidence/gate_last.log`
(2026-12-09 03:44:54 UTC, jack). Layers 4–8: `~/leancheck/reports/clpg78_20261209_022543.md`
(2026-12-09 02:25–02:40 UTC, at `015f9aa`).

| layer | result |
|---|---|
| 1 gate | `PASS (53 declarations, standard axioms only)`; forbidden-token scan clean; build 1490 jobs (with the check targets) exit 0; 18 of the 53 print no axiom |
| 2 tamper | 6 of 6 planted defects rejected (`th3q_sub_th2q`, `global_solid_second`, `sieve8`, `triv_r1_x1`, `theoremD_8`, `S8b_sound`), tree restored |
| 3 sweep | 102 `Segre` constants, 0 non-standard |
| 4 mutations | 213 generated, 208 rejected, 5 survived |
| 5 contradiction | 0 contradictory, 21 consistent, 32 hypothesis-free |
| 6 ablation | 39 needed, 0 unused, 0 skipped, controls compile |
| 7 linter | 0 warnings (4 library files, 0 scratch) |
| 8 satisfiability | 35 of 53 certified (19 closed, 13 hypothesis-free binders, 3 with hypotheses); 18 unresolved |
| 9 inventory | 20 notions, 3 has-bridge, 17 NO-BRIDGE by name; hand classification in `LAYER10_BRIDGES.md` |

## The five mutation survivors, classified

| declaration | mutation | why it survives | verdict |
|---|---|---|---|
| `S8_empty` | `S8 8 = []` → `S8 9 = []` | `S8 9` is also empty (no residue 9 for q = 8) | equivalent on the domain |
| `S8mod_empty` | same | same | equivalent |
| `S8b_empty` | same | same | equivalent |
| `S8_sub_S8mod` | `∀ r ∈ range 9` → `range 10` | `S8 9 = []`, so the extra case is vacuous | vacuous extension |
| `XD_sound` | `(q*q+1)/2` → `(q*q+2)/2` | for the two parities the bound is the same integer; and membership already implies the sharper bound for the listed `x` | equivalent on the range |

None of the five touches a substantive claim; no theorem is left unmutated in a way that hides a defect
(the battery reports 53 theorems and 213 mutants; the per-theorem list is in its report).

## Unresolved satisfiability (18)

The 18 are the declarations with hypotheses that the harness could not instantiate automatically:
`mem_R_iff`, `XD_sound`, `residue_lemma`, `point_lemma`, `theta2_dvd`, `second_moment_scaled`,
`sieve7_of_moment`, `sieve8_of_moment`, `farkas_sound`, `farkas_bounds_sound`, the five `global_*`,
`insolid_plane_second`, `insolid_point_second`, `projectiveLine_card`. Each has an inhabited hypothesis
by construction (the paper supplies witnesses: classes for the moment lemmas, the q = 7 tables for the
bridge lemmas, the identity matrix for Farkas); the harness is recorded as unresolved, not as passed.

## Re-pin 2026-12-09 03:5xZ (`7f31cb2`)

The only change from `015f9aa` is the correction of stale cross-references in source comments (the
paper's numbering had moved). Declarations, statements and proofs are unchanged. At the new pin:
`lake build` passes (1489 jobs on the default target; 1490 with the check targets), `gate.sh` reports
`PASS (53 declarations, standard axioms only)`, `Check.lean` prints 18 axiom-free declarations and 35 on
`propext`/`Classical.choice`/`Quot.sound`, and `tests/tamper.sh` rejects 6 of 6. The layer 3–8 figures
above were measured on the same declarations; a comment edit does not change them, and they are
carried forward as measured, not re-derived.
