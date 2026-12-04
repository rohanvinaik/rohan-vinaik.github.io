# Best Practices for COEC Lean 4 Proof Files

**Version:** 1.0
**Date:** January 2026
**Based on:** Phase 1 COEC Formalization Results
**Lean Version:** leanprover/lean4:v4.24.0
**Mathlib Version:** f897ebcf72cd16f89ab4577d0c826cd14afaafc7

---

## Executive Summary

This document provides guidelines for creating well-structured Lean 4 proof files for the COEC formalization project. These practices are derived from analysis of the Phase 1 Aristotle run, where effective file organization and definition patterns correlated strongly with proof success rates.

**Key Insight:** Proof 04 achieved 100% completion (4/4 theorems) while Proof 07 achieved 0% (0/4 theorems). The difference was not just mathematical difficulty—it was file structure, definition quality, and hypothesis completeness.

---

## 1. File Structure Template

Every COEC proof file should follow this organization:

```lean
/-
# Proof [XX]: [Title]

## Overview
[Brief description of what this file proves]

## Theorems
1. theorem_name_1 : [brief statement]
2. theorem_name_2 : [brief statement]
...

## Dependencies
- Mathlib.[Module1]
- Mathlib.[Module2]

## Status
- [Date]: Initial formalization
- [Date]: [Updates]
-/

import Mathlib.Analysis.SpecificTheory
import Mathlib.MeasureTheory.Measure.MeasureSpace
import Mathlib.Topology.Basic
-- Import all required Mathlib modules

-- Suppress linter warnings for work-in-progress
set_option linter.unusedVariables false

namespace COEC.Proof[XX]

/-! ## Section 1: Definitions -/

/-- Documentation for definition -/
def myDefinition : Type := sorry

/-! ## Section 2: Helper Lemmas -/

/-- Documentation for helper lemma -/
lemma helper_lemma : Statement := by
  sorry

/-! ## Section 3: Main Theorems -/

/--
Theorem 1: [Name]

[Detailed documentation of what this theorem establishes,
its significance, and proof approach]
-/
theorem theorem_name_1
    (hypothesis1 : Type1)
    (hypothesis2 : Type2) :
    Conclusion := by
  sorry

-- Repeat for each theorem

end COEC.Proof[XX]
```

---

## 2. Import Organization

### 2.1 Required Imports by Topic

**Measure Theory & Probability:**
```lean
import Mathlib.MeasureTheory.Measure.MeasureSpace
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.MeasureTheory.Integral.Bochner
import Mathlib.Probability.ProbabilityMassFunction.Basic
```

**Analysis & Topology:**
```lean
import Mathlib.Analysis.Normed.Group.Basic
import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Analysis.Calculus.Deriv.Basic
import Mathlib.Topology.MetricSpace.Basic
import Mathlib.Topology.Compactness.Compact
```

**Real Numbers & Logarithms:**
```lean
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Data.Real.Basic
import Mathlib.Data.NNReal.Basic
```

**Algebra & Category Theory:**
```lean
import Mathlib.Algebra.BigOperators.Group.Finset
import Mathlib.CategoryTheory.Category.Basic
import Mathlib.CategoryTheory.Limits.Shapes.Products
```

**Finite Types & Sets:**
```lean
import Mathlib.Data.Fintype.Basic
import Mathlib.Data.Finset.Basic
import Mathlib.Data.Set.Basic
import Mathlib.Data.Set.Finite
```

### 2.2 Import Best Practices

```lean
-- GOOD: Specific imports
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Data.Real.Sqrt

-- BAD: Over-broad imports (slow compilation, namespace pollution)
import Mathlib

-- GOOD: Group related imports
-- Core measure theory
import Mathlib.MeasureTheory.Measure.MeasureSpace
import Mathlib.MeasureTheory.Integral.Bochner

-- Probability specific
import Mathlib.Probability.ProbabilityMassFunction.Basic
```

---

## 3. Definition Patterns

### 3.1 The COECSystem Structure

The canonical COEC system structure that works well:

```lean
/--
A COEC system with n constraints.

The 7-tuple (Ω, meas, constraints, Φ, R, I, P) where:
- Ω: State space
- meas: Measurable space structure
- constraints: Constraint functions mapping states to satisfaction levels
- Φ: State evolution operator
- R: Resource parameter
- I: Information content function
- P: Probability/belief function
-/
structure COECSystem (n : ℕ) where
  /-- The state space -/
  Ω : Type*
  /-- Measurable space structure on Ω -/
  meas : MeasurableSpace Ω
  /-- Constraint functions, each returning satisfaction in [0,1] -/
  constraints : Fin n → Ω → ℝ
  /-- All constraint functions are measurable -/
  constraints_measurable : ∀ i, Measurable (constraints i)
  /-- Constraints are bounded in [0,1] -/
  constraints_bounded : ∀ i ω, 0 ≤ constraints i ω ∧ constraints i ω ≤ 1
  /-- State evolution operator -/
  Φ : Ω → Ω
  /-- Evolution is measurable -/
  Φ_measurable : Measurable Φ
  /-- Resource parameter -/
  R : ℝ
  /-- Information content function -/
  I : Ω → ℝ
  /-- Probability/belief function -/
  P : Ω → ℝ
```

### 3.2 Information-Theoretic Definitions

**Shannon Entropy (Discrete):**
```lean
/-- Shannon entropy for a discrete probability distribution -/
noncomputable def shannonEntropy {n : ℕ} (p : Fin n → NNReal) : ℝ :=
  -∑ i, if (p i : ℝ) = 0 then 0 else (p i : ℝ) * Real.log (p i : ℝ)
```

**Entropy on a Subset:**
```lean
/-- Entropy of distribution restricted and renormalized to set C -/
noncomputable def entropyOnSet {n : ℕ}
    (p : Fin n → NNReal) (C : Set (Fin n)) : ℝ :=
  let p_C := ∑ i ∈ C.toFinite.toFinset, (p i : ℝ)
  if p_C = 0 then 0
  else -∑ i ∈ C.toFinite.toFinset,
    let q := (p i : ℝ) / p_C
    if q = 0 then 0 else q * Real.log q
```

**Conditional Entropy (CORRECT DEFINITION):**
```lean
/--
Conditional entropy H(X|C) using proper information-theoretic definition.

H(X|C) = P(C) · H(X | X∈C) + P(Cᶜ) · H(X | X∉C)

This is the expected entropy given the binary conditioning variable.
-/
noncomputable def conditionalEntropy {n : ℕ}
    (p : Fin n → NNReal) (C : Set (Fin n)) : ℝ :=
  let p_C := ∑ i ∈ C.toFinite.toFinset, (p i : ℝ)
  let p_Cc := 1 - p_C
  p_C * entropyOnSet p C + p_Cc * entropyOnSet p Cᶜ
```

### 3.3 Dynamical Systems Definitions

**Flow Structure:**
```lean
/-- A continuous dynamical flow on a topological space -/
structure ContinuousFlow (Ω : Type*) [TopologicalSpace Ω] where
  /-- The flow function: time → state → state -/
  flow : ℝ → Ω → Ω
  /-- Flow at time 0 is identity -/
  flow_zero : ∀ ω, flow 0 ω = ω
  /-- Flow satisfies semigroup property -/
  flow_add : ∀ s t ω, flow (s + t) ω = flow s (flow t ω)
  /-- Flow is jointly continuous -/
  flow_continuous : Continuous (fun p : ℝ × Ω => flow p.1 p.2)
```

**Lyapunov Function:**
```lean
/-- A Lyapunov function for a dynamical system -/
structure LyapunovFunction {Ω : Type*} [TopologicalSpace Ω]
    (flow : ContinuousFlow Ω) where
  /-- The Lyapunov function -/
  V : Ω → ℝ
  /-- V is continuous -/
  V_continuous : Continuous V
  /-- V is non-negative -/
  V_nonneg : ∀ ω, 0 ≤ V ω
  /-- The zero set of V -/
  zero_set : Set Ω := {ω | V ω = 0}
  /-- V decreases along trajectories outside zero set -/
  V_decreasing : ∀ t > 0, ∀ ω, ω ∉ zero_set → V (flow.flow t ω) < V ω
```

### 3.4 Complexity-Theoretic Definitions

**Problem and Solution Types:**
```lean
/-- A computational problem as a function from inputs to outputs -/
def Problem := List Bool → Option (List Bool)

/-- A solution witness for constraint satisfaction -/
structure Solution where
  state : ℕ
  witness : List ℕ
```

**Space Complexity Class:**
```lean
/-- Space complexity class with explicit TM witness -/
structure SpaceComplexityClass where
  /-- The set of problems in this class -/
  problems : Set Problem
  /-- Space bound as function of input length -/
  bound : ℕ → ℕ
  /-- Every problem has a TM deciding it within the bound -/
  witness : ∀ p ∈ problems, ∃ (M : TuringMachine),
    M.decides p ∧ ∀ input, M.spaceUsage input ≤ bound input.length
```

---

## 4. Theorem Statement Patterns

### 4.1 The Complete Hypothesis Pattern

**CRITICAL:** Include ALL necessary hypotheses. This was the #1 cause of Phase 1 failures.

**Bad (Incomplete):**
```lean
-- WILL FAIL: Missing type classes, continuity, boundedness
theorem fixed_point_exists (K : Set H) (T : H → H) :
    ∃ x ∈ K, T x = x := by
  sorry
```

**Good (Complete):**
```lean
theorem fixed_point_exists
    {H : Type*}
    [NormedAddCommGroup H]
    [InnerProductSpace ℝ H]
    [CompleteSpace H]
    (K : Set H)
    (hK_closed : IsClosed K)
    (hK_bounded : Bornology.IsBounded K)
    (hK_convex : Convex ℝ K)
    (hK_nonempty : K.Nonempty)
    (T : H → H)
    (hT_nonexp : ∀ x y, ‖T x - T y‖ ≤ ‖x - y‖)
    (hT_maps : ∀ x ∈ K, T x ∈ K) :
    ∃ x ∈ K, T x = x := by
  sorry
```

### 4.2 Hypothesis Naming Conventions

Use consistent, descriptive hypothesis names:

```lean
theorem my_theorem
    -- Type and structure hypotheses (h prefix)
    {Ω : Type*} [MeasurableSpace Ω] [TopologicalSpace Ω]
    -- Object definitions (no prefix)
    (μ : Measure Ω) (f : Ω → ℝ) (C : Set Ω)
    -- Property hypotheses (h + object + property)
    (hμ_prob : IsProbabilityMeasure μ)
    (hf_meas : Measurable f)
    (hf_cont : Continuous f)
    (hf_nonneg : ∀ ω, 0 ≤ f ω)
    (hC_meas : MeasurableSet C)
    (hC_nonempty : C.Nonempty)
    (hC_pos : 0 < μ C)
    -- Relational hypotheses (h + relation description)
    (hf_bounded_on_C : ∀ ω ∈ C, f ω ≤ 1) :
    Conclusion := by
  sorry
```

### 4.3 Avoiding Tautologies

**Bad (Tautological):**
```lean
-- The hypothesis IS the conclusion!
theorem minimization_equivalence
    (x_opt : Ω)
    (h_opt : x_opt = argmin f) :  -- This is what we want to prove
    x_opt = argmin f := h_opt     -- Trivial
```

**Good (Meaningful):**
```lean
-- Derives COEC minimizer from VI minimizer via correspondence
theorem minimization_equivalence
    {Ω : Type*} [MeasurableSpace Ω]
    (coec_sys : COECSystem n)
    (vi_sys : VariationalInferenceSystem Ω)
    (φ : Ω → coec_sys.Ω)
    (hφ_surj : Function.Surjective φ)
    (h_corresp : ∀ ω, vi_sys.freeEnergy ω = coec_sys.F (φ ω))
    (x_vi : Ω)
    (h_vi_min : IsMinOn vi_sys.freeEnergy Set.univ x_vi) :
    IsMinOn coec_sys.F Set.univ (φ x_vi) := by
  sorry
```

### 4.4 Iff Statements

For bidirectional theorems, ensure both directions are non-trivial:

```lean
-- Good: Both directions require proof
theorem lyapunov_zero_iff_satisfies
    (sys : COECSystem n)
    (V : LyapunovFunction sys)
    (ω : sys.Ω) :
    V.V ω = 0 ↔ ω ∈ sys.satisfyingSet := by
  constructor
  · -- Zero implies satisfies: requires showing constraint satisfaction
    intro hV_zero
    sorry
  · -- Satisfies implies zero: requires showing V achieves minimum
    intro h_sat
    sorry
```

---

## 5. Proof Structure Patterns

### 5.1 The Sorry-First Pattern

Start with `sorry` and refine incrementally:

```lean
theorem my_theorem : Conclusion := by
  sorry

-- Becomes:
theorem my_theorem : Conclusion := by
  have h1 : Intermediate1 := by sorry
  have h2 : Intermediate2 := by sorry
  exact final_step h1 h2

-- Becomes:
theorem my_theorem : Conclusion := by
  have h1 : Intermediate1 := by
    -- Actual proof of h1
    exact some_lemma
  have h2 : Intermediate2 := by
    -- Actual proof of h2
    apply another_lemma
    · exact h1
    · exact assumption
  exact final_step h1 h2
```

### 5.2 The Calc Chain Pattern

For equality/inequality chains:

```lean
theorem entropy_bound (p : Fin n → NNReal) (hp : ∑ i, (p i : ℝ) = 1) :
    shannonEntropy p ≤ Real.log n := by
  calc shannonEntropy p
      = -∑ i, (p i : ℝ) * Real.log (p i) := by rfl
    _ ≤ -∑ i, (p i : ℝ) * Real.log (1/n) := by
        apply Finset.sum_le_sum
        intro i _
        sorry -- Jensen's inequality application
    _ = Real.log n * ∑ i, (p i : ℝ) := by ring
    _ = Real.log n := by rw [hp, mul_one]
```

### 5.3 The Case Split Pattern

For proofs requiring case analysis:

```lean
theorem constraint_satisfaction (sys : COECSystem n) (ω : sys.Ω) :
    satisfies sys ω ∨ ¬satisfies sys ω := by
  by_cases h : ∀ i, sys.constraints i ω ≥ sys.threshold i
  · left
    exact ⟨h⟩
  · right
    push_neg at h
    intro ⟨h_sat⟩
    exact h (h_sat)
```

### 5.4 The Induction Pattern

For proofs over natural numbers or lists:

```lean
theorem reversible_preserves_catalyst
    (steps : List ReversibleStep) (c : CatalyticConfig) :
    let final := steps.foldl (fun cfg step => step.forward cfg) c
    let restored := steps.reverse.foldl (fun cfg step => step.backward cfg) final
    restored.catalyst = c.catalyst := by
  induction steps with
  | nil =>
    -- Base case: empty list
    simp only [List.foldl_nil, List.reverse_nil]
  | cons step rest ih =>
    -- Inductive case
    simp only [List.foldl_cons, List.reverse_cons]
    -- Use ih and step.inverse_prop
    sorry
```

### 5.5 The Constructor Pattern

For proving structure/record goals:

```lean
theorem coec_system_valid (n : ℕ) :
    ∃ (sys : COECSystem n), sys.R > 0 := by
  use {
    Ω := Fin (2^n)
    meas := inferInstance
    constraints := fun i ω => if ω.val % 2 = 0 then 1 else 0
    constraints_measurable := fun i => measurable_const.ite measurable_const measurable_const
    constraints_bounded := fun i ω => by simp; split_ifs <;> norm_num
    Φ := id
    Φ_measurable := measurable_id
    R := 1
    I := fun _ => 0
    P := fun _ => 1
  }
  norm_num
```

---

## 6. Type Coercion Handling

### 6.1 NNReal to Real

```lean
-- Explicit coercion
example (x : NNReal) : (x : ℝ) ≥ 0 := x.coe_nonneg

-- Using the arrow notation
example (x : NNReal) : (↑x : ℝ) ≥ 0 := x.coe_nonneg

-- In sums
example (p : Fin n → NNReal) : ∑ i, (p i : ℝ) = (∑ i, p i : ℝ) := by
  simp only [NNReal.coe_sum]
```

### 6.2 ENNReal (Extended Non-negative Reals)

```lean
-- Converting measure to real
example {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) (A : Set Ω)
    (hA : μ A ≠ ⊤) : (μ A).toReal ≥ 0 := ENNReal.toReal_nonneg

-- Checking finiteness
example {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) [IsFiniteMeasure μ]
    (A : Set Ω) : μ A ≠ ⊤ := measure_ne_top μ A
```

### 6.3 Finset and Set Conversions

```lean
-- Finite set to finset
example {α : Type*} (s : Set α) (hs : s.Finite) : Finset α := hs.toFinset

-- Membership equivalence
example {α : Type*} (s : Set α) (hs : s.Finite) (x : α) :
    x ∈ hs.toFinset ↔ x ∈ s := Set.Finite.mem_toFinset hs
```

---

## 7. Common Tactics Reference

### 7.1 Basic Tactics

| Tactic | Purpose | Example |
|--------|---------|---------|
| `exact` | Provide exact proof term | `exact h` |
| `apply` | Apply a lemma | `apply add_comm` |
| `intro` | Introduce hypothesis | `intro x hx` |
| `have` | Establish intermediate goal | `have h : P := proof` |
| `show` | Clarify current goal | `show x = y` |
| `rfl` | Reflexivity | `rfl` |
| `rw` | Rewrite using equality | `rw [h]` |
| `simp` | Simplification | `simp only [add_zero]` |
| `ring` | Ring arithmetic | `ring` |
| `linarith` | Linear arithmetic | `linarith` |
| `norm_num` | Numeric normalization | `norm_num` |

### 7.2 Structural Tactics

| Tactic | Purpose | Example |
|--------|---------|---------|
| `constructor` | Split conjunction/iff | `constructor` |
| `cases` | Case analysis | `cases h with \| inl => ... \| inr => ...` |
| `induction` | Induction | `induction n with \| zero => ... \| succ => ...` |
| `rcases` | Recursive case split | `rcases h with ⟨x, hx⟩` |
| `obtain` | Destructuring | `obtain ⟨x, hx⟩ := h` |
| `use` | Provide witness | `use 42` |
| `left`/`right` | Choose disjunct | `left` |

### 7.3 Hypothesis Manipulation

| Tactic | Purpose | Example |
|--------|---------|---------|
| `push_neg` | Push negation inward | `push_neg at h` |
| `contrapose` | Contraposition | `contrapose` |
| `by_contra` | Proof by contradiction | `by_contra h` |
| `by_cases` | Case split on proposition | `by_cases h : P` |
| `specialize` | Specialize hypothesis | `specialize h x` |

### 7.4 Finishing Tactics

| Tactic | Purpose | Example |
|--------|---------|---------|
| `assumption` | Use matching hypothesis | `assumption` |
| `trivial` | Solve trivial goals | `trivial` |
| `decide` | Decidable propositions | `decide` |
| `omega` | Integer arithmetic | `omega` |
| `positivity` | Positivity goals | `positivity` |
| `continuity` | Continuity goals | `continuity` |
| `measurability` | Measurability goals | `measurability` |

---

## 8. Axiom Usage

### 8.1 When to Use Axioms

Use axioms for:
1. Results outside Mathlib's scope (computability theory)
2. Cryptographic assumptions
3. Physical constants and principles
4. Well-established theorems awaiting Mathlib formalization

### 8.2 Axiom Declaration Pattern

```lean
/-! ## Axioms

The following axioms encode results that are either:
1. Not yet formalized in Mathlib
2. Require domain-specific assumptions
-/

/-- The Busy Beaver function is not computable -/
axiom BB_not_computable : ¬∃ (f : ℕ → ℕ), Computable f ∧ ∀ n, f n = busyBeaver n

/-- SHA-256 is collision resistant (cryptographic assumption) -/
axiom sha256_collision_resistant : CollisionResistant SHA256

/-- Universal Turing machine existence -/
axiom exists_utm : ∃ (U : TuringMachine), IsUniversal U
```

### 8.3 Conditional Theorems (Axiom Alternative)

Instead of axioms, consider parameterizing:

```lean
-- Instead of:
axiom BB_dominates : ∀ f, Computable f → ∃ N, ∀ n ≥ N, BB n > f n

theorem coec_uncomputable : ¬Computable COECExhaustiveSearch := by
  apply BB_dominates
  sorry

-- Use:
theorem coec_uncomputable
    (BB : ℕ → ℕ)
    (hBB_dominates : ∀ f, Computable f → ∃ N, ∀ n ≥ N, BB n > f n) :
    ¬Computable COECExhaustiveSearch := by
  apply hBB_dominates
  sorry
```

---

## 9. Testing and Validation

### 9.1 Definition Validation

```lean
-- Test definitions with #eval or #check
#check shannonEntropy
#check @conditionalEntropy

-- Verify expected properties
example : shannonEntropy ![1] = 0 := by
  simp [shannonEntropy]
  norm_num

example : shannonEntropy ![0.5, 0.5] = Real.log 2 := by
  simp [shannonEntropy]
  sorry -- Actual computation
```

### 9.2 Theorem Sanity Checks

```lean
-- Verify theorem compiles with sorry
theorem my_theorem : Statement := by sorry

-- Check types match expectations
#check @my_theorem
-- Should show: my_theorem : Statement

-- Verify no type class issues
example : my_theorem = my_theorem := rfl
```

### 9.3 Counter-Example Testing

```lean
-- For definitions, verify edge cases
example : conditionalEntropy ![0.9, 0.05, 0.05] {1, 2} <
          shannonEntropy ![0.9, 0.05, 0.05] := by
  -- This should be provable with correct definition
  -- Would fail with incorrect definition
  sorry
```

---

## 10. File Organization for Multi-File Projects

### 10.1 Shared Definitions File

```lean
-- COEC/Defs.lean
import Mathlib.MeasureTheory.Measure.MeasureSpace

namespace COEC

structure COECSystem (n : ℕ) where
  -- ... common definitions

def satisfyingSet (sys : COECSystem n) : Set sys.Ω :=
  {ω | ∀ i, sys.constraints i ω ≥ sys.threshold i}

end COEC
```

### 10.2 Individual Proof Files

```lean
-- COEC/Proof04_InfoGain.lean
import COEC.Defs
import Mathlib.Analysis.SpecialFunctions.Log.Basic

namespace COEC.Proof04

-- Use definitions from Defs.lean
theorem info_gain_nonneg (sys : COECSystem n) : ... := by
  sorry

end COEC.Proof04
```

### 10.3 Project Structure

```
COEC/
├── lakefile.lean        # Lake build configuration
├── COEC.lean            # Root import file
├── COEC/
│   ├── Defs.lean        # Shared definitions
│   ├── Util.lean        # Helper lemmas
│   ├── Proof01.lean     # Well-formedness
│   ├── Proof02.lean     # Fixed-point
│   ├── Proof03.lean     # Lyapunov
│   └── ...
└── test/
    └── Tests.lean       # Validation tests
```

---

## 11. Common Pitfalls and Solutions

### 11.1 "Unknown identifier" Errors

**Problem:** Mathlib lemma not found.

**Solutions:**
```lean
-- Check import
import Mathlib.Analysis.SpecialFunctions.Log.Basic

-- Check namespace
open Real in
example : log 1 = 0 := log_one

-- Use full path
example : Real.log 1 = 0 := Real.log_one
```

### 11.2 "Type mismatch" Errors

**Problem:** Expected ℝ, got NNReal.

**Solutions:**
```lean
-- Explicit coercion
example (x : NNReal) : (x : ℝ) + 1 = 1 + x := by ring

-- Using simp with coercion lemmas
example (x y : NNReal) : ((x + y : NNReal) : ℝ) = x + y := by simp
```

### 11.3 "Failed to synthesize instance" Errors

**Problem:** Type class not found.

**Solutions:**
```lean
-- Add instance parameter
example {α : Type*} [DecidableEq α] (x y : α) : Decidable (x = y) := inferInstance

-- Provide local instance
example (x : ℝ) : Decidable (x = 0) := by
  letI : DecidableEq ℝ := Real.instDecidableEqReal
  exact inferInstance
```

### 11.4 "Goals remain" After Tactic

**Problem:** Tactic didn't fully solve goal.

**Solutions:**
```lean
-- Use · to focus on subgoals
example : P ∧ Q := by
  constructor
  · exact hP  -- First goal
  · exact hQ  -- Second goal

-- Use <;> to apply to all subgoals
example : P ∧ Q ∧ R := by
  constructor <;> assumption
```

### 11.5 Slow Compilation

**Problem:** File takes too long to compile.

**Solutions:**
```lean
-- Use set_option to skip slow checks during development
set_option maxHeartbeats 400000

-- Use sorry during development
theorem slow_theorem : P := by
  have h1 : Q := by sorry  -- Fill in later
  exact use_h1 h1

-- Split into smaller lemmas
lemma helper1 : Q := by sorry
lemma helper2 : R := by sorry
theorem main : P := by exact combine helper1 helper2
```

---

## 12. Phase 1 Success Patterns Summary

Based on the COEC Phase 1 results, successful Lean files had these characteristics:

### 12.1 Proof 04 (100% Success) - What Worked

1. **Correct definitions** matching standard mathematical usage
2. **Complete hypotheses** on all theorems
3. **Clear structure** with sections and documentation
4. **Testable definitions** that were validated before formalization
5. **Appropriate imports** for all required Mathlib lemmas

### 12.2 Proof 07 (0% Success) - What Failed

1. **Missing axiomatization** for computability theory
2. **Undefined primitives** (BB function, Computable predicate)
3. **No fallback strategies** when main approach blocked
4. **Insufficient Mathlib support** not acknowledged

### 12.3 Key Takeaways

| Factor | Impact | Recommendation |
|--------|--------|----------------|
| Hypothesis completeness | Critical | Always over-specify initially |
| Definition correctness | Critical | Validate with counter-examples |
| Mathlib coverage | High | Check support before starting |
| Axiom handling | High | Document and parameterize |
| File organization | Medium | Use consistent structure |
| Documentation | Medium | Add docstrings to all defs/thms |

---

## 13. Quality Checklist

Before submitting a Lean proof file, verify:

### Compilation
- [ ] File compiles without errors
- [ ] All imports are necessary and sufficient
- [ ] No deprecated Mathlib lemmas used

### Structure
- [ ] File header with overview and theorem list
- [ ] Namespace used appropriately
- [ ] Sections organize related content
- [ ] Docstrings on all definitions and theorems

### Definitions
- [ ] All definitions have documentation
- [ ] Definitions match standard mathematical usage
- [ ] Type classes specified correctly
- [ ] Coercions handled explicitly where needed

### Theorems
- [ ] All hypotheses explicitly stated
- [ ] No tautological statements
- [ ] Hypothesis names follow conventions
- [ ] Return types clearly stated

### Proofs
- [ ] All `sorry` placeholders documented
- [ ] Proof structure is clear
- [ ] Helper lemmas extracted where appropriate
- [ ] No infinite loops or excessive heartbeats

### Testing
- [ ] Definitions validated with examples
- [ ] Edge cases tested
- [ ] Counter-examples checked

---

## 14. Version History

| Version | Date | Changes |
|---------|------|---------|
| 1.0 | Jan 2026 | Initial release based on Phase 1 analysis |

---

## 15. References

1. The Lean 4 Theorem Prover and Language - https://lean-lang.org/
2. Mathlib 4 Documentation - https://leanprover-community.github.io/mathlib4_docs/
3. Mathematics in Lean - https://leanprover-community.github.io/mathematics_in_lean/
4. Theorem Proving in Lean 4 - https://lean-lang.org/theorem_proving_in_lean4/
5. Lean 4 Metaprogramming Book - https://leanprover-community.github.io/lean4-metaprogramming-book/
