# Best Practices for Aristotle Proof Context Files

**Version:** 1.0
**Date:** January 2026
**Based on:** Phase 1 COEC Formalization Results

---

## Executive Summary

This document provides guidelines for creating effective context files that enable the Aristotle theorem prover to successfully formalize mathematical proofs in Lean 4. These practices are derived from analysis of the Phase 1 COEC proof run, where **57% of theorems were proven** (17/30 across 7 proof files).

**Key Finding:** The complete success of Proof 04 (Information Gain Non-Negativity) versus the failures in other proofs reveals clear patterns distinguishing effective from ineffective context files.

---

## 1. File Structure Template

Every context file should follow this structure:

```markdown
# Context for Proof [XX]: [Proof Name]

## Overview
[1-2 paragraph summary of what this proof establishes and why it matters]

There are [N] theorems to prove:
1. `theorem_name_1` - Brief description
2. `theorem_name_2` - Brief description
...

---

## Key Definitions in the File

```lean
[Include ALL custom definitions used in the proof file]
```

---

## Theorem 1: [theorem_name_1]

### Statement
```lean
theorem theorem_name_1
    (explicit : AllHypotheses)
    (required : ForProof) :
    Conclusion
```

### Counter-Example Check
[Verify definition correctness with concrete examples]

### Mathlib Lemmas
```
Exact.Lemma.Name : type signature
Another.Lemma : type signature
```

### Proof Strategy A
```lean
[Complete proof skeleton with tactics]
```

### Proof Strategy B (Fallback)
```lean
[Alternative approach if Strategy A fails]
```

### Difficulty Assessment
[EASY / MEDIUM / HARD] - [Brief justification]

---

[Repeat for each theorem]

---

## Mathematical Background
[Relevant theory, key insights, connections to literature]

## Tactics Reference
[Table of useful tactics with examples]

## Summary
[Quick reference table of all theorems with difficulty and key approach]
```

---

## 2. Critical Requirements

### 2.1 Complete Hypothesis Specification

**THE MOST COMMON FAILURE MODE** in Phase 1 was missing hypotheses. Aristotle "negates" theorems when hypotheses are insufficient.

**Bad Example (Proof 03 - Failed):**
```lean
-- MISSING: flow semigroup property, V continuity, Ω_sat invariance
theorem lyapunov_convergence
    (V : Ω → ℝ) (Ω_sat : Set Ω) (flow : ℝ → Ω → Ω) :
    ∀ ω, ∃ ω' ∈ Ω_sat, Tendsto (fun t => flow t ω) atTop (nhds ω')
```

**Good Example (Corrected):**
```lean
theorem lyapunov_convergence
    {Ω : Type*} [MetricSpace Ω] [CompactSpace Ω]
    (V : Ω → ℝ) (hV_cont : Continuous V) (hV_nonneg : ∀ ω, 0 ≤ V ω)
    (Ω_sat : Set Ω) (hΩ_sat : Ω_sat = {ω | V ω = 0})
    (flow : ℝ → Ω → Ω)
    (hflow_cont : Continuous (uncurry flow))
    (hflow_semigroup : ∀ s t ω, flow (s + t) ω = flow s (flow t ω))
    (hflow_zero : ∀ ω, flow 0 ω = ω)
    (hΩ_sat_invariant : ∀ t ω, ω ∈ Ω_sat → flow t ω ∈ Ω_sat)
    (hV_decreasing : ∀ t > 0, ∀ ω ∉ Ω_sat, V (flow t ω) < V ω) :
    ∀ ω, ∃ ω' ∈ Ω_sat, Filter.Tendsto (fun t => flow t ω) Filter.atTop (nhds ω')
```

**Checklist for Hypothesis Completeness:**
- [ ] All type class requirements specified (`[MetricSpace Ω]`, `[CompactSpace Ω]`)
- [ ] All functions have measurability/continuity assumptions
- [ ] All sets have nonemptiness/boundedness assumptions where needed
- [ ] All inequalities have positivity/non-negativity prerequisites
- [ ] Structural properties (semigroup, group, ring) explicitly stated
- [ ] Relationships between objects (invariance, preservation) made explicit

---

### 2.2 Explicit Mathlib Lemma Names

**Do not** write: "Use Jensen's inequality" or "Apply the chain rule"

**Do** write:
```
## Mathlib Lemmas for This Theorem

Real.log_inv : log (x⁻¹) = -log x
Real.log_nonpos : 0 < x → x ≤ 1 → log x ≤ 0
Real.exp_log : 0 < x → exp (log x) = x
Finset.sum_nonneg : (∀ i ∈ s, 0 ≤ f i) → 0 ≤ ∑ i ∈ s, f i
Finset.sum_union : Disjoint s t → ∑ i ∈ s ∪ t, f i = ∑ i ∈ s, f i + ∑ i ∈ t, f i
```

**Finding Mathlib Lemma Names:**
1. Use Loogle: https://loogle.lean-lang.org/
2. Use Moogle: https://www.moogle.ai/
3. Search Mathlib docs: https://leanprover-community.github.io/mathlib4_docs/
4. Check `Mathlib.Analysis.*` for analysis lemmas
5. Check `Mathlib.MeasureTheory.*` for measure theory
6. Check `Mathlib.Topology.*` for topology

---

### 2.3 Counter-Example Verification

**Before formalizing**, verify definitions with concrete examples.

**Bad Example (Original Proof 04 - Failed):**
```
Definition: H(X|C) = H(X|X∈C)  -- Entropy of restricted distribution

Counter-example discovered DURING formalization:
  p = [0.9, 0.05, 0.05], C = {1, 2}
  H(p) ≈ 0.569
  H(p|C) = H([0.5, 0.5]) = 1.0  -- GREATER than H(p)!

This violates H(X) - H(X|C) ≥ 0
```

**Good Example (Corrected Proof 04 - Succeeded):**
```
Definition: H(X|C) = P(C)·H(X|X∈C) + P(C^c)·H(X|X∉C)

Verification with same example:
  p = [0.9, 0.05, 0.05], C = {1, 2}
  P(C) = 0.1, P(C^c) = 0.9
  H(X|X∈C) = H([0.5, 0.5]) = 1.0
  H(X|X∉C) = H([1.0]) = 0.0
  H(X|C) = 0.1 × 1.0 + 0.9 × 0.0 = 0.1

  H(X) - H(X|C) = 0.569 - 0.1 = 0.469 ≥ 0 ✓
```

**Counter-Example Checklist:**
- [ ] Test with uniform distributions
- [ ] Test with highly skewed distributions (one dominant probability)
- [ ] Test with edge cases (C = single element, C = all but one)
- [ ] Test with all-equal probabilities
- [ ] Test boundary conditions (measure 0, measure 1)

---

### 2.4 Avoid Tautological Statements

**Phase 1 Failure:** Two theorems in Proof 05 were tautologically true (hypothesis = conclusion).

**Bad Example (Proof 05 - Failed):**
```lean
-- TAUTOLOGICAL: hypothesis IS the conclusion
theorem minimization_equivalence
    (x_opt : Ω)
    (h_opt : x_opt = argmin (coec_free_energy coec_sys))  -- This IS what we want to prove!
    : x_opt = argmin (coec_free_energy coec_sys)
```

**Good Example (Rewritten):**
```lean
-- Meaningful: derives COEC minimizer from VI minimizer
theorem minimization_equivalence
    {Ω : Type*} [MeasurableSpace Ω]
    (coec_sys : COECSystem n)
    (vi_sys : VariationalInferenceSystem Ω)
    (φ : Ω → COECState)
    (hφ_surjective : Function.Surjective φ)
    (h_correspondence : ∀ ω, vi_sys.freeEnergy ω = coec_sys.F (φ ω))
    (x_vi : Ω)
    (h_vi_min : IsMinOn vi_sys.freeEnergy Set.univ x_vi) :
    IsMinOn coec_sys.F Set.univ (φ x_vi)
```

**Tautology Detection Checklist:**
- [ ] Is the conclusion derivable directly from a single hypothesis?
- [ ] Does the hypothesis use the same function/structure as the conclusion?
- [ ] Would the proof be just `exact h` or `assumption`?
- [ ] Does proving this theorem teach Aristotle anything new?

---

### 2.5 Multiple Proof Strategies

Provide at least two proof approaches—Aristotle may succeed with one but not another.

**Example (Proof 04 - Succeeded):**

```markdown
### Proof Strategy A: Chain Rule
```lean
theorem info_gain_nonneg_discrete ... := by
  -- H(X) - H(X|C) = I(X; C) = H(C) ≥ 0 by chain rule
  unfold shannonEntropy conditionalEntropy
  have h_chain : H(X) = H(X|C) + H(C) := by
    -- Decomposition via chain rule
    sorry
  have h_binary_nonneg : 0 ≤ H(C) := binary_entropy_nonneg _ _
  linarith
```

### Proof Strategy B: Direct Decomposition
```lean
theorem info_gain_nonneg_discrete ... := by
  -- Direct algebraic manipulation
  unfold shannonEntropy conditionalEntropy entropyOnSet
  set p_C := ∑ i ∈ C.toFinite.toFinset, (p i : ℝ)
  -- Split H(X) into C and C^c components
  -- Show each term matches weighted conditional entropy
  -- Difference equals binary entropy
  sorry
```
```

---

### 2.6 Axiom Documentation

When theorems require axioms beyond Mathlib, document them clearly.

**Example (Proof 07 - Busy Beaver):**
```markdown
## Required Axioms

This proof requires axiomatizing the Busy Beaver function's uncomputability.

### Option A: Full Axiomatization
```lean
axiom BB : ℕ → ℕ
axiom BB_not_computable : ¬∃ (f : ℕ → ℕ), Computable f ∧ f = BB
axiom BB_dominates : ∀ (f : ℕ → ℕ), Computable f → ∃ N, ∀ n ≥ N, BB n > f n
```

### Option B: Conditional Statements
```lean
-- State theorems parameterized by BB properties
theorem busy_beaver_bound (BB : ℕ → ℕ)
    (hBB_uncomp : ¬Computable BB)
    (hBB_dom : ∀ f, Computable f → EventuallyDominates BB f) :
    ¬∃ search : ExhaustiveSearch, IsComplete search
```

### Recommendation
Use Option B for proofs that should proceed without blocking on axiom decisions.
```

---

## 3. Definition Quality Guidelines

### 3.1 Information-Theoretic Definitions

**The Proof 04 Success Pattern:**

```lean
-- CORRECT: Proper conditional entropy (weighted average)
noncomputable def conditionalEntropy {n : ℕ}
    (p : Fin n → NNReal) (C : Set (Fin n)) : ℝ :=
  let p_C := ∑ i ∈ C.toFinite.toFinset, (p i : ℝ)
  let p_Cc := 1 - p_C
  p_C * entropyOnSet p C + p_Cc * entropyOnSet p Cᶜ
```

**Key Properties:**
- Returns expected value over conditioning variable
- Matches standard textbook definition (Cover & Thomas)
- Guarantees I(X; C) = H(X) - H(X|C) ≥ 0

### 3.2 Complexity Theory Definitions

**Phase 1 Issue:** Over-simplified definitions blocked lower bound proofs.

**Bad (Proof 08 - Lower bound failed):**
```lean
-- Too simplified for proving optimality
def SPACE (s : ℕ → ℕ) : Set Problem :=
  {p : Problem | ∃ (tm : ℕ), tm < 2^(s n) ∧ ...}
```

**Good (for full expressiveness):**
```lean
-- Includes Turing machine structure
structure SpaceComplexityClass where
  problems : Set (List Bool → Option (List Bool))
  bound : ℕ → ℕ
  witness : ∀ p ∈ problems, ∃ (M : TuringMachine),
    M.decides p ∧ ∀ input, M.spaceUsage input ≤ bound input.length
```

### 3.3 Dynamical Systems Definitions

**Required for Lyapunov proofs:**

```lean
-- Complete flow structure
structure DynamicalFlow (Ω : Type*) where
  flow : ℝ → Ω → Ω
  flow_zero : ∀ ω, flow 0 ω = ω
  flow_add : ∀ s t ω, flow (s + t) ω = flow s (flow t ω)
  flow_continuous : Continuous (uncurry flow)

-- Lyapunov function with all required properties
structure LyapunovFunction (Ω : Type*) [MetricSpace Ω] where
  V : Ω → ℝ
  V_continuous : Continuous V
  V_nonneg : ∀ ω, 0 ≤ V ω
  zero_set : Set Ω := {ω | V ω = 0}
```

---

## 4. Mathlib Support Assessment

Include a Mathlib support assessment for each theorem.

### 4.1 Support Levels

| Level | Description | Action |
|-------|-------------|--------|
| **Full** | All required lemmas in Mathlib | Use directly |
| **Partial** | Core lemmas available, some gaps | Build missing pieces |
| **Limited** | Basic types available, few lemmas | Significant infrastructure |
| **Minimal** | Types not formalized | Consider axiomatization |

### 4.2 Checking Mathlib Support

```markdown
## Mathlib Support: [FULL / PARTIAL / LIMITED / MINIMAL]

### Available Infrastructure
- [List relevant Mathlib files]
- [List key lemmas with exact names]

### Gaps
- [List what's missing]
- [Suggest how to fill gaps]

### Recommended Approach
[Based on support level, recommend proof strategy]
```

**Example:**
```markdown
## Mathlib Support: PARTIAL

### Available Infrastructure
- `Mathlib.Analysis.InnerProductSpace.Basic` - Inner product space structure
- `Mathlib.Analysis.Normed.Group.Basic` - Normed space lemmas
- `Mathlib.Topology.MetricSpace.Basic` - Metric space completeness

### Gaps
- Weak compactness not fully developed for general Hilbert spaces
- Browder-Göhde-Kirk theorem not directly available

### Recommended Approach
1. First try Banach contraction (requires stronger hypothesis but available)
2. If that fails, build weak compactness infrastructure
3. Consider axiomatizing the fixed-point theorem directly
```

---

## 5. Difficulty Assessment Criteria

### 5.1 EASY
- Direct application of Mathlib lemmas
- No new definitions required
- Proof follows standard pattern
- Estimated: 1-3 tactics

**Example:** "Apply Hoeffding inequality with bounded random variables"

### 5.2 MEDIUM
- Some infrastructure building required
- May need helper lemmas
- Combines multiple Mathlib areas
- Estimated: 5-15 tactics

**Example:** "Prove persistence stability using metric space and multiset theory"

### 5.3 HARD
- Significant gap-filling required
- Novel construction needed
- Multiple proof strategies may fail
- Estimated: 20+ tactics or helper lemmas

**Example:** "Construct polynomial-time SAT reduction from COEC constraints"

### 5.4 VERY HARD
- Requires axiomatization or major Mathlib extensions
- May be research-frontier mathematics
- Consider deferring or simplifying

**Example:** "Formalize quantum COEC advantage requiring full quantum computing framework"

---

## 6. Common Failure Patterns and Solutions

### 6.1 "Negated" Theorems

**Symptom:** Aristotle claims theorem is false.

**Diagnosis:** Usually missing hypotheses, not actually false.

**Solution:**
1. List ALL mathematical assumptions explicitly
2. Add type class constraints
3. Include measurability/continuity hypotheses
4. Add positivity/non-emptiness assumptions

### 6.2 Tactic Timeouts

**Symptom:** Proof search doesn't terminate.

**Diagnosis:** Search space too large.

**Solution:**
1. Provide explicit intermediate goals
2. Use `have` to establish stepping stones
3. Split into smaller lemmas
4. Add `decide` for decidable propositions

### 6.3 Type Mismatches

**Symptom:** "Type mismatch" errors.

**Diagnosis:** Coercions or type conversions missing.

**Solution:**
1. Be explicit about NNReal vs ℝ vs ℝ≥0∞
2. Use `↑` for coercions
3. Include `.toReal` or `.toNNReal` explicitly
4. Check Finset vs Set conversions

### 6.4 Missing Instances

**Symptom:** "Failed to synthesize instance" errors.

**Diagnosis:** Type class not found.

**Solution:**
1. Add explicit `[Instance]` parameters
2. Check `inferInstance` availability
3. Provide instance manually if needed
4. Use `letI` or `haveI` for local instances

---

## 7. Quality Checklist

Before submitting a context file, verify:

### Content Completeness
- [ ] All theorems have complete Lean statements
- [ ] All hypotheses explicitly listed
- [ ] Counter-examples checked for definitions
- [ ] Multiple proof strategies provided
- [ ] Mathlib lemma names are exact (verified against docs)
- [ ] Axiom dependencies documented

### Technical Accuracy
- [ ] Definitions match standard mathematical usage
- [ ] Theorems are not tautological
- [ ] Hypotheses are sufficient (not over- or under-specified)
- [ ] Type classes are appropriate

### Practical Guidance
- [ ] Difficulty assessment included
- [ ] Mathlib support level assessed
- [ ] Fallback strategies for hard cases
- [ ] References to literature where applicable

### Formatting
- [ ] Follows template structure
- [ ] Code blocks properly formatted
- [ ] Tables render correctly
- [ ] Section headers hierarchical

---

## 8. Reference: Proof 04 Context File Analysis

The complete success of Proof 04 demonstrates best practices in action.

### What Made It Work

1. **Correct Definition:**
   ```lean
   H(X|C) = P(C)·H(X|X∈C) + P(C^c)·H(X|X∉C)
   ```
   This matches the information-theoretic definition exactly.

2. **Explicit Mathlib References:**
   ```
   Real.log_inv : log (x⁻¹) = -log x
   Real.log_nonpos : 0 < x → x ≤ 1 → log x ≤ 0
   ```

3. **Counter-Example Verification:**
   The context file showed the definition was validated against edge cases before formalization.

4. **Clear Proof Strategy:**
   ```lean
   -- Chain rule decomposition
   -- H(X) = H(X|C) + H(C)
   -- H(C) = binary entropy ≥ 0
   ```

5. **Difficulty Assessment:**
   Correctly marked as MEDIUM—achievable but not trivial.

### Apply This Pattern

For every new proof, ask:
1. Is my definition information-theoretically/mathematically standard?
2. Have I verified it with concrete counter-examples?
3. Have I provided exact Mathlib lemma names?
4. Have I given multiple proof strategies?
5. Is my difficulty assessment realistic?

---

## 9. Version History

| Version | Date | Changes |
|---------|------|---------|
| 1.0 | Jan 2026 | Initial release based on Phase 1 analysis |

---

## 10. Contact

For questions about context file creation or to report issues with these guidelines, contact the COEC formalization team.
