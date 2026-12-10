# LAYER 10 — definition bridges

The tree defines the paper's tables by executable predicates. The bridge module `Segre/Bridge.lean`
(57 lines, 5 declarations) connects each to the mathematical object the paper names, and the earlier
modules connect the paper's arithmetic to its Lean statements.

| paper notion | definition in the tree | bridge | what the bridge establishes |
|---|---|---|---|
| `R_q(x)`, the residues allowed by the Gavrilyuk–Metsch congruence | `R q x = (range (q+1)).filter (allowed q x)` (`CameronLieblerPG48.lean:168`) | `mem_R_iff` (`Bridge.lean:15`) | membership in the list is `allowed` (for an in-range residue) |
| the list is a subset of ℤ/(q+1) | same | `mem_R_lt` (`:20`) | every listed residue is `< q+1` |
| the admissible-parameter table of PG(4,8) | `S8b r` (`:227`) | `S8b_sound` (`:25`) | every listed parameter is either a trivial type of residue `r` or satisfies the congruence for `r` |
| the same for PG(4,7) | `S7mod r` (`:251`) | `S7mod_sound` (`:33`) | same |
| Table 4's second column | `XD q` (`:303`) | `XD_sound` (`:42`) | every listed `x` satisfies `q < x ≤ (q²+1)/2` and has a non-empty residue list |
| the trivial-section rows of Table 1 | `SolidOK` (`:96`) | `triv_*` (8 theorems) | the seven in-solid identities hold for each row, symbolically in q |
| the paper's signed congruence `x(x−1)/2 + n(n−x) ≡ 0 (mod q+1)` | `allowed` (Bool) | — | **not** bridged: `allowed` uses natural-number arithmetic with the padding `(q+1)x`; that it equals the signed expression on `0 ≤ n ≤ q`, `x ≤ q²` is argued by hand in the paper (§6) and checked on the tables. This is the one definition gap of the layer. |

The heuristic name check (`gapcheck`, layer 9) reports 23 notions, 3 with a name-matched bridge and 20
flagged. The 20 are classified by hand: 19 are internal notation (`cw`, `cpl`, `th2q`, `th3q`, the
`X8`/`S8`/`X8mod`/`S8mod`/`X8b`/`S8b`/`X7mod`/`S7mod`/`X9D`/`trivial7`/`trivial8`/`XD` tables, `SolidOK`,
and the §9.3 helpers `lineTypes9` and `marshallPairs9`) which the paper defines in words and, for the
tables, the `*_sound`/`mem_R_iff` lemmas (or their `decide` tables) bridge without a name match; one is
`allowed`, whose identification with the signed congruence is the hand-argued gap above. Nothing is
silently passed.
