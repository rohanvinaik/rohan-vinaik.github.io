import Mathlib

/-- Pointwise Gibbs bound: for positive `a`, `b` we have `a - b ≤ a * log (a / b)`. -/
theorem gibbs_term_le {a b : ℝ} (ha : 0 < a) (hb : 0 < b) :
    a - b ≤ a * Real.log (a / b) := by
  have h : Real.log (b / a) ≤ b / a - 1 := Real.log_le_sub_one_of_pos (by positivity)
  have hlog : Real.log (a / b) = -Real.log (b / a) := by
    rw [← Real.log_inv]
    congr 1
    field_simp
  rw [hlog]
  have := mul_le_mul_of_nonneg_left h ha.le
  have hba : a * (b / a - 1) = b - a := by field_simp
  nlinarith [this]

/-- Strict Gibbs bound when `a ≠ b`. -/
theorem gibbs_term_lt {a b : ℝ} (ha : 0 < a) (hb : 0 < b) (hab : a ≠ b) :
    a - b < a * Real.log (a / b) := by
  have hne : b / a ≠ 1 := by
    intro h
    apply hab
    field_simp at h
    linarith
  have h : Real.log (b / a) < b / a - 1 := Real.log_lt_sub_one_of_pos (by positivity) hne
  have hlog : Real.log (a / b) = -Real.log (b / a) := by
    rw [← Real.log_inv]
    congr 1
    field_simp
  rw [hlog]
  have := (mul_lt_mul_of_pos_left h ha)
  have hba : a * (b / a - 1) = b - a := by field_simp
  nlinarith [this]

theorem falsifiability_pivot {M D : Type*} [Fintype M] [Fintype D]
    (p : M → D → ℝ) (pM : M → ℝ) (pD : D → ℝ)
    (hpos : ∀ m d, 0 < p m d) (hnorm : ∑ m, ∑ d, p m d = 1)
    (hpM : ∀ m, pM m = ∑ d, p m d) (hpD : ∀ d, pD d = ∑ m, p m d) :
    (0 < ∑ m, ∑ d, p m d * Real.log (p m d / (pM m * pD d)))
      ↔ (∃ m d, p m d ≠ pM m * pD d) := by
  -- both index types are nonempty
  have hMne : Nonempty M := by
    by_contra h
    rw [not_nonempty_iff] at h
    simp at hnorm
  have hDne : Nonempty D := by
    by_contra h
    rw [not_nonempty_iff] at h
    simp at hnorm
  have hpMpos : ∀ m, 0 < pM m := by
    intro m
    rw [hpM m]
    exact Finset.sum_pos (fun d _ => hpos m d) (Finset.univ_nonempty)
  have hpDpos : ∀ d, 0 < pD d := by
    intro d
    rw [hpD d]
    exact Finset.sum_pos (fun m _ => hpos m d) (Finset.univ_nonempty)
  have hsumM : ∑ m, pM m = 1 := by
    simp only [hpM]; exact hnorm
  have hsumD : ∑ d, pD d = 1 := by
    simp only [hpD]
    rw [Finset.sum_comm]
    exact hnorm
  -- the reference product sums to 1
  have hprod : ∑ m, ∑ d, pM m * pD d = 1 := by
    simp only [← Finset.mul_sum, hsumD, mul_one, hsumM]
  have hle : ∀ m d, p m d - pM m * pD d ≤ p m d * Real.log (p m d / (pM m * pD d)) :=
    fun m d => gibbs_term_le (hpos m d) (mul_pos (hpMpos m) (hpDpos d))
  constructor
  · intro hlt
    by_contra hcon
    push_neg at hcon
    have : ∑ m, ∑ d, p m d * Real.log (p m d / (pM m * pD d)) = 0 := by
      apply Finset.sum_eq_zero
      intro m _
      apply Finset.sum_eq_zero
      intro d _
      rw [hcon m d]
      rw [div_self (ne_of_gt (mul_pos (hpMpos m) (hpDpos d)))]
      simp
    linarith
  · rintro ⟨m₀, d₀, hne⟩
    have hstrict : ∑ m, ∑ d, (p m d - pM m * pD d)
        < ∑ m, ∑ d, p m d * Real.log (p m d / (pM m * pD d)) := by
      apply Finset.sum_lt_sum
      · intro m _
        exact Finset.sum_le_sum (fun d _ => hle m d)
      · refine ⟨m₀, Finset.mem_univ _, ?_⟩
        apply Finset.sum_lt_sum
        · intro d _; exact hle m₀ d
        · exact ⟨d₀, Finset.mem_univ _,
            gibbs_term_lt (hpos m₀ d₀) (mul_pos (hpMpos m₀) (hpDpos d₀)) hne⟩
    have hzero : ∑ m, ∑ d, (p m d - pM m * pD d) = 0 := by
      simp only [Finset.sum_sub_distrib]
      rw [hnorm, hprod]
      ring
    linarith
