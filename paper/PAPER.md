# Cameron–Liebler line classes of PG(n,7) and PG(n,8): exact certificates and a Lean 4 arithmetic core

*Final version, 2026-12-09. The prior-art gate returned REFRAME: Theorem A is the author's published
note and the PG(3,7) and PG(3,8) parameter lists are Gavrilyuk–Matkin's. Numbers from the pinned commit
`7f31cb206391a486438b058b0efc9b0b82c71913`; layers 1–15 in the deposit.*

## Abstract

A Cameron–Liebler line class of the projective space PG(n,q) is a set of lines whose characteristic
vector lies in the row space of the point–line incidence matrix; equivalently it is a Boolean
degree-one function on the Grassmann graph. For n ≥ 4 only the trivial examples are believed to exist.
We prove that every Cameron–Liebler line class of PG(n,7) and of PG(n,8) with n ≥ 4 is trivial. About
PG(3,q) the proof uses published theorems only — the classification of classes with parameter at most
two, Metsch's non-existence theorem for 2 < x ≤ q, and the modular equality of Gavrilyuk and Metsch —
together with an exact computation: for q = 7, 8, 9 and 11 we show that a non-trivial class of
PG(3,q) has its parameter in an explicit short list, by exhibiting a rational Farkas certificate for
each excluded value. The PG(3,7) and PG(3,8) lists confirm, with exactly checkable certificates, the
exclusions that Gavrilyuk and Matkin obtained with an uncertified integer program; the PG(3,9) and
PG(3,11) lists were not found in the literature searched (§11). The reduction from PG(4,q) to a
finite set of integer feasibility problems, and the two systems it produces, are derived by hand and
are not themselves certified; every claimed infeasibility is certified and checked in exact rational
arithmetic, and no floating-point result enters a proof. The arithmetic core — the residue and index steps, the size
sieve, the moment identities, the trivial-section tables, the parameter tables and the soundness of a
Farkas certificate — is formalised in Lean 4 with Mathlib: 4 modules, 630 lines, 53 theorems (72 declarations), all on the three standard axioms or on none. Theorem A itself was proved in the author's earlier note (Bald 2026); the proof
here is independent of the parameter list that note used, and no priority over the statement is claimed.

## 1. Introduction

### 1.1 The theorem

Let q be a prime power and n ≥ 3. A set L of lines of PG(n,q) is a *Cameron–Liebler line class* if its
characteristic vector lies in the row space, over the reals, of the point–line incidence matrix. For
n = 3 these are the classes of Cameron and Liebler (1982) and of Penttila (1991); for general n they were
introduced by Drudge (1998). They are exactly the Boolean degree-one functions on the Grassmann graph
J_q(n+1,2) (Filmus and Ihringer 2019). The *trivial* classes are the empty set, a point-star, the set of
lines of a hyperplane, the union of the two with the point off the hyperplane, and their complements.

In PG(3,q) non-trivial classes exist for many q: Bruen and Drudge (1999) and Feng, Momihara, Rodgers,
Xiang and Zou (2021) give the parameters 25 and 27 in PG(3,7) and PG(3,8), and Feng, Momihara and Xiang
(2015) the family (q²−1)/2. For n ≥ 4 none is known, and it is conjectured that there are none; the
conjecture is known for q ≤ 5 (Drudge 1998; Gavrilyuk and Mogilnykh 2014; Matkin 2018; Filmus and
Ihringer 2019), and for n large compared with q (Ihringer 2023, with a non-explicit bound; a
self-contained account with a formalisation is Filmus 2026; survey: Ihringer 2024). Explicit small-dimensional results need,
for the given q, enough information about the classes of PG(3,q), and this is where the difficulty lies:
PG(3,7) and PG(3,8) have non-trivial classes, with parameters 25 and 27 respectively, and neither is
classified.

The main statements are the following.

**Theorem A.** Let n ≥ 4. Every Cameron–Liebler line class of PG(n,7) is trivial.

**Theorem C.** Let n ≥ 4. Every Cameron–Liebler line class of PG(n,8) is trivial. Every Boolean
degree-one function on J₈(n′,k) with n′ ≥ 5 and 2 ≤ k ≤ n′−2 is trivial, and a Cameron–Liebler line
class of AG(n,8) is empty, the set of lines through a point, its complement, or the set of all lines.

**Theorem D.** Let L be a Cameron–Liebler line class of PG(3,q) with parameter x, 2 < x < q²−1.

* **(a)** If q = 7, then x or 50−x lies in {18, 21, 24, 25}; if x = 18, every point lies on 1 mod 8 lines of L.
* **(b)** If q = 8, then x or 65−x lies in {22, 25, 27, 28, 29, 31}.
* **(c)** If q = 9, then x or 82−x lies in {26, 30, 32, 36, 37, 40, 41}.
* **(d)** If q = 11, then x or 122−x lies in {37, 40, 41, 42, 45, 48, 49, 50, 53, 56, 57, 58, 61}.

**Corollary 1.1.** Let n ≥ 5 and 2 ≤ k ≤ n−2. Every Boolean degree-one function on J₇(n,k) is trivial,
and every Cameron–Liebler set of (k−1)-spaces in PG(n−1,7) is trivial; for n ≥ 4 a Cameron–Liebler line
class of AG(n,7) is empty, the set of lines through a point, its complement, or the set of all lines. The
same statements hold with 7 replaced by 8.

The q = 7 part of Corollary 1.1 follows from Theorem A together with the propagation results of Filmus
(2026) and D'haeseleer, Ihringer, Mannaert and Storme (2021), and is not new; the q = 8 part is part of
Theorem C.

### 1.2 What is formalised

The Lean development, `Segre/CameronLieblerPG48.lean` with the three modules added by this pipeline,
carries the arithmetic core of the paper and nothing else. In order:

* the integrality steps of the residue lemma (`residue_lemma`) and of the index lemma (`point_lemma`);
* the Boolean second moment in scaled form (`second_moment_scaled`) and the size sieve it implies
  (`theta2_dvd`), with the two instances `sieve7`, `sieve7_of_moment`, `sieve8`, `sieve8_of_moment`;
* the eight trivial solid sections of Table 1, verified symbolically in q against the five in-solid
  identities of Lemma 3.3 and the point and plane totals (`triv_r1_x1` to `triv_r0_xq2m1`);
* the parameter tables: `X7mod_eq`, `S7mod_table` (Table 2); `R8_table`, `S8_table`, `S8_empty` (the
  table without x = 13); `X8mod_eq`, `S8mod_table`, `S8mod_empty`, `S8_sub_S8mod`, `X8b_eq`,
  `S8b_table`, `S8b_empty` (Table 5, with x = 13 and 52 admitted); `XD_table` (the second column of
  Table 4); `RD_table` (the residues of the eight q = 8 parameters and of (7,18), with R₇(18) = {1,5});
  and `S9D_table` (§8.1);
* the two coefficient lemmas `th3q_sub_th2q`, `th2q_sub_succ`, and the algebraic core of the moment
  identities: `global_solid_second`, `global_solid_third`,
  `global_plane_second`, `global_plane_third`, `global_fourth` for Lemma 3.1; `insolid_plane_second`,
  `insolid_point_second` for Lemma 3.3; `pg3_incident_degree` for Lemma 6.1(a);
* the soundness of a Farkas certificate, in the form the paper uses: `farkas_sound` for non-negative
  variables, `farkas_bounds_sound` with two-sided row and variable bounds;
* the list-subtraction step from Proposition 6.6 to the four parameter lists of Theorem D, as four
  arithmetic facts `theoremD_7`, `theoremD_8`, `theoremD_9`, `theoremD_11`;
* one projective-space count from Mathlib, `projectiveLine_card`: a line of PG(3,q) has q+1 points;
* definition bridges between the executable tables and the paper's predicates: `mem_R_iff`, `mem_R_lt`,
  `S8b_sound`, `S7mod_sound`, `XD_sound`.

### 1.3 What is not formalised

Theorem A, B, C, D and Corollary 1.1 are geometric or combinatorial statements about classes of PG(n,q);
none of them is stated in Lean. The counting identities of Section 3 are formalised only as the algebraic
step from the printed tuple decompositions to the printed formulas, so the first-moment counts that
produce the decompositions are not in Mathlib. Six numbered results are covered only in part:
Lemma 2.2 (the congruence step, not the existence of r or the integrality of C + qr/(q+1)), Lemma 2.3
(the algebra, not the range 0 ≤ n_P ≤ q+1), Lemma 3.1 (the conditioned moment identities, not the
first-moment counts), Lemma 3.3 (the plane second moment and a rescaled point second moment, not the
remaining identities), Lemma 3.5 (the arithmetic consequences of an assumed integer moment equation),
and Lemma 6.1(a) (the final equality after substitution, not the three degree formulas). Theorem D is the
seventh partial entry (the four list subtractions are formalised, the certificates are not), and the table row
of §9.1 is partial in the same sense (the parameter tables, not the index-range columns or Table 6). Lemma 2.1,
Lemma 3.2, Definition 3.4 (the system Σ_q), Lemma 6.2, Definitions 6.3 and 6.4 (patterns and the system
Π_q), Lemma 6.5 and Proposition 6.6 itself (79 stored Farkas certificates, plus seven validation
certificates for q = 4 and q = 5, all checked by a Python program in exact rational arithmetic) have no
Lean counterpart. Section 9 gives the statement-by-statement inventory and names every declaration that
does exist.

## 2. Setup and statements

Throughout, θ_d = (q^{d+1}−1)/(q−1). In PG(4,q) there are θ₄ points and θ₄ solids; a point is on θ₃
lines, on ρ = (q⁴−1)(q³−1)/((q²−1)(q−1)) planes and on θ₃ solids; a line is in θ₂ planes and θ₂
solids; a plane is in q+1 solids; a solid has θ₃ points and θ₃ planes; a plane has θ₂ points and lines.
For q = 7: θ₂ = 57, θ₃ = 400, θ₄ = 2801, ρ = 2850, and there are 140 050 lines and planes. For q = 8:
θ₂ = 73, θ₃ = 585, θ₄ = 4681, ρ = 4745, and there are 304 265 lines and planes.

Since the point–line incidence matrix of PG(n,q) has full row rank, a class L has unique weights c_P ∈ ℚ
with χ_L(ℓ) = Σ_{P∈ℓ} c_P for every line ℓ. Write c(U) = Σ_{P∈U} c_P and C = c(all points).

**Lemma 2.1** (Bald 2026b, Lemma 2.1). Let L be a class of PG(n,q) and U a subspace of dimension d ≥ 2.
Then L ∩ Line(U) is a class of U with weights c restricted to U, and |L ∩ Line(U)| = θ_{d−1}c(U); for
P ∈ U the number of lines of L through P inside U is (θ_{d−1}−1)c_P + c(U).

In PG(4,q): |L| = θ₃C; a solid T meets L in a class of parameter x_T = c(T) ∈ ℤ; a plane π contains
m_π = (q+1)c(π) lines of L; a point P is on σ_P = (θ₃−1)c_P + C lines of L; and for P ∈ T, P ∈ π,

```
s_P^T = q(q+1)c_P + x_T ,        n_P^π = q c_P + c(π) .
```

**Lemma 2.2** (Residue lemma). There is r ∈ {0,…,q} with m_π ≡ r mod q+1 for every plane π, and
C + qr/(q+1) ∈ ℤ.

**Lemma 2.3** (Index). For every point P there is k_P ∈ ℤ with q(q+1)c_P = (q+1)k_P − r; for P ∈ π,
n_P^π = k_P + j_π ∈ [0,q+1].

A class with parameter x ≤ 2 in PG(3,q) is trivial; complements give x ≥ q²−1. Table 1 lists, for a solid section of each trivial type, the number of its points of each index and of its planes
of each type j; those distributions are what the eight theorems `triv_r1_x1` … `triv_r0_xq2m1` check,
symbolically in q, against the five in-solid identities of Lemma 3.3 and the point and plane totals.

| residue r | section, parameter x | points by index k | planes by j |
|---|---|---|---|
| 1 | Line(σ), 1 | k = 1: θ₂; k = 0: q³ | j = q: 1; j = 0: q³+q²+q |
| 1 | Star(P) ∪ Line(σ), 2 | k = q: 1; k = 1: θ₂; k = 0: q³−1 | j = 1: θ₂; j = q: 1; j = 0: q³−1 |
| 1 | complement of Star(P), q² | k = 1−q: 1; k = 1: θ₃−1 | j = q−1: θ₂; j = q: q³ |
| 1 | all lines, q²+1 | k = 1: θ₃ | j = q: θ₃ |
| 0 | ∅, 0 | k = 0: θ₃ | j = 0: θ₃ |
| 0 | Star(P), 1 | k = q: 1; k = 0: θ₃−1 | j = 1: θ₂; j = 0: q³ |
| 0 | complement of Line(σ), q² | k = 1: q³; k = 0: θ₂ | j = 0: 1; j = q: q³+q²+q |
| 0 | complement of Star(P) ∪ Line(σ), q²−1 | k = 1−q: 1; k = 0: θ₂; k = 1: q³−1 | j = 0: 1; j = q−1: θ₂; j = q: q³−1 |

: Trivial solid sections: distribution of the point indices and the plane types inside the solid.

Known results on PG(3,q), used as hypotheses throughout: the modular equality of Gavrilyuk and Metsch
(2014), C(x,2) + m(m−x) ≡ 0 mod q+1 for a plane with m lines of the class; and Metsch's theorem (2010),
that there is no class with 2 < x ≤ q. For q = 8 the solid parameters are restricted by Theorem D(b)
below, which re-proves the Gavrilyuk–Matkin list with certificates.

## 3. The reduction

### 3.1 The system

Fix q, a class L of PG(4,q) with residue r, and a finite set S containing all solid parameters. Put
c_k = ((q+1)k−r)/(q(q+1)) and γ_j = j + r/(q+1), the weight of a point of index k and the value c(π) of a
plane of type j, and S_i = Σ_P c_P^i.

**Lemma 3.1** (Global moments). (a) S₁ = C and (θ₃−1)S₂ = θ₃C − C². (b)–(d)

```
Σ_T x_T      = θ₃ C ,      Σ_T x_T²  = q³ S₂ + θ₂ C² ,
Σ_T x_T³     = α S₃ + θ₂θ₃ C + (q+1)(C³ − θ₃ C) ,
Σ_π c(π)     = ρ C ,       Σ_π c(π)² = (ρ − θ₂) S₂ + θ₂ C² ,
Σ_π c(π)³    = β S₃ + θ₂θ₃ C + C³ − θ₃ C ,
Σ_T x_T⁴ − q Σ_π c(π)⁴ = γ S₄ + δ C + C⁴ ,   γ = q⁶ ,  δ = −q³θ₃ .
```

Here α = θ₃ − θ₂θ₃ + (q+1)(θ₃−1) and β = ρ − θ₂θ₃ + θ₃ − 1; the Lean statements of
`global_solid_third` and `global_plane_third` carry these expressions, and `ring` derives the simplified
fourth-moment identity of `global_fourth` from the four hypotheses.

These are the global moment identities. The proof expands x_T^i over i-tuples of points of T and
exchanges the sums; a tuple contributes once for every solid containing its span. The generic scaling
lemma is `second_moment_scaled` in `Segre/CameronLieblerPG48.lean`; `Segre/Moments.lean` simplifies the
assumed tuple decompositions into the printed formulas, and the third-moment one reads:

```lean
theorem global_solid_third (q C S3 T3 : ℚ)
    (hT : T3 = th3q q * S3 + th2q q * (th3q q * (C - S3))
        + (q + 1) * (C ^ 3 - S3 - th3q q * (C - S3))) :
    T3 = (th3q q - th2q q * th3q q + (q + 1) * (th3q q - 1)) * S3
        + th2q q * th3q q * C + (q + 1) * (C ^ 3 - th3q q * C) := by
  subst hT; unfold th3q th2q; ring
```

**Lemma 3.2** (Local moments). Let P be a point of weight c and σ = (θ₃−1)c + C, and write s_T = s_P^T
and n_π = n_P^π. With sums over the solids T containing P and the planes π containing P,

```
Σ_T s_T = θ₂σ,        Σ_T s_T² = θ₂σ + (q+1)σ(σ−1),
Σ_π n_π = θ₂σ,        Σ_π n_π² = θ₂σ + σ(σ−1),
Σ_T s_T³ = θ₂σ + 3(q+1)σ(σ−1) + σ(σ−1)(σ−2) + q Σ_π n_π(n_π−1)(n_π−2).
```

Proof. In the quotient PG(3,q) at P the σ lines of L through P form a point set K, the solids through P
are planes and the planes through P are lines, so s_T = |K ∩ T| and n_π = |K ∩ π|. Count ordered tuples
of points of K in planes and in lines: a point lies in θ₂ planes and on θ₂ lines, two points in q+1 planes
and on one line, three points in q+1 planes if collinear and in one plane otherwise; the ordered collinear
triples number Σ_π n_π(n_π−1)(n_π−2).

**Lemma 3.3** (Inside solids and planes). Let T be a solid with parameter x and π a plane with m lines of L.
Then

```
Σ_{P∈T} c_P = x,   (q²+q) Σ_{P∈T} c_P² = θ₂x − x²,
Σ_{P∈π} c_P = c(π),   q Σ_{P∈π} c_P² = m − c(π)²,
```

and, with sums over the θ₃ planes π ⊂ T,

```
Σ_{π⊂T} c(π) = θ₂x,   Σ_{π⊂T} c(π)² = q² Σ_{P∈T} c_P² + (q+1)x²,
Σ_{π⊂T} c(π)³ = −q³ Σ_{P∈T} c_P³ + qθ₂x + x³.
```

Proof. The first four are Lemma 3.1(a) in PG(3,q) and PG(2,q). For the others expand c(π)^i over tuples
of points of T: a point of T lies in θ₂ planes of T, two points in q+1 planes, three non-collinear points
in one; and in T, Σ_{ℓ⊂T} χ(ℓ)³ = Σ_{ℓ⊂T} χ(ℓ) = θ₂x gives the sum over line-spanning triples,
θ₂(x − Σ_{P∈T} c_P³).

**Definition 3.4.** Let K = [k_min, k_max] be the smallest integer interval containing every k with
0 ≤ (q+1)k − r + x ≤ θ₂ for some x ∈ S, and J = {j ≥ 0 : (q+1)j + r ≤ θ₂}. The system Σ_q(r,S,L) —
the third argument is the size L — has non-negative integer unknowns n_k (k ∈ K), N_x (x ∈ S),
M_j (j ∈ J), a_{k,x} for 0 ≤ (q+1)k − r + x ≤ θ₂, b_{k,j} for 0 ≤ k+j ≤ q+1, and e_{x,j} — points by
index, solids by parameter, planes by line count, and the three kinds of incident pairs by type — and
the equations, with C = L/θ₃ and S₂ = (θ₃C − C²)/(θ₃−1):

* **(E1)** Σ n_k = Σ N_x = θ₄, and Σ M_j is the number of planes; Σ n_k c_k = C and Σ n_k c_k² = S₂;
* **(E2)** the identities of Lemma 3.1(b)–(d), with Σ_T x_T^i = Σ N_x x^i, Σ_π c(π)^i = Σ M_j γ_j^i
  and S_i = Σ n_k c_k^i;
* **(E3)** Σ_x a_{k,x} = θ₃ n_k, Σ_j b_{k,j} = ρ n_k, Σ_k a_{k,x} = θ₃ N_x, Σ_k b_{k,j} = θ₂ M_j,
  Σ_x e_{x,j} = (q+1) M_j and Σ_j e_{x,j} = θ₃ N_x;
* **(E4)** for each k, Lemma 3.2 multiplied by n_k, with Σ_{T: P∈T} f(s_T) replaced by
  Σ_x a_{k,x} f((q+1)k−r+x) and Σ_{π: P∈π} g(n_π) by Σ_j b_{k,j} g(k+j), and σ = (θ₃−1)c_k + C;
* **(E5)** for each x, Lemma 3.3 multiplied by N_x, with Σ_{P∈T} c_P^i replaced by Σ_k a_{k,x} c_k^i
  and Σ_{π⊂T} c(π)^i by Σ_j e_{x,j} γ_j^i; and for each j, the plane part of Lemma 3.3 multiplied by
  M_j, with b_{k,j};
* **(E6)** for each trivial parameter x ∈ S, with its residue r, a_{k,x} and e_{x,j} equal N_x times
  the numbers in Table 1.

The coefficients are rational; each equation is scaled to coprime integers, and all unknowns are
bounded (for example a_{k,x} ≤ θ₄θ₃). The system is derived by hand and its generator is not
certified; the certificates of Section 4 certify that each instance generated for Theorem B(b) has no
integer solution.

The method — a counting system built from point, plane and solid moments — is the standard one: Drudge
(1998) uses global moments in PG(3,q), and Gavrilyuk–Matkin (2018, §3) build a pattern system for
PG(3,q). This paper supplies the reduction for PG(4,q) with solid sections, not the idea of such a
system.

**Theorem B.** Let L be a class of PG(4,q) with residue r. (a) If every solid section of L is trivial,
then L is trivial. (b) If some solid section is non-trivial, then Σ_q(r,S_r,|L|), together with
Σ_{x non-trivial} N_x ≥ 1, has a non-negative integer solution.

*Proof of Theorem B(b).* Let n_k be the number of points of index k, N_x the number of solids with
parameter x, M_j the number of planes of type j, and a_{k,x}, b_{k,j}, e_{x,j} the numbers of incident
pairs (point, solid), (point, plane), (plane, solid) of the given types. By Lemmas 2.3, 3.1, 3.2, 3.3
and Table 1 these satisfy Σ_q(r,S,|L|), and a_{k,x} = 0, b_{k,j} = 0 outside the ranges of Lemma 2.3.
Every solid parameter lies in S_r = {x : r ∈ R_q(x)}, by the modular equality applied to the solid
section (all planes of the solid have m ≡ r), intersected with the parameters allowed by Metsch's
theorem (and, for q = 8, by Theorem D(b), with 13 and 52 admitted) and by the classification of
classes with parameter at most two; for x ≤ 2 and x ≥ q²−1 only the trivial types of residue r are
allowed. If a section is non-trivial, N_x ≥ 1 for some non-trivial x.

*Proof of Theorem B(a).* Complementation maps classes with residue r to classes with residue 1−r and
trivial classes to trivial classes, and a trivial section has residue 0 or 1, so we may assume r = 1.
Then every solid section is Line(σ), Star(P) ∪ Line(σ) with P ∉ σ, the complement of Star(P), or all
lines, and by Table 1 every point has index k_P ∈ {0, 1, q, 1−q}. The index is a property of the point,
independent of the solid.

*Some k_P = 1−q.* In a trivial section only the centre of a complemented star has index 1−q, so every
solid through P meets L in the lines of that solid not through P. Every line lies in a solid through
P, so L is the complement of Star(P).

*Some k_P = q.* Only the vertex of Star(P) ∪ Line(σ) has index q, so every solid T containing P meets L in
Star_T(P) ∪ Line(σ_T) with P ∉ σ_T, and the points of index 1 in T are those of σ_T. Let W be the set
of points of index 1; then W ∩ T = σ_T for every solid T containing P. If Q₁ ≠ Q₂ are in W, the line Q₁Q₂ does
not contain P (a solid through it would contain two points of σ_T on a line through P ∉ σ_T), so
Q₁Q₂ ⊆ σ_T ⊆ W for a solid T ⊇ ⟨P, Q₁, Q₂⟩. Thus W is a subspace not containing P, meeting every
solid through P in a plane; so W is a solid H. A line through P is in L; a line ℓ not through P is in L if and
only if ℓ ⊆ σ_T = H ∩ T for T ⊇ ⟨P, ℓ⟩, that is, ℓ ⊆ H. So L = Star(P) ∪ Line(H).

*All k_P ∈ {0,1}.* Every section is Line(σ_T) or all lines of T, and W = {P : k_P = 1} meets every
solid in a plane or in the whole solid. As before W is a subspace (two points of W lie in a solid,
whose W-part is a subspace), so W is a solid or everything. The weights are 1/(q+1) on W and
−1/(q(q+1)) elsewhere (Lemma 2.3), so by the weight equation L = Line(W) or L is the set of all lines.

### 3.2 The sieve

By the residue lemma, C = t − qr/(q+1) with t ∈ ℤ, so D := (q+1)C is an integer and |L| = θ₃C. Since
0 ≤ |L| ≤ θ₄θ₃/(q+1), there are 351 sizes for r ∈ {0,1} and 350 for 2 ≤ r ≤ 7 when q = 7 (2802 pairs), and
521 sizes for r ∈ {0,1} and 520 for each other residue when q = 8 (3122 pairs, the residues 0,1,3,4,6,7
being the only possible ones).

**Lemma 3.5** (Sieve). For a class of PG(4,q) with D = (q+1)C: θ₂ | D(q+1−D). For q = 7, D ≡ 0, 8, 27 or 38 mod 57;
for q = 8, D ≡ 0 or 9 mod 73.

With w_P = q(q+1)c_P ∈ ℤ the Boolean second moment reads θ₂Σw_P² = qD((q+1)θ₃−D); since gcd(q,θ₂) = 1 and
(q+1)θ₃ ≡ q+1 mod θ₂, the divisibility follows. The Lean proof isolates the two steps: the scaled second
moment (`second_moment_scaled`), and the divisibility from coprimality (`theta2_dvd`), then the two
instances `sieve7`, `sieve8` by interval case analysis, and the compositions `sieve7_of_moment`,
`sieve8_of_moment`.

In the computation the sieve appears as an equation of Σ_q whose scaled right-hand side is not integral:
it removes 2604 of the 2802 pairs for q = 7 and 3034 of the 3122 for q = 8.

## 4. Certificates and exact arithmetic

### 4.1 Farkas certificates

For a system {l_i ≤ A_i z ≤ u_i, λ_j ≤ z_j ≤ μ_j} with integer data, a vector y of rationals is a Farkas
certificate if, with w_j = Σ_i y_i A_{ij},

```
Σ_{y_i>0} y_i l_i + Σ_{y_i<0} y_i u_i  >  Σ_{w_j>0} w_j μ_j + Σ_{w_j<0} w_j λ_j .
```

Then no real z satisfies the system, because the left side is a lower bound and the right side an upper
bound for Σ_j w_j z_j. We obtain y from the dual ray of a floating-point LP, convert it to exact
rationals, and check the inequality in exact arithmetic; nothing from the floating-point solve is
trusted. The kernel-checked form of the principle, in `Segre/Farkas.lean`, is `farkas_sound` for
non-negative variables and `farkas_bounds_sound` for the two-sided form above. Both quantify over
rational candidate solutions, which is slightly narrower than the real statement used here and is what
the certificates need, since an integer solution is rational. The block below is the statement; the
proof is in the file:

```lean
theorem farkas_sound {m n : Type*} [Fintype m] [Fintype n]
    (A : Matrix m n ℚ) (b : m → ℚ) (y : m → ℚ)
    (hw : ∀ j, 0 ≤ ∑ i, y i * A i j) (hb : (∑ i, y i * b i) < 0) :
    ¬ ∃ x : n → ℚ, (∀ j, 0 ≤ x j) ∧ (∀ i, (∑ j, A i j * x j) = b i) := by
  rintro ⟨x, hx, hAx⟩
```

A tree whose internal nodes split an unknown, z_j ≤ s or z_j ≥ s+1, and whose leaves carry Farkas
certificates for the corresponding boxes is likewise an exactly checkable proof that the system has no
integer solution. A single certificate refutes 182 of the 2802 pairs for q = 7 and 76 of the 3122 for q = 8.

### 4.2 Bound tightening, lattices, VIPR

For the fourteen q = 7 and twelve q = 8 pairs whose LP relaxation is feasible we proceed in four steps.
First, tighten every variable bound by LP and prove every tightened bound by a Farkas certificate
(Aardal, Hurkens and Lenstra 2000; SoPlex in exact rational mode, Gleixner, Steffy and Wolter 2016). Second, substitute the variables that become fixed. Third, compute an
integer solution of the remaining equations and a basis of the lattice of integer solutions of the
homogeneous system, reduced with LLL in the weighted norm Σz_j²/(μ′_j−λ′_j)²; the checker verifies that
the basis is saturated (all Smith invariants 1), that its rank is the nullity of the kernel, and that the
particular solution lies in the affine solution set, which together make the parametrisation exact. This
step applies to the twelve pairs of Table 6; the other two of the fourteen q = 7 pairs have no integer
particular solution and are excluded by the congruence, without a lattice step. Fourth, a small
exact branch and bound in the lattice coordinates writes a VIPR certificate, verified by the independent
checker `viprchk`, and `compare_lat.py` checks that each constraint of the certificate is one of the
bounds written in the new coordinates, over exactly those variables, all declared integer.

The reformulation follows Aardal, Hurkens and Lenstra (2000) and the LLL reduction Lenstra, Lenstra and
Lovász (1982); the certificates are in the VIPR format of Cheung, Gleixner and Steffy (2017), written by
an exact branch and bound (Eifler and Gleixner 2023, 2024) and checked by `viprchk`. The Hermite normal
form is computed with FLINT, the floating-point solves are HiGHS (Huangfu and Hall 2018), and CP-SAT is
used only as a cross-check.

The systems are badly conditioned: coefficients reach 5·10¹⁰ and right-hand sides 3·10¹³. Floating-point
solvers proved unreliable in both directions: SCIP and HiGHS report infeasible LP relaxations that are
feasible in exact arithmetic, and floating-point branch and bound discards nodes whose relaxation is
feasible. In the proofs, floating point only chooses what to certify.

## 5. The case q = 7

By Metsch's theorem and the modular equality, a non-trivial class of PG(3,7) has x or 50−x in
{8, 9, 10, 13, 16, 17, 18, 21, 24, 25}; Table 2 lists the admissible solid parameters by residue, and the
Lean theorems `X7mod_eq` and `S7mod_table` compute its parameter column, not its index-range column. No residue is eliminated by this table.

| r | admissible parameters S_r (trivial types in bold) | index range K |
|---|---|---|
| 0 | **0, 1**, 16, 17, 32, 33, **48, 49** | [−6, 7] |
| 1 | **1, 2**, 17, 18, 33, 34, **49, 50** | [−6, 7] |
| 2 | 8, 13, 24, 29, 40 | [−4, 6] |
| 3 | 10, 13, 26, 29, 42 | [−4, 6] |
| 4 | 9, 16, 25, 32, 41 | [−4, 6] |
| 5 | 9, 18, 25, 34, 41 | [−4, 6] |
| 6 | 8, 21, 24, 37, 40 | [−4, 6] |
| 7 | 10, 21, 26, 37, 42 | [−4, 6] |

: Admissible solid parameters in PG(4,7) by residue, from the modular equality, Metsch's theorem and the classification of classes with parameter at most 2.

Of the 2802 pairs, the sieve removes 2604; a single Farkas certificate refutes 182; two, (2,36100) and
(7,103950), are refuted by small branch-and-bound trees with Farkas leaves; and the remaining fourteen
have feasible LP relaxations and are refuted by the lattice step. For (2,66900) and (7,73150) the
equations have no integer solution at all: a rational vector y with 34, respectively 40, non-zero
entries has yA integral and yb not. For the other twelve the lattice has dimension 25 or 30, and the
branch and bound needs 1 to 13 nodes and at most 4 seconds; the VIPR certificates have 20 to 80 KB.
`check_certs.py` re-checks the refutation of every one of the 2802 pairs, and with `VIPRCHK` set it also
runs `viprchk` and the problem comparison itself.

| r | size | certificate | d | nodes | VIPR (KB) |
|---|---|---|---|---|---|
| 0 | 45600, 46000 | lattice + VIPR | 30 | 3, 3 | 26, 26 |
| 0 | 91200, 91600 | lattice + VIPR | 30 | 11, 13 | 43, 79 |
| 1 | 48450, 48850 | lattice + VIPR | 30 | 3, 7 | 28, 29 |
| 1 | 94050, 94450 | lattice + VIPR | 30 | 5, 3 | 34, 34 |
| 2 | 66900 | no integer solution | — | — | — |
| 3 | 76950, 77350 | lattice + VIPR | 25 | 1, 1 | 21, 21 |
| 6 | 62700, 63100 | lattice + VIPR | 25 | 1, 1 | 20, 20 |
| 7 | 73150 | no integer solution | — | — | — |

: The fourteen pairs for q = 7 with a feasible LP relaxation.

*Proof of Theorem A.* Let L be a class of PG(4,7) with residue r. If some solid section were non-trivial,
Theorem B(b) would give an integer solution of Σ₇(r,S_r,|L|) with the extra row; none exists for any
residue and size. So all sections are trivial, and L is trivial by Theorem B(a). For n ≥ 5 and the
Grassmann graphs, J₇(5,2) is degree-one trivial in the sense of Filmus, and by his Proposition 4.1,
Lemma 4.2 and Corollary 4.3 this passes to every J₇(N,k) with N ≥ 5 and 2 ≤ k ≤ N−2; the affine
statement follows from Theorem A and D'haeseleer–Ihringer–Mannaert–Storme, Theorem 1.2.

The statement of Theorem A, and a proof of it that uses the Gavrilyuk–Matkin list of feasible
parameters of PG(3,7), are in the author's earlier note. The proof above uses only the larger candidate table X7mod (Metsch's theorem and the modular equality),
not the sharper Theorem D(a) list. No priority over the statement is claimed, and this paper is a
second, certificate-based proof.

## 6. Classes of PG(3,q): Theorem D

In this section L is a class of PG(3,q) with parameter x, so |L| = xθ₂. The *degree* of a point is the
number u_P of lines of L through it, the degree of a plane is the number w_π of lines of L in it, and
for P ∈ π, s(P,π) is the number of lines of L through P in π. Put Λ = (q+1)x + q²−1.

**Lemma 6.1.** (a) u_P = (q²+q)c_P + x, w_π = (q+1)c(π), s(P,π) = qc_P + c(π); hence
u_P + w_π = x + (q+1)s(P,π) for P ∈ π. (b) A line ℓ meets exactly (q+1)x + (q²−1)χ_L(ℓ) lines of L other
than ℓ; hence Σ_P u_P = Σ_π w_π = (q+1)|L| and Σ_P u_P(u_P−1) = Σ_π w_π(w_π−1) = |L|Λ. (c) There is
ν ∈ R_q(x) with u_P ≡ ν and w_π ≡ x−ν mod q+1 for all P and π.

After substituting the three degree formulas, the final equality of part (a) is `pg3_incident_degree` in
the Lean tree.

**Lemma 6.2** (Patterns; Gavrilyuk–Mogilnykh 2014, Gavrilyuk–Matkin 2018, Result 2.2). Let ℓ be a line,
χ = χ_L(ℓ), and t_{ij} the number of lines of L other than ℓ through the point P_i in the plane π_j on ℓ.
Then (P1) t_{ij} = qc_{P_i} + c(π_j) − χ; in particular t_{kl} + t_{rs} = t_{ks} + t_{rl}, and
0 ≤ t_{ij} ≤ q; (P2) Σ_i t_{il} + Σ_j t_{kj} = x + (q+1)t_{kl} + (q−1)χ; (P3) Σ_{i,j} t_{ij}² = x(q+x)
if χ = 0, and x² + (q−2)x + q³ + q² − q + 1 if χ = 1.

Choosing the minimal row gives t_{ij} = α_i + β_j with
non-negative integers α, β, min α = 0 and max α + max β ≤ q; the degrees become
u_{P_i} = χ + (q+1)α_i + B and w_{π_j} = χ + A + (q+1)β_j, and the pattern conditions become
A + B = x + (q−1)χ, B + χ ≡ ν mod q+1, and one quadratic equation that depends on χ.

**Definition 6.3** (Pattern). A pattern for (q,x,ν) is a triple τ = (α,β,χ), where α and β are multisets
of q+1 non-negative integers with min α = 0 and max α + max β ≤ q, χ ∈ {0,1}, and the three pattern
conditions above hold; T_q(x,ν) is the set of patterns.

**Definition 6.4.** The system Π_q(x,ν) has non-negative integer unknowns p_u (u ∈ U), h_w (w ∈ W),
f_{u,w} ((u,w) ∈ F) and z_τ (τ ∈ T_q(x,ν)) — points and planes by degree, incident pairs by their two
degrees, and lines by pattern — with U = {u ∈ [0,θ₂] : u ≡ ν mod q+1}, W = {w ∈ [0,θ₂] :
w ≡ x−ν mod q+1} and F the pairs with σ(u,w) = (u+w−x)/(q+1) ∈ {0,…,q+1}. For a pattern τ, ρ_τ(u)
is the number of its points of degree u and κ_τ(w) the number of its planes of degree w. With
|L| = xθ₂, f_{u,w} = 0 for (u,w) ∉ F, and Σ′ a sum over the patterns with χ = 1, the equations are:

* **(Π1)** Σ_u p_u = θ₃, Σ_u u p_u = (q+1)|L|, Σ_u u(u−1)p_u = |L|Λ, and the same three equations for h_w;
* **(Π2)** Σ′_τ z_τ = |L| and Σ_τ z_τ − Σ′_τ z_τ = (q²+1)θ₂ − |L|;
* **(Π3)** Σ_τ ρ_τ(u) z_τ = θ₂ p_u and Σ′_τ ρ_τ(u) z_τ = u p_u for u ∈ U; and the dual equations
  Σ_τ κ_τ(w) z_τ = θ₂ h_w and Σ′_τ κ_τ(w) z_τ = w h_w for w ∈ W;
* **(Π4)** Σ_τ ρ_τ(u)κ_τ(w) z_τ = (q+1) f_{u,w} and Σ′_τ ρ_τ(u)κ_τ(w) z_τ = σ(u,w) f_{u,w} for
  u ∈ U and w ∈ W;
* **(Π5)** for u ∈ U: Σ_w f_{u,w} = θ₂ p_u, Σ_w w f_{u,w} = (qu+|L|)p_u and
  Σ_w σ(u,w)(w−1)f_{u,w} = uΛ p_u; and for w ∈ W: Σ_u f_{u,w} = θ₂ h_w,
  Σ_u u f_{u,w} = (qw+|L|)h_w and Σ_u σ(u,w)(u−1)f_{u,w} = wΛ h_w.

**Lemma 6.5.** Let ν be the residue of L, let p_u and h_w be the numbers of points and planes of degree u
and w, f_{u,w} the number of incident point–plane pairs with degrees (u,w), and z_τ the number of lines
with pattern τ. These numbers satisfy Π_q(x,ν).

*Proof.* All degrees lie in U and W by Lemma 6.1(c), and an incident pair has σ(u_P,w_π) = s(P,π) ∈
{0,…,q+1} by Lemma 6.1(a), so only pairs in F occur. (Π1) is Lemma 6.1(b), and (Π2) is clear. (Π3):
count incident pairs (P,ℓ) with u_P = u; a point is on θ₂ lines, u_P of them in L, and a line with
pattern τ has ρ_τ(u) points of degree u. (Π4): count flags P ∈ ℓ ⊂ π with degrees (u,w); an incident
pair (P,π) is in q+1 of them, s(P,π) = σ(u,w) for ℓ ∈ L, and a line with pattern τ is in ρ_τ(u)κ_τ(w)
of them. (Π5): a point P of degree u lies in θ₂ planes, Σ_{π: P∈π} w_π = (q+1)u + (|L|−u), and
Σ_{π: P∈π} s(P,π)(w_π−1) = uΛ; the plane equations are dual.

**Proposition 6.6.** In each of the following cases Π_q(x,ν) has no non-negative real solution for any
ν ∈ R_q(x): q = 7 and x ∈ {8,9,10,13,16,17}; q = 8 and x ∈ {9,10,11,13,16,18,19,20}; q = 9 and
x ∈ {10,12,16,17,20,21,22,25}; q = 11 and x ∈ {13,16,17,18,21,24,25,26,29,32,33,34}. Moreover Π₇(18,5)
has no non-negative real solution.

For each pair the supplement stores a Farkas certificate with integer multipliers for the bounds
0 ≤ p_u, h_w ≤ θ₃, 0 ≤ f_{u,w} ≤ θ₂θ₃, 0 ≤ z_τ ≤ (q²+1)θ₂. `check_gm.py` rebuilds Π_q(x,ν) from scratch,
verifies each certificate in exact rational arithmetic, and checks that every pair listed has one.
Those pairs number 79 (78 excluded (x,ν) pairs, covering 34 parameters x, plus (7,18,ν=5)); the package holds 86 certificates in
all, the other seven being the q = 4 and q = 5 certificates of Table 4's validation. For q = 7 the 13 certificates use 6 to 57 equations with multipliers of at most 66
bits, for q = 9 the 14 certificates use 11 to 107 equations with at most 123 bits, and for q = 11 the 32
certificates use 14 to 162 equations with at most 199 bits. All are supported on (Π1)–(Π3), except those
for q = 8, x = 20 and a few others which also use (Π4).


| q | q < x ≤ (q²+1)/2 allowed by the congruence | not refuted by Π_q | realised by known classes |
|---|---|---|---|
| 4 | 5, 6, 7 | 7 | 7 |
| 5 | 6, 8, 9, 10, 12, 13 | 10, 12, 13 | 10, 12, 13 |
| 7 | 8, 9, 10, 13, 16, 17, 18, 21, 24, 25 | 18 (ν = 1), 21, 24, 25 | 25 |
| 8 | 9, 10, 11, 13, 16, 18, 19, 20, 22, 25, 27, 28, 29, 31 | 22, 25, 27, 28, 29, 31 | 27 |
| 9 | 10, 12, 16, 17, 20, 21, 22, 25, 26, 30, 32, 36, 37, 40, 41 | 26, 30, 32, 36, 37, 40, 41 | 40, 41 |
| 11 | 13, 16, 17, 18, 21, 24, 25, 26, 29, 32, 33, 34, 37, 40, 41, 42, 45, 48, 49, 50, 53, 56, 57, 58, 61 | 37, 40, 41, 42, 45, 48, 49, 50, 53, 56, 57, 58, 61 | 48, 61 |

: Theorem D by order: every pair (x,ν) is either refuted by an exact Farkas certificate or is not refuted; the last column lists the values realised by known classes.

*Proof of Theorem D.* Let 2 < x < q²−1. Replacing L by its complement, which has parameter q²+1−x, we may
assume x ≤ (q²+1)/2, and x > q by Metsch. By Lemma 6.1(c), R_q(x) is non-empty; the parameters with
q < x ≤ (q²+1)/2 and R_q(x) non-empty are Table 4. By Lemma 6.5, Π_q(x,ν) has a non-negative integer
solution, so Proposition 6.6 excludes the listed parameters, and for q = 7 and x = 18 the residue ν = 5;
as R₇(18) = {1,5}, ν = 1. The arithmetic step from the proposition to the four lists is in Lean, in
`Segre/Farkas.lean`:

```lean
theorem theoremD_8 :
    (XD 8).filter (fun x => !([9, 10, 11, 13, 16, 18, 19, 20].contains x))
      = [22, 25, 27, 28, 29, 31] := by
  decide
```

`XD_sound` checks that every parameter of Table 4 lies in the stated interval and has a non-empty
residue list; `S7mod_sound` and `S8b_sound` check that every parameter listed for a residue is either a
trivial type of that residue or carries that residue in `R`. They state the disjunction, not the
congruence for the trivial entries; `mem_R_iff` identifies membership in `R` with the executable
predicate, and that the predicate is the paper's signed congruence is argued by hand on the stated
range.

Two independent checks accompany the proposition: a second implementation of Π_q (`check/pi_indep.py`)
builds the same patterns for all 87 pairs of the certificate files from the definitions and accepts all 86 certificates, and on
real classes — the two known x = 25 classes of PG(3,7) (Bald 2026a), a class with x = 5 in PG(3,3) and its
complement, five trivial classes — every row of Π_q is checked exactly (`check/pi_real.py`). The
rows of Π_q are confirmed on the real classes; those tests cannot confirm any exclusion of Proposition
6.6, which rests on the certificates alone.

## 7. The case q = 8

By Metsch's theorem and Theorem D(b), the parameters of non-trivial classes of PG(3,8) lie in
{22, 25, 27, 28, 29, 31}, together with their complements. For the computation we admit x = 13 and x = 52
in addition to the six of Theorem D(b) and write X₈ = {13, 22, 25, 27, 28, 29, 31} for the lower-half
set with their complements; the exclusions the proof uses are the same (Section 8). (The Lean list `X8`
keeps the stricter set without x = 13, and `X8b` is the admitted list.) The modular equality gives Table 5, and the residues 2, 5 and 8
admit no parameter at all, so a class of PG(4,8) has residue in {0,1,3,4,6,7}.

| r | admissible parameters S_r (trivial types in bold) | index range K |
|---|---|---|
| 0 | **0, 1**, 27, 28, 36, 37, **63, 64** | [−7, 8] |
| 1 | **1, 2**, 28, 29, 37, 38, **64, 65** | [−7, 8] |
| 3 | 25, 27, 34, 36, 43, 52 | [−5, 5] |
| 4 | 25, 29, 34, 38, 43, 52 | [−5, 5] |
| 6 | 13, 22, 27, 31, 36, 40 | [−3, 7] |
| 7 | 13, 22, 29, 31, 38, 40 | [−3, 7] |
| 2, 5, 8 | ∅ | — |

: Admissible solid parameters in PG(4,8) by residue, with x = 13 and 52 admitted.

The Lean theorems
`S8b_table` and `S8b_empty` compute the parameter column of this table and the emptiness, with x = 13
admitted, but not the index-range column; `X8b_eq` checks
that the list is `X8mod` with the seven excluded parameters and their complements removed, that is,
that admitting 13 and 52 keeps the seven exclusions the proof uses. That each of the seven is needed is
a separate computation, Section 8.

Of the 3122 pairs, the sieve removes 3034; a single Farkas certificate refutes 76; and the twelve pairs
of Table 6 have feasible LP relaxations and are refuted by the four steps. About 270 bounds are
tightened for each of the eight pairs with r ∈ {0,1}, of which 204 to 212 of the 265 unknowns become
fixed, leaving a lattice of dimension 2 or 3; for the four pairs with r ∈ {4,6}, 235 or 236 bounds are
tightened, 30 of 188 unknowns are fixed and the lattice has dimension 46. In all twelve cases the branch
and bound closes at the root node.

| r | size | unknowns | tightened | fixed | d | VIPR (KB) | time (s) |
|---|---|---|---|---|---|---|---|
| 0 | 128115 | 265 | 273 | 211 | 2 | 3 | 11 |
| 0 | 128700 | 265 | 273 | 207 | 3 | 4 | 11 |
| 0 | 170820 | 265 | 272 | 204 | 3 | 4 | 15 |
| 0 | 171405 | 265 | 271 | 205 | 3 | 4 | 15 |
| 1 | 132860 | 265 | 272 | 206 | 3 | 4 | 16 |
| 1 | 133445 | 265 | 272 | 204 | 3 | 4 | 20 |
| 1 | 175565 | 265 | 274 | 207 | 3 | 4 | 18 |
| 1 | 176150 | 265 | 277 | 212 | 2 | 3 | 15 |
| 4 | 147095 | 188 | 236 | 30 | 46 | 38 | 27 |
| 4 | 147680 | 188 | 235 | 30 | 46 | 40 | 98 |
| 6 | 156585 | 188 | 235 | 30 | 46 | 39 | 19 |
| 6 | 157170 | 188 | 236 | 30 | 46 | 38 | 23 |

: The twelve LP-feasible pairs for q = 8.

For the eight pairs with r ∈ {0,1} there is also a certificate of a different kind: SCIP 10.1 in exact
rational mode, with SoPlex 8.1, derives 0 ≥ 1 by non-negative combinations, Chvátal–Gomory rounding and
branching, and writes a VIPR certificate; five pairs were certified directly, the other three follow by
complementation, and `compare_cert.py` checks that every constraint of a certificate is implied by a
single row or bound of the system. CP-SAT, which works in exact integer arithmetic, reports all twelve
systems infeasible.

*Proof of Theorem C.* Let L be a class of PG(4,8) with residue r. By Theorem D(b), Table 5 contains all
possible solid parameters, and r ∈ {0,1,3,4,6,7}. If some solid section were non-trivial, Theorem B(b)
would give an integer solution of Σ₈(r,S_r,|L|) with the extra row, but none exists for any admissible
size. So all sections are trivial and L is trivial by Theorem B(a). The other statements follow as in the
proof of Theorem A, with J₈ and D'haeseleer–Ihringer–Mannaert–Storme, Theorem 1.2.

## 8. Which information on PG(3,8) is needed

For each x ∈ {9,10,11,13,16,18,19,20} we admitted x and 65−x as solid parameters in Σ₈, keeping the other
exclusions of Theorem D(b), and treated the pairs not refuted by the sieve and single certificates as in
Section 4.2. For x = 13 all six open pairs are infeasible, with certificates (six representatives, twelve pairs up
to complementation); this is why 13 can be admitted. For each of the other seven the system has a non-negative integer solution for some pair. So
none of these seven exclusions can be dropped from the proof of Theorem C without strengthening Σ₈, and
the small-parameter classification, Metsch's theorem and the modular equality, taken without the
Gavrilyuk–Matkin exclusions, do not suffice for this method: with them alone the system has an integer
solution at (1, 90155), and without only the four exclusions 9, 10, 13, 16 at (4, 147095). These
are solutions of Σ₈ only; we do not claim that they come from line classes.

| admitted x (and 65−x) | pair (r, size) with an integer solution | solid parameters with N_x > 0 |
|---|---|---|
| 9 | (0, 128115), (0, 128700) | 0, 9, 27, 28, 36, 37 (for the first) |
| 10 | (0, 128115), (0, 128700), (0, 170820), (0, 171405) | 10, 27, 28, 36, 37, 64 |
| 11 | (0, 170820), (0, 171405) | 0, 27, 28, 36, 37, 54, 64 |
| 13 | none: all pairs certified infeasible | — |
| 16 | (4, 147095), (4, 147680) | 16, 25, 29, 34, 38, 43 |
| 18 | (0, 128115), (0, 128700) | 0, 18, 27, 28, 36, 64 |
| 19 | (0, 128115), (0, 128700), (0, 170820), (0, 171405) | 0, 19, 27, 28, 36, 46 |
| 20 | (0, 170820), (0, 171405) | 0, 27, 28, 36, 37, 45, 64 |

: Admitting one of the eight parameters excluded by Theorem D(b): where the system becomes integer-feasible.

### 8.1 Remark on q = 9

**Remark 8.1.** For q = 9, Theorem D(c) leaves the parameters 26, 30, 32, 36, 37, 40, 41 and their complements. With
them the table S_r is empty unless r ∈ {0,1,5,6} (`S9D_table`), so a class of PG(4,9) has one of those
four residues. A first run for r = 0 refutes all but four of the 739 sizes by the sieve, single
certificates and small trees; that run, the other residues and the lattice step are not part of this
package. Since PG(3,9) has non-trivial classes, with parameters 40 and 41, settling q = 9 may need more
than Theorem D(c).

## 9. The Lean formalisation

The tree has four modules and a root import: `Segre/CameronLieblerPG48.lean` (323 lines, the author's
arithmetic core), `Segre/Moments.lean` (125 lines, the moment identities and the projective-line count),
`Segre/Farkas.lean` (121 lines, the certificate principle and the Theorem D arithmetic), and
`Segre/Bridge.lean` (57 lines, the table predicates). The four modules are 626 lines and the root import adds four, 630 in all; the tree has 72 top-level
declarations, 53 of them theorems or lemmas and 19 definitions. Every cited theorem is on `propext`,
`Classical.choice` and `Quot.sound` at most. Nineteen of the 53 are proved by `decide` (the fifteen
parameter-table and emptiness theorems and the four Theorem D arithmetic checks); `#print axioms` shows
eighteen of the 53 depending on no axiom at all — every `decide` theorem except `S8_sub_S8mod`, which
uses `propext` and `Quot.sound` — and the list is printed by `Check.lean`.

The residue step is stated as arithmetic, not as geometry, in `Segre/CameronLieblerPG48.lean` (the
block is the statement; the proof is in the file):

```lean
theorem residue_lemma (q m m' : ℤ) (hq : 0 < q) (C : ℚ) (a b : ℤ)
    (ha : (a : ℚ) = (q : ℚ) * m / (q + 1) + C) (hb : (b : ℚ) = (q : ℚ) * m' / (q + 1) + C) :
    (q + 1) ∣ (m - m') := by
```

That is the content the geometric lemma needs: if the sums of the solid parameters through two planes
are integers, then the two plane counts agree modulo q+1. The proof is Euclid's lemma against the
coprimality of q and q+1 (`IsCoprime.dvd_of_dvd_mul_left`).

The moment identities are stated as implications whose hypotheses are the tuple decompositions a
geometric proof supplies — U₁ = C²−S₂, T₂ = θ₃S₂+θ₂U₁, P₂ = ρS₂+θ₂U₁, and the four binder equations of
`global_fourth` — and whose conclusion is the printed formula. This is deliberate: the kernel checks
the algebra that the paper's displayed formulas assert, and does not pretend to check the incidence
counts that produce the decompositions. The gap is named in Section 1.3 and in the deposit's `STATEMENT_SHEET.md`.

The one projective-space count Mathlib supplies is the number of points (`Segre/Moments.lean`):

```lean
theorem projectiveLine_card (K W : Type*) [Field K] [Fintype K]
    [AddCommGroup W] [Module K W] [Finite W] (h : Module.finrank K W = 2) :
    Nat.card (Projectivization K W) = Nat.card K + 1 := by
  rw [Projectivization.card_of_finrank K W h]
  simp [Finset.sum_range_succ, Nat.add_comm]
```


Every declaration cited in this paper resolves at the pin; a sample, one per family:
`Segre/CameronLieblerPG48.lean:28` (`residue_lemma`), `:45` (`point_lemma`), `:55` (`theta2_dvd`),
`:253` (`sieve7`), `:266` (`sieve8`), `:296` (`XD`), `Segre/Moments.lean:42` (`global_solid_second`),
`:79` (`global_fourth`), `:119` (`projectiveLine_card`), `Segre/Farkas.lean:21` (`farkas_sound`),
`:104` (`theoremD_8`), `Segre/Bridge.lean:15` (`mem_R_iff`).

It is the rank-two case of Mathlib's general point-count theorem for projective spaces, which also gives
the point counts θ₂ and θ₃ of a plane and a solid directly. What the tree does not derive is the
incidence counts of the reduction — θ₂ lines through a point, ρ planes through a point in PG(4,q), the
solid–plane incidences — and building those would be a separate project.

### 9.1 Statement-by-statement coverage

The following is the inventory promised in §1.3, at the pin. "Partial" names the part that is in Lean
and the part that is not.

| result | declaration(s) | coverage |
|---|---|---|
| Theorem A (q = 7) | — | none: geometric |
| Theorem C (q = 8) | — | none: geometric |
| Theorem D(a)–(d) | `theoremD_7`, `theoremD_8`, `theoremD_9`, `theoremD_11` | partial: the list subtraction, not the certificates |
| Theorem B(a),(b) | — | none: geometric |
| Corollary 1.1 | — | none: follows from A, C and cited results |
| Lemma 2.1 | — | none: incidence counts of a subspace |
| Lemma 2.2 | `residue_lemma` | partial: the congruence step, not the existence of r or C+qr/(q+1) ∈ ℤ |
| Lemma 2.3 | `point_lemma` | partial: the algebra, not the range 0 ≤ n_P ≤ q+1 |
| Lemma 3.1 | `global_solid_second`, `global_solid_third`, `global_plane_second`, `global_plane_third`, `global_fourth` | partial: the conditioned moments, not the first-moment counts |
| Lemma 3.2 | — | none: geometric counting in the quotient PG(3,q) |
| Lemma 3.3 | `insolid_plane_second`, `insolid_point_second` | partial: the plane second moment and a rescaled point second moment |
| Definition 3.4 (Σ_q) | — | none: the system is described, not encoded |
| Lemma 3.5 (sieve) | `theta2_dvd`, `sieve7`, `sieve7_of_moment`, `sieve8`, `sieve8_of_moment` | partial: the arithmetic consequences of an assumed integer moment equation |
| Lemma 6.1(a) | `pg3_incident_degree` | partial: the final equality after substituting the degree formulas; (b),(c) not in Lean |
| Lemma 6.2 | — | none: geometric |
| Definition 6.3 (patterns) | — | none |
| Definition 6.4 (Π_q) | — | none |
| Lemma 6.5 | — | none |
| Proposition 6.6 | — | none: the certificates are checked by `check_gm.py` |
| Tables 1–7 | `triv_*`, `X7mod_eq`, `S7mod_table`, `R8_table`, `S8_table`, `S8_empty`, `X8mod_eq`, `S8mod_table`, `S8mod_empty`, `S8_sub_S8mod`, `X8b_eq`, `S8b_table`, `S8b_empty`, `XD_table`, `RD_table`, `S9D_table` | partial: the parameter and trivial-section tables, not the index-range columns or Table 6 |

One prose discrepancy was found and is recorded here. The proof of Lemma 3.1 compresses three facts
into one sentence: U₁ = C²−S₂, T₂ = θ₃S₂+θ₂U₁ and P₂ = ρS₂+θ₂U₁; the Lean statements separate them and
say so in their hypotheses. The printed γ and δ of Lemma 3.1(d) already are the simplified q⁶ and
−q³θ₃, and `ring` in `global_fourth` concludes the same identity from the four tuple decompositions.
No other discrepancy is recorded.

## 10. Verification

The pinned tree is commit `7f31cb206391a486438b058b0efc9b0b82c71913` on the local repository, built
against Lean 4.25.0 and Mathlib v4.25.0 at commit `1ccd71f89c`. `lake build` completes the target in 1489 jobs
(1490 with the check targets that `gate.sh` builds), exit 0, the four modules and the root import in the
default target.

| gate | result |
|---|---|
| `lake build` (default target) | 1489 jobs from the unpacked deposit (1490 with the check targets), exit 0, 4 modules + root |
| axioms of the 53 cited theorems | `propext`, `Classical.choice`, `Quot.sound` at most; eighteen of the 53 print none |
| `gate.sh` | `PASS (53 declarations, standard axioms only)` |
| sweep of every constant in a `Segre` module | 102 elaborated constants (definitions, theorems and their generated lemmas), 0 non-standard |
| `sorryAx` reachable | no |
| tree size | 626 lines in four modules + 4 in the root; 72 declarations (53 theorems, 19 definitions) |
| tamper suite | 6 of 6 planted defects rejected, tree restored byte-identically |
| conclusion mutations | 213 generated, 208 rejected; 5 survived, all numeral mutations on vacuous bounds (`S8_empty` 8→9, `S8mod_empty` 8→9, `S8b_empty` 8→9, `S8_sub_S8mod` range 9→10, `XD_sound` (q²+1)/2→(q²+2)/2), each classified by hand as equivalent or vacuous |
| hypothesis ablation | 39 ablated proofs fail the test, 0 hypotheses unused, 0 skipped |
| contradiction probe | 0 contradictory, 21 consistent, 32 statements without hypotheses |
| linter | 0 warnings in 4 files |
| layer 8 (satisfiability) | 35 of 53 certified (19 closed, 13 with hypothesis-free binders, 3 with hypotheses); 18 unresolved, recorded as unresolved and not as passed |
| layers 10–12 | 20 notions inventoried, 3 bridged by name and 17 with a prose definition or a bridge the heuristic does not name-match (Section 9 and `LAYER10_BRIDGES.md`); the 12 line anchors of §9 resolve; six review families, 131 findings dispositioned |
| layer 13 | blind re-formalisation: statement pairs compared |
| layer 14 | every declaration against the sentence citing it |
| layer 15 | prior-art claims with locators |

What was not re-run at the pin: the supplement's Python computations (they are the author's, and the
deposit ships their logs and the exact checkers); `viprchk` (not built here — the stored viprchk logs are
shipped and read); the CSDP/SCIP exact certificates beyond their stored checkers; the Filmus Lean tree
(read, not rebuilt: different toolchain). The Lean tree in this deposit was rebuilt from its own unpack
(Lean 4.25.0, Mathlib v4.25.0 at `1ccd71f89c`): `lake build` 1489 jobs, exit 0; `gate.sh` PASS with 102
constants swept and 18 axiom-free; and the tamper suite rejected 6 of 6 there.

## 11. Prior art and what is new

The search (9 December 2026) covered Mathlib at the pin `1ccd71f89c`, GitHub code search with and
without a language filter for `Cameron-Liebler`, `CameronLiebler` and the Grassmann-scheme phrases, the
full trees of PaperLib (`d81ba30`, 61 125 paths), atlas-lean (294 321 paths) and Filmus's
`grassmann-degree-one` (112 paths), the AFP, HOL Light, Rocq, Mizar and the arXiv API (33
Cameron–Liebler papers, none for q = 8), Zenodo, and the general web.

| result | status before this paper |
|---|---|
| Theorem A (q = 7) | proved in the author's note, Zenodo DOI 10.5281/zenodo.24845110, 4 December 2026; its proof uses the PG(3,7) parameter list. The proof here is independent of that list |
| the PG(3,7), PG(3,8) parameter lists | Gavrilyuk–Matkin, J. Combin. Des. 26 (2018), §5: obtained with Gurobi (16 319 s for x = 18 in PG(3,7), 175 442 s for x = 20 in PG(3,8)), **without certificates**. Here every excluded pair has an exact rational Farkas certificate, and linear programming alone suffices |
| Theorem C (q = 8) | not found |
| Theorem D(c), (d) (q = 9, 11) | not found; Gavrilyuk–Matkin leave PG(3,9) open |
| Corollary 1.1, q = 7 part | follows from Theorem A and Filmus's propagation lemmas (formalised in `YuvalFilmus/grassmann-degree-one`) and from D'haeseleer–Ihringer–Mannaert–Storme; not new |
| Corollary 1.1, q = 8 part | follows from Theorem C and the same propagation and affine results; not new |
| the Lean arithmetic core | not found in Mathlib, PaperLib, atlas-lean, the Filmus tree, the AFP, HOL Light or Rocq |
| `farkas_sound` | Farkas' lemma is classical; no matching rational certificate-soundness statement was found in Mathlib at the pin or in any Lean tree searched |

What this paper supplies: an exact certificate for every excluded parameter of the PG(3,7) and
PG(3,8) lists, and the observation that LP duality suffices for them; the PG(3,9) and PG(3,11)
lists, not found in the literature searched; Theorem D(c) and (d); Theorem C; the reduction of
Theorem B; the determination of which PG(3,8) exclusions the method needs; and the Lean formalisation
of the arithmetic core. No priority is claimed over the statement of Theorem A, over Corollary 1.1,
or over the two parameter lists.

Coverage limits: GitHub code search indexes default branches only; a private or fresh tree can be
missed; Zenodo is keyword-based; the AFP search page is JavaScript-only and topic pages were grepped
instead; Mizar and Metamath were checked through Wiedijk's list; paywalled and Chinese-language
literature was not searched.

## 12. Limits

The reduction (Theorem B) and the system Π_q are derived by hand. They are tested on real classes and
implemented a second time, but the second implementations check the code against the definitions, not
the derivations; the numerical statements of Sections 3, 6 and 7 have been checked by hand against
their informal counterparts, and an independent check of those derivations by a second reader remains
the main thing still missing before submission. The Lean tree does not formalise the geometric statements, the systems, or the certificate
checkers: it formalises the arithmetic they rest on, and Sections 1.3 and 9 say exactly which rows. The
PG(4,9) analogue of Theorem C is not settled: §8.1 restricts a class of PG(4,9) to the residues
{0,1,5,6} and records one partial run, not a proof; `q = 9` in this paper otherwise means Theorem D(c).

No priority is claimed anywhere. The contributions are the certificates, the two new lists (in the
sense of §11: not found in the literature searched), Theorem C, the reduction of Theorem B, the
analysis of which PG(3,8) exclusions are needed, and the formalised arithmetic core.

## 13. Acknowledgements and use of AI

A large-language-model AI assistant was used to write the Lean proofs and the Python checking scripts,
to run the prior-art searches, the numerical checks and the verification battery, and to draft this
paper. The research idea, the choice of problem and the direction of the work were the author's, and
the assistant worked under the author's direction throughout. The author reviewed the paper, checked
each numbered statement against its informal counterpart by hand, and takes responsibility for all
content. Every formalised statement is checked by the Lean kernel; where a numbered result has no Lean
formalisation, the paper says so in its verification section. The inventory itself is in §§1.3 and 9.

## References

* K. Aardal, C. A. J. Hurkens, A. K. Lenstra, *Solving a system of linear Diophantine equations with
  lower and upper bounds on the variables*, Math. Oper. Res. 25 (2000) 427–442.
* J. Bald, *Cameron–Liebler line classes in PG(3,7) at x = 18, 21, 24*, Zenodo (2026a),
  doi:10.5281/zenodo.24810797.
* J. Bald, *Cameron–Liebler line classes of PG(n,7), n ≥ 4, are trivial*, Zenodo (2026b),
  doi:10.5281/zenodo.24845110.
* A. A. Bruen, K. Drudge, *The construction of Cameron–Liebler line classes in PG(3,q)*, Finite Fields
  Appl. 5 (1999) 35–45.
* P. J. Cameron, R. A. Liebler, *Tactical decompositions and orbits of projective groups*, Linear
  Algebra Appl. 46 (1982) 91–102.
* K. K. H. Cheung, A. Gleixner, D. E. Steffy, *Verifying integer programming results*, IPCO 2017,
  LNCS 10328, 148–160.
* J. D'haeseleer, F. Ihringer, J. Mannaert, L. Storme, *Cameron–Liebler k-sets in AG(n,q)*, Electron. J.
  Combin. 28(4) (2021) #P4.11.
* K. Drudge, *Extremal sets in projective and polar spaces*, Ph.D. thesis, University of Western
  Ontario, 1998.
* L. Eifler, A. Gleixner, *A computational status update for exact rational mixed integer programming*,
  Math. Program. 197 (2023) 793–812.
* G. Farkas, *Theorie der einfachen Ungleichungen*, J. Reine Angew. Math. 124 (1902) 1–27.
* T. Feng, K. Momihara, Q. Xiang, *Cameron–Liebler line classes with parameter x = (q²−1)/2*,
  J. Combin. Theory Ser. A 133 (2015) 307–338.
* T. Feng, K. Momihara, M. Rodgers, Q. Xiang, H. Zou, *Cameron–Liebler line classes with parameter
  x = (q+1)²/3*, Adv. Math. 385 (2021) 107780.
* Y. Filmus, *Boolean degree one functions on the Grassmann scheme*, arXiv:2606.23465.
* Y. Filmus, F. Ihringer, *Boolean degree 1 functions on some classical association schemes*,
  J. Combin. Theory Ser. A 162 (2019) 241–270.
* A. L. Gavrilyuk, I. Matkin, *Cameron–Liebler line classes in PG(3,5)*, J. Combin. Des. 26 (2018)
  563–580; arXiv:1803.10442.
* A. L. Gavrilyuk, K. Metsch, *A modular equality for Cameron–Liebler line classes*, J. Combin. Theory
  Ser. A 127 (2014) 224–242.
* A. L. Gavrilyuk, I. Yu. Mogilnykh, *Cameron–Liebler line classes in PG(n,4)*, Des. Codes Cryptogr. 73
  (2014) 969–982.
* F. Ihringer, *The classification of Boolean degree 1 functions in high-dimensional finite vector
  spaces*, arXiv:2312.03975.
* A. K. Lenstra, H. W. Lenstra, Jr., L. Lovász, *Factoring polynomials with rational coefficients*,
  Math. Ann. 261 (1982) 515–534.
* K. Metsch, *The non-existence of Cameron–Liebler line classes with parameter 2 < x ≤ q*, Bull. London
  Math. Soc. 42 (2010) 991–996.
* T. Penttila, *Cameron–Liebler line classes in PG(3,q)*, Geom. Dedicata 37 (1991) 245–252.
