**F1** — **BLOCKER**  
**Location:** §9.2 ("for these six pairs the line–flag system together with (6) has no non-negative real solution, by Farkas certificates (Table 9).") and §10.1 ("Tables 1–9").  
**What is wrong:** There is no Table 9 in the paper. The captioned tables end at Table 8 (§9), and the six q = 9 pairs certified by the line–flag system are never tabulated.  
**Minimal correction:** Either insert Table 9 in §9.2 listing the six pairs and their certificates, or remove the reference to Table 9 in §9.2 and change "Tables 1–9" to "Tables 1–8" in §10.1.

**F2** — **BLOCKER**  
**Location:** §9.3 ("**Remark 9.2.** For q = 5, admitting the parameters 10 and 13...") and §13 ("and Remark 9.1 records exactly which pairs remain if they fail; `q = 9` otherwise means Theorem D(c).").  
**What is wrong:** Remark 9.1 does not exist anywhere in the paper, so the reference in §13 is dangling and the numbering of Remark 9.2 in §9.3 is orphaned.  
**Minimal correction:** Either restore Remark 9.1 in §9.2 (recording which pairs remain if the hypotheses of Theorem E fail), or renumber Remark 9.2 to Remark 9.1 and replace the reference in §13 with a direct pointer to Table 8 / §9.

**F3** — **MAJOR**  
**Location:** §9.1 ("condition (P2) of Lemma 6.5 holds by (5)").  
**What is wrong:** Condition (P2) is part of Lemma 6.2 (Patterns), not Lemma 6.5 (soundness of $\Pi_q$).  
**Minimal correction:** Change "Lemma 6.5" to "Lemma 6.2".

**F4** — **MAJOR**  
**Location:** §1.3 ("the line–flag system, the bounds (6) and their certificates are not formalised."); §9.1 ("Comparing with (3), the pattern of $\ell$ in $T$...", "condition (P2) of Lemma 6.5 holds by (5)", "The second equation of (F2) counts the pairs..."); §9.2 ("together with (6)", "re-checks the bounds (6)."); §10.1 ("the bounds (6)"); §12 ("the bounds (6)").  
**What is wrong:** None of the displayed equations in the paper carry equation numbers or labels `(3)`, `(5)`, `(6)`, or `(F2)`, so all of these cross-references are dangling.  
**Minimal correction:** Add explicit labels `(3)`, `(5)`, `(6)`, and `(F2)` to the intended displayed equations (in §6 and §9.1), or replace the references with prose descriptions.

**F5** — **MAJOR**  
**Location:** §4.2 ("This step applies to the twelve pairs of Table 6; the other two of the fourteen q = 7 pairs have no integer particular solution and are excluded by the congruence, without a lattice step.").  
**What is wrong:** Table 6 (§7) lists the twelve LP-feasible pairs for q = 8, not q = 7. The fourteen q = 7 pairs (twelve with a lattice step and two with no integer particular solution) are in Table 3 (§5).  
**Minimal correction:** Change "the twelve pairs of Table 6" to "the twelve lattice-step pairs of Table 3 and the twelve pairs of Table 6".

**F6** — **MAJOR**  
**Location:** §1.3 ("Six numbered results are covered only in part: Lemma 2.2 ..., Lemma 2.3 ..., Lemma 3.1 ..., Lemma 3.3 ..., Lemma 3.5 ..., and Lemma 6.1(a) ... Theorem D is the seventh partial entry ...").  
**What is wrong:** §1.3 counts seven partial entries and omits Theorem E from that count, whereas §10.1 and `STATEMENT_SHEET.md` classify Theorem E as a partial/WEAKER entry (making eight partial numbered results in total).  
**Minimal correction:** Include Theorem E in the partial-entry count in §1.3 (eight numbered results covered in part).

**F7** — **BLOCKER**  
**Location:** §9.1 ("$$\sum_t \mu_{t,x} = (q+1)\theta_2 N_x,\qquad \sum_{\chi=1}\mu_{t,x} = x\theta_2 N_x,$$" and "the same equations hold for planes with $\lambda$, $M_j$, $b_{k,j}$ in place of $\mu$, $N_x$, $a_{k,x}$;").  
**What is wrong:** First, a solid $\mathrm{PG}(3,q)$ contains $(q^2+1)\theta_2$ lines, not $(q+1)\theta_2$ lines (for instance at $q=2$, $\mathrm{PG}(3,2)$ has $35$ lines, whereas $(q+1)\theta_2 = 21$). Second, the plane analogues do not have the same coefficients: a plane has $\theta_2$ lines (of which $(q+1)j+r$ are in $L$), and a point in a plane lies on $q+1$ lines (of which $k+j$ are in $L$), so replacing $\mu, N_x, a_{k,x}$ by $\lambda, M_j, b_{k,j}$ in the solid equations is false.  
**Minimal correction:** Replace $(q+1)\theta_2 N_x$ with $(q^2+1)\theta_2 N_x$, and write out the four plane equations explicitly with coefficients $\theta_2 M_j$, $((q+1)j+r)M_j$, $(q+1)b_{k,j}$, and $(k+j)b_{k,j}$.

**F8** — **MINOR**  
**Location:** §9.1 ("$$\sum_x \theta_2 x\,\mu_{t,x} = (\theta_2\chi + q s_t + L - \chi)\,\ell_t,$$" and "$$\sum_j ((q+1)j + r)\,\lambda_{t,j} = (\theta_2\chi + s_t)\,\ell_t,$$").  
**What is wrong:** The symbol $s_t$ is used in both equations without being defined.  
**Minimal correction:** Define $s_t = \sum_{k \in t}(\sigma_k - \chi)$ (the number of lines of $L$ meeting a line of type $t$ in a single point) before the displayed equations.

**F9** — **MAJOR**  
**Location:** `PAPER.md` header ("Numbers from the pinned commit `7f31cb206391a486438b058b0efc9b0b82c71913`") vs §11 ("The pinned tree is commit `23c09dcbc48799e230c074374ca23b61a602eb1f`", "0 contradictory, 21 consistent, 32 without hypotheses", "35 of 53 certified ... 18 unresolved").  
**What is wrong:** The header and §11 cite two different commit hashes. Moreover, §11 reports 53-theorem battery counts ($21 + 32 = 53$; `35 of 53`) for a tree that now has 57 theorems, without disclosing that the four q = 9 theorems (`sieve9`, `sieve9_of_moment`, `S9E_table`, `S9F_table`) were not included in those battery layers.  
**Minimal correction:** Update the header commit hash to `23c09dcbc48799e230c074374ca23b61a602eb1f`, and either re-run layers 4–8 on all 57 theorems or state explicitly in §11 that layers 4–8 were run on the 53-theorem tree prior to the four q = 9 additions.

**F10** — **MINOR**  
**Location:** `lean/Segre/CameronLieblerPG48.lean:314` ("Remark 8.1"), `:323` ("Section 11 of the paper"), `:349` ("Theorem E (Section 11)"), `:360` ("Theorem 11.1 (Draft v8)").  
**What is wrong:** These docstrings contain stale section and theorem numbers from earlier drafts; the q = 9 material is in Section 9 of `PAPER.md`.  
**Minimal correction:** Update the four docstrings to refer to Section 9 and Theorem E.

**F11** — **MAJOR**  
**Location:** `VERIFICATION.md` and `NUMBERS.md` (throughout).  
**What is wrong:** Both record files are out of sync with `PAPER.md` and the shipped Lean tree: they cite commit `7f31cb206391a486438b058b0efc9b0b82c71913` and the pre-q = 9 counts (53 theorems, 19 definitions, 626/630 lines, 102 constants, 18 axiom-free, 18 PDF pages, 7 captioned tables, 13 sections, §9.1) rather than the paper's current numbers (57 theorems, 20 definitions, 672/676 lines, 107 constants, 20 axiom-free, 21 pages, 8 captioned tables, 14 sections, §10.1).  
**Minimal correction:** Regenerate `VERIFICATION.md` and `NUMBERS.md` at commit `23c09dcbc48799e230c074374ca23b61a602eb1f` so all counts and section references match `PAPER.md`.

**F12** — **MINOR**  
**Location:** `STATEMENT_SHEET.md` ("Totals" and the rows for Proposition 6.6 and Tables 1–9).  
**What is wrong:** The totals sum to $1 + 8 + 12 = 21$, not $20$ (Lemma 3.1 is counted twice, once as SAME and once as WEAKER). The table also contains stale references to "Lemma 4.1's row", "Table 9", and "Tables 3, 6, 7, 10 and 11", none of which exist in `PAPER.md`.  
**Minimal correction:** Fix the totals (1 SAME, 7 WEAKER, 12 NONE, or 21 split rows), replace "Lemma 4.1's row" with "§4.1", and update the table numbers to Tables 1–8.

MOST IMPORTANT: F7, F1, F2  
MAJOR REVISION