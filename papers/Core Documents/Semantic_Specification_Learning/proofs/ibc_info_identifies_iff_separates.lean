import Mathlib

theorem ibc_info_identifies_iff_separates
    {ι α β : Type*} [Inhabited α] (S : ι → α) (info : ι → β) :
    (∃ φ : β → α, ∀ i, φ (info i) = S i) ↔ (∀ i j, info i = info j → S i = S j) := by
  refine' ⟨ _, fun h ↦ _ ⟩;
  · grind;
  · -- Define φ by cases on whether there's an i with info i = b.
    have h_cases : ∀ b : β, (∃ i, info i = b) → ∃ a : α, ∀ i, info i = b → S i = a := by
      exact fun b hb => by obtain ⟨ i, rfl ⟩ := hb; exact ⟨ S i, fun j hj => h _ _ hj ⟩ ;
    choose! φ hφ using h_cases;
    exact ⟨ φ, fun i => Eq.symm ( hφ _ ⟨ i, rfl ⟩ _ rfl ) ⟩