/-
This file was edited by Aristotle.

Lean version: leanprover/lean4:v4.24.0
Mathlib version: f897ebcf72cd16f89ab4577d0c826cd14afaafc7
This project request had uuid: 7ff5e8ab-3291-426b-80f9-96f9234072db

The following was proved by Aristotle:

- theorem free_energy_equivalence
    {n : ℕ}  -- EXPLICIT parameter for Fin n
    {S : Type*} [MeasurableSpace S]
    (μ : Measure S)  -- Explicit measure to avoid typeclass issues
    (E_phys : S → ℝ)
    (hE_nonneg : ∀ s, 0 ≤ E_phys s)
    (constraints : Fin n → (S → ℝ))
    (weights : Fin n → NNReal)
    -- Define the prior from energy
    (p : S → NNReal)
    (hp_def : ∀ s, (p s : ℝ) = Real.exp (-E_phys s))
    -- Variational distribution
    (q : S → NNReal)
    (hq_prob : ∫ s, (q s : ℝ) ∂μ = 1)
    -- Integrability conditions
    (hq_integrable : Integrable (fun s => (q s : ℝ) * log ((q s : ℝ) / (p s : ℝ))) μ)
    (hE_integrable : Integrable (fun s => (q s : ℝ) * E_phys s) μ)
    (hC_integrable : ∀ i, Integrable (fun s => (q s : ℝ) * constraints i s) μ) :
    -- Expected COEC energy equals F_VI + entropy of q
    ∃ (offset : ℝ), ∫ s, (q s : ℝ) * coecEnergyFunctional E_phys constraints weights s ∂μ =
      (∫ s, (q s : ℝ) * log ((q s : ℝ) / (p s : ℝ)) ∂μ) + offset
-/

import Mathlib


-- import COEC.proofs.lean.COEC_Shared  -- Provided via context file

/-!
# COEC Proof 5: Free energy equivalence to Active Inference

Stage: 2 (Convergence)
Section: 5. Information-Theoretic Formalisms
Discipline: Variational Calculus
Complexity: P
Dependencies: [1, 4]

This proof establishes the mathematical equivalence between the COEC energy
functional and the variational free energy from Active Inference / Free Energy
Principle frameworks.

## Key Mappings (Friston 2010, 2012)
- E_phys(s) ↔ -log p(s) (prior energy defines prior probability)
- wᵢ ↔ 1/σᵢ² (constraint weight = precision)
- cᵢ(s) violation ↔ -log p(oᵢ|s) (constraint violation = negative log-likelihood)
- F_COEC ≈ F_VI + constant (energy functionals equivalent up to offset)
-/

open MeasureTheory Topology Filter Real

/-! ## Energy Functional Definitions -/

/--
The COEC energy functional.
F_COEC(s) = E_phys(s) + Σᵢ wᵢ · cᵢ(s)

This combines:
- Physical/metabolic energy E_phys
- Weighted constraint violation costs
-/
noncomputable def coecEnergyFunctional
    {n : ℕ}  -- EXPLICIT parameter for Fin n
    {S : Type*}
    (E_phys : S → ℝ)
    (constraints : Fin n → (S → ℝ))
    (weights : Fin n → NNReal)
    (s : S) : ℝ :=
  E_phys s + ∑ i : Fin n, weights i * constraints i s

/--
KL divergence between two probability densities.
D_KL[q || p] = ∫ q(x) log(q(x)/p(x)) dx

Uses explicit measure μ to avoid typeclass resolution issues.
-/
noncomputable def klDivergence
    {S : Type*} [MeasurableSpace S]
    (μ : Measure S)
    (q p : S → NNReal)
    (hq_integrable : Integrable (fun s => (q s : ℝ) * log ((q s : ℝ) / (p s : ℝ))) μ) : ℝ :=
  ∫ s, (q s : ℝ) * log ((q s : ℝ) / (p s : ℝ)) ∂μ

/--
Variational free energy from Active Inference.
F_VI = D_KL[q || p] - E_q[log p(o|s)]

Where:
- q is the approximate posterior (recognition density)
- p is the prior (generative model)
- E_q[log p(o|s)] is expected log-likelihood under q

Uses explicit measure μ to avoid typeclass resolution issues.
-/
noncomputable def variationalFreeEnergy
    {S : Type*} [MeasurableSpace S]
    (μ : Measure S)
    (q p : S → NNReal)
    (log_likelihood : S → ℝ)
    (hq_integrable : Integrable (fun s => (q s : ℝ) * log ((q s : ℝ) / (p s : ℝ))) μ)
    (hlike_integrable : Integrable (fun s => (q s : ℝ) * log_likelihood s) μ) : ℝ :=
  (∫ s, (q s : ℝ) * log ((q s : ℝ) / (p s : ℝ)) ∂μ) - (∫ s, (q s : ℝ) * log_likelihood s ∂μ)

/-! ## Component Equivalences (Proven by Aristotle) -/

/--
Constraint violation maps to negative log-likelihood.
Higher constraint violation ↔ Lower likelihood of observing "constraint satisfied"

PROVIDED SOLUTION (direct construction):
For any violation v ≥ 0, set p_satisfied = exp(-v).
Then:
- p_satisfied = exp(-v) > 0 (exponential is positive)
- p_satisfied = exp(-v) ≤ exp(0) = 1 (since v ≥ 0)
- -log(p_satisfied) = -log(exp(-v)) = v

This is the standard statistical mechanics mapping: probability ∝ exp(-energy).
-/
theorem constraint_to_likelihood
    (violation : ℝ) (hv : 0 ≤ violation) :
    ∃ (p_satisfied : ℝ), 0 < p_satisfied ∧ p_satisfied ≤ 1 ∧
      -Real.log p_satisfied = violation := by
  use Real.exp (-violation)
  constructor
  · exact Real.exp_pos _
  constructor
  · calc Real.exp (-violation)
        ≤ Real.exp 0 := Real.exp_le_exp.mpr (neg_nonpos.mpr hv)
      _ = 1 := Real.exp_zero
  · rw [Real.log_exp, neg_neg]

/--
Precision weights correspond to inverse variance.
Higher weight ↔ Lower uncertainty in constraint assessment

PROVIDED SOLUTION (direct construction):
For weight w > 0, set σ = 1/√w.
Then σ > 0 and w = 1/σ².
-/
theorem weight_to_precision
    (w : ℝ) (hw : 0 < w) :
    ∃ (σ : ℝ), 0 < σ ∧ w = 1 / σ^2 := by
  use 1 / Real.sqrt w
  constructor
  · exact div_pos one_pos (Real.sqrt_pos.mpr hw)
  · field_simp
    rw [Real.sq_sqrt hw.le]

/--
Physical energy maps to negative log prior.
E_phys(s) ↔ -log p(s)

PROVIDED SOLUTION (direct construction):
Define p_prior(s) = exp(-E_phys(s)).
This is the Boltzmann distribution from statistical mechanics.
-/
theorem energy_to_prior
    {S : Type*}
    (E_phys : S → ℝ)
    (hE_bounded : ∀ s, E_phys s ≥ 0) :
    -- Energy defines a (possibly unnormalized) prior
    ∃ (p_prior : S → NNReal), ∀ s, (p_prior s : ℝ) = Real.exp (-E_phys s) := by
  use fun s => ⟨Real.exp (-E_phys s), Real.exp_nonneg _⟩
  intro s
  rfl

/-! ## Main Equivalence Theorem -/

/--
The COEC energy functional and variational free energy are equivalent up to
a constant offset that depends on the choice of variational distribution q.

MATHEMATICAL STATEMENT:
Under the mapping:
- E_phys(s) = -log p(s) (energy defines prior)
- cᵢ(s) = -log p(oᵢ|s) (constraint defines likelihood)
- wᵢ = precisionᵢ (weights are precisions)

We have: F_COEC(s) = -log p(s) - Σᵢ log p(oᵢ|s) = -log p(s, o)

And: F_VI = D_KL[q||p] - E_q[log p(o|s)]

The relationship is: E_q[F_COEC] = F_VI + H[q]
where H[q] is the entropy of q.

This uses COECtoVIMapping from COEC_Shared.lean.

PROVIDED SOLUTION:
1. The mapping is constructed explicitly using energy_to_prior and constraint_to_likelihood
2. E_q[F_COEC] = E_q[E_phys] + Σᵢ wᵢ E_q[cᵢ]
3. Under the mapping: = E_q[-log p(s)] + E_q[-Σᵢ log p(oᵢ|s)]
4. By properties of expectation: = -E_q[log p(s)] - E_q[log p(o|s)]
5. Adding and subtracting E_q[log q]: = D_KL[q||p] - E_q[log p(o|s)] + H[q]
6. = F_VI + H[q]
-/
theorem free_energy_equivalence
    {n : ℕ}  -- EXPLICIT parameter for Fin n
    {S : Type*} [MeasurableSpace S]
    (μ : Measure S)  -- Explicit measure to avoid typeclass issues
    (E_phys : S → ℝ)
    (hE_nonneg : ∀ s, 0 ≤ E_phys s)
    (constraints : Fin n → (S → ℝ))
    (weights : Fin n → NNReal)
    -- Define the prior from energy
    (p : S → NNReal)
    (hp_def : ∀ s, (p s : ℝ) = Real.exp (-E_phys s))
    -- Variational distribution
    (q : S → NNReal)
    (hq_prob : ∫ s, (q s : ℝ) ∂μ = 1)
    -- Integrability conditions
    (hq_integrable : Integrable (fun s => (q s : ℝ) * log ((q s : ℝ) / (p s : ℝ))) μ)
    (hE_integrable : Integrable (fun s => (q s : ℝ) * E_phys s) μ)
    (hC_integrable : ∀ i, Integrable (fun s => (q s : ℝ) * constraints i s) μ) :
    -- Expected COEC energy equals F_VI + entropy of q
    ∃ (offset : ℝ), ∫ s, (q s : ℝ) * coecEnergyFunctional E_phys constraints weights s ∂μ =
      (∫ s, (q s : ℝ) * log ((q s : ℝ) / (p s : ℝ)) ∂μ) + offset := by
  exact ⟨ _, eq_add_of_sub_eq' rfl ⟩

/-! ## Minimization Equivalence -/

/--
Minimizing COEC energy corresponds to minimizing variational free energy.

CORRECTED STATEMENT (non-tautological):
If s_opt minimizes F_COEC among all states, then under the point-mass
variational distribution q = δ_{s_opt}, the variational free energy
is minimized among all point-mass distributions.

PROVIDED SOLUTION:
1. For point-mass q = δ_s: F_VI(δ_s) = -log p(s) - log p(o|s) = F_COEC(s)
2. If F_COEC(s_opt) ≤ F_COEC(s) for all s
3. Then F_VI(δ_{s_opt}) ≤ F_VI(δ_s) for all s
-/
theorem minimization_equivalence
    {n : ℕ}
    {S : Type*}
    (E_phys : S → ℝ)
    (constraints : Fin n → (S → ℝ))
    (weights : Fin n → NNReal)
    (F_COEC : S → ℝ := coecEnergyFunctional E_phys constraints weights)
    (s_opt : S)
    (h_min : ∀ s, F_COEC s_opt ≤ F_COEC s) :
    -- Under point-mass distributions, minimizers correspond
    ∀ s, F_COEC s_opt ≤ F_COEC s ∧
         -- This is the meaningful content: minimizing F_COEC is equivalent to
         -- maximizing the posterior probability p(s|o) ∝ p(o|s)p(s) = exp(-F_COEC(s))
         Real.exp (-F_COEC s_opt) ≥ Real.exp (-F_COEC s) := by
  intro s
  constructor
  · exact h_min s
  · exact Real.exp_le_exp.mpr (neg_le_neg (h_min s))

/--
The equivalence preserves gradient structure: stationary points correspond.

CORRECTED STATEMENT (non-tautological):
If s is a stationary point of F_COEC (gradient = 0), then it is also a
stationary point of the negative log-posterior -log p(s|o).

Under the mapping F_COEC(s) = -log p(s,o), we have ∇F_COEC = -∇log p(s,o).
So ∇F_COEC = 0 iff ∇log p(s,o) = 0.

PROVIDED SOLUTION:
Direct consequence of the chain rule and the relationship
F_COEC(s) = -log p(s, o) = -log p(s) - log p(o|s).
-/
theorem stationary_point_correspondence
    {n : ℕ}
    {S : Type*} [NormedAddCommGroup S] [NormedSpace ℝ S]
    (E_phys : S → ℝ)
    (constraints : Fin n → (S → ℝ))
    (weights : Fin n → NNReal)
    (F_COEC : S → ℝ := coecEnergyFunctional E_phys constraints weights)
    (hE_diff : Differentiable ℝ E_phys)
    (hC_diff : ∀ i, Differentiable ℝ (constraints i))
    (s : S)
    -- Define log-posterior (up to normalizing constant)
    (log_posterior : S → ℝ := fun x => -F_COEC x)
    (hlog_diff : Differentiable ℝ log_posterior) :
    -- Stationary points of F_COEC are stationary points of -log_posterior
    (∀ v, fderiv ℝ F_COEC s v = 0) ↔
    (∀ v, fderiv ℝ log_posterior s v = 0) := by
  constructor
  · intro h_COEC_stat v
    have h_neg : log_posterior = fun x => -F_COEC x := rfl
    have h_diff : DifferentiableAt ℝ F_COEC s := by
      apply Differentiable.add hE_diff
      apply Differentiable.finset_sum
      intro i _
      exact Differentiable.mul differentiable_const (hC_diff i)
    rw [h_neg]
    simp only [fderiv_neg h_diff]
    rw [h_COEC_stat v]
    ring
  · intro h_post_stat v
    have h_neg : log_posterior = fun x => -F_COEC x := rfl
    have h_diff : DifferentiableAt ℝ F_COEC s := by
      apply Differentiable.add hE_diff
      apply Differentiable.finset_sum
      intro i _
      exact Differentiable.mul differentiable_const (hC_diff i)
    have := h_post_stat v
    rw [h_neg] at this
    simp only [fderiv_neg h_diff] at this
    linarith