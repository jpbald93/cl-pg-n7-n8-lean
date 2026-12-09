# STATEMENT SHEET — PaperCLPG78 (layer 14)

Every numbered statement of the paper, against the declaration that carries it, at the pin
`7f31cb206391a486438b058b0efc9b0b82c71913` (the re-pinned tree after the docstring corrections;
the declarations' statements and proofs are unchanged). Relation: **SAME** (the declaration states the
mathematical content the sentence claims), **WEAKER** (the declaration states a strictly smaller claim,
and the paper says which part is missing), **NONE** (no declaration; reason given).

Numbering is the paper's (sections 1–13). Line numbers are the first line of the declaration.

| # | statement | declaration(s) | relation |
|---|---|---|---|
| 1.1 | Theorem A: CL classes of PG(n,7), n ≥ 4, trivial | — | NONE: geometric; uses the small-parameter classification, Metsch's theorem, the modular equality, the geometric reduction (Theorem B) and the exact refutations. |
| 1.1 | Theorem C: CL classes of PG(n,8), n ≥ 4, trivial | — | NONE: geometric; same inputs, with Theorem D(b) in place of the PG(3,8) list. |
| 1.1 | Theorem D(a)–(d): parameter lists for q = 7,8,9,11 | `theoremD_7` (Farkas.lean:99), `theoremD_8` (:104), `theoremD_9` (:110), `theoremD_11` (:116) | WEAKER: the declarations perform the list subtraction `XD q` minus the parameters refuted by Proposition 6.6; the proposition itself (the 79 certificates) is external. |
| 3.1 | Theorem B(a),(b): the reduction | — | NONE: geometric. |
| 1.1 | Corollary 1.1 (Grassmann graphs, affine) | — | NONE: follows from Theorem A/C and cited results. |
| 2 | Lemma 2.1, counts in a subspace | — | NONE: incidence counts of a subspace. |
| 2 | Lemma 2.2, residue lemma | `residue_lemma` (CameronLieblerPG48.lean:28) | WEAKER: the congruence step only; the existence of r and the integrality of C + qr/(q+1) are not in Lean. |
| 2 | Lemma 2.3, index lemma | `point_lemma` (:45) | WEAKER: the algebra; the range 0 ≤ n_P ≤ q+1 is not in Lean. |
| 3.1 | Lemma 3.1(a), first moments | — | NONE: the first-moment counts are geometric. |
| 3.1 | Lemma 3.1(b)–(d), global moments | `global_solid_second` (Moments.lean:42), `global_solid_third` (:50), `global_plane_second` (:62), `global_plane_third` (:70), `global_fourth` (:79) | SAME relative to the printed tuple hypotheses (U₁ = C²−S₂, T₂ = θ₃S₂+θ₂U₁, P₂ = ρS₂+θ₂U₁); the paper states the conditionality. |
| 3.1 | Lemma 3.2, local moments | — | NONE: counting in the quotient PG(3,q); three-point collinearity is geometric. |
| 3.1 | Lemma 3.3, inside solids and planes | `insolid_plane_second` (:93), `insolid_point_second` (:99) | WEAKER: the plane second moment and a rescaled point second moment; the rest is geometric. |
| 3.1 | Definition 3.4, the system Σ_q | — | NONE: the system is described, not encoded. |
| 3.2 | Lemma 3.5, the sieve | `theta2_dvd` (:55), `sieve7` (:253), `sieve7_of_moment` (:287), `sieve8` (:266), `sieve8_of_moment` (:278) | WEAKER: the arithmetic consequences of an assumed integer scaled moment equation; the geometric bridge is not in Lean. |
| 6 | Lemma 6.1(a), incident degrees | `pg3_incident_degree` (Moments.lean:111) | WEAKER: the final equality only, after substituting the three degree formulas (stated in §6). |
| 6 | Lemma 6.1(b),(c) | — | NONE: the degree sums and the residue condition are geometric. |
| 6 | Lemma 6.2, patterns | — | NONE: geometric counting on a line. |
| 6 | Definition 6.3, patterns | — | NONE. |
| 6 | Definition 6.4, the system Π_q | — | NONE: the system is described, not encoded. |
| 6 | Lemma 6.5, soundness of Π_q | — | NONE: proved row by row in the paper. |
| 6 | Proposition 6.6, 79 certificates | — | NONE: the principle is Lemma 4.1's row; the certificates are checked by `check_gm.py`. |
| 2–8 | Tables 1–7 | `triv_r1_x1`–`triv_r0_xq2m1` (Table 1), `X7mod_eq`, `S7mod_table` (Table 2), `XD_table`, `RD_table` (Table 4), `R8_table`, `S8_table`, `S8_empty`, `X8mod_eq`, `S8mod_table`, `S8mod_empty`, `S8_sub_S8mod`, `X8b_eq`, `S8b_table`, `S8b_empty` (Table 5), `S9D_table` (Remark 8.1) | WEAKER: the parameter and trivial-section columns, not the index-range columns, and not Tables 3, 6 and 7. |

## Totals

Of the 19 numbered results (Theorems A–D, Corollary 1.1, Lemmas 2.1–2.3, 3.1–3.3, 3.5, 6.1, 6.2, 6.5,
Definitions 3.4, 6.3, 6.4, Proposition 6.6):

- **1 SAME**: Lemma 3.1(b)–(d), relative to the printed tuple hypotheses;
- **7 WEAKER**: Theorem D, Lemmas 2.2, 2.3, 3.1, 3.3, 3.5, 6.1;
- **12 NONE**: Theorems A, B, C, Corollary 1.1, Lemmas 2.1, 3.2, 6.2, 6.5, Definitions 3.4, 6.3, 6.4,
  Proposition 6.6.

Helpers not attached to a numbered statement: `th3q_sub_th2q`, `th2q_sub_succ` (second-moment
coefficient identities), the bridge lemmas `mem_R_iff`, `mem_R_lt`, `S8b_sound`, `S7mod_sound`,
`XD_sound`, and `projectiveLine_card` (a line has q+1 points).
