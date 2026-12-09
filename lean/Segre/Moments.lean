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
