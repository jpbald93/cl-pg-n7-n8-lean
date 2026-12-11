**F1**
- **Severity:** MAJOR
- **Location:** `PAPER.md` §1.3: *"and the Remarks 9.1 and 9.4 have no Lean counterpart."* Also `STATEMENT_SHEET.md` (Totals): *"Remarks 9.1 and 9.4"* (twice) and *"Lemmas 9.3, 2.2, 2.3, 3.1, 3.3, 3.5, 6.1"*.
- **What is wrong:** There is no Remark 9.4 and no Lemma 9.3 in the paper. The second remark in Section 9 is printed as **Remark 9.3** (inside §9.4), and the Marshall-rows lemma is **Lemma 9.2**.
- **Minimal correction:** Replace *"Remarks 9.1 and 9.4"* with *"Remarks 9.1 and 9.3"* in `PAPER.md` §1.3 and `STATEMENT_SHEET.md`, and replace *"Lemmas 9.3"* with *"Lemmas 9.2"* in `STATEMENT_SHEET.md`.

**F2**
- **Severity:** MAJOR
- **Location:** `PAPER.md` §11 (table row `conclusion mutations`): *"`XD_sound` states that its bound is the exact floor of `q²/2`"*; `lean/Segre/Bridge.lean:36`: *"with that bound the exact floor of `q²/2` (`2 * ((q²+1)/2) = q² + (q² - 2*(q²/2))`)"*; `verification/v123/REPORT.md` §4: *"`XD_sound` states that its bound is the exact floor of q²/2"*.
- **What is wrong:** For natural-number division, `(q * q + 1) / 2` is $\lfloor (q^2+1)/2 \rfloor = \lceil q^2/2 \rceil$, not $\lfloor q^2/2 \rfloor$. For every odd $q$ (e.g. $q=7$, where $(49+1)/2 = 25 \neq 24 = \lfloor 49/2 \rfloor$), the prose description is mathematically false; the Lean conjunct `2 * ((q * q + 1) / 2) = q * q + (q * q - 2 * (q * q / 2))` actually characterises $\lfloor (q^2+1)/2 \rfloor = \lceil q^2/2 \rceil$.
- **Minimal correction:** Replace *"the exact floor of `q²/2`"* with *"the exact floor of `(q²+1)/2`"* (or *"the exact ceiling of `q²/2`"* ) in `PAPER.md` §11, `lean/Segre/Bridge.lean:36`, and `verification/v123/REPORT.md` §4.

**F3**
- **Severity:** MAJOR
- **Location:** `PAPER.md` §11 (table row `layer 14`): *"27 statement rows — 0 identical, 11 weaker in the tree and each narrowed in the paper, 16 with no Lean declaration"*; `VERIFICATION.md` (layer 14 row): *"27 statement rows: 0 SAME, 11 WEAKER (each narrowed in the paper), 16 with no declaration"*; `STATEMENT_SHEET.md` (Totals): *"0 SAME, 11 WEAKER (Theorem D, Theorem E, Theorem F, Lemma 9.2, Lemmas 2.2, 2.3, 3.3, 3.5, 6.1(a) and Tables 1–10) and 16 with no declaration (..., Lemma 3.1(a), ...)"*.
- **What is wrong:** Counting the 27 rows of the table in `STATEMENT_SHEET.md` gives **12 WEAKER** and **15 NONE**, not 11 and 16. Both `Lemma 3.1(a)` (`second_moment_scaled`) and `Lemma 3.1(b)–(d)` (`global_*`) are marked `WEAKER` in the table, yet the Totals paragraph misclassifies `Lemma 3.1(a)` as having no declaration and omits `Lemma 3.1(b)–(d)` from the parenthetical list of `WEAKER` rows (which itself only lists 10 items).
- **Minimal correction:** Update the Layer 14 counts to **12 weaker / 15 with no declaration** in `PAPER.md` §11, `VERIFICATION.md`, `STATEMENT_SHEET.md`, and `verification/v123/REPORT.md`, and correct the parenthetical lists in `STATEMENT_SHEET.md` so that both `Lemma 3.1(a)` and `Lemma 3.1(b)–(d)` appear under `WEAKER`.

**F4**
- **Severity:** MAJOR
- **Location:** `NUMBERS.md`:
  - `| PDF pages | 27 |`
  - `| independent re-run of Marshall's computation | 1 414 formulas (167 cubes + 1 224 children + 19 cover + 4 planar), all UNSAT, every DRAT proof verified; 42.3 CPU-h | verification/pg39_recheck/results_all.jsonl, PROOFCHECK.md |`
  - `| cross-machine formula hashes | 4 cubes re-run on the other machine, identical SHA-256 | same (group = cross_check) |`
  - Notes: *"The build, gate, sweep, tamper and axiom print were run at `dbdce5` ... (`leancheck` 2026-12-10 04:18: 248 mutants / 242 killed / 6 survived...)"*
- **What is wrong:** Four entries in `NUMBERS.md` are stale from v1.2.2 and contradict `PAPER.md` §11, `VERIFICATION.md`, and `verification/v123/REPORT.md`, which record: 28 PDF pages; LRAT conversion and `cake_lpr` checking at 15 + 24 + 0.9 = 39.9 CPU-h (`verification/v123/lean/lrat/`); all 1 414 formula hashes reproduced cross-machine (`verification/v123/lean/determinism/`); and build/gate/sweep/tamper/mutation re-run at `db5d6f5` with 260/260/0.
- **Minimal correction:** Update those four entries in `NUMBERS.md` to match the v1.2.3 pin and `VERIFICATION.md`.

**F5**
- **Severity:** MINOR
- **Location:** `PAPER.md` §10.1 (table row `Lemma 3.1`): *"`global_solid_second`, `global_solid_third`, `global_plane_second`, `global_plane_third`, `global_fourth`"*; and `PAPER.md` §9.2 (Remark 9.1) & §12: *"the planar enumeration, all 174 cube refutations, the 1 224 split children and the 23 completeness formulas"*.
- **What is wrong:** (a) `second_moment_scaled` is listed under Lemma 3.1(a) in `STATEMENT_SHEET.md`, but omitted from the Lemma 3.1 row of `PAPER.md` §10.1. (b) In Remark 9.1 and §12, listing *"the planar enumeration"*, *"174 cubes"*, *"1 224 split children"*, and *"23 completeness formulas"* double-counts both the 4 planar-enumeration formulas (which are part of the 23 = 19 + 4) and the 7 split parents (which are closed by the 1 224 children and cover formulas, not separate UNSAT formulas; §11 gives the exact disjoint breakdown 167 + 1 224 + 19 + 4 = 1 414).
- **Minimal correction:** Add `second_moment_scaled` to the Lemma 3.1 row of §10.1, and align the phrasing in Remark 9.1 and §12 with §11's disjoint breakdown (167 monolithic cubes, 1 224 split children, 19 cover formulas, and 4 planar-enumeration completeness formulas).

MOST IMPORTANT: F2, F3, F1
MAJOR REVISION