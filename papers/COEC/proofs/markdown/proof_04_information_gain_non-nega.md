# Proof 4: Information gain non-negativity under constraints

**Status:** ⚠️ ERROR
**Section:** 5. Information-Theoretic Formalisms
**Discipline:** Information Theory
**Complexity:** P
**Dependencies:** [1]

---

## Statement (Natural Language)

For a probability distribution over state space Ω, when constraints C restrict
the state space, the information gain ΔI = H(S) - H(S|C) is non-negative.
Equality holds iff the constraints are trivial (don't reduce the state space).

## Lean Statement

```lean4
/--
When constraints restrict a probability distribution, information gain is non-negative:
H(S) - H(S|C) ≥ 0, where H is Shannon entropy.

PROVIDED SOLUTION
Apply Jensen's inequality to the convex function f(x) = -x log(x).
Steps:
1. Define entropy H(p) = -∫ p(x) log p(x) dx
2. Conditional entropy H(S|C) ≤ H(S) by data processing inequality
3. The gap ΔI = H(S) - H(S|C) represents information gained
4. Equality holds iff the constraint is trivial (doesn't reduce state space)
-/
theorem info_gain_nonneg
    {Ω : Type*} [MeasurableSpace Ω] (μ : MeasureTheory.Measure Ω) [MeasureTheory.IsProbabilityMeasure μ]
    (p : Ω → ℝ≥0∞) (hp : ∫⁻ ω, p ω ∂μ = 1)
    (C : Set Ω) (hC : MeasurableSet C) (hC_pos : μ C > 0) :
    0 ≤ MeasureTheory.entropy μ - MeasureTheory.entropy (μ.restrict C) := by
  sorry
```

## Proof (Filled by Aristotle)

```lean4
/-
This file was edited by Aristotle.

Lean version: leanprover/lean4:v4.24.0
Mathlib version: f897ebcf72cd16f89ab4577d0c826cd14afaafc7
This project request had uuid: 50edf86c-111f-427a-8433-1ff69d04369b

Aristotle encountered an error processing this file. The team has been notified.
-/

import Mathlib

/-!
# COEC Proof 4: Information gain non-negativity under constraints

Section: 5. Information-Theoretic Formalisms
Discipline: Information Theory
Complexity: P
Dependencies: [1]
-/

open MeasureTheory Topology Filter

-- From Proof 1
-- (dependency context)

/--
When constraints restrict a probability distribution, information gain is non-negative:
H(S) - H(S|C) ≥ 0, where H is Shannon entropy.

PROVIDED SOLUTION
Apply Jensen's inequality to the convex function f(x) = -x log(x).
Steps:
1. Define entropy H(p) = -∫ p(x) log p(x) dx
2. Conditional entropy H(S|C) ≤ H(S) by data processing inequality
3. The gap ΔI = H(S) - H(S|C) represents information gained
4. Equality holds iff the constraint is trivial (doesn't reduce state space)
-/
theorem info_gain_nonneg
    {Ω : Type*} [MeasurableSpace Ω] (μ : MeasureTheory.Measure Ω) [MeasureTheory.IsProbabilityMeasure μ]
    (p : Ω → ℝ≥0∞) (hp : ∫⁻ ω, p ω ∂μ = 1)
    (C : Set Ω) (hC : MeasurableSet C) (hC_pos : μ C > 0) :
    0 ≤ MeasureTheory.entropy μ - MeasureTheory.entropy (μ.restrict C) := by
  sorry

```

## Aristotle Output

```
INFO - Validating input...
INFO - Input Validated.
INFO - Creating project...
INFO - Created project 50edf86c-111f-427a-8433-1ff69d04369b
INFO - Project 50edf86c-111f-427a-8433-1ff69d04369b
file name: /Users/rohanvinaik/rohan-vinaik.github.io/papers/COEC/proofs/lean/proof_04.lean
description: Prove information gain is non-negative.
status: QUEUED
created: 1 sec ago
last updated: 0 secs ago
Sleeping for 30 seconds...
INFO - Project 50edf86c-111f-427a-8433-1ff69d04369b
file name: /Users/rohanvinaik/rohan-vinaik.github.io/papers/COEC/proofs/lean/proof_04.lean
description: Prove information gain is non-negative.
status: QUEUED
created: 31 secs ago
last updated: 25 secs ago
Sleeping for 30 seconds...
INFO - Solve complete! Getting solution...
INFO - Solution saved to /Users/rohanvinaik/rohan-vinaik.github.io/papers/COEC/proofs/lean/proof_04_aristotle.lean

```

---

*Generated: 2026-01-09T20:02:05.314412*
*Sorries: 1 → 1*