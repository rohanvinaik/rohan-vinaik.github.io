import Mathlib

open Finset

variable {α : Type*} [DecidableEq α] [Fintype α]

theorem kappa_le_random_sample_size
    (σ : ℕ) (n_random : ℕ)
    (h_kappa_lb : ∀ (T : Finset α), T.card < σ → ¬ ∀ m ∈ (∅ : Finset α), True)
    (h_derandom : ∃ T : Finset α, T.card ≤ n_random) :
    σ ≤ n_random + 1 := by
  grind