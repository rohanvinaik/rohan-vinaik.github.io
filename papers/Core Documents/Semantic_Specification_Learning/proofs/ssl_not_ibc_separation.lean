import Mathlib
theorem ssl_not_ibc_separation
    {ι α β : Type*} [Inhabited α] (S : ι → α) (info : ι → β)
    (hns : ∃ i j, info i = info j ∧ S i ≠ S j) :
    (¬ ∃ φ : β → α, ∀ i, φ (info i) = S i)
    ∧ (∃ G : β → Option α,
        (∀ i a, G (info i) = some a → a = S i)
        ∧ (∀ i, (∀ j, info j = info i → S j = S i) → G (info i) = some (S i))) := by
  classical
  refine ⟨?_, ?_⟩
  · rintro ⟨φ, hφ⟩
    obtain ⟨i, j, hij, hSij⟩ := hns
    apply hSij
    rw [← hφ i, ← hφ j, hij]
  · refine ⟨fun b => if h : ∃ a, ∀ k, info k = b → S k = a then some (Classical.choose h) else none, ?_, ?_⟩
    · intro i a ha
      simp only at ha
      by_cases h : ∃ a', ∀ k, info k = info i → S k = a'
      · rw [dif_pos h] at ha
        have hc := Classical.choose_spec h i rfl
        rw [Option.some_inj] at ha
        rw [← ha, hc]
      · rw [dif_neg h] at ha
        exact absurd ha (by simp)
    · intro i hi
      simp only
      have h : ∃ a', ∀ k, info k = info i → S k = a' := ⟨S i, fun k hk => hi k hk⟩
      rw [dif_pos h]
      have hc := Classical.choose_spec h i rfl
      rw [hc]
