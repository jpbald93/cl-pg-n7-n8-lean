You are an independent referee for a mathematics paper that carries a partial Lean 4 formalisation. You have not seen any earlier review of this paper. Judge the text in front of you on its own terms and be adversarial; do not praise and do not summarise the paper.

Return findings, not a rewrite. For each finding give exactly: an id (F1, F2, ...), a severity (BLOCKER, MAJOR, MINOR), the location (section number and the exact quoted sentence, or `File.lean:line`), what is wrong, and the minimal correction. Report only things that are actually wrong or materially misleading; if something is correct, say nothing about it.

Check in this order.

1. INTERNAL STATEMENT APPARATUS (most important).
   Build a complete inventory of the paper's numbered results — theorems, corollaries, propositions, lemmas, definitions, remarks — and of every numbered cross-reference in the text. Then verify:
   (a) every "Theorem N.M", "Corollary N.M", "Proposition N.M", "Lemma N.M", "Definition N.M", "Remark N.M" cited anywhere resolves to a statement that is actually printed in the paper;
   (b) every printed statement has exactly one number, and every reference uses that number — no two distinct statements share a number, no reference names a statement of a different kind or a different content;
   (c) there is no residual numbering from an earlier draft (for example a "Lemma 5.1" inside Section 3, or a "Proposition 7.6" inside Section 6);
   (d) the lists of unformalised results in Sections 1.3 and 9 agree with each other, with STATEMENT_SHEET.md and with the verification table in Section 10.
   List every dangling, duplicated, mismatched or stale reference individually, with the exact quote.

2. STATEMENT-TO-CODE. For every numbered statement that has a Lean counterpart, does the prose statement match what the cited declaration actually says — hypotheses, quantifiers, conclusion? Name every mismatch, including prose that claims the kernel proves more or less than it does.

3. MATHEMATICS. Check the proofs and displayed identities: are the hypotheses sufficient, is any step circular, is any displayed formula wrong as a polynomial identity? Recompute the small arithmetic from the paper's own definitions: the theta and line/plane counts, the certificate counts, and several parameter-table entries against the modular equality and Metsch's bound. Verify at q = 2 or 3 by hand where cheap.

4. NUMBERS. Are the counts in the text and tables consistent with each other, with NUMBERS.md, with STATEMENT_SHEET.md and with VERIFICATION.md? Flag any number stated twice with different values.

5. CLAIMS AND SCOPE. Does any sentence claim more than the evidence given — priority, novelty, "certified", "kernel-checked", "complete", "new"? The prior-art gate returned REFRAME, so no priority may be claimed. Quote it. Is any hypothesis unsatisfiable, is any result stated for a range where it is empty, and does the paper say clearly which numbered results have no Lean counterpart?

6. RECORD FILES. Flag any statement in STATEMENT_SHEET.md, VERIFICATION.md or NUMBERS.md whose numbering or content no longer matches the paper. These files are records, not authority; where they disagree with the paper, the paper's own numbering is what matters, but the disagreement must be reported.

End with a line "MOST IMPORTANT:" followed by the ids of the three findings that most need fixing, and a one-line verdict (ACCEPT, MAJOR REVISION, or REJECT). Write in British English.

Your particular strength is the statement-to-code axis; still perform all six checks.

=== MATERIALS ===

NOTE ON THIS REVISION. This is a revision of a paper you have not seen. It is a verification release: the
mathematical results, statements and proofs are unchanged; what changed is the verification apparatus and
every number that depends on it. Since the last version:
  (i) the pinned Lean commit moved from `dbdce529...` to `db5d6f5674c83b8642b89d773ac1143e8e109c17`, because
      four statements with vacuous bounds (`S8_empty`, `S8mod_empty`, `S8b_empty`, `S8_sub_S8mod`) and two
      weakened inequalities (`XD_sound`, `nine_points`) were restated; the conclusion-mutation suite is now
      reported as 260 generated / 260 rejected / 0 survived (it was 248 / 242 / 6);
  (ii) the DRAT proofs behind the 1 414-formula re-run of Marshall's computation are now converted to LRAT
      and checked by `cake_lpr`, the CakeML LPR checker, and §11 says so instead of naming drat-trim;
  (iii) the three verification-table rows 13, 14 and 15 now state their results instead of naming a method;
  (iv) §11's "what was not re-run" paragraph was replaced: the supplement's V1-V8 validations, `viprchk` on
      the 24 lattice and 5 exact certificates, and the Filmus Lean tree rebuild were all re-run, with one
      exception stated in the text (the author's positive control at the size of Line(H) for q = 8 has no
      shipped script);
  (v) the cross-machine determinism claim is now total (all 1 414 formula hashes compared) rather than sampled;
  (vi) tree size, line anchors, gate/job counts and the "constants swept" count were updated to the new pin.

Review the whole text with the same six checks. Give the changed verification material particular
attention: that every count in §11 and the abstract matches the records and the new pin; that the three
filled table rows state what their records actually say; that the LRAT/cake_lpr sentence claims no more
than a formally verified checker on those 1 414 proofs licenses; that the one un-re-run validation is
stated plainly and not smuggled back as a claim; that the shifted `:NN` line anchors in §10 match the pinned
sources; and that restating the four vacuous statements did not silently strengthen, weaken or alter any
statement the surrounding text relies on. Also check that §1.3, §10.1, §11, §13, STATEMENT_SHEET.md,
VERIFICATION.md and NUMBERS.md agree with each other after the changes.


===== PAPER.md (the full text, markdown source of the typeset paper, 28 pages) =====

# Cameron–Liebler line classes of PG(n,7) and PG(n,8): exact certificates and a Lean 4 arithmetic core

*Final version, 2026-12-11. The prior-art gate returned REFRAME: Theorem A is the author's published
note and the PG(3,7) and PG(3,8) parameter lists are Gavrilyuk–Matkin's. Numbers from the pinned commit
`db5d6f5674c83b8642b89d773ac1143e8e109c17`; layers 1–15 in the deposit.*

## Abstract

A Cameron–Liebler line class of PG(n,q) is a set of lines whose characteristic vector lies in the row
space of the point–line incidence matrix, equivalently a Boolean degree-one function on the Grassmann
graph. For n ≥ 4 only the trivial examples are believed to exist.
We prove that every Cameron–Liebler line class of PG(n,7) and of PG(n,8) with n ≥ 4 is trivial. About
PG(3,q) the proof uses published theorems only — the classification of classes with parameter at most
two, Metsch's theorem and the Gavrilyuk–Metsch modular equality —
with an exact computation: for q = 7, 8, 9, 11 we show a non-trivial class of
PG(3,q) has its parameter in a short list, with a rational Farkas certificate for each excluded Metsch or modular candidate. The PG(3,7) and PG(3,8) lists confirm with explicit certificates the
exclusions Gavrilyuk and Matkin obtained with an uncertified integer program; the PG(3,9) and
PG(3,11) lists were not found in the literature searched (§12). For q = 9, assuming Marshall's computation (2026) that PG(3,9) has no set of type (2,5), every
Cameron–Liebler line class of PG(n,9), n ≥ 4, is trivial unless PG(3,9) realises a class with parameter 36 or 46 and one with 37 or 45
(Theorem F); without it a class of PG(3,9) with parameter 32 remains (Theorem E). The surviving counting systems are
cut down by a certified line–flag system. The reduction from PG(4,q) to integer feasibility problems is derived by hand and not certified; every claimed infeasibility is certified in exact rational arithmetic, and no
floating-point result enters a proof. The arithmetic core — the residue and index steps, the size
sieve, the moment identities, the trivial-section and parameter tables, the soundness of a Farkas
certificate, the q = 9 tables and the arithmetic of the Marshall rows — is formalised in Lean 4 with
Mathlib: 4 modules, 728 lines, 63 theorems (85 declarations), all on the three standard axioms or on none. Theorem A is proved in the author's earlier note (Bald 2026b); the proof here is
independent of its parameter list, and no priority over the statement is claimed.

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
* the Boolean second moment in scaled form (`second_moment_scaled`) and the divisibility it implies
  once Σw_P² is known to be an integer (`theta2_dvd`), with the two instances `sieve7`,
  `sieve7_of_moment`, `sieve8`, `sieve8_of_moment` (compositions of `theta2_dvd` with `sieve7`,
  `sieve8`);
* the eight trivial solid sections of Table 1, verified symbolically in q against the five in-solid
  identities of Lemma 3.3 and the point and plane totals (`triv_r1_x1` to `triv_r0_xq2m1`);
* the parameter tables: `X7mod_eq`, `S7mod_table` (Table 2); `R8_table`, `S8_table`, `S8_empty` (the
  table without x = 13); `X8mod_eq`, `S8mod_table`, `S8mod_empty`, `S8_sub_S8mod` (the auxiliary Metsch/modular lists,
  before the seven exclusions of Theorem D(b)), `X8b_eq`, `S8b_table`, `S8b_empty` (Table 5, with x = 13
  and 52 admitted); `XD_table` (the second column of
  Table 4); `RD_table` (the residues of the eight q = 8 parameters and of (7,18), with R₇(18) = {1,5});
  `S9D_table` (§9); and, for the q = 9 reduction, `S9E_table`, `S9F_table`, `S9G_table`, `sieve9`,
  `sieve9_of_moment` (§9);
* the arithmetic of the Marshall rows of Lemma 9.2: `line_sum_mod3` (the index sum on a line modulo 3),
  `lineTypes9` and `marshallPairs9` with their tables, `B_bound` and `nine_points` (§9.3);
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

Theorem A, B, C, D, E, F and Corollary 1.1 are geometric or combinatorial statements about classes of PG(n,q);
none of them is stated in Lean. Theorem E is represented only by the residue table `S9F_table` and the mod-91 sieve (`sieve9`,
`sieve9_of_moment`), with `S9E_table` an auxiliary table not used in the proof; Theorem F adds the residue
table `S9G_table` and the arithmetic of the rows of Lemma 9.2
(`line_sum_mod3`, `lineTypes9_marshall`, `marshallPairs9_table`, `B_bound`, `nine_points`). The line–flag
system, the bound display and their certificates are not formalised. The counting identities of Section 3 are formalised only as the algebraic
step from the tuple decompositions stated and named in §10 to the printed formulas, so the first-moment counts that
produce the decompositions are not in Mathlib. Ten numbered results are covered only in part:
Lemma 2.2 (the congruence step, not the existence of r or the integrality of C + qr/(q+1)), Lemma 2.3
(the algebra, not the range 0 ≤ n_P ≤ q+1), Lemma 3.1 (the conditioned moment identities, not the
first-moment counts), Lemma 3.3 (the plane second moment and a rescaled point second moment, not the
remaining identities), Lemma 3.5 (the arithmetic consequences of an assumed integer moment equation),
and Lemma 6.1(a) (the final equality after substitution, not the three degree formulas). Theorem D is the
seventh partial entry (the four list subtractions are formalised, the certificates are not); Theorem E is
the eighth (the residue tables and the sieve, not the line–flag systems or their certificates);
Theorem F is the ninth (the residue table and the arithmetic of the Marshall rows, not the geometric parts
of the system); Lemma 9.2 is the tenth (the arithmetic only); and the table row of §10.1 is partial in the same sense: Tables 1, 2, 4 and 5 contribute their
parameter columns only, and Tables 3 and 6–10 have no Lean counterpart. Lemma 2.1,
Lemma 3.2, Definition 3.4 (the system Σ_q), Lemma 6.2, Definitions 6.3 and 6.4 (patterns and the system
Π_q), Lemma 6.5, Proposition 6.6 itself (79 stored Farkas certificates, plus seven validation
certificates for q = 4 and q = 5, all checked by a Python program in exact rational arithmetic), and the
Remarks 9.1 and 9.4 have no Lean counterpart. Section 10 gives the statement-by-statement inventory and names every declaration that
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

Proof. The first four are the same Boolean second-moment argument in PG(3,q) and PG(2,q). For the others expand c(π)^i over tuples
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
and Table 1 these satisfy Σ_q(r,S,|L|), with a_{k,x} and b_{k,j} vanishing outside the ranges of
Definition 3.4 and Lemma 2.3.
Every solid parameter lies in S_r = {x : r ∈ R_q(x)}, where R_q(x) ⊆ {0,…,q} is the set of residues for
which the signed congruence of Gavrilyuk and Metsch holds at x (computed by the executable `R`), by the
modular equality applied to the solid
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
the basis lies in the kernel (AQ = 0), that it is saturated (all Smith invariants 1), that its rank is the
nullity of the constraint matrix, and that the particular solution lies in the affine solution set, which
together make the parametrisation exact. This step applies to the twelve q = 7 pairs of Table 3 and the
twelve q = 8 pairs of Table 6; the other two of the fourteen q = 7 pairs have no integer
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
have feasible LP relaxations. Two of them, (2,66900) and (7,73150), have no integer solution at all:
a rational vector y with 34, respectively 40, non-zero entries has yA integral and yb not. For the other
twelve the lattice has dimension 25 or 30, and the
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

Two independent checks accompany the proposition, and both ship in the supplement's `check/` directory: a
second implementation of Π_q (`check/pi_indep.py`) builds the same patterns for all 87 pairs of the
certificate files from the definitions and accepts all 86 certificates, and on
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
Section 4.2. For x = 13 all twelve open pairs (six up to complementation) are infeasible, with certificates; this
is why 13 can be admitted. For each of the other seven the system has a non-negative integer solution for some pair. So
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

## 9. Towards q = 9

By Theorem D(c), a non-trivial solid section of a class of PG(4,9) has parameter x or 82−x in
{26, 30, 32, 36, 37, 40, 41}. Two further facts are formalised: with these seven values and their
complements only the residues 0, 1, 5 and 6 are possible (`S9D_table`), and the size sieve reads
D ≡ 0, 10, 49, 52 (mod 91) (`sieve9`, `sieve9_of_moment`), where D = 10C and C is the parameter of the
class. Throughout this section the systems carry the row $\sum_{x\text{ non-trivial}}N_x\ge 1$ of
Theorem B(b): the class has a non-trivial solid section, and the empty class is not among the pairs below.
A certificate for the system without that row certifies the system with it, so the checker imposes it only at
the sizes at which a trivial class would otherwise be a solution, and the verdicts below are for the systems
with the row.

For each of the four residues the sieve, single Farkas certificates and small branch-and-bound trees
refute all but four of the 738 or 739 sizes. The surviving pairs are (0,L) with L ∈ {287820, 298480,
299300, 309960}, (5,L) with L ∈ {325130, 335790, 336610, 347270}, and their complements (1, 605242−L)
and (6, 605242−L). Unlike the cases q = 7 and q = 8, the system Σ₉ has a non-negative integer solution
at each of the eight pairs with r ∈ {0,5}; Table 8 gives the point and solid counts (all unknowns are
in the supplement, `q9_intsol.py`, and `check_solutions.py` checks every row in exact arithmetic).
These are solutions of the counting system, not classes.

| $(r, |L|)$ | points by index | solids by parameter |
|---|---|---|
| $(0, 287820)$ | $n_{-1}=3321$, $n_0=820$, $n_2=3240$ | $N_0=1$, $N_{36}=4920$, $N_{45}=2460$ |
| $(0, 298480)$ | $n_{-4}=1$, $n_0=6724$, $n_5=656$ | $N_0=81$, $N_{40}=820$, $N_{41}=6480$ |
| $(0, 299300)$ | $n_0=6724$, $n_5=657$ | $N_0=81$, $N_{41}=7300$ |
| $(0, 309960)$ | $n_{-1}=3240$, $n_0=820$, $n_2=3321$ | $N_0=1$, $N_{36}=2460$, $N_{45}=4920$ |
| $(5, 325130)$ | $n_{-1}=2501$, $n_2=4880$ | $N_{41}=4880$, $N_{50}=2501$ |
| $(5, 335790)$ | $n_{-4}=1$, $n_{-1}=2460$, $n_2=4920$ | $N_{41}=3240$, $N_{45}=820$, $N_{50}=3321$ |
| $(5, 336610)$ | $n_{-1}=2460$, $n_2=4920$, $n_5=1$ | $N_{41}=3240$, $N_{46}=820$, $N_{50}=3321$ |
| $(5, 347270)$ | $n_{-1}=2420$, $n_2=4961$ | $N_{41}=2420$, $N_{50}=4961$ |

: Integer solutions of Σ₉ at the open pairs with r ∈ {0,5}: point and solid counts only; all unknowns are in the supplement.

The solutions point at geometry the counting cannot see. At (0,299300) the point indices are 0 and 5;
a line would have index sum 5β ∈ {0,9}, so no line can carry a point of index 5. At (5,325130) and
(5,347270) the indices are −1 and 2, and a line's index sum 3β−10 ∈ {5,14} forces every line to meet
the 2501, respectively 2420, points of index −1 in 2 or 5 points: such a set would be a set of type
(2,5) with respect to the lines of PG(4,9). By Tallini Scafati's theorem (1967) such sets exist only for
$q$ an odd square and have exactly these two sizes in PG(4,9) (see also Kurz, Landjev, Pavese and
Rousseva 2023); none is known, and Marshall (2026, not yet refereed) reports a computer proof that PG(3,9)
has none; its computation is re-run independently in §11. At (0,287820) and (0,309960) one solid H₀ contains no line of the class,
and the points of index 2 outside H₀ meet every line outside H₀ in 3 or 6 points — an affine set of
type (3,6) in AG(4,9) = PG(4,9) \ H₀.

### 9.1 The line–flag system

To use the line condition we extend the system by line types. Let $q$, $r$, $S$, $L$ and $C=L/\theta_3$ be as
in Definition 3.4 and $\sigma_k=(\theta_3-1)c_k+C$, the number of lines of the class through a point of
index $k$. It is an integer in $[0,\theta_3]$, and we set $n_k=0$ outside that range. Since
$\chi_L(\ell)=\sum_{P\in\ell}c_P$ and $q(q+1)c_P=(q+1)k_P-r$, every line satisfies

$$\sum_{P\in \ell} k_P \;=\; r + q\,\chi_L(\ell).$$

A line type is a multiset $t$ of $q+1$ admissible indices with sum $r+q\chi$, $\chi\in\{0,1\}$ (for
$\chi=1$ all $\sigma_k\ge 1$; for $\chi=0$ all $\sigma_k\le\theta_3-1$). Let $\ell$ have type $t$ and let
$T\supset\ell$ be a solid with parameter $x$. In the class $L\cap\mathrm{Line}(T)$ of $T$ the point $P$
has degree $(q+1)k_P-r+x$ (the solid-degree formula of §2 with Lemma 2.3) and the plane $\pi$ has degree
$(q+1)j_\pi+r$ (Lemma 2.3 and the definition of the plane type $j_\pi$). The pattern of $\ell$ in $T$ (the equations of Lemma 6.2) has
$\alpha_i=k_i-\min t$ and $\beta_\pi=((q+1)j_\pi+r-\chi-A)/(q+1)$ for the $q+1$ planes $\pi$ of $T$
through $\ell$, where $A=\sum\alpha_i$. Condition (P2) holds by the index-sum identity, with
$\sum_\pi\beta_\pi=B:=(q+1)\min t-r+x-\chi$; condition (P3) is an independent constraint, and it fixes
the value $\sum_\pi\beta_\pi^2=:B_2$ used in the system.

We add to $\Sigma_q(r,S,L)$ the unknowns $\ell_t$ (lines of type $t$), $\mu_{t,x}$ (pairs: line of type
$t$, solid of parameter $x$ through it), $\lambda_{t,j}$ (pairs: line, plane of type $j$ through it) and
$\nu_{t,x,j}$ (flags line $\subset$ plane $\subset$ solid), restricted to the combinations allowed by
Lemma 2.3 and by $0\le\beta\le q-\max\alpha$, $B\ge 0$, $B_2\in\mathbb{Z}_{\ge 0}$. Four further
bounds are imposed, and both implementations use them: a point on a line of the class has degree at least 1
and $n_P^\pi\ge 1$ in a plane through that line; a point on a line that is not in the class has degree at most
$\theta_2-1$ and $n_P^\pi\le q$ in a plane through that line. Write
$s_t=\sum_{k}m_k(t)\sigma_k-(q+1)\chi$, the sum over the distinct admissible indices $k$ and their
multiplicities $m_k(t)$ in $t$, for the number of class lines other than $\ell$ that meet a line of type
$t$. The equations are

$$\sum_{\chi(t)=1}\ell_t = L,\qquad \sum_{\chi(t)=0}\ell_t = \#\text{lines}-L,$$

$$\sum_t m_k(t)\,\ell_t = \theta_3 n_k,\qquad \sum_{\chi(t)=1} m_k(t)\,\ell_t = \sigma_k n_k,$$

$$\sum_x \mu_{t,x} = \theta_2 \ell_t,\qquad \sum_j \lambda_{t,j} = \theta_2 \ell_t,$$

$$\sum_x \theta_2 x\,\mu_{t,x} = (\theta_2\chi + q s_t + L - \chi)\,\ell_t,\qquad
\sum_j ((q+1)j + r)\,\lambda_{t,j} = (\theta_2\chi + s_t)\,\ell_t,$$

$$\sum_x \nu_{t,x,j} = (q+1)\lambda_{t,j},\qquad \sum_j \nu_{t,x,j} = (q+1)\mu_{t,x},$$

$$\sum_j \beta\,\nu_{t,x,j} = B\,\mu_{t,x},\qquad \sum_j \beta^2\,\nu_{t,x,j} = B_2\,\mu_{t,x},$$

$$\sum_t \mu_{t,x} = (q^2+1)\theta_2 N_x,\qquad \sum_{\chi=1}\mu_{t,x} = x\theta_2 N_x,$$

$$\sum_t m_k(t)\,\mu_{t,x} = \theta_2 a_{k,x},\qquad \sum_{\chi=1} m_k(t)\,\mu_{t,x} = ((q+1)k-r+x)\,a_{k,x},$$

$$\sum_t \lambda_{t,j} = \theta_2 M_j,\qquad \sum_{\chi=1}\lambda_{t,j} = ((q+1)j+r)\,M_j,$$

$$\sum_t m_k(t)\,\lambda_{t,j} = (q+1)\,b_{k,j},\qquad \sum_{\chi=1} m_k(t)\,\lambda_{t,j} = (k+j)\,b_{k,j},$$

$$\sum_t \nu_{t,x,j} = \theta_2 e_{x,j},\qquad \sum_{\chi=1}\nu_{t,x,j} = ((q+1)j+r)\,e_{x,j}.$$

The equation for $\sum_x \theta_2 x\,\mu_{t,x}$ counts the pairs (line $m$ of the class, solid through
$\ell$ and $m$): $\theta_2$ solids for $m=\ell$, $q+1$ if $m$ meets $\ell$, one if $m$ is skew to
$\ell$. The equation for $\sum_j((q+1)j+r)\lambda_{t,j}$ counts the class lines in the planes through
$\ell$. We call the result the line–flag system. For $q=9$ the instances reported in Tables 9 and 10 have 29 000 to
43 000 unknowns; the counts there include the point–plane–solid unknowns $g$ (562 for $r\in\{0,1\}$, 351 for
$r\in\{5,6\}$) that the builder creates and leaves in no row and in no certificate, so dropping them would
change no verdict.

Every solid section with parameter $x$ is a class of PG(3,9) with residue $\nu=(x-r)\bmod 10$, in which a
point of index $k$ has degree $u=10k-r+x$ and a plane of type $j$ has degree $w=10j+r$. Hence the
numbers $p_u$ and $h_w$ of points and planes of each degree in $T$ satisfy every bound valid for
$\Pi_9(x,\nu)$, and summing over the $N_x$ solids with parameter $x$,

$$\lambda_u N_x \le a_{k,x} \le \Lambda_u N_x,\qquad \lambda'_w N_x \le e_{x,j} \le \Lambda'_w N_x,$$

where $[\lambda_u,\Lambda_u]$ and $[\lambda'_w,\Lambda'_w]$ are integer bounds for $p_u$ and $h_w$ over
$\Pi_9(x,\nu)$. We computed them for the 22 pairs $(x,\nu)$ that occur, by linear programming, and
certified each bound by a Farkas certificate for $\Pi_9(x,\nu)$ with the bound violated (`pi_bounds.py`,
re-checked by `check_bounds.py`). Most are weak; the bounds for $x=26$ are the informative case: the counting system with $x=26$ and
$\nu=1$ forces $p_u=0$ unless $u\in\{1,11,21,31,41,61,91\}$, with $p_{91}\in\{1,2\}$, $p_{61}\in[82,89]$,
$p_{41}\in[43,76]$, $p_{31}\in[196,261]$, $p_{21}\in[358,420]$, $p_{11}\in[37,67]$, $p_1\le 5$, and similar
bounds hold for its planes and for the complement $x=56$.

### 9.2 A conditional result for q = 9

Let $A_9$ be the set of $x\in\{26,30,32,36,37\}$ such that PG(3,9) has a Cameron–Liebler line class with
parameter $x$ or $82-x$. (The parameters 40 and 41 occur in PG(3,9).)

**Theorem E.** If $32\notin A_9$ and $A_9$ does not contain both 36 and 37, then every Cameron–Liebler
line class of PG($n$,9), $n\ge 4$, is trivial; every Boolean degree-one function on $J_9(n',k)$ with
$n'\ge 5$ and $2\le k\le n'-2$ is trivial; and a Cameron–Liebler line class of AG($n$,9) is empty, the
set of lines through a point, its complement, or the set of all lines.

*Proof.* The hypothesis means $A_9\subseteq\{26,30,36\}$ or $A_9\subseteq\{26,30,37\}$. For each of these
two sets $A$, with the parameters $A\cup\{40,41\}$ and their complements, the residues other than
0, 1, 5, 6 are impossible (`S9F_table`); for $r\in\{5,6\}$ every size is refuted by the sieve, Farkas
certificates and small trees; for $r\in\{0,1\}$ all sizes but three are refuted in the same way, and for
these six pairs the line–flag system together with the bound display has no non-negative real solution,
by Farkas certificates (Table 9). `check_certs.py` re-checks all certificates, rebuilding all systems,
and `check_bounds.py` re-checks those bounds. The rest is as in the proof of Theorem A. $\blacksquare$

| A | (r, size) | unknowns | equations | support | bits |
|---|---|---|---|---|---|
| {26,30,36} | (0, 287820) | 32918 | 31433 | 21532 | 1333 |
| {26,30,36} | (0, 298480) | 39240 | 42200 | 25360 | 1649 |
| {26,30,36} | (0, 299300) | 39116 | 42399 | 26499 | 1828 |
| {26,30,36} | (1, 305942) | 39257 | 42558 | 23885 | 1746 |
| {26,30,36} | (1, 306762) | 38649 | 41788 | 24516 | 1544 |
| {26,30,36} | (1, 317422) | 30747 | 29877 | 20458 | 1297 |
| {26,30,37} | (0, 298480) | 40027 | 42677 | 26782 | 1446 |
| {26,30,37} | (0, 299300) | 40154 | 43059 | 27034 | 1864 |
| {26,30,37} | (0, 309960) | 33264 | 31833 | 22590 | 1835 |
| {26,30,37} | (1, 295282) | 33633 | 32341 | 22404 | 1279 |
| {26,30,37} | (1, 305942) | 38629 | 42168 | 25639 | 1774 |
| {26,30,37} | (1, 306762) | 37737 | 41191 | 23949 | 1527 |

: Farkas certificates for the line–flag system with the bound display at the open pairs, for the two sets A of Theorem E: unknowns, total equations, equations with a non-zero multiplier (support), and the bit length of the largest multiplier after scaling to coprime integers (SoPlex in exact rational mode).

**Remark 9.1 (what remains for q = 9).** (1) Without Marshall's computation the parameter 32 remains: if
$32\in A_9$, the line–flag system remains feasible at (5,325130) and (5,347270), also with the bound
display; at both sizes the linear-programming solutions are the two-index configurations of Table 8, and a
geometric realisation of either would be a set of type (2,5) of PG(4,9). Marshall's note has not been refereed, but its computation has now been re-run
independently (§11): the planar enumeration, all 174 cube refutations, the 1 224 split children and the 23 completeness formulas are UNSAT on an independent encoding and solver, with every proof checked by a formally verified checker (`cake_lpr`). What remains unverified is the hand reduction from a set of type (2,5) to the case list and the reading of the formulas; a proof by hand that PG(3,9) has no set of type (2,5) would remove the
Marshall assumption altogether, leaving only the condition that PG(3,9) does not realise both 36 and 37, as in (2). (2) If
$36,37\in A_9$, the pairs (0,287820) and (0,309960) (and their complements) are not refuted: for
$A=\{26,30,36,37\}$, at (0,287820) the line–flag system with the bound display is feasible, and stays
feasible when, for every non-trivial solid parameter $x$, the whole system $\Pi_9(x,\nu)$, summed over
the solids with parameter $x$, is added and coupled with the line types (`pi_embed.py`). Any geometric
realisation of the integer solutions of $\Sigma_9$ there would consist of a solid $H_0$ without lines and
an affine set of type (3,6) in AG(4,9). (3) On the PG(3,9) side, $\Pi_9(26,1)$ has an integer solution (found by bound tightening,
lattice reformulation and branch and bound as in §4.2, `pi9_intsol2.py`, checked row by row); excluding
26 needs more than $\Pi_9$, and we have not run this for 30, 32, 36, 37. Whether PG(3,9) has classes
with these parameters is open, as far as we know. (4) Moment-matrix cuts,
$\sum_T(v_0+\sum_k v_k p_k(T))^2\ge 0$, are violated by the linear-programming solutions at these pairs,
but a cutting-plane loop with exact solves did not converge in the time we spent.

### 9.3 Using Marshall's computation

We now admit the parameter 32. Three further facts about the solid sections give linear rows that can be
added to the line–flag system.

**Lemma 9.2.** Let $L$ be a class of PG(4,9) with residue $r$, and let $X$ be a set of parameters containing
the parameters of all classes of PG(3,9).

* **(a)** *Neighbouring parameters.* Let $T$ be a solid with parameter $x$. If a point $P$ of $T$ lies on no
  line of $L\cap\mathrm{Line}(T)$, or no line of the section is contained in a plane $\pi$ of $T$, then
  $x+1\in X$; if all 91 lines of $T$ through a point, or all lines of $T$ in a plane, are in $L$, then
  $x-1\in X$.
* **(b)** *Indices modulo 3.* Every line $\ell$ satisfies $\sum_{P\in\ell}(k_P-r)\equiv0\pmod 3$. Hence the
  set $B=\{P:k_P\not\equiv r\pmod 3\}$ meets no line in exactly one point, and it meets every solid in $0$
  or at least $92$ points.
* **(c)** *Two indices.* Let $a<b$ be indices such that the integers $t\in[0,10]$ with
  $at+b(10-t)\in\{r,r+9\}$ form a non-empty subset of $\{2,5\}$ or of $\{5,8\}$. If Marshall's assertion
  holds, no solid has all its points of index $a$ or $b$. Both values occur only for $(a,b)=(-1,2)$ if
  $r=5$ (with $t\in\{2,5\}$) and $(a,b)=(0,3)$ if $r=6$ (with $t\in\{5,8\}$); for the other such pairs
  (`marshallPairs9_table`) a single value of $t$ is admissible, and for them the conclusion holds without
  Marshall's assertion.

*Proof.* (a) $\mathrm{Star}(P)$ and $\mathrm{Line}(\pi)$ are classes with parameter 1 in $T$. If no line of the
section passes through $P$ (or none is contained in $\pi$), the union of the section with
$\mathrm{Star}(P)$ (or with $\mathrm{Line}(\pi)$) is a class of $T$ with parameter $x+1$; if the section
contains $\mathrm{Star}(P)$ or $\mathrm{Line}(\pi)$, the difference is a class with parameter $x-1$. (b) By the line identity of §9.1, $\sum_{P\in\ell}k_P=r+9\chi_L(\ell)\equiv r$, and $\ell$
has $10\equiv1\pmod 3$ points, so the values $k_P-r$ on a line sum to $0$ modulo 3, and a line cannot
contain exactly one point of $B$. If $P\in B\cap T$, each of the 91 lines of $T$ through $P$ contains a
further point of $B$, and these points are distinct. (c) Suppose every point of $T$ has index $a$ or $b$,
and let $K$ be the set of points of index $a$ (if the values lie in $\{2,5\}$) or of index $b$ (if they lie
in $\{5,8\}$). By the line identity every line of $T$ meets $K$ in 2 or 5 points. A set meeting every line
of PG(3,9) in the same number $m$ of points has $m\in\{0,10\}$ — count the lines through a point of the set
and through a point outside it — so both values occur and $K$ is a set of type (2,5) of
$T\cong\mathrm{PG}(3,9)$, which does not exist by Marshall's assertion. If only one value of $t$ is
admissible, the same count gives a contradiction without Marshall's assertion. $\blacksquare$

In the unknowns of the line–flag system, (a) says that $a_{k,x}=0$ if $10k-r+x=0$ and $x+1\notin X$, or if
$10k-r+x=91$ and $x-1\notin X$, and the same for $e_{x,j}$ with the plane degree $10j+r$. For each pair
$(a,b)$ as in (c) and each solid parameter $x$, (c) gives

$$\sum_{k\notin\{a,b\}}a_{k,x}\ \ge\ N_x,$$

and if moreover $a\equiv b\equiv r\pmod 3$, a solid that misses $B$ has all its indices congruent to $r$,
so by (b) and (c)

$$\sum_{k\not\equiv r}a_{k,x}+92\sum_{k\equiv r,\ k\notin\{a,b\}}a_{k,x}\ \ge\ 92\,N_x.$$

Lean checks the arithmetic of (b) and (c): `line_sum_mod3`, `lineTypes9_marshall`, and the list of pairs
as in (c) for $r\in\{5,6\}$ over the window $-10\le a<b\le10$, which contains every admissible index
(`marshallPairs9_table`). `B_bound` is the conditional arithmetic consequence that all 7381 solids meeting
$B$ in at least 92 points force $|B|\ge829$; `nine_points` is the numerical comparison $9\cdot820<7381$.

**Theorem F.** Assume that PG(3,9) has no set of type (2,5) with respect to lines (Marshall 2026, whose
computation is re-checked independently in §11). If $A_9$ does not contain both 36 and 37, then every Cameron–Liebler line class of PG($n$,9),
$n\ge4$, is trivial; every Boolean degree-one function on $J_9(n',k)$ with $n'\ge5$ and
$2\le k\le n'-2$ is trivial; and a Cameron–Liebler line class of AG($n$,9) is empty, the set of lines
through a point, its complement, or the set of all lines.

*Proof.* The hypothesis means $A_9\subseteq\{26,30,32,36\}$ or $A_9\subseteq\{26,30,32,37\}$. For each of
these two sets $A$, with the parameters $A\cup\{0,1,2,40,41,80,81,82\}$ and their complements as the set
$X$ of Lemma 9.2 (including the six trivial parameters),
the residues other than 0, 1, 5, 6 are impossible, and $S_0$ and $S_1$ are the same as for
$A\setminus\{32\}$ (`S9G_table`, `S9F_table`); so for $r\in\{0,1\}$ the proof of Theorem E applies, with
the certificates of Table 9. For $r\in\{5,6\}$ the sieve, Farkas certificates and small trees refute all
sizes except $(5,L)$ with $L\in\{325130,336610,347270\}$, for $\{26,30,32,37\}$ also $L=335790$, and the
complementary pairs $(6,605242-L)$. Table 10 lists Farkas certificates, for the line–flag system with the
bound display and the rows of Lemma 9.2, at one pair of each complementary pair; the others follow by
complementation. At $(5,336610)$ for $\{26,30,32,36\}$ we used, instead of
$\sum_{k\notin\{a,b\}}a_{k,x}\ge N_x$, the single row $\sum_{k\notin\{-1,2\}}n_k\ge10$: if at most nine
points had an index other than $-1$ or $2$, some solid would contain none of them, as $9\cdot820<7381$
(`nine_points`), against Lemma 9.2(c). As in §9.2, `check_certs.py` rebuilds every system, recomputes the
extra rows (`check_marshall.py`) and re-checks all certificates, and lists the pairs whose certificates
use Marshall's computation. The rest is as in the proof of Theorem A. $\blacksquare$

| $A$ | $(r,|L|)$ | unknowns | equations | support | bits | rows of Lemma 9.2 used |
|------------|---------|------|------|------|-----|------------------------------|
| {26,30,32,36} | (5, 325130) | 37242 | 34869 | 23181 | 1913 | first row, x = 50 |
| {26,30,32,36} | (5, 336610) | 39041 | 39329 | 21363 | 1437 | $\sum_{k\notin\{-1,2\}}n_k\ge10$ |
| {26,30,32,36} | (5, 347270) | 29508 | 26844 | 18701 | 1385 | first row, x = 41 |
| {26,30,32,37} | (5, 325130) | 37847 | 35339 | 24250 | 878 | first row, x = 41 |
| {26,30,32,37} | (5, 335790) | 42359 | 44378 | 27691 | 1451 | second row, x = 41; (a): $a_{-4,45}=a_{7,26}=0$ |
| {26,30,32,37} | (6, 268632) | 40674 | 40428 | 24831 | 1661 | second row, x = 41; (a): $a_{6,37}=0$ |
| {26,30,32,37} | (5, 347270) | 29359 | 26741 | 18873 | 1613 | first row, x = 41, 45 |

: Farkas certificates for Theorem F: the line–flag system with the bound display and the rows of Lemma 9.2 at the open pairs with r ∈ {5,6} (one of each complementary pair; (6,268632) is the complement of (5,336610)). Columns as in Table 9; the pairs (a,b) are (−1,2) for r = 5 and (0,3) for r = 6.

The rows from (a) are where the hypothesis on 36 and 37 enters: at (5,335790) the integer solution of Σ₉
in Table 8 has a point of index −4 that lies on no line of the class, so it has degree 0 in the 820 solids
through it, which have parameter 45, and adding its star would give a class of PG(3,9) with parameter
46 = 82−36. For the same reason the certificates at (5,335790) and (6,268632) are not valid for
A = {26,30,32,36,37}. The third and fourth moment rows of Σ₉ have coefficients up to about 10⁹, and with
them the floating-point phase of SoPlex failed or switched to slow multiprecision arithmetic; we removed
them before solving (a certificate for a subsystem is a certificate for the whole system, and the checker
uses the whole system) and used iterated geometric scaling where the default failed. The solves took 3 to
20 minutes each.

### 9.4 The case q = 5

**Remark 9.3.** For q = 5, admitting the parameters 10 and 13 (and their complements) for solid sections,
the system is integer-feasible at r = 0, |L| = 9828: 105 points of index 3 (weight 3/5) and 676 of index
0, 25 solids with x = 0 and 756 with x = 13. This point is not a class: a line would contain points of
total weight 0 or 1, impossible with weights in {0,3/5} unless it misses the 105 points. The
classification of Gavrilyuk and Matkin also allows x = 12; admitting it can only enlarge the set of
solutions. So $\Sigma_q$ does not use the full line condition $\sum_{P\in\ell}k_P\in\{r,r+q\}$; adding line-level
information is the natural strengthening.

## 10. The Lean formalisation

The tree has four modules and a root import: `Segre/CameronLieblerPG48.lean` (421 lines, the author's
arithmetic core with the q = 9 and Marshall tables), `Segre/Moments.lean` (125 lines, the moment identities and the projective-line count),
`Segre/Farkas.lean` (121 lines, the certificate principle and the Theorem D arithmetic), and
`Segre/Bridge.lean` (61 lines, the table predicates). The four modules are 728 lines and the root import adds four, 732 in all; the tree has 85 top-level
declarations, 63 of them theorems or lemmas and 22 definitions. Every cited theorem is on `propext`,
`Classical.choice` and `Quot.sound` at most. Twenty-four of the 63 are proved by `decide` (the parameter tables, including `S9E_table`, `S9F_table` and `S9G_table`, and the
four Theorem D arithmetic checks); `#print axioms` shows twenty-three of the 63 depending on no axiom at all — every `decide` theorem except `S8_sub_S8mod`, which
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
`global_fourth` (named here rather than displayed; their hypotheses are the tuple decompositions by span
dimension, and the line-span equation uses the Boolean identity $\chi(\ell)^4=\chi(\ell)$) — and whose
conclusion is the printed formula. This is deliberate: the kernel checks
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
`Segre/CameronLieblerPG48.lean:35` (`residue_lemma`), `:52` (`point_lemma`), `:62` (`theta2_dvd`),
`:261` (`sieve7`), `:274` (`sieve8`), `:304` (`XD`), `:333` (`sieve9`), `:359` (`S9E_table`),
`:370` (`S9F_table`), `:379` (`S9G_table`), `:389` (`line_sum_mod3`), `:409` (`marshallPairs9_table`),
`:416` (`B_bound`), `Segre/Moments.lean:42` (`global_solid_second`),
`:79` (`global_fourth`), `:119` (`projectiveLine_card`), `Segre/Farkas.lean:21` (`farkas_sound`),
`:104` (`theoremD_8`), `Segre/Bridge.lean:15` (`mem_R_iff`).

It is the rank-two case of Mathlib's general point-count theorem for projective spaces, which also gives
the point counts θ₂ and θ₃ of a plane and a solid directly. What the tree does not derive is the
incidence counts of the reduction — θ₂ lines through a point, ρ planes through a point in PG(4,q), the
solid–plane incidences — and building those would be a separate project.

### 10.1 Statement-by-statement coverage

The following is the inventory promised in §1.3, at the pin. "Partial" names the part that is in Lean
and the part that is not.

| result | declaration(s) | coverage |
|---|---|---|
| Theorem A (q = 7) | — | none: geometric |
| Theorem C (q = 8) | — | none: geometric |
| Theorem D(a)–(d) | `theoremD_7`, `theoremD_8`, `theoremD_9`, `theoremD_11` | partial: the list subtraction, not the certificates |
| Theorem E (q = 9) | `S9F_table`, `sieve9`, `sieve9_of_moment` | partial: the residue table and the mod-91 sieve, not the line–flag systems, the bound display or their certificates |
| Lemma 9.2 (Marshall rows) | `line_sum_mod3`, `lineTypes9_marshall`, `marshallPairs9_table`, `B_bound`, `nine_points` | partial: the arithmetic of (b) and (c) and the pair list; the constructions in (a) and the incidence argument in (c) are not in Lean |
| Theorem F (q = 9, Marshall) | `S9G_table` with the Lemma 9.2 declarations | partial: the residue table and the arithmetic of Lemma 9.2, not the line–flag systems or their certificates |
| Remark 9.1 (what remains for q = 9) | — | none: a discussion of the open pairs and of Marshall's hypothesis |
| Remark 9.3 (q = 5) | — | none: a counting-system solution, checked by the supplement |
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
| Tables 1–10 | `triv_*`, `X7mod_eq`, `S7mod_table`, `R8_table`, `S8_table`, `S8_empty`, `X8mod_eq`, `S8mod_table`, `S8mod_empty`, `S8_sub_S8mod`, `X8b_eq`, `S8b_table`, `S8b_empty`, `XD_table`, `RD_table`, `S9D_table` | partial: the parameter and trivial-section columns only; Tables 3 and 6–10 have no Lean counterpart |

One prose discrepancy was found and is recorded here. The proof of Lemma 3.1 compresses three facts
into one sentence: U₁ = C²−S₂, T₂ = θ₃S₂+θ₂U₁ and P₂ = ρS₂+θ₂U₁; the Lean statements separate them and
say so in their hypotheses. The printed γ and δ of Lemma 3.1(d) already are the simplified q⁶ and
−q³θ₃, and `ring` in `global_fourth` concludes the same identity from the four tuple decompositions.
No other discrepancy is recorded.

## 11. Verification

The pinned tree is commit `db5d6f5674c83b8642b89d773ac1143e8e109c17` on the local repository, built
against Lean 4.25.0 and Mathlib v4.25.0 at commit `1ccd71f89c`. `lake build` completes the target in 1 496 jobs
from the deposit's own unpack (1 489 on the incremental build machine), exit 0, the four modules and the root import in the
default target.

| gate | result |
|---|---|
| `lake build` (default target) | 1 496 jobs from the deposit's own unpack (1 489 on the build machine), exit 0, 4 modules + root |
| axioms of the 63 cited theorems | `propext`, `Classical.choice`, `Quot.sound` at most; twenty-three of the 63 print none |
| `gate.sh` | `PASS (63 declarations, standard axioms only)` |
| sweep of every constant in a `Segre` module | 117 elaborated constants (declarations, their generated lemmas and one proof auxiliary), 0 non-standard |
| `sorryAx` reachable | no |
| tree size | 728 lines in four modules + 4 in the root; 85 declarations (63 theorems, 22 definitions) |
| tamper suite | 6 of 6 planted defects rejected, tree restored byte-identically |
| conclusion mutations | **260 generated, 260 rejected, none survived**: the four empty-table statements are now characterisations over `List.range 9` (`S8 r = [] ↔ r = 2 ∨ r = 5 ∨ r = 8`, and the same for `S8mod`, `S8b`, with `S8_sub_S8mod` carrying the characterisation), `XD_sound` states that its bound is the exact floor of `q²/2`, and `nine_points` states `9·820 + 1 = 7381` with the strict inequality; the six survivors of the earlier tree (`S8_empty`, `S8mod_empty`, `S8b_empty`, `S8_sub_S8mod`, `XD_sound`, `nine_points`) are all killed |
| hypothesis ablation | 43 ablated proofs fail the test, 0 hypotheses unused, 0 skipped |
| contradiction probe | 0 contradictory, 24 consistent, 39 statements without hypotheses as the probe sees them (the eight trivial-section theorems carry their q ≠ 0 hypotheses through a section variable) |
| linter | 0 warnings in 4 files |
| layer 8 (satisfiability) | 42 of 63 certified, 21 unresolved, recorded as unresolved and not as passed |
| independent check of the §9 machinery | `verification/q9_independent_check/`: 11 816 pairs, 468 bound certificates, 31 of 31 line–flag certificates, 13 of 13 controls; trivial classes of PG(4,q) for q = 2–5 and real classes of PG(3,q) for q = 3, 5, 7, 9 |
| independent re-run of Marshall's computation | 2026-12-10 and 2026-12-11 on two machines: second encoding (own geometry and totalizer encoder, independent of Marshall's code), kissat 4.0.4; every DRAT proof converted to LRAT by `drat-trim -L` and the LRAT file checked by `cake_lpr`, the CakeML LPR checker (released `cake_lpr.S`, checksum verified); 1 414 formulas — 167 monolithic cubes, 1 224 split children, 19 cover formulas, 4 planar-enumeration formulas — all UNSAT with every LRAT proof verified; all 1 414 formula hashes reproduced on the other machine (Linux/x86-64 and macOS/arm64) |
| layers 9–12 | 23 notions inventoried (layer 9), 3 bridged by name and 20 with a prose definition or a bridge the heuristic does not name-match (Section 10 and `LAYER10_BRIDGES.md`); the 19 cited anchors of §10 resolve (4 fully qualified, checked by the format checker; 15 shorthand `:NN`, checked by hand on the declaration line); nine review families; rounds 1–3 produced 212 findings, round 4 is recorded in `REVIEW_TRIAGE.md` |
| layer 13 | blind re-formalisation, then comparison with the declarations at the pin: **8 statement pairs — 4 agree, 3 narrower in the tree with the narrowing disclosed in Sections 2 and 9, 1 blind statement wrong where the paper is right** (`LAYER13_COMPARISON.md`, `reviews/blind_statements.md`) |
| layer 14 | every declaration against the sentence citing it: **27 statement rows — 0 identical, 11 weaker in the tree and each narrowed in the paper, 16 with no Lean declaration (geometric, computational, or a restatement)** (`STATEMENT_SHEET.md`) |
| layer 15 | prior-art claims with locators: **10 claims, each with its locator and verdict; no priority claim; Marshall's (2,5) result is cited as a hypothesis, and its computation is re-run independently (row above)** (`LAYER15_CLAIMS.md`) |

Every count in this section was re-run for this build: the supplement's Python validations were re-run on the author's package at the pin (the system check on the eight trivial classes of PG(4,2) and PG(4,3), the non-Boolean identity check with random weights, the line–flag check on the same classes, the exact re-checks for q = 3 and q = 4, the full q = 7 run with the Gavrilyuk–Matkin list — 2 802 pairs — and the q = 8 run with Theorem D(b) — 3 122 pairs — both `VERDICT: all pairs certified`, and the negative controls for the four certificate types, all rejected); `viprchk` was built from `scipopt/vipr` at commit `35f6fbf` and checked the 24 lattice certificates and the five exact certificates of `runs/exact`, with `compare_cert.py` re-deriving each certificate's problem in exact rational arithmetic; and the Filmus Lean tree (`YuvalFilmus/grassmann-degree-one` at `39e1cad`) was rebuilt, not read: Lean 4.27.0 with Mathlib v4.27.0 from the cache, `lake build` 3 195 jobs, exit 0. The one validation not re-run is the author's positive control at the size of `Line(H)` for q = 8: the deposit ships no script for it, only the CP-SAT log of the forced (nontrivial) case at that size, and it is not claimed here. The Lean tree in this deposit was rebuilt from its own unpack (Lean 4.25.0, Mathlib v4.25.0 at `1ccd71f89c`): `lake build` 1 496 jobs, exit 0; `gate.sh` PASS with 117 constants swept and 23 axiom-free; and the tamper suite rejected 6 of 6 there.

The computational content of Marshall's proof was re-run independently: a second encoding of the same case data — own geometry and totalizer encoder, independent of Marshall's code — solved with kissat 4.0.4, which writes a DRAT proof; `drat-trim -L` converts each DRAT proof to LRAT; and `cake_lpr`, the CakeML LPR checker built from its released generated assembly (SHA-256 verified), checks the LRAT file. All 1 414 formulas are UNSAT with a proof that a formally verified checker has verified: the 167 monolithic cube formulas, all 1 224 split children, the 19 cover formulas and the 4 planar-enumeration completeness formulas. The seven split parents are closed by their children and cover certificates, as in the source. No proof of Marshall's was used and no verdict of his was inherited. The conversion cost 24 h CPU and the checking 0.9 h CPU, on top of 15 h CPU of solving. Every one of the 1 414 formulas was also rebuilt from the encoder on the other machine, and all 1 414 CNF hashes agree with the first run, on Linux/x86-64 and on macOS/arm64: the determinism claim is total, not sampled. What is not machine-checked here is the hand reduction from a set of type (2,5) to the case list and the encoder semantics, which remain the argument of the cited note: the hypothesis of Theorem F stays a hypothesis, but it no longer rests on an unrefereed computation.

Independent of this pipeline, the supplement's own validation suite (Section 10 of the author's draft,
`V1`–`V8`) checks the systems against geometry and against known cases: every row of Σ_q on the eight
trivial classes of PG(4,2) and PG(4,3) (`validate_system.py`); the non-Boolean identities with random
integer weights (`verify_identities.py`); a positive control at the size of `Line(H)` for q = 8; the
known classifications for q = 3 and q = 4, and the full q = 7 run with the Gavrilyuk–Matkin list (2802
pairs) and the q = 8 run with Theorem D(b) (3122 pairs); negative controls for every certificate type
(Farkas, bound tightening, lattice, VIPR); and the line–flag system of §9 on the eight trivial classes
(`validate_flags.py`). Every one of these was re-run for this build on the author's package at the pin, with
one exception: the positive control at the size of `Line(H)` for q = 8 has no shipped script (the deposit
ships only the CP-SAT log of the forced, nontrivial case at that size), so it is the one validation not
re-run here. The logs are `verification/v123/reruns/`.

Independently of both, the q = 9 machinery was rebuilt a third time from this paper and checked against the
supplement's certificates (`verification/q9_independent_check/` in the supplement, with its logs). On the
11 816 pairs (A, r, size) the independent sieve agrees and the 528 systems left after it have the same solution
space as the supplement's; all 468 bound certificates of the 22 pairs (x, ν) re-certify against the independent
Π₉, with identical pattern sets; all 31 line–flag checks pass — the 19 certificates of Tables 9 and 10 and the
12 Table 9 certificates that Theorem F re-uses — each using 18 701 to 27 691 rows, every one of which resolves
to an independent row; and 13 of 13 negative controls are rejected, among them corrupted multipliers, a withheld
bound display, a withheld row of Lemma 9.2, bounds tightened by one, and a certificate checked against the wrong
parameter set. The independent system also holds on every trivial class of PG(4,q) for q = 2, 3, 4, 5 (32
instances), on real classes of PG(3,q) for q = 3, 5, 7, and on the Bruen–Drudge classes with x = 41 and the
cyclic classes with x = 40, 41, 42 of PG(3,9), which cover six of the 22 pairs; the pruning of unknowns removes
no combination that occurs. What it cannot reach are the global rows of the line–flag system — the counts of
lines, planes and flags of PG(4,q), for which no non-trivial class is known — which were re-derived by hand, and
Marshall's assertion, which stays a hypothesis of Theorem F. Its findings against the supplement are fixed in the
supplement shipped with this paper: `check/` had been dropped from the two previous releases and is restored,
`negative_controls_flags.py` did not run as shipped and its default directory is corrected, the unused g
unknowns and four refinement bounds are now stated in §9.1, and the scripts carry both the draft and the
paper's numbers for Theorems E and F and Lemma 9.2.

## 12. Prior art and what is new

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
| Theorem E (q = 9, conditional) and the line–flag system | not found; the reduction to PG(3,9), the bound display and the conditional statement were not found in the sources searched |
| Theorem F (q = 9, on Marshall's computation) and the rows of Lemma 9.2 | not found; Marshall's computation (2026, not yet refereed) is cited, and its computational content — the planar enumeration, the 174 cubes, the 1 224 children and the 23 completeness formulas — is re-run independently here (§11); a hand proof that PG(3,9) has no set of type (2,5) would remove the assumption and leave only the condition that 36 and 37 are not both realised |
| Corollary 1.1, q = 7 part | follows from Theorem A and Filmus's propagation lemmas (formalised in `YuvalFilmus/grassmann-degree-one`) and from D'haeseleer–Ihringer–Mannaert–Storme; not new |
| Corollary 1.1, q = 8 part | follows from Theorem C and the same propagation and affine results; not new |
| the Lean arithmetic core | not found in Mathlib, PaperLib, atlas-lean, the Filmus tree, the AFP, HOL Light or Rocq |
| `farkas_sound` | Farkas' lemma is classical; no matching rational certificate-soundness statement was found in Mathlib at the pin or in any Lean tree searched |

What this paper supplies: an exact certificate for every excluded parameter of the PG(3,7) and
PG(3,8) lists, and the observation that LP duality suffices for them; the PG(3,9) and PG(3,11)
lists, not found in the literature searched; Theorem D(c) and (d); Theorem C; Theorem E and Theorem F with their
line–flag systems and certified bounds; the reduction of Theorem B; the determination of which PG(3,8)
exclusions the method needs; and the Lean formalisation of the arithmetic core. No priority is claimed over the statement of Theorem A, over Corollary 1.1,
or over the two parameter lists.

Coverage limits: GitHub code search indexes default branches only; a private or fresh tree can be
missed; Zenodo is keyword-based; the AFP search page is JavaScript-only and topic pages were grepped
instead; Mizar and Metamath were checked through Wiedijk's list; paywalled and Chinese-language
literature was not searched.

## 13. Limits

The reduction (Theorem B) and the system Π_q are derived by hand. They are tested on real classes and
implemented a second time, but the second implementations check the code against the definitions, not
the derivations; the numerical statements of Sections 3, 6, 7 and 9 have been checked by hand against their informal
counterparts. For q = 9 the quantitative machinery — the systems, the bound display, the rows of Lemma 9.2 and
every certificate of Section 9 — has now been rebuilt independently and confirmed (§11); an independent check
of the hand derivations of Sections 3, 6 and 7 by a second reader is the main thing still missing before
submission. The Lean tree does not formalise the geometric statements, the systems, or the certificate
checkers: it formalises the arithmetic they rest on, and Sections 1.3 and 10 say exactly which rows. The
PG(4,9) analogue of Theorem C is not settled: §9 proves Theorem E, which is conditional on
two facts about PG(3,9) — that it has no class with parameter 32 or 50, and that it does not realise both
36 and 37 up to complement — and Theorem F, which replaces the first by Marshall's computation
that PG(3,9) has no set of type (2,5), re-checked independently in §11; Remark 9.1 records exactly which pairs remain if they fail; `q = 9`
otherwise means Theorem D(c).

No priority is claimed anywhere. The contributions are the certificates, the two lists not found in
the sources searched (§12), Theorem C, Theorems E and F, the reduction of Theorem B, the analysis of which
PG(3,8) exclusions are needed, and the formalised arithmetic core.

## 14. Acknowledgements and use of AI

A large-language-model AI assistant was used to write the Lean proofs and the Python checking scripts,
to run the prior-art searches, the numerical checks and the verification battery, and to draft this
paper. The research idea, the choice of problem and the direction of the work were the author's, and
the assistant worked under the author's direction throughout. The author reviewed the paper, checked
each numbered statement against its informal counterpart by hand, and takes responsibility for all
content. Every formalised statement is checked by the Lean kernel; where a numbered result has no Lean
formalisation, the paper says so in its verification section. The inventory itself is in §§1.3 and 10.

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
* L. Eifler, A. Gleixner, *Safe and verified Gomory mixed-integer cuts in a rational MIP framework*,
  SIAM J. Optim. 34 (2024) 742–763.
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
* A. M. Gleixner, D. E. Steffy, K. Wolter, *Iterative refinement for linear programming*, INFORMS J.
  Comput. 28 (2016) 449–464.
* A. L. Gavrilyuk, I. Yu. Mogilnykh, *Cameron–Liebler line classes in PG(n,4)*, Des. Codes Cryptogr. 73
  (2014) 969–982.
* Q. Huangfu, J. A. J. Hall, *Parallelizing the dual revised simplex method*, Math. Program. Comput. 10
  (2018) 119–142.
* F. Ihringer, *The classification of Boolean degree 1 functions in high-dimensional finite vector
  spaces*, arXiv:2312.03975.
* F. Ihringer, *A survey of Cameron–Liebler sets and low degree Boolean functions in Grassmann graphs*,
  arXiv:2411.16288 (2024).
* S. Kurz, I. Landjev, F. Pavese, A. Rousseva, *The geometry of (t mod q)-arcs*, Des. Codes Cryptogr.
  (2023), doi:10.1007/s10623-023-01290-w.
* A. K. Lenstra, H. W. Lenstra, Jr., L. Lovász, *Factoring polynomials with rational coefficients*,
  Math. Ann. 261 (1982) 515–534.
* L. Marshall, *Computer-assisted proof that PG(3,9) has no set of type (2,5) with respect to lines*,
  software release pg39-type25, doi:10.5281/zenodo.24451165 (2026); not yet refereed.
* I. Matkin, *Cameron–Liebler line classes in PG(n,5)*, Trudy Inst. Mat. i Mekh. UrO RAN 24(2) (2018)
  158–172.
* K. Metsch, *The non-existence of Cameron–Liebler line classes with parameter 2 < x ≤ q*, Bull. London
  Math. Soc. 42 (2010) 991–996.
* T. Penttila, *Cameron–Liebler line classes in PG(3,q)*, Geom. Dedicata 37 (1991) 245–252.
* M. Tallini Scafati, *Caratterizzazione grafica delle forme hermitiane di un S_{r,q}*, Rend. Mat. e
  Appl. (5) 26 (1967) 273–303.


===== STATEMENT_SHEET.md (layer 14 record) =====

# STATEMENT SHEET — PaperCLPG78 (layer 14)

Every numbered statement of the paper, against the declaration that carries it, at the pin
`db5d6f5674c83b8642b89d773ac1143e8e109c17` (the tree with the Marshall rows of §9.3).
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
| 9.2 | Theorem E (q = 9, conditional) | `S9E_table` (CameronLieblerPG48.lean:359), `S9F_table` (:370), `sieve9` (:333), `sieve9_of_moment` (:347) | WEAKER: the residue tables and the mod-91 sieve; the line–flag systems, the bound display of §9.1 and their certificates are not in Lean. |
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
| 3.1 | Lemma 3.3, inside solids and planes | `insolid_plane_second` (:93), `insolid_point_second` (:99) | WEAKER: the plane second moment, and `insolid_point_second` is a rescaled restatement of the second moment; the rest is geometric. |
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
Lemma 9.2, Definitions 3.4, 6.3, 6.4, Proposition 6.6, Remarks 9.1 and 9.4), **10 are partially covered**
(Theorem D, Theorem E, Theorem F, Lemmas 9.3, 2.2, 2.3, 3.1, 3.3, 3.5, 6.1) and **14 have no Lean
counterpart** (Theorems A, B, C, Corollary 1.1, Lemmas 2.1, 3.2, 6.2, 6.5, Definitions 3.4, 6.3, 6.4,
Proposition 6.6, Remarks 9.1 and 9.4).

The table has 27 rows because Lemmas 3.1 and 6.1 are split and Lemma 9.2 has its own row:
**0 SAME**, **11 WEAKER** (Theorem D,
Theorem E, Theorem F, Lemma 9.2, Lemmas 2.2, 2.3, 3.3, 3.5, 6.1(a) and Tables 1–10) and **16 with no
declaration** (Theorem A, Theorem C, Theorem B, Corollary 1.1, Remarks 9.1 and 9.4, Lemma 2.1, Lemma 3.1(a),
Lemma 3.2, Definition 3.4, Lemma 6.1(b),(c), Lemma 6.2, Definition 6.3, Definition 6.4, Lemma 6.5 and
Proposition 6.6).

Helpers not attached to a numbered statement: `th3q_sub_th2q`, `th2q_sub_succ` (second-moment
coefficient identities), the bridge lemmas `mem_R_iff`, `mem_R_lt`, `S8b_sound`, `S7mod_sound`,
`XD_sound`, the definitions `lineTypes9` and `marshallPairs9` behind the §9.3 tables, and
`projectiveLine_card` (a line has q+1 points).


===== VERIFICATION.md =====

# VERIFICATION — PaperCLPG78

Paper: *Cameron–Liebler line classes of PG(n,7) and PG(n,8): exact certificates and a Lean 4 arithmetic
core*. Pin
`db5d6f5674c83b8642b89d773ac1143e8e109c17`, Lean 4.25.0, Mathlib v4.25.0 at `1ccd71f89c`.

## The layers

| layer | what it establishes | result | record |
|---|---|---|---|
| 0 | prior-art gate on a frozen claim sheet, before adoption | **REFRAME** — Theorem A is the author's published note; the PG(3,7)/PG(3,8) lists are Gavrilyuk–Matkin's, uncertified | `GATE.md`, `SCOUT.md` |
| 1 | build, forbidden tokens, axiom print of the 63 cited theorems | **PASS (63 declarations, standard axioms only)**; twenty-three of the 63 print no axiom | `lean/gate.sh`, `lean/checks/evidence/gate_last.log` (2026-12-11) |
| 2 | planted-defect tamper suite | **6 of 6 mutants rejected**, tree restored | `lean/tests/tamper.sh` |
| 3 | sweep of every constant in a `Segre` module | **117 constants, 0 non-standard** | `gate.sh` stage 3 |
| 4 | conclusion mutations | **260 of 260 rejected, none survived** (v1.2.3 restatement) | `leancheck` run 2026-12-11; `verification/v123/lean/lc_audit/` |
| 5 | contradiction probe | **0 contradictory**, 24 consistent, 39 without hypotheses | `leancheck` run 2026-12-11 |
| 6 | hypothesis ablation | **43 proof scripts fail after ablation, 0 hypotheses unused, 0 skipped** (ablation shows the scripts use their hypotheses, not that the hypotheses are mathematically necessary) | same |
| 7 | unused-variable linter | **0 warnings in 4 files** | same |
| 8 | satisfiability | **42 of 63 certified, 21 unresolved** — recorded as unresolved, not as passed | same |
| 9 | definition-bridge inventory | 23 notions, 3 name-matched, 20 classified by hand | `LAYER10_BRIDGES.md` |
| 10 | definition bridges | `Segre/Bridge.lean`, 5 declarations; one genuine gap (`allowed` vs the signed congruence), stated | `LAYER10_BRIDGES.md` |
| 11 | name and line anchors | 19 cited anchors (§10): 4 fully qualified, resolved by the checker, and 15 shorthand `:NN` references, each hand-checked on the declaration line; every backticked name exists at the pin; 5 Lean blocks, two of them statements-only excerpts | `check_paper_format.py` output |
| 12 | independent review, nine families | 212 findings from rounds 1–3, all applied, merged, or declined with a reason; the q = 9 round is Astra 47, Opus 22, Neon 12; the §9.3 round is recorded in `REVIEW_TRIAGE.md` §Round 4 | `REVIEW_TRIAGE.md`, `reviews/` |
| 13 | blind re-formalisation and comparison | 8 statement pairs: 4 agree, 3 narrower in the tree (the narrowing disclosed); 1 blind statement is itself wrong where the paper is right | `LAYER13_COMPARISON.md`, `reviews/blind_statements.md` |
| 14 | every declaration against the sentence citing it | 27 statement rows: 0 SAME, 11 WEAKER (each narrowed in the paper), 16 with no declaration (geometric, computational, or restatement) | `STATEMENT_SHEET.md` |
| 15 | prior-art claims with locators | 10 claims, each with a locator; no priority claim; Marshall's theorem cited, its computation re-run independently and checked by `cake_lpr` on 2026-12-11 (section below) | `LAYER15_CLAIMS.md` |

## Format gate

`build_house_paper.py PAPER.md --date "11 December 2026" --tree lean --out paper.tex` → 28 pages,
page 1 title page OK (title, subtitle, author block, ORCID, date, abstract; no printed provenance
paragraph). `check_paper_format.py PAPER.md --final --lean-tree lean --pdf paper.pdf` → checked after
the final build; the abstract, section count, references and anchors are reported there.

## Hand check

The author confirmed the hand check of this build on 2026-12-10 ("I hand checked it"), after his
2026-12-09 confirmation of the §9 build: every numbered statement has been checked by hand against its
informal counterpart, the new §9.3 (Lemma 9.2, Theorem F, Table 10) included. The canonical sentence is
in §14 verbatim; §10.1 and `STATEMENT_SHEET.md` are the correspondence it covers. The check itself is
the author's, not this pipeline's.

## Numbers and where they come from

All in `NUMBERS.md`. The build, the axiom print and the constant sweep were re-run on the 63-theorem
tree at `db5d6f5`, from the deposit's own unpack: `lake build` **1 496 jobs** (the default target; 1 489 on the
incremental build machine), exit 0;
`gate.sh` **PASS (63 declarations, standard axioms only)** with `SWEEP 117 constants, 0 nonstandard`
and **23 of 63** printing no axiom; `tests/tamper.sh` **6 of 6** rejected. The mutation and
contradiction layers come from the `leancheck` run of 2026-12-11 on this tree: **260 mutants / 260
rejected / 0 survived**, 0 contradictory / 24 consistent / 39 hypothesis-free. The ablation (43 needed /
0 unused), linter (0) and satisfiability (42 of 63 certified, 21 unresolved) layers were run on
2026-12-10 on the same declarations: the restatement adds or removes no hypothesis, so those counts are
unchanged.

## What was not done, and is not claimed

- The one part of the supplement's validation suite not re-run here is the author's positive control at
  the size of `Line(H)` for q = 8 (V3): the deposit ships no script for it, only the CP-SAT log of the
  forced (nontrivial) case. Everything else in V1–V8 was re-run; the logs are in
  `verification/v123/reruns/`.
- Marshall's computation is no longer in this list: its 1 414 formulas were re-run on 2026-12-10 and
  2026-12-11, every DRAT proof converted to LRAT and the LRAT checked by the CakeML LPR checker
  `cake_lpr` (section below), and all 1 414 formula hashes reproduced on the second machine. What the
  paper does not machine-check is the hand reduction from a set of type (2,5) to the case list and the
  encoder semantics, so the hypothesis of Theorem F stays a hypothesis.
- Layer 8 has 21 unresolved statements; they are named in the battery report and counted as unresolved.
- Publication of this build is the author's decision; the repository was published at v1.0.0, v1.1.0,
  v1.2.0, v1.2.1 and v1.2.2 on his word. This is the v1.2.3 candidate.

## Independent check of the q = 9 machinery (v1.2.1)

`supplement/verification/q9_independent_check/` is a second implementation, written from the paper, of Σ_9,
Π_9, the line–flag system of §9.1, the bound display and the rows of Lemma 9.2, with its own certificate
checker; only `dump_theirs.py` imports the supplement's builders, and only to say which rows a stored
multiplier sits on. Re-run here on 10 December 2026 against the supplement shipped with this paper
(`run_everything.sh`, 25 minutes on two cores; logs in its `logs/`):

| check | result |
|---|---|
| (A, r, size) pairs | 11 816 examined, 11 288 sieved, **528 systems compared, 528 with the same solution space** |
| bound display | **468 certificates over the 22 pairs (x, ν) valid**, identical pattern sets and bounds |
| line–flag certificates | **31 of 31 valid** (19 of Tables 9–10 + the 12 Table 9 certificates re-used by Theorem F), 18 701–27 691 rows each, every row located |
| structure | identical to the supplement's up to a scalar, except 351/562 unused g unknowns, the two second-moment base rows written differently, and redundant rows in the independent system |
| negative controls | **13 of 13 rejected** (corrupted, withheld and weakened certificates, withheld Lemma 9.2 row, wrong parameter set) |
| trivial classes | every row holds on the 32 instances of PG(4,q), q = 2–5 |
| real classes | every row and every certified bound holds on the Bruen–Drudge classes (q = 3, 5, 7, x = 5, 13, 25) and on PG(3,9) classes with x = 40, 41, 42 (six of the 22 pairs); the pruning removes no occurring combination |

Not reached: the global rows of the line–flag system (no non-trivial class of PG(4,q) is known; re-derived by
hand) and Marshall's assertion, which stays a hypothesis of Theorem F.

## Independent re-run of Marshall's computation (v1.2.2, verified checker in v1.2.3)

The computational content of Marshall's proof (`pg39-type25`) was re-run on 10 December 2026 on two
machines (jack, 32 cores; the Mac mini, 18 cores) from a second encoding — own geometry and totalizer
encoder, independent of Marshall's code — with kissat 4.0.4. On 11 December 2026 every one of the 1 414
proofs was converted from DRAT to LRAT with `drat-trim -L` and the LRAT file checked with `cake_lpr`, the
CakeML LPR checker built from its released generated assembly (SHA-256 verified):
`verification/v123/lean/lrat/` (`SUMMARY.md`, `lrat_all_1414.jsonl`).

| group | formulas | verified by cake_lpr |
|---|---|---|
| monolithic cube formulas (incl. the 134 of the checking kit) | 167 | **167** |
| split children | 1 224 | **1 224** |
| level-1 and level-2 completeness (`cover1_*`, `cover2_*`) | 19 | **19** |
| planar-enumeration completeness | 4 | **4** |

The seven split parents (`A1_c04, A2_c01, A2_c04, A2_c05, A2_c17, C0_c15, C6_c08`) are closed by their
children and `cover2_*`, as in the source, so all 174 cubes have a refutation re-proved here. No proof of
Marshall's was used and no verdict of his was inherited. Six of the seven split parents were cloud
timeouts in the source's own index. Cost: 15 h CPU solving, 24 h CPU converting to LRAT, 0.9 h CPU
checking. All 1 414 formulas were also rebuilt from the encoder on the second machine and all 1 414 CNF
hashes agree with the first run (`verification/v123/lean/determinism/`). What this does not cover is the
hand reduction and the encoder semantics, which remain the cited note's argument.

## The deposit, checked from its own unpack

`Paper-CLPG78-deposit.zip` (about 130 MB; the archive's own SHA-256 is reported in the hand-back message
and changes whenever a record is edited, so it is not printed here). Unpacked into an empty directory,
`sha256sum -c SHA256SUMS` reports every hash OK (the manifest itself is not hashed). The `lean/` tree from
that unpack is rebuilt with Lean 4.25.0 and Mathlib v4.25.0 at `1ccd71f89c` after the resolution change
documented in `LEAN_REBUILD.md`; the four module sources and `Check.lean` are byte-identical to the pin.


===== NUMBERS.md =====

# NUMBERS — PaperCLPG78

Every count in the paper, with the command that produced it. Pin
`db5d6f5674c83b8642b89d773ac1143e8e109c17`, Lean 4.25.0, Mathlib v4.25.0 at `1ccd71f89c`.

| number | value | command (on jack, in `~/clpg78_m`) |
|---|---|---|
| lines, body modules | 421 + 125 + 121 + 61 = 728 | `wc -l Segre/*.lean` |
| lines, with root import | 732 | `wc -l Segre.lean Segre/*.lean` |
| declarations cited | 63 | `bash gate.sh` (the `REQUIRED` list) |
| definitions in the files | 22 | `grep -c '^def ' Segre/*.lean` |
| build jobs | 1 496 (default target, from the deposit's own unpack; 1 489 on the incremental build machine) | `lake build`; `bash gate.sh` |
| constants in `Segre` modules | 117 = 116 declarations and generated lemmas + the proof auxiliary `XD_sound._proof_1_6` | `bash gate.sh` (`SWEEP 117 constants, 0 nonstandard`) |
| axiom-free declarations in the audited list | 23 of 63 (every `decide` theorem except `S8_sub_S8mod`, which uses `propext` and `Quot.sound`) | `Check.lean` output; `gate_last.log` 2026-12-10, from the deposit's unpack |
| tamper mutants | 6 of 6 rejected | `bash tests/tamper.sh` |
| conclusions mutated | 260 generated, 260 rejected, 0 survived | `leancheck` (`lc_audit`) run 2026-12-11 02:2x on the v1.2.3 tree at `db5d6f5`; report `verification/v123/lean/lc_audit/` |
| contradiction probe | 0 contradictory, 24 consistent, 39 without hypotheses | `leancheck` run 2026-12-10 04:1x |
| satisfiability | 42 of 63 certified, 21 unresolved | `leancheck` run 2026-12-10 03:58 |
| PDF pages | 27 | `pdfinfo paper.pdf` (or the build's page count) |
| paper tables | 10 captioned (Tables 1–10) plus 3 uncaptioned | `grep -c '^: ' PAPER.md` (10) |
| independent check: (A, r, size) pairs | 11 816 examined, 11 288 sieved, 528 compared, 528 with the same solution space | `verification/q9_independent_check/run_everything.sh` (logs `compare_sigma9.txt`) |
| independent check: bound certificates | 468 over 22 pairs (x, ν), all valid, identical pattern sets | same (`logs/pi_bounds_indep.txt`) |
| independent check: line–flag certificates | 31 of 31 valid (19 + 12 re-used by Theorem F) | same (`logs/check_flags_indep.txt`) |
| independent check: negative controls | 13 of 13 rejected | same (`logs/controls.txt`) |
| supplement: q = 7 pairs | 2802 | `code/check_certs.py 7 modular ../runs/q7mod` → `VERDICT: all pairs certified` |
| supplement: q = 8 pairs | 3122 | `code/check_certs.py 8 gm+13 ../runs/q8sub_13` |
| sieve removals | 2604 (q=7), 3034 (q=8) | `code/pipeline.py` logs; `logs/check_certs_*.txt` |
| single Farkas refutations | 182 (q=7), 76 (q=8) | same |
| LP-feasible pairs | 14 (q=7), 12 (q=8) | `runs/q7mod`, `runs/q8sub_13` summaries |
| Π_q certificates | 86 in the package; 79 for Proposition 6.6's pairs | `pg3sys/certs/gm_q*_x*.json` counted by `pg3sys/check_gm.py` and by a one-line Python count |
| (x,ν) pairs with a certificate file | 87 | same count (one entry is `null`: q = 7, x = 18, ν = 1) |
| q = 9 open pairs | 8 (r ∈ {0,5}) plus complements | `runs/q9`, paper §9 |
| q = 9 line-flag certificates | 12 rows (two sets A × six pairs) | Table 9, `check_certs.py` |
| q = 9 Marshall certificates | 7 rows (one per complementary pair) | Table 10, `check_certs.py`, `check_marshall.py` |
| independent re-run of Marshall's computation | 1 414 formulas (167 cubes + 1 224 children + 19 cover + 4 planar), all UNSAT, every DRAT proof verified; 42.3 CPU-h | `verification/pg39_recheck/results_all.jsonl`, `PROOFCHECK.md` |
| cross-machine formula hashes | 4 cubes re-run on the other machine, identical SHA-256 | same (`group = cross_check`) |
| q = 9 (x,ν) bound pairs | 22 | `pi_bounds.py`, `check_bounds.py` |
| lines / planes of PG(4,7), PG(4,8) | 140050, 304265 | paper §2; `(q^5-1)(q^4-1)/((q^2-1)(q-1))` |
| θ₂, θ₃, θ₄, ρ for q = 7 | 57, 400, 2801, 2850 | paper §2 |
| θ₂, θ₃, θ₄, ρ for q = 8 | 73, 585, 4681, 4745 | paper §2 |

Notes.

- "63 declarations" in the paper means the 63 names in the gate's `REQUIRED` list, which is every
  theorem the paper cites. The files also define 22 `def`s (`th2q`, `th3q`, `cw`, `cpl`, `SolidOK`,
  `allowed`, `R`, `X8`, `trivial8`, `S8`, `X8mod`, `S8mod`, `X8b`, `S8b`, `X7mod`, `trivial7`,
  `S7mod`, `XD`, `X9D`, `S9`, `lineTypes9`, `marshallPairs9`).
- The 86 certificates are 79 for Proposition 6.6 (12 excluded pairs at q = 7, 20 at q = 8, 14 at
  q = 9, 32 at q = 11, plus (7,18,ν=5)) and 7 for the q = 4 and q = 5 validation (3 + 4). The seven
  certificates of Table 10 are a separate count (Theorem F).
- The pin chain: `7f31cb2` → `23c09dc` (four q = 9 declarations) → `d2c9764` (docstrings) →
  `ab92fad` (the Marshall rows: `S9G_table`, `line_sum_mod3`, `lineTypes9_marshall`,
  `marshallPairs9_table`, `B_bound`, `nine_points`, with `lineTypes9` and `marshallPairs9`) →
  `db5d6f5` (v1.2.3: the four empty-table statements and two weakened bounds restated so that no
  conclusion mutant remains; comments updated). The build,
  gate, sweep, tamper and axiom print were run at `dbdce5` (comments identical to `ab92fad`); the mutation, contradiction, ablation,
  linter and satisfiability layers were run on the same tree (`leancheck` 2026-12-10 04:18: 248 mutants
  / 242 killed / 6 survived, 0 contradictory, 42/63 certified, 21 unresolved).
- The v1.2.3 restatement added 5 lines (two docstring lines and three proof lines): 723 → 728 body
  lines; the paper's earlier 720 was a stale count of the pre-Marshall tree (417 lines for the main
  module, which `wc -l` gives as 420 at `dbdce5` and 421 here).
- The module line count moved from 371 to 417 lines with the six §9.2 declarations and their two definitions (the earlier 674/678 counts belong to the v8 tree).


===== verification/v123/REPORT.md (what the five fixes closed and what did not) =====

# v1.2.3 candidate — what closed, what did not, and why

Run 2026-12-11 on jack (32 cores, Linux x86-64), john (Mac mini, 18 cores, macOS arm64) and the
workspace host. Paper 28 pp, format checker 0 failures / 0 warnings; deposit 79 files, every hash OK
from a fresh unpack, checker 0/0 on the unpacked `PAPER.md`, Lean tree rebuilt from that unpack (1 496
jobs, gate PASS, tamper 6/6). Pin `db5d6f5674c83b8642b89d773ac1143e8e109c17`.

## 1. Verification-table rows 13, 14, 15 — closed

The three rows now state their result instead of naming the method: layer 13 — 8 statement pairs
compared, 4 agree, 3 narrower with the narrowing disclosed, 1 blind statement wrong where the paper is
right; layer 14 — 27 statement rows, 0 identical, 11 weaker and each narrowed in the paper, 16 with no
Lean declaration; layer 15 — 10 prior-art claims, each with its locator and verdict, no priority claim.
Filled from the existing records (`LAYER13_COMPARISON.md`, `STATEMENT_SHEET.md`, `LAYER15_CLAIMS.md`).
While filling them, the layer-13 row in `VERIFICATION.md` was found to say 5 agree / 2 blind errors where
the layer record says 4 / 1; the record was followed and `VERIFICATION.md` corrected.

## 2. LRAT and the CakeML LPR checker — closed

All 1 414 formulas of the (2,5) re-run were solved again (kissat 4.0.4, DRAT), each DRAT proof converted
to LRAT by `drat-trim -L`, and each LRAT file checked by `cake_lpr` — the CakeML LPR checker, built from
the released `cake_lpr.S` whose SHA-256 equals the repository's. **1 414 of 1 414 verified**: 167
monolithic cubes, 1 224 split children, 19 cover formulas, 4 planar-enumeration formulas; no failure, and
every CNF hash equal to the one recorded in the 10 December drat-trim run. Cost: 15 h CPU solving, 24 h
CPU converting, 0.9 h CPU checking. Records: `verification/v123/lean/lrat/` (`SUMMARY.md`,
`lrat_all_1414.jsonl`). The paper no longer says drat-trim is the final judge: it says the LRAT is checked
by a formally verified checker.

## 3. The four "not re-run" items — three closed, one part closed

* **Supplement V1–V8 — closed except one item.** Re-run on the author's package with the shipped scripts:
  Σ_q on the eight trivial classes of PG(4,2) and PG(4,3) `ALL OK`; the non-Boolean identities on random
  weightings; the line–flag system on the same classes `ALL OK`; the exact re-checks for q = 3 and q = 4,
  q = 7 (2 802 pairs) and q = 8 with Theorem D(b) (3 122 pairs), each `VERDICT: all pairs certified`; and
  the negative controls for the four certificate types, every corruption rejected.
  **Not re-run: the author's positive control at the size of `Line(H)` for q = 8.** The deposit ships no
  script for it — only the CP-SAT log of the forced (nontrivial) case at that size — so it is recorded as
  not re-run in the paper rather than claimed. This is the one item of the four that did not close
  completely, and the reason is the absence of the script in the deposit, not a failure.
* **viprchk and the 24 VIPR certificates — closed.** `viprchk` built from `scipopt/vipr` at `35f6fbf`;
  all 24 certificates in `runs/lat` (12 bound-tightening, 12 lattice-reformulation) have their SHA-256
  verified and are `Successfully verified`, with `compare_lat.py` / `check_obbt.py` re-deriving their
  problems in exact rational arithmetic.
* **CSDP/SCIP exact certificates — closed.** The five exact certificates of `runs/exact` (SCIP/SoPlex in
  exact mode): SHA-256 OK, `viprchk` verified, and `compare_cert.py` re-derived every constraint of each
  certificate's problem exactly against the system built here.
* **Filmus Lean tree — closed, no blocker.** `YuvalFilmus/grassmann-degree-one` at `39e1cad` builds:
  Lean 4.27.0, Mathlib v4.27.0 from the cache, `lake build` 3 195 jobs, exit 0.

## 4. The four vacuous bounds — closed, new pin

Pin `db5d6f5`. `S8_empty`, `S8mod_empty`, `S8b_empty` are now characterisations over `List.range 9`
(`S8 r = [] ↔ r = 2 ∨ r = 5 ∨ r = 8`); `S8_sub_S8mod` carries the same characterisation; `XD_sound`
states that its bound is the exact floor of q²/2; `nine_points` states `9·820 + 1 = 7381` with the strict
inequality. Rebuilt, gated, swept, tampered, mutated, axiom-printed:
`lake build` 1 496 jobs exit 0; `gate.sh` `PASS (63 declarations, standard axioms only)`; 117 constants,
0 non-standard (116 before: one compiler proof auxiliary, `XD_sound._proof_1_6`); 23 of 63 axiom-free;
tamper 6/6; **conclusion mutations 260 generated, 260 rejected, none survived** (was 248 / 242 / 6); the
contradiction probe 0 contradictory, 24 consistent, 39 hypothesis-free. The mutant count moved from 248 to
260 because the restated conclusions contain a different numeral set — the six items are all covered, and
no mutant survives.

## 5. Cross-machine determinism — closed, total

All 1 414 formulas were rebuilt from the encoder on the second machine (john, macOS arm64) and each CNF
SHA-256 compared with the hash recorded in the 10 December run (Linux x86-64 and macOS arm64):
**1 414 of 1 414 equal**. Records: `verification/v123/lean/determinism/` (one record per formula). The
paper's "four cubes" sentence is replaced by the total statement.

## What is still not machine-checked (unchanged, and stated in the paper)

The hand reduction from a set of type (2,5) to the case list, and the encoder semantics: both remain the
argument of the cited note, so the hypothesis of Theorem F stays a hypothesis. This is not one of the five
gaps; closing it needs formalising the reduction.


===== lean/Segre/CameronLieblerPG48.lean =====

/-
Arithmetic core of "Cameron–Liebler line classes of PG(n,7) and PG(n,8), n ≥ 4, are trivial".

Contents.
1. `residue_lemma`  : the integrality step of the residue lemma (all planes have the same line count mod q+1).
2. `point_lemma`    : point weights satisfy q(q+1)c_P = (q+1)k - r with k ∈ ℤ.
3. `theta2_dvd`     : the size sieve (q²+q+1) ∣ D((q+1) - D) for D = (q+1)C, from the Boolean second moment.
4. Trivial sections : for every q, the point-weight and plane distributions of the eight trivial classes of
                      PG(3,q) used in the computation satisfy all in-solid identities (symbolic in q).
5. q = 8 tables     : the residue sets R(x) of the Gavrilyuk–Metsch modular equality, the admissible solid
                      parameters S_r for every residue r (S_2 = S_5 = S_8 = ∅), and the sieve values of D.
6. q = 9 tables     : the residues possible for PG(4,9) (S9D), the auxiliary three-case lists (S9E), the two
                      lists used in Theorem E (S9F), the two lists used in Theorem F (S9G), and the mod-91
                      sieve (sieve9, sieve9_of_moment).
7. Marshall rows    : the arithmetic of Lemma 9.2 — the index sum modulo 3 on a line (line_sum_mod3), the
                      two-index pairs and their admissible line types (lineTypes9, marshallPairs9), and the
                      counting inequalities (B_bound, nine_points).
-/
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Data.Int.GCD
import Mathlib.Data.Rat.Defs
import Mathlib.RingTheory.Coprime.Basic
import Mathlib.Algebra.Ring.Divisibility.Basic
import Mathlib.Tactic.IntervalCases
import Mathlib.Algebra.BigOperators.Fin

namespace CLPG48

/-! ### 1. Residue lemma (integrality step) -/

/-- If `q*m/(q+1) + C` and `q*m'/(q+1) + C` are both integers (sums of solid parameters over the
`q+1` solids through a plane), then `m ≡ m' (mod q+1)`. -/
theorem residue_lemma (q m m' : ℤ) (hq : 0 < q) (C : ℚ) (a b : ℤ)
    (ha : (a : ℚ) = (q : ℚ) * m / (q + 1) + C) (hb : (b : ℚ) = (q : ℚ) * m' / (q + 1) + C) :
    (q + 1) ∣ (m - m') := by
  have hq1 : ((q : ℚ) + 1) ≠ 0 := by
    have : (0 : ℚ) < (q : ℚ) + 1 := by exact_mod_cast (by omega : (0 : ℤ) < q + 1)
    exact ne_of_gt this
  have key : ((a - b : ℤ) : ℚ) * ((q : ℚ) + 1) = (q : ℚ) * ((m - m' : ℤ) : ℚ) := by
    push_cast; rw [ha, hb]; field_simp; ring
  have key' : (a - b) * (q + 1) = q * (m - m') := by exact_mod_cast key
  have hdvd : (q + 1) ∣ q * (m - m') := ⟨a - b, by rw [← key']; ring⟩
  have hcop : IsCoprime (q + 1) q := ⟨1, -1, by ring⟩
  exact hcop.dvd_of_dvd_mul_left hdvd

/-! ### 2. Point weights -/

/-- For a point `P` on a plane `π` with `m = (q+1) j + r` lines of the class, the number `n` of lines of the
class through `P` in `π` equals `q c_P + m/(q+1)`; hence `q(q+1) c_P = (q+1)(n - j) - r`. -/
theorem point_lemma (q : ℚ) (hq1 : q + 1 ≠ 0) (c : ℚ) (n j r : ℤ)
    (h : (n : ℚ) = q * c + ((q + 1) * j + r) / (q + 1)) :
    q * (q + 1) * c = (q + 1) * ((n - j : ℤ) : ℚ) - r := by
  push_cast; rw [h]; field_simp; ring

/-! ### 3. The size sieve -/

/-- Boolean second moment: with `w_P = q(q+1)c_P ∈ ℤ`, `D = (q+1)C ∈ ℤ` and `θ₂ = q²+q+1`,
`θ₂ · Σ w_P² = q · D · ((q+1)θ₃ - D)` where `θ₃ = (q+1)(q²+1)`.  Since `gcd(q, θ₂) = 1` and
`(q+1)θ₃ ≡ q+1 (mod θ₂)`, we get `θ₂ ∣ D (q+1-D)`. -/
theorem theta2_dvd (q D s : ℤ)
    (h : (q ^ 2 + q + 1) * s = q * D * ((q + 1) ^ 2 * (q ^ 2 + 1) - D)) :
    (q ^ 2 + q + 1) ∣ D * (q + 1 - D) := by
  have hcop : IsCoprime (q ^ 2 + q + 1) q := ⟨1, -(q + 1), by ring⟩
  have h1 : (q ^ 2 + q + 1) ∣ q * (D * ((q + 1) ^ 2 * (q ^ 2 + 1) - D)) :=
    ⟨s, by rw [h]; ring⟩
  have h2 : (q ^ 2 + q + 1) ∣ D * ((q + 1) ^ 2 * (q ^ 2 + 1) - D) := hcop.dvd_of_dvd_mul_left h1
  have h3 : D * ((q + 1) ^ 2 * (q ^ 2 + 1) - D) - D * (q + 1 - D)
      = (q ^ 2 + q + 1) * (D * (q ^ 2 + q)) := by ring
  have h4 : (q ^ 2 + q + 1) ∣ D * ((q + 1) ^ 2 * (q ^ 2 + 1) - D) - D * (q + 1 - D) := ⟨_, h3⟩
  have := dvd_sub h2 h4
  simpa using this

/-- The Boolean second-moment identity itself, in the variables of `theta2_dvd`:
`Σ c² = (θ₃ C - C²)/(θ₃ - 1)` becomes `θ₂ Σ w² = q D ((q+1)θ₃ - D)` after `w = q(q+1)c`, `D = (q+1)C`. -/
theorem second_moment_scaled (q C S2 : ℚ) (hq : q ≠ 0) (h2 : q ^ 2 + q + 1 ≠ 0)
    (h : S2 = ((q + 1) * (q ^ 2 + 1) * C - C ^ 2) / ((q + 1) * (q ^ 2 + 1) - 1)) :
    (q ^ 2 + q + 1) * ((q * (q + 1)) ^ 2 * S2)
      = q * ((q + 1) * C) * ((q + 1) ^ 2 * (q ^ 2 + 1) - (q + 1) * C) := by
  have hden : (q + 1) * (q ^ 2 + 1) - 1 = q * (q ^ 2 + q + 1) := by ring
  have hS : S2 * (q * (q ^ 2 + q + 1)) = (q + 1) * (q ^ 2 + 1) * C - C ^ 2 := by
    rw [h, hden, div_mul_cancel₀ _ (mul_ne_zero hq h2)]
  calc (q ^ 2 + q + 1) * ((q * (q + 1)) ^ 2 * S2) = q * (q + 1) ^ 2 * (S2 * (q * (q ^ 2 + q + 1))) := by ring
    _ = _ := by rw [hS]; ring

/-! ### 4. Trivial solid sections (symbolic in q) -/

/-- point weight of a point of type `k` in a class with plane residue `r` -/
def cw (q r k : ℚ) : ℚ := ((q + 1) * k - r) / (q * (q + 1))
/-- plane weight `c(π) = m/(q+1)` of a plane of type `j`, `m = (q+1) j + r` -/
def cpl (q r j : ℚ) : ℚ := j + r / (q + 1)

/-- The in-solid identities for a solid of parameter `x` whose points have types given by the list `P`
(pairs (number of points, k)) and whose planes have types given by `Π` (pairs (number of planes, j)). -/
def SolidOK (q r x : ℚ) (P Pl : List (ℚ × ℚ)) : Prop :=
  let S0 := (P.map fun p => p.1).sum
  let S1 := (P.map fun p => p.1 * cw q r p.2).sum
  let S2 := (P.map fun p => p.1 * cw q r p.2 ^ 2).sum
  let S3 := (P.map fun p => p.1 * cw q r p.2 ^ 3).sum
  let T0 := (Pl.map fun p => p.1).sum
  let T1 := (Pl.map fun p => p.1 * cpl q r p.2).sum
  let T2 := (Pl.map fun p => p.1 * cpl q r p.2 ^ 2).sum
  let T3 := (Pl.map fun p => p.1 * cpl q r p.2 ^ 3).sum
  S0 = q ^ 3 + q ^ 2 + q + 1 ∧ S1 = x ∧ S2 * (q ^ 2 + q) = x * (q ^ 2 + q + 1) - x ^ 2 ∧
  T0 = q ^ 3 + q ^ 2 + q + 1 ∧ T1 = (q ^ 2 + q + 1) * x ∧ T2 = q ^ 2 * S2 + (q + 1) * x ^ 2 ∧
  T3 = -q ^ 3 * S3 + q * (q ^ 2 + q + 1) * x + x ^ 3

section trivial
variable (q : ℚ) (hq : q ≠ 0) (hq1 : q + 1 ≠ 0)
include hq hq1

/-- r = 1, x = 1: the lines of a plane σ (k = 1 on σ, 0 elsewhere; σ has j = q, other planes j = 0). -/
theorem triv_r1_x1 : SolidOK q 1 1 [(q ^ 2 + q + 1, 1), (q ^ 3, 0)] [(1, q), (q ^ 3 + q ^ 2 + q, 0)] := by
  simp only [SolidOK, cw, cpl, List.map, List.sum_cons, List.sum_nil]
  refine ⟨by ring, ?_, ?_, by ring, ?_, ?_, ?_⟩ <;> field_simp <;> ring

/-- r = 1, x = 2: Star(P) ∪ Line(σ), P ∉ σ. -/
theorem triv_r1_x2 :
    SolidOK q 1 2 [(1, q), (q ^ 2 + q + 1, 1), (q ^ 3 - 1, 0)] [(q ^ 2 + q + 1, 1), (1, q), (q ^ 3 - 1, 0)] := by
  simp only [SolidOK, cw, cpl, List.map, List.sum_cons, List.sum_nil]
  refine ⟨by ring, ?_, ?_, by ring, ?_, ?_, ?_⟩ <;> field_simp <;> ring

/-- r = 1, x = q²: complement of Star(P). -/
theorem triv_r1_xq2 :
    SolidOK q 1 (q ^ 2) [(1, 1 - q), (q ^ 3 + q ^ 2 + q, 1)] [(q ^ 2 + q + 1, q - 1), (q ^ 3, q)] := by
  simp only [SolidOK, cw, cpl, List.map, List.sum_cons, List.sum_nil]
  refine ⟨by ring, ?_, ?_, by ring, ?_, ?_, ?_⟩ <;> field_simp <;> ring

/-- r = 1, x = q²+1: all lines. -/
theorem triv_r1_all :
    SolidOK q 1 (q ^ 2 + 1) [(q ^ 3 + q ^ 2 + q + 1, 1)] [(q ^ 3 + q ^ 2 + q + 1, q)] := by
  simp only [SolidOK, cw, cpl, List.map, List.sum_cons, List.sum_nil]
  refine ⟨by ring, ?_, ?_, by ring, ?_, ?_, ?_⟩ <;> field_simp <;> ring

/-- r = 0, x = 0: the empty class. -/
theorem triv_r0_x0 : SolidOK q 0 0 [(q ^ 3 + q ^ 2 + q + 1, 0)] [(q ^ 3 + q ^ 2 + q + 1, 0)] := by
  simp only [SolidOK, cw, cpl, List.map, List.sum_cons, List.sum_nil]
  refine ⟨by ring, ?_, ?_, by ring, ?_, ?_, ?_⟩ <;> field_simp <;> ring

/-- r = 0, x = 1: Star(P). -/
theorem triv_r0_x1 : SolidOK q 0 1 [(1, q), (q ^ 3 + q ^ 2 + q, 0)] [(q ^ 2 + q + 1, 1), (q ^ 3, 0)] := by
  simp only [SolidOK, cw, cpl, List.map, List.sum_cons, List.sum_nil]
  refine ⟨by ring, ?_, ?_, by ring, ?_, ?_, ?_⟩ <;> field_simp <;> ring

/-- r = 0, x = q²: complement of Line(σ). -/
theorem triv_r0_xq2 :
    SolidOK q 0 (q ^ 2) [(q ^ 3, 1), (q ^ 2 + q + 1, 0)] [(1, 0), (q ^ 3 + q ^ 2 + q, q)] := by
  simp only [SolidOK, cw, cpl, List.map, List.sum_cons, List.sum_nil]
  refine ⟨by ring, ?_, ?_, by ring, ?_, ?_, ?_⟩ <;> field_simp <;> ring

/-- r = 0, x = q²-1: complement of Star(P) ∪ Line(σ), P ∉ σ. -/
theorem triv_r0_xq2m1 :
    SolidOK q 0 (q ^ 2 - 1) [(1, 1 - q), (q ^ 2 + q + 1, 0), (q ^ 3 - 1, 1)]
      [(1, 0), (q ^ 2 + q + 1, q - 1), (q ^ 3 - 1, q)] := by
  simp only [SolidOK, cw, cpl, List.map, List.sum_cons, List.sum_nil]
  refine ⟨by ring, ?_, ?_, by ring, ?_, ?_, ?_⟩ <;> field_simp <;> ring

end trivial

/-! ### 5. Tables for q = 8 -/

/-- Gavrilyuk–Metsch residues: `n` (mod q+1) is allowed for parameter `x` iff `C(x,2) + n(n-x) ≡ 0`. -/
def allowed (q x n : ℕ) : Bool := ((x * (x - 1) / 2 + n * n + (q + 1) * x - n * x) % (q + 1) == 0)
-- (we add (q+1)x to keep the natural-number subtraction exact: n ≤ q < q+1 ≤ ... and n*x ≤ (q+1)*x)

/-- residues allowed for `x` -/
def R (q x : ℕ) : List ℕ := (List.range (q + 1)).filter (allowed q x)

/-- non-trivial parameters of PG(3,8) not excluded by Metsch and Gavrilyuk–Matkin, with complements -/
def X8 : List ℕ := [22, 25, 27, 28, 29, 31, 34, 36, 37, 38, 40, 43]

/-- trivial parameters with their plane residue -/
def trivial8 (r : ℕ) : List ℕ := if r = 1 then [1, 2, 64, 65] else if r = 0 then [0, 1, 63, 64] else []

/-- admissible solid parameters for residue `r` -/
def S8 (r : ℕ) : List ℕ := (X8.filter fun x => (R 8 x).contains r) ++ trivial8 r

theorem R8_table :
    X8.map (R 8) = [[6, 7], [3, 4], [0, 3, 6], [0, 1], [1, 4, 7], [6, 7],
                    [3, 4], [0, 3, 6], [0, 1], [1, 4, 7], [6, 7], [3, 4]] := by decide

theorem S8_table :
    (List.range 9).map S8 =
      [[27, 28, 36, 37, 0, 1, 63, 64], [28, 29, 37, 38, 1, 2, 64, 65], [], [25, 27, 34, 36, 43],
       [25, 29, 34, 38, 43], [], [22, 27, 31, 36, 40], [22, 29, 31, 38, 40], []] := by decide

/-- The residues 2, 5 and 8, and no other residue below 9, admit no solid parameter, so a class of
PG(4,8) has residue in {0,1,3,4,6,7}. -/
theorem S8_empty : ∀ r ∈ List.range 9, (S8 r = [] ↔ r = 2 ∨ r = 5 ∨ r = 8) := by decide

/-! #### Tables without the Gavrilyuk–Matkin list (only Metsch and the modular equality)

Metsch: no non-trivial class with `2 < x ≤ q` or (complement) `q² + 1 - q ≤ x < q² - 1`; so for q = 8 the
non-trivial parameters lie in `[9, 56]`, and by the modular equality `R 8 x` must be non-empty. -/

/-- parameters of PG(3,8) allowed by Metsch's theorem and the modular equality alone -/
def X8mod : List ℕ := (List.range 65).filter fun x => 9 ≤ x && x ≤ 56 && !(R 8 x).isEmpty

theorem X8mod_eq : X8mod = [9, 10, 11, 13, 16, 18, 19, 20, 22, 25, 27, 28, 29, 31, 34, 36, 37, 38, 40, 43,
    45, 46, 47, 49, 52, 54, 55, 56] := by decide

/-- admissible solid parameters for residue `r`, without the Gavrilyuk–Matkin list -/
def S8mod (r : ℕ) : List ℕ := (X8mod.filter fun x => (R 8 x).contains r) ++ trivial8 r

theorem S8mod_table :
    (List.range 9).map S8mod =
      [[9, 10, 18, 19, 27, 28, 36, 37, 45, 46, 54, 55, 0, 1, 63, 64],
       [10, 11, 19, 20, 28, 29, 37, 38, 46, 47, 55, 56, 1, 2, 64, 65], [],
       [9, 16, 18, 25, 27, 34, 36, 43, 45, 52, 54], [11, 16, 20, 25, 29, 34, 38, 43, 47, 52, 56], [],
       [9, 13, 18, 22, 27, 31, 36, 40, 45, 49, 54], [11, 13, 20, 22, 29, 31, 38, 40, 47, 49, 56], []] := by decide

/-- Even without the Gavrilyuk–Matkin list, exactly the residues 2, 5 and 8 admit no solid parameter. -/
theorem S8mod_empty : ∀ r ∈ List.range 9, (S8mod r = [] ↔ r = 2 ∨ r = 5 ∨ r = 8) := by decide

/-- The GM-based table is a sub-table of the unconditional one, and both tables are empty on the same three residues. -/
theorem S8_sub_S8mod : ∀ r ∈ List.range 9, (∀ x ∈ S8 r, x ∈ S8mod r) ∧ (S8mod r = [] ↔ r = 2 ∨ r = 5 ∨ r = 8) := by decide

/-! #### Tables with seven of the eight Gavrilyuk–Matkin exclusions (x = 13 admitted) -/

/-- parameters allowed when only the exclusions of x, 65 - x for x ∈ {9, 10, 11, 16, 18, 19, 20} are assumed -/
def X8b : List ℕ := [13, 22, 25, 27, 28, 29, 31, 34, 36, 37, 38, 40, 43, 52]

/-- `X8b` is exactly the Metsch/modular list `X8mod` without 9, 10, 11, 16, 18, 19, 20 and their complements -/
theorem X8b_eq : X8b = X8mod.filter fun x => !([9, 10, 11, 16, 18, 19, 20, 56, 55, 54, 49, 47, 46, 45].contains x) := by
  decide

def S8b (r : ℕ) : List ℕ := (X8b.filter fun x => (R 8 x).contains r) ++ trivial8 r

theorem S8b_table :
    (List.range 9).map S8b =
      [[27, 28, 36, 37, 0, 1, 63, 64], [28, 29, 37, 38, 1, 2, 64, 65], [], [25, 27, 34, 36, 43, 52],
       [25, 29, 34, 38, 43, 52], [], [13, 22, 27, 31, 36, 40], [13, 22, 29, 31, 38, 40], []] := by decide

theorem S8b_empty : ∀ r ∈ List.range 9, (S8b r = [] ↔ r = 2 ∨ r = 5 ∨ r = 8) := by decide

/-! ### 5b. Tables and sieve for q = 7 (only Metsch and the modular equality)

Metsch: no non-trivial class with `2 < x ≤ 7` or (complement) `43 ≤ x < 48`; so for q = 7 the non-trivial
parameters lie in `[8, 42]`, and by the modular equality `R 7 x` must be non-empty. -/

/-- parameters of PG(3,7) allowed by Metsch's theorem and the modular equality -/
def X7mod : List ℕ := (List.range 51).filter fun x => 8 ≤ x && x ≤ 42 && !(R 7 x).isEmpty

theorem X7mod_eq : X7mod = [8, 9, 10, 13, 16, 17, 18, 21, 24, 25, 26, 29, 32, 33, 34, 37, 40, 41, 42] := by
  decide

/-- trivial parameters of PG(3,7) with their plane residue -/
def trivial7 (r : ℕ) : List ℕ := if r = 1 then [1, 2, 49, 50] else if r = 0 then [0, 1, 48, 49] else []

/-- admissible solid parameters for residue `r` in PG(4,7) -/
def S7mod (r : ℕ) : List ℕ := (X7mod.filter fun x => (R 7 x).contains r) ++ trivial7 r

theorem S7mod_table :
    (List.range 8).map S7mod =
      [[16, 17, 32, 33, 0, 1, 48, 49], [17, 18, 33, 34, 1, 2, 49, 50], [8, 13, 24, 29, 40],
       [10, 13, 26, 29, 42], [9, 16, 25, 32, 41], [9, 18, 25, 34, 41], [8, 21, 24, 37, 40],
       [10, 21, 26, 37, 42]] := by decide

/-- Size sieve for q = 7 (θ₂ = 57 = 3 · 19): `57 ∣ D (8 - D)` iff `D ≡ 0, 8, 27, 38 (mod 57)`. -/
theorem sieve7 (D : ℤ) : (57 : ℤ) ∣ D * (8 - D) ↔ (D % 57 = 0 ∨ D % 57 = 8 ∨ D % 57 = 27 ∨ D % 57 = 38) := by
  rw [Int.dvd_iff_emod_eq_zero]
  have hD : 57 * (D / 57) + D % 57 = D := Int.mul_ediv_add_emod D 57
  have h0 : 0 ≤ D % 57 := Int.emod_nonneg _ (by norm_num)
  have h1 : D % 57 < 57 := Int.emod_lt_of_pos _ (by norm_num)
  generalize D / 57 = a at hD
  generalize D % 57 = b at hD h0 h1 ⊢
  have e : D * (8 - D) = b * (8 - b) + 57 * (8 * a - 57 * a * a - 2 * a * b) := by rw [← hD]; ring
  rw [e, Int.add_mul_emod_self_left]
  interval_cases b <;> decide

/-- Size sieve for q = 8 (θ₂ = 73 is prime): `73 ∣ D (9 - D)` iff `D ≡ 0` or `D ≡ 9 (mod 73)`.
With `D = 9C = 9t - 8r` this leaves 16 sizes for each of residues 0 and 1 and 14 for each other allowed residue. -/
theorem sieve8 (D : ℤ) : (73 : ℤ) ∣ D * (9 - D) ↔ (D % 73 = 0 ∨ D % 73 = 9) := by
  rw [Int.dvd_iff_emod_eq_zero]
  have hD : 73 * (D / 73) + D % 73 = D := Int.mul_ediv_add_emod D 73
  have h0 : 0 ≤ D % 73 := Int.emod_nonneg _ (by norm_num)
  have h1 : D % 73 < 73 := Int.emod_lt_of_pos _ (by norm_num)
  generalize D / 73 = a at hD
  generalize D % 73 = b at hD h0 h1 ⊢
  have e : D * (9 - D) = b * (9 - b) + 73 * (9 * a - 73 * a * a - 2 * a * b) := by rw [← hD]; ring
  rw [e, Int.add_mul_emod_self_left]
  interval_cases b <;> decide

/-- Combined with `theta2_dvd` (q = 8): for every class of PG(4,8), `D = (q+1)C` satisfies `D ≡ 0, 9 (mod 73)`. -/
theorem sieve8_of_moment (D s : ℤ) (h : (8 ^ 2 + 8 + 1) * s = 8 * D * ((8 + 1) ^ 2 * (8 ^ 2 + 1) - D)) :
    D % 73 = 0 ∨ D % 73 = 9 := by
  have := theta2_dvd 8 D s h
  norm_num at this
  exact (sieve8 D).1 this


/-- Combined with `theta2_dvd` (q = 7): for every class of PG(4,7), `D = (q+1)C` satisfies
`D ≡ 0, 8, 27, 38 (mod 57)`. -/
theorem sieve7_of_moment (D s : ℤ) (h : (7 ^ 2 + 7 + 1) * s = 7 * D * ((7 + 1) ^ 2 * (7 ^ 2 + 1) - D)) :
    D % 57 = 0 ∨ D % 57 = 8 ∨ D % 57 = 27 ∨ D % 57 = 38 := by
  have := theta2_dvd 7 D s h
  norm_num at this
  exact (sieve7 D).mp this

/-! ### 7. Parameter tables for Theorem D (Section 6 of the paper) -/

/-- parameters `q < x ≤ (q² + 1)/2` allowed by the modular equality (Table 4, second column) -/
def XD (q : ℕ) : List ℕ := (List.range ((q * q + 1) / 2 + 1)).filter fun x => q < x && !(R q x).isEmpty

theorem XD_table :
    XD 4 = [5, 6, 7] ∧ XD 5 = [6, 8, 9, 10, 12, 13] ∧
    XD 7 = [8, 9, 10, 13, 16, 17, 18, 21, 24, 25] ∧
    XD 8 = [9, 10, 11, 13, 16, 18, 19, 20, 22, 25, 27, 28, 29, 31] ∧
    XD 9 = [10, 12, 16, 17, 20, 21, 22, 25, 26, 30, 32, 36, 37, 40, 41] ∧
    XD 11 = [13, 16, 17, 18, 21, 24, 25, 26, 29, 32, 33, 34, 37, 40, 41, 42, 45, 48, 49, 50, 53, 56,
      57, 58, 61] := by decide

/-- the residues `ν` of the eight excluded parameters of PG(3,8) (Table 4) and of `x = 18` in PG(3,7) -/
theorem RD_table :
    R 8 9 = [0, 3, 6] ∧ R 8 10 = [0, 1] ∧ R 8 11 = [1, 4, 7] ∧ R 8 13 = [6, 7] ∧ R 8 16 = [3, 4] ∧
    R 8 18 = [0, 3, 6] ∧ R 8 19 = [0, 1] ∧ R 8 20 = [1, 4, 7] ∧ R 7 18 = [1, 5] := by decide

/-- q = 9: non-trivial parameters allowed by Theorem D(c), with complements -/
def X9D : List ℕ := [26, 30, 32, 36, 37, 40, 41, 42, 45, 46, 50, 52, 56]

/-- Section 9: with Theorem D(c), a class of PG(4,9) has residue 0, 1, 5 or 6 (trivial sections
only occur for residues 0 and 1). -/
theorem S9D_table :
    X9D.filter (fun x => (R 9 x).contains 0) = [36, 40, 41, 45, 56] ∧
    X9D.filter (fun x => (R 9 x).contains 1) = [26, 37, 41, 42, 46] ∧
    X9D.filter (fun x => (R 9 x).contains 5) = [26, 30, 41, 45, 46, 50] ∧
    X9D.filter (fun x => (R 9 x).contains 6) = [32, 36, 37, 41, 52, 56] ∧
    ∀ r ∈ [2, 3, 4, 7, 8, 9], X9D.filter (fun x => (R 9 x).contains r) = [] := by decide

/-! ### 8. q = 9 (Section 9 of the paper) -/

theorem sieve9 (D : ℤ) : (91 : ℤ) ∣ D * (10 - D) ↔
    (D % 91 = 0 ∨ D % 91 = 10 ∨ D % 91 = 49 ∨ D % 91 = 52) := by
  rw [Int.dvd_iff_emod_eq_zero]
  have hD : 91 * (D / 91) + D % 91 = D := Int.mul_ediv_add_emod D 91
  have h0 : 0 ≤ D % 91 := Int.emod_nonneg _ (by norm_num)
  have h1 : D % 91 < 91 := Int.emod_lt_of_pos _ (by norm_num)
  generalize D / 91 = a at hD
  generalize D % 91 = b at hD h0 h1 ⊢
  have e : D * (10 - D) = b * (10 - b) + 91 * (10 * a - 91 * a * a - 2 * a * b) := by rw [← hD]; ring
  rw [e, Int.add_mul_emod_self_left]
  interval_cases b <;> decide

/-- Combined with `theta2_dvd` (q = 9): for every class of PG(4,9), `D = (q+1)C` satisfies
`D ≡ 0, 10, 49, 52 (mod 91)`. -/
theorem sieve9_of_moment (D s : ℤ) (h : (9 ^ 2 + 9 + 1) * s = 9 * D * ((9 + 1) ^ 2 * (9 ^ 2 + 1) - D)) :
    D % 91 = 0 ∨ D % 91 = 10 ∨ D % 91 = 49 ∨ D % 91 = 52 := by
  have := theta2_dvd 9 D s h
  norm_num at this
  exact (sieve9 D).mp this

/-- admissible non-trivial solid parameters for q = 9 and residue `r`, when the non-trivial classes of PG(3,9)
have parameters in `A` (closed under complementation) -/
def S9 (A : List ℕ) (r : ℕ) : List ℕ := A.filter fun x => (R 9 x).contains r

/-- Section 9: an auxiliary three-case residue calculation, for the three narrower sets A1, A2, A3 below
(not the hypothesis set of Theorem E); only residues 0, 1, 5, 6 remain. -/
theorem S9E_table :
    let A1 := [26, 30, 40, 41, 42, 52, 56]
    let A2 := [30, 36, 40, 41, 42, 46, 52]
    let A3 := [30, 37, 40, 41, 42, 45, 52]
    (S9 A1 0 = [40, 41, 56] ∧ S9 A1 1 = [26, 41, 42] ∧ S9 A1 5 = [26, 30, 41] ∧ S9 A1 6 = [41, 52, 56]) ∧
    (S9 A2 0 = [36, 40, 41] ∧ S9 A2 1 = [41, 42, 46] ∧ S9 A2 5 = [30, 41, 46] ∧ S9 A2 6 = [36, 41, 52]) ∧
    (S9 A3 0 = [40, 41, 45] ∧ S9 A3 1 = [37, 41, 42] ∧ S9 A3 5 = [30, 41, 45] ∧ S9 A3 6 = [37, 41, 52]) ∧
    (∀ r ∈ [2, 3, 4, 7, 8, 9], S9 A1 r = [] ∧ S9 A2 r = [] ∧ S9 A3 r = []) := by decide

/-- Theorem E, §9.2: the two hypotheses A ⊆ {26,30,36,40,41} and A ⊆ {26,30,37,40,41} (with complements);
only residues 0, 1, 5, 6 remain. -/
theorem S9F_table :
    let A4 := [26, 30, 36, 40, 41, 42, 46, 52, 56]
    let A5 := [26, 30, 37, 40, 41, 42, 45, 52, 56]
    (S9 A4 0 = [36, 40, 41, 56] ∧ S9 A4 1 = [26, 41, 42, 46] ∧ S9 A4 5 = [26, 30, 41, 46] ∧ S9 A4 6 = [36, 41, 52, 56]) ∧
    (S9 A5 0 = [40, 41, 45, 56] ∧ S9 A5 1 = [26, 37, 41, 42] ∧ S9 A5 5 = [26, 30, 41, 45] ∧ S9 A5 6 = [37, 41, 52, 56]) ∧
    (∀ r ∈ [2, 3, 4, 7, 8, 9], S9 A4 r = [] ∧ S9 A5 r = []) := by decide

/-- Theorem F, §9.3: the two hypotheses A ⊆ {26,30,32,36,40,41} and A ⊆ {26,30,32,37,40,41} (with complements);
only residues 0, 1, 5, 6 remain. -/
theorem S9G_table :
    let A6 := [26, 30, 32, 36, 40, 41, 42, 46, 50, 52, 56]
    let A7 := [26, 30, 32, 37, 40, 41, 42, 45, 50, 52, 56]
    (S9 A6 0 = [36, 40, 41, 56] ∧ S9 A6 1 = [26, 41, 42, 46] ∧ S9 A6 5 = [26, 30, 41, 46, 50] ∧
      S9 A6 6 = [32, 36, 41, 52, 56]) ∧
    (S9 A7 0 = [40, 41, 45, 56] ∧ S9 A7 1 = [26, 37, 41, 42] ∧ S9 A7 5 = [26, 30, 41, 45, 50] ∧
      S9 A7 6 = [32, 37, 41, 52, 56]) ∧
    (∀ r ∈ [2, 3, 4, 7, 8, 9], S9 A6 r = [] ∧ S9 A7 r = []) := by decide

/-- Lemma 9.2(b): for q = 9 the index sum of a line is r + 9χ, so the ten values k_P - r sum to 0 mod 3. -/
theorem line_sum_mod3 (k : Fin 10 → ℤ) (r χ : ℤ) (h : ∑ i, k i = r + 9 * χ) :
    (3 : ℤ) ∣ ∑ i, (k i - r) := by
  rw [Finset.sum_sub_distrib, h]
  simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
  exact ⟨3 * χ - 3 * r, by push_cast; ring⟩

/-- the numbers `t` of index-`a` points on a line of a solid all of whose points have index `a` or `b` -/
def lineTypes9 (r a b : ℤ) : List ℕ := (List.range 11).filter fun t => a * t + b * (10 - t) = r ∨ a * t + b * (10 - t) = r + 9

/-- pairs of indices in [-10, 10] — a window containing every admissible point index, since
`0 ≤ 10k - r + x ≤ 91` with `0 ≤ x ≤ 91` forces `-9 ≤ k ≤ 10` — for which a solid with only these two
indices would carry a set meeting every line in 2 or 5 points (or 5 or 8) (Lemma 9.2(c)) -/
def marshallPairs9 (r : ℤ) : List (ℤ × ℤ) :=
  ((List.range 21).flatMap fun i => (List.range 21).filterMap fun j =>
    if i < j then some ((i : ℤ) - 10, (j : ℤ) - 10) else none).filter fun p =>
      let T := lineTypes9 r p.1 p.2
      T ≠ [] && (T.all (fun t => t = 2 || t = 5) || T.all (fun t => t = 5 || t = 8))

theorem lineTypes9_marshall : lineTypes9 5 (-1) 2 = [2, 5] ∧ lineTypes9 6 0 3 = [5, 8] := by decide

theorem marshallPairs9_table :
    marshallPairs9 5 = [(-9, 4), (-9, 10), (-8, 9), (-7, 8), (-6, 7), (-5, 3), (-5, 6), (-3, 4),
      (-2, 3), (-1, 2), (0, 1), (0, 7), (1, 3)] ∧
    marshallPairs9 6 = [(-9, 3), (-7, 10), (-6, 9), (-5, 2), (-5, 8), (-4, 7), (-2, 5), (-1, 1),
      (-1, 4), (-1, 7), (0, 3), (1, 2)] := by decide

/-- Lemma 9.2(b): a solid meeting B meets it in at least 92 points; if every solid does, |B| ≥ 829. -/
theorem B_bound (b : ℕ) (h : 92 * 7381 ≤ 820 * b) : 829 ≤ b := by omega

/-- at most nine points outside a given set miss some solid: 9 · θ₃ + 1 = θ₄ and 9 · θ₃ < θ₄ for q = 9 -/
theorem nine_points : 9 * 820 + 1 = 7381 ∧ 9 * 820 < 7381 := by norm_num

end CLPG48


===== lean/Segre/Moments.lean =====

/-
Counting identities of "Cameron--Liebler line classes of PG(n,7) and PG(n,8), n ≥ 4":
Lemma 3.1 (global moments), Lemma 3.3 (plane moments inside a solid), Lemma 6.1(a), and the
one projective-space count Mathlib supplies directly (a line has q + 1 points).

Every statement is over `ℚ`.  The hypotheses are the tuple decompositions printed in the paper's
proofs; the conclusions are the printed formulas.  Nothing here asserts the geometric hypotheses
themselves: the incidence counts that produce the tuple decompositions are not in Mathlib at the
pin, and the paper says so.
-/
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.LinearAlgebra.Projectivization.Cardinality

namespace CLPG48

/-! ### Theta symbols -/

/-- `θ₂ = q² + q + 1`, the number of points of a projective plane. -/
def th2q (q : ℚ) : ℚ := q ^ 2 + q + 1

/-- `θ₃ = q³ + q² + q + 1`, the number of points of a solid. -/
def th3q (q : ℚ) : ℚ := q ^ 3 + q ^ 2 + q + 1

/-- `θ₃ − θ₂ = q³`: the step that turns the plain second moment into the solid one. -/
theorem th3q_sub_th2q (q : ℚ) : th3q q - th2q q = q ^ 3 := by
  unfold th3q th2q; ring

/-- `θ₂ − (q + 1) = q²`: the same step one dimension down, for the planes of a solid. -/
theorem th2q_sub_succ (q : ℚ) : th2q q - (q + 1) = q ^ 2 := by
  unfold th2q; ring

/-! ### Lemma 3.1 (b): solid moments

`Tᵢ = Σ_T x_T^i`.  The tuple decomposition of the paper's proof is
`Tᵢ = θ₃ Sᵢ + θ₂ U_l + (q+1) U_pl + U_s`, with `U_l = θ₃(C − Sᵢ)` for `i ≥ 3` and `U_pl = 0` for
`i ≤ 2`.  Each theorem takes that decomposition as its hypothesis and returns the printed
formula. -/

/-- Lemma 3.1(b), second moment: `Σ_T x_T² = q³ S₂ + θ₂ C²`. -/
theorem global_solid_second (q C S2 Ul T2 : ℚ)
    (hUl : Ul = C ^ 2 - S2)
    (hT : T2 = th3q q * S2 + th2q q * Ul) :
    T2 = q ^ 3 * S2 + th2q q * C ^ 2 := by
  subst hT; subst hUl; unfold th3q th2q; ring

/-- Lemma 3.1(b), third moment: `Σ_T x_T³ = α S₃ + θ₂θ₃ C + (q+1)(C³ − θ₃C)`,
`α = θ₃ − θ₂θ₃ + (q+1)(θ₃ − 1)`. -/
theorem global_solid_third (q C S3 T3 : ℚ)
    (hT : T3 = th3q q * S3 + th2q q * (th3q q * (C - S3))
        + (q + 1) * (C ^ 3 - S3 - th3q q * (C - S3))) :
    T3 = (th3q q - th2q q * th3q q + (q + 1) * (th3q q - 1)) * S3
        + th2q q * th3q q * C + (q + 1) * (C ^ 3 - th3q q * C) := by
  subst hT; unfold th3q th2q; ring

/-! ### Lemma 3.1 (c): plane moments

`Pᵢ = Σ_π c(π)^i`, with `Pᵢ = ρ Sᵢ + θ₂ U_l + U_pl` and `ρ = (q²+1)θ₂`. -/

/-- Lemma 3.1(c), second moment: `Σ_π c(π)² = (ρ − θ₂) S₂ + θ₂ C²`. -/
theorem global_plane_second (q C S2 Ul P2 : ℚ)
    (hUl : Ul = C ^ 2 - S2)
    (hP : P2 = (q ^ 2 + 1) * th2q q * S2 + th2q q * Ul) :
    P2 = ((q ^ 2 + 1) * th2q q - th2q q) * S2 + th2q q * C ^ 2 := by
  subst hP; subst hUl; ring

/-- Lemma 3.1(c), third moment: `Σ_π c(π)³ = β S₃ + θ₂θ₃ C + C³ − θ₃ C`,
`β = ρ − θ₂θ₃ + θ₃ − 1`. -/
theorem global_plane_third (q C S3 P3 : ℚ)
    (hP : P3 = (q ^ 2 + 1) * th2q q * S3 + th2q q * (th3q q * (C - S3))
        + (C ^ 3 - S3 - th3q q * (C - S3))) :
    P3 = ((q ^ 2 + 1) * th2q q - th2q q * th3q q + th3q q - 1) * S3
        + th2q q * th3q q * C + C ^ 3 - th3q q * C := by
  subst hP; unfold th3q th2q; ring

/-- Lemma 3.1(d): `Σ_T x_T⁴ − q Σ_π c(π)⁴ = γ S₄ + δ C + C⁴`, with `γ = q⁶` and
`δ = −q³θ₃` — the paper prints `γ`, `δ` expanded; this is the same identity. -/
theorem global_fourth (q C S4 T4 P4 Ul Upl Us : ℚ)
    (hUl : Ul = th3q q * (C - S4))
    (hP : P4 = (q ^ 2 + 1) * th2q q * S4 + th2q q * Ul + Upl)
    (hUs : Us = C ^ 4 - S4 - Ul - Upl)
    (hT : T4 = th3q q * S4 + th2q q * Ul + (q + 1) * Upl + Us) :
    T4 - q * P4 = q ^ 6 * S4 + (-(q ^ 3) * th3q q) * C + C ^ 4 := by
  subst hT; subst hUs; subst hP; subst hUl
  unfold th3q th2q; ring

/-! ### Lemma 3.3: the planes inside a solid

A point of a solid lies in `θ₂` of its planes, a pair of distinct points in `q + 1`. -/

/-- Lemma 3.3, plane second moment: `Σ_{π⊂T} c(π)² = q² S₂ + (q+1)x²`. -/
theorem insolid_plane_second (q x S2 T2 : ℚ)
    (hT : T2 = th2q q * S2 + (q + 1) * (x ^ 2 - S2)) :
    T2 = q ^ 2 * S2 + (q + 1) * x ^ 2 := by
  subst hT; unfold th2q; ring

/-- Lemma 3.3, point second moment inside a solid: `(q²+q) S₂ = θ₂ x − x²`. -/
theorem insolid_point_second (q x S2 : ℚ) (hq : q ≠ 0) (hq1 : q + 1 ≠ 0)
    (h : S2 = (th2q q * x - x ^ 2) / (q ^ 2 + q)) :
    (q ^ 2 + q) * S2 = th2q q * x - x ^ 2 := by
  subst h
  have hd : (q ^ 2 + q : ℚ) ≠ 0 := by
    have : (q ^ 2 + q : ℚ) = q * (q + 1) := by ring
    rw [this]; exact mul_ne_zero hq hq1
  field_simp

/-! ### Lemma 6.1(a): incident degrees -/

/-- `u_P + w_π = x + (q+1) s(P,π)` from `u = (q²+q)c + x`, `w = (q+1)c'`, `s = qc + c'`. -/
theorem pg3_incident_degree (q c cp x : ℚ) :
    (q ^ 2 + q) * c + x + (q + 1) * cp = x + (q + 1) * (q * c + cp) := by ring

/-! ### A line has `q + 1` points (Mathlib) -/

/-- Every line of `PG(3,q)` — a two-dimensional `𝔽_q`-subspace — has `|𝔽_q| + 1` points.  This is
the one projective-space cardinality Mathlib supplies directly; the incidence counts — `θ₂` lines
through a point and `ρ` planes through a point in PG(4,q) — are not available at the pin. -/
theorem projectiveLine_card (K W : Type*) [Field K] [Fintype K]
    [AddCommGroup W] [Module K W] [Finite W] (h : Module.finrank K W = 2) :
    Nat.card (Projectivization K W) = Nat.card K + 1 := by
  rw [Projectivization.card_of_finrank K W h]
  simp [Finset.sum_range_succ, Nat.add_comm]

end CLPG48


===== lean/Segre/Farkas.lean =====

/-
Section 4.1 of "Cameron--Liebler line classes of PG(n,7) and PG(n,8), n ≥ 4": the soundness of a
Farkas certificate, and the arithmetic step that turns Proposition 6.6 into Theorem D.

The paper proves that a system has no non-negative real solution by exhibiting rational
multipliers `y` with `yᵀA ≥ 0` and `yᵀb < 0` (the certificate inequality of §4.1, every variable bound at `0 ≤ z`).
`farkas_sound` is that principle.  The 79 certificates of Proposition 6.6, plus seven validation
certificates, are checked by `pg3sys/check_gm.py` in exact rational arithmetic; they are not decoded in Lean.
-/
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Matrix.Basic
import Segre.CameronLieblerPG48

open Finset

namespace CLPG48

/-- Farkas soundness for equalities with non-negative variables: if `yᵀA ≥ 0` componentwise and
`yᵀb < 0`, then `Ax = b` has no solution with `x ≥ 0`. -/
theorem farkas_sound {m n : Type*} [Fintype m] [Fintype n]
    (A : Matrix m n ℚ) (b : m → ℚ) (y : m → ℚ)
    (hw : ∀ j, 0 ≤ ∑ i, y i * A i j) (hb : (∑ i, y i * b i) < 0) :
    ¬ ∃ x : n → ℚ, (∀ j, 0 ≤ x j) ∧ (∀ i, (∑ j, A i j * x j) = b i) := by
  rintro ⟨x, hx, hAx⟩
  have hkey : (∑ i, y i * b i) = ∑ j, x j * (∑ i, y i * A i j) := by
    calc ∑ i, y i * b i = ∑ i, y i * ∑ j, A i j * x j := by
          refine Finset.sum_congr rfl fun i _ => ?_
          rw [hAx i]
      _ = ∑ i, ∑ j, y i * (A i j * x j) := by
          refine Finset.sum_congr rfl fun i _ => ?_
          rw [Finset.mul_sum]
      _ = ∑ j, ∑ i, y i * (A i j * x j) := Finset.sum_comm
      _ = ∑ j, x j * (∑ i, y i * A i j) := by
          refine Finset.sum_congr rfl fun j _ => ?_
          rw [Finset.mul_sum]
          refine Finset.sum_congr rfl fun i _ => ?_
          ring
  have hnonneg : 0 ≤ ∑ j, x j * (∑ i, y i * A i j) :=
    Finset.sum_nonneg fun j _ => mul_nonneg (hx j) (hw j)
  linarith

/-- The same principle for a system with two-sided row bounds `l ≤ Az ≤ u` and variable bounds
`λ ≤ z ≤ μ`, in the form the paper uses: positive multipliers on lower bounds, negative on upper
bounds, and the resulting bound contradiction. -/
theorem farkas_bounds_sound {m n : Type*} [Fintype m] [Fintype n]
    (A : Matrix m n ℚ) (l u : m → ℚ) (lam mu : n → ℚ) (y : m → ℚ)
    (hbox : (∑ j, (if 0 < ∑ i, y i * A i j then (∑ i, y i * A i j) * mu j
                      else (∑ i, y i * A i j) * lam j))
              < ∑ i, (if 0 < y i then y i * l i else y i * u i)) :
    ¬ ∃ z : n → ℚ,
        (∀ i, l i ≤ ∑ j, A i j * z j ∧ (∑ j, A i j * z j) ≤ u i) ∧
        (∀ j, lam j ≤ z j ∧ z j ≤ mu j) := by
  rintro ⟨z, hz, hzb⟩
  have hsplit : (∑ i, y i * (∑ j, A i j * z j))
      = ∑ j, z j * (∑ i, y i * A i j) := by
    calc ∑ i, y i * (∑ j, A i j * z j) = ∑ i, ∑ j, y i * (A i j * z j) := by
          refine Finset.sum_congr rfl fun i _ => ?_
          rw [Finset.mul_sum]
      _ = ∑ j, ∑ i, y i * (A i j * z j) := Finset.sum_comm
      _ = ∑ j, z j * (∑ i, y i * A i j) := by
          refine Finset.sum_congr rfl fun j _ => ?_
          rw [Finset.mul_sum]
          refine Finset.sum_congr rfl fun i _ => ?_
          ring
  -- lower bound for `yᵀAz` from the row bounds, upper bound from the variable bounds
  have hlow : (∑ i, (if 0 < y i then y i * l i else y i * u i))
      ≤ ∑ i, y i * (∑ j, A i j * z j) := by
    refine Finset.sum_le_sum fun i _ => ?_
    by_cases hy : 0 < y i
    · simp only [hy, if_true]
      exact mul_le_mul_of_nonneg_left (hz i).1 hy.le
    · simp only [hy, if_false]
      have : y i ≤ 0 := le_of_not_gt hy
      exact mul_le_mul_of_nonpos_left (hz i).2 this
  have hhigh : (∑ i, y i * (∑ j, A i j * z j))
      ≤ ∑ j, (if 0 < ∑ i, y i * A i j then (∑ i, y i * A i j) * mu j
              else (∑ i, y i * A i j) * lam j) := by
    rw [hsplit]
    refine Finset.sum_le_sum fun j _ => ?_
    by_cases hj : 0 < ∑ i, y i * A i j
    · simp only [hj, if_true]
      calc z j * (∑ i, y i * A i j) = (∑ i, y i * A i j) * z j := by ring
        _ ≤ (∑ i, y i * A i j) * mu j := mul_le_mul_of_nonneg_left (hzb j).2 hj.le
    · simp only [hj, if_false]
      have hw0 : (∑ i, y i * A i j) ≤ 0 := le_of_not_gt hj
      calc z j * (∑ i, y i * A i j) = (∑ i, y i * A i j) * z j := by ring
        _ ≤ (∑ i, y i * A i j) * lam j := mul_le_mul_of_nonpos_left (hzb j).1 hw0
  exact not_lt_of_ge (le_trans hlow hhigh) hbox

/-! ### Proposition 6.6 → Theorem D: the arithmetic of the parameter lists

`XD q` is Table 4's second column: the parameters `q < x ≤ (q²+1)/2` allowed by the modular
equality.  Proposition 6.6 refutes the excluded parameters listed in the paper; removing them
gives exactly the list of Theorem D.  These four `decide` checks are the step from the
proposition to the theorem; the proof of the proposition itself is the certificate computation. -/

/-- Theorem D(a), arithmetic step: `q = 7`. -/
theorem theoremD_7 :
    (XD 7).filter (fun x => !([8, 9, 10, 13, 16, 17].contains x)) = [18, 21, 24, 25] := by
  decide

/-- Theorem D(b), arithmetic step: `q = 8`. -/
theorem theoremD_8 :
    (XD 8).filter (fun x => !([9, 10, 11, 13, 16, 18, 19, 20].contains x))
      = [22, 25, 27, 28, 29, 31] := by
  decide

/-- Theorem D(c), arithmetic step: `q = 9`. -/
theorem theoremD_9 :
    (XD 9).filter (fun x => !([10, 12, 16, 17, 20, 21, 22, 25].contains x))
      = [26, 30, 32, 36, 37, 40, 41] := by
  decide

/-- Theorem D(d), arithmetic step: `q = 11`. -/
theorem theoremD_11 :
    (XD 11).filter (fun x => !([13, 16, 17, 18, 21, 24, 25, 26, 29, 32, 33, 34].contains x))
      = [37, 40, 41, 42, 45, 48, 49, 50, 53, 56, 57, 58, 61] := by
  decide

end CLPG48


===== lean/Segre/Bridge.lean =====

/-
Layer-10 bridge module for "Cameron--Liebler line classes of PG(n,7) and PG(n,8), n ≥ 4".

The executable tables of the paper (`R`, `S8b`, `S7mod`, `XD`) are lists computed by `decide`.
These lemmas connect them to the mathematical objects they stand for: membership in the residue
list `R q x`, and the soundness of the admissible-parameter tables (every parameter listed is
either a trivial type of the given residue or is allowed by the Gavrilyuk--Metsch congruence).
-/
import Segre.CameronLieblerPG48

namespace CLPG48

/-- Membership in the executable residue list is the predicate `allowed`: `R q x` is exactly the
range `0, …, q` filtered by it (the paper's `R_q(x) ⊆ ℤ/(q+1)`). -/
theorem mem_R_iff (q x n : ℕ) (hn : n < q + 1) :
    n ∈ R q x ↔ allowed q x n = true := by
  simp [R, hn]

/-- Every residue in `R q x` is `< q + 1`, i.e. the list really is a subset of `ℤ/(q+1)`. -/
theorem mem_R_lt (q x n : ℕ) (h : n ∈ R q x) : n < q + 1 := by
  simpa [R] using (List.mem_filter.mp h).1

/-- Soundness of the `q = 8` table with `x = 13` admitted: every parameter listed for residue `r`
is either one of the trivial types of that residue or satisfies the modular equality for `r`. -/
theorem S8b_sound (r x : ℕ) (hx : x ∈ S8b r) :
    x ∈ trivial8 r ∨ r ∈ R 8 x := by
  simp only [S8b, List.mem_append, List.mem_filter] at hx
  rcases hx with ⟨-, h2⟩ | h3
  · exact Or.inr (List.contains_iff_mem.mp h2)
  · exact Or.inl h3

/-- The same for the `q = 7` table (Metsch and the modular equality only). -/
theorem S7mod_sound (r x : ℕ) (hx : x ∈ S7mod r) :
    x ∈ trivial7 r ∨ r ∈ R 7 x := by
  simp only [S7mod, List.mem_append, List.mem_filter] at hx
  rcases hx with ⟨-, h2⟩ | h3
  · exact Or.inr (List.contains_iff_mem.mp h2)
  · exact Or.inl h3

/-- The parameters of Table 4's second column are the ones the modular equality allows: `x ∈ XD q` implies
`q < x`, `x ≤ (q²+1)/2` with that bound the exact floor of `q²/2` (`2 * ((q²+1)/2) = q² + (q² - 2*(q²/2))`),
and `R q x` non-empty. -/
theorem XD_sound (q x : ℕ) (hx : x ∈ XD q) :
    2 * ((q * q + 1) / 2) = q * q + (q * q - 2 * (q * q / 2)) ∧
      q < x ∧ x ≤ (q * q + 1) / 2 ∧ R q x ≠ [] := by
  simp only [XD, List.mem_filter, List.mem_range] at hx
  obtain ⟨hlt, hbody⟩ := hx
  have hq : q < x := by
    have := hbody
    simp only [Bool.and_eq_true, decide_eq_true_eq] at this
    exact this.1
  have hne : R q x ≠ [] := by
    have h2 := hbody
    simp only [Bool.and_eq_true, Bool.not_eq_true'] at h2
    have h3 : (R q x).isEmpty = false := h2.2
    simpa [List.isEmpty_eq_false_iff] using h3
  have hfloor : 2 * ((q * q + 1) / 2) = q * q + (q * q - 2 * (q * q / 2)) := by omega
  have hbound : x ≤ (q * q + 1) / 2 := by omega
  exact ⟨hfloor, hq, hbound, hne⟩

end CLPG48


===== lean/Check.lean =====

import Segre

/-! Axiom report for every declaration the paper cites.  Build: `lake build && lake env lean Check.lean`. -/
open CLPG48
#check @residue_lemma
#check @point_lemma
#check @second_moment_scaled
#check @theta2_dvd
#check @sieve8
#check @sieve8_of_moment
#check @sieve7
#check @sieve7_of_moment
#check @X7mod_eq
#check @S7mod_table
#check @triv_r1_x1
#check @triv_r1_x2
#check @triv_r1_xq2
#check @triv_r1_all
#check @triv_r0_x0
#check @triv_r0_x1
#check @triv_r0_xq2
#check @triv_r0_xq2m1
#check @R8_table
#check @S8_table
#check @S8_empty
#check @X8b_eq
#check @S8b_table
#check @S8b_empty
#check @X8mod_eq
#check @S8mod_table
#check @S8mod_empty
#check @S8_sub_S8mod
#check @XD_table
#check @RD_table
#check @S9D_table
#check @sieve9
#check @sieve9_of_moment
#check @S9E_table
#check @S9F_table
#check @S9G_table
#check @line_sum_mod3
#check @lineTypes9_marshall
#check @marshallPairs9_table
#check @B_bound
#check @nine_points
#check @th3q_sub_th2q
#check @th2q_sub_succ
#check @global_solid_second
#check @global_solid_third
#check @global_plane_second
#check @global_plane_third
#check @global_fourth
#check @insolid_plane_second
#check @insolid_point_second
#check @pg3_incident_degree
#check @projectiveLine_card
#check @farkas_sound
#check @farkas_bounds_sound
#check @theoremD_7
#check @theoremD_8
#check @theoremD_9
#check @theoremD_11
#check @mem_R_iff
#check @mem_R_lt
#check @S8b_sound
#check @S7mod_sound
#check @XD_sound

#print axioms residue_lemma
#print axioms point_lemma
#print axioms second_moment_scaled
#print axioms theta2_dvd
#print axioms sieve8
#print axioms sieve8_of_moment
#print axioms sieve7
#print axioms sieve7_of_moment
#print axioms X7mod_eq
#print axioms S7mod_table
#print axioms triv_r1_x1
#print axioms triv_r1_x2
#print axioms triv_r1_xq2
#print axioms triv_r1_all
#print axioms triv_r0_x0
#print axioms triv_r0_x1
#print axioms triv_r0_xq2
#print axioms triv_r0_xq2m1
#print axioms R8_table
#print axioms S8_table
#print axioms S8_empty
#print axioms X8b_eq
#print axioms S8b_table
#print axioms S8b_empty
#print axioms X8mod_eq
#print axioms S8mod_table
#print axioms S8mod_empty
#print axioms S8_sub_S8mod
#print axioms XD_table
#print axioms RD_table
#print axioms S9D_table
#print axioms sieve9
#print axioms sieve9_of_moment
#print axioms S9E_table
#print axioms S9F_table
#print axioms S9G_table
#print axioms line_sum_mod3
#print axioms lineTypes9_marshall
#print axioms marshallPairs9_table
#print axioms B_bound
#print axioms nine_points
#print axioms th3q_sub_th2q
#print axioms th2q_sub_succ
#print axioms global_solid_second
#print axioms global_solid_third
#print axioms global_plane_second
#print axioms global_plane_third
#print axioms global_fourth
#print axioms insolid_plane_second
#print axioms insolid_point_second
#print axioms pg3_incident_degree
#print axioms projectiveLine_card
#print axioms farkas_sound
#print axioms farkas_bounds_sound
#print axioms theoremD_7
#print axioms theoremD_8
#print axioms theoremD_9
#print axioms theoremD_11
#print axioms mem_R_iff
#print axioms mem_R_lt
#print axioms S8b_sound
#print axioms S7mod_sound
#print axioms XD_sound

