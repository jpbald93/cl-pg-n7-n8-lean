# Pin chain

`015f9aa` → `7f31cb2`: comments only (below).
`7f31cb2` → `23c09dc`: the four q = 9 declarations are added (`sieve9`, `sieve9_of_moment`,
`S9E_table`, `S9F_table`) — new content for the v8 delta, not a restatement of old declarations.
`23c09dc` → `d2c9764`: docstrings only; declarations, statements and proofs unchanged.

The shipped tree is `d2c9764`. Its gate, sweep, axiom print and tamper run are in
`records/LEAN_BATTERY.md` (built from the deposit's own unpack, 2026-12-09 17:50:37 UTC).

# Pin change 015f9aa → 7f31cb2: comments only

The second review round corrected stale section and table numbers in the Lean docstrings. Source
files at the two commits were compared after removing every line comment (`--`) and block comment
(`/- … -/`, nested) but nothing else; with comments removed the six files are byte-identical:

```
Segre/Bridge.lean            code-identical
Segre/CameronLieblerPG48.lean code-identical
Segre/Farkas.lean            code-identical
Segre/Moments.lean           code-identical
Segre.lean                   code-identical
Check.lean                   code-identical
```

`git diff` between the two commits touches only text inside `/- … -/` and `--` comments: no
declaration, statement, proof term or tactic line changed (checked mechanically: zero changed lines
begin with a Lean keyword). The battery therefore transfers exactly — the kernel sees the same
declarations — and `gate.sh` was re-run at `7f31cb2` (`lean/checks/evidence/gate_last.log`,
2026-12-09 03:44:54 UTC, `PASS (53 declarations, standard axioms only)`).

## The diff (`diff -ru`, `015f9aa` → `7f31cb2`)

```diff
diff -ru '--exclude=checks' verify_clpg78b/lean/Segre/Bridge.lean verify_clpg78c/lean/Segre/Bridge.lean
--- verify_clpg78b/lean/Segre/Bridge.lean	2026-12-08 22:26:38.000000000 -0500
+++ verify_clpg78c/lean/Segre/Bridge.lean	2026-12-08 22:51:30.000000000 -0500
@@ -37,7 +37,7 @@
   · exact Or.inr (List.contains_iff_mem.mp h2)
   · exact Or.inl h3
 
-/-- Table 5's parameters are the ones the modular equality allows: `x ∈ XD q` implies
+/-- The parameters of Table 4's second column are the ones the modular equality allows: `x ∈ XD q` implies
 `q < x`, `x ≤ (q²+1)/2`, and `R q x` is non-empty. -/
 theorem XD_sound (q x : ℕ) (hx : x ∈ XD q) :
     q < x ∧ x ≤ (q * q + 1) / 2 ∧ R q x ≠ [] := by
diff -ru '--exclude=checks' verify_clpg78b/lean/Segre/CameronLieblerPG48.lean verify_clpg78c/lean/Segre/CameronLieblerPG48.lean
--- verify_clpg78b/lean/Segre/CameronLieblerPG48.lean	2026-12-08 22:26:38.000000000 -0500
+++ verify_clpg78c/lean/Segre/CameronLieblerPG48.lean	2026-12-08 22:51:30.000000000 -0500
@@ -262,7 +262,7 @@
   interval_cases b <;> decide
 
 /-- Size sieve for q = 8 (θ₂ = 73 is prime): `73 ∣ D (9 - D)` iff `D ≡ 0` or `D ≡ 9 (mod 73)`.
-With `D = 9C - 8r` this leaves 16 or 17 values of `C` for each residue `r`. -/
+With `D = 9C = 9t - 8r` this leaves 16 sizes for each of residues 0 and 1 and 14 for each other allowed residue. -/
 theorem sieve8 (D : ℤ) : (73 : ℤ) ∣ D * (9 - D) ↔ (D % 73 = 0 ∨ D % 73 = 9) := by
   rw [Int.dvd_iff_emod_eq_zero]
   have hD : 73 * (D / 73) + D % 73 = D := Int.mul_ediv_add_emod D 73
@@ -290,9 +290,9 @@
   norm_num at this
   exact (sieve7 D).mp this
 
-/-! ### 7. Parameter tables for Theorem D (Section 7 of the paper) -/
+/-! ### 7. Parameter tables for Theorem D (Section 6 of the paper) -/
 
-/-- parameters `q < x ≤ (q² + 1)/2` allowed by the modular equality (Table 5, second column) -/
+/-- parameters `q < x ≤ (q² + 1)/2` allowed by the modular equality (Table 4, second column) -/
 def XD (q : ℕ) : List ℕ := (List.range ((q * q + 1) / 2 + 1)).filter fun x => q < x && !(R q x).isEmpty
 
 theorem XD_table :
@@ -311,7 +311,7 @@
 /-- q = 9: non-trivial parameters allowed by Theorem D(c), with complements -/
 def X9D : List ℕ := [26, 30, 32, 36, 37, 40, 41, 42, 45, 46, 50, 52, 56]
 
-/-- Remark 11.2: with Theorem D(c), a class of PG(4,9) has residue 0, 1, 5 or 6 (trivial sections
+/-- Remark 8.1: with Theorem D(c), a class of PG(4,9) has residue 0, 1, 5 or 6 (trivial sections
 only occur for residues 0 and 1). -/
 theorem S9D_table :
     X9D.filter (fun x => (R 9 x).contains 0) = [36, 40, 41, 45, 56] ∧
diff -ru '--exclude=checks' verify_clpg78b/lean/Segre/Farkas.lean verify_clpg78c/lean/Segre/Farkas.lean
--- verify_clpg78b/lean/Segre/Farkas.lean	2026-12-08 22:26:38.000000000 -0500
+++ verify_clpg78c/lean/Segre/Farkas.lean	2026-12-08 22:51:30.000000000 -0500
@@ -1,11 +1,11 @@
 /-
-Section 5 of "Cameron--Liebler line classes of PG(n,7) and PG(n,8), n ≥ 4": the soundness of a
-Farkas certificate, and the arithmetic step that turns Proposition 7.6 into Theorem D.
+Section 4.1 of "Cameron--Liebler line classes of PG(n,7) and PG(n,8), n ≥ 4": the soundness of a
+Farkas certificate, and the arithmetic step that turns Proposition 6.6 into Theorem D.
 
 The paper proves that a system has no non-negative real solution by exhibiting rational
-multipliers `y` with `yᵀA ≥ 0` and `yᵀb < 0` (its inequality (5.1) with every variable bound
-at `0 ≤ z`).  `farkas_sound` is that principle.  The 86 stored certificates of Proposition 7.6
-are checked by `pg3sys/check_gm.py` in exact rational arithmetic; they are not decoded in Lean.
+multipliers `y` with `yᵀA ≥ 0` and `yᵀb < 0` (the certificate inequality of §4.1, every variable bound at `0 ≤ z`).
+`farkas_sound` is that principle.  The 79 certificates of Proposition 6.6, plus seven validation
+certificates, are checked by `pg3sys/check_gm.py` in exact rational arithmetic; they are not decoded in Lean.
 -/
 import Mathlib.Tactic.Linarith
 import Mathlib.Tactic.Ring
@@ -88,10 +88,10 @@
         _ ≤ (∑ i, y i * A i j) * lam j := mul_le_mul_of_nonpos_left (hzb j).1 hw0
   exact not_lt_of_ge (le_trans hlow hhigh) hbox
 
-/-! ### Proposition 7.6 → Theorem D: the arithmetic of the parameter lists
+/-! ### Proposition 6.6 → Theorem D: the arithmetic of the parameter lists
 
-`XD q` is Table 5's second column: the parameters `q < x ≤ (q²+1)/2` allowed by the modular
-equality.  Proposition 7.6 refutes the excluded parameters listed in the paper; removing them
+`XD q` is Table 4's second column: the parameters `q < x ≤ (q²+1)/2` allowed by the modular
+equality.  Proposition 6.6 refutes the excluded parameters listed in the paper; removing them
 gives exactly the list of Theorem D.  These four `decide` checks are the step from the
 proposition to the theorem; the proof of the proposition itself is the certificate computation. -/
 
diff -ru '--exclude=checks' verify_clpg78b/lean/Segre/Moments.lean verify_clpg78c/lean/Segre/Moments.lean
--- verify_clpg78b/lean/Segre/Moments.lean	2026-12-08 22:26:38.000000000 -0500
+++ verify_clpg78c/lean/Segre/Moments.lean	2026-12-08 22:51:30.000000000 -0500
@@ -1,6 +1,6 @@
 /-
 Counting identities of "Cameron--Liebler line classes of PG(n,7) and PG(n,8), n ≥ 4":
-Lemma 3.1 (global moments), Lemma 3.3 (plane moments inside a solid), Lemma 7.1(a), and the
+Lemma 3.1 (global moments), Lemma 3.3 (plane moments inside a solid), Lemma 6.1(a), and the
 one projective-space count Mathlib supplies directly (a line has q + 1 points).
 
 Every statement is over `ℚ`.  The hypotheses are the tuple decompositions printed in the paper's
@@ -105,7 +105,7 @@
     rw [this]; exact mul_ne_zero hq hq1
   field_simp
 
-/-! ### Lemma 7.1(a): incident degrees -/
+/-! ### Lemma 6.1(a): incident degrees -/
 
 /-- `u_P + w_π = x + (q+1) s(P,π)` from `u = (q²+q)c + x`, `w = (q+1)c'`, `s = qc + c'`. -/
 theorem pg3_incident_degree (q c cp x : ℚ) :
@@ -114,8 +114,8 @@
 /-! ### A line has `q + 1` points (Mathlib) -/
 
 /-- Every line of `PG(3,q)` — a two-dimensional `𝔽_q`-subspace — has `|𝔽_q| + 1` points.  This is
-the one projective-space cardinality Mathlib supplies directly; `θ₂` lines through a point and
-`θ₃` points of a solid are not available at the pin. -/
+the one projective-space cardinality Mathlib supplies directly; the incidence counts — `θ₂` lines
+through a point and `ρ` planes through a point in PG(4,q) — are not available at the pin. -/
 theorem projectiveLine_card (K W : Type*) [Field K] [Fintype K]
     [AddCommGroup W] [Module K W] [Finite W] (h : Module.finrank K W = 2) :
     Nat.card (Projectivization K W) = Nat.card K + 1 := by
```

## Pin `d2c9764` (2026-12-09, q = 9 delta)

`23c09dc` added the four q = 9 declarations and their gate entries (57 REQUIRED names, 107 constants);
`d2c9764` is a docstring-only correction (section 9, Theorem E, S9E described as the auxiliary
three-case calculation). Declarations and proofs are unchanged between `23c09dc` and `d2c9764`; the
build (1489 jobs), gate PASS (57 declarations), sweep (107 constants), Check (20 axiom-free) and tamper
6/6 were run at `d2c9764`.

## Pin `4d0e15a` (2026-12-10, v9 §9.3 delta)

`d2c9764` → `4d0e15a`: the six declarations of §9.3 — `S9G_table`, `line_sum_mod3`,
`lineTypes9_marshall`, `marshallPairs9_table`, `B_bound`, `nine_points` — with the two definitions
`lineTypes9` and `marshallPairs9` behind the tables. New content only: no existing declaration,
statement or proof line was edited; the only other change is one import
(`Mathlib.Algebra.BigOperators.Fin`, for the `Fin 10` sum in `line_sum_mod3`) and the shift of every
later line number by five (four contents lines and one import in the module header). `gate.sh`'s
`REQUIRED` list grew from 57 to 63 names, and `Check.lean` prints the six new declarations.

At `4d0e15a`: `lake build` 1489 jobs, exit 0; `gate.sh` `PASS (63 declarations, standard axioms only)`
with `SWEEP 116 constants, 0 nonstandard`; `Check.lean` 23 axiom-free of 63 (the three `decide` tables
`S9G_table`, `lineTypes9_marshall`, `marshallPairs9_table` join the 20); tamper 6/6. Full battery:
`leancheck` 2026-12-10 03:58 (`records/LEAN_BATTERY.md`).

## Pin `dbdce5` (2026-12-10, comments only)

`ab92fad` → `dbdce5`: docstrings only (the paper's numbering for the new lemma, and the `marshallPairs9`
description). The battery was run at `ab92fad`; after stripping `--` and `/- … -/` comments the six files
are byte-identical, so the kernel sees the same declarations and the battery transfers exactly. `gate.sh`
was re-run at `dbdce5`: `PASS (63 declarations, standard axioms only)`.

## Pin `db5d6f5` (2026-12-11, v1.2.3: statements changed, not comments)

`dbdce5` → `db5d6f5` changes six declarations so that no conclusion mutant survives:

* `S8_empty`, `S8mod_empty`, `S8b_empty`: from `S8 2 = [] ∧ S8 5 = [] ∧ S8 8 = []` (and the same for
  the other two) to the characterisation `∀ r ∈ List.range 9, (S8 r = [] ↔ r = 2 ∨ r = 5 ∨ r = 8)`;
* `S8_sub_S8mod`: the sub-table property plus the same characterisation at each residue;
* `XD_sound`: the conclusion gains the exact division clause (the ceiling of q²/2)
  `2 * ((q*q+1)/2) = q*q + (q*q - 2*(q*q/2))`;
* `nine_points`: from `9 * 820 < 7381` to `9 * 820 + 1 = 7381 ∧ 9 * 820 < 7381`.

This is new content: the statements are stronger, the proofs are new or extended (`by decide` on the
characterisations, two `omega` steps for `XD_sound`, `norm_num` for the count). The tree is 5 lines
longer (728 body lines), the sweep has one more constant (117; the proof auxiliary
`XD_sound._proof_1_6`), and the mutation run generates 260 conclusions and Lean rejects all 260.
Gate `PASS (63 declarations, standard axioms only)`, tamper 6/6, 23 of 63 axiom-free: unchanged.

## Pin `94389d9` (2026-12-11, v1.2.4: docstrings only, no statement or proof change)

`db5d6f5` → `94389d9` edits two docstrings after the round-5 review: `Bridge.lean` now calls the bound
the ceiling of `q²/2`, i.e. the floor of `(q²+1)/2` (it said "exact floor"); the `S8_sub_S8mod` docstring
now says the GM-based table is empty exactly on the residues 2, 5 and 8, where `S8_empty` shows `S8` is
empty (it claimed both tables had the same empty set). Line counts are unchanged (728 body lines, 732
with the root import), so every `:NN` anchor is unchanged. Rebuilt and re-run at the pin: `lake build`
1 490 jobs on the build machine (exit 0), `gate.sh` `PASS (63 declarations, standard axioms only)` with
`SWEEP 117 constants, 0 nonstandard`, 23 of 63 axiom-free, tamper 6/6, 260 conclusion mutants rejected
of 260, contradiction probe 0 contradictory / 24 consistent / 39 without hypotheses.
