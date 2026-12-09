# LAYER 11 — name and line anchors

## Line anchors

Four `File.lean:NN` anchors appear in the paper; each resolves to the first line of a declaration at the
pin (checked by `check_paper_format.py --lean-tree lean`):

| anchor | declaration |
|---|---|
| `Segre/CameronLieblerPG48.lean:28` | `residue_lemma` |
| `Segre/Moments.lean:42` | `global_solid_second` |
| `Segre/Farkas.lean:21` | `farkas_sound` |
| `Segre/Bridge.lean:15` | `mem_R_iff` |

## Backticked names

Every Lean name in backticks — 53 theorem names, 5 definition names and the four `decide` families — was
checked against the pinned sources. One name was wrong in the reviewed snapshot (`S8b_eq` for `X8b_eq`)
and is corrected; the checker reports no unknown name in the final text.

## Lean blocks

Five ```lean blocks are extracts of the tree and are verbatim (the checker compares them to the source
after trimming): `global_solid_third` (`Segre/Moments.lean`), `farkas_sound` (`Segre/Farkas.lean`),
`theoremD_8` (`Segre/Farkas.lean`), `residue_lemma` (`Segre/CameronLieblerPG48.lean`),
`projectiveLine_card` (`Segre/Moments.lean`).
