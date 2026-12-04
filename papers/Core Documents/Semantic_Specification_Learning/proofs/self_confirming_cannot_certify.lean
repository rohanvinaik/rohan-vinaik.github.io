import Mathlib

/-- If every hypothesis `θ` produces the same answer to every query `q`
("self-confirming"), then there exist two distinct hypotheses that are
indistinguishable by any query, so no query certifies between them. -/
theorem self_confirming_cannot_certify {Θ Q Y : Type*} [Nontrivial Θ]
    (ans : Θ → Q → Y) (h_selfconf : ∀ q θ θ', ans θ q = ans θ' q) :
    ∃ θ θ' : Θ, θ ≠ θ' ∧ ∀ q, ans θ q = ans θ' q := by
  obtain ⟨θ, θ', hne⟩ := exists_pair_ne Θ
  exact ⟨θ, θ', hne, fun q => h_selfconf q θ θ'⟩
