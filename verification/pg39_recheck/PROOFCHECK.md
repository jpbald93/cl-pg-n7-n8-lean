# Independent re-run of Marshall's PG(3,9) computation — 2026-12-10

Re-run of the computational part of Lee Marshall's certified proof that PG(3,9) has no set of
type (2,5) (note `10.5281/zenodo.24903085`, certificates `10.5281/zenodo.24259948`), on jack
(`gmktec`, 32 cores) and john (`Joshs-Mac-Mini.local`, 18 cores), 2026-12-10 from 19:59Z,
roughly two hours of wall clock. Input kit: `pg39-proofcheck-kit-v2.zip` (Josh, message
17380966) — its own geometry (`code/pg9.py`) and CNF encoder (`code/encode.py`), which are
independent of Marshall's code.

**What "independent" covers here.** We build our own CNF for every cube, child, cover and planar
completeness instance from the case data (his planar class representatives, cube sections and
split children — the same data any re-run needs), solve it with kissat 4.0.4, and check the DRAT
proof with drat-trim. None of Marshall's LRAT files is used, and no verdict is inherited from his
cloud or local runs. Not machine-checked, as in his paper: the hand reduction (that the CNF is
UNSAT exactly when no set of the given type exists) and the encoder semantics; those are the
`ENCODER-SEMANTICS.md` argument, checked by reading, plus our earlier replay of his planar
validity/count/automorphism checks.

## Coverage

| group | instances | result |
|---|---|---|
| kit cubes (`lists/all.json`, 134 = 89 mac + 45 gmk) | 134 | 134 UNSAT, drat-trim `s VERIFIED` |
| remaining monolithic cubes (kit's 40 minus 7 split parents) | 33 | 33 UNSAT, `s VERIFIED` |
| split children (all 1,224, incl. the 140 of `C1_c04`) | 1,224 | 1,224 UNSAT, `s VERIFIED` |
| level-1 completeness (`cover1_*`, 10) | 10 | 10 UNSAT, `s VERIFIED` |
| level-2 completeness (`cover2_*`, 9) | 9 | 9 UNSAT, `s VERIFIED` |
| planar enumeration completeness (`planar_complete_*`) | 4 | 4 UNSAT, `s VERIFIED` |

The seven split parents `A1_c04, A2_c01, A2_c04, A2_c05, A2_c17, C0_c15, C6_c08` are not run
directly; they are closed exactly as in the source chain, by their children plus `cover2_*`
(all children and covers above). `C1_c04` and `C2_c00` were in the kit and passed directly as
well. So all 174 level-1 cubes have a refutation verified here: **167 direct + 7 through their
split and cover**. Six of the seven were recorded as direct cloud timeouts in the source
`PROOF-INDEX.tsv`; nothing now rests on a cloud verdict.

## Cost

| group | solve CPU | check CPU | largest |
|---|---|---|---|
| 134 kit cubes | 2.98 h | 6.58 h | 160.5 s solve (`A2_c12`), 404.3 s check (`C3_c12`) |
| 33 cubes | 2.53 h | 3.77 h | 561.4 s solve (`A1_c02`), 702.8 s check (`A1_c07`) |
| 1,224 children | 10.80 h | 14.52 h | 80.5 s solve, 168.0 s check |
| 19 covers | 0.05 h | 0.04 h | 12.3 s |
| 4 planar | 0.52 h | 0.47 h | 1,255.4 s solve / 1,252.9 s check (`planar_complete_k35_R0`) |
| **total** | **16.87 h** | **25.39 h** | |

Wall clock: about 2 h; jack ran 20 workers, john 17 (macOS). Every CNF and every proof was
deleted after its check; the records carry each CNF's SHA-256.

## Cross-machine consistency

Four cubes were re-done on the other machine (`C0_c00`, `C4_c03` on jack; `A2_c03`, `C3_c04` on
john): identical CNF SHA-256 on Linux/x86-64 and macOS/arm64, identical UNSAT verdict,
drat-trim `s VERIFIED` each time (`group = cross_check` in `results_all.jsonl`).

## Toolchain note

The kit's `drat-trim` build fails on Ubuntu 25.10 / gcc 15 (`getc_unlocked` implicit
declaration under `-std=c99`); built with `-D_GNU_SOURCE`. No other deviation from the kit.

## Files

- `proofcheck/results_all.jsonl` — 1,418 records: `kit` 134, `cubes_children` 1,257,
  `covers` 23, `cross_check` 4. Fields as the kit writes them (`tag` or `cnf`, `cnf_sha256`,
  `result`, `kissat_s`, `drat_bytes`, `drat_trim`, `drat_trim_s`, `host`, `platform`), plus
  `group`. SHA-256 in `proofcheck/SHA256SUMS`.
- Source kit at `~/pg39-proofcheck-kit-v2` on jack and john; logs `work2/worker_*.log`,
  `covers/work/w*.log`, and the kit's `DONE` lines in `work2.log`.

## Verdict

Every one of the 1,414 formulas is UNSATISFIABLE and its DRAT proof verified by drat-trim.
Together with the seven split parents closed by their checked children and covers, this
re-proves the computational content of Marshall's theorem — the 174 cubes, the 1,224 children,
the 19 completeness certificates and the 4 planar completeness certificates — on our own
encodings and solvers, with no step inherited from his run. What remains hand-level is the
geometric reduction and the encoder semantics, as in the source.
