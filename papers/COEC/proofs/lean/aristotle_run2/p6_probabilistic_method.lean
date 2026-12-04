import Mathlib

open Finset

variable {α : Type*} [DecidableEq α] [Fintype α]

theorem probabilistic_method_finite
    {β : Type*} [Fintype β] [Nonempty β]
    (P : β → Prop) [DecidablePred P]
    (h_pos : 0 < (Finset.univ.filter P).card) :
    ∃ b, P b := by
  obtain ⟨ b, hb ⟩ := Finset.card_pos.mp h_pos; exact ⟨ b, by simpa using hb ⟩ ;