# v1.2.4 candidate — the round-5 review, applied

Round 5 ran after v1.2.3 was published: Astra (35 findings), Opus 5.5 (22) and Gemini Neon (5) read the
28-page text blind, with the full overlapping remit of round 4 — 62 findings merged into 34 entries in
`REVIEW_TRIAGE.md` §Round 5. Thirty-two entries are applied, one is applied in part and one is declined with a reason. This note
says what the applied changes are; the disposition table is the record of every finding.

## What the review found, and what changed

1. **Two wrong descriptions of the Lean statements.** `XD_sound`'s bound is the ceiling of q²/2 (the
   floor of (q²+1)/2), not the floor of q²/2 — at q = 7 it is 25, not 24. The paper, the battery record,
   the release report and the `Bridge.lean` docstring said "floor". All four now say ceiling / floor of
   (q²+1)/2, and the `S8_sub_S8mod` docstring no longer claims both tables share their empty set (the
   theorem carries S8mod's locus; S8_empty carries S8's). Both are docstring-only changes: pin
   `db5d6f5` → `94389d9`, 728 body lines unchanged, statements and proofs untouched, rebuilt and re-run
   at the pin (build 1 490 jobs, gate PASS with 117 constants swept, tamper 6/6, 260 of 260 mutants
   rejected, contradiction probe 0/24/39).
2. **A wrong layer-14 tally.** The sheet's 27 rows give 12 weaker and 15 with no declaration, not 11 and
   16; Lemma 3.1(a) was counted as absent although `second_moment_scaled` is its row. §11,
   `VERIFICATION.md`, `STATEMENT_SHEET.md` and the report now give 0 / 12 / 15, with both Lemma 3.1
   rows under weaker.
3. **Stale `NUMBERS.md`.** 27 pages (now 28); a DRAT/42.3 CPU-h re-run (now LRAT + `cake_lpr`, 39.9
   CPU-h over solving, conversion and checking); a four-cube hash sample (now all 1 414 on both
   platforms); a pin-chain note that assigned the build to `dbdce5` while reporting 248/242/6; two stale
   dates.
4. **Overclaims in §11.** "Every count in this section was re-run for this build" is replaced by an
   exact split: what was re-run at the pin, what is filled from the records named beside it, and what is
   carried from 10 December (hypothesis ablation, linter, satisfiability) because the restatement adds or
   removes no hypothesis. The VIPR sentence now separates 12 bound-tightening certificates (checked by
   `check_obbt.py`) from 12 lattice reformulations (by `compare_lat.py`) and the five exact ones (by
   `compare_cert.py`). The layer-14 row is relabelled statement-indexed, which is what the sheet is.
   "No longer rests on an unrefereed computation" becomes: no solver verdict need be trusted for those
   1 414 CNFs, while the case reduction and the reading of the encoding remain unverified.
5. **One conflation.** Remark 9.1 and §12 said "174 cube refutations … 23 completeness formulas"; the
   disjoint count is 167 monolithic cubes, 1 224 split children, 19 cover formulas and 4 planar ones,
   with the seven parents closed through children and covers. Fixed in both places.
6. **Scope and attribution details.** The q = 7 re-run is the modular list `X7mod`, not the
   Gavrilyuk–Matkin list (both places); the line–flag count is 19 distinct certificates with 31 checks,
   not 31 certificates; the θ₂ − 1 bound is a solid degree; Theorem E's input includes the trivial
   section parameters; Corollary 1.1's affine quantifier is separate; A and B are defined in the pattern
   conditions; j_π is defined in Lemma 2.3; Theorem D(b) has eight exclusions, not seven; `nine_points`
   has both conjuncts; `second_moment_scaled` is in the Lemma 3.1 row; "θ₂ lines through a point" is in a
   solid; Table 10's pair list is Lean content while its certificate columns are not; Table 1 contributes
   distributions, not parameter columns; the unshipped q = 8 positive control is out of the V1–V8 list
   and only in the exception sentence; the proof suppresses three span decompositions rather than
   compressing them into a sentence; Lemma 3.1's blocks are labelled (b), (c), (d); the x = 25 classes
   are cited to Bruen–Drudge; `S9E_table` is auxiliary for Theorem E; `insolid_point_second` is a
   restatement; `B_bound` is conditional and unused.
7. **Cross-machine determinism was not total.** 720 of the 1 414 reference hashes had been produced on
   the Mac, so re-encoding them on the Mac compared macOS with macOS. For this version all 1 414
   formulas were re-encoded on Linux (jack) as well: both platform lists have 1 414 entries and agree
   entry for entry (1 414 of 1 414), and the Linux run also reproduces the 10 December reference hash
   for all 1 414. The claim is now total and cross-platform.

## Declined

* "Final version" versus candidate status: the italic provenance line is a record and is not printed
  (round-4 disposition R4-27); the hand-check sentence now names the pin and its scope.
* "The abstract's confirm contradicts Gavrilyuk–Matkin's exclusion of 18": their PG(3,7) list contains
  18 (residues 1 and 5) and 25; the 16 319 s is their run time for x = 18, not an exclusion. The two
  lists agree up to complement.

## What did not change

The mathematical statements, the proofs, the Lean declarations (only two docstrings), the LRAT and
`cake_lpr` runs, the four re-runs, the q = 9 independent check, the 1 414-formula re-run and the
deposit's supplement. The one validation still not re-run is the author's q = 8 positive control at the
size of Line(H), for which the deposit ships no script; it is stated in the paper, not claimed.
