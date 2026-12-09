# Rebuilding the Lean tree

The deposited `lean/` directory is the tree at commit
`7f31cb206391a486438b058b0efc9b0b82c71913` (the directory is shipped without `.git`; the change from
`015f9aa` is comments only, `records/LEAN_PIN_DIFF.md`). It was built with:

```
cd lean
lake build          # 1489 jobs, exit 0
lake env lean Check.lean
bash gate.sh        # PASS (53 declarations, standard axioms only); SWEEP 102 constants
bash tests/tamper.sh   # 6 of 6 rejected
```

Lean 4.25.0, Mathlib v4.25.0 at commit `1ccd71f89c`.

`lakefile.toml` names Mathlib by the local path used on the build machine
(`/home/jackagent/snevily_final/.lake/packages/mathlib`), because that is how the build was run
(no `lake exe cache get`, no `lake update`). To rebuild elsewhere, replace the `[[require]]`
block with

```
[[require]]
name = "mathlib"
git = "https://github.com/leanprover-community/mathlib4.git"
rev = "v4.25.0"
```

delete `lake-manifest.json`, and run `lake exe cache get && lake build`. The sources are unchanged by
that edit; it only changes how Mathlib is resolved. That is how the rebuild reported in `VERIFICATION.md`
was made: the archive was unpacked into an empty directory, the three-line resolution change above was
applied, and `lake build` (1489 jobs), `gate.sh` (PASS, 102 constants swept, 18 axiom-free) and
`tests/tamper.sh` (6 of 6) all passed there on 2026-12-09 03:59–04:01 UTC.
