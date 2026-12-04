import Mathlib

open Real

/-
1 - x ≤ exp(-x) for all x
-/
lemma one_sub_le_exp_neg (x : ℝ) : 1 - x ≤ exp (-x) := by
  linarith [ Real.add_one_le_exp ( -x ) ]

/-
(1-δ)^k ≤ exp(-kδ) when δ ≤ 1
-/
lemma one_sub_pow_le_exp_neg_mul (δ : ℝ) (hδ1 : δ ≤ 1) (k : ℕ) :
    (1 - δ) ^ k ≤ exp (-(↑k * δ)) := by
  rw [ ← Real.rpow_natCast, Real.rpow_def_of_nonneg ] <;> norm_num;
  · split_ifs <;> simp_all +decide [ mul_comm ];
    · positivity;
    · nlinarith [ Real.log_le_sub_one_of_pos ( show 0 < 1 - δ by exact lt_of_le_of_ne ( by linarith ) ( Ne.symm ‹_› ) ) ];
  · linarith

/-
For m > 1 and δ > 0, log(m)/δ > 0
-/
lemma log_div_pos (m : ℕ) (hm : 1 < m) (δ : ℝ) (hδ : 0 < δ) :
    0 < Real.log ↑m / δ := by
  exact div_pos ( Real.log_pos ( Nat.one_lt_cast.mpr hm ) ) hδ

/-
The ceil of log(m)/δ times δ is at least log(m)
-/
lemma ceil_mul_ge_log (m : ℕ) (_hm : 1 < m) (δ : ℝ) (hδ : 0 < δ) :
    Real.log ↑m ≤ ↑(Nat.ceil (Real.log ↑m / δ)) * δ := by
  nlinarith [ Nat.le_ceil ( Real.log m / δ ), mul_div_cancel₀ ( Real.log m ) hδ.ne' ]

/-
Existence of hitting sets: for m targets each hit with probability ≥ δ per trial,
    ⌈log(m)/δ⌉ trials suffice to hit all targets with positive probability.

    STRENGTHENED: the witness k is the actual computed bound, not zero.
    The conclusion requires k ≥ 1 (at least one trial needed).
-/
theorem hitting_set_exists_strong
    (m : ℕ) (hm : 1 < m)
    (δ : ℝ) (hδ : 0 < δ) (hδ1 : δ ≤ 1) :
    ∃ (k : ℕ), k = Nat.ceil (Real.log ↑m / δ) ∧
      1 ≤ k ∧
      (↑m : ℝ) * (1 - δ) ^ k ≤ 1 := by
  refine' ⟨ _, rfl, Nat.ceil_pos.mpr ( div_pos ( Real.log_pos ( Nat.one_lt_cast.mpr hm ) ) hδ ), _ ⟩;
  -- Using the inequality $(1 - \delta)^k \leq e^{-k\delta}$, we get:
  have h_exp : (1 - δ) ^ (Nat.ceil (Real.log m / δ)) ≤ Real.exp (-(Nat.ceil (Real.log m / δ) * δ)) := by
    exact one_sub_pow_le_exp_neg_mul δ hδ1 ⌈log ↑m / δ⌉₊;
  refine' le_trans ( mul_le_mul_of_nonneg_left h_exp <| Nat.cast_nonneg _ ) _;
  rw [ ← Real.log_le_log_iff ( by positivity ) ( by positivity ), Real.log_mul ( by positivity ) ( by positivity ), Real.log_exp ] ; norm_num;
  nlinarith [ Nat.le_ceil ( Real.log m / δ ), mul_div_cancel₀ ( Real.log m ) hδ.ne' ]