import Mathlib

/-!
# Fisher Bridge — spectral teaching-dimension lemmas

Formal support for `Semantic_Specification_Learning/03_FISHER_BRIDGE_PROOFS.md`. The linear-Gaussian
concept class has Fisher information `I = AᵀA/σ²`, a symmetric PSD matrix with eigenvalues `λ i`. The
surviving semantic freedom at precision `τ` is the number of eigendirections below the resolution floor
`1/τ²`. Modeled abstractly (spectrum as an eigenvalue vector) in the COEC B08 style; these are the
mathlib-tractable core lemmas (Wayfinder-first, Aristotle on the remainder).
-/

open Finset

/-- Surviving semantic freedom: the number of eigendirections below the resolution floor `t = 1/τ²`. -/
def survivingDOF {D : ℕ} (lam : Fin D → ℝ) (t : ℝ) : ℕ :=
  (Finset.univ.filter (fun i => lam i < t)).card

/--
**Lemma B (monotone collapse).** A special-case probe is a rank-1 PSD Fisher update, so by Weyl's
inequality every eigenvalue is non-decreasing: `lam i ≤ lam' i`. Then the surviving semantic freedom
cannot increase — the version space only shrinks under evidence.
-/
theorem survivingDOF_antitone {D : ℕ} (lam lam' : Fin D → ℝ) (t : ℝ)
    (h : ∀ i, lam i ≤ lam' i) :
    survivingDOF lam' t ≤ survivingDOF lam t := by
  apply Finset.card_le_card
  intro i hi
  simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hi ⊢
  exact lt_of_le_of_lt (h i) hi

/--
**Theorem 2 core (two readings of one eigenvalue).** Along eigendirection `i`, the continuous surprise
between unit-separated hypotheses is `½ · lam i`, and the direction is τ-resolved iff `1/τ² ≤ lam i`.
Both the discrete resolution test and the continuous surprise-separation are the *same* threshold on the
single eigenvalue `lam i` — the discrete and continuous layers are two readings of one Fisher spectrum.
-/
theorem resolve_iff_surprise {D : ℕ} (lam : Fin D → ℝ) (i : Fin D) (τ : ℝ) (hτ : 0 < τ) :
    (1 / τ ^ 2 ≤ lam i) ↔ (1 / (2 * τ ^ 2) ≤ (1 / 2) * lam i) := by
  have hτ2 : (0 : ℝ) < τ ^ 2 := by positivity
  rw [div_le_iff₀ hτ2, div_le_iff₀ (by positivity : (0:ℝ) < 2 * τ ^ 2)]
  constructor <;> intro hle <;> nlinarith [hle]
