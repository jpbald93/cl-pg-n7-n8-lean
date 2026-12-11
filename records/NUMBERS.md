# NUMBERS — PaperCLPG78

Every count in the paper, with the command that produced it. Pin
`db5d6f5674c83b8642b89d773ac1143e8e109c17`, Lean 4.25.0, Mathlib v4.25.0 at `1ccd71f89c`.

| number | value | command (on jack, in `~/clpg78_m`) |
|---|---|---|
| lines, body modules | 421 + 125 + 121 + 61 = 728 | `wc -l Segre/*.lean` |
| lines, with root import | 732 | `wc -l Segre.lean Segre/*.lean` |
| declarations cited | 63 | `bash gate.sh` (the `REQUIRED` list) |
| definitions in the files | 22 | `grep -c '^def ' Segre/*.lean` |
| build jobs | 1 496 (default target, from the deposit's own unpack; 1 489 on the incremental build machine) | `lake build`; `bash gate.sh` |
| constants in `Segre` modules | 117 = 116 declarations and generated lemmas + the proof auxiliary `XD_sound._proof_1_6` | `bash gate.sh` (`SWEEP 117 constants, 0 nonstandard`) |
| axiom-free declarations in the audited list | 23 of 63 (every `decide` theorem except `S8_sub_S8mod`, which uses `propext` and `Quot.sound`) | `Check.lean` output; `gate_last.log` 2026-12-10, from the deposit's unpack |
| tamper mutants | 6 of 6 rejected | `bash tests/tamper.sh` |
| conclusions mutated | 260 generated, 260 rejected, 0 survived | `leancheck` (`lc_audit`) run 2026-12-11 02:2x on the v1.2.3 tree at `db5d6f5`; report `verification/v123/lean/lc_audit/` |
| contradiction probe | 0 contradictory, 24 consistent, 39 without hypotheses | `leancheck` run 2026-12-10 04:1x |
| satisfiability | 42 of 63 certified, 21 unresolved | `leancheck` run 2026-12-10 03:58 |
| PDF pages | 27 | `pdfinfo paper.pdf` (or the build's page count) |
| paper tables | 10 captioned (Tables 1–10) plus 3 uncaptioned | `grep -c '^: ' PAPER.md` (10) |
| independent check: (A, r, size) pairs | 11 816 examined, 11 288 sieved, 528 compared, 528 with the same solution space | `verification/q9_independent_check/run_everything.sh` (logs `compare_sigma9.txt`) |
| independent check: bound certificates | 468 over 22 pairs (x, ν), all valid, identical pattern sets | same (`logs/pi_bounds_indep.txt`) |
| independent check: line–flag certificates | 31 of 31 valid (19 + 12 re-used by Theorem F) | same (`logs/check_flags_indep.txt`) |
| independent check: negative controls | 13 of 13 rejected | same (`logs/controls.txt`) |
| supplement: q = 7 pairs | 2802 | `code/check_certs.py 7 modular ../runs/q7mod` → `VERDICT: all pairs certified` |
| supplement: q = 8 pairs | 3122 | `code/check_certs.py 8 gm+13 ../runs/q8sub_13` |
| sieve removals | 2604 (q=7), 3034 (q=8) | `code/pipeline.py` logs; `logs/check_certs_*.txt` |
| single Farkas refutations | 182 (q=7), 76 (q=8) | same |
| LP-feasible pairs | 14 (q=7), 12 (q=8) | `runs/q7mod`, `runs/q8sub_13` summaries |
| Π_q certificates | 86 in the package; 79 for Proposition 6.6's pairs | `pg3sys/certs/gm_q*_x*.json` counted by `pg3sys/check_gm.py` and by a one-line Python count |
| (x,ν) pairs with a certificate file | 87 | same count (one entry is `null`: q = 7, x = 18, ν = 1) |
| q = 9 open pairs | 8 (r ∈ {0,5}) plus complements | `runs/q9`, paper §9 |
| q = 9 line-flag certificates | 12 rows (two sets A × six pairs) | Table 9, `check_certs.py` |
| q = 9 Marshall certificates | 7 rows (one per complementary pair) | Table 10, `check_certs.py`, `check_marshall.py` |
| independent re-run of Marshall's computation | 1 414 formulas (167 cubes + 1 224 children + 19 cover + 4 planar), all UNSAT, every DRAT proof verified; 42.3 CPU-h | `verification/pg39_recheck/results_all.jsonl`, `PROOFCHECK.md` |
| cross-machine formula hashes | 4 cubes re-run on the other machine, identical SHA-256 | same (`group = cross_check`) |
| q = 9 (x,ν) bound pairs | 22 | `pi_bounds.py`, `check_bounds.py` |
| lines / planes of PG(4,7), PG(4,8) | 140050, 304265 | paper §2; `(q^5-1)(q^4-1)/((q^2-1)(q-1))` |
| θ₂, θ₃, θ₄, ρ for q = 7 | 57, 400, 2801, 2850 | paper §2 |
| θ₂, θ₃, θ₄, ρ for q = 8 | 73, 585, 4681, 4745 | paper §2 |

Notes.

- "63 declarations" in the paper means the 63 names in the gate's `REQUIRED` list, which is every
  theorem the paper cites. The files also define 22 `def`s (`th2q`, `th3q`, `cw`, `cpl`, `SolidOK`,
  `allowed`, `R`, `X8`, `trivial8`, `S8`, `X8mod`, `S8mod`, `X8b`, `S8b`, `X7mod`, `trivial7`,
  `S7mod`, `XD`, `X9D`, `S9`, `lineTypes9`, `marshallPairs9`).
- The 86 certificates are 79 for Proposition 6.6 (12 excluded pairs at q = 7, 20 at q = 8, 14 at
  q = 9, 32 at q = 11, plus (7,18,ν=5)) and 7 for the q = 4 and q = 5 validation (3 + 4). The seven
  certificates of Table 10 are a separate count (Theorem F).
- The pin chain: `7f31cb2` → `23c09dc` (four q = 9 declarations) → `d2c9764` (docstrings) →
  `ab92fad` (the Marshall rows: `S9G_table`, `line_sum_mod3`, `lineTypes9_marshall`,
  `marshallPairs9_table`, `B_bound`, `nine_points`, with `lineTypes9` and `marshallPairs9`) →
  `db5d6f5` (v1.2.3: the four empty-table statements and two weakened bounds restated so that no
  conclusion mutant remains; comments updated). The build,
  gate, sweep, tamper and axiom print were run at `dbdce5` (comments identical to `ab92fad`); the mutation, contradiction, ablation,
  linter and satisfiability layers were run on the same tree (`leancheck` 2026-12-10 04:18: 248 mutants
  / 242 killed / 6 survived, 0 contradictory, 42/63 certified, 21 unresolved).
- The v1.2.3 restatement added 5 lines (two docstring lines and three proof lines): 723 → 728 body
  lines; the paper's earlier 720 was a stale count of the pre-Marshall tree (417 lines for the main
  module, which `wc -l` gives as 420 at `dbdce5` and 421 here).
- The module line count moved from 371 to 417 lines with the six §9.2 declarations and their two definitions (the earlier 674/678 counts belong to the v8 tree).
