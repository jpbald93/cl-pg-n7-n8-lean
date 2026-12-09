# VERIFICATION — PaperCLPG78

Paper: *Cameron–Liebler line classes of PG(n,7) and PG(n,8): exact certificates and a Lean 4 arithmetic
core*. Pin
`d2c9764c8760f6922532c18be47b742db61f2a5a`, Lean 4.25.0, Mathlib v4.25.0 at `1ccd71f89c`.

## The layers

| layer | what it establishes | result | record |
|---|---|---|---|
| 0 | prior-art gate on a frozen claim sheet, before adoption | **REFRAME** — Theorem A is the author's published note; the PG(3,7)/PG(3,8) lists are Gavrilyuk–Matkin's, uncertified | `GATE.md`, `SCOUT.md` |
| 1 | build, forbidden tokens, axiom print of the 57 cited theorems | **PASS (57 declarations, standard axioms only)**; twenty of the 57 print no axiom | `lean/gate.sh`, `lean/checks/evidence/gate_last.log` |
| 2 | planted-defect tamper suite | **6 of 6 mutants rejected**, tree restored | `lean/tests/tamper.sh` |
| 3 | sweep of every constant in a `Segre` module | **107 constants, 0 non-standard** | `gate.sh` stage 3 |
| 4 | conclusion mutations | **222 of 227 rejected**; 5 survived (four vacuous numeral changes, one weakened upper bound) | `leancheck` run 2026-12-09 17:22 |
| 5 | contradiction probe | **0 contradictory**, 22 consistent, 35 without hypotheses | same |
| 6 | hypothesis ablation | **40 needed, 0 unused, 0 skipped** (the one new hypothesis is `sieve9_of_moment`'s) | same, plus the direct removal check |
| 7 | unused-variable linter | **0 warnings in 4 files** | same |
| 8 | satisfiability | **38 of 57 certified, 19 unresolved** — recorded as unresolved, not as passed | same |
| 9 | definition-bridge inventory | 20 notions, 3 name-matched, 17 classified by hand | `LAYER10_BRIDGES.md` |
| 10 | definition bridges | `Segre/Bridge.lean`, 5 declarations; one genuine gap (`allowed` vs the signed congruence), stated | `LAYER10_BRIDGES.md` |
| 11 | name and line anchors | 15 cited anchors (§10): 4 fully qualified, resolved by the checker, and 11 shorthand `:NN` references, each hand-checked on the declaration line; every backticked name exists at the pin; 5 Lean blocks, two of them statements-only excerpts | `check_paper_format.py` output |
| 12 | independent review, eight families | 212 findings: all applied, merged, or declined with a reason; the q = 9 round is Astra 47, Opus 22, Neon 12 | `REVIEW_TRIAGE.md`, `reviews/` |
| 13 | blind re-formalisation and comparison | 8 statement pairs: 5 agreeing in content, 3 narrower in the tree (disclosed); of the 8 blind statements, 2 were themselves wrong where the paper is right | `LAYER13_COMPARISON.md`, `reviews/blind_statements.md` |
| 14 | every declaration against the sentence citing it | 24 statement rows: 1 SAME (relative to the tuple hypotheses displayed in §10: Lemma 3.1(b)–(d)), 8 WEAKER (each narrowed in the paper), 15 with no declaration (geometric, computational, or restatement) | `STATEMENT_SHEET.md` |
| 15 | prior-art claims with locators | 10 claims, each with a locator; no priority claim | `LAYER15_CLAIMS.md` |

## Format gate

`build_house_paper.py PAPER.md --date "9 December 2026" --tree lean --out paper.tex` → 23 pages,
page 1 title page OK (title, subtitle, author block, ORCID, date, abstract; no printed provenance
paragraph). `check_paper_format.py PAPER.md --final --lean-tree lean --pdf paper.pdf` → **0 failures,
0 warnings**: 349-word abstract, 14 numbered sections, 29 references, 15 cited anchors (4 fully qualified `File.lean:NN`, checked automatically, and 11 shorthand `:NN`
references in the same sentence, each checked by hand on the declaration line), 5/5 Lean blocks
verbatim, 23-page PDF, canonical AI paragraph complete.

## Hand check

The author confirmed the hand check of this build on 2026-12-09 ("I handchecked the new part and it is
good", after the 18-page confirmation of the same day): every numbered statement has been checked by hand
against its informal counterpart, the new §9 (Theorem E, the q = 9 tables) included. The canonical
sentence is in §14 verbatim; §10.1 and `STATEMENT_SHEET.md` are the correspondence it covers. The check
itself is the author's, not this pipeline's.

## Numbers and where they come from

All in `NUMBERS.md`. The build, the axiom print and the constant sweep were re-run on the 57-theorem
tree, and again from this deposit's own unpack on 2026-12-09 17:57 UTC after the resolution
change documented in `LEAN_REBUILD.md`: `lake build` **1489 jobs** (the default target; 1490 with the
check targets), exit 0; `gate.sh` **PASS (57 declarations, standard axioms only)** with `SWEEP 107
constants, 0 nonstandard` and **20 of 57** printing no axiom; `tests/tamper.sh` **6 of 6** rejected.
The mutation, contradiction, ablation, linter and satisfiability layers come from the `leancheck`
run of 2026-12-09 17:22 on the same 57-theorem tree: 227 mutants / 222 killed / 5 survived,
0 contradictory / 22 consistent / 35 hypothesis-free, ablation 40 needed / 0 unused, linter 0,
satisfiability 38 of 57 certified with 19 unresolved.

## What was not done, and is not claimed

- The supplement's Python computations (the 2802 and 3122 pairs, the 86 certificates, the lattice
  certificates) were **not re-run** here; the deposit ships the author's package, its logs and its exact
  checkers. The paper's computational claims rest on those checkers, not on this pipeline.
- `viprchk` was not built; the stored viprchk logs are shipped and read.
- The exact SCIP certificates were not re-checked beyond their stored checkers.
- The Filmus Lean tree (`YuvalFilmus/grassmann-degree-one`) was **read, not rebuilt** (different
  toolchain).
- Layer 8 has 18 unresolved statements; they are named in the battery report and counted as unresolved.
- No repository, release or DOI existed when this paper was handed back: publication is the author's
  decision. (The repository was published afterwards on his word; the README records the tag.)

## The deposit, checked from its own unpack

`Paper-CLPG78-deposit.zip` (94 MB, 49 files; the archive's own SHA-256 is reported in the hand-back
message and changes whenever a record is edited, so it is not printed here). Unpacked into an empty
directory, `sha256sum -c SHA256SUMS` reports 48 of 48 hashes OK (the manifest itself is not hashed).
The `lean/` tree from that unpack was built on 2026-12-09 17:57 UTC with Lean 4.25.0 and
Mathlib v4.25.0 at `1ccd71f89c`, after the resolution change documented in `LEAN_REBUILD.md`:
`lake build` 1489 jobs exit 0 (1490 with the check targets), `gate.sh` `PASS (57 declarations,
standard axioms only)` with `SWEEP 107 constants, 0 nonstandard` and 20 axiom-free declarations, and
`tests/tamper.sh` 6 of 6 rejected. The four module sources and `Check.lean` are byte-identical to the
pin (comments included); only the Mathlib resolver differs from the build machine, as documented. The
archive was rebuilt after the last record edit and the hashes re-checked from that final unpack.
