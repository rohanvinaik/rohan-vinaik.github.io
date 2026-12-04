# Context for Proof 03: Lyapunov Convergence for COEC Systems

## Aristotle Run Status (2026-01-10)
- **`lyapunov_nonneg`**: ✓ PROVEN (use `lyapunovFunction_nonneg` from COEC_Shared)
- **`lyapunov_zero_iff_satisfies`**: ✓ PROVEN by Aristotle
- **`lyapunov_convergence`**: ⚠️ NEGATED (missing FlowProperty hypotheses)
- **`lyapunov_tends_to_zero`**: ⚠️ NEGATED (same issue)
- **`satisfying_set_asymptotically_stable`**: ⚠️ NEGATED (same issue)

## CRITICAL: FlowProperty Requirements

Aristotle's "negation" of the convergence theorems means they are **FALSE as originally stated**.
The original theorems were missing necessary hypotheses about the flow dynamics.

**Required Hypotheses (now added):**
```lean
-- From COEC_Shared.lean
structure FlowProperty {Ω : Type*} (flow : ℝ → Ω → Ω) : Prop where
  semigroup : ∀ s t ω, flow (s + t) ω = flow s (flow t ω)
  identity : ∀ ω, flow 0 ω = ω

-- Additional requirements for convergence theorems:
(hflow_prop : FlowProperty flow)                           -- Flow is a semigroup
(hflow_cont : Continuous (fun p : ℝ × Ω => flow p.1 p.2))  -- Joint continuity
(hΩ_sat_inv : ∀ ω ∈ Ω_sat, ∀ t ≥ 0, flow t ω ∈ Ω_sat)    -- Forward invariance
(hV_cont : Continuous V)                                   -- Lyapunov fn continuous
```

Without these, a "flow" could be discontinuous, non-semigroup, or map points OUT of Ω_sat,
making convergence impossible.

---

## Definitions (from COEC_Shared.lean)

```lean
noncomputable def lyapunovFunction {n : ℕ} {Ω : Type*}
    (constraints : Fin n → (Ω → ℝ))
    (thresholds : Fin n → ℝ)
    (weights : Fin n → NNReal)
    (ω : Ω) : ℝ :=
  ∑ i : Fin n, (weights i : ℝ) * (max 0 (thresholds i - constraints i ω))^2

def satisfyingSet {n : ℕ} {Ω : Type*}
    (constraints : Fin n → (Ω → ℝ))
    (thresholds : Fin n → ℝ) : Set Ω :=
  {ω | ∀ i, constraints i ω ≥ thresholds i}
```

---

## Theorem 1: lyapunov_nonneg (PROVEN)

### Statement
```lean
theorem lyapunov_nonneg {n : ℕ} {Ω : Type*}
    (constraints : Fin n → (Ω → ℝ))
    (thresholds : Fin n → ℝ)
    (weights : Fin n → NNReal)
    (ω : Ω) :
    0 ≤ lyapunovFunction constraints thresholds weights ω
```

### Proof
This is proven in COEC_Shared.lean. Use:
```lean
theorem lyapunov_nonneg ... := by
  exact lyapunovFunction_nonneg constraints thresholds weights ω
```

---

## Theorem 2: lyapunov_zero_iff_satisfies (PROVEN)

### Statement
```lean
theorem lyapunov_zero_iff_satisfies {n : ℕ} {Ω : Type*}
    (constraints : Fin n → (Ω → ℝ))
    (thresholds : Fin n → ℝ)
    (weights : Fin n → NNReal)
    (hweights_pos : ∀ i, 0 < weights i)
    (ω : Ω) :
    lyapunovFunction constraints thresholds weights ω = 0 ↔
    ω ∈ satisfyingSet constraints thresholds
```

### Proof Strategy

**Forward direction (V = 0 → ω ∈ Ω_sat):**
1. Sum of non-negative terms = 0 implies each term = 0
2. Since weights > 0, each (max 0 (θᵢ - cᵢ(ω)))² = 0
3. So max(0, θᵢ - cᵢ(ω)) = 0, meaning θᵢ - cᵢ(ω) ≤ 0
4. Therefore cᵢ(ω) ≥ θᵢ

**Backward direction (ω ∈ Ω_sat → V = 0):**
1. If cᵢ(ω) ≥ θᵢ for all i, then θᵢ - cᵢ(ω) ≤ 0
2. So max(0, θᵢ - cᵢ(ω)) = 0 for all i
3. Sum of zeros is 0

### Key Mathlib Lemmas
```lean
Finset.sum_eq_zero_iff_of_nonneg : (∀ x ∈ s, 0 ≤ f x) →
    (∑ x ∈ s, f x = 0 ↔ ∀ x ∈ s, f x = 0)
mul_eq_zero : a * b = 0 ↔ a = 0 ∨ b = 0
sq_eq_zero : a^2 = 0 ↔ a = 0
max_eq_left : b ≤ a → max a b = a
```

---

## Theorem 3: lyapunov_convergence (WITH FlowProperty)

### UPDATED Statement (with required hypotheses)
```lean
theorem lyapunov_convergence
    {n : ℕ}
    {Ω : Type*} [TopologicalSpace Ω] [MetricSpace Ω] [CompactSpace Ω]
    (constraints : Fin n → (Ω → ℝ))
    (thresholds : Fin n → ℝ)
    (weights : Fin n → NNReal)
    (hweights_pos : ∀ i, 0 < weights i)
    (flow : ℝ → Ω → Ω)
    -- REQUIRED: Flow properties (without these, theorem is FALSE)
    (hflow_prop : FlowProperty flow)
    (hflow_cont : Continuous (fun p : ℝ × Ω => flow p.1 p.2))
    (V : Ω → ℝ := lyapunovFunction constraints thresholds weights)
    (Ω_sat : Set Ω := satisfyingSet constraints thresholds)
    -- REQUIRED: Forward invariance of Ω_sat
    (hΩ_sat_inv : ∀ ω ∈ Ω_sat, ∀ t ≥ 0, flow t ω ∈ Ω_sat)
    -- REQUIRED: V continuous
    (hV_cont : Continuous V)
    -- Strict decrease outside Ω_sat
    (hV_decreasing : ∀ ω, ω ∉ Ω_sat → ∀ t > 0, V (flow t ω) < V ω) :
    ∀ ω₀, ∃ T, ∀ t ≥ T, flow t ω₀ ∈ Ω_sat
```

### Proof Strategy (LaSalle's Invariance Principle)

1. **V bounded below:** `lyapunov_nonneg` gives V(ω) ≥ 0 for all ω
2. **V decreasing:** `hV_decreasing` gives V(flow t ω) < V(ω) outside Ω_sat
3. **Monotone convergence:** V(flow t ω₀) converges to some L ≥ 0
4. **LaSalle's principle:** The ω-limit set is contained in {V = L}
5. **Only invariant set is Ω_sat:** On ω-limit set, dV/dt = 0, but dV/dt < 0 outside Ω_sat
6. **Conclude:** L = 0 and trajectory converges to Ω_sat

---

## Theorems 4-5: lyapunov_tends_to_zero and satisfying_set_asymptotically_stable

These follow from `lyapunov_convergence` but require the same FlowProperty hypotheses.

See the updated proof_03.lean for full statements with all required hypotheses.

---

## Key Mathlib Lemmas

```lean
-- From COEC_Shared.lean
FlowProperty.semigroup : ∀ s t ω, flow (s + t) ω = flow s (flow t ω)
FlowProperty.identity : ∀ ω, flow 0 ω = ω
lyapunovFunction_nonneg : 0 ≤ lyapunovFunction constraints thresholds weights ω

-- Filter and limits
Filter.Tendsto : (α → β) → Filter α → Filter β → Prop
Filter.atTop : Filter ℕ  -- or Filter ℝ
Metric.tendsto_atTop : Tendsto f atTop (𝓝 a) ↔ ∀ ε > 0, ∃ N, ∀ n ≥ N, dist (f n) a < ε

-- Compactness
CompactSpace.isCompact_univ : IsCompact (Set.univ : Set Ω)
```

---

## Difficulty Summary

| Theorem | Difficulty | Status |
|---------|------------|--------|
| `lyapunov_nonneg` | EASY | ✓ In COEC_Shared |
| `lyapunov_zero_iff_satisfies` | MEDIUM | ✓ Proven |
| `lyapunov_convergence` | HARD | Needs LaSalle infrastructure |
| `lyapunov_tends_to_zero` | MEDIUM | Follows from convergence |
| `satisfying_set_asymptotically_stable` | HARD | Needs ε-δ + convergence |

**Key Lesson:** Flow-based theorems REQUIRE explicit FlowProperty hypotheses.
Without them, the theorems are provably false (Aristotle found counterexamples).
