# v1.2.4 verification records

Round-5 review (Astra, Opus, Neon; 62 findings, 34 merged entries in `REVIEW_TRIAGE.md` §Round 5) and
the evidence produced for the v1.2.4 rebuild at Lean pin `94389d9ff7d2d5ef417be912606b525229ab1bcd`
(docstrings only; statements and proofs unchanged).

| directory | what it holds |
|---|---|
| `reviews/` | the round-5 prompt and the three raw referee reports |
| `lc_audit/` | `leancheck` run at the pin: 260 conclusion mutants, 260 rejected, 0 survivors; contradiction probe 0 contradictory / 24 consistent / 39 without hypotheses |
| `determinism/` | per-formula CNF hashes from both platforms: `encode_gmktec.jsonl` (Linux/x86-64, rebuilt for this version) and `encode_Joshs-Mac-Mini.local.jsonl` (macOS/arm64); 1 414 of 1 414 tags agree |
| `gate_last.log`, `tamper_last.log` | `gate.sh` PASS at the pin; tamper 6 of 6 rejected |
| `deposit_build/` | the deposit's own unpack built and gated: `lake build` 1 496 jobs, exit 0, `gate.sh` PASS, tamper 6 of 6 (the unpacked `lean/` tree hashes to `44a3c2a8…` over its files) |

The v1.2.3 records (LRAT + `cake_lpr`, the four re-runs, viprchk, Filmus) are unchanged and stay in
`verification/v123/`.
