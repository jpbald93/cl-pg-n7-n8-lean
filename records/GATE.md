---
paper: PaperCLPG78
gate_version: 1
claims_frozen_at: 2026-12-09T02:05:00Z
prior_art_started_at: 2026-12-09T01:43:00Z
prior_art_finished_at: 2026-12-09T02:15:00Z
formalization_started_at: 2026-12-09T01:48:00Z
decision: REFRAME
---

# GATE — PaperCLPG78: prior-art gate

Paper: *Cameron–Liebler line classes of PG(n,7) and PG(n,8), n ≥ 4: a certified reduction to integer
programs* (J. Bald, draft v7, 8 December 2026; package `cl-pg-n7-n8-paper-v7.pdf` +
`cl-pg-n7-n8-supplement-v7.zip`, message 16482252).

Evidence log: `SCOUT.md` (20 dated steps). This file is the signed decision.

## Timing disclosure (read this first)

Two trees are involved.

1. **The author's Lean tree** (`supplement/lean/Segre/CameronLieblerPG48.lean`, 323 lines, 31
   declarations) is part of the package of 8 December 2026. It **predates this gate by construction**;
   the gate governs its *adoption*, which is why every adopted declaration has its own row below.
2. **Our extension** (`Segre/Moments.lean`, `Segre/Farkas.lean`, the bridge module) was drafted at
   **01:48–01:50Z**, while the search of `SCOUT.md` was still running (search closed 02:15Z). The gate is
   therefore **post-hoc for the extension's rows** and this is stated rather than hidden. The decision is
   **not** retro-fitted: it is `REFRAME`, the narrowing verdict, not `GO`; and every extension row is
   elementary algebra, a classical theorem (Farkas), or list arithmetic, none of which any source treats
   as a novelty claim. Nothing in the extension was selected because the search came out a particular
   way; the extension was fixed by the paper's own gaps (§12 of the draft).

`formalization_started_at` is therefore **earlier** than `prior_art_finished_at`; `scripts/check_gate.py`
will report `FORMALIZATION_PREDATES_GATE` for this directory. That report is accepted and recorded here;
it is a true statement about the order, not a defect to be repaired by editing timestamps.

## Scope note

The paper's headline statements are geometric (classes of PG(n,q), the reduction, the certificate
computation). **None of Theorem A, B, C or D is stated in Lean**, and no row below claims it. The Lean
tree carries (i) the integrality and sieve arithmetic of Lemmas 2.2, 2.3, 5.1, (ii) the symbolic
verification of Table 2, (iii) the parameter tables of §6, §7, §8, §11, and (iv) our extension: the
algebraic core of Lemmas 3.1, 3.3, 7.1(a), the soundness of a Farkas certificate, the arithmetic step
from Proposition 7.6 to Theorem D, and Mathlib's projective-line count.

## Claim sheet (frozen at `claims_frozen_at`)

Notation: `θ₂ = q²+q+1`, `θ₃ = q³+q²+q+1`, `ρ = (q²+1)θ₂`, everything over `ℚ` unless stated.

### Adopted from the author's tree (rows A1–A9)

| id | Lean name(s) | claim as stated | relies on |
|---|---|---|---|
| A1 | `residue_lemma` | if `(a:ℚ) = q·m/(q+1) + C` and `(b:ℚ) = q·m'/(q+1) + C` with `a b m m' : ℤ`, then `(q+1) ∣ (m−m')` | ℤ/ℚ casts, coprimality of consecutive integers |
| A2 | `point_lemma` | if `n = q·c + ((q+1)j+r)/(q+1)` then `q(q+1)c = (q+1)(n−j) − r` | field algebra |
| A3 | `second_moment_scaled` | `S₂ = (θ₃C−C²)/(θ₃−1) ⟹ θ₂(q(q+1))²S₂ = q·(q+1)C·((q+1)θ₃−(q+1)C)` | field algebra |
| A4 | `theta2_dvd` | `θ₂·s = q·D·((q+1)²(q²+1)−D) ⟹ θ₂ ∣ D(q+1−D)` | coprimality `(θ₂,q)` |
| A5 | `sieve7`, `sieve7_of_moment` | `57 ∣ D(8−D) ⟺ D ≡ 0,8,27,38 (mod 57)`; combined with A4 at q=7 | emod arithmetic, `decide` |
| A6 | `sieve8`, `sieve8_of_moment` | `73 ∣ D(9−D) ⟺ D ≡ 0,9 (mod 73)`; combined with A4 at q=8 | same |
| A7 | `triv_r1_x1`, `triv_r1_x2`, `triv_r1_xq2`, `triv_r1_all`, `triv_r0_x0`, `triv_r0_x1`, `triv_r0_xq2`, `triv_r0_xq2m1` | for every `q`, each of the eight rows of Table 2 satisfies all seven in-solid identities of Lemma 3.3 | `SolidOK` predicate, field algebra |
| A8 | `X7mod_eq`, `S7mod_table`, `X8b_eq`, `S8b_table`, `S8b_empty`, `R8_table`, `S8_table`, `S8_empty`, `X8mod_eq`, `S8mod_table`, `S8mod_empty`, `S8_sub_S8mod` | Tables 3, 4, 6 computed from the Gavrilyuk–Metsch congruence and Metsch's bound (with and without Theorem D(b), with x = 13 admitted) | `allowed`, `R`, `decide` |
| A9 | `XD_table`, `RD_table`, `S9D_table` | Table 5 second column for q = 4,5,7,8,9,11; residues of Table 4 and R₇(18); Remark 11.2 | `R`, `decide` |

### Added by this pipeline (rows E1–E10)

| id | Lean name(s) | claim as stated | relies on |
|---|---|---|---|
| E1 | `th3q_sub_th2q`, `th2q_sub_succ` | `θ₃−θ₂ = q³`, `θ₂−(q+1) = q²` | `ring` |
| E2 | `global_solid_second`, `global_solid_third` | Lemma 3.1(b): from `T₂ = θ₃S₂+θ₂U_l`, `U_l = C²−S₂`, resp. the i=3 tuple decomposition, the printed formulas for `Σ_T x_T²`, `Σ_T x_T³` | `ring` |
| E3 | `global_plane_second`, `global_plane_third` | Lemma 3.1(c), same pattern | `ring` |
| E4 | `global_fourth` | Lemma 3.1(d): `Σ_T x_T⁴ − qΣ_π c(π)⁴ = γS₄+δC+C⁴`, here with `γ = q⁶`, `δ = −q³θ₃` | `ring` |
| E5 | `insolid_plane_second`, `insolid_point_second` | Lemma 3.3 plane second moment and the in-solid Boolean second moment | field algebra |
| E6 | `pg3_incident_degree` | Lemma 7.1(a): `u_P+w_π = x+(q+1)s(P,π)` | `ring` |
| E7 | `projectiveLine_card` | a two-dimensional subspace over `𝔽_q` has `q+1` points | Mathlib `Projectivization.card_of_finrank` |
| E8 | `farkas_sound`, `farkas_bounds_sound` | Section 5.1: a Farkas certificate refutes the system (non-negative variables; and two-sided bounds) | `Finset` sums, order on ℚ |
| E9 | `theoremD_7`, `theoremD_8`, `theoremD_9`, `theoremD_11` | Proposition 7.6's excluded parameters removed from Table 5's second column give exactly Theorem D's lists | `decide` |
| E10 | `allowed_iff_mod` (bridge) | the executable predicate `allowed q x n` is the paper's congruence `x(x−1)/2 + n(n−x) ≡ 0 (mod q+1)` | Nat arithmetic, `Nat.add_mul_mod_self_left` |

### Numbered statements with **no** Lean counterpart (recorded so the sheet is complete)

| statement | why no declaration |
|---|---|
| Theorem A, C; Corollary 1.1 | geometric; need a classification of PG(3,q) line classes and the incidence counts of PG(4,q) |
| Theorem B (a) and (b) | geometric reduction; needs solid sections of a class |
| Lemma 2.1 | counts of lines/points in a subspace of PG(n,q); Mathlib has only the point count of one projective space, not `θ₂` lines through a point |
| Lemma 3.2 (local moments) | counting argument in the quotient plane at a point; the three-point collinear count is geometric |
| Lemma 3.3 (cubic and the four point identities) | the cubic needs the line identity `Σ_{ℓ⊂T}χ³ = Σχ` inside a solid |
| Definition 3.4 (Σ_q), Definition 7.3/7.4 (patterns, Π_q) | definitions of systems of equations over finitely many unknowns; the tables over them are A8/A9, the systems themselves are not encoded |
| Lemma 7.2 (patterns P1–P3), Lemma 7.5 (soundness of Π_q) | geometric counting on a line and its flags |
| Proposition 7.6 | 86 Farkas certificates; E8 formalises the *principle*, the certificates are checked by `pg3sys/check_gm.py` in exact rational arithmetic |
| Table 1 (symbolic in q), Tables 4, 5 (first column), 7, 8, 9 and the computed counts | computations in the supplement, reproduced by its scripts |
| (V1)–(V8) | validation of the code, not mathematical statements |

## Verdicts

| id | verdict | evidence |
|---|---|---|
| P1 Theorem A | `EXISTS-FULL` | author's published note, Zenodo DOI `10.5281/zenodo.24845110` (2026-12-04). **No first-ness for the statement**; the paper's proof is a second, certified one |
| P2 Corollary 1.1 | `EXISTS-FULL` (given P1) | P1 + Filmus [Fil26] Prop. 4.1 / Lemma 4.2 / Cor. 4.3 (formalised, `YuvalFilmus/grassmann-degree-one`) + DIMS21 Thm 1.2 |
| P3 Theorem B | `NONE-FOUND` (statement) / `EXISTS-PARTIAL` (method) | Drudge 1998; Gavrilyuk–Matkin 2018 §3; no PG(4,q) reduction stated |
| P4 Theorem C | `NONE-FOUND` | arXiv 33 CL papers, Zenodo, GitHub, web (§0 #2, #12, #18) |
| P5 Theorem D(a) | `EXISTS-PARTIAL` | Gavrilyuk–Matkin arXiv:1803.10442 §5 gives the *candidate* list `{8,9,10,13,16,17,18,21,24,25}` from an uncertified Gurobi run (16 319 s); Theorem D(a)'s shorter list is this paper's survivors after certification |
| P6 Theorem D(b) | `EXISTS-PARTIAL` | same §5, candidate list from an uncertified Gurobi run (175 442 s); Theorem D(b)'s list is this paper's survivors |
| P7 Theorem D(c) | `NONE-FOUND` | GaMa18 leave PG(3,9) open; nothing found |
| P8 Theorem D(d) | `NONE-FOUND` | nothing found |
| P9, P10 | `NONE-FOUND` | observations |
| A1–A9 | `NONE-FOUND` as stated lemmas | elementary algebra / table arithmetic; no Lean tree searched has them (Mathlib `1ccd71f89c`, PaperLib `d81ba30`, atlas-lean, Filmus tree, AFP, HOL Light, Rocq) |
| E1–E7, E9, E10 | `EXISTS-FULL` as elementary algebra / Mathlib (`Projectivization.card_of_finrank`); the *stated* lemmas are `NONE-FOUND` | §0 #10 |
| E8 | `EXISTS-FULL` as mathematics (Farkas' lemma, LP duality) and `NONE-FOUND` in Lean (`grep farkas Mathlib` empty; no Lean hit anywhere searched) | §0 #20 |

## Decision: **REFRAME**

Reason: two rows are `EXISTS-FULL` at the level of the paper's headline:

1. **Theorem A is already published by the author** (Zenodo, 4 December 2026). The paper must say so
   plainly — it may not present Theorem A as a new theorem. Its contribution is the **second,
   certificate-based proof** that does not use the Gavrilyuk–Matkin list, and the certified exclusions.
2. **Corollary 1.1 is not new**: it follows from Theorem A plus Filmus [Fil26] (whose propagation
   lemmas are formalised) plus DIMS21. It is a corollary, not a result.

Consequences, binding on the paper and on the Lean tree:

- The abstract and §1 must say: *"Theorem A was proved in our note [Bal26b]; here we give an
  independent, certificate-based proof."* No "first proof", no priority over the statement.
- Theorem D(a),(b) must cite Gavrilyuk–Matkin for the **lists** and claim only the **certificates** and
  the LP-duality observation as new. Theorem D(c),(d) may be claimed as new, subject to the §4 gaps.
- Theorem C may be claimed as new (subject to §4) but its dependency on Theorem D(b) and on the cited
  PG(3,q) theorems must be explicit — it already is.
- The Lean tree may **not** be described as proving Theorem A, B, C or D, nor as checking the
  certificates. Its scope is rows A1–A9 and E1–E10.
- Farkas' lemma, the Boolean second moment and the projective-line count are **not** ours; the paper
  cites them (Farkas is textbook; the second moment is the paper's own derivation from the Boolean
  condition).

## Signature

Claim sheet frozen 2026-12-09T02:05Z; search closed 02:15Z; decision `REFRAME` signed 2026-12-09T02:20Z
by Genspark, after the searches of `SCOUT.md` §0. No `.lean` file of the *pinned* tree is adopted before
this line; the two extension drafts of 01:48–01:50Z are disclosed above and are admitted only under the
rows E1–E10.

## Addendum 2026-12-10 — v9 §9.3 adopted

The author's v9 addition (Lemma 9.2, Theorem F, Table 10) was adopted after the same gate check. It does not
change the verdict: Theorem A remains the author's published note, the PG(3,7)/PG(3,8) lists remain
Gavrilyuk–Matkin's, and Theorem F is stated only under Marshall's unrefereed computation (2026), which is
cited and not reproduced. No priority is claimed for any §9.3 statement. The q = 9 material is presented
as a conditional strengthening of Theorem E, exactly as the SCOUT record requires.
