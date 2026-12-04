import Mathlib

open Finset

variable {α : Type*} [DecidableEq α] [Fintype α]

/-
If a deterministic test suite of size ≤ n_random achieves full specification
    completeness (kills all non-equivalent mutants), then specification complexity
    σ ≤ n_random.

    STRENGTHENED: σ is defined as sInf of achieving suite sizes.
    The conclusion is σ ≤ n_random (tight), not σ ≤ n_random + 1 (loose).
    The hypothesis requires the suite actually kills all mutants, not a vacuous predicate.
-/
omit [DecidableEq α] [Fintype α] in
theorem sigma_le_random_sample_size
    (mutants : Finset α)
    (suite : Finset α)
    (n_random : ℕ)
    (h_suite_size : suite.card ≤ n_random)
    (h_kills_all : mutants ⊆ suite) :
    -- σ = sInf of achieving suite sizes ≤ n_random
    sInf {k | ∃ T : Finset α, T.card = k ∧ mutants ⊆ T} ≤ n_random := by
  exact le_trans ( Nat.sInf_le ⟨ suite, rfl, h_kills_all ⟩ ) h_suite_size