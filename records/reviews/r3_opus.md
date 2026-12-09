# Referee report: Cameron–Liebler line classes of PG(n,7) and PG(n,8) — findings

**F1 — MAJOR — §13, "Remark 9.1 records exactly which pairs remain if they fail"**

- **What is wrong.** No Remark 9.1 is printed. The only remark is Remark 9.2 (§9.3), and it concerns q = 5, not the pairs that survive if Theorem E's hypotheses fail.
- **Residual numbering.** "Remark 9.2" has no predecessor, so its number is left over from an earlier draft.
- **Same sentence, second error.** It says Theorem E is "conditional on three specific non-existences". Theorem E has two conditions: 32 ∉ A₉, and not both 36 and 37.
- **Correction.**
  - Renumber Remark 9.2 as Remark 9.1.
  - Either add a remark listing the surviving pairs, or point to the surviving pairs of §9 (the "Table 9" of F2).
  - Replace "three" with "two".

**F2 — MAJOR — §9.2 proof of Theorem E, "by Farkas certificates (Table 9)"; §10.1 row "Tables 1–9"**

- **What is wrong.** The paper prints eight captioned tables. Table 9 does not exist.
- **Consequence.** The certificates for the six residual q = 9 pairs, on which Theorem E rests, are cited to a table that is not in the paper.
- **Correction.** Print the table of the six pairs and their certificate data, or remove the reference. Change "Tables 1–9" to the tables actually printed.

**F3 — MAJOR — undefined equation labels**

- **The dangling labels.**
  - §1.3: "the bounds (6)".
  - §10.1 Theorem E row: "the bounds (6)".
  - Theorem E proof: "together with (6)" and "re-checks the bounds (6)".
  - §9.1: "Comparing with (3)".
  - §9.1: "holds by (5)".
  - §9.1: "The second equation of (F2)".
- **What is wrong.** No display in the paper carries these labels. The bound (6) is load-bearing for Theorem E.
- **Correction.** Number the displays: the line-sum identity, the λ_u ≤ a_{k,x} ≤ Λ_u bounds, and the line–flag equation groups. Make the references point to those numbers.

**F4 — MINOR — §9.1, "condition (P2) of Lemma 6.5 holds by (5)"**

- **What is wrong.** Condition (P2) belongs to Lemma 6.2. Lemma 6.5 is the soundness of Π_q.
- **Correction.** Change to "(P2) of Lemma 6.2".

**F5 — MINOR — §4.2, "This step applies to the twelve pairs of Table 6; the other two of the fourteen q = 7 pairs have no integer particular solution"**

- **What is wrong.** Table 6 lists the q = 8 pairs. The twelve q = 7 lattice pairs are in Table 3, the q = 7 table of the fourteen pairs. As written, the sentence implies the lattice step was not used for q = 7, which contradicts §5.
- **Correction.** "applies to the twelve q = 7 pairs of Table 3 and the twelve q = 8 pairs of Table 6".

**F6 — MINOR — §1.3, "Six numbered results are covered only in part … Theorem D is the seventh partial entry, and the table row of §10.1 is partial in the same sense (… not the index-range columns or Table 6)"**

- **Theorem E omitted.** Theorem E is partial by the same paragraph's own description and by §10.1, so there are eight partial results. STATEMENT_SHEET also counts 8 WEAKER.
- **Tables omitted.** Tables 3, 7 and 8 also have no Lean counterpart.
- **Wrong section.** §14 says the non-formalised results are named "in its verification section"; the inventory is §10.1, not §11.
- **Correction.**
  - Say "eight partial entries (… Theorem E …)".
  - Say "not the index-range columns or Tables 3, 6, 7, 8".
  - In §14, say "§10.1".

**F7 — MAJOR — `Moments.lean:99` `insolid_point_second`; §1.3 "Lemma 3.3 (the plane second moment and a rescaled point second moment…)"; §10.1 "No other discrepancy is recorded"**

- **What is wrong.** The hypothesis is `S2 = (th2q q * x - x ^ 2) / (q ^ 2 + q)`. The conclusion is the same equation multiplied by q² + q. The declaration assumes the identity it is cited for and carries no content of Lemma 3.3.
- **Consequences.**
  - Listing it as covering Lemma 3.3 overstates the kernel's contribution.
  - The STATEMENT_SHEET "WEAKER" relation overstates it too; this is a restatement, not a weaker claim.
  - §10.1's "No other discrepancy" is false. See also F8, F10, and the `global_fourth` docstring in F10.
- **Correction.** Either replace it with a genuine implication from the in-solid tuple decomposition, θ₂S₂ + (x² − S₂) = θ₂x, or drop it from the coverage. Disclose it as a restatement.

**F8 — MAJOR — `CameronLieblerPG48.lean:351` `S9E_table`, cited in §1.3, §10.1 and the sheet as representing Theorem E**

- **What is wrong.** Its docstring reads "Theorem E (Section 11): the three hypotheses A ⊆ {26,30,40,41}, {30,36,40,41}, {30,37,40,41}". These are not the hypotheses of the printed Theorem E.
- **What the printed proof uses.** The proof uses A ⊆ {26,30,36} or A ⊆ {26,30,37}, which is `S9F_table`. S9F's own docstring calls it "Theorem 11.1 (Draft v8)".
- **Consequence.** `S9E_table` is draft residue with a redundant, different hypothesis set, mislabelled as Theorem E.
- **Correction.** Cite only `S9F_table` for Theorem E. Remove `S9E_table` or relabel it. Fix both docstrings.

**F9 — MINOR — stale numbering in the Lean artefact, against VERIFICATION's claim that "the deferred docstring finding is applied in this re-pin"**

- **The stale docstrings and headers.**
  - `S9D_table`: "Remark 8.1".
  - `### 8. q = 9 (Section 11 of the paper)`: q = 9 is §9 of the paper.
  - `S9E_table`: "Section 11".
  - `S9F_table`: "Theorem 11.1 (Draft v8)".
  - File header: "PG(n,8), n ≥ 4", with a five-item contents list that omits the q = 7 and q = 9 material.
- **What is wrong.** The pin was moved specifically to fix stale section numbers, but these remain.
- **Correction.** Update the docstrings and re-pin.

**F10 — MAJOR — §1.3 "the algebraic step from the printed tuple decompositions"; §10.1 "The proof of Lemma 3.1 compresses three facts into one sentence: U₁ = C²−S₂, T₂ = θ₃S₂+θ₂U₁ and P₂ = ρS₂+θ₂U₁"; STATEMENT_SHEET "SAME relative to the printed tuple hypotheses"**

- **What is wrong.**
  - The paper prints no tuple decompositions; U₁, T₂ and P₂ never appear in §3.
  - Lemma 3.1 is stated unconditionally, while the Lean declarations are implications. The relation "SAME" is therefore wrong; it should be "WEAKER", consistent with §1.3's "partial".
  - The `global_fourth` docstring says "the paper prints γ, δ expanded". §3.1 and §10.1 say the paper prints the simplified q⁶ and −q³θ₃. These contradict each other.
- **Correction.**
  - Print the decompositions in the proof of Lemma 3.1.
  - Mark the sheet entry WEAKER.
  - Fix the docstring.

**F11 — MINOR — §1.2, "the Boolean second moment in scaled form (`second_moment_scaled`) and the size sieve it implies (`theta2_dvd`)"; §3.2, "and the compositions `sieve7_of_moment`, `sieve8_of_moment`"**

- **What is wrong.** No Lean declaration composes `second_moment_scaled` (over ℚ) with `theta2_dvd` (over ℤ). The integrality of s = Σw_P² is assumed. The `_of_moment` theorems compose `theta2_dvd` with `sieveN` only.
- **Correction.** Say "the divisibility it implies once Σw_P² is known to be an integer (assumed)". Say the compositions are of `theta2_dvd` with `sieveN`.

**F12 — MINOR — §11 table, "5 survived, all numeral mutations on vacuous bounds (… `XD_sound` (q²+1)/2→(q²+2)/2), each classified by hand as equivalent or vacuous"**

- **What is wrong.** For even q, ⌊(q²+2)/2⌋ = ⌊(q²+1)/2⌋ + 1. That mutant is a genuine weakening, not an equivalent or vacuous one. NUMBERS.md correctly says "one weakened upper bound".
- **Correction.** Describe it as a surviving weakening.

**F13 — MAJOR — §9.1, "$\sum_t \mu_{t,x} = (q+1)\theta_2 N_x$" and "the same equations hold for planes with λ, M_j, b_{k,j} in place of μ, N_x, a_{k,x}"**

- **First error.** A solid of PG(4,q) contains (q²+1)θ₂ lines, so the coefficient should be (q²+1)θ₂, not (q+1)θ₂.
- **Why this matters.** As printed, combined with Σ_{χ=1}μ_{t,x} = xθ₂N_x, it forces N_x = 0 for every x > q + 1. The printed system would then be trivially infeasible for every q = 9 instance with a non-trivial section. Since §3 says the generator is not certified, the printed system is the only specification of what Theorem E's certificates refute.
- **Second error: the plane analogue.** The literal substitution is wrong in three places:
  - a plane has θ₂ lines, not (q+1)θ₂;
  - Σ_{χ=1}λ_{t,j} should be ((q+1)j + r)M_j, not xθ₂M_j;
  - a point of a plane lies on q+1 of its lines, so the equation should read Σ m_k(t)λ = (q+1)b_{k,j}, with Σ_{χ=1} m_kλ = (k+j)b_{k,j}.
- **Third error: undefined symbol.** s_t is never defined. The two equations that use it are correct only if s_t is the number of lines of L other than ℓ that meet ℓ.
- **Correction.** Print the correct coefficients, write the plane equations explicitly, and define s_t.

**F14 — MINOR — §8, "For x = 13 all six open pairs are infeasible, with certificates (six representatives, twelve pairs up to complementation)"**

- **What is wrong.** The sentence contradicts itself. The x = 13 computation is the main run, whose twelve LP-feasible pairs are those of Table 6.
- **Correction.** "all twelve open pairs (six up to complementation)".

**F15 — MINOR — notation clashes**

- **The clashes.**
  - γ is used both for γ_j = j + r/(q+1) (§3.1) and for γ = q⁶ (Lemma 3.1).
  - Λ is defined in §6, while λ_u, Λ_u are bounds and λ_{t,j} are unknowns (§9.1).
  - ν is both a residue and the unknown ν_{t,x,j}.
  - σ is σ_P, σ(u,w) and the plane σ.
- **Correction.** Rename the clashing symbols.

**F16 — MAJOR — pinned commit stated three ways**

- **The three values.**
  - Front matter: "Numbers from the pinned commit `7f31cb2…`". VERIFICATION.md and NUMBERS.md agree with this.
  - §11: "The pinned tree is commit `23c09dcb…`".
  - STATEMENT_SHEET: `23c09dcb…`, "the re-pinned tree after the docstring corrections". NUMBERS says the docstring re-pin was 015f9aa→7f31cb2.
- **Correction.** State one pin and regenerate all records at it.

**F17 — MAJOR — Lean size, declaration and axiom counts disagree; the battery does not cover the stated tree**

- **Paper (abstract, §10, §11).** 57 theorems, 77 declarations, 20 definitions, 369 + 125 + 121 + 57 = 672 lines (676 with the root import), "gate.sh PASS (57 declarations…)", "107 elaborated constants", "twenty of the 57 print none".
- **NUMBERS.md and VERIFICATION.md.** 53 declarations, 19 definitions (S9 is missing from the list), 323 + … = 626 lines (630 with the root import), "PASS (53 declarations…)", 102 constants, 18 axiom-free. NUMBERS calls the 107 figure "superseded".
- **The files themselves.** The listed files contain 57 theorems and 20 definitions, so the records describe a tree without `sieve9`, `sieve9_of_moment`, `S9E_table`, `S9F_table` and `S9`.
- **§11 is internally inconsistent.** It reports layers 4–8 over 53 declarations (213 mutations; 21 + 32 = 53; "35 of 53") beside "the 57 cited theorems". Those layers were never run on the four q = 9 theorems, and no record backs the 57-declaration gate PASS.
- **Smaller count.** "including the two q = 9 tables": three q = 9 tables are proved by `decide` (S9D, S9E, S9F).
- **Correction.** Re-run the gate and layers 4–8 on the 57-theorem tree and update every figure. Until then, state which layers cover only 53 theorems.

**F18 — MINOR — other doubled numbers**

- **Page count.** The front matter says 21 pages; VERIFICATION and NUMBERS say 18.
- **Section count.** VERIFICATION says "13 numbered sections"; the paper has 14.
- **Line anchors.** §11 says "the 15 line anchors of §10 resolve" (15 is correct). VERIFICATION says "12 … anchors resolve (§9)" and "4/4 line anchors".
- **Table count.** NUMBERS says "7 captioned (Tables 1–7)"; the paper has 8 captions.
- **Correction.** Reconcile all four figures.

**F19 — MINOR — §12/§13 novelty wording, against REFRAME**

- **Inconsistent claims.**
  - §13 claims "the two new lists" and §12 says Theorem E is "new as far as the search found", alongside "No priority is claimed anywhere".
  - §12 lists Theorem C among "what this paper supplies" yet calls the "Corollary 1.1, q = 8 part … not new". The q = 8 part of Corollary 1.1 is part of Theorem C (§1.1).
- **Ambiguous citation.** The abstract cites "Bald 2026", but the references contain 2026a and 2026b; Theorem A is 2026b.
- **Correction.**
  - Drop "new" and use only "not found in the literature searched".
  - Make the Corollary 1.1 q = 8 entry consistent with the Theorem C entry.
  - Cite Bald 2026b.

**F20 — MINOR — references cited but absent from the bibliography**

- **Missing items.** Matkin 2018; Ihringer 2024 (survey); Gleixner–Steffy–Wolter 2016; Huangfu–Hall 2018; Eifler–Gleixner 2024; Tallini Scafati; Marshall.
- **Correction.** Add them.

**F21 — MINOR — STATEMENT_SHEET.md internal and paper mismatches**

- **References to things not in the paper.**
  - "the principle is Lemma 4.1's row": there is no Lemma 4.1.
  - "`S9D_table` (Table 9)": there is no Table 9, and S9D is §9 prose.
  - "not Tables 3, 6, 7, 10 and 11": there are no Tables 10 or 11, and Table 8 is omitted.
- **Totals do not match the rows.**
  - It claims "20 numbered results" but the totals sum to 21. Lemma 3.1 appears under both SAME and WEAKER, whereas its rows are SAME and NONE.
  - The 12 NONE omit the 3.1(a) and 6.1(b),(c) rows; the rows actually give 1/8/14.
  - VERIFICATION says "22 statement rows: 1 SAME, 7 WEAKER, 14 [NONE]".
- **Missing item.** Remark 9.2 is absent from the sheet.
- **Unattached declaration.** `second_moment_scaled` is attached to no statement and is not listed among the helpers.
- **Correction.** Regenerate the sheet from the paper's numbering.

**F22 — MINOR — VERIFICATION.md, "§9.1 and `STATEMENT_SHEET.md` are the record of the correspondence" (appears twice)**

- **What is wrong.** §9.1 is the line–flag system; the inventory is §10.1.
- **Correction.** Change to §10.1.

MOST IMPORTANT: F13, F17, F7
Verdict: MAJOR REVISION