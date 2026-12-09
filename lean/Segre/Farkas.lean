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
