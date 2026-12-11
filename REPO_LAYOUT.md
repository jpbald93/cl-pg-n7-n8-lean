# Repository layout versus the deposit archive

This repository is the v1.2.4 deposit of *Cameron–Liebler line classes of PG(n,7) and PG(n,8)*,
with one difference forced by GitHub's limit of 100 MB per file. The authoritative archive is
`Paper-CLPG78-deposit.zip`, attached to the release
<https://github.com/jpbald93/cl-pg-n7-n8-lean/releases/tag/v1.2.4> and recorded in
`DEPOSIT_ZIP.sha256`.

Two files of the archive are too large to live in the repository tree:

| in the archive | in this repository |
|---|---|
| `Paper-CLPG78-deposit.zip` (the archive itself, 131 MB) | the release asset only |
| `supplement/supplement-v10.zip` (130 MB) | `supplement/supplement-v10.zip.part0` + `.part1` |

Reassemble the supplement with

```
cd supplement && cat supplement-v10.zip.part0 supplement-v10.zip.part1 > supplement-v10.zip
sha256sum supplement-v10.zip
# eb6f2aff98f75d32f3d5992fd23e255f49f4025e46a0f2ce16802e4515f5564a
```

The reassembled hash is the `supplement-v10.zip` hash of the deposit, so the split is lossless.

Verify the repository tree with

```
sha256sum -c SHA256SUMS --quiet && echo OK
```

`SHA256SUMS` here lists the repository's own files, with the two supplement parts in place of the
supplement zip; the deposit archive is never listed in a manifest (the archive's own `SHA256SUMS`
covers its unpack, including `supplement/supplement-v10.zip`).
