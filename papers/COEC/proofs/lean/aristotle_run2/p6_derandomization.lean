import Mathlib

open Finset

variable {α : Type*} [DecidableEq α] [Fintype α]

theorem derandomization_test_suite
    {n : ℕ}
    (mutants : Finset α)
    (kills : α → Finset α → Prop)
    (δ : ℝ) (hδ : 0 < δ)
    (h_mono : ∀ m, ∀ S T : Finset α, S ⊆ T → kills m S → kills m T)
    (h_kill_prob : ∀ m ∈ mutants, ∃ S : Finset α, S.card ≤ n ∧ kills m S) :
    ∃ S : Finset α, S.card ≤ n * mutants.card ∧ ∀ m ∈ mutants, kills m S := by
  choose! S hS₁ hS₂ using h_kill_prob;
  refine' ⟨ Finset.biUnion mutants S, _, _ ⟩;
  · exact le_trans ( Finset.card_biUnion_le ) ( by simpa [ mul_comm ] using Finset.sum_le_sum hS₁ );
  · exact fun m hm => h_mono m _ _ ( Finset.subset_biUnion_of_mem _ hm ) ( hS₂ m hm )