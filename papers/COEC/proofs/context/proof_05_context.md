# Context for Proof 05: Free Energy Equivalence to Active Inference

## Aristotle Run Status (2026-01-10)
- **`constraint_to_likelihood`**: ✓ PROVEN by Aristotle
- **`weight_to_precision`**: ✓ PROVEN by Aristotle
- **`energy_to_prior`**: ✓ PROVEN by Aristotle
- **`free_energy_equivalence`**: ⚠️ Needs meaningful formulation
- **`minimization_equivalence`**: ⚠️ Originally tautological - REVISED
- **`stationary_point_correspondence`**: ⚠️ Originally tautological - REVISED

## CRITICAL: Previous Tautology Issues

The original theorems `minimization_equivalence` and `stationary_point_correspondence`
were tautological (conclusion = hypothesis). They have been revised in the Lean file
to express meaningful mathematical claims about the relationship between COEC and
variational free energy.

## Overview

This proof establishes equivalence between COEC energy functional and variational free energy.
There are 6 theorems:
1. `constraint_to_likelihood` - exp(-violation) gives probability in (0,1] ✓
2. `weight_to_precision` - Weight w = 1/σ² relationship ✓
3. `energy_to_prior` - exp(-E) gives prior distribution ✓
4. `free_energy_equivalence` - F_COEC ≃ F_VI under mapping
5. `minimization_equivalence` - Minimizers correspond (REVISED)
6. `stationary_point_correspondence` - Stationary points match (REVISED)

---

## Theorem 1: constraint_to_likelihood

### Statement
```lean
theorem constraint_to_likelihood
    {n : ℕ} {S : Type*}
    (constraints : Fin n → (S → ℝ))
    (thresholds : Fin n → ℝ)
    (i : Fin n) (s : S)
    (violation : ℝ := max 0 (thresholds i - constraints i s)) :
    ∃ (p_satisfied : ℝ), p_satisfied = exp (-violation) ∧
      0 < p_satisfied ∧ p_satisfied ≤ 1
```

### Proof Strategy

Show exp(-violation) ∈ (0, 1] when violation ≥ 0.

```lean
theorem constraint_to_likelihood ... := by
  use Real.exp (-violation)
  refine ⟨rfl, ?_, ?_⟩

  -- 0 < exp(-violation)
  · exact Real.exp_pos _

  -- exp(-violation) ≤ 1 when violation ≥ 0
  · have h_viol_nonneg : 0 ≤ violation := le_max_left 0 _
    have h_neg_nonpos : -violation ≤ 0 := neg_nonpos.mpr h_viol_nonneg
    calc Real.exp (-violation)
        ≤ Real.exp 0 := Real.exp_le_exp.mpr h_neg_nonpos
      _ = 1 := Real.exp_zero
```

### Key Mathlib Lemmas

```lean
Real.exp_pos : 0 < Real.exp x
Real.exp_zero : Real.exp 0 = 1
Real.exp_le_exp : Real.exp x ≤ Real.exp y ↔ x ≤ y
neg_nonpos : -x ≤ 0 ↔ 0 ≤ x
le_max_left : a ≤ max a b
```

### Difficulty Assessment
EASY - Direct application of exponential properties.

---

## Theorem 2: weight_to_precision

### Statement
```lean
theorem weight_to_precision
    {n : ℕ}
    (weights : Fin n → NNReal)
    (i : Fin n)
    (hw_pos : 0 < weights i) :
    ∃ (σ : ℝ), σ > 0 ∧ (weights i : ℝ) = 1 / σ^2
```

### Proof Strategy

Choose σ = 1/√w and verify.

```lean
theorem weight_to_precision ... := by
  let w := (weights i : ℝ)
  have hw_pos_real : 0 < w := NNReal.coe_pos.mpr hw_pos

  use 1 / Real.sqrt w
  constructor

  -- σ > 0
  · exact div_pos one_pos (Real.sqrt_pos.mpr hw_pos_real)

  -- w = 1/σ²
  · field_simp
    rw [Real.sq_sqrt hw_pos_real.le]
```

### Key Mathlib Lemmas

```lean
Real.sqrt_pos : 0 < Real.sqrt x ↔ 0 < x
Real.sq_sqrt : 0 ≤ x → Real.sqrt x ^ 2 = x
div_pos : 0 < a → 0 < b → 0 < a / b
NNReal.coe_pos : 0 < (x : ℝ) ↔ 0 < x
field_simp -- Simplifies field expressions
```

### Difficulty Assessment
EASY - Simple algebraic manipulation.

---

## Theorem 3: energy_to_prior

### Statement
```lean
theorem energy_to_prior
    {S : Type*}
    (E_phys : S → ℝ)
    (hE_bounded : ∀ s, E_phys s ≥ 0) :
    ∃ (p_prior : S → NNReal), ∀ s, p_prior s = ⟨exp (-E_phys s), exp_nonneg _⟩
```

### Proof Strategy

Trivial existence - just construct the function.

```lean
theorem energy_to_prior ... := by
  use fun s => ⟨Real.exp (-E_phys s), Real.exp_nonneg _⟩
  intro s
  rfl
```

### Key Mathlib Lemmas

```lean
Real.exp_nonneg : 0 ≤ Real.exp x
-- NNReal construction: ⟨x, hx⟩ where hx : 0 ≤ x
```

### Difficulty Assessment
TRIVIAL - Direct construction.

---

## Theorem 4: free_energy_equivalence

### Statement
```lean
theorem free_energy_equivalence
    {n : ℕ}
    {S : Type*} [MeasurableSpace S] [MeasureSpace S]
    (E_phys : S → ℝ)
    (constraints : Fin n → (S → ℝ))
    (weights : Fin n → NNReal)
    (F_COEC : S → ℝ := coecEnergyFunctional E_phys constraints weights)
    (q p : S → NNReal)
    (likelihood : S → ℝ)
    (hq_integrable : Integrable (fun s => (q s : ℝ) * log ((q s : ℝ) / (p s : ℝ))))
    (hlike_integrable : Integrable (fun s => (q s : ℝ) * likelihood s))
    (F_VI : ℝ := variationalFreeEnergy q p likelihood hq_integrable hlike_integrable) :
    ∃ (Ψ : (S → NNReal) → S), ∀ s, F_COEC s = F_VI + (E_phys s - ∫ x, (q x : ℝ) * E_phys x)
```

### Proof Strategy

Construct the mapping Ψ (not actually used in the statement) and verify the equality.

```lean
theorem free_energy_equivalence ... := by
  -- The mapping Ψ takes a variational distribution q to its expected state
  -- Ψ(q) = ∫ s · q(s) dμ (expected value)
  -- But the statement just needs existence, so we can use any function

  use fun _ => Classical.arbitrary S  -- Placeholder since Ψ not used in conclusion

  intro s
  -- Need to show: F_COEC s = F_VI + (E_phys s - E_q[E_phys])

  unfold coecEnergyFunctional variationalFreeEnergy
  -- F_COEC(s) = E_phys(s) + Σᵢ wᵢ · cᵢ(s)
  -- F_VI = ∫ q log(q/p) - ∫ q · likelihood

  -- The equality requires the mapping:
  -- E_phys(s) ↔ -log p(s)
  -- wᵢ · cᵢ(s) ↔ -log p(oᵢ|s)

  -- This is an algebraic manipulation, but the types don't directly match
  -- The theorem as stated requires showing a specific relationship
  sorry
```

### Issues with Current Statement
The theorem statement is underspecified:
- Ψ is constructed but not meaningfully constrained
- The equality relates a function F_COEC : S → ℝ with a constant F_VI : ℝ
- The offset term E_phys s - ∫ q · E_phys varies with s

This may need reformulation.

### Difficulty Assessment
HARD - Statement may need revision; mathematical relationship needs clarification.

---

## Theorem 5: minimization_equivalence

### Current Statement (TAUTOLOGICAL)
```lean
theorem minimization_equivalence
    ...
    (s_opt : S)
    (h_min : ∀ s, F_COEC s_opt ≤ F_COEC s) :
    ∀ s, F_COEC s_opt ≤ F_COEC s  -- Same as hypothesis!
```

### The Issue
The conclusion is EXACTLY the hypothesis. This is trivially true by `exact h_min`.

### Corrected Statement Should Be
```lean
theorem minimization_equivalence
    ...
    (s_opt : S)
    (h_min_COEC : ∀ s, F_COEC s_opt ≤ F_COEC s) :
    -- Under the mapping, s_opt also minimizes F_VI
    ∀ s, F_VI s_opt ≤ F_VI s  -- Compare F_VI values
```

### Proof of Current (Tautological) Statement
```lean
theorem minimization_equivalence ... := by
  exact h_min
```

### Difficulty Assessment
TRIVIAL (as stated) - but mathematically meaningless.

---

## Theorem 6: stationary_point_correspondence

### Current Statement (TAUTOLOGICAL)
```lean
theorem stationary_point_correspondence
    ...
    (s : S) :
    (∀ v, fderiv ℝ F_COEC s v = 0) ↔
    (∀ v, fderiv ℝ F_COEC s v = 0)  -- Both sides identical!
```

### The Issue
Both sides of the biconditional are IDENTICAL. This is trivially `Iff.rfl`.

### Corrected Statement Should Be
```lean
theorem stationary_point_correspondence
    ...
    (s : S) :
    (∀ v, fderiv ℝ F_COEC s v = 0) ↔
    (∀ v, fderiv ℝ F_VI s v = 0)  -- Compare F_COEC with F_VI
```

### Proof of Current (Tautological) Statement
```lean
theorem stationary_point_correspondence ... := by
  exact Iff.rfl
```

### Difficulty Assessment
TRIVIAL (as stated) - but mathematically meaningless.

---

## Recommended Actions

### For Theorems 1-3 (Well-formed)

These are straightforward and can be proven with standard tactics.

```lean
-- Theorem 1
theorem constraint_to_likelihood ... := by
  use Real.exp (-violation)
  exact ⟨rfl, Real.exp_pos _, Real.exp_le_one_of_nonpos (neg_nonpos.mpr (le_max_left 0 _))⟩

-- Theorem 2
theorem weight_to_precision ... := by
  use 1 / Real.sqrt (weights i)
  exact ⟨div_pos one_pos (Real.sqrt_pos.mpr (NNReal.coe_pos.mpr hw_pos)),
         by field_simp; rw [Real.sq_sqrt (NNReal.coe_pos.mpr hw_pos).le]⟩

-- Theorem 3
theorem energy_to_prior ... := by
  exact ⟨fun s => ⟨Real.exp (-E_phys s), Real.exp_nonneg _⟩, fun _ => rfl⟩
```

### For Theorem 4 (Complex)

Needs careful formulation. The essence is:
- COEC energy functional and variational free energy differ by a state-dependent constant
- This constant depends on the physical energy offset

May require `sorry` with mathematical documentation.

### For Theorems 5-6 (Tautological)

Either:
1. Fix the statements to be non-trivial, OR
2. Prove as-is with `exact h_min` and `exact Iff.rfl`

---

## Key Mathlib Lemmas

### Exponential

```lean
Real.exp_pos : ∀ x, 0 < Real.exp x
Real.exp_nonneg : ∀ x, 0 ≤ Real.exp x
Real.exp_zero : Real.exp 0 = 1
Real.exp_le_exp : Real.exp x ≤ Real.exp y ↔ x ≤ y
Real.exp_le_one_of_nonpos : x ≤ 0 → Real.exp x ≤ 1
Real.exp_log : 0 < x → Real.exp (Real.log x) = x
Real.log_exp : Real.log (Real.exp x) = x
```

### Square Root

```lean
Real.sqrt_pos : 0 < Real.sqrt x ↔ 0 < x
Real.sqrt_nonneg : 0 ≤ Real.sqrt x
Real.sq_sqrt : 0 ≤ x → Real.sqrt x ^ 2 = x
Real.sqrt_sq : 0 ≤ x → Real.sqrt (x ^ 2) = x
```

### Division

```lean
div_pos : 0 < a → 0 < b → 0 < a / b
one_div : 1 / x = x⁻¹
div_self : x ≠ 0 → x / x = 1
field_simp : tactic for simplifying field expressions
```

### Differentiation

```lean
fderiv : (E → F) → E → (E →L[𝕜] F)  -- Fréchet derivative
Differentiable ℝ f : Prop
HasFDerivAt f f' x : Prop
fderiv_add, fderiv_mul, fderiv_comp : chain rules
```

---

## Summary

| Theorem | Status | Difficulty | Notes |
|---------|--------|------------|-------|
| `constraint_to_likelihood` | Well-formed | EASY | Use exp properties |
| `weight_to_precision` | Well-formed | EASY | Algebraic |
| `energy_to_prior` | Well-formed | TRIVIAL | Direct construction |
| `free_energy_equivalence` | Complex | HARD | May need sorry |
| `minimization_equivalence` | TAUTOLOGICAL | N/A | Needs fixing |
| `stationary_point_correspondence` | TAUTOLOGICAL | N/A | Needs fixing |
