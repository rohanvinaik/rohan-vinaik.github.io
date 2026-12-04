# Context for Proof 04: Information Gain Non-Negativity

## Overview

This proof establishes that constraining a probability distribution can only increase (or maintain) information content. There are 4 theorems to prove:
1. `info_gain_nonneg_discrete` - H(S) - H(S|C) ≥ 0 for discrete distributions
2. `info_gain_nonneg_measure` - Measure-theoretic version with log inverse
3. `mutual_info_nonneg` - Mutual information is non-negative
4. `coec_info_gain` - Application to COEC constraint framework

## CORRECTED DEFINITION

The `conditionalEntropy` uses the proper information-theoretic definition:

```lean
H(X|C) = P(C) · H(X|X∈C) + P(C^c) · H(X|X∉C)
```

This is the expected entropy given the binary variable "X ∈ C". With this definition:
- **I(X; C) = H(X) - H(X|C) ≥ 0** always holds (by data processing inequality)
- The counterexamples from the old definition no longer apply

---

## Theorem 1: info_gain_nonneg_discrete

### Statement
```lean
theorem info_gain_nonneg_discrete
    {n : ℕ} (hn : 0 < n)
    (p : Fin n → NNReal)
    (hp_sum : ∑ i, (p i : ℝ) = 1)
    (C : Set (Fin n))
    (hC_nonempty : C.Nonempty)
    (hC_prob : 0 < ∑ i ∈ C.toFinite.toFinset, (p i : ℝ)) :
    0 ≤ shannonEntropy p - conditionalEntropy p C
```

### Proof Strategy

With the corrected definition, this is mutual information I(X; C) ≥ 0.

```lean
theorem info_gain_nonneg_discrete ... := by
  unfold shannonEntropy conditionalEntropy entropyOnSet

  -- Let p_C = P(C), p_Cc = P(C^c) = 1 - p_C
  set p_C := ∑ i ∈ C.toFinite.toFinset, (p i : ℝ) with hp_C_def
  set p_Cc := ∑ i ∈ Cᶜ.toFinite.toFinset, (p i : ℝ) with hp_Cc_def

  -- Note: p_C + p_Cc = 1 by hp_sum
  have hp_sum_split : p_C + p_Cc = 1 := by
    rw [hp_C_def, hp_Cc_def]
    -- Sum over C and Cᶜ equals sum over all
    sorry

  -- H(X) - H(X|C) = H(X) - p_C·H(X|X∈C) - p_Cc·H(X|X∉C)
  -- This equals I(X; C) = D_KL(p(X,C) || p(X)p(C))

  -- Key insight: Use the chain rule for entropy
  -- H(X) = H(X,C) - H(C|X) = H(C) + H(X|C) - H(C|X)
  -- Since H(C|X) = 0 (C is deterministic given X):
  -- H(X) = H(C) + H(X|C)
  -- Therefore H(X) - H(X|C) = H(C) ≥ 0

  -- H(C) = -p_C log(p_C) - p_Cc log(p_Cc) ≥ 0 (binary entropy)
  have h_binary_entropy_nonneg : 0 ≤ -p_C * Real.log p_C - p_Cc * Real.log p_Cc := by
    -- Both terms are non-negative for p ∈ [0,1]
    sorry

  sorry
```

### Alternative: Direct Decomposition

```lean
theorem info_gain_nonneg_discrete ... := by
  -- H(X) - H(X|C) = H(X) - [p_C · H(X|X∈C) + (1-p_C) · H(X|X∉C)]

  -- Expand H(X) = -∑ᵢ p(i) log p(i)
  -- Split into C and Cᶜ:
  -- H(X) = -∑ᵢ∈C p(i) log p(i) - ∑ᵢ∈Cᶜ p(i) log p(i)

  -- For the C part:
  -- -∑ᵢ∈C p(i) log p(i) = -∑ᵢ∈C p(i) log(p(i)/p_C · p_C)
  --                     = -∑ᵢ∈C p(i) [log(p(i)/p_C) + log(p_C)]
  --                     = -∑ᵢ∈C p(i) log(p(i)/p_C) - p_C log(p_C)
  --                     = p_C · H(X|X∈C) - p_C log(p_C)

  -- Similarly for Cᶜ:
  -- -∑ᵢ∈Cᶜ p(i) log p(i) = p_Cc · H(X|X∉C) - p_Cc log(p_Cc)

  -- Therefore:
  -- H(X) = p_C · H(X|X∈C) + p_Cc · H(X|X∉C) - p_C log(p_C) - p_Cc log(p_Cc)
  --      = H(X|C) + H(C)

  -- So: H(X) - H(X|C) = H(C) = -p_C log(p_C) - p_Cc log(p_Cc) ≥ 0
  sorry
```

### Key Mathlib Lemmas

```lean
-- Binary entropy is non-negative
-- For p ∈ [0,1]: -p log(p) - (1-p) log(1-p) ≥ 0

-- Log properties
Real.log_le_zero_of_le_one : 0 < x → x ≤ 1 → log x ≤ 0
Real.log_nonneg : 1 ≤ x → 0 ≤ log x

-- Finset sum splitting
Finset.sum_union_inter : ∑ i ∈ s ∪ t, f i = ∑ i ∈ s, f i + ∑ i ∈ t, f i - ∑ i ∈ s ∩ t, f i

-- For disjoint sets (C and Cᶜ are disjoint):
Finset.sum_union : Disjoint s t → ∑ i ∈ s ∪ t, f i = ∑ i ∈ s, f i + ∑ i ∈ t, f i
```

### Difficulty Assessment
MEDIUM - With corrected definition, follows from chain rule + binary entropy non-negativity.

---

## Theorem 2: info_gain_nonneg_measure

### Statement
```lean
theorem info_gain_nonneg_measure
    {Ω : Type*} [MeasurableSpace Ω]
    (μ : Measure Ω) [IsProbabilityMeasure μ]
    (C : Set Ω) (hC : MeasurableSet C) (hC_pos : 0 < μ C) :
    0 ≤ (μ C).toReal * Real.log (μ C).toReal⁻¹
```

### Proof Strategy

This states: for p = μ(C) ∈ (0, 1], we have p · log(1/p) ≥ 0.

```lean
theorem info_gain_nonneg_measure ... := by
  set p := (μ C).toReal with hp_def

  -- Step 1: p ∈ (0, 1]
  have hp_pos : 0 < p := by
    rw [hp_def]
    exact ENNReal.toReal_pos hC_pos.ne' (measure_ne_top μ C)

  have hp_le_one : p ≤ 1 := by
    rw [hp_def]
    calc (μ C).toReal
        ≤ (μ Set.univ).toReal := by
          apply ENNReal.toReal_mono (measure_ne_top μ Set.univ)
          exact measure_mono (Set.subset_univ C)
      _ = 1 := by simp [measure_univ]

  -- Step 2: log(1/p) = -log(p) ≥ 0 when p ≤ 1
  have h_log_inv_nonneg : 0 ≤ Real.log p⁻¹ := by
    rw [Real.log_inv]
    exact neg_nonneg.mpr (Real.log_nonpos hp_pos.le hp_le_one)

  -- Step 3: Product of positive and non-negative is non-negative
  exact mul_nonneg hp_pos.le h_log_inv_nonneg
```

### Key Mathlib Lemmas

```lean
ENNReal.toReal_pos : x ≠ 0 → x ≠ ⊤ → 0 < x.toReal
ENNReal.toReal_mono : x ≠ ⊤ → x ≤ y → x.toReal ≤ y.toReal
MeasureTheory.measure_ne_top : μ s ≠ ⊤
MeasureTheory.measure_mono : s ⊆ t → μ s ≤ μ t
Real.log_inv : log (x⁻¹) = -log x
Real.log_nonpos : 0 < x → x ≤ 1 → log x ≤ 0
mul_nonneg : 0 ≤ a → 0 ≤ b → 0 ≤ a * b
```

### Difficulty Assessment
EASY - Direct application of log and measure properties.

---

## Theorem 3: mutual_info_nonneg

### Statement
```lean
theorem mutual_info_nonneg
    {n : ℕ} (hn : 0 < n)
    (p : Fin n → NNReal)
    (hp_sum : ∑ i, (p i : ℝ) = 1)
    (C : Set (Fin n))
    (hC_nonempty : C.Nonempty)
    (hC_proper : C ≠ Set.univ) :
    0 ≤ shannonEntropy p - conditionalEntropy p C
```

### Proof Strategy

With the corrected definition, reduce to `info_gain_nonneg_discrete`.

```lean
theorem mutual_info_nonneg ... := by
  -- First establish that P(C) > 0 from hC_nonempty
  have hC_prob : 0 < ∑ i ∈ C.toFinite.toFinset, (p i : ℝ) := by
    -- At least one element in C, so sum ≥ p(that element) ≥ 0
    -- Need stronger: some element has positive probability
    -- This follows if p is a proper distribution on Fin n
    obtain ⟨c, hc⟩ := hC_nonempty
    by_cases hp_c : (p c : ℝ) = 0
    · -- If p(c) = 0, need to find another element with positive prob
      -- Since ∑ p = 1 and not all elements are in C (hC_proper),
      -- and C is nonempty... this requires more careful analysis
      sorry
    · -- p(c) > 0
      apply lt_of_lt_of_le (NNReal.coe_pos.mpr (zero_lt_iff.mpr (NNReal.coe_ne_zero.mp hp_c)))
      exact Finset.single_le_sum (fun i _ => NNReal.coe_nonneg _)
        (Set.Finite.mem_toFinset C.toFinite hc)

  exact info_gain_nonneg_discrete hn p hp_sum C hC_nonempty hC_prob
```

### Difficulty Assessment
MEDIUM - Case analysis on probability support.

---

## Theorem 4: coec_info_gain

### Statement
```lean
theorem coec_info_gain
    {n : ℕ} (hn : 0 < n)
    {m : ℕ}
    (state_dist : Fin n → NNReal)
    (hstate_sum : ∑ i, (state_dist i : ℝ) = 1)
    (constraints : Fin m → Set (Fin n))
    (hC_valid : ∀ j, (constraints j).Nonempty)
    (hC_prob : ∀ j, 0 < ∑ i ∈ (constraints j).toFinite.toFinset, (state_dist i : ℝ)) :
    ∀ j, 0 ≤ shannonEntropy state_dist - conditionalEntropy state_dist (constraints j)
```

### Proof Strategy

Direct application of `info_gain_nonneg_discrete` for each constraint.

```lean
theorem coec_info_gain ... := by
  intro j
  exact info_gain_nonneg_discrete hn state_dist hstate_sum
    (constraints j) (hC_valid j) (hC_prob j)
```

### Difficulty Assessment
EASY - Direct application of theorem 1.

---

## Mathematical Background

### Why the Corrected Definition Works

The key identity is the **chain rule for entropy**:

$$H(X) = H(X|C) + I(X; C)$$

Where:
- $H(X|C) = P(C) \cdot H(X|X \in C) + P(\bar{C}) \cdot H(X|X \notin C)$ (our corrected definition)
- $I(X; C) = H(C) = -P(C)\log P(C) - P(\bar{C})\log P(\bar{C})$ (binary entropy of C)

Since binary entropy is always non-negative:

$$H(X) - H(X|C) = I(X; C) = H(C) \geq 0$$

### Why the Old Definition Failed

The old definition computed $H(X|X \in C)$ directly, which can exceed $H(X)$ when:
- The original distribution is concentrated on a few states
- C selects the low-probability states
- Renormalizing spreads probability more uniformly → higher entropy

---

## Tactics Reference

| Tactic | Purpose | Example |
|--------|---------|---------|
| `unfold` | Expand definition | `unfold conditionalEntropy entropyOnSet` |
| `set` | Name an expression | `set p_C := ∑ i ∈ C.toFinite.toFinset, (p i : ℝ)` |
| `calc` | Chain of equalities | Multi-step entropy decomposition |
| `simp` | Simplification | `simp [measure_univ]` |
| `exact` | Provide exact proof | `exact mul_nonneg ...` |
| `apply` | Apply lemma | `apply Finset.sum_nonneg` |
| `by_cases` | Case split | `by_cases hp_c : (p c : ℝ) = 0` |

---

## Summary

| Theorem | Difficulty | Key Approach |
|---------|------------|--------------|
| `info_gain_nonneg_discrete` | MEDIUM | Chain rule + binary entropy ≥ 0 |
| `info_gain_nonneg_measure` | EASY | Direct log properties |
| `mutual_info_nonneg` | MEDIUM | Reduce to theorem 1 |
| `coec_info_gain` | EASY | Direct application of theorem 1 |

With the corrected `conditionalEntropy` definition, all theorems are now mathematically valid and should be provable using standard information theory results.
