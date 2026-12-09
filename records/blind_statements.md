# Cameron–Liebler line classes of PG(n,7) and PG(n,8): a certified reduction to integer programs, with a  4 arithmetic core

*Final version, 2026-12-09. The prior-art gate returned REFRAME: Theorem A is the author's published
note and the PG(3,7) and PG(3,8) parameter lists are Gavrilyuk–Matkin's. Numbers from the  
[NAME]; layers 1–15 in the deposit.*

## Abstract

A Cameron–Liebler line class of the projective space PG(n,q) is a set of lines whose characteristic
vector lies in the row space of the point–line incidence matrix; equivalently it is a Boolean
degree-one function on the Grassmann graph. For n ≥ 4 only the trivial examples are believed to exist.
We prove that every Cameron–Liebler line class of PG(n,7) and of PG(n,8) with n ≥ 4 is trivial. About
PG(3,q) the proof uses published theorems only — the classification of classes with parameter at most
two, Metsch's non-existence theorem for 2 < x ≤ q, and the modular equality of Gavrilyuk and Metsch —
together with a new exact computation: for q = 7, 8, 9 and 11 we show that a non-trivial class of
PG(3,q) has its parameter in an explicit short list, by exhibiting a rational Farkas certificate for
each excluded value. The PG(3,7) and PG(3,8) lists confirm, with exactly checkable certificates, the
exclusions that Gavrilyuk and Matkin obtained with an uncertified integer program; the PG(3,9) and
PG(3,11) lists are new. The reduction from PG(4,q) to a finite set of integer feasibility problems is
due to this paper; every infeasibility is certified and checked in exact rational arithmetic, and no
floating-point result enters a proof. The arithmetic core — the residue and index steps, the size
sieve, the moment identities, the trivial-section tables, the parameter tables and the soundness of a
Farkas certificate — is  in  4 with : 4 modules, 630 lines, 53 declarations, all on
the three standard  or on none. Theorem A itself was proved in the author's earlier note; the proof
here is independent of the parameter list that note used, and no priority over the statement is claimed.

## 1. Introduction

### 1.1 The theorem

Let q be a prime power and n ≥ 3. A set L of lines of PG(n,q) is a *Cameron–Liebler line class* if its
characteristic vector lies in the row space, over the reals, of the point–line incidence matrix. For
n = 3 these are the classes of Cameron and Liebler and of Penttila; for general n they were introduced
by Drudge. They are exactly the Boolean degree-one functions on the Grassmann graph J_q(n+1,2). The
*trivial* classes are the empty set, a point-star, the set of lines of a hyperplane, the union of the two
with the point off the hyperplane, and their complements.

In PG(3,q) non-trivial classes exist for many q. For n ≥ 4 none is known, and it is conjectured that
there are none; the conjecture is known for q ≤ 5. Explicit small-dimensional results need, for the
given q, enough information about the classes of PG(3,q), and this is where the difficulty lies: PG(3,7)
and PG(3,8) have non-trivial classes, with parameters 25 and 27 respectively, and neither is classified.

The main statements are the following.

**Theorem A.** Let n ≥ 4. Every Cameron–Liebler line class of PG(n,7) is trivial.

**Theorem C.** Let n ≥ 4. Every Cameron–Liebler line class of PG(n,8) is trivial. Every Boolean
degree-one function on J₈(n′,k) with n′ ≥ 5 and 2 ≤ k ≤ n′−2 is trivial, and a Cameron–Liebler line
class of AG(n,8) is empty, the set of lines through a point, its complement, or the set of all lines.

**Theorem D.** Let L be a Cameron–Liebler line class of PG(3,q) with parameter x, 2 < x < q²−1.

* If q = 7, then x or 50−x lies in {18, 21, 24, 25}; if x = 18, every point lies on 1 mod 8 lines of L.
* If q = 8, then x or 65−x lies in {22, 25, 27, 28, 29, 31}.
* If q = 9, then x or 82−x lies in {26, 30, 32, 36, 37, 40, 41}.
* If q = 11, then x or 122−x lies in {37, 40, 41, 42, 45, 48, 49, 50, 53, 56, 57, 58, 61}.

The two consequences for Grassmann graphs and affine spaces follow from Theorem A or C together with
published results, and are not new.

### 1.2 What is 

The  development, [NAME] with the three modules added by this pipeline,
carries the arithmetic core of the paper and nothing else. In order:

* the integrality steps of the residue lemma ([NAME]) and of the index lemma ([NAME]);
* the Boolean second moment in scaled form ([NAME]) and the size sieve it implies
  ([NAME]), with the two instances [NAME], [NAME], [NAME], [NAME];
* the eight trivial solid sections of Table 1, verified symbolically in q against all seven in-solid
  identities ([NAME] to [NAME]);
* the parameter tables: [NAME], [NAME] (Table 2), [NAME], [NAME], [NAME],
  [NAME], [NAME], [NAME], [NAME], [NAME], [NAME] (Table 5), [NAME] (Table 4),
  [NAME] (the residues used in Table 4) and [NAME] (Remark 11.2);
* the algebraic core of the moment identities: [NAME], [NAME],
  [NAME], [NAME], [NAME] for Lemma 3.1; [NAME],
  [NAME] for Lemma 3.3; [NAME] for Lemma 7.1(a);
* the soundness of a Farkas certificate, in the form the paper uses: [NAME] for non-negative
  variables, [NAME] with two-sided row and variable bounds;
* the step from Proposition 7.6 to Theorem D, as four arithmetic facts [NAME], [NAME],
  [NAME], [NAME];
* one projective-space count from , [NAME]: a line of PG(3,q) has q+1 points;
* definition bridges between the executable tables and the paper's predicates: [NAME], [NAME],
  [NAME], [NAME], [NAME].

### 1.3 What is not 

Theorem A, B, C and D are geometric statements about classes of PG(n,q); none of them is stated in
. The counting identities of Section 3 are  only as the algebraic step from the tuple
decompositions to the printed formulas — the incidence counts that produce the decompositions are not in
. Lemma 2.1 (the counts in a subspace), Lemma 3.2 (the local moments at a point), the cubic
in-solid identity, Definitions 3.4, 7.3 and 7.4 (the systems Σ_q and Π_q), Lemmas 7.2 and 7.5, and
Proposition 7.6 itself (86 stored Farkas certificates, checked by a Python program in exact rational
arithmetic) have no  counterpart. Section 10 says this again with the reasons.

## 2. Setup and statements

Throughout, θ_d = (q^{d+1}−1)/(q−1). In PG(4,q) there are θ₄ points and θ₄ solids; a point is on θ₃
lines, on ρ = (q⁴−1)(q³−1)/((q²−1)(q−1)) planes and on θ₃ solids; a line is in θ₂ planes and θ₂
solids; a plane is in q+1 solids; a solid has θ₃ points and θ₃ planes; a plane has θ₂ points and lines.
For q = 7: θ₂ = 57, θ₃ = 400, θ₄ = 2801, ρ = 2850, and there are 140 050 lines and planes. For q = 8:
θ₂ = 73, θ₃ = 585, θ₄ = 4681, ρ = 4745, and there are 304 265 lines and planes.

Since the point–line incidence matrix of PG(n,q) has full row rank, a class L has unique weights c_P ∈ ℚ
with χ_L(ℓ) = Σ_{P∈ℓ} c_P for every line ℓ. Write c(U) = Σ_{P∈U} c_P and C = c(all points). For a
subspace U of dimension d ≥ 2, L ∩ Line(U) is a class of U with the restricted weights and
|L ∩ Line(U)| = θ_{d−1}c(U); for P ∈ U the number of lines of L through P inside U is
(θ_{d−1}−1)c_P + c(U).

In PG(4,q): |L| = θ₃C; a solid T meets L in a class of parameter x_T = c(T) ∈ ℤ; a plane π contains
m_π = (q+1)c(π) lines of L; a point P is on σ_P = (θ₃−1)c_P + C lines of L; and for P ∈ T, P ∈ π,

[NAME][NAME][NAME]

The *residue lemma* gives r ∈ {0,…,q} with m_π ≡ r mod q+1 for every plane π and C + qr/(q+1) ∈ ℤ; the
*index lemma* gives k_P ∈ ℤ with q(q+1)c_P = (q+1)k_P − r, and for P ∈ π, n_P^π = k_P + j_π ∈ [0,q+1].

A class with parameter x ≤ 2 in PG(3,q) is trivial; complements give x ≥ q²−1. Table 1 lists, for a solid section of each trivial type, the number of its points of each index and of its planes
of each type j; those distributions are what the eight theorems [NAME] … [NAME] check,
symbolically in q, against the seven identities of Lemma 3.3.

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

Known results on PG(3,q), used as hypotheses throughout: the modular equality of Gavrilyuk and Metsch,
C(x,2) + m(m−x) ≡ 0 mod q+1 for a plane with m lines of the class; Metsch's theorem, that there is no
class with 2 < x ≤ q; and Theorem D(b) for q = 8.

## 3. The reduction

### 3.1 The system

Fix q, a class L of PG(4,q) with residue r, and a finite set S containing all solid parameters. Put
c_k = ((q+1)k−r)/(q(q+1)) and γ_j = j + r/(q+1), the weight of a point of index k and the value c(π) of a
plane of type j, and S_i = Σ_P c_P^i. Then

[NAME][NAME][NAME]

These are the global moment identities. The proof expands x_T^i over i-tuples of points of T and
exchanges the sums; a tuple contributes once for every solid containing its span. The scaled form of the
q = 4 second moment, and the whole chain, are in [NAME]:

[code omitted]

The local moment identities at a point P, and the in-solid identities for a solid T and a plane π, are
the other two families. The system Σ_q(r,S,L) has non-negative integer unknowns n_k, N_x, M_j, a_{k,x},
b_{k,j}, e_{x,j} — points by index, solids by parameter, planes by line count, and the three kinds of
incident pairs by type — and the equations (E1)–(E6) of the paper: the totals, the global moments, the
pair counts, the local moments multiplied by n_k, the in-solid identities multiplied by N_x or M_j, and
the trivial-section rows. The coefficients are rational; each equation is scaled to coprime integers.

**Theorem B.** Let L be a class of PG(4,q) with residue r. (a) If every solid section of L is trivial,
then L is trivial. (b) If some solid section is non-trivial, then Σ_q(r,S_r,|L|), together with
Σ_{x non-trivial} N_x ≥ 1, has a non-negative integer solution.

Theorem B(b) is the definition of the unknowns read backwards. Theorem B(a) is a short geometric
argument: after complementation one may assume r = 1, every point has index in {0, 1, q, 1−q}, and the
three cases (some k_P = 1−q; some k_P = q; all k_P ∈ {0,1}) give the complement of a star, a star union
a hyperplane, and a hyperplane or everything.

### 3.2 The sieve

By the residue lemma, C = t − qr/(q+1) with t ∈ ℤ, so D := (q+1)C is an integer and |L| = θ₃C. Since
0 ≤ |L| ≤ θ₄θ₃/(q+1), there are 351 sizes for r ∈ {0,1} and 350 for 2 ≤ r ≤ 7 when q = 7 (2802 pairs), and
521 sizes for r ∈ {0,1} and 520 for each other residue when q = 8 (3122 pairs, the residues 0,1,3,4,6,7
being the only possible ones).

**Lemma 5.1.** For a class of PG(4,q) with D = (q+1)C: θ₂ | D(q+1−D). For q = 7, D ≡ 0, 8, 27 or 38 mod 57;
for q = 8, D ≡ 0 or 9 mod 73.

With w_P = q(q+1)c_P ∈ ℤ the Boolean second moment reads θ₂Σw_P² = qD((q+1)θ₃−D); since gcd(q,θ₂) = 1 and
(q+1)θ₃ ≡ q+1 mod θ₂, the divisibility follows. The  proof isolates the two steps: the scaled second
moment ([NAME]), and the divisibility from coprimality ([NAME]), then the two
instances [NAME], [NAME] by interval case analysis, and the compositions [NAME],
[NAME].

In the computation the sieve appears as an equation of Σ_q whose scaled right-hand side is not integral:
it removes 2604 of the 2802 pairs for q = 7 and 3034 of the 3122 for q = 8.

## 4. Certificates and exact arithmetic

### 4.1 Farkas certificates

For a system {l_i ≤ A_i z ≤ u_i, λ_j ≤ z_j ≤ μ_j} with integer data, a vector y of rationals is a Farkas
certificate if, with w_j = Σ_i y_i A_{ij},

[NAME][NAME][NAME]

Then no real z satisfies the system, because the left side is a lower bound and the right side an upper
bound for Σ_j w_j z_j. We obtain y from the dual ray of a floating-point LP, convert it to exact
rationals, and check the inequality in exact arithmetic; nothing from the floating-point solve is
trusted. The -checked form of the principle, in [NAME], is [NAME] for
non-negative variables and [NAME] for the two-sided form above:

[code omitted]

A tree whose internal nodes split an unknown, z_j ≤ s or z_j ≥ s+1, and whose leaves carry Farkas
certificates for the corresponding boxes is likewise an exactly checkable proof that the system has no
integer solution. A single certificate refutes 182 of the 2802 pairs for q = 7 and 76 of the 3122 for q = 8.

### 4.2 Bound tightening, lattices, VIPR

For the fourteen q = 7 and twelve q = 8 pairs whose LP relaxation is feasible we proceed in four steps.
First, tighten every variable bound by LP and prove every tightened bound by a Farkas certificate
(SoPlex in exact rational mode). Second, substitute the variables that become fixed. Third, compute an
integer solution of the remaining equations and a basis of the lattice of integer solutions of the
homogeneous system, reduced with LLL in the weighted norm Σz_j²/(μ′_j−λ′_j)²; the checker verifies that
the basis is saturated (all Smith invariants 1), which makes the parametrisation exact. Fourth, a small
exact branch and bound in the lattice coordinates writes a VIPR certificate, verified by the independent
checker [NAME], and [NAME] checks that each constraint of the certificate is one of the
bounds written in the new coordinates, over exactly those variables, all declared integer.

The systems are badly conditioned: coefficients reach 5·10¹⁰ and right-hand sides 3·10¹³. Floating-point
solvers proved unreliable in both directions: SCIP and HiGHS report infeasible LP relaxations that are
feasible in exact arithmetic, and floating-point branch and bound discards nodes whose relaxation is
feasible. In the proofs, floating point only chooses what to certify.

## 5. The case q = 7

By Metsch's theorem and the modular equality, a non-trivial class of PG(3,7) has x or 50−x in
{8, 9, 10, 13, 16, 17, 18, 21, 24, 25}; Table 2 lists the admissible solid parameters by residue, and the
 theorems [NAME] and [NAME] compute that table. Every residue r ∈ {0,…,7} is possible.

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
[NAME] re-checks the refutation of every one of the 2802 pairs, and with [NAME] set it also
runs [NAME] and the problem comparison itself.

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
Lemma 4.2 and Corollary 4.3 this passes to every J₇(a′,b′) with a′,b′ ≥ 2, a′+b′ ≥ 5; the affine
statement follows from Theorem A and D'haeseleer–Ihringer–Mannaert–Storme, Theorem 1.2.

The statement of Theorem A, and a proof that uses the Gavrilyuk–Matkin list of feasible parameters of
PG(3,7), is the author's earlier note. The proof above does not use that list: Theorem D(a) replaces it.
No priority over the statement is claimed, and this paper is a second, certificate-based proof.

## 6. Classes of PG(3,q): Theorem D

In this section L is a class of PG(3,q) with parameter x, so |L| = xθ₂. The *degree* of a point is the
number u_P of lines of L through it, the degree of a plane is the number w_π of lines of L in it, and
for P ∈ π, s(P,π) is the number of lines of L through P in π. Put Λ = (q+1)x + q²−1.

**Lemma 7.1.** (a) u_P = (q²+q)c_P + x, w_π = (q+1)c(π), s(P,π) = qc_P + c(π); hence
u_P + w_π = x + (q+1)s(P,π) for P ∈ π. (b) A line ℓ meets exactly (q+1)x + (q²−1)χ_L(ℓ) lines of L other
than ℓ; hence Σ_P u_P = Σ_π w_π = (q+1)|L| and Σ_P u_P(u_P−1) = Σ_π w_π(w_π−1) = |L|Λ. (c) There is
ν ∈ R_q(x) with u_P ≡ ν and w_π ≡ x−ν mod q+1 for all P and π.

Part (a) is [NAME] in the  tree. The *patterns* are the matrices t_{ij} of line
counts through a point of a line in a plane through it: t_{ij} = qc_{P_i} + c(π_j) − χ, the rows and
columns being the q+1 points and planes on ℓ. Choosing the minimal row gives t_{ij} = α_i + β_j with
non-negative integers α, β, min α = 0 and max α + max β ≤ q; the degrees become
u_{P_i} = χ + (q+1)α_i + B and w_{π_j} = χ + A + (q+1)β_j, and the pattern conditions become
A + B = x + (q−1)χ, B + χ ≡ ν mod q+1, and one quadratic equation that depends on χ.

The system Π_q(x,ν) has unknowns p_u, h_w, f_{u,w}, z_τ — points and planes by degree, incident pairs by
their two degrees, and lines by pattern — and the five groups of equations (Π1)–(Π5): the totals and two
moments for points and planes; the count of lines in and outside L; the incidence counts of points and
planes with lines of each pattern, split by χ; the flag counts; and the local plane sums at a point and a
plane. Lemma 7.5 says that the numbers read off a class satisfy Π_q(x,ν).

**Proposition 7.6.** In each of the following cases Π_q(x,ν) has no non-negative real solution for any
ν ∈ R_q(x): q = 7 and x ∈ {8,9,10,13,16,17}; q = 8 and x ∈ {9,10,11,13,16,18,19,20}; q = 9 and
x ∈ {10,12,16,17,20,21,22,25}; q = 11 and x ∈ {13,16,17,18,21,24,25,26,29,32,33,34}. Moreover Π₇(18,5)
has no non-negative real solution.

For each pair the supplement stores a Farkas certificate with integer multipliers for the bounds
0 ≤ p_u, h_w ≤ θ₃, 0 ≤ f_{u,w} ≤ θ₂θ₃, 0 ≤ z_τ ≤ (q²+1)θ₂. [NAME] rebuilds Π_q(x,ν) from scratch,
verifies each certificate in exact rational arithmetic, and checks that every pair listed has one; 86
certificates in all. For q = 7 the 13 certificates use 6 to 57 equations with multipliers of at most 66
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

: Theorem D by order: every pair (x,ν) is either refuted by an exact Farkas certificate or has an exactly checked feasible LP relaxation.

*Proof of Theorem D.* Let 2 < x < q²−1. Replacing L by its complement, which has parameter q²+1−x, we may
assume x ≤ (q²+1)/2, and x > q by Metsch. By Lemma 7.1(c), R_q(x) is non-empty; the parameters with
q < x ≤ (q²+1)/2 and R_q(x) non-empty are Table 4. By Lemma 7.5, Π_q(x,ν) has a non-negative integer
solution, so Proposition 7.6 excludes the listed parameters, and for q = 7 and x = 18 the residue ν = 5;
as R₇(18) = {1,5}, ν = 1. The arithmetic step from the proposition to the four lists is in , in
[NAME]:

[code omitted]

That Table 4 contains only what the modular equality allows is [NAME]; that the tables' parameters
satisfy the congruence is [NAME] and [NAME].

Two independent checks accompany the proposition: a second implementation of Π_q ([NAME])
builds the same patterns for all 87 pairs from the definitions and accepts all 86 certificates, and on
real classes — the two known x = 25 classes of PG(3,7), a class with x = 5 in PG(3,3) and its
complement, five trivial classes — every row of Π_q is checked exactly ([NAME]). The
parameter lists of Proposition 7.6 are also confirmed on the real classes.

## 7. The case q = 8

By Metsch's theorem and Theorem D(b), the parameters of non-trivial classes of PG(3,8) lie in X₈ ∪ (65−X₈)
with X₈ = {13, 22, 25, 27, 28, 29, 31}. The modular equality gives Table 5, and the residues 2, 5 and 8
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

The  theorems
[NAME] and [NAME] compute this table and the emptiness, with x = 13 admitted; [NAME] shows
that admitting 13 is the same as dropping exactly the seven exclusions the proof needs.

Of the 3122 pairs, the sieve removes 3034; a single Farkas certificate refutes 76; and the twelve pairs
of Table 6 have feasible LP relaxations and are refuted by the four steps. About 270 bounds are
tightened for each of the eight pairs with r ∈ {0,1}, of which 204 to 212 of the 265 unknowns become
fixed, leaving a lattice of dimension 2 or 3; for the four pairs with r ∈ {4,6}, 235 bounds are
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
complementation, and [NAME] checks that every constraint of a certificate is implied by a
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
Section 4.2. For x = 13 all six open pairs are infeasible, with certificates; this is why 13 can be
admitted. For each of the other seven the system has a non-negative integer solution for some pair. So
none of these seven exclusions can be dropped from the proof of Theorem C without strengthening Σ₈, and
the published theorems on PG(3,8) do not suffice for this method: with them alone the system has an
integer solution at (1, 90155), and without only the four exclusions 9, 10, 13, 16 at (4, 147095). These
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



[Removed: sections on the  and the verification.]

## 11. Prior art and what is new

The search (9 December 2026) covered  at the pin [NAME], GitHub code search with and
without a language filter for [NAME], [NAME] and the Grassmann-scheme phrases, the
full trees of PaperLib ([NAME], 61 125 paths), atlas- (294 321 paths) and Filmus's
[NAME] (112 paths), the AFP, HOL Light, Rocq, Mizar and the arXiv API (33
Cameron–Liebler papers, none for q = 8), Zenodo, and the general web.

| result | status before this paper |
|---|---|
| Theorem A (q = 7) | proved in the author's note, Zenodo DOI 10.5281/zenodo.24845110, 4 December 2026; its proof uses the PG(3,7) parameter list. The proof here is independent of that list |
| the PG(3,7), PG(3,8) parameter lists | Gavrilyuk–Matkin, J. Combin. Des. 26 (2018), §5: obtained with Gurobi (16 319 s for x = 18 in PG(3,7), 175 442 s for x = 20 in PG(3,8)), **without certificates**. Here every excluded pair has an exact rational Farkas certificate, and linear programming alone suffices |
| Theorem C (q = 8) | not found |
| Theorem D(c), (d) (q = 9, 11) | not found; Gavrilyuk–Matkin leave PG(3,9) open |
| Corollary 1.1 | follows from Theorem A and Filmus's propagation lemmas ( in [NAME]) and from D'haeseleer–Ihringer–Mannaert–Storme; not new |
| the  arithmetic core | not found in , PaperLib, atlas-, the Filmus tree, the AFP, HOL Light or Rocq |
| [NAME] | Farkas' lemma is classical; **not** in  at the pin and not in any  tree searched |

What is new in this paper: the certified proof of the PG(3,7) and PG(3,8) exclusions, and the
observation that LP duality suffices for them; Theorem D(c) and (d); Theorem C; the reduction of
Theorem B; the exact determination of which PG(3,8) exclusions the method needs; and the 
 of the arithmetic core. No priority is claimed over the statement of Theorem A, over
Corollary 1.1, or over the two parameter lists.

Coverage limits: GitHub code search indexes default branches only; a private or fresh tree can be
missed; Zenodo is keyword-based; the AFP search page is JavaScript-only and topic pages were grepped
instead; Mizar and Metamath were checked through Wiedijk's list; paywalled and Chinese-language
literature was not searched.

## 12. Limits

The reduction (Theorem B) and the system Π_q are derived by hand. They are tested on real classes and
implemented a second time, but the second implementations check the code against the definitions, not
the derivations; an independent human check of Sections 3, 6 and 7 is the main thing this draft still
needs. The  tree does not formalise the geometric statements, the systems, or the certificate
checkers: it formalises the arithmetic they rest on, and Section 10 says exactly which rows. The q = 9
case is not settled: Remark 11.2 records four residues and one partial run, not a proof.

The paper claims no first-ness anywhere. It claims certified proofs, two new parameter lists, one new
triviality theorem and a  arithmetic core.

## 13. Acknowledgements and use of AI

A large-language-model AI assistant was used to write the  proofs and the Python checking scripts,
to run the prior-art searches, the numerical checks and the verification battery, and to draft this
paper. The research idea, the choice of problem and the direction of the work were the author's, and
the assistant worked under the author's direction throughout. The author reviewed the paper, checked
each numbered statement against its informal counterpart by hand, and takes responsibility for all
content. Every  statement is checked by the  ; where a numbered result has no 
, the paper says so in its verification section.

