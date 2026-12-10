**F1** — **MAJOR**
- **Location:** §10.1 (`PAPER.md`, statement-by-statement coverage table), compared with §1.3 ("Ten numbered results are covered only in part: ... Lemma 9.3 is the tenth (the arithmetic only); ... Section 10 gives the statement-by-statement inventory and names every declaration that does exist.") and `STATEMENT_SHEET.md` (row 7).
- **What is wrong:** Lemma 9.3 has no row of its own in the §10.1 table; its declarations (`line_sum_mod3`, `lineTypes9_marshall`, `marshallPairs9_table`, `B_bound`, `nine_points`) are folded into the Theorem F row. As a result, §10.1 lists only nine partial numbered results (plus the Tables row), contradicting §1.3's count of ten and `STATEMENT_SHEET.md`'s 26-row inventory.
- **Minimal correction:** Add a dedicated row for `Lemma 9.3(a)–(c)` in the §10.1 table carrying those five declarations, matching `STATEMENT_SHEET.md`.

**F2** — **MAJOR**
- **Location:** §9.2 ("**Remark 9.1 (what remains for q = 9).**"), §9.3 ("**Lemma 9.3.**"), and §9.4 ("**Remark 9.2.**").
- **What is wrong:** The numbering in Section 9 is out of order: Remark 9.1 is followed by Lemma 9.3, which is followed by Remark 9.2. Either remarks and lemmas share a counter (in which case Lemma 9.3 should be Lemma 9.2 and Remark 9.2 should be Remark 9.3), or remarks have their own counter (in which case Lemma 9.3 should be Lemma 9.1).
- **Minimal correction:** Renumber Lemma 9.3 to Lemma 9.2 and Remark 9.2 to Remark 9.3 (consistent with the shared counter used in Sections 3 and 6), and update all cross-references in `PAPER.md`, `STATEMENT_SHEET.md`, and the Lean docstrings.

**F3** — **MINOR**
- **Location:** §9.1: "Comparing with the degree formulas of Lemma 2.3, the pattern of $\ell$ in $T$ (Section 6) has $\alpha_i=k_i-\min t$ and $\beta_\pi=((q+1)j_\pi+r-\chi-A)/(q+1)$..."
- **What is wrong:** Mismatched cross-reference. The pattern degree formulas $u_{P_i} = \chi + (q+1)\alpha_i + B$ and $w_{\pi_j} = \chi + A + (q+1)\beta_j$ appear in the paragraph immediately following Lemma 6.2 in Section 6, not in Lemma 2.3.
- **Minimal correction:** Replace "the degree formulas of Lemma 2.3" with "the pattern degree formulas following Lemma 6.2".

**F4** — **MINOR**
- **Location:** `PAPER.md` header: "Numbers from the pinned commit `d2c9764c8760f6922532c18be47b742db61f2a5a`; layers 1–15 in the deposit."
- **What is wrong:** Stale commit hash from before §9.3 was added. Section 11, `STATEMENT_SHEET.md`, `VERIFICATION.md`, and `NUMBERS.md` all give the current pin as `4d0e15aaa7473327529fd9ccbf9bc1b20e5c26d0`.
- **Minimal correction:** Update the commit hash in the `PAPER.md` header to `4d0e15aaa7473327529fd9ccbf9bc1b20e5c26d0`.

**F5** — **MINOR**
- **Location:** §9.3: "`B_bound` and `nine_points` are the two counting inequalities used below."
- **What is wrong:** `B_bound` (`Segre/CameronLieblerPG48.lean:412`, showing $92 \cdot 7381 \le 820 b \implies 829 \le b$) is never used in the proof of Theorem F or anywhere else in the paper; only `nine_points` ($9 \cdot 820 < 7381$) is used below.
- **Minimal correction:** Remove the claim that `B_bound` is used below (e.g. state that `nine_points` is used in the proof of Theorem F, and `B_bound` records the resulting lower bound $|B| \ge 829$ if every solid meets $B$).

**F6** — **MINOR**
- **Location:** §11 table, row `layers 10–12`: "eight review families, 212 findings dispositioned", compared with `VERIFICATION.md`, row `12`: "independent review, nine families".
- **What is wrong:** The count of review families disagrees between `PAPER.md` (eight) and `VERIFICATION.md` (nine).
- **Minimal correction:** Align the count in `PAPER.md` §11 and `VERIFICATION.md` to the true number of review families.

**F7** — **MINOR**
- **Location:** `STATEMENT_SHEET.md`, row `9.2 | Theorem E`: "WEAKER: the residue tables and the mod-91 sieve; the line–flag systems, the bounds (6) and their certificates are not in Lean."
- **What is wrong:** Stale equation number `(6)`; no displayed equation in `PAPER.md` is numbered.
- **Minimal correction:** Replace "the bounds (6)" with "the bound display".

**F8** — **MINOR**
- **Location:** `NUMBERS.md`, final line: `- LINE_COUNT_NOTE`.
- **What is wrong:** Unexpanded placeholder token left in the record file.
- **Minimal correction:** Remove `- LINE_COUNT_NOTE` or replace it with the intended note.

MOST IMPORTANT: F1, F2, F4
MAJOR REVISION