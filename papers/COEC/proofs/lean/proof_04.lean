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

/-
When constraints restrict a probability distribution, information gain is non-negative:
H(S) - H(S|C) ≥ 0, where H is Shannon entropy.

This is a fundamental result from information theory: conditioning can only
reduce entropy (uncertainty). The gap ΔI = H(S) - H(S|C) represents the
information gained by applying the constraint.
-/
set_option maxHeartbeats 800000 in
theorem info_gain_nonneg_discrete
    {n : ℕ} (hn : 0 < n)
    (p : Fin n → NNReal)
    (hp_sum : ∑ i, (p i : ℝ) = 1)
    (C : Set (Fin n))
    (hC_nonempty : C.Nonempty)
    (hC_prob : 0 < ∑ i ∈ C.toFinite.toFinset, (p i : ℝ)) :
    0 ≤ shannonEntropy p - conditionalEntropy p C := by
  unfold shannonEntropy conditionalEntropy entropyOnSet;
  field_simp;
  split_ifs <;> simp_all +decide [ ← Finset.sum_div _ _ _ ];
  · simp_all +decide [ Finset.compl_eq_univ_sdiff ];
    simp_all +decide [ sub_eq_zero ];
    rw [ ← ‹1 = ∑ x ∈ C.toFinset, ( p x : ℝ ) › ] ; norm_num [ Finset.sum_ite ];
    refine' Finset.sum_le_sum_of_subset_of_nonneg _ _;
    · intro x hx; contrapose! hp_sum; simp_all +decide [ Finset.sum_eq_zero_iff_of_nonneg ] ;
      rw [ ← Finset.sum_sdiff ( Finset.subset_univ C.toFinset ) ];
      exact ne_of_gt ( lt_add_of_pos_left _ ( lt_of_lt_of_le ( by positivity ) ( Finset.single_le_sum ( fun a _ => by positivity ) ( Finset.mem_sdiff.mpr ⟨ Finset.mem_univ x, by aesop ⟩ ) ) ) );
    · aesop;
  · simp_all +decide [ Finset.sum_comm, Finset.mul_sum _ _ _, div_eq_mul_inv, mul_assoc, mul_comm, mul_left_comm, Finset.sum_mul _ _ _ ];
    simp_all +decide [ ← mul_assoc, ← Finset.mul_sum _ _ _, ← Finset.sum_mul, ← Finset.sum_comm ];
    rw [ ← Finset.sum_sdiff ( Finset.subset_univ C.toFinset ) ];
    gcongr;
    · refine' Finset.sum_le_sum fun i hi => _;
      split_ifs <;> simp_all +decide [ Finset.compl_eq_univ_sdiff ];
      gcongr;
      field_simp;
      rw [ le_div_iff₀ ] <;> norm_num;
      · exact Finset.sum_nonneg fun _ _ => NNReal.coe_nonneg _;
      · exact lt_of_le_of_ne ( hp_sum ▸ Finset.sum_le_sum_of_subset_of_nonneg ( Finset.subset_univ _ ) fun _ _ _ => NNReal.coe_nonneg _ ) fun h => ‹¬1 - ∑ x ∈ C.toFinset, ( p x : ℝ ) = 0› ( by linarith );
    · split_ifs <;> simp_all +decide [ ← NNReal.coe_le_coe ];
      exact mul_le_mul_of_nonneg_left ( Real.log_le_log ( by positivity ) ( le_mul_of_one_le_right ( by positivity ) ( by rw [ inv_eq_one_div, le_div_iff₀ ( by positivity ) ] ; linarith [ show ( ∑ i ∈ C.toFinset, ( p i : ℝ ) ) ≤ 1 from hp_sum ▸ Finset.sum_le_sum_of_subset_of_nonneg ( Finset.subset_univ _ ) fun _ _ _ => by positivity ] ) ) ) ( by positivity )

/-
Measure-theoretic version: entropy of a probability measure is non-negative
when the measure is restricted to a measurable subset with positive measure.
-/
theorem info_gain_nonneg_measure
    {Ω : Type*} [MeasurableSpace Ω]
    (μ : Measure Ω) [IsProbabilityMeasure μ]
    (C : Set Ω) (hC : MeasurableSet C) (hC_pos : 0 < μ C) :
    0 ≤ (μ C).toReal * Real.log (μ C).toReal⁻¹ := by
  exact mul_nonneg ( ENNReal.toReal_nonneg ) ( Real.log_nonneg ( by rw [ inv_eq_one_div, le_div_iff₀ ( ENNReal.toReal_pos hC_pos.ne' ( MeasureTheory.measure_ne_top _ _ ) ) ] ; linarith [ show ( μ C |> ENNReal.toReal ) ≤ 1 by exact ENNReal.toReal_le_of_le_ofReal zero_le_one ( by exact le_trans ( MeasureTheory.measure_mono ( Set.subset_univ _ ) ) ( by simp +decide ) ) ] ) )

/-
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
  by_contra! h_contra;
  convert info_gain_nonneg_discrete hn p hp_sum C hC_nonempty ?_ using 1;
  · grind;
  · contrapose! h_contra;
    unfold shannonEntropy conditionalEntropy; simp_all +decide [ Finset.sum_eq_zero_iff_of_nonneg ] ;
    rw [ le_antisymm h_contra ( Finset.sum_nonneg fun _ _ => NNReal.coe_nonneg _ ) ] ; norm_num [ entropyOnSet ];
    split_ifs <;> simp_all +decide [ Finset.compl_eq_univ_sdiff ];
    · linarith [ show ( ∑ x ∈ C.toFinset, ( p x : ℝ ) ) ≥ 0 by exact Finset.sum_nonneg fun _ _ => NNReal.coe_nonneg _ ];
    · simp_all +decide [ le_antisymm h_contra ( Finset.sum_nonneg fun _ _ => NNReal.coe_nonneg _ ) ];
      exact Finset.sum_nonpos fun i hi => by split_ifs <;> simpa [ * ] using mul_nonpos_of_nonneg_of_nonpos ( NNReal.coe_nonneg _ ) ( Real.log_nonpos ( by positivity ) ( hp_sum ▸ Finset.single_le_sum ( fun a _ => NNReal.coe_nonneg ( p a ) ) ( Finset.mem_univ i ) ) ) ;

/-! ## Connection to COEC Framework -/

/-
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
  intros j
  apply info_gain_nonneg_discrete hn state_dist hstate_sum (constraints j) (hC_valid j) (hC_prob j)