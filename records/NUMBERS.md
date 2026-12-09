# NUMBERS — PaperCLPG78

Every count in the paper, with the command that produced it. Pin
`d2c9764c8760f6922532c18be47b742db61f2a5a`, Lean 4.25.0, Mathlib v4.25.0 at `1ccd71f89c`.

| number | value | command (on jack, in `~/clpg78`) |
|---|---|---|
| lines, body modules | 371 + 125 + 121 + 57 = 674 | `wc -l Segre/*.lean` |
| lines, with root import | 678 | `wc -l Segre.lean Segre/*.lean` |
| declarations cited | 57 | `bash gate.sh` (the `REQUIRED` list) |
| definitions in the files | 20 | `grep -c '^def ' Segre/*.lean` |
| build jobs | 1489 (default target) / 1490 (with the check targets), from the deposit's unpack | `lake build`; `bash gate.sh` |
| constants in `Segre` modules | 107 | `bash gate.sh` (`SWEEP 107 constants, 0 nonstandard`) |
| axiom-free declarations in the audited list | 20 of 57 (every `decide` theorem except `S8_sub_S8mod`, which uses `propext` and `Quot.sound`) | `Check.lean` output; `gate_last.log` 2026-12-09 17:57:27Z, from the deposit's unpack |
| tamper mutants | 6 of 6 rejected | `bash tests/tamper.sh` |
| conclusions mutated | 227, 222 killed, 5 survived (classified vacuous or equivalent: four numeral changes on vacuous bounds, one weakened upper bound) | `leancheck` run 2026-12-09 17:22 (57-theorem tree) |
| contradiction probe | 0 contradictory, 22 consistent, 35 without hypotheses | `leancheck` run 2026-12-09 17:22 |
| satisfiability | 38 of 57 certified (21 closed, 13 hypothesis-free binders, 4 with hypotheses), 19 unresolved | `leancheck` run 2026-12-09 17:22 |
| PDF pages | 23 | `pdfinfo paper.pdf` (or the build's page count) |
| paper tables | 9 captioned (Tables 1–9) plus 3 uncaptioned | `grep -c '^: ' PAPER.md` (9) |
| supplement: q = 7 pairs | 2802 | `code/check_certs.py 7 modular ../runs/q7mod` → `VERDICT: all pairs certified` |
| supplement: q = 8 pairs | 3122 | `code/check_certs.py 8 gm+13 ../runs/q8sub_13` |
| sieve removals | 2604 (q=7), 3034 (q=8) | `code/pipeline.py` logs; `logs/check_certs_*.txt` |
| single Farkas refutations | 182 (q=7), 76 (q=8) | same |
| LP-feasible pairs | 14 (q=7), 12 (q=8) | `runs/q7mod`, `runs/q8sub_13` summaries |
| Π_q certificates | 86 in the package; 79 for Proposition 6.6's pairs | `pg3sys/certs/gm_q*_x*.json` counted by `pg3sys/check_gm.py` and by a one-line Python count |
| (x,ν) pairs with a certificate file | 87 | same count (one entry is `null`: q = 7, x = 18, ν = 1) |
| q = 9 open pairs | 8 (r ∈ {0,5}) plus complements | `runs/q9`, paper §9 |
| q = 9 line-flag certificates | 12 rows (two sets A × six pairs) | Table 9, `check_certs.py` |
| q = 9 (x,ν) bound pairs | 22 | `pi_bounds.py`, `check_bounds.py` |
| lines / planes of PG(4,7), PG(4,8) | 140050, 304265 | paper §2; `(q^5-1)(q^4-1)/((q^2-1)(q-1))` |
| θ₂, θ₃, θ₄, ρ for q = 7 | 57, 400, 2801, 2850 | paper §2 |
| θ₂, θ₃, θ₄, ρ for q = 8 | 73, 585, 4681, 4745 | paper §2 |

Notes.

- "57 declarations" in the paper means the 57 names in the gate's `REQUIRED` list, which is every
  theorem the paper cites. The files also define 19 `def`s (`th2q`, `th3q`, `cw`, `cpl`, `SolidOK`,
  `allowed`, `R`, `X8`, `trivial8`, `S8`, `X8mod`, `S8mod`, `X8b`, `S8b`, `X7mod`, `trivial7`,
  `S7mod`, `XD`, `X9D`, `S9`).
- The 86 certificates are 79 for Proposition 6.6 (12 excluded pairs at q = 7, 20 at q = 8, 14 at
  q = 9, 32 at q = 11, plus (7,18,ν=5)) and 7 for the q = 4 and q = 5 validation (3 + 4).
- The pin moved from `7f31cb2` to `23c09dc` when the four q = 9 declarations were added, and to
  `d2c9764` for a docstring-only correction; declarations and proofs are unchanged between the last
  two. The build, gate, sweep, tamper and axiom print were run at `d2c9764`; the mutation,
  contradiction, ablation and satisfiability layers were run on the same four files at the 57-theorem
  tree (`leancheck` 2026-12-09 17:22, 227 mutants / 222 killed / 5 survived, 0 contradictory,
  38/57 certified, 19 unresolved). The earlier 213/208/5 and 35/53 figures belong to the 53-theorem
  tree and are not carried over.
