# LAYER 11 — name and line anchors

## Line anchors

The paper cites 19 anchors in §10. Four are fully qualified and checked by
`check_paper_format.py --lean-tree lean`; the fifteen shorthand `:NN` anchors were checked by hand on the
first line of the declaration at pin `94389d9`.

| anchor | declaration |
|---|---|
| `Segre/CameronLieblerPG48.lean:35` | `residue_lemma` |
| `:52` | `point_lemma` |
| `:62` | `theta2_dvd` |
| `:261` | `sieve7` |
| `:274` | `sieve8` |
| `:304` | `XD` |
| `:333` | `sieve9` |
| `:359` | `S9E_table` |
| `:370` | `S9F_table` |
| `:379` | `S9G_table` |
| `:389` | `line_sum_mod3` |
| `:409` | `marshallPairs9_table` |
| `:416` | `B_bound` |
| `Segre/Moments.lean:42` | `global_solid_second` |
| `:79` | `global_fourth` |
| `:119` | `projectiveLine_card` |
| `Segre/Farkas.lean:21` | `farkas_sound` |
| `:104` | `theoremD_8` |
| `Segre/Bridge.lean:15` | `mem_R_iff` |

## Backticked names

Every Lean name in backticks — 63 theorem names, 22 definition names and the `decide` tables — was
checked against the pinned sources. One name was wrong in an early snapshot (`S8b_eq` for `X8b_eq`) and is
corrected; the checker reports no unknown name in the final text.

## Lean blocks

Five ```lean blocks are extracts of the tree and are verbatim (the checker compares them to the source
after trimming): `global_solid_third` (`Segre/Moments.lean`), `farkas_sound` (`Segre/Farkas.lean`),
`theoremD_8` (`Segre/Farkas.lean`), `residue_lemma` (`Segre/CameronLieblerPG48.lean`),
`projectiveLine_card` (`Segre/Moments.lean`).
