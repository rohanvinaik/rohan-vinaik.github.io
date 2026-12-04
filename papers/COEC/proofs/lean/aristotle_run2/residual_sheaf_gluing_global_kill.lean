import Mathlib

open Finset

variable {α : Type*} [DecidableEq α]

theorem sheaf_gluing_global_kill
    {n : ℕ}
    (localMutants : Fin n → Finset α)
    (localSuite : Fin n → Finset α)
    (hLocalSC : ∀ i, localMutants i ⊆ localSuite i)
    (globalMutants : Finset α)
    (hCover : globalMutants ⊆ Finset.univ.biUnion localMutants) :
    globalMutants ⊆ Finset.univ.biUnion localSuite := by
  exact hCover.trans ( Finset.biUnion_mono fun _ _ => hLocalSC _ )