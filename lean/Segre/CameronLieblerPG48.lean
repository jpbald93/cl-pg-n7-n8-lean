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

/-- The GM-based table is a sub-table of the unconditional one, and it is empty exactly on the residues 2, 5 and 8, where `S8_empty` shows `S8` is empty. -/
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
