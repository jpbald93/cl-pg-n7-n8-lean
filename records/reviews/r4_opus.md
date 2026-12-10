# Referee findings: Cameron–Liebler line classes of PG(n,7) and PG(n,8)

## 1. Internal statement apparatus

**F1 — MINOR**
- **Location:** §9.3, "**Lemma 9.3.** Let $L$ be a class of PG(4,9) …". The same number is used in §1.2, §1.3, §10.1, STATEMENT_SHEET.md and NUMBERS.md.
- **What is wrong:** The paper prints no Lemma 9.1 or Lemma 9.2. The only other numbered items in §9 are Remark 9.1 (§9.2) and Remark 9.2 (§9.4). With separate counters the lemma should be Lemma 9.1. With a shared counter the sequence Remark 9.1, Lemma 9.3, Remark 9.2 is out of order. Either way the number looks like a residue of an earlier draft.
- **Correction:** Renumber consistently (Lemma 9.1, or Remark 9.1 / Lemma 9.2 / Remark 9.3) and propagate the change to every reference and to the records.

**F2 — MAJOR**
- **Location:** §14, "where a numbered result has no Lean formalisation, the paper says so in its verification section. The inventory itself is in §§1.3 and 10". Also STATEMENT_SHEET.md, "Of the 23 numbered results …".
- **What is wrong:** Remark 9.1 is a numbered statement. It makes computational claims: feasibility at (5,325130), (5,347270) and (0,287820); `pi_embed.py`; an integer solution of Π₉(26,1) via `pi9_intsol2.py`. It appears in none of the following:
  - the §1.3 list;
  - the §10.1 table;
  - the statement sheet or its totals.

  Remark 9.2 does appear in §10.1 and the sheet, but is missing from the §1.3 "no Lean counterpart" list.
- **Correction:** Add Remark 9.1 (NONE: computational, supplement) to §1.3, §10.1 and the sheet. Raise the totals to 24 numbered results and 14 with no counterpart. Name Remark 9.2 in §1.3 as well.

**F3 — MINOR**
- **Location:** STATEMENT_SHEET.md, Theorem E row, "the bounds (6) and their certificates are not in Lean".
- **What is wrong:** The paper has no equation (6); the display is unnumbered and is called "the bound display". This is a stale cross-reference.
- **Correction:** Write "the bound display of §9.1".

**F4 — MINOR**
- **Location:** §1.3, "the table row of §10.1 is partial in the same sense (the parameter tables, not the index-range columns or Table 6)". The §10.1 row "Tables 1–10" says the same.
- **What is wrong:**
  - The paper's description disagrees with the sheet, which says "not Tables 3, 6, 7, 8 and the certificate columns of Table 10".
  - Neither document mentions Table 9. In fact Tables 3, 6, 7, 8, 9 and 10 have no Lean content at all.
  - §10.1 and the sheet attribute `lineTypes9_marshall` and `marshallPairs9_table` to Table 10. Table 10 has no column those declarations check; they belong to Lemma 9.3(c).
- **Correction:** State "Tables 1, 2, 4, 5 (parameter columns); Tables 3, 6–10 have no Lean counterpart" in §1.3, §10.1 and the sheet. Remove the Table 10 attribution.

**F5 — MINOR**
- **Location:** §1.3, "Theorem E is represented only by the residue table `S9F_table` (with `S9E_table` the auxiliary three-case calculation)". Also `CameronLieblerPG48.lean:358`.
- **What is wrong:** No argument in the paper uses `S9E_table`. Its sets A1–A3 match no hypothesis in the text, so it is a residual from an earlier draft. Listing it as representing Theorem E is misleading.
- **Correction:** Either delete it, or move it to "helpers not attached to a numbered statement" in §10.1 and the sheet.

## 2. Statement to code

**F6 — MAJOR**
- **Location:** §9.3, "`B_bound` and `nine_points` are the two counting inequalities used below". `CameronLieblerPG48.lean:411–412`. STATEMENT_SHEET.md, "WEAKER: the arithmetic of (b) and (c)".
- **What is wrong:**
  - `B_bound` proves that 92·7381 ≤ 820b implies b ≥ 829. The bound |B| ≥ 829 is stated nowhere in the paper.
  - Neither the proof of Theorem F nor any row of Table 10 uses `B_bound`. The "second row" is the 92-weighted inequality, not `B_bound`.
  - The arithmetic content that Lemma 9.3(b) actually asserts, 1 + 91 = 92 points in a solid, is not formalised at all.
- **Correction:** Either drop `B_bound`, or state |B| ≥ 829 in the paper and show where it is used. Rephrase the sheet and §1.3 to say that Lean covers `line_sum_mod3` only for (b).

**F7 — MINOR**
- **Location:** §9.3, "the list of pairs as in (c) for $r\in\{5,6\}$ (`marshallPairs9_table`)". `CameronLieblerPG48.lean:397–403`.
- **What is wrong (index window):** `marshallPairs9` enumerates indices in [−4,7], which is the admissible range for r = 5.
  - For r = 6, Definition 3.4 gives K = [−5,6]: x = 56 allows k = −5, and x = 32 caps k at 6.
  - The list therefore omits (−5,2). For that pair 20 − 7t ∈ {6,15} gives t = 2 only, which is a valid single-value pair.
  - The list also contains inadmissible pairs (−4,7) and (−1,7).
  - The omission is harmless at the surviving sizes, since there σ₋₅ < 0 forces n₋₅ = 0. Even so, the Lean table is not "the list of pairs as in (c)".
- **What is wrong (docstring):** The docstring says "or in a constant number of points other than 0 and 10". The filter only captures t ∈ {2,5,8}.
- **Correction:**
  - Use the per-residue range K.
  - State that the list is restricted to the given window.
  - Correct the docstring.

**F8 — MINOR**
- **Location:** §1.3, "Lemma 3.3 (the plane second moment and a rescaled point second moment …)". `Moments.lean`, `insolid_point_second`.
- **What is wrong:** The hypothesis is S₂ = (θ₂x − x²)/(q²+q) and the conclusion is that identity multiplied out. It is a tautology and adds no content towards Lemma 3.3.
- **Correction:** Say plainly that `insolid_point_second` is a restatement. List only `insolid_plane_second` as content.

**F9 — MINOR**
- **Location:** STATEMENT_SHEET.md, Lemma 3.1(b)–(d) row, "SAME relative to the printed tuple hypotheses". `Moments.lean:77` (docstring of `global_fourth`).
- **What is wrong:**
  - The paper states Lemma 3.1 unconditionally and §1.3 and §10.1 call it partial. Under the sheet's own definition the conditional Lean statement is WEAKER.
  - The sheet's Lemma 3.1(a) row lists a declaration but marks it NONE, which its own definition ("no declaration") forbids.
  - The `global_fourth` docstring says "the paper prints γ, δ expanded". The paper prints the simplified q⁶ and −q³θ₃.
- **Correction:**
  - Mark Lemma 3.1(b)–(d) WEAKER.
  - Mark Lemma 3.1(a) as "restatement" or WEAKER.
  - Fix the docstring.

## 3. Mathematics

**F10 — MINOR**
- **Location:** §9.3, proof of Theorem F, "with the parameters $A\cup\{40,41\}$ and their complements as the set $X$ of Lemma 9.3". Also Lemma 9.3(a), "If a point or a plane of $T$ lies on no line".
- **What is wrong:**
  - Lemma 9.3 requires X to contain the parameters of *all* classes of PG(3,9). The X defined in the proof omits the trivial parameters 0, 1, 2, 80, 81, 82. This is harmless for r ∈ {5,6}, because x ± 1 is never trivial there, but the hypothesis is literally violated.
  - For a plane, the condition should be "contains no line of the section".
- **Correction:** Add the trivial parameters to X, and reword (a) for planes.

**F11 — MAJOR**
- **Location:** §9.2, Remark 9.1(1), "a proof by hand that PG(3,9) (or PG(4,9)) has no set of type (2,5), would make Theorem F unconditional".
- **What is wrong:**
  - Non-existence in PG(3,9) implies non-existence in PG(4,9), because a solid section of such a set is of type (2,5). The converse does not hold.
  - The certificates of Table 10 use Lemma 9.3(c) at solid level. They therefore need the PG(3,9) statement.
  - A PG(4,9) non-existence result would kill only the two-index LP solutions of Table 8. It is not shown to make the system infeasible.
  - §12 correctly names only PG(3,9).
- **Correction:** Delete "(or PG(4,9))".

## 4. Numbers

**F12 — MAJOR**
- **Location:** Header, "Numbers from the pinned commit `d2c9764c8760f6922532c18be47b742db61f2a5a`".
- **What is wrong:** The NUMBERS.md chain places `d2c9764` before the Marshall rows. At that commit `S9G_table`, `line_sum_mod3`, `B_bound` and `nine_points` do not exist, so the 63/85/720 counts are false there. §11, VERIFICATION.md, NUMBERS.md and the sheet all pin `4d0e15a…`.
- **Correction:** Replace the header pin with `4d0e15aaa7473327529fd9ccbf9bc1b20e5c26d0`.

**F13 — MINOR**
- **Location:** Header, "Final version, 2026-12-09". §13, "an independent check of those derivations by a second reader remains the main thing still missing before submission".
- **What is wrong:**
  - The leancheck numbers cited in §11 come from a run on 2026-12-10 03:58. The format gate is dated 10 December, and the hand check is recorded on 2026-12-10.
  - A "final version" that is still missing its main pre-submission check is self-contradictory.
- **Correction:** Date the paper 2026-12-10 and drop "Final".

**F14 — MINOR**
- **Location:** §11 table, "eight review families, 212 findings dispositioned", and the row "layers 10–12 | 23 notions inventoried".
- **What is wrong:**
  - VERIFICATION.md records "nine families" and places the inventory in layer 9, which the paper never mentions.
  - The §9.3 review round (REVIEW_TRIAGE §Round 4) is not reflected in the "212".
- **Correction:** Align the family count and the layer numbering, and state the Round 4 count.

**F15 — MINOR**
- **Location:** §11, "contradiction probe | 0 contradictory, 24 consistent, 39 statements without hypotheses".
- **What is wrong:** The eight `triv_*` theorems carry `hq`, `hq1` via `include`, so 32 of the 63 have hypotheses. The probe, and hence the ablation count, apparently missed them.
- **Correction:** Report 31 without hypotheses, or state the probe's syntactic limitation.

**F16 — MINOR**
- **Location:** NUMBERS.md, final note, "- LINE_COUNT_NOTE".
- **What is wrong:** This is an unfilled template token in a record file.
- **Correction:** Fill it in or delete it.

## 5. Claims and scope

**F17 — MINOR**
- **Location:** Abstract, "is trivial unless PG(3,9) realises both parameters 36 and 37 (Theorem F)".
- **What is wrong:** A₉ is defined up to complement. The obstruction is "36 or 46, and 37 or 45". As written, the statement is stronger than Theorem F.
- **Correction:** Write "unless PG(3,9) has classes with parameters in {36,46} and in {37,45}".

**F18 — MINOR**
- **Location:** §9.3 title and the text throughout ("Marshall's theorem").
- **What is wrong:**
  - The result is an unrefereed software computation.
  - VERIFICATION.md records that an attempted reproduction returned UNKNOWN (CaDiCaL, 30 min) and timed out (kissat). The paper does not mention this.
- **Correction:** Call it "Marshall's computation" or "Marshall's claim". Add one sentence that an independent re-run did not terminate.

**F19 — MINOR**
- **Location:** §13, "conditional on three specific non-existences … (no class with parameter 32 or 50, and not both 36 and 37 up to complement)". Also "The contributions are the certificates, the two lists …, Theorem C, the reduction of Theorem B, …".
- **What is wrong:**
  - The parenthesis contains two conditions, not three.
  - The contributions list omits Theorems E and F, which §12 includes under "What this paper supplies".
- **Correction:** Write "two". Make the §12 and §13 contribution lists identical.

## 6. Record files

- The stale reference in STATEMENT_SHEET.md is F3.
- The SAME/NONE misclassifications in STATEMENT_SHEET.md are F9.
- The missing Remark 9.1 in STATEMENT_SHEET.md is F2.
- The family count and layer numbering in VERIFICATION.md are F14.
- The placeholder in NUMBERS.md is F16.

MOST IMPORTANT: F12, F11, F6

Verdict: MAJOR REVISION