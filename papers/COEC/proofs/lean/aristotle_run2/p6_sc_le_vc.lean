import Mathlib

open Real

/-
Original statement is false. Counterexample: σ=1, vc_dim=0, num_mutants=1, δ=1.
h_sigma holds (1 ≤ ⌈log(4)/1⌉ = 2), h_vc holds (0 ≤ Nat.log 2 2 + 1 = 2),
but (1:ℝ) > 0 * log(2) / 1 = 0.
Two issues: (1) h_vc gave an *upper* bound on vc_dim but the RHS needs vc_dim to
be large; (2) the Nat.ceil in h_sigma can overshoot the real-valued RHS.
Corrected version below removes the ceiling (makes h_sigma a real-valued bound)
and flips h_vc to a lower bound.
theorem sc_le_vc_log_delta_original
(σ vc_dim num_mutants : ℕ)
(δ : ℝ) (hδ : 0 < δ) (hδ1 : δ ≤ 1)
(hm : 0 < num_mutants)
(h_sigma : σ ≤ Nat.ceil (Real.log (4 * ↑num_mutants) / δ))
(h_vc : vc_dim ≤ Nat.log 2 (num_mutants + 1) + 1) :
(σ : ℝ) ≤ ↑vc_dim * Real.log ↑(num_mutants + 1) / δ := by
sorry

Key helper: 4 * m ≤ (m + 1)² for all m, so log(4m) ≤ 2·log(m+1).
-/
lemma four_mul_le_sq_add_one (m : ℕ) : 4 * m ≤ (m + 1) ^ 2 := by
  linarith [ sq_nonneg ( m - 1 : ℤ ) ]

/-
Corrected version: h_sigma is a real-valued bound (no ceiling), h_vc gives a
    lower bound on vc_dim.  Proof: log(4m) ≤ 2·log(m+1) ≤ vc_dim·log(m+1),
    then divide by δ.
-/
theorem sc_le_vc_log_delta
    (σ vc_dim num_mutants : ℕ)
    (δ : ℝ) (hδ : 0 < δ) (hδ1 : δ ≤ 1)
    (hm : 0 < num_mutants)
    (h_sigma : (σ : ℝ) ≤ Real.log (4 * ↑num_mutants) / δ)
    (h_vc : 2 ≤ vc_dim) :
    (σ : ℝ) ≤ ↑vc_dim * Real.log ↑(num_mutants + 1) / δ := by
  refine' le_trans h_sigma ( div_le_div_of_nonneg_right _ hδ.le );
  rw [ ← Real.log_rpow, Real.log_le_log_iff ] <;> norm_cast <;> try positivity;
  exact le_trans ( by nlinarith ) ( pow_le_pow_right₀ ( by nlinarith ) h_vc )
