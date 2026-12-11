# LRAT conversion and cake_lpr verification of the 1 414 proofs

Run 2026-12-11 on jack (gmktec, 32 cores, Linux x86-64) and john (Mac mini, 18 cores, macOS arm64).
For every formula: rebuild the independent CNF and compare its SHA-256 with the hash recorded in the
2026-12-10 drat-trim run; solve with kissat 4.0.4 writing a DRAT proof; convert the DRAT proof to LRAT
with `drat-trim -L`; check the LRAT file with `cake_lpr`.

Checker: `tanyongkiam/cake_lpr`, released `cake_lpr.S` (SHA-256 `d20ceae0…78f7`, equal to the
repository's `cake_lpr.sha256`), assembled with `make` — x86-64 binary `c14ff498…6a54` on jack, ARMv8
binary `cd4c09a6…02fa` on john.

| group | formulas | verified | LRAT size | cake_lpr time | DRAT→LRAT CPU | solving CPU |
|---|---|---|---|---|---|---|
| monolithic cube formulas (incl. the 134 of the checking kit) | 167 | **167** | 35.9 GB | 896 s | 10.5 h | 5.4 h |
| split children | 1 224 | **1 224** | 45.9 GB | 2 143 s | 12.9 h | 8.7 h |
| level-1 and level-2 completeness (`cover1_*`, `cover2_*`) | 19 | **19** | 0.9 GB | 21 s | 0.0 h | 0.0 h |
| planar-enumeration completeness | 4 | **4** | 4.5 GB | 167 s | 0.4 h | 0.5 h |
| **total** | **1 414** | **1 414** | 87.2 GB | 3 227 s | 23.8 h | 14.6 h |

Failures: none. CNF hash mismatches against the 2026-12-10 run: none. Every record in
`lrat_all_1414.jsonl` carries the CNF SHA-256, the LRAT SHA-256, both sizes, the seed, the solver and
conversion times and the checker verdict.
