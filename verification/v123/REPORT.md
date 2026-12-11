# v1.2.3 candidate — what closed, what did not, and why

Run 2026-12-11 on jack (32 cores, Linux x86-64), john (Mac mini, 18 cores, macOS arm64) and the
workspace host. Paper 28 pp, format checker 0 failures / 0 warnings; deposit 79 files, every hash OK
from a fresh unpack, checker 0/0 on the unpacked `PAPER.md`, Lean tree rebuilt from that unpack (1 496
jobs, gate PASS, tamper 6/6). Pin `db5d6f5674c83b8642b89d773ac1143e8e109c17`.

## 1. Verification-table rows 13, 14, 15 — closed

The three rows now state their result instead of naming the method: layer 13 — 8 statement pairs
compared, 4 agree, 3 narrower with the narrowing disclosed, 1 blind statement wrong where the paper is
right; layer 14 — 27 statement rows, 0 identical, 12 weaker and each narrowed in the paper, 15 with no
Lean declaration; layer 15 — 10 prior-art claims, each with its locator and verdict, no priority claim.
Filled from the existing records (`LAYER13_COMPARISON.md`, `STATEMENT_SHEET.md`, `LAYER15_CLAIMS.md`).
While filling them, the layer-13 row in `VERIFICATION.md` was found to say 5 agree / 2 blind errors where
the layer record says 4 / 1; the record was followed and `VERIFICATION.md` corrected.

## 2. LRAT and the CakeML LPR checker — closed

All 1 414 formulas of the (2,5) re-run were solved again (kissat 4.0.4, DRAT), each DRAT proof converted
to LRAT by `drat-trim -L`, and each LRAT file checked by `cake_lpr` — the CakeML LPR checker, built from
the released `cake_lpr.S` whose SHA-256 equals the repository's. **1 414 of 1 414 verified**: 167
monolithic cubes, 1 224 split children, 19 cover formulas, 4 planar-enumeration formulas; no failure, and
every CNF hash equal to the one recorded in the 10 December drat-trim run. Cost: 15 h CPU solving, 24 h
CPU converting, 0.9 h CPU checking. Records: `verification/v123/lean/lrat/` (`SUMMARY.md`,
`lrat_all_1414.jsonl`). The paper no longer says drat-trim is the final judge: it says the LRAT is checked
by a formally verified checker.

## 3. The four "not re-run" items — three closed, one part closed

* **Supplement V1–V8 — closed except one item.** Re-run on the author's package with the shipped scripts:
  Σ_q on the eight trivial classes of PG(4,2) and PG(4,3) `ALL OK`; the non-Boolean identities on random
  weightings; the line–flag system on the same classes `ALL OK`; the exact re-checks for q = 3 and q = 4,
  q = 7 (2 802 pairs) and q = 8 with Theorem D(b) (3 122 pairs), each `VERDICT: all pairs certified`; and
  the negative controls for the four certificate types, every corruption rejected.
  **Not re-run: the author's positive control at the size of `Line(H)` for q = 8.** The deposit ships no
  script for it — only the CP-SAT log of the forced (nontrivial) case at that size — so it is recorded as
  not re-run in the paper rather than claimed. This is the one item of the four that did not close
  completely, and the reason is the absence of the script in the deposit, not a failure.
* **viprchk and the 24 VIPR certificates — closed.** `viprchk` built from `scipopt/vipr` at `35f6fbf`;
  all 24 certificates in `runs/lat` (12 bound-tightening, 12 lattice-reformulation) have their SHA-256
  verified and are `Successfully verified`, with `compare_lat.py` / `check_obbt.py` re-deriving their
  problems in exact rational arithmetic.
* **CSDP/SCIP exact certificates — closed.** The five exact certificates of `runs/exact` (SCIP/SoPlex in
  exact mode): SHA-256 OK, `viprchk` verified, and `compare_cert.py` re-derived every constraint of each
  certificate's problem exactly against the system built here.
* **Filmus Lean tree — closed, no blocker.** `YuvalFilmus/grassmann-degree-one` at `39e1cad` builds:
  Lean 4.27.0, Mathlib v4.27.0 from the cache, `lake build` 3 195 jobs, exit 0.

## 4. The four vacuous bounds — closed, new pin

Pin `db5d6f5`. `S8_empty`, `S8mod_empty`, `S8b_empty` are now characterisations over `List.range 9`
(`S8 r = [] ↔ r = 2 ∨ r = 5 ∨ r = 8`); `S8_sub_S8mod` carries the same characterisation; `XD_sound`
states that its bound is the ceiling of q²/2, i.e. the floor of (q²+1)/2; `nine_points` states `9·820 + 1 = 7381` with the strict
inequality. Rebuilt, gated, swept, tampered, mutated, axiom-printed:
`lake build` 1 496 jobs exit 0; `gate.sh` `PASS (63 declarations, standard axioms only)`; 117 constants,
0 non-standard (116 before: one compiler proof auxiliary, `XD_sound._proof_1_6`); 23 of 63 axiom-free;
tamper 6/6; **conclusion mutations 260 generated, 260 rejected, none survived** (was 248 / 242 / 6); the
contradiction probe 0 contradictory, 24 consistent, 39 hypothesis-free. The mutant count moved from 248 to
260 because the restated conclusions contain a different numeral set — the six items are all covered, and
no mutant survives.

## 5. Cross-machine determinism — closed, total

All 1 414 formulas were rebuilt from the encoder on the second machine (john, macOS arm64) and each CNF
SHA-256 compared with the hash recorded in the 10 December run (Linux x86-64 and macOS arm64):
**1 414 of 1 414 equal**. Records: `verification/v123/lean/determinism/` (one record per formula). The
paper's "four cubes" sentence is replaced by the total statement.

## What is still not machine-checked (unchanged, and stated in the paper)

The hand reduction from a set of type (2,5) to the case list, and the encoder semantics: both remain the
argument of the cited note, so the hypothesis of Theorem F stays a hypothesis. This is not one of the five
gaps; closing it needs formalising the reduction.
