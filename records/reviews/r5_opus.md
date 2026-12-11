# Referee findings: Cameron–Liebler line classes of PG(n,7) and PG(n,8), verification release v1.2.3

**F1 — MAJOR — §1.3**
- **Location:** "…and the Remarks 9.1 and 9.4 have no Lean counterpart." The same "Remarks 9.1 and 9.4" appears twice in the STATEMENT_SHEET.md Totals.
- **Problem:** No Remark 9.4 is printed. §9 has Remark 9.1, Lemma 9.2 and Remark 9.3 (§9.4). This is a dangling reference left over from an earlier draft. §10.1 and the STATEMENT_SHEET row both correctly say "Remark 9.3".
- **Correction:** Replace "9.4" with "9.3" in §1.3 and in both places in the sheet's Totals.

**F2 — MAJOR — STATEMENT_SHEET.md, Totals**
- **Location:** "10 are partially covered (Theorem D, Theorem E, Theorem F, Lemmas 9.3, 2.2, …)"
- **Problem:** No Lemma 9.3 exists. The partial result is Lemma 9.2, which is how the sheet's own row labels it. This is stale numbering.
- **Correction:** Change "Lemmas 9.3" to "Lemma 9.2".

**F3 — MAJOR — STATEMENT_SHEET.md, Totals; §11 layer-14 row; VERIFICATION.md layer 14**
- **Location:** "0 SAME, 11 WEAKER … and 16 with no declaration."
- **Problem:** The sheet's own 27 rows give 12 WEAKER and 15 NONE.
  - The row "Lemma 3.1(a) | `second_moment_scaled` | WEAKER" is counted under "no declaration" in the Totals.
  - The row "Lemma 3.1(b)–(d)", also WEAKER, is missing from the WEAKER list altogether.
  - The paper's §11 ("11 weaker … 16 with no Lean declaration") and VERIFICATION.md copy the wrong tally.
- **Correction:** Either recount as 12/15, or reclassify Lemma 3.1(a) as NONE and drop `second_moment_scaled` from that row. Then propagate the result to §11 and VERIFICATION.md.

**F4 — MINOR — §1.3 / §10.1 versus STATEMENT_SHEET.md, Theorem E row**
- **Problem:**
  - §1.3 says `S9E_table` is "an auxiliary table not used in the proof", and the §10.1 Theorem E row omits it.
  - The sheet nevertheless lists `S9E_table (CameronLieblerPG48.lean:359)` as carrying Theorem E.
- **Correction:** Remove `S9E_table` from the sheet's Theorem E row, or list it there as a helper.

**F5 — MINOR — §10.1, Tables row**
- **Location:** "Tables 3 and 6–10 have no Lean counterpart". §1.3 repeats this.
- **Problem:** STATEMENT_SHEET attaches `lineTypes9_marshall` and `marshallPairs9_table` to "Table 10", and excludes only Table 10's certificate columns.
- **Correction:** Make the paper and the sheet agree on whether Table 10's (a,b) column has a Lean counterpart.

**F6 — MINOR — §10.1 and §1.3**
- **Problem:**
  - Neither inventory attaches `second_moment_scaled` (cited in §1.2 and §3.2) to any numbered result.
  - The sheet attaches it to Lemma 3.1(a), which the paper's Lemma 3.1 row omits.
  - Under the paper's own inventory, Lemma 3.1(a) is therefore unaccounted for.
- **Correction:** Add `second_moment_scaled` to the Lemma 3.1 row, or to the Lemma 3.5 row, in §10.1 and §1.3, consistently with the sheet.

**F7 — MAJOR — `Bridge.lean:40–45`; §11 mutation row; REPORT §4**
- **Location:** §11: "`XD_sound` states that its bound is the exact floor of `q²/2`". The docstring says the same.
- **Problem:**
  - The new first conjunct is `2*((q*q+1)/2) = q*q + (q*q − 2*(q*q/2))`. This is a closed fact about natural-number division. It does not mention `x` or `hx` and is discharged by `omega`.
  - It also says the bound is the ceiling, not the floor. For q = 9, (81+1)/2 = 41 but ⌊81/2⌋ = 40.
  - The "restatement" therefore adds a tautology that kills mutants without strengthening the bridge.
  - It is misdescribed as a fact about Table 4's bound.
  - The informative part, `x ≤ (q*q+1)/2`, is unchanged.
- **Correction:**
  - Describe the bound correctly as ⌈q²/2⌉ = ⌊(q²+1)/2⌋.
  - Either drop the conjunct, or state that it is a padding identity independent of the hypothesis.
  - Do not cite this change as having resolved a weakened inequality.

**F8 — MINOR — `CameronLieblerPG48.lean:216–217`; §11**
- **Location:** The docstring says "both tables are empty on the same three residues"; §11 says "`S8_sub_S8mod` carrying the characterisation".
- **Problem:** The second conjunct characterises only `S8mod`, duplicating `S8mod_empty`. The `S8` half is in `S8_empty`, not in this theorem.
- **Correction:** Fix the docstring and the §11 wording, or add the `S8` characterisation to the statement.

**F9 — MINOR — §1.3 / §10.1, Lemma 3.3 row; `Moments.lean:99`**
- **Location:** "a rescaled point second moment"
- **Problem:** `insolid_point_second` assumes `S2 = (θ₂x − x²)/(q²+q)` and concludes `(q²+q)S2 = θ₂x − x²`. The hypothesis is the conclusion divided through, so the theorem certifies nothing about Lemma 3.3. Counting it as partial coverage overstates the formalisation.
- **Correction:** Call it a restatement, as the sheet already does, and base Lemma 3.3's partial coverage on `insolid_plane_second` alone.

**F10 — MINOR — §9.3, §10.1; `CameronLieblerPG48.lean:415–416`**
- **Location:** "`B_bound` is the conditional arithmetic consequence that all 7381 solids meeting B … force |B| ≥ 829"
- **Problem:**
  - Lemma 9.2(b) says every solid meets B in 0 or at least 92 points. It never asserts that every solid meets B.
  - Nothing in the paper uses `B_bound`.
  - Attaching it to Lemma 9.2 implies coverage of a statement the lemma does not make.
- **Correction:** Either list `B_bound` as an unused helper, or state where the premise "every solid meets B" is established and used.

**F11 — MAJOR — §11**
- **Location:** "Every count in this section was re-run for this build"
- **Problem:** This contradicts the records.
  - VERIFICATION.md says ablation, linter and satisfiability "were run on 2026-12-10 on the same declarations", carried over because "the restatement adds or removes no hypothesis".
  - NUMBERS.md dates the contradiction probe to 2026-12-10 04:1x and satisfiability to 03:58.
  - NUMBERS.md dates the axiom-free count to `gate_last.log 2026-12-10`.
  - NUMBERS.md says "build, gate, sweep, tamper and axiom print were run at `dbdce5`".
  - The pin `db5d6f5` postdates these runs. Its leancheck run is 2026-12-11 02:2x.
- **Correction:** State which layers were run at `db5d6f5` and which are carried over from the earlier tree, with dates. Alternatively, re-run them.

**F12 — MAJOR — §11, closing sentence of the Marshall paragraph**
- **Location:** "the hypothesis of Theorem F stays a hypothesis, but it no longer rests on an unrefereed computation."
- **Problem:**
  - The re-run uses "the same case data" as Marshall. The case list comes from Marshall's unverified hand reduction, which the paper itself says is not machine-checked.
  - The re-run is itself an unrefereed computation.
  - `cake_lpr` licenses only "each of these 1 414 CNFs is unsatisfiable". It does not license the encoding, the case reduction or completeness.
- **Correction:** Replace with: "its SAT content has been independently re-encoded and every UNSAT proof checked by a formally verified checker. The case reduction and the encoding remain unverified."

**F13 — MAJOR — §11 versus REPORT §3 and §4.2**
- **Location:** "`viprchk` … checked the 24 lattice certificates"
- **Problem:**
  - REPORT says the 24 in `runs/lat` are "12 bound-tightening, 12 lattice-reformulation".
  - §4.2 says tightened bounds are proved by Farkas certificates, and that the lattice step applies to 12 q = 7 pairs and 12 q = 8 pairs, giving 24 lattice/VIPR certificates.
  - Both descriptions cannot be true, so it is unclear whether all 24 lattice certificates were re-checked.
- **Correction:** State exactly which certificates were re-checked and fix either the record or §4.2.

**F14 — MAJOR — §11, twice**
- **Location:** "the full q = 7 run with the Gavrilyuk–Matkin list — 2 802 pairs"
- **Problem:**
  - The proof of Theorem A explicitly uses X7mod, not the Gavrilyuk–Matkin list (§5: "uses only the larger candidate table X7mod").
  - NUMBERS records `check_certs.py 7 modular ../runs/q7mod`.
  - The re-run is therefore either of a run Theorem A does not rely on, or it is misdescribed.
  - This undercuts the claim that the proof is independent of that list.
- **Correction:** Name the run actually re-run (`modular`/`q7mod`). If only the GM-list run was re-run, say that the run Theorem A uses was not.

**F15 — MINOR — Abstract and §12**
- **Location:** "The PG(3,7) and PG(3,8) lists confirm with explicit certificates the exclusions Gavrilyuk and Matkin obtained"
- **Problem:** §12 cites GM's 16 319 s computation "for x = 18 in PG(3,7)", while Theorem D(a) leaves x = 18 with ν = 1 unrefuted. If GM excluded 18, then this exclusion is not confirmed, and "linear programming alone suffices" is false for q = 7.
- **Correction:** State GM's q = 7 list explicitly and restrict "confirm" to the exclusions actually certified.

**F16 — MINOR — §11, independent check**
- **Location:** "31 of 31 line–flag certificates … the 19 certificates of Tables 9 and 10 and the 12 Table 9 certificates that Theorem F re-uses"
- **Problem:** By §9.3, the r ∈ {0,1} systems for Theorem F are the same as those for Theorem E ("S₀ and S₁ are the same"), so the same 12 certificates are counted twice. There are 19 distinct certificates.
- **Correction:** Report 19 distinct certificates, 12 of them checked under both parameter sets.

**F17 — MINOR — §11, determinism**
- **Location:** "all 1 414 formula hashes reproduced on the other machine (Linux/x86-64 and macOS/arm64)"
- **Problem:**
  - The 10 December run already used both machines (VERIFICATION: jack and the Mac mini).
  - REPORT §5 compares a rebuild on john (macOS) with "the hash recorded in the 10 December run".
  - Formulas originally hashed on the Mac mini are therefore compared macOS-to-macOS, so "total cross-machine" is not shown.
- **Correction:** State per formula which platform produced each hash, or re-hash all 1 414 formulas on Linux as well.

**F18 — MINOR — NUMBERS.md**
- **Location:** The rows "cross-machine formula hashes | 4 cubes re-run on the other machine", "every DRAT proof verified; 42.3 CPU-h | … `PROOFCHECK.md`" and "PDF pages | 27".
- **Problem:**
  - All three are stale against the paper and VERIFICATION: all 1 414 hashes; LRAT/`cake_lpr`; 15 + 24 + 0.9 = 39.9 CPU-h; 28 pages.
  - The pin-chain note runs from `ab92fad` straight to `db5d6f5`, yet says the gate was run at `dbdce5`.
- **Correction:** Update these rows and the note to the new pin.

**F19 — MINOR — §6**
- **Location:** "the two known x = 25 classes of PG(3,7) (Bald 2026a)"
- **Problem:** The reference Bald 2026a is titled "…in PG(3,7) at x = 18, 21, 24". The citation and the reference list do not match.
- **Correction:** Cite the correct source for the x = 25 classes (Bruen–Drudge and the actual construction).

**F20 — MINOR — §1.2**
- **Problem:**
  - "`S8_sub_S8mod` (the auxiliary Metsch/modular lists, before the seven exclusions of Theorem D(b))" is wrong. `X8mod` precedes all eight exclusions; `X8b` is the list with seven exclusions.
  - "with the two instances `sieve7`, `sieve7_of_moment`, `sieve8`, `sieve8_of_moment`" names four declarations.
- **Correction:** Write "before the eight exclusions" and "the two instances `sieve7`, `sieve8` and their compositions".

**F21 — MINOR — Header and §13 / VERIFICATION hand check**
- **Problem:**
  - The header reads "Final version", while VERIFICATION calls this "the v1.2.3 candidate" and §13 calls a second reader "the main thing still missing before submission".
  - The hand check cited in §14 is dated 2026-12-10, before the 12-11 build and the rewritten §11.
- **Correction:** Remove "Final", and date the hand check relative to the pin.

**F22 — MINOR — §11, V1–V8 paragraph**
- **Location:** "the supplement's own validation suite … checks … a positive control at the size of `Line(H)` for q = 8"
- **Problem:** The same paragraph then says no script ships for this control. Describing it as something the suite "checks" reintroduces the un-re-run item as a claim. The parenthetical "forced (nontrivial) case" also leaves unclear what the control tested.
- **Correction:** Remove the item from the list of checks the suite performs, keep it only in the exception sentence, and say what the CP-SAT log shows.

MOST IMPORTANT: F7, F11, F12

Verdict: MAJOR REVISION