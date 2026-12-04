import Mathlib

/-- Two distinct thresholds are separated by some query point, and the width of a
bisection interval shrinks below any positive tolerance. -/
theorem threshold_can_localize :
    (∀ θ θ' : ℝ, θ ≠ θ' → ∃ q : ℝ, ¬ ((q ≤ θ) ↔ (q ≤ θ'))) ∧
    (∀ a b ε : ℝ, 0 < ε → ∃ n : ℕ, (b - a) / 2 ^ n < ε) := by
  constructor
  · intro θ θ' h
    rcases lt_or_gt_of_ne h with hlt | hlt
    · exact ⟨θ', by simp [not_le.2 hlt]⟩
    · exact ⟨θ, by simp [not_le.2 hlt]⟩
  · intro a b ε hε
    obtain ⟨n, hn⟩ := pow_unbounded_of_one_lt (max (b - a) 0 / ε) (by norm_num : (1:ℝ) < 2)
    refine ⟨n, ?_⟩
    have h2 : (0:ℝ) < 2 ^ n := by positivity
    rw [div_lt_iff₀ h2]
    rw [div_lt_iff₀ hε] at hn
    calc b - a ≤ max (b - a) 0 := le_max_left _ _
      _ < 2 ^ n * ε := hn
      _ = ε * 2 ^ n := by ring
