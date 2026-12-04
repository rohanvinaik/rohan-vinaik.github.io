import Mathlib

open Real

theorem union_bound_hitting
    (m : ℕ) (hm : 0 < m)
    (δ : ℝ) (hδ : 0 < δ) (hδ1 : δ ≤ 1)
    (k : ℕ)
    (hk : Real.log ↑m / δ ≤ ↑k) :
    (↑m : ℝ) * (1 - δ) ^ k ≤ 1 := by
  -- Use `Real.add_one_le_exp` to get 1 - δ ≤ exp(-δ), hence (1-δ)^k ≤ exp(-δ)^k = exp(-kδ).
  have h_exp : 1 - δ ≤ Real.exp (-δ) := by
    linarith [ Real.add_one_le_exp ( -δ ) ]
  have h_pow_exp : (1 - δ)^k ≤ Real.exp (-k * δ) := by
    exact le_trans ( pow_le_pow_left₀ ( by linarith ) h_exp _ ) ( by rw [ ← Real.exp_nat_mul ] ; ring_nf; norm_num );
  refine le_trans ( mul_le_mul_of_nonneg_left h_pow_exp <| Nat.cast_nonneg _ ) ?_;
  rw [ ← Real.log_le_log_iff ( by positivity ) ( by positivity ), Real.log_mul ( by positivity ) ( by positivity ), Real.log_exp ];
  rw [ div_le_iff₀ ] at hk <;> norm_num at * <;> linarith