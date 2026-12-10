# Rebuilding the Lean tree

The deposited `lean/` directory is the v9 tree at commit
`dbdce5293200405e237ee1fa189d4ccbf3fe834e` (the directory is shipped without `.git`; the pin chain is
in `records/LEAN_PIN_DIFF.md`). It was built with:

```
cd lean
lake build          # 1489 jobs on the default target, 1490 with the check targets, exit 0
lake env lean Check.lean
bash gate.sh        # PASS (63 declarations, standard axioms only); SWEEP 116 constants; 23 axiom-free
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
was made: the archive was unpacked into an empty directory, the resolution change above was applied,
and `lake build` (1489 jobs), `gate.sh` (PASS, 63 declarations, 116 constants swept, 23 axiom-free) and
`tests/tamper.sh` (6 of 6) all passed there on 2026-12-10. The Lean sources are
unchanged by the resolver edit; only `lakefile.toml` and `lake-manifest.json` differ from the build
machine's copy.
