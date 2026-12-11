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
| `lean/` | the Lean 4 tree at pin `db5d6f5674c83b8642b89d773ac1143e8e109c17` (4 modules, root import, `Check.lean`, `gate.sh`, `tests/tamper.sh`) |
| `lean/checks/` | the generated axiom reports (`AxiomsGate.lean`, `AxiomsSweep.lean`) |
| `records/` | the gate record, statement sheet, verification record, battery, review triage, numbers, layer records, and `LEAN_REBUILD.md` (how to build the tree) |
| `records/reviews/` | review prompts, raw reports and the blind statements |
| `verification/pg39_recheck/` | independent re-run of Marshall's computation (1 414 formulas, all UNSAT with DRAT proofs verified): `PROOFCHECK.md` and `results_all.jsonl` with every formula's SHA-256 |
| `verification/v123/` | the v1.2.3 verification record: the LRAT conversion and `cake_lpr` run over all 1 414 proofs (`lean/lrat/`), the four re-runs (`reruns/`), the cross-machine determinism pass (`lean/determinism/`), with `README.md` as the index and `REPORT.md` the short report |
| `supplement/` | the author's supplement, tenth release (code, logs, certificates, and `verification/q9_independent_check/`, the independent check of the q = 9 machinery) |

## The Lean tree

Lean 4.25.0, Mathlib v4.25.0 at `1ccd71f89c`. The `lakefile.toml` carries a path dependency to the build
machine's Mathlib; `records/LEAN_REBUILD.md` says how to switch it to the git require used for the
rebuild. `bash gate.sh` prints one line on success:
`PASS (63 declarations, standard axioms only)`.

## Publication

The paper was published as `v1.0.0`, `v1.1.0`, `v1.2.0`, `v1.2.1` and `v1.2.2` of
https://github.com/jpbald93/cl-pg-n7-n8-lean on the author's word. This deposit is `v1.2.3`: v1.2.2 plus
the five verification gaps closed in `verification/v123/` — the three blank rows of the §11 table filled;
all 1 414 DRAT proofs converted to LRAT and checked by the CakeML LPR checker `cake_lpr` (1 414 of 1 414);
the supplement's validations re-run, `viprchk` built against the 24 lattice and 5 exact certificates, and
the Filmus tree rebuilt; the Lean pin advanced to `db5d6f5` with the four vacuous bounds made exact
(260 of 260 conclusion mutants rejected); and all 1 414 formula hashes reproduced on the second machine.
The Zenodo record and DOI remain his.

GitHub cannot hold a file above 100 MB, so in the repository (not in this archive)
`Paper-CLPG78-deposit.zip` is carried by the release rather than the tree, and
`supplement/supplement-v10.zip` is split into `supplement-v10.zip.part0` and `.part1`; see
`REPO_LAYOUT.md` there for the reassembly. This archive is the canonical, unsplit deposit.
