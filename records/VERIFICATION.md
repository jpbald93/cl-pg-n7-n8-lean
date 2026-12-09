# VERIFICATION — PaperCLPG78

Paper: *Cameron–Liebler line classes of PG(n,7) and PG(n,8): exact certificates and a Lean 4 arithmetic
core*. Pin
`7f31cb206391a486438b058b0efc9b0b82c71913`, Lean 4.25.0, Mathlib v4.25.0 at `1ccd71f89c`.

## The layers

| layer | what it establishes | result | record |
|---|---|---|---|
| 0 | prior-art gate on a frozen claim sheet, before adoption | **REFRAME** — Theorem A is the author's published note; the PG(3,7)/PG(3,8) lists are Gavrilyuk–Matkin's, uncertified | `GATE.md`, `SCOUT.md` |
| 1 | build, forbidden tokens, axiom print of the 53 cited theorems | **PASS (53 declarations, standard axioms only)** | `lean/gate.sh`, `lean/checks/evidence/gate_last.log` |
| 2 | planted-defect tamper suite | **6 of 6 mutants rejected**, tree restored | `lean/tests/tamper.sh` |
| 3 | sweep of every constant in a `Segre` module | **102 constants, 0 non-standard** | `gate.sh` stage 3 |
| 4 | conclusion mutations | **208 of 213 rejected**; 5 survived, all classified as vacuous or equivalent | `leancheck` report `clpg78_20261209_022543` |
| 5 | contradiction probe | **0 contradictory**, 21 consistent, 32 without hypotheses | same |
| 6 | hypothesis ablation | **39 needed, 0 unused, 0 skipped** | same |
| 7 | unused-variable linter | **0 warnings in 4 files** | same |
| 8 | satisfiability | **35 of 53 certified, 18 unresolved** — recorded as unresolved, not as passed | same |
| 9 | definition-bridge inventory | 20 notions, 3 name-matched, 17 classified by hand | `LAYER10_BRIDGES.md` |
| 10 | definition bridges | `Segre/Bridge.lean`, 5 declarations; one genuine gap (`allowed` vs the signed congruence), stated | `LAYER10_BRIDGES.md` |
| 11 | name and line anchors | 12 `File.lean:NN` anchors resolve (§9); every backticked name exists at the pin; 5 Lean blocks, two of them statements-only excerpts | `check_paper_format.py` output |
| 12 | independent review, six families | 131 findings: all applied or merged with an applied duplicate; the deferred docstring finding is applied in this re-pin | `REVIEW_TRIAGE.md`, `reviews/` |
| 13 | blind re-formalisation and comparison | 8 statement pairs: 5 agreeing in content, 3 narrower in the tree (disclosed); of the 8 blind statements, 2 were themselves wrong where the paper is right | `LAYER13_COMPARISON.md`, `reviews/blind_statements.md` |
| 14 | every declaration against the sentence citing it | 22 statement rows: 1 SAME (relative to its printed hypotheses: Lemma 3.1(b)–(d)), 7 WEAKER (each narrowed in the paper), 14 with no declaration (geometric or computational) | `STATEMENT_SHEET.md` |
| 15 | prior-art claims with locators | 10 claims, each with a locator; no priority claim | `LAYER15_CLAIMS.md` |

## Format gate

`build_house_paper.py PAPER.md --date "9 December 2026" --tree lean --out paper.tex` → 18 pages,
page 1 title page OK (title, subtitle, author block, ORCID, date, abstract; no printed provenance
paragraph). `check_paper_format.py PAPER.md --final --lean-tree lean --pdf paper.pdf` → **0 failures,
0 warnings**: 308-word abstract, 13 numbered sections, 21 references, the canonical AI paragraph in
order including the hand-check sentence, 4/4 line anchors on declaration lines, 5/5 Lean blocks
verbatim, 18-page PDF. The hand-check sentence is carried on the author's confirmation of 2026-12-09
(task message 16537877); §9.1 and `STATEMENT_SHEET.md` are the record of the correspondence it covers.

## Numbers and where they come from

All in `NUMBERS.md`. The build, the axiom print and the constant sweep were re-run at the pin
`7f31cb2` (`lean/checks/evidence/gate_last.log`, 2026-12-09 03:44:54 UTC) and again from the deposit's
own unpack. The mutation, contradiction, ablation, linter and satisfiability layers come from
`~/leancheck/reports/clpg78_20261209_022543.md` at `015f9aa`; the pin change is comments only
(`records/LEAN_PIN_DIFF.md`), so they apply to the same declarations unchanged.

## What was not done, and is not claimed

- The supplement's Python computations (the 2802 and 3122 pairs, the 86 certificates, the lattice
  certificates) were **not re-run** here; the deposit ships the author's package, its logs and its exact
  checkers. The paper's computational claims rest on those checkers, not on this pipeline.
- `viprchk` was not built; the stored viprchk logs are shipped and read.
- The exact SCIP certificates were not re-checked beyond their stored checkers.
- The Filmus Lean tree (`YuvalFilmus/grassmann-degree-one`) was **read, not rebuilt** (different
  toolchain).
- Layer 8 has 18 unresolved statements; they are named in the battery report and counted as unresolved.
- The AI statement's hand-check sentence is claimed on the author's word: on 2026-12-09 he confirmed
  that he checked each numbered statement against its informal counterpart by hand on this build
  (task message 16537877). The correspondence the sentence covers is §9.1 and `STATEMENT_SHEET.md`,
  one numbered statement per row. The check itself was his, not this pipeline's.
- No repository, release or DOI existed when this paper was handed back: publication is the author's
  decision. (The repository was published afterwards on his word; the README records the tag.)

## The deposit, checked from its own unpack

`Paper-CLPG78-deposit.zip` (59 MB, 42 files; the archive's own SHA-256 is reported in the hand-back
message and changes whenever a record is edited, so it is not printed here). Unpacked into an empty
directory, `sha256sum -c SHA256SUMS` reports 41 of 41 hashes OK (the manifest itself is not hashed).
The `lean/` tree from that unpack was built on 2026-12-09 03:57–04:01 UTC with Lean 4.25.0 and
Mathlib v4.25.0 at `1ccd71f89c`, after the three-line resolution change documented in
`LEAN_REBUILD.md`: `lake build` 1489 jobs exit 0, `gate.sh` `PASS (53 declarations, standard axioms
only)` with `SWEEP 102 constants, 0 nonstandard` and 18 axiom-free declarations, and `tests/tamper.sh`
6 of 6 rejected. The four module sources and `Check.lean` are byte-identical to the pin (comments
included). The archive was rebuilt after the last record edit and the hashes re-checked from that final
unpack.
