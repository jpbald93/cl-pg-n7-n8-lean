# PaperCLPG78 deposit

*Cameron–Liebler line classes of PG(n,7) and PG(n,8): exact certificates and a Lean 4 arithmetic core*
— Josh Bald, December 2026.

This deposit is self-verifying: every file except `SHA256SUMS` is listed there, and
`sha256sum -c SHA256SUMS` from a fresh unpack reports every hash OK.

## What is here

| path | contents |
|---|---|
| `paper/PAPER.md`, `paper/paper.tex`, `paper/paper.pdf` | the paper, its LaTeX source and the built PDF |
| `paper/build_house_paper.py`, `paper/check_paper_format.py` | the house-format builder and the format checker |
| `lean/` | the Lean 4 tree at pin `94389d9ff7d2d5ef417be912606b525229ab1bcd` (4 modules, root import, `Check.lean`, `gate.sh`, `tests/tamper.sh`) |
| `lean/checks/` | the generated axiom reports (`AxiomsGate.lean`, `AxiomsSweep.lean`) |
| `records/` | the gate record, statement sheet, verification record, battery, review triage, numbers, layer records, and `LEAN_REBUILD.md` (how to build the tree) |
| `records/reviews/` | review prompts, raw reports and the blind statements |
| `verification/pg39_recheck/` | independent re-run of Marshall's computation (1 414 formulas, all UNSAT): `PROOFCHECK.md` and `results_all.jsonl` with every formula's SHA-256 |
| `verification/v123/` | the v1.2.3 records: the LRAT conversion and `cake_lpr` checking of all 1 414 proofs (`lrat/`), the four re-runs (`reruns/`), the Lean restatement and mutation run (`lean/`), and the cross-machine hash comparison (`determinism/`), with `README.md` as the index |
| `verification/v124/` | the v1.2.4 records: the round-5 review (prompt and three raw reports), the mutation and contradiction run at the new pin (`lc_audit/`), the per-formula hashes from both platforms (`determinism/`), `gate_last.log`, `tamper_last.log` and the change report |
| `supplement/` | the author's supplement, tenth release (code, logs, certificates, and `verification/q9_independent_check/`, the independent check of the q = 9 machinery) |

## The Lean tree

Lean 4.25.0, Mathlib v4.25.0 at `1ccd71f89c`. The `lakefile.toml` carries a path dependency to the build
machine's Mathlib; `records/LEAN_REBUILD.md` says how to switch it to the git require used for the
rebuild. `bash gate.sh` prints one line on success:
`PASS (63 declarations, standard axioms only)`.

## Publication

The paper was published as `v1.0.0`, `v1.1.0`, `v1.2.0`, `v1.2.1`, `v1.2.2`, `v1.2.3` and `v1.2.4` of
https://github.com/jpbald93/cl-pg-n7-n8-lean on the author's word. This deposit is `v1.2.4`: v1.2.3 plus
the round-5 independent review, with its applied corrections — two Lean docstrings, the layer-14 tally, the
`NUMBERS` record, the §11 re-run/carried split, the VIPR and line–flag counts, the disjoint
167 + 1 224 + 19 + 4 count, several scope and attribution sentences, and a genuinely total cross-machine
hash comparison (all 1 414 formulas hashed on both platforms) — recorded in `verification/v124/` and
`records/REVIEW_TRIAGE.md` §Round 5. Statements and proofs are unchanged. The Zenodo upload remains the
author's.

GitHub cannot hold a file above 100 MB, so in the repository (not in this archive)
`Paper-CLPG78-deposit.zip` is carried by the release rather than the tree, and
`supplement/supplement-v10.zip` is split into `supplement-v10.zip.part0` and `.part1`; see
`REPO_LAYOUT.md` there for the reassembly. This archive is the canonical, unsplit deposit.
