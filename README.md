# PaperCLPG78 — deposit

*Cameron–Liebler line classes of PG(n,7) and PG(n,8): exact certificates and a Lean 4 arithmetic
core.* Josh Bald, 9 December 2026.

## What is here

| path | what it is |
|---|---|
| `paper/paper.pdf` | the paper, 23 pages, house format |
| `paper/PAPER.md`, `paper/paper.tex` | the markdown source and its LaTeX transcription |
| `paper/build_house_paper.py`, `paper/check_paper_format.py` | the house-format builder and the format checker |
| `records/SCOUT.md` | the dated prior-art log: archives, queries, hit counts, locators |
| `records/GATE.md` | the signed prior-art gate: claim sheet, per-claim verdicts, decision (REFRAME) |
| `records/STATEMENT_SHEET.md` | every declaration against the numbered statement that cites it (layer 14) |
| `records/VERIFICATION.md` | the fifteen-layer table, format gate, numbers and their commands, what is not claimed |
| `records/NUMBERS.md` | every count in the paper and the command that produced it |
| `records/LAYER10_BRIDGES.md`, `records/LAYER11_ANCHORS.md`, `records/LAYER13_COMPARISON.md`, `records/LAYER15_CLAIMS.md` | the layer records |
| `records/LEAN_BATTERY.md` | layers 1–9 on the pinned tree |
| `records/LEAN_PIN_DIFF.md` | the comment-only move from `015f9aa` to the shipped pin |
| `records/LEAN_REBUILD.md` | how to rebuild the tree, and the rebuild from this unpack |
| `records/REVIEW_TRIAGE.md`, `records/reviews/` | every reviewer report and every finding's disposition |
| `records/blind_statements.md` | the statements given to the blind writer (layer 13) |
| `lean/` | the Lean 4 tree at the pin, with `gate.sh`, `Check.lean`, `tests/tamper.sh` and `checks/` |
| `supplement/supplement-v8.zip` | the author's v8 supplement exactly as received: Python checkers, certificates, logs, the source `paper.tex`, and the q = 9 runs |
| `SHA256SUMS` | every other file in this deposit |

## What it proves

Every Cameron–Liebler line class of PG(n,7) and of PG(n,8) with n ≥ 4 is trivial (Theorem A, the
statement already proved in the author's earlier note; this is a second, certificate-based proof). For
PG(3,q) a non-trivial class has its parameter in a short explicit list for q = 7, 8, 9 and 11
(Theorem D), by a rational Farkas certificate for every excluded value. For q = 9 the v8 material adds
the mod-91 sieve, the eight surviving pairs and the conditional Theorem E: unless PG(3,9) has a class
with parameter 32, or classes realising both 36 and 37, every Cameron–Liebler line class of PG(n,9),
n ≥ 4, is trivial. The Lean 4 tree formalises the arithmetic core: the residue and index steps, the
size sieves (including q = 9), the moment identities, the trivial-section and parameter tables, and the
soundness of a Farkas certificate — 4 modules, 678 lines, 57 theorems (77 declarations), on the three
standard axioms or on none.

## What it does not prove, and does not claim

The prior-art gate returned REFRAME. Theorem A is already proved in the author's Zenodo note
(doi:10.5281/zenodo.24845110), so no priority is claimed over the statement. The PG(3,7) and PG(3,8)
parameter lists are Gavrilyuk–Matkin's, obtained with an uncertified integer program; what this paper
supplies for them is an exact certificate for every excluded value and the observation that linear
programming duality suffices. The geometric statements, the systems Σ_q and Π_q, and the stored
certificates have no Lean counterpart; §1.3 and §10.1 say row by row which numbered result is which.
The reduction of Theorem B and Π_q are derived by hand. Publication in a journal has not happened.

## Verification from scratch

```
sha256sum -c SHA256SUMS
cd lean && lake build && bash gate.sh && bash tests/tamper.sh
```

The AI paragraph carries the canonical hand-check sentence: the author confirmed on 9 December 2026
that he checked the numbered statements by hand, the new §9 included; §10.1 and
`records/STATEMENT_SHEET.md` are the correspondence it covers. The format checker reports 0 failures
and 0 warnings.

Published at <https://github.com/jpbald93/cl-pg-n7-n8-lean>, tag and release `v1.1.0`
(9 December 2026). This repository is the deposit; the release also carries the PDF and
`Paper-CLPG78-deposit.zip`. The `v1.0.0` tag keeps the earlier 18-page build.
