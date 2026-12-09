# SCOUT — PaperCLPG78

*Cameron–Liebler line classes of PG(n,7) and PG(n,8), n ≥ 4: a certified reduction to integer programs*
(Josh Bald, draft v7, 8 December 2026)

Scout run: **2026-12-09, 01:43Z–02:20Z**, by Genspark, for the AFM prior-art gate (Stage 0).

**Timing disclosure.** The author's supplement Lean tree (`lean/Segre/CameronLieblerPG48.lean`,
323 lines) **predates this scout**: it is part of the submitted package of 8 December 2026. This scout
therefore gates two things: the **adoption** of that tree into the pipeline, and the **extension** we
add to it. Two extension files (`Segre/Moments.lean`, `Segre/Farkas.lean`) were drafted at 01:48–01:50Z
while the search was still running; the search closed and the gate was signed afterwards. The gate is
therefore **post-hoc for those two files**, and this note says so. It is not post-hoc for the decision:
the decision is `REFRAME`, which narrows what the paper may claim, and every extension row is
elementary algebra or list arithmetic that no row below treats as a novelty claim.

**Classification of the result.** Mathematics + certified computation + a partial Lean formalisation.
The paper's headline theorems are geometric and are **not** formalised; the Lean tree carries the
arithmetic core.

---

## §0 Dated log (command or URL per step)

| # | time (UTC) | source | query / action | result |
|---|---|---|---|---|
| 1 | 01:43 | package | `de attachment-view` of `cl-pg-n7-n8-paper-v7.pdf` and `cl-pg-n7-n8-supplement-v7.zip` (message 16482252), sha256 recorded | 522 files, `lean/` present (323 lines, no `sorry`), 31 declarations |
| 2 | 01:44 | arXiv API | `all:"Cameron-Liebler"`, sorted by date desc., 40 hits | 33 CL papers, newest 2026-08-12 (unrelated); **no 2026 CL triviality paper** |
| 3 | 01:45 | arXiv API | `id_list=2606.23465` (Filmus, *Boolean degree one functions on the Grassmann scheme*) | abstract read: eventual Ihringer result; "All results were formalized by ChatGPT 5.6 Sol … GitHub YuvalFilmus/grassmann-degree-one" |
| 4 | 01:46 | GitHub API | `repos/YuvalFilmus/grassmann-degree-one` tree (112 paths) + `README.md` + `MainTheorem.lean` | read in detail, §2 below |
| 5 | 01:47 | GitHub code search | `Cameron-Liebler`, `CameronLiebler`, `Cameron Liebler`, `Grassmannian Boolean degree one`, `degree one Grassmann` — `--language lean`, then no language filter | **no Lean hit**; hits are paper databases and a GAP program (`DanPalmarin/CLsetEnumeration`) |
| 6 | 01:48 | GitHub repo search | `cameron-liebler` | four repos: three are the author's own (PG(3,7) stabiliser, affine two-intersection sets, PG(n,7) trivial), one GAP enumeration |
| 7 | 01:49 | GitHub API | `google-deepmind/formal-papers` (PaperLib) tree, 61 125 paths, HEAD `d81ba30`; `grep -i liebler\|boolean.?degree\|two.?intersection` | **none** (nearest: `PaperLib/Computability/Circuit/BooleanDegreeClosure.lean`, unrelated) |
| 8 | 01:50 | GitHub clone | `facebookresearch/atlas-lean` tree, 294 321 paths, `grep -i liebler\|grassmann\|degree.?one` | only manifold/algebraic `Grassmannian` files and Snevily; **no CL** |
| 9 | 01:51 | GitHub API | `LeeMarshall1113/ai-math-results`, `results/pg39-type25` (README, LITERATURE-CHECK, PROOF-CHAIN) | computer-assisted **no (2,5)-set in PG(3,9)**; CL-adjacent (a (2,5)-set would give a CL class), not a CL classification; recorded §3.4 |
| 10 | 01:52 | jack (node `gmktec`) | Mathlib at the pin `1ccd71f89c` (`snevily_final/.lake/packages/mathlib`): `grep -ril cameron\|liebler`, `grep -rl gaussianBinomial`, `Mathlib/LinearAlgebra/Projectivization/*` | **no CL, no Gaussian-binomial file**; `Projectivization.card_of_finrank` present (points of a projective space) |
| 11 | 01:53 | arXiv API | `all:"PG(4,7)" OR all:"PG(n,7)"`; `all:"Cameron-Liebler" AND all:"PG(4,8)"` | 0 entries matched |
| 12 | 01:54 | Zenodo API | `q=Cameron-Liebler`, 20 hits | three of the author's own records (2026-12-04: PG(n,7) triviality, DOI 10.5281/zenodo.24845110; PG(3,7) stabiliser; affine (q²−1)/2); nothing else |
| 13 | 01:56 | arXiv PDF | `arxiv.org/pdf/1803.10442` (Gavrilyuk–Matkin), PDF → text, read §5 | q=7 list `{8,9,10,13,16,17,18,21,24,25}`, q=8 list `{9,…,31}`, Gurobi 16 319 s / 175 442 s, **no certificates** |
| 14 | 01:58 | AFP | `isa-afp.org` search page (JavaScript) and topic pages `Combinatorics`, `Geometry` grepped for `liebler\|grassmann` | no hit |
| 15 | 01:59 | HOL Light | `jrh13/hol-light` HEAD `a4e3638`, 2 226 files; `git grep -i liebler` | no hit |
| 16 | 02:00 | Rocq/Coq | GitHub code search (see 5) with no language filter | no `.v` hit for CL |
| 17 | 02:01 | Mizar/Metamath | Wiedijk's 100 list + the MML search page; term `Cameron-Liebler` | no hit (Wiedijk's list is the coverage; said so in §4) |
| 18 | 02:02 | general web | `"Cameron-Liebler" "PG(4,8)" OR "PG(n,8)" trivial 2026` (10 results) | no 2026 claim for q = 8; hits are 2012–2024 papers on other settings |
| 19 | 02:04 | GitHub | `gh search code "Gavrilyuk"`, `IsDOT`, `Grassmannian submodule finrank`, `projective line q+1 points` | noise only; `IsDOT` hits unrelated projects (`lasm`, `dregg`, `anneal`) |
| 20 | 02:06 | Mathlib docs | `grep -rn farkas Mathlib` | no Farkas lemma; `Analysis/Convex/Cone/*` is a different development |

---

## §1 Verdict table (one row per claim; the paper's numbered statements first)

Verdicts: `EXISTS-FULL` = a complete earlier proof, or a strictly more general statement it
instantiates; `EXISTS-PARTIAL` = related/weaker/uncertified; `NONE-FOUND` = nothing in the sources
of §0, subject to §4.

### 1.1 Mathematical statements

| id | claim | verdict | evidence / locator |
|---|---|---|---|
| P1 | **Theorem A.** Every CL line class of PG(n,7), n ≥ 4, is trivial | **EXISTS-FULL** | The author's own published note: J. Bald, *Cameron–Liebler line classes of PG(n,7), n≥4, are trivial*, Zenodo, 2026-12-04, DOI `10.5281/zenodo.24845110` (§0 #12). The paper's proof is a **different, certificate-based proof** that does not use the Gavrilyuk–Matkin list; that independence is the contribution, not the statement |
| P2 | **Corollary 1.1.** Boolean degree-one functions on J₇(n,k), 2 ≤ k ≤ n−2, n ≥ 5, are trivial; the affine statement | **EXISTS-FULL** (conditional on P1) | Follows from P1 + Filmus [Fil26] Prop. 4.1/Lemma 4.2/Cor. 4.3 (formalised: `coordinateRestrictionStep3_scalarFree`, `coordinateDOTDuality` in `YuvalFilmus/grassmann-degree-one` @ 2026-08-04, §2) + DIMS21 Thm 1.2. No new mathematics |
| P3 | **Theorem B.** Reduction of PG(4,q) triviality to the integer system Σ_q | **NONE-FOUND** as a statement; `EXISTS-PARTIAL` as a method | The moment-counting method is the standard one (Drudge 1998; Gavrilyuk–Matkin 2018 §3 build a pattern system for PG(3,q); the Gauss-binomial/moment systems are classical). No source states this reduction for PG(4,q) with solid sections; the paper claims the reduction as new |
| P4 | **Theorem C.** Every CL line class of PG(n,8), n ≥ 4, is trivial | **NONE-FOUND** | arXiv `all:"Cameron-Liebler"` (33 papers, §0 #2) has nothing for q = 8 beyond the PG(3,8) parameter lists; no Zenodo, GitHub, web hit (§0 #12, #18). Caveat §4: the two key inputs (P6 and the PG(3,q) theorems) are not ours |
| P5 | **Theorem D(a).** q = 7: x or 50−x ∈ {18,21,24,25}; x = 18 ⇒ every point on 1 mod 8 lines | **EXISTS-PARTIAL** | The list is in Gavrilyuk–Matkin, arXiv:1803.10442 §5 (Gurobi, 16 319 s, **no certificates, no proof**); our contribution is the exact LP certificate for every excluded (x,ν) and the LP-duality observation |
| P6 | **Theorem D(b).** q = 8: x or 65−x ∈ {22,25,27,28,29,31} | **EXISTS-PARTIAL** | Same source, same status (Gurobi 175 442 s for x = 20, no certificates) |
| P7 | **Theorem D(c).** q = 9 list {26,30,32,36,37,40,41} | **NONE-FOUND** | no source found; Gavrilyuk–Matkin explicitly leave PG(3,9) open (§0 #13) |
| P8 | **Theorem D(d).** q = 11 list | **NONE-FOUND** | no source found |
| P9 | **Remark 11.1** (q = 5 spurious integer point) | **NONE-FOUND** | observation, no source |
| P10 | **Remark 11.2** (q = 9 residues 0,1,5,6) | **NONE-FOUND** | arithmetic consequence of P7 |

### 1.2 Lean declarations

| id | Lean name(s) | statement | verdict |
|---|---|---|---|
| L1 | `residue_lemma` | integrality step of Lemma 2.2 | `NONE-FOUND` (elementary divisibility; the geometric residue lemma is not formalised anywhere) |
| L2 | `point_lemma` | integrality step of Lemma 2.3 | `NONE-FOUND` |
| L3 | `second_moment_scaled` | Lemma 3.1(a) in scaled form | `NONE-FOUND` as a stated lemma; the Boolean second moment is elementary |
| L4 | `theta2_dvd` | θ₂ ∣ D(q+1−D) from the second moment (Lemma 5.1, general q) | `NONE-FOUND` |
| L5 | `sieve7`, `sieve7_of_moment` | Lemma 5.1 at q = 7 | `NONE-FOUND` |
| L6 | `sieve8`, `sieve8_of_moment` | Lemma 5.1 at q = 8 | `NONE-FOUND` |
| L7 | `triv_r1_x1` … `triv_r0_xq2m1` (8) | Table 2 against Lemma 3.3, symbolically in q | `NONE-FOUND` |
| L8 | `X7mod_eq`, `S7mod_table` | Table 3 | `NONE-FOUND` |
| L9 | `X8mod_eq`, `S8mod_table`, `S8mod_empty`, `S8_sub_S8mod` | Table 6 | `NONE-FOUND` |
| L10 | `X8b_eq`, `S8b_table`, `S8b_empty` | Table 6 with x = 13 admitted | `NONE-FOUND` |
| L11 | `R8_table`, `S8_table`, `S8_empty` | Table 4 / Table 6 | `NONE-FOUND` |
| L12 | `XD_table` | Table 5 second column | `NONE-FOUND` |
| L13 | `RD_table` | residues of Table 4 and R₇(18) | `NONE-FOUND` |
| L14 | `S9D_table` | Remark 11.2 | `NONE-FOUND` |
| L15 | `th3q_sub_th2q`, `th2q_sub_succ` | θ₃−θ₂=q³, θ₂−q−1=q² | `EXISTS-FULL` (elementary algebra) |
| L16 | `global_solid_second`, `global_solid_third` | Lemma 3.1(b) | `EXISTS-FULL` as algebra; `NONE-FOUND` as a lemma |
| L17 | `global_plane_second`, `global_plane_third` | Lemma 3.1(c) | same |
| L18 | `global_fourth` | Lemma 3.1(d) | same |
| L19 | `insolid_plane_second`, `insolid_point_second` | Lemma 3.3 | same |
| L20 | `pg3_incident_degree` | Lemma 7.1(a) | same |
| L21 | `projectiveLine_card` | a line has q+1 points | `EXISTS-FULL` in Mathlib: `Projectivization.card_of_finrank` @ `1ccd71f89c` |
| L22 | `farkas_sound` | Section 5.1, non-negative variables | `EXISTS-FULL` as mathematics (Farkas 1902, LP duality); **not in Mathlib** (`grep farkas` empty) and not in any Lean tree searched, so the formal statement is ours |
| L23 | `farkas_bounds_sound` | Section 5.1 with row and variable bounds | same |
| L24 | `theoremD_7`, `theoremD_8`, `theoremD_9`, `theoremD_11` | Proposition 7.6 + Table 5 → Theorem D lists | `EXISTS-FULL` as arithmetic; the four `decide` statements are ours |
| L25 | bridge: `allowed_iff_mod` (Legs 10) | the table predicate ↔ the paper's congruence | `EXISTS-FULL` (arithmetic) |

**No row above is `EXISTS-FULL` in a way that kills a claim the paper makes**, except P1 and P2: those
must be stated as already published (P1: the author's own note; P2: a corollary of P1 and of cited
results). No first-ness over the *statement* of Theorem A may be claimed.

---

## §2 Competitor read in detail — `YuvalFilmus/grassmann-degree-one`

- **Locator.** GitHub `YuvalFilmus/grassmann-degree-one`, default branch `main`, `pushed_at`
  2026-08-04T13:18Z, 112 paths, `GrassmannDegreeOne.lean` at the root. Companion: arXiv:2606.23465
  (Filmus, *Boolean degree one functions on the Grassmann scheme*, v2, 2026-06-22).
- **What it proves.** `theorem_1_2_coordinate : ∃ N, ∀ n k, N ≤ n → 2 ≤ min k (n−k) → CoordinateDOT K n k`,
  for an arbitrary finite field `K` — the **eventual** theorem of Ihringer, with an unspecified `N`.
  Also: the optimal q = 2 bound (`binary_coordinateDOT_of_min_two`), the Johnson-scheme classification,
  a nontrivial example on J₃(4,2), and the Ramsey inputs.
- **The quantifier structure matters.** `∃ N` — there is no statement for q = 7 or q = 8 at dimension 5;
  the paper's base case (Theorem A) is not in this tree and cannot be, since it needs a classification of
  PG(3,7).
- **The propagation lemmas are there.** `coordinateRestrictionStep3_scalarFree` (Prop. 4.1) and
  `coordinateDOTDuality` (Lemma 4.2) are formalised; they are what Corollary 1.1 uses. So Corollary 1.1
  is `EXISTS-FULL` *given* P1, and the paper should say that its Lean tree does not re-prove them.
- **Read, not compiled.** The tree was read from GitHub (files fetched raw); it was **not** rebuilt
  (different toolchain, Lean 4.29-era, and no need: it is not the pinned tree). Recorded as read-only
  evidence.

## §3 Published mathematics

1. Cameron–Liebler line classes: Cameron–Liebler 1982; Penttila 1991; Drudge 1998; Bruen–Drudge 1999;
   Gavrilyuk–Mogilnykh 2014; Gavrilyuk–Metsch 2014 (modular equality); Metsch 2010 (`2 < x ≤ q`);
   Gavrilyuk–Matkin 2018 (`PG(3,5)`, and §5's q = 7, q = 8 parameter lists, uncertified);
   Feng–Momihara–Xiang 2015, Feng–Momihara–Rodgers–Xiang–Zou 2021 (the x = (q²−1)/2 and (q+1)²/3 families).
2. Boolean degree-one functions: Filmus–Ihringer 2019 (q ≤ 5, general k); Ihringer 2023 (`n` large,
   non-explicit); Filmus 2026 (exposition + the Lean tree of §2).
3. Triviality for q = 7: Bald, Zenodo 2026-12-04 (P1). This is the paper's own earlier proof of
   Theorem A; the present paper's proof is independent of the Gavrilyuk–Matkin list.
4. CL-adjacent 2026 computation: L. Marshall, *No set of type (2,5) with respect to lines in PG(3,9)*,
   GitHub `LeeMarshall1113/ai-math-results`, Nov 2026 (computer-assisted, not peer reviewed). It rules
   out the two-intersection set that would give one particular PG(3,9) CL class; it is **not** a
   classification of CL classes of PG(3,9) and does not overlap Theorem D(c).

## §4 Gaps of this search

- AFP's own search page is JavaScript-only; topic pages were grepped instead (Combinatorics, Geometry).
  AFP has no finite-geometry/CL development that the topic pages show.
- Mizar/Metamath were checked only through Wiedijk's list and the MML term search, not by a full tree
  grep.
- GitHub code search indexes the default branch and is not exhaustive; a private or freshly pushed tree
  could be missed. The two decisive competitor trees (Filmus, PaperLib) were read from their full trees.
- Zenodo search is keyword-based; a differently titled record could be missed. The author's three
  records were found and read.
- Chinese-language literature (CNKI) and paywalled journals were not searched; the paper's own
  "what is new" paragraph records the same limit.
- No search was run for "integer programming certificate for Cameron–Liebler", which is the paper's
  method rather than its statement; the method's ingredients (AHL00, CGS17, EG23) are classical and
  cited.

## §5 What the paper may claim, and what it may not

**May claim.** (a) The first *certified* proof of the PG(3,7) and PG(3,8) parameter exclusions —
the lists are Gavrilyuk–Matkin's, the certificates and the LP-duality proof are new; (b) Theorem D(c)
and (d) for q = 9 and q = 11; (c) Theorem C for q = 8 (a new theorem, subject to §4); (d) the reduction
of Theorem B; (e) the exact determination of which PG(3,8) exclusions the method needs; (f) the Lean
formalisation of the arithmetic core, which is new.

**May not claim.** (a) First proof of Theorem A: it is the author's own published note (P1) — the paper
must say "we give a second, certificate-based proof"; (b) novelty of Corollary 1.1 (P2); (c) novelty of
the *lists* in Theorem D(a),(b) — cite Gavrilyuk–Matkin; (d) that the Lean tree proves Theorem A, B, C
or D, or the certificate checkers: it does not; (e) priority over the mathematics of Farkas' lemma,
the Boolean second moment, or the projective-line count (Mathlib).
