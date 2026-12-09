# LAYER 13 — blind re-formalisation and statement comparison

The blind text (`reviews/blind_statements.md`) is the paper with its Lean names, blocks and the
formalisation/verification sections removed; a model that had not seen the Lean tree (`gpt-6.1-sol`)
wrote the proposition behind each named result. The comparison below is against the declarations at the
pin.

| # | blind statement | declaration | verdict |
|---|---|---|---|
| 1 | residue lemma as a geometric theorem: there is r with (q+1) ∣ (m(π)−r) for every plane and C+qr/(q+1) ∈ ℤ | `residue_lemma` | **NARROWER in the tree**: the declaration proves the integrality step (two integral sums force m ≡ m′), not the geometric existence of r. Disclosed in §2 and §9. |
| 2 | index lemma: ∃ k with q(q+1)c_P = (q+1)k−r and n = k+j ∈ [0,q+1] | `point_lemma` | **NARROWER in the tree**: the algebra from n = qc + (q+1)j+r/(q+1); k := n−j and the range are not in the type. Disclosed. |
| 3 | sieve: θ₂Σw² = qD((q+1)θ₃−D) and θ₂ ∣ D(q+1−D), from a class | `second_moment_scaled`, `theta2_dvd`, `sieve7`, `sieve8` | **AGREES** in the arithmetic; the tree takes the scaled identity as hypothesis (blind derives it from the class). Disclosed as a hypothesis in §3.2. |
| 4 | global moments: Σ_T x² = q³S₂+θ₂C²; Σ_π c² = θ₂(q²S₂+C²) | `global_solid_second`, `global_plane_second` | **AGREES** (with ρ = (q²+1)θ₂, (ρ−θ₂) = q²θ₂) |
| 5 | in-solid: Σ_{π⊂T} c(π) = (q+1)x and Σ c(π)² = x² + qS₂ | `insolid_plane_second` | **BLIND TEXT WRONG, paper right**: a point of a solid lies in θ₂ = q²+q+1 planes, not q+1, and the second moment is q²S₂+(q+1)x². The kernel proves the paper's form. Recorded as a blind error, not a paper error. |
| 6 | u + w = x + (q+1)s for incident P, π | `pg3_incident_degree` | **AGREES** in the algebraic core (the blind statement also carries the geometry) |
| 7 | the eight rows as one quantified geometric statement with histograms | `triv_*` (8 theorems) | **NARROWER in the tree**: the declarations check each row's distributions against the seven in-solid identities, not that a class of that geometric type exists. Disclosed in §2 and §9. |
| 8 | Farkas: two-sided certificate refutes the system | `farkas_bounds_sound` | **AGREES**, with the tree's rationals where the blind text uses ℝ |

Summary: 4 agree, 3 narrower with the narrowing disclosed, 1 blind error; no case where the tree proves
less than the paper attributes to it without the paper saying so.
