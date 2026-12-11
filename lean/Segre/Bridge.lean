/-
Layer-10 bridge module for "Cameron--Liebler line classes of PG(n,7) and PG(n,8), n ≥ 4".

The executable tables of the paper (`R`, `S8b`, `S7mod`, `XD`) are lists computed by `decide`.
These lemmas connect them to the mathematical objects they stand for: membership in the residue
list `R q x`, and the soundness of the admissible-parameter tables (every parameter listed is
either a trivial type of the given residue or is allowed by the Gavrilyuk--Metsch congruence).
-/
import Segre.CameronLieblerPG48

namespace CLPG48

/-- Membership in the executable residue list is the predicate `allowed`: `R q x` is exactly the
range `0, …, q` filtered by it (the paper's `R_q(x) ⊆ ℤ/(q+1)`). -/
theorem mem_R_iff (q x n : ℕ) (hn : n < q + 1) :
    n ∈ R q x ↔ allowed q x n = true := by
  simp [R, hn]

/-- Every residue in `R q x` is `< q + 1`, i.e. the list really is a subset of `ℤ/(q+1)`. -/
theorem mem_R_lt (q x n : ℕ) (h : n ∈ R q x) : n < q + 1 := by
  simpa [R] using (List.mem_filter.mp h).1

/-- Soundness of the `q = 8` table with `x = 13` admitted: every parameter listed for residue `r`
is either one of the trivial types of that residue or satisfies the modular equality for `r`. -/
theorem S8b_sound (r x : ℕ) (hx : x ∈ S8b r) :
    x ∈ trivial8 r ∨ r ∈ R 8 x := by
  simp only [S8b, List.mem_append, List.mem_filter] at hx
  rcases hx with ⟨-, h2⟩ | h3
  · exact Or.inr (List.contains_iff_mem.mp h2)
  · exact Or.inl h3

/-- The same for the `q = 7` table (Metsch and the modular equality only). -/
theorem S7mod_sound (r x : ℕ) (hx : x ∈ S7mod r) :
    x ∈ trivial7 r ∨ r ∈ R 7 x := by
  simp only [S7mod, List.mem_append, List.mem_filter] at hx
  rcases hx with ⟨-, h2⟩ | h3
  · exact Or.inr (List.contains_iff_mem.mp h2)
  · exact Or.inl h3

/-- The parameters of Table 4's second column are the ones the modular equality allows: `x ∈ XD q` implies
`q < x`, `x ≤ (q²+1)/2` with that bound the ceiling of `q²/2`, i.e. the floor of `(q²+1)/2` (`2 * ((q²+1)/2) = q² + (q² - 2*(q²/2))`),
and `R q x` non-empty. -/
theorem XD_sound (q x : ℕ) (hx : x ∈ XD q) :
    2 * ((q * q + 1) / 2) = q * q + (q * q - 2 * (q * q / 2)) ∧
      q < x ∧ x ≤ (q * q + 1) / 2 ∧ R q x ≠ [] := by
  simp only [XD, List.mem_filter, List.mem_range] at hx
  obtain ⟨hlt, hbody⟩ := hx
  have hq : q < x := by
    have := hbody
    simp only [Bool.and_eq_true, decide_eq_true_eq] at this
    exact this.1
  have hne : R q x ≠ [] := by
    have h2 := hbody
    simp only [Bool.and_eq_true, Bool.not_eq_true'] at h2
    have h3 : (R q x).isEmpty = false := h2.2
    simpa [List.isEmpty_eq_false_iff] using h3
  have hfloor : 2 * ((q * q + 1) / 2) = q * q + (q * q - 2 * (q * q / 2)) := by omega
  have hbound : x ≤ (q * q + 1) / 2 := by omega
  exact ⟨hfloor, hq, hbound, hne⟩

end CLPG48
