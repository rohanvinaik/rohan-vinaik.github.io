import Mathlib

open Finset

variable {α : Type*} [DecidableEq α]

theorem global_suite_card_bound
    {n : ℕ}
    (localSuite : Fin n → Finset α) :
    (Finset.univ.biUnion localSuite).card ≤ Finset.univ.sum (fun i => (localSuite i).card) := by
  exact Finset.card_biUnion_le

theorem kappa_additive_bound
    {n : ℕ}
    (localSuite : Fin n → Finset α)
    (κLocal : Fin n → ℕ)
    (hBound : ∀ i, (localSuite i).card ≤ κLocal i) :
    (Finset.univ.biUnion localSuite).card ≤ Finset.univ.sum κLocal := by
  exact le_trans ( Finset.card_biUnion_le ) ( Finset.sum_le_sum fun i _ => hBound i )