# LEAN BATTERY — PaperCLPG78

Pin `db5d6f5674c83b8642b89d773ac1143e8e109c17` (v1.2.3: 4 modules + root, 728 body lines and 4 in the
root, 85 declarations — 63 theorems and lemmas, 22 definitions). Gate, axioms, sweep and tamper:
`lean/checks/evidence/gate_last.log`, 2026-12-11, from this tree. Layers 4 and 5 (mutations, contradiction probe) are the `leancheck`
run of 2026-12-11 on this tree at `94389d9`; layers 6–8 are unchanged and come from the 2026-12-10 run,
because the restatement adds or removes no hypothesis (see below).

| layer | result |
|---|---|
| 1 gate | `PASS (63 declarations, standard axioms only)`; forbidden-token scan clean; build 1 496 jobs on the default target from the deposit's own unpack (1 490 incremental), exit 0; 23 of the 63 print no axiom |
| 2 tamper | 6 of 6 planted defects rejected (`th3q_sub_th2q`, `global_solid_second`, `sieve8`, `triv_r1_x1`, `theoremD_8`, `S8b_sound`), tree restored |
| 3 sweep | 117 `Segre` constants (116 declarations and generated lemmas + one proof auxiliary), 0 non-standard |
| 4 mutations | 260 generated, 260 rejected, 0 survived |
| 5 contradiction | 0 contradictory, 24 consistent, 39 hypothesis-free |
| 6 ablation | 43 needed, 0 unused, 0 skipped, controls compile |
| 7 linter | 0 warnings (4 library files, 0 scratch) |
| 8 satisfiability | 42 of 63 certified; 21 unresolved |
| 9 inventory | 23 notions, 3 has-bridge, 20 NO-BRIDGE by name; hand classification in `LAYER10_BRIDGES.md` |

## The v1.2.2 survivors and how they were closed

At `dbdce5` six conclusion mutants survived. Four were numeral changes on bounds that do not exclude
their own mutation (`S8_empty` `S8 8 = []` → `S8 9 = []` and the same for `S8mod_empty`, `S8b_empty`;
`S8_sub_S8mod` `range 9` → `range 10`), and two were weakened true inequalities (`XD_sound`
`(q²+1)/2` → `(q²+2)/2`, `nine_points` `7381` → `7382`). At `db5d6f5` the four empty-table statements
became characterisations over `List.range 9` (`S8 r = [] ↔ r = 2 ∨ r = 5 ∨ r = 8`, and the same for
`S8mod`, `S8b`, with `S8_sub_S8mod` carrying the characterisation alongside the sub-table property);
`XD_sound` now states that its bound is the ceiling of `q²/2`, i.e. the floor of `(q²+1)/2`
(`2 * ((q²+1)/2) = q² + (q² - 2*(q²/2))`), and `nine_points` states `9 * 820 + 1 = 7381` together with
`9 * 820 < 7381`. The mutation run on this tree generates 260 mutants and Lean rejects all 260:
`verification/v123/lean/lc_audit/summary.md`.

The three `decide` tables `S9E_table`, `S9F_table`, `S9G_table` produce no mutants (the harness records
them as "manual look"): their content is the residue lists themselves, checked by `decide`.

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

`ab92fad` → `dbdce5` is docstrings only. `dbdce5` → `db5d6f5` is the v1.2.3 restatement of the six
bounds (new content: the statements change, not only comments).

At `db5d6f5`, from the tree: `lake build` passes (1 489 jobs incremental; 1 496 from the deposit's own
unpack), `gate.sh` reports `PASS (63 declarations, standard axioms only)` with `SWEEP 117 constants,
0 nonstandard`, `Check.lean` prints 23 axiom-free declarations and 40 on
`propext`/`Classical.choice`/`Quot.sound`, and `tests/tamper.sh` rejects 6 of 6.

The earlier figures — 213/208/5 and 35/53 on the 53-theorem tree, 227/222/5 and 38/57 on the 57-theorem
tree — are superseded and kept only in `REVIEW_TRIAGE.md` as history.
