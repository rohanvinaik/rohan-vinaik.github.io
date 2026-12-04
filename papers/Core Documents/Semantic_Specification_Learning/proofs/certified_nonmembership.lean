import Mathlib
theorem certified_nonmembership
    {ι α : Type*} [Nonempty α] (dom : ι → Prop) :
    ∃ G : ι → Option α, ∀ i, (G i = none ↔ ¬ dom i) := by
  classical
  obtain ⟨a⟩ := (inferInstance : Nonempty α)
  refine ⟨fun i => if dom i then some a else none, fun i => ?_⟩
  by_cases h : dom i <;> simp [h]
