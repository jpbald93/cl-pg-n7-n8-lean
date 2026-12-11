# VERIFICATION — PaperCLPG78

Paper: *Cameron–Liebler line classes of PG(n,7) and PG(n,8): exact certificates and a Lean 4 arithmetic
core*. Pin
`94389d9ff7d2d5ef417be912606b525229ab1bcd`, Lean 4.25.0, Mathlib v4.25.0 at `1ccd71f89c`.

## The layers

| layer | what it establishes | result | record |
|---|---|---|---|
| 0 | prior-art gate on a frozen claim sheet, before adoption | **REFRAME** — Theorem A is the author's published note; the PG(3,7)/PG(3,8) lists are Gavrilyuk–Matkin's, uncertified | `GATE.md`, `SCOUT.md` |
| 1 | build, forbidden tokens, axiom print of the 63 cited theorems | **PASS (63 declarations, standard axioms only)**; twenty-three of the 63 print no axiom | `lean/gate.sh`, `lean/checks/evidence/gate_last.log` (2026-12-11) |
| 2 | planted-defect tamper suite | **6 of 6 mutants rejected**, tree restored | `lean/tests/tamper.sh` |
| 3 | sweep of every constant in a `Segre` module | **117 constants, 0 non-standard** | `gate.sh` stage 3 |
| 4 | conclusion mutations | **260 of 260 rejected, none survived** (v1.2.3 restatement) | `leancheck` run 2026-12-11; `verification/v123/lean/lc_audit/` |
| 5 | contradiction probe | **0 contradictory**, 24 consistent, 39 without hypotheses | `leancheck` run 2026-12-11 |
| 6 | hypothesis ablation | **43 proof scripts fail after ablation, 0 hypotheses unused, 0 skipped** (ablation shows the scripts use their hypotheses, not that the hypotheses are mathematically necessary) | same |
| 7 | unused-variable linter | **0 warnings in 4 files** | same |
| 8 | satisfiability | **42 of 63 certified, 21 unresolved** — recorded as unresolved, not as passed | same |
| 9 | definition-bridge inventory | 23 notions, 3 name-matched, 20 classified by hand | `LAYER10_BRIDGES.md` |
| 10 | definition bridges | `Segre/Bridge.lean`, 5 declarations; one genuine gap (`allowed` vs the signed congruence), stated | `LAYER10_BRIDGES.md` |
| 11 | name and line anchors | 19 cited anchors (§10): 4 fully qualified, resolved by the checker, and 15 shorthand `:NN` references, each hand-checked on the declaration line; every backticked name exists at the pin; 5 Lean blocks, two of them statements-only excerpts | `check_paper_format.py` output |
| 12 | independent review, nine families | 212 findings from rounds 1–3, all applied, merged, or declined with a reason; the q = 9 round is Astra 47, Opus 22, Neon 12; the §9.3 round (Astra 33, Opus 19, Neon 8) and the v1.2.3 verification round (Astra 35, Opus 22, Neon 5) are recorded in `REVIEW_TRIAGE.md` §§Round 4–5 | `REVIEW_TRIAGE.md`, `reviews/` |
| 13 | blind re-formalisation and comparison | 8 statement pairs: 4 agree, 3 narrower in the tree (the narrowing disclosed); 1 blind statement is itself wrong where the paper is right | `LAYER13_COMPARISON.md`, `reviews/blind_statements.md` |
| 14 | every numbered statement against the declarations cited for it | 27 statement rows: 0 SAME, 12 WEAKER (each narrowed in the paper), 15 with no declaration (geometric, computational, or restatement) | `STATEMENT_SHEET.md` |
| 15 | prior-art claims with locators | 10 claims, each with a locator; no priority claim; Marshall's theorem cited, its computation re-run independently and checked by `cake_lpr` on 2026-12-11 (section below) | `LAYER15_CLAIMS.md` |

## Format gate

`build_house_paper.py PAPER.md --date "11 December 2026" --tree lean --out paper.tex` → 28 pages,
page 1 title page OK (title, subtitle, author block, ORCID, date, abstract; no printed provenance
paragraph). `check_paper_format.py PAPER.md --final --lean-tree lean --pdf paper.pdf` → checked after
the final build; the abstract, section count, references and anchors are reported there.

## Hand check

The author confirmed the hand check of the numbered statements on 2026-12-10 ("I hand checked it"), after his
2026-12-09 confirmation of the §9 build; the v1.2.3 and v1.2.4 changes are verification records and docstrings, not statements: every numbered statement has been checked by hand against its
informal counterpart, the new §9.3 (Lemma 9.2, Theorem F, Table 10) included. The canonical sentence is
in §14 verbatim; §10.1 and `STATEMENT_SHEET.md` are the correspondence it covers. The check itself is
the author's, not this pipeline's.

## Numbers and where they come from

All in `NUMBERS.md`. The build, the axiom print and the constant sweep were re-run on the 63-theorem
tree at `94389d9`, from the deposit's own unpack: `lake build` **1 496 jobs** (the default target; 1 490 on the
incremental build machine), exit 0;
`gate.sh` **PASS (63 declarations, standard axioms only)** with `SWEEP 117 constants, 0 nonstandard`
and **23 of 63** printing no axiom; `tests/tamper.sh` **6 of 6** rejected. The mutation and
contradiction layers come from the `leancheck` run of 2026-12-11 on this tree: **260 mutants / 260
rejected / 0 survived**, 0 contradictory / 24 consistent / 39 hypothesis-free. The ablation (43 needed /
0 unused), linter (0) and satisfiability (42 of 63 certified, 21 unresolved) layers were run on
2026-12-10 on the same declarations: the restatement adds or removes no hypothesis, so those counts are
unchanged.

## What was not done, and is not claimed

- The one part of the supplement's validation suite not re-run here is the author's positive control at
  the size of `Line(H)` for q = 8 (V3): the deposit ships no script for it, only the CP-SAT log of the
  forced (nontrivial) case. Everything else in V1–V8 was re-run; the logs are in
  `verification/v123/reruns/`.
- Marshall's computation is no longer in this list: its 1 414 formulas were re-run on 2026-12-10 and
  2026-12-11, every DRAT proof converted to LRAT and the LRAT checked by the CakeML LPR checker
  `cake_lpr` (section below), and all 1 414 formula hashes reproduced on the second machine. What the
  paper does not machine-check is the hand reduction from a set of type (2,5) to the case list and the
  encoder semantics, so the hypothesis of Theorem F stays a hypothesis.
- Layer 8 has 21 unresolved statements; they are named in the battery report and counted as unresolved.
- Publication of this build is the author's decision; the repository was published at v1.0.0, v1.1.0,
  v1.2.0, v1.2.1, v1.2.2 and v1.2.3 on his word. This build is v1.2.4, published on 11 December 2026.

## Independent check of the q = 9 machinery (v1.2.1)

`supplement/verification/q9_independent_check/` is a second implementation, written from the paper, of Σ_9,
Π_9, the line–flag system of §9.1, the bound display and the rows of Lemma 9.2, with its own certificate
checker; only `dump_theirs.py` imports the supplement's builders, and only to say which rows a stored
multiplier sits on. Re-run here on 10 December 2026 against the supplement shipped with this paper
(`run_everything.sh`, 25 minutes on two cores; logs in its `logs/`):

| check | result |
|---|---|
| (A, r, size) pairs | 11 816 examined, 11 288 sieved, **528 systems compared, 528 with the same solution space** |
| bound display | **468 certificates over the 22 pairs (x, ν) valid**, identical pattern sets and bounds |
| line–flag certificates | **19 distinct certificates, all valid** (12 of them also checked for Theorem F's parameter set, i.e. 31 checks over 19 certificates), 18 701–27 691 rows each, every row located |
| structure | identical to the supplement's up to a scalar, except 351/562 unused g unknowns, the two second-moment base rows written differently, and redundant rows in the independent system |
| negative controls | **13 of 13 rejected** (corrupted, withheld and weakened certificates, withheld Lemma 9.2 row, wrong parameter set) |
| trivial classes | every row holds on the 32 instances of PG(4,q), q = 2–5 |
| real classes | every row and every certified bound holds on the Bruen–Drudge classes (q = 3, 5, 7, x = 5, 13, 25) and on PG(3,9) classes with x = 40, 41, 42 (six of the 22 pairs); the pruning removes no occurring combination |

Not reached: the global rows of the line–flag system (no non-trivial class of PG(4,q) is known; re-derived by
hand) and Marshall's assertion, which stays a hypothesis of Theorem F.

## Independent re-run of Marshall's computation (v1.2.2, verified checker in v1.2.3)

The computational content of Marshall's proof (`pg39-type25`) was re-run on 10 December 2026 on two
machines (jack, 32 cores; the Mac mini, 18 cores) from a second encoding — own geometry and totalizer
encoder, independent of Marshall's code — with kissat 4.0.4. On 11 December 2026 every one of the 1 414
proofs was converted from DRAT to LRAT with `drat-trim -L` and the LRAT file checked with `cake_lpr`, the
CakeML LPR checker built from its released generated assembly (SHA-256 verified):
`verification/v123/lean/lrat/` (`SUMMARY.md`, `lrat_all_1414.jsonl`).

| group | formulas | verified by cake_lpr |
|---|---|---|
| monolithic cube formulas (incl. the 134 of the checking kit) | 167 | **167** |
| split children | 1 224 | **1 224** |
| level-1 and level-2 completeness (`cover1_*`, `cover2_*`) | 19 | **19** |
| planar-enumeration completeness | 4 | **4** |

The seven split parents (`A1_c04, A2_c01, A2_c04, A2_c05, A2_c17, C0_c15, C6_c08`) are closed by their
children and `cover2_*`, as in the source, so all 174 cubes have a refutation re-proved here. No proof of
Marshall's was used and no verdict of his was inherited. Six of the seven split parents were cloud
timeouts in the source's own index. Cost: 15 h CPU solving, 24 h CPU converting to LRAT, 0.9 h CPU
checking. All 1 414 formulas were also rebuilt from the encoder on the second machine and all 1 414 CNF
hashes agree with the first run (`verification/v123/lean/determinism/`). What this does not cover is the
hand reduction and the encoder semantics, which remain the cited note's argument.

## The deposit, checked from its own unpack

`Paper-CLPG78-deposit.zip` (about 130 MB; the archive's own SHA-256 is reported in the hand-back message
and changes whenever a record is edited, so it is not printed here). Unpacked into an empty directory,
`sha256sum -c SHA256SUMS` reports every hash OK (the manifest itself is not hashed). The `lean/` tree from
that unpack is rebuilt with Lean 4.25.0 and Mathlib v4.25.0 at `1ccd71f89c` after the resolution change
documented in `LEAN_REBUILD.md`; the four module sources and `Check.lean` are byte-identical to the pin.
