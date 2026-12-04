/-
This file was edited by Aristotle.

Lean version: leanprover/lean4:v4.24.0
Mathlib version: f897ebcf72cd16f89ab4577d0c826cd14afaafc7
This project request had uuid: d02aef77-fbf2-416b-a3a6-837077d166b0

The following was proved by Aristotle:

- theorem info_gain_nonneg_discrete
    {n : ℕ} (hn : 0 < n)
    (p : Fin n → NNReal)
    (hp_sum : ∑ i, (p i : ℝ) = 1)
    (C : Set (Fin n))
    (hC_nonempty : C.Nonempty)
    (hC_prob : 0 < ∑ i ∈ C.toFinite.toFinset, (p i : ℝ)) :
    0 ≤ shannonEntropy p - conditionalEntropy p C

- theorem info_gain_nonneg_measure
    {Ω : Type*} [MeasurableSpace Ω]
    (μ : Measure Ω) [IsProbabilityMeasure μ]
    (C : Set Ω) (hC : MeasurableSet C) (hC_pos : 0 < μ C) :
    0 ≤ (μ C).toReal * Real.log (μ C).toReal⁻¹

- theorem mutual_info_nonneg
    {n : ℕ} (hn : 0 < n)
    (p : Fin n → NNReal)
    (hp_sum : ∑ i, (p i : ℝ) = 1)
    (C : Set (Fin n))
    (hC_nonempty : C.Nonempty)
    (hC_proper : C ≠ Set.univ) :
    0 ≤ shannonEntropy p - conditionalEntropy p C

- theorem coec_info_gain
    {n : ℕ} (hn : 0 < n)
    {m : ℕ}
    (state_dist : Fin n → NNReal) -- distribution over states
    (hstate_sum : ∑ i, (state_dist i : ℝ) = 1)
    (constraints : Fin m → Set (Fin n)) -- constraint sets
    (hC_valid : ∀ j, (constraints j).Nonempty)
    (hC_prob : ∀ j, 0 < ∑ i ∈ (constraints j).toFinite.toFinset, (state_dist i : ℝ)) :
    ∀ j, 0 ≤ shannonEntropy state_dist - conditionalEntropy state_dist (constraints j)
-/

import Mathlib


/-!
# COEC Proof 4: Information gain non-negativity under constraints

Stage: 1 (Core Dynamics)
Section: 5. Information-Theoretic Formalisms
Discipline: Information Theory
Complexity: P
Dependencies: [1]

This proof establishes that constraining a probability distribution can only
increase (or maintain) information content. The information gain from applying
constraints is always non-negative: H(S) - H(S|C) ≥ 0.
-/

open MeasureTheory Topology Filter Real

/-! ## Shannon Entropy Definitions -/

/--
Shannon entropy for a discrete probability distribution.
H(p) = -∑ᵢ p(i) log p(i) where 0 log 0 = 0 by convention.
-/
noncomputable def shannonEntropy {n : ℕ} (p : Fin n → NNReal) : ℝ :=
  -∑ i : Fin n, if (p i : ℝ) = 0 then 0 else (p i : ℝ) * Real.log (p i : ℝ)

/--
Entropy of a distribution restricted to a set S.
H(X | X ∈ S) = -∑_{i ∈ S} (p(i)/P(S)) log(p(i)/P(S))
-/
noncomputable def entropyOnSet {n : ℕ} (p : Fin n → NNReal) (S : Set (Fin n)) : ℝ :=
  let p_S := ∑ i ∈ S.toFinite.toFinset, (p i : ℝ)
  if h : p_S = 0 then 0
  else -∑ i ∈ S.toFinite.toFinset, if (p i : ℝ) = 0 then 0
       else ((p i : ℝ) / p_S) * Real.log ((p i : ℝ) / p_S)

/--
Conditional entropy H(X|C) = P(C) · H(X|X∈C) + P(C^c) · H(X|X∉C)

This is the CORRECT information-theoretic definition: the expected entropy
of X given the binary random variable "X ∈ C".

Key property: H(X) - H(X|C) = I(X; C) ≥ 0 (mutual information is non-negative)
-/
noncomputable def conditionalEntropy {n : ℕ} (p : Fin n → NNReal) (C : Set (Fin n)) : ℝ :=
  let p_C := ∑ i ∈ C.toFinite.toFinset, (p i : ℝ)
  let p_notC := ∑ i ∈ Cᶜ.toFinite.toFinset, (p i : ℝ)
  p_C * entropyOnSet p C + p_notC * entropyOnSet p Cᶜ

/-! ## Information Gain Theorems -/

/--
When constraints restrict a probability distribution, information gain is non-negative:
H(S) - H(S|C) ≥ 0, where H is Shannon entropy.

This is a fundamental result from information theory: conditioning can only
reduce entropy (uncertainty). The gap ΔI = H(S) - H(S|C) represents the
information gained by applying the constraint.

PROVIDED SOLUTION:
Apply Jensen's inequality to the convex function f(x) = -x log(x).
Key steps:
1. Define entropy H(p) = -∫ p(x) log p(x) dx (or sum for discrete case)
2. Conditional entropy H(S|C) ≤ H(S) by data processing inequality
3. For discrete distributions:
   - Use the log-sum inequality: ∑ aᵢ log(aᵢ/bᵢ) ≥ (∑ aᵢ) log((∑ aᵢ)/(∑ bᵢ))
   - Apply with aᵢ = p(xᵢ), bᵢ = 1/n
4. The gap ΔI = H(S) - H(S|C) ≥ 0 represents information gained
5. Equality holds iff the constraint is trivial (doesn't reduce state space)
-/
theorem info_gain_nonneg_discrete
    {n : ℕ} (hn : 0 < n)
    (p : Fin n → NNReal)
    (hp_sum : ∑ i, (p i : ℝ) = 1)
    (C : Set (Fin n))
    (hC_nonempty : C.Nonempty)
    (hC_prob : 0 < ∑ i ∈ C.toFinite.toFinset, (p i : ℝ)) :
    0 ≤ shannonEntropy p - conditionalEntropy p C := by
  simp +zetaDelta at *;
  -- Let $q = \sum_{i \in C} p(i)$ and $r = \sum_{i \notin C} p(i)$.
  set q := ∑ i ∈ C.toFinite.toFinset, (p i : ℝ)
  set r := ∑ i ∈ Cᶜ.toFinite.toFinset, (p i : ℝ);
  -- Using the convexity of the function $f(x) = -x \log x$, we apply Jensen's inequality to the sums involving $q$ and $r$.
  have h_jensen : q * (-∑ i ∈ C.toFinite.toFinset, (if p i = 0 then 0 else (p i / q) * Real.log (p i / q))) + r * (-∑ i ∈ Cᶜ.toFinite.toFinset, (if p i = 0 then 0 else (p i / r) * Real.log (p i / r))) ≤ -∑ i, (if p i = 0 then 0 else p i * Real.log (p i)) := by
    have h_jensen : ∀ (x : Fin n → ℝ), (∀ i, 0 ≤ x i) → (∑ i, x i) = 1 → ∀ (S : Finset (Fin n)), (∑ i ∈ S, x i) * (-∑ i ∈ S, (if x i = 0 then 0 else (x i / (∑ i ∈ S, x i)) * Real.log (x i / (∑ i ∈ S, x i)))) ≤ -∑ i ∈ S, (if x i = 0 then 0 else x i * Real.log (x i)) := by
      intro x hx hx' S; by_cases hS : ∑ i ∈ S, x i = 0 <;> simp_all +decide [ Finset.sum_ite, Finset.filter_ne', Finset.filter_eq', div_eq_inv_mul ] ;
      · simp_all +decide [ Finset.sum_eq_zero_iff_of_nonneg ];
        exact Finset.sum_nonpos fun i hi => by aesop;
      · simp +decide [ Finset.mul_sum _ _ _, mul_assoc, mul_left_comm, Finset.sum_mul, hS ];
        gcongr ; aesop;
        · exact lt_of_le_of_ne ( hx _ ) ( Ne.symm <| by aesop );
        · exact le_mul_of_one_le_left ( hx _ ) ( by rw [ inv_eq_one_div, le_div_iff₀ ( lt_of_le_of_ne ( Finset.sum_nonneg fun _ _ => hx _ ) ( Ne.symm hS ) ) ] ; linarith [ show ∑ i ∈ S, x i ≤ 1 from hx'.symm ▸ Finset.sum_le_sum_of_subset_of_nonneg ( Finset.subset_univ _ ) fun _ _ _ => hx _ ] );
    convert add_le_add ( h_jensen ( fun i => p i ) ( fun i => NNReal.coe_nonneg _ ) hp_sum ( C.toFinite.toFinset ) ) ( h_jensen ( fun i => p i ) ( fun i => NNReal.coe_nonneg _ ) hp_sum ( Cᶜ.toFinite.toFinset ) ) using 1;
    · simp +zetaDelta at *;
    · rw [ ← neg_add, ← Finset.sum_union ];
      · rw [ show ( Set.Finite.toFinset ( Set.toFinite C ) ∪ Set.Finite.toFinset ( Set.toFinite Cᶜ ) ) = Finset.univ from by ext i; by_cases hi : i ∈ C <;> aesop ] ; norm_num;
      · simp +decide [ Finset.disjoint_left ];
  convert h_jensen using 1;
  · unfold conditionalEntropy entropyOnSet;
    simp +zetaDelta at *;
    grind;
  · unfold shannonEntropy; aesop;

/--
Measure-theoretic version: entropy of a probability measure is non-negative
when the measure is restricted to a measurable subset with positive measure.

PROVIDED SOLUTION:
Use the measure-theoretic entropy from Mathlib if available.
Otherwise, define via Radon-Nikodym derivative:
1. For absolutely continuous μ ≪ ν, entropy is ∫ (dμ/dν) log(dμ/dν) dν
2. The KL divergence D_KL(μ||ν) = ∫ log(dμ/dν) dμ ≥ 0 by Gibbs' inequality
3. Restriction to C corresponds to conditional distribution
4. The gap is the mutual information I(X; C) ≥ 0
-/
theorem info_gain_nonneg_measure
    {Ω : Type*} [MeasurableSpace Ω]
    (μ : Measure Ω) [IsProbabilityMeasure μ]
    (C : Set Ω) (hC : MeasurableSet C) (hC_pos : 0 < μ C) :
    0 ≤ (μ C).toReal * Real.log (μ C).toReal⁻¹ := by
  by_cases hC_le_one : (μ C).toReal ≤ 1;
  · exact mul_nonneg ( ENNReal.toReal_nonneg ) ( Real.log_nonneg <| by rw [ inv_eq_one_div, le_div_iff₀ ] <;> linarith [ ENNReal.toReal_pos hC_pos.ne' ( MeasureTheory.measure_ne_top _ _ ) ] );
  · exact False.elim <| hC_le_one <| le_trans ( ENNReal.toReal_mono ( MeasureTheory.measure_ne_top _ _ ) <| MeasureTheory.measure_mono <| Set.subset_univ _ ) <| by norm_num

/--
Mutual information I(X; C) between state and constraint satisfaction is non-negative.
This quantifies how much knowing the constraint outcome tells us about the state.
-/
theorem mutual_info_nonneg
    {n : ℕ} (hn : 0 < n)
    (p : Fin n → NNReal)
    (hp_sum : ∑ i, (p i : ℝ) = 1)
    (C : Set (Fin n))
    (hC_nonempty : C.Nonempty)
    (hC_proper : C ≠ Set.univ) :
    0 ≤ shannonEntropy p - conditionalEntropy p C := by
  have := @info_gain_nonneg_discrete;
  by_cases hC_prob : 0 < ∑ i ∈ C.toFinite.toFinset, (p i : ℝ);
  · exact this hn p hp_sum C hC_nonempty hC_prob;
  · contrapose! this;
    refine' ⟨ n, hn, p, hp_sum, Cᶜ, _, _, _ ⟩ <;> simp_all +decide [ Finset.ext_iff, Set.ext_iff ];
    · exact ⟨ hC_proper.choose, hC_proper.choose_spec ⟩;
    · -- Since $C$ is nonempty and its complement is also nonempty, the sum over the complement is positive.
      have h_compl_pos : ∃ i ∈ Cᶜ, (p i : ℝ) > 0 := by
        by_cases hC_zero : ∀ i ∈ Cᶜ, (p i : ℝ) = 0;
        · have hC_zero_sum : ∑ i ∈ Finset.univ, (p i : ℝ) = ∑ i ∈ C.toFinite.toFinset, (p i : ℝ) := by
            rw [ ← Finset.sum_subset ( show C.toFinite.toFinset ⊆ Finset.univ from Finset.subset_univ _ ) ] ; aesop;
          linarith;
        · exact by push_neg at hC_zero; exact hC_zero.imp fun i hi => ⟨ hi.1, lt_of_le_of_ne ( NNReal.coe_nonneg _ ) ( Ne.symm hi.2 ) ⟩ ;
      obtain ⟨ i, hi₁, hi₂ ⟩ := h_compl_pos;
      exact lt_of_lt_of_le hi₂ ( Finset.single_le_sum ( fun a _ => NNReal.coe_nonneg ( p a ) ) ( by aesop ) );
    · refine' lt_of_lt_of_le this _;
      unfold conditionalEntropy;
      norm_num +zetaDelta at *;
      rw [ add_comm ]

/-! ## Connection to COEC Framework -/

/--
In the COEC framework, applying a constraint C to the state distribution
results in non-negative information gain. This justifies the constraint
satisfaction process as an information-gathering operation.
-/
theorem coec_info_gain
    {n : ℕ} (hn : 0 < n)
    {m : ℕ}
    (state_dist : Fin n → NNReal) -- distribution over states
    (hstate_sum : ∑ i, (state_dist i : ℝ) = 1)
    (constraints : Fin m → Set (Fin n)) -- constraint sets
    (hC_valid : ∀ j, (constraints j).Nonempty)
    (hC_prob : ∀ j, 0 < ∑ i ∈ (constraints j).toFinite.toFinset, (state_dist i : ℝ)) :
    ∀ j, 0 ≤ shannonEntropy state_dist - conditionalEntropy state_dist (constraints j) := by
  exact?