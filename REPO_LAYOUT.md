# Repository layout versus the deposit archive

This repository is the v1.2.0 deposit of *Cameron–Liebler line classes of PG(n,7) and PG(n,8)*,
with one difference forced by GitHub's limit of 100 MB per file. The authoritative archive is
`Paper-CLPG78-deposit.zip`, attached to the release
<https://github.com/jpbald93/cl-pg-n7-n8-lean/releases/tag/v1.2.0> and recorded in
`DEPOSIT_ZIP.sha256`.

Two files of the archive are too large to live in the repository tree:

| in the archive | in this repository |
|---|---|
| `Paper-CLPG78-deposit.zip` (the archive itself, 124 MB) | the release asset only |
| `supplement/supplement-v9.zip` (123 MB) | `supplement/supplement-v9.zip.part0` + `.part1` |

Reassemble the supplement with

```
cd supplement && cat supplement-v9.zip.part0 supplement-v9.zip.part1 > supplement-v9.zip
sha256sum supplement-v9.zip
# 58e3681e9864d894fb754ae73acfbc4fc1bc0fb81b0fd78248524a5e63855df8
```

The reassembled hash is the author's own `supplement-v9.zip` hash, so the split is lossless.

Verify the repository tree with

```
sha256sum -c SHA256SUMS --quiet && echo OK
```

`SHA256SUMS` here lists the repository's own files, with the two supplement parts in place of the
supplement zip; the deposit archive is never listed in a manifest (the archive's own `SHA256SUMS`
covers its unpack, including `supplement/supplement-v9.zip`).
