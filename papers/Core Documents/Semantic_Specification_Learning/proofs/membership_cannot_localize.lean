import Mathlib

/-- Membership in a finite set `Q` cannot distinguish two suitably chosen parameters:
there are always two distinct `θ ≠ θ'` (both outside `Q`) such that no element of `Q`
can tell them apart via equality. -/
theorem membership_cannot_localize {Θ : Type*} [Infinite Θ] (Q : Finset Θ) :
    ∃ θ θ' : Θ, θ ≠ θ' ∧ ∀ x ∈ Q, ((x = θ) ↔ (x = θ')) := by
  have hinf : ((Q : Set Θ)ᶜ).Infinite := Set.Finite.infinite_compl Q.finite_toSet
  obtain ⟨θ, hθ⟩ := hinf.nonempty
  obtain ⟨θ', hθ'⟩ := (hinf.diff (Set.finite_singleton θ)).nonempty
  refine ⟨θ, θ', ?_, ?_⟩
  · rintro rfl
    exact hθ'.2 rfl
  · intro x hx
    simp only [Set.mem_compl_iff, Finset.mem_coe] at hθ
    have h1 : x ≠ θ := fun h => hθ (h ▸ hx)
    have h2 : x ≠ θ' := fun h => hθ'.1 (h ▸ hx)
    simp [h1, h2]
