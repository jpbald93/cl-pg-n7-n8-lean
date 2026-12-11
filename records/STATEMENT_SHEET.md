# STATEMENT SHEET — PaperCLPG78 (layer 14)

Every numbered statement of the paper, against the declaration that carries it, at the pin
`94389d9ff7d2d5ef417be912606b525229ab1bcd` (the tree with the Marshall rows of §9.3).
Relation: **SAME** (the declaration states the
mathematical content the sentence claims), **WEAKER** (the declaration states a strictly smaller claim,
and the paper says which part is missing), **NONE** (no declaration; reason given).

Numbering is the paper's (sections 1–14). Line numbers are the first line of the declaration.

| # | statement | declaration(s) | relation |
|---|---|---|---|
| 1.1 | Theorem A: CL classes of PG(n,7), n ≥ 4, trivial | — | NONE: geometric; uses the small-parameter classification, Metsch's theorem, the modular equality, the geometric reduction (Theorem B) and the exact refutations. |
| 1.1 | Theorem C: CL classes of PG(n,8), n ≥ 4, trivial; Boolean degree-one functions on J₈(n′,k) trivial; CL line classes of AG(n,8) empty, a point-star, its complement, or all lines | — | NONE: geometric; same inputs, with Theorem D(b) in place of the PG(3,8) list. |
| 1.1 | Theorem D(a)–(d): parameter lists for q = 7,8,9,11 (and, for D(a), if x = 18 then every point lies on 1 mod 8 lines) | `theoremD_7` (Farkas.lean:99), `theoremD_8` (:104), `theoremD_9` (:110), `theoremD_11` (:116) | WEAKER: the declarations perform the list subtraction `XD q` minus the parameters refuted by Proposition 6.6; the proposition itself (the 79 certificates) is external. |
| 3.1 | Theorem B(a),(b): the reduction | — | NONE: geometric. |
| 1.1 | Corollary 1.1 (Grassmann graphs, affine) | — | NONE: follows from Theorem A/C and cited results. |
| 9.2 | Theorem E (q = 9, conditional) | `S9F_table` (:370), `sieve9` (:333), `sieve9_of_moment` (:347); `S9E_table` (:359) is an auxiliary table not used in the proof | WEAKER: the residue tables and the mod-91 sieve; the line–flag systems, the bound display of §9.1 and their certificates are not in Lean. |
| 9.3 | Lemma 9.2(a)–(c), the Marshall rows | `line_sum_mod3` (CameronLieblerPG48.lean:389), `lineTypes9_marshall` (:407), `marshallPairs9_table` (:409), `B_bound` (:416), `nine_points` (:419) | WEAKER: the arithmetic of (b) and (c) and the pair list; the geometric construction in (a) and the incidence argument in (c) are stated in the paper, not in Lean. |
| 9.3 | Theorem F (q = 9, on Marshall's theorem) | `S9G_table` (CameronLieblerPG48.lean:379) with the lemma declarations above | WEAKER: the residue table `S9G_table` and the arithmetic of Lemma 9.2; the line–flag systems, the bounds and their certificates are not in Lean. |
| 9.2 | Remark 9.1 (what remains for q = 9) | — | NONE: a discussion of the open pairs and of Marshall's hypothesis. |
| 9.4 | Remark 9.3 (q = 5) | — | NONE: a counting-system solution, checked by the supplement. |
| 2 | Lemma 2.1, counts in a subspace | — | NONE: incidence counts of a subspace. |
| 2 | Lemma 2.2, residue lemma | `residue_lemma` (CameronLieblerPG48.lean:35) | WEAKER: the congruence step only; the existence of r and the integrality of C + qr/(q+1) are not in Lean. |
| 2 | Lemma 2.3, index lemma | `point_lemma` (:52) | WEAKER: the algebra; the range 0 ≤ n_P ≤ q+1 is not in Lean. |
| 3.1 | Lemma 3.1(a), first and second moments | `second_moment_scaled` | WEAKER: a restatement of the Boolean second moment after rescaling; the first-moment counts are geometric and absent. |
| 3.1 | Lemma 3.1(b)–(d), global moments | `global_solid_second` (Moments.lean:42), `global_solid_third` (:50), `global_plane_second` (:62), `global_plane_third` (:70), `global_fourth` (:79) | WEAKER relative to the unconditional Lemma 3.1: the declarations assume the printed tuple hypotheses (U₁ = C²−S₂, T₂ = θ₃S₂+θ₂U₁, P₂ = ρS₂+θ₂U₁) and the paper states the conditionality. |
| 3.1 | Lemma 3.2, local moments | — | NONE: counting in the quotient PG(3,q); three-point collinearity is geometric. |
| 3.1 | Lemma 3.3, inside solids and planes | `insolid_plane_second` (:93), `insolid_point_second` (:99) | WEAKER: the plane second moment, and `insolid_point_second` is a restatement of the (assumed) point second moment; the rest is geometric. |
| 3.1 | Definition 3.4, the system Σ_q | — | NONE: the system is described, not encoded. |
| 3.2 | Lemma 3.5, the sieve | `theta2_dvd` (:62), `sieve7` (:261), `sieve7_of_moment` (:295), `sieve8` (:274), `sieve8_of_moment` (:286) | WEAKER: the arithmetic consequences of an assumed integer scaled moment equation; the geometric bridge is not in Lean. |
| 6 | Lemma 6.1(a), incident degrees | `pg3_incident_degree` (Moments.lean:111) | WEAKER: the final equality only, after substituting the three degree formulas (stated in §6). |
| 6 | Lemma 6.1(b),(c) | — | NONE: the degree sums and the residue condition are geometric. |
| 6 | Lemma 6.2, patterns | — | NONE: geometric counting on a line. |
| 6 | Definition 6.3, patterns | — | NONE. |
| 6 | Definition 6.4, the system Π_q | — | NONE: the system is described, not encoded. |
| 6 | Lemma 6.5, soundness of Π_q | — | NONE: proved row by row in the paper. |
| 6 | Proposition 6.6, 79 certificates | — | NONE: the principle is §4.1 with `farkas_bounds_sound`; the certificates are checked by `check_gm.py`. |
| 2–9 | Tables 1–10 | `triv_r1_x1`–`triv_r0_xq2m1` (Table 1), `X7mod_eq`, `S7mod_table` (Table 2), `XD_table`, `RD_table` (Table 4), `R8_table`, `S8_table`, `S8_empty`, `X8mod_eq`, `S8mod_table`, `S8mod_empty`, `S8_sub_S8mod`, `X8b_eq`, `S8b_table`, `S8b_empty` (Table 5), `S9D_table` (§9), `S9E_table`, `S9F_table` (§9), `S9G_table` (§9.3), `lineTypes9_marshall`, `marshallPairs9_table` (Table 10) | WEAKER: the parameter and trivial-section columns, not the index-range columns, and not Tables 3, 6, 7, 8, 9 and the certificate columns of Table 10. |

## Totals

Of the 24 numbered results (Theorems A–F, Corollary 1.1, Lemmas 2.1–2.3, 3.1–3.3, 3.5, 6.1, 6.2, 6.5,
Lemma 9.2, Definitions 3.4, 6.3, 6.4, Proposition 6.6, Remarks 9.1 and 9.3), **10 are partially covered**
(Theorem D, Theorem E, Theorem F, Lemma 9.2, Lemmas 2.2, 2.3, 3.1, 3.3, 3.5, 6.1) and **14 have no Lean
counterpart** (Theorems A, B, C, Corollary 1.1, Lemmas 2.1, 3.2, 6.2, 6.5, Definitions 3.4, 6.3, 6.4,
Proposition 6.6, Remarks 9.1 and 9.3).

The table has 27 rows because Lemmas 3.1 and 6.1 are split and the tables have their own row:
**0 SAME**, **12 WEAKER** (Theorem D,
Theorem E, Theorem F, Lemma 9.2, Lemmas 2.2, 2.3, 3.1(a), 3.1(b)–(d), 3.3, 3.5, 6.1(a) and Tables 1–10) and
**15 with no declaration** (Theorem A, Theorem C, Theorem B, Corollary 1.1, Remarks 9.1 and 9.3, Lemma 2.1,
Lemma 3.2, Definition 3.4, Lemma 6.1(b),(c), Lemma 6.2, Definition 6.3, Definition 6.4, Lemma 6.5 and
Proposition 6.6).

Helpers not attached to a numbered statement: `th3q_sub_th2q`, `th2q_sub_succ` (second-moment
coefficient identities), the bridge lemmas `mem_R_iff`, `mem_R_lt`, `S8b_sound`, `S7mod_sound`,
`XD_sound`, the definitions `lineTypes9` and `marshallPairs9` behind the §9.3 tables, and
`projectiveLine_card` (a line has q+1 points).
