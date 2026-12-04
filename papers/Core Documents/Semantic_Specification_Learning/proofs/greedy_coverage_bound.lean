import Mathlib

open Real

theorem greedy_coverage_bound
    (k : ℕ) (hk : 0 < k) (opt : ℝ) (hopt : 0 ≤ opt)
    (gap : ℕ → ℝ)
    (hgap0 : gap 0 ≤ opt)
    (hgap_nonneg : ∀ i, 0 ≤ gap i)
    (hcontract : ∀ i, gap (i + 1) ≤ (1 - 1 / (k : ℝ)) * gap i) :
    opt - gap k ≥ (1 - Real.exp (-1)) * opt := by
  -- By induction on $i$, we show that $gap i \leq (1 - 1 / (k : ℝ))^i * gap 0$.
  have h_ind : ∀ i ≤ k, gap i ≤ (1 - 1 / (k : ℝ))^i * gap 0 := by
    intro i hi; induction' i with i ih <;> simp_all +decide [ pow_succ', mul_assoc ] ;
    exact le_trans ( hcontract i ) ( mul_le_mul_of_nonneg_left ( ih hi.le ) ( sub_nonneg.2 <| inv_le_one_of_one_le₀ <| mod_cast hk ) );
  -- From the induction step, we have $gap k \leq (1 - 1 / (k : ℝ))^k * gap 0$.
  have h_gap_k : gap k ≤ (1 - 1 / (k : ℝ))^k * opt := by
    exact le_trans ( h_ind k le_rfl ) ( mul_le_mul_of_nonneg_left hgap0 ( pow_nonneg ( sub_nonneg.2 <| div_le_self zero_le_one <| mod_cast hk ) _ ) );
  -- We'll use that $(1 - 1/k)^k \leq \exp(-1)$ for $k \geq 1$.
  have h_exp : (1 - 1 / (k : ℝ))^k ≤ Real.exp (-1) := by
    convert Real.one_sub_div_pow_le_exp_neg _ using 1 ; aesop;
  nlinarith [ hgap_nonneg k ]