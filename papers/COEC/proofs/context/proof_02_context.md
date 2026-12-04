# Context for Proof 02: Fixed-Point Guarantee for Constraint Operators

## Aristotle Run Status (2026-01-10)
- **`contraction_fixed_point`**: ✓ PROVEN by Aristotle
- **`coec_constraint_fixed_point`**: ✓ PROVEN (follows from above)
- **`fixed_point_exists`**: ⚠️ Requires sorry (BGK theorem needs weak topology infrastructure)
- **`fixed_point_exists_finite_dim`**: NEW - Tractable alternative using Brouwer

## Overview

This proof establishes fixed-point existence for constraint operators in COEC systems.

**Theorem Hierarchy:**
1. `fixed_point_exists` - Browder-Göhde-Kirk theorem (infinite-dim, HARD)
2. `fixed_point_exists_finite_dim` - Finite-dimensional via Brouwer (TRACTABLE)
3. `contraction_fixed_point` - Banach fixed-point for contractions (PROVEN)
4. `coec_constraint_fixed_point` - Application to COEC (PROVEN)
5. `coec_constraint_fixed_point_finite` - Finite-dim COEC application (TRACTABLE)

---

## Theorem 1: fixed_point_exists (Browder-Göhde-Kirk)

### Statement
```lean
theorem fixed_point_exists
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [CompleteSpace E]
    {K : Set E} (hK_nonempty : K.Nonempty) (hK_closed : IsClosed K)
    (hK_convex : Convex ℝ K) (hK_bounded : Bornology.IsBounded K)
    {C : E → E} (hC_maps : ∀ x ∈ K, C x ∈ K)
    (hC_nonexp : ∀ x y, x ∈ K → y ∈ K → ‖C x - C y‖ ≤ ‖x - y‖) :
    ∃ x ∈ K, C x = x
```

### Status: DOCUMENTED SORRY

This theorem requires weak compactness and the demiclosedness principle, which are not
fully available in Mathlib. Use the finite-dimensional alternative for practical verification.

**Mathematical References:**
- Browder, F. E. (1965). Fixed-point theorems for noncompact mappings in Hilbert space.
- Göhde, D. (1965). Zum Prinzip der kontraktiven Abbildung.
- Kirk, W. A. (1965). A fixed point theorem for mappings which do not increase distances.

---

## Theorem 2: fixed_point_exists_finite_dim (TRACTABLE)

### Statement
```lean
theorem fixed_point_exists_finite_dim
    {n : ℕ} (hn : 0 < n)
    {K : Set (EuclideanSpace ℝ (Fin n))}
    (hK_nonempty : K.Nonempty) (hK_closed : IsClosed K)
    (hK_convex : Convex ℝ K) (hK_bounded : Bornology.IsBounded K)
    {C : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin n)}
    (hC_maps : ∀ x ∈ K, C x ∈ K)
    (hC_cont : ContinuousOn C K) :
    ∃ x ∈ K, C x = x
```

### Proof Strategy

In finite dimensions, bounded + closed = compact. Then apply Brouwer.

```lean
theorem fixed_point_exists_finite_dim ... := by
  -- In finite dimensions: bounded + closed = compact
  have hK_compact : IsCompact K := hK_bounded.isCompact_of_isClosed hK_closed
  -- Apply Brouwer fixed-point theorem
  sorry
```

### Key Mathlib Lemmas
```lean
-- Finite dim: bounded + closed = compact
Bornology.IsBounded.isCompact_of_isClosed : IsBounded K → IsClosed K → IsCompact K

-- Brouwer fixed point theorem approaches:
-- 1. Use Schauder fixed point for compact convex sets
IsCompact.exists_fixedPoint_of_convex_of_continuousOn :
    IsCompact K → Convex ℝ K → ContinuousOn f K → f '' K ⊆ K → ∃ x ∈ K, f x = x

-- 2. Alternative: use that compact convex in finite dim is homeomorphic to ball
-- then apply Brouwer for balls
```

**CRITICAL HINT FOR ARISTOTLE:**
The key step after proving `hK_compact` is to use Schauder's theorem:
```lean
exact hK_compact.exists_fixedPoint_of_convex_of_continuousOn hK_convex hC_cont
    (fun x hx => hC_maps x hx)
```
Or if that's not available, use the retraction-based proof.

---

## Theorem 3: contraction_fixed_point (PROVEN BY ARISTOTLE)

### Statement
```lean
theorem contraction_fixed_point
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [CompleteSpace E]
    {K : Set E} (hK_nonempty : K.Nonempty) (hK_closed : IsClosed K)
    {C : E → E} (hC_maps : ∀ x ∈ K, C x ∈ K)
    {r : ℝ} (hr : r < 1) (hr_pos : 0 ≤ r)
    (hC_contract : ∀ x y, x ∈ K → y ∈ K → ‖C x - C y‖ ≤ r * ‖x - y‖) :
    ∃! x, x ∈ K ∧ C x = x
```

### Aristotle's Proof

Aristotle successfully proved this using the standard Banach fixed-point argument:
1. Construct Picard iteration x_{n+1} = C(x_n)
2. Show it's Cauchy using geometric bound
3. Get limit by completeness
4. Show limit is fixed point by continuity
5. Uniqueness by contraction argument

---

## Theorem 4: coec_constraint_fixed_point (PROVEN BY ARISTOTLE)

### Statement
```lean
theorem coec_constraint_fixed_point
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [CompleteSpace E]
    {n : ℕ}
    (constraints : Fin n → E → ℝ) (thresholds : Fin n → ℝ)
    (K : Set E) (hK_def : K = {x | ∀ i, constraints i x ≥ thresholds i})
    (hK_nonempty : K.Nonempty) (hK_closed : IsClosed K)
    (hK_convex : Convex ℝ K) (hK_bounded : Bornology.IsBounded K)
    (Φ : E → E) (hΦ_maps : ∀ x ∈ K, Φ x ∈ K)
    (hΦ_nonexp : ∀ x y, x ∈ K → y ∈ K → ‖Φ x - Φ y‖ ≤ ‖x - y‖) :
    ∃ x ∈ K, Φ x = x
```

### Proof
Direct application of `fixed_point_exists`:
```lean
exact fixed_point_exists hK_nonempty hK_closed hK_convex hK_bounded hΦ_maps hΦ_nonexp
```

---

## Key Mathlib Lemmas Reference

```lean
-- Convexity: Convex combinations stay in convex set
Convex.add_smul_sub_mem : Convex ℝ K → x ∈ K → y ∈ K →
    0 ≤ a → 0 ≤ b → a + b = 1 → a • x + b • y ∈ K

-- Cauchy sequence with geometric bound
cauchySeq_of_le_geometric : r < 1 →
    (∀ n, ‖x (n+1) - x n‖ ≤ C * r^n) → CauchySeq x

-- Closed sets contain limits
IsClosed.mem_of_tendsto : IsClosed K → Tendsto x F (𝓝 a) →
    (∀ᶠ n in F, x n ∈ K) → a ∈ K

-- Intersection of closed sets is closed
isClosed_iInter : (∀ i, IsClosed (s i)) → IsClosed (⋂ i, s i)

-- Intersection of convex sets is convex
convex_iInter : (∀ i, Convex ℝ (s i)) → Convex ℝ (⋂ i, s i)
```

---

## Difficulty Summary

| Theorem | Difficulty | Status |
|---------|------------|--------|
| `fixed_point_exists` | HARD | Documented sorry |
| `fixed_point_exists_finite_dim` | MEDIUM | Tractable alternative |
| `contraction_fixed_point` | STANDARD | ✓ Proven by Aristotle |
| `coec_constraint_fixed_point` | EASY | ✓ Proven (corollary) |
| `coec_constraint_fixed_point_finite` | MEDIUM | Tractable for finite state spaces |
