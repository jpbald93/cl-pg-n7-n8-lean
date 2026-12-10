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
| `lean/` | the Lean 4 tree at pin `dbdce5293200405e237ee1fa189d4ccbf3fe834e` (4 modules, root import, `Check.lean`, `gate.sh`, `tests/tamper.sh`) |
| `lean/checks/` | the generated axiom reports (`AxiomsGate.lean`, `AxiomsSweep.lean`) |
| `records/` | the gate record, statement sheet, verification record, battery, review triage, numbers, layer records, and `LEAN_REBUILD.md` (how to build the tree) |
| `records/reviews/` | review prompts, raw reports and the blind statements |
| `supplement/` | the author's v9 supplement (code, logs, certificates) |

## The Lean tree

Lean 4.25.0, Mathlib v4.25.0 at `1ccd71f89c`. The `lakefile.toml` carries a path dependency to the build
machine's Mathlib; `records/LEAN_REBUILD.md` says how to switch it to the git require used for the
rebuild. `bash gate.sh` prints one line on success:
`PASS (63 declarations, standard axioms only)`.

## Publication

The paper was published as `v1.0.0`, `v1.1.0` and `v1.2.0` of
https://github.com/jpbald93/cl-pg-n7-n8-lean on the author's word. This deposit is the v1.2.0 revision
(§9.3, Theorem F, the Marshall rows); the Zenodo record and DOI remain his.

GitHub cannot hold a file above 100 MB, so in the repository (not in this archive)
`Paper-CLPG78-deposit.zip` is carried by the release rather than the tree, and
`supplement/supplement-v9.zip` is split into `supplement-v9.zip.part1` and `.part2`; see
`REPO_LAYOUT.md` there for the reassembly. This archive is the canonical, unsplit deposit.
