# v1.2.3 verification records — the five gaps closed

This directory holds the runs behind every number added to the paper for v1.2.3. Commands were run on
jack (32 cores, Ubuntu, Linux x86-64) and john (the Mac mini, 18 cores, macOS arm64) on 2026-12-11, and on
the workspace host where noted. Nothing here is a plan: each file is the output of a run that finished.

## 1. Verification-table rows (layers 13, 14, 15)

Filled in the paper from the records that already existed: `records/LAYER13_COMPARISON.md` (8 statement
pairs: 4 agree, 3 narrower, 1 blind statement wrong), `records/STATEMENT_SHEET.md` (27 rows: 0 identical,
12 weaker, 15 with no declaration), `records/LAYER15_CLAIMS.md` (10 prior-art claims with locators). No
new run.

## 2. LRAT conversion and the CakeML LPR checker

See `lrat/`. Every one of the 1 414 formulas of the (2,5) re-run was solved again with kissat 4.0.4
(DRAT), the DRAT proof converted to LRAT with `drat-trim -L`, and the LRAT file checked with `cake_lpr`,
the CakeML LPR checker.

* checker: `tanyongkiam/cake_lpr`, the released `cake_lpr.S`, its SHA-256 `d20ceae0…78f7` equal to the
  one in the repository's `cake_lpr.sha256`; built with `make` (x86-64 on jack, ARMv8 on john);
  binaries `c14ff498…6c8a54` (jack) and `cd4c09a6…5802fa` (john);
* driver: `code/run_lrat.py` in the checking kit, one record per formula: CNF SHA-256, DRAT bytes, LRAT
  bytes and SHA-256, solver, conversion and checking times, verdict;
* the CNF hash of every formula was compared with the hash recorded in the 2026-12-10 drat-trim run, so
  the formula checked is the same one;
* per-group counts in `lrat/SUMMARY.md`.

## 3. The four "not re-run" items

See `reruns/` (logs) — the bodies below are the sentences the paper carries.

* **Supplement V1–V8.** Re-run on the author's package (the deposit's `supplement-v10.zip` unpacked on
  jack) with the shipped scripts: `validate_system.py` (all rows of Σ_q hold on the eight trivial classes
  of PG(4,2) and PG(4,3), `ALL OK`), `verify_identities.py` (identities on 3 random weightings each),
  `validate_flags.py` (line–flag system on the same classes, `ALL OK`), `check_certs.py 3 gm` and
  `check_certs.py 8 gm+13`… see the individual logs: q = 3, q = 4, q = 7 modular (2 802 pairs), q = 8
  gm+13 (3 122 pairs) all end `VERDICT: all pairs certified`; negative controls for the four certificate
  types all reject (`negative_controls*.txt`). The one item **not** re-run is V3, the author's positive
  control at the size of `Line(H)` for q = 8: the deposit ships no script for it (only the CP-SAT log of
  the forced/nontrivial case at that size), which is recorded in the paper.
* **viprchk and the 24 lattice certificates.** `viprchk` built from `scipopt/vipr` at commit
  `35f6fbf6…f10c` (g++ 15.2, GMP 6.3); `scripts/lat_check.sh` re-checked all 24 certificates in
  `runs/lat` (12 `*.bb5.vipr`, 12 `*.obbt.vipr`): every SHA-256 OK, every one `Successfully verified`,
  and `compare_lat.py` / `check_obbt.py` re-derive their problems from the systems in exact rational
  arithmetic. Log `reruns/lat_check.txt`.
* **CSDP/SCIP exact certificates.** `scripts/exact_check.sh` re-checked the five exact certificates in
  `runs/exact/certificates` (SCIP/SoPlex in exact mode): SHA-256 OK, `viprchk` `Successfully verified`,
  and `compare_cert.py` re-derived every constraint in exact rational arithmetic against
  `system.build`. Log `reruns/exact_check.txt`.
* **Filmus Lean tree.** `YuvalFilmus/grassmann-degree-one` at `39e1cad5…eb42` rebuilt, not read: Lean
  4.27.0, Mathlib v4.27.0 from the cache, `lake build` 3 195 jobs, exit 0. Log `reruns/filmus_build.log`.

## 4. The Lean restatement

See `lean/`. Pin `db5d6f5674c83b8642b89d773ac1143e8e109c17`: the four empty-table statements are now
characterisations over `List.range 9`, `XD_sound` states its bound is the ceiling of q²/2, i.e. the floor of (q²+1)/2, and
`nine_points` states `9·820 + 1 = 7381` with the strict inequality. Gate `PASS (63 declarations, standard
axioms only)`, sweep 117 constants 0 non-standard, 23 axiom-free of 63, tamper 6/6, conclusion mutations
260 generated and 260 rejected (`lc_audit/summary.md`), contradiction probe 0/24/39.

## 5. Total cross-machine determinism

See `determinism/`. All 1 414 formulas were rebuilt from the encoder on john (macOS arm64) and each
CNF SHA-256 compared with the hash recorded in the run of 2026-12-10 (Linux x86-64 and macOS arm64):
1 414 of 1 414 equal.
