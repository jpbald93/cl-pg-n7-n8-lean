# NUMBERS — PaperCLPG78

Every count in the paper, with the command that produced it. Pin
`7f31cb206391a486438b058b0efc9b0b82c71913`, Lean 4.25.0, Mathlib v4.25.0 at `1ccd71f89c`.

| number | value | command (on jack, in `~/clpg78`) |
|---|---|---|
| lines, body modules | 323 + 125 + 121 + 57 = 626 | `wc -l Segre/*.lean` |
| lines, with root import | 630 | `wc -l Segre.lean Segre/*.lean` |
| declarations cited | 53 | `bash gate.sh` (the `REQUIRED` list) |
| definitions in the files | 19 | `grep -c '^def ' Segre/*.lean` |
| build jobs | 1489 (default target) / 1490 (with the check targets), from the deposit's unpack | `lake build`; `bash gate.sh` |
| constants in `Segre` modules | 102 | `bash gate.sh` (`SWEEP 102 constants, 0 nonstandard`) |
| axiom-free declarations in the audited list | 18 of 53 (every `decide` theorem except `S8_sub_S8mod`, which uses `propext` and `Quot.sound`) | `Check.lean` output; `gate_last.log` 03:44:54Z |
| tamper mutants | 6 of 6 rejected | `bash tests/tamper.sh` |
| conclusions mutated | 213, 208 killed, 5 survived (classified vacuous or equivalent: four numeral changes on vacuous bounds, one weakened upper bound) | `leancheck` report `clpg78_20261209_022543.md` |
| contradiction probe | 0 contradictory, 21 consistent, 32 without hypotheses | same (022543) |
| satisfiability | 35 of 53 certified (19 closed, 13 hypothesis-free binders, 3 with hypotheses), 18 unresolved | same (022543) |
| PDF pages | 18 | `pdfinfo paper.pdf` (or the build's page count) |
| paper tables | 7 captioned (Tables 1–7) plus 2 uncaptioned (verification, prior art) | `grep -c '^: ' PAPER.md` (7) |
| supplement: q = 7 pairs | 2802 | `code/check_certs.py 7 modular ../runs/q7mod` → `VERDICT: all pairs certified` |
| supplement: q = 8 pairs | 3122 | `code/check_certs.py 8 gm+13 ../runs/q8sub_13` |
| sieve removals | 2604 (q=7), 3034 (q=8) | `code/pipeline.py` logs; `logs/check_certs_*.txt` |
| single Farkas refutations | 182 (q=7), 76 (q=8) | same |
| LP-feasible pairs | 14 (q=7), 12 (q=8) | `runs/q7mod`, `runs/q8sub_13` summaries |
| Π_q certificates | 86 in the package; 79 for Proposition 6.6's pairs | `pg3sys/certs/gm_q*_x*.json` counted by `pg3sys/check_gm.py` and by a one-line Python count |
| (x,ν) pairs with a certificate file | 87 | same count (one entry is `null`: q = 7, x = 18, ν = 1) |
| lines / planes of PG(4,7), PG(4,8) | 140050, 304265 | paper §2; `(q^5-1)(q^4-1)/((q^2-1)(q-1))` |
| θ₂, θ₃, θ₄, ρ for q = 7 | 57, 400, 2801, 2850 | paper §2 |
| θ₂, θ₃, θ₄, ρ for q = 8 | 73, 585, 4681, 4745 | paper §2 |

Notes.

- "53 declarations" in the paper means the 53 names in the gate's `REQUIRED` list, which is every
  theorem the paper cites. The files also define 19 `def`s (`th2q`, `th3q`, `cw`, `cpl`, `SolidOK`,
  `allowed`, `R`, `X8`, `trivial8`, `S8`, `X8mod`, `S8mod`, `X8b`, `S8b`, `X7mod`, `trivial7`,
  `S7mod`, `XD`, `X9D`).
- The 86 certificates are 79 for Proposition 6.6 (12 excluded pairs at q = 7, 20 at q = 8, 14 at
  q = 9, 32 at q = 11, plus (7,18,ν=5)) and 7 for the q = 4 and q = 5 validation (3 + 4).
- The pin moved from `015f9aa` to `7f31cb2` in the second review round to fix stale section numbers in
  docstrings. After comment removal the six Lean files are byte-identical (`records/LEAN_PIN_DIFF.md`),
  so the layers 4–8 battery run at `015f9aa` (`clpg78_20261209_022543`) applies unchanged; the build,
  the axiom print and the sweep were re-run at `7f31cb2` (`lean/checks/evidence/gate_last.log`). The
  earlier 107-constant sweep figure and the 1496-job build figure came from that earlier report and are
  superseded by the numbers above, which are what the shipped tree prints.
