# LEAN BATTERY — PaperCLPG78

Pin `d2c9764c8760f6922532c18be47b742db61f2a5a` (the v8 tree: 4 modules + root, 674 body lines and
4 in the root, 77 declarations — 57 theorems and lemmas, 20 definitions). Gate, axioms, sweep and
tamper: `lean/checks/evidence/gate_last.log`, 2026-12-09 17:57:27 UTC, from this deposit's own
unpack. Layers 4–8: `leancheck` run 2026-12-09 17:22 on the same 57-theorem tree (on jack).

| layer | result |
|---|---|
| 1 gate | `PASS (57 declarations, standard axioms only)`; forbidden-token scan clean; build 1489 jobs on the default target (1490 with the check targets) exit 0; 20 of the 57 print no axiom |
| 2 tamper | 6 of 6 planted defects rejected (`th3q_sub_th2q`, `global_solid_second`, `sieve8`, `triv_r1_x1`, `theoremD_8`, `S8b_sound`), tree restored |
| 3 sweep | 107 `Segre` constants, 0 non-standard |
| 4 mutations | 227 generated, 222 rejected, 5 survived |
| 5 contradiction | 0 contradictory, 22 consistent, 35 hypothesis-free |
| 6 ablation | 40 needed, 0 unused, 0 skipped, controls compile |
| 7 linter | 0 warnings (4 library files, 0 scratch) |
| 8 satisfiability | 38 of 57 certified (21 closed, 13 hypothesis-free binders, 4 with hypotheses); 19 unresolved |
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
(the battery reports 57 theorems and 227 mutants; the per-theorem list is in its report).

## Unresolved satisfiability (19)

The 19 are the declarations with hypotheses that the harness could not instantiate automatically:
`mem_R_iff`, `XD_sound`, `residue_lemma`, `point_lemma`, `theta2_dvd`, `second_moment_scaled`,
`sieve7_of_moment`, `sieve8_of_moment`, `sieve9_of_moment`, `farkas_sound`, `farkas_bounds_sound`,
the five `global_*` (`global_solid_second`, `global_solid_third`, `global_plane_second`,
`global_plane_third`, `global_fourth`), `insolid_plane_second`, `insolid_point_second`,
`projectiveLine_card`. Each has an inhabited hypothesis by construction (the paper supplies witnesses:
classes for the moment lemmas, the q = 7 and q = 8 tables for the bridge lemmas, the identity matrix
for Farkas); the harness is recorded as unresolved, not as passed.

## Pin chain

`015f9aa` → `7f31cb2`: comments only, after the second review round (`LEAN_PIN_DIFF.md`).
`7f31cb2` → `23c09dc`: the four q = 9 declarations (`sieve9`, `sieve9_of_moment`, `S9E_table`,
`S9F_table`) are added; this is new content, not a restatement.
`23c09dc` → `d2c9764`: docstrings only (`S9E_table`/`S9F_table` descriptions, stale section numbers);
declarations, statements and proofs are unchanged.

At `d2c9764`, from the deposit's unpack: `lake build` passes (1489 jobs on the default target; 1490 with
the check targets), `gate.sh` reports `PASS (57 declarations, standard axioms only)` with `SWEEP 107
constants, 0 nonstandard`, `Check.lean` prints 20 axiom-free declarations and 37 on
`propext`/`Classical.choice`/`Quot.sound`, and `tests/tamper.sh` rejects 6 of 6.

The earlier 213/208/5 mutation and 35/53 satisfiability figures belong to the 53-theorem tree and are
superseded; the 02:25 report and the 107-constant sweep of the 53-theorem tree are historical records.
