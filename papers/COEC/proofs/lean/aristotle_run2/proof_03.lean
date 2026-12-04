import Mathlib

/-!
# COEC Proof 3: Lyapunov convergence for COEC systems

Stage: 2 (Convergence)
Section: 4. Lyapunov Theory for Constraint Satisfaction
Discipline: Control Theory
Complexity: P
Dependencies: [1, 2]

This proof establishes that COEC systems converge to the constraint-satisfying
set using Lyapunov stability theory. The Lyapunov function V_C measures the
weighted sum of squared constraint violations.

## Key Requirement for Aristotle
The flow-based theorems REQUIRE explicit hypotheses:
1. Flow semigroup property: flow (s + t) = flow s ∘ flow t
2. Flow identity: flow 0 = id
3. Flow continuity: Continuous (uncurry flow)
4. Ω_sat invariance: flow preserves the satisfying set
5. V continuity: Lyapunov function is continuous

Without these, the theorems are FALSE (as Aristotle correctly identified).

## Note on TopologicalSpace
The original theorems listed both `[TopologicalSpace Ω]` and `[MetricSpace Ω]` as instance
arguments. Since `MetricSpace` already provides a `TopologicalSpace` instance, listing both
creates a type class diamond that makes proofs involving `dist` and `Continuous` incompatible.
The `[TopologicalSpace Ω]` has been removed; `MetricSpace Ω` provides the topology.
-/

open MeasureTheory Topology Filter Real

/-! ## Inline Definitions (from COEC_Shared.lean) -/

/-- Standard properties required for a continuous dynamical system flow -/
structure FlowProperty {Ω : Type*} (flow : ℝ → Ω → Ω) : Prop where
  /-- Semigroup property: flow (s + t) = flow s ∘ flow t -/
  semigroup : ∀ s t ω, flow (s + t) ω = flow s (flow t ω)
  /-- Identity: flow 0 is the identity -/
  identity : ∀ ω, flow 0 ω = ω

/-- Lyapunov function for constraint satisfaction:
    V_C(ω) = Σᵢ wᵢ · max(0, θᵢ - cᵢ(ω))² -/
noncomputable def lyapunovFunction {n : ℕ} {Ω : Type*}
    (constraints : Fin n → (Ω → ℝ))
    (thresholds : Fin n → ℝ)
    (weights : Fin n → NNReal)
    (ω : Ω) : ℝ :=
  ∑ i : Fin n, (weights i : ℝ) * (max 0 (thresholds i - constraints i ω))^2

/-- The constraint-satisfying set Ω_{S|C} -/
def satisfyingSet {n : ℕ} {Ω : Type*}
    (constraints : Fin n → (Ω → ℝ))
    (thresholds : Fin n → ℝ) : Set Ω :=
  {ω | ∀ i, constraints i ω ≥ thresholds i}

/-- Lyapunov function is always non-negative -/
lemma lyapunovFunction_nonneg {n : ℕ} {Ω : Type*}
    (constraints : Fin n → (Ω → ℝ))
    (thresholds : Fin n → ℝ)
    (weights : Fin n → NNReal)
    (ω : Ω) :
    0 ≤ lyapunovFunction constraints thresholds weights ω := by
  unfold lyapunovFunction
  apply Finset.sum_nonneg
  intro i _
  apply mul_nonneg (NNReal.coe_nonneg _)
  apply sq_nonneg

/-! ## Supporting Lemmas -/

theorem lyapunov_nonneg
    {n : ℕ} {Ω : Type*}
    (constraints : Fin n → (Ω → ℝ))
    (thresholds : Fin n → ℝ)
    (weights : Fin n → NNReal)
    (ω : Ω) :
    0 ≤ lyapunovFunction constraints thresholds weights ω := by
  exact lyapunovFunction_nonneg constraints thresholds weights ω

theorem lyapunov_zero_iff_satisfies
    {n : ℕ} {Ω : Type*}
    (constraints : Fin n → (Ω → ℝ))
    (thresholds : Fin n → ℝ)
    (weights : Fin n → NNReal)
    (hweights_pos : ∀ i, 0 < weights i)
    (ω : Ω) :
    lyapunovFunction constraints thresholds weights ω = 0 ↔
    ω ∈ satisfyingSet constraints thresholds := by
  unfold lyapunovFunction satisfyingSet
  simp
  rw [Finset.sum_eq_zero_iff_of_nonneg]
  · simp_all +decide [pos_iff_ne_zero]
  · exact fun i _ => mul_nonneg (NNReal.coe_nonneg _) (sq_nonneg _)

/-! ## Main Lyapunov Convergence Theorem -/

/-
ORIGINAL STATEMENT (commented out — FALSE as stated):

The conclusion `∀ ω₀, ∃ T, ∀ t ≥ T, flow t ω₀ ∈ Ω_sat` claims the trajectory enters
the satisfying set in finite time. This is too strong: with only strict Lyapunov decrease,
the trajectory may converge asymptotically to Ω_sat without ever reaching it.

**Counterexample:** Let Ω = [0, 2], Ω_sat = [1, 2], V(x) = max(0, 1−x)²,
flow t x = 1 − (1−x)e^{−t}. Then V(flow t x) = (1−x)² e^{−2t} < V(x) for x < 1
and t > 0, but flow t x = 1 − (1−x)e^{−t} < 1 for all finite t.
All hypotheses (FlowProperty, continuity, forward invariance, strict decrease) are satisfied,
yet the trajectory starting at x = 0.5 never enters Ω_sat = [1, 2].

See `lyapunov_convergence` below for the corrected statement.
-/
/-
theorem lyapunov_convergence_original
    {n : ℕ}
    {Ω : Type*} [MetricSpace Ω] [CompactSpace Ω]
    (constraints : Fin n → (Ω → ℝ))
    (thresholds : Fin n → ℝ)
    (weights : Fin n → NNReal)
    (hweights_pos : ∀ i, 0 < weights i)
    (flow : ℝ → Ω → Ω)
    (hflow_prop : FlowProperty flow)
    (hflow_cont : Continuous (fun p : ℝ × Ω => flow p.1 p.2))
    (V : Ω → ℝ := lyapunovFunction constraints thresholds weights)
    (Ω_sat : Set Ω := satisfyingSet constraints thresholds)
    (hΩ_sat_inv : ∀ ω ∈ Ω_sat, ∀ t ≥ 0, flow t ω ∈ Ω_sat)
    (hV_cont : Continuous V)
    (hV_decreasing : ∀ ω, ω ∉ Ω_sat → ∀ t > 0, V (flow t ω) < V ω) :
    ∀ ω₀, ∃ T, ∀ t ≥ T, flow t ω₀ ∈ Ω_sat := by
  sorry
-/

/-! ## Helper lemmas for the corrected convergence proof -/

/-- V is monotone non-increasing along the flow trajectory. -/
lemma V_flow_antitone
    {Ω : Type*}
    (flow : ℝ → Ω → Ω)
    (hflow_prop : FlowProperty flow)
    (V : Ω → ℝ)
    (Ω_sat : Set Ω)
    (hΩ_sat_inv : ∀ ω ∈ Ω_sat, ∀ t ≥ 0, flow t ω ∈ Ω_sat)
    (hV_nonneg : ∀ ω, 0 ≤ V ω)
    (hV_zero_iff : ∀ ω, V ω = 0 ↔ ω ∈ Ω_sat)
    (hV_decreasing : ∀ ω, ω ∉ Ω_sat → ∀ t > 0, V (flow t ω) < V ω)
    (ω₀ : Ω) :
    ∀ s t : ℝ, 0 ≤ s → s ≤ t → V (flow t ω₀) ≤ V (flow s ω₀) := by
  intro s t hs ht
  have := hflow_prop.semigroup (t - s) s ω₀
  grind

/-- On the compact set {V ≥ ε}, the decrease V(ω) - V(flow 1 ω) has a positive lower bound. -/
lemma V_decrease_lower_bound
    {Ω : Type*} [TopologicalSpace Ω] [CompactSpace Ω]
    (flow : ℝ → Ω → Ω)
    (hflow_cont : Continuous (fun p : ℝ × Ω => flow p.1 p.2))
    (V : Ω → ℝ)
    (Ω_sat : Set Ω)
    (hV_cont : Continuous V)
    (hV_zero_iff : ∀ ω, V ω = 0 ↔ ω ∈ Ω_sat)
    (hV_decreasing : ∀ ω, ω ∉ Ω_sat → ∀ t > 0, V (flow t ω) < V ω)
    (ε : ℝ) (hε : 0 < ε)
    (hne : (V ⁻¹' (Set.Ici ε)).Nonempty) :
    ∃ δ > 0, ∀ ω, V ω ≥ ε → V ω - V (flow 1 ω) ≥ δ := by
  obtain ⟨ω₀, hω₀⟩ : ∃ ω₀, V ω₀ ≥ ε ∧ ∀ ω, V ω ≥ ε → V ω - V (flow 1 ω) ≥ V ω₀ - V (flow 1 ω₀) := by
    have h_compact : IsCompact {ω | V ω ≥ ε} := IsClosed.isCompact (isClosed_le continuous_const hV_cont)
    have h_continuous : ContinuousOn (fun ω => V ω - V (flow 1 ω)) {ω | V ω ≥ ε} :=
      ContinuousOn.sub hV_cont.continuousOn
        (hV_cont.comp_continuousOn (hflow_cont.comp_continuousOn (continuousOn_const.prodMk continuousOn_id)))
    exact h_compact.exists_isMinOn hne h_continuous
  exact ⟨V ω₀ - V (flow 1 ω₀),
    sub_pos.mpr (hV_decreasing ω₀ (by rintro h; linarith [(hV_zero_iff ω₀).2 h]) 1 zero_lt_one),
    hω₀.2⟩

/-- V along integer-time trajectory tends to 0. -/
lemma V_flow_nat_tends_zero
    {Ω : Type*} [TopologicalSpace Ω] [CompactSpace Ω]
    (flow : ℝ → Ω → Ω)
    (hflow_prop : FlowProperty flow)
    (hflow_cont : Continuous (fun p : ℝ × Ω => flow p.1 p.2))
    (V : Ω → ℝ)
    (Ω_sat : Set Ω)
    (hΩ_sat_inv : ∀ ω ∈ Ω_sat, ∀ t ≥ 0, flow t ω ∈ Ω_sat)
    (hV_cont : Continuous V)
    (hV_nonneg : ∀ ω, 0 ≤ V ω)
    (hV_zero_iff : ∀ ω, V ω = 0 ↔ ω ∈ Ω_sat)
    (hV_decreasing : ∀ ω, ω ∉ Ω_sat → ∀ t > 0, V (flow t ω) < V ω)
    (ω₀ : Ω) :
    Filter.Tendsto (fun n : ℕ => V (flow (↑n) ω₀)) Filter.atTop (nhds 0) := by
  by_contra h_nonzero
  obtain ⟨ε, hε⟩ : ∃ ε > 0, ∀ N : ℕ, ∃ n ≥ N, V (flow n ω₀) ≥ ε := by
    rw [Metric.tendsto_nhds] at h_nonzero
    simp +zetaDelta at *
    exact ⟨h_nonzero.choose, h_nonzero.choose_spec.1, fun N => by
      obtain ⟨n, hn₁, hn₂⟩ := h_nonzero.choose_spec.2 N
      exact ⟨n, hn₁, by linarith [abs_of_nonneg (hV_nonneg (flow n ω₀))]⟩⟩
  obtain ⟨δ, hδ_pos, hδ⟩ : ∃ δ > 0, ∀ ω, V ω ≥ ε → V ω - V (flow 1 ω) ≥ δ := by
    apply_rules [V_decrease_lower_bound]
    · linarith
    · exact Exists.elim (hε.2 0) fun n hn => ⟨_, hn.2⟩
  have h_induction : ∀ n : ℕ, V (flow n ω₀) ≥ ε →
      ∀ m ≥ n, V (flow m ω₀) ≤ V (flow n ω₀) - (m - n) * δ := by
    intro n hn m hm
    induction' hm with m hm ih
    · simp
    · have h_step : V (flow (m + 1) ω₀) ≤ V (flow m ω₀) - δ := by
        have h_step : V (flow m ω₀) ≥ ε := by
          have : ∀ k ≥ n, V (flow k ω₀) ≥ ε := by
            intro k hk
            obtain ⟨l, hl₁, hl₂⟩ := hε.2 k
            exact le_trans hl₂ (V_flow_antitone flow hflow_prop V Ω_sat hΩ_sat_inv hV_nonneg
              hV_zero_iff hV_decreasing ω₀ _ _ (Nat.cast_nonneg _) (Nat.cast_le.mpr hl₁))
          exact this m hm
        have := hδ (flow m ω₀) h_step
        rw [show flow (m + 1) ω₀ = flow 1 (flow m ω₀) by
          simpa [add_comm] using hflow_prop.semigroup 1 m ω₀]
        linarith
      norm_num at *; linarith
  obtain ⟨n, _, hn₂⟩ := hε.2 0
  obtain ⟨m, hm₁, _⟩ := hε.2 (n + ⌈(V (flow n ω₀)) / δ⌉₊ + 1)
  nlinarith [Nat.le_ceil (V (flow n ω₀) / δ), mul_div_cancel₀ (V (flow n ω₀)) hδ_pos.ne',
    h_induction n hn₂ m (by linarith),
    show (m : ℝ) ≥ n + ⌈V (flow n ω₀) / δ⌉₊ + 1 by exact_mod_cast hm₁]

/-
On the complement of an ε-neighborhood of Ω_sat, V has a positive lower bound.
-/
lemma V_pos_away_from_sat
    {Ω : Type*} [MetricSpace Ω] [CompactSpace Ω]
    (V : Ω → ℝ)
    (Ω_sat : Set Ω)
    (hV_cont : Continuous V)
    (hV_nonneg : ∀ ω, 0 ≤ V ω)
    (hV_zero_iff : ∀ ω, V ω = 0 ↔ ω ∈ Ω_sat)
    (ε : ℝ) (hε : 0 < ε)
    (hne : {ω | ∀ ω' ∈ Ω_sat, ε ≤ dist ω ω'}.Nonempty) :
    ∃ η > 0, ∀ ω, (∀ ω' ∈ Ω_sat, ε ≤ dist ω ω') → V ω ≥ η := by
  obtain ⟨ω₁, hω₁⟩ : ∃ ω₁ ∈ {ω | ∀ ω' ∈ Ω_sat, ε ≤ dist ω ω'}, ∀ ω ∈ {ω | ∀ ω' ∈ Ω_sat, ε ≤ dist ω ω'}, V ω₁ ≤ V ω := by
    have h_compact : IsCompact {ω | ∀ ω' ∈ Ω_sat, ε ≤ dist ω ω'} := by
      refine' IsClosed.isCompact _;
      simp +decide only [Set.setOf_forall];
      exact isClosed_biInter fun _ _ => isClosed_le continuous_const ( continuous_id.dist continuous_const );
    exact h_compact.exists_isMinOn hne hV_cont.continuousOn;
  refine' ⟨ V ω₁, _, _ ⟩;
  · exact lt_of_le_of_ne ( hV_nonneg ω₁ ) ( Ne.symm fun h => by have := hω₁.1 ω₁ ( hV_zero_iff ω₁ |>.1 h ) ; linarith [ dist_self ω₁ ] );
  · exact hω₁.2

/-! ## Corrected Main Theorem -/

/-
**Corrected Lyapunov convergence theorem.**

The original statement claimed finite-time entry into Ω_sat, which is false in general.
The corrected statement shows that the Lyapunov function V tends to zero along trajectories.

Additional hypotheses: `hV_nonneg` (V ≥ 0) and `hV_zero_iff` (V = 0 ↔ ω ∈ Ω_sat).
-/
theorem lyapunov_convergence
    {n : ℕ}
    {Ω : Type*} [MetricSpace Ω] [CompactSpace Ω]
    (constraints : Fin n → (Ω → ℝ))
    (thresholds : Fin n → ℝ)
    (weights : Fin n → NNReal)
    (hweights_pos : ∀ i, 0 < weights i)
    (flow : ℝ → Ω → Ω)
    (hflow_prop : FlowProperty flow)
    (hflow_cont : Continuous (fun p : ℝ × Ω => flow p.1 p.2))
    (V : Ω → ℝ := lyapunovFunction constraints thresholds weights)
    (Ω_sat : Set Ω := satisfyingSet constraints thresholds)
    (hΩ_sat_inv : ∀ ω ∈ Ω_sat, ∀ t ≥ 0, flow t ω ∈ Ω_sat)
    (hV_cont : Continuous V)
    (hV_nonneg : ∀ ω, 0 ≤ V ω)
    (hV_zero_iff : ∀ ω, V ω = 0 ↔ ω ∈ Ω_sat)
    (hV_decreasing : ∀ ω, ω ∉ Ω_sat → ∀ t > 0, V (flow t ω) < V ω) :
    ∀ ω₀, Filter.Tendsto (fun t => V (flow t ω₀)) Filter.atTop (nhds 0) := by
  intro ω₀
  have h_nat : Filter.Tendsto (fun n : ℕ => V (flow (n : ℝ) ω₀)) Filter.atTop (nhds 0) := by
    apply_rules [ V_flow_nat_tends_zero ];
  have h_monotone : ∀ s t : ℝ, 0 ≤ s → s ≤ t → V (flow t ω₀) ≤ V (flow s ω₀) := by
    exact fun s t a a_1 =>
      V_flow_antitone flow hflow_prop V Ω_sat hΩ_sat_inv hV_nonneg hV_zero_iff hV_decreasing ω₀ s t a a_1
  refine' Metric.tendsto_nhds.mpr _;
  intro ε εpos; rcases Metric.tendsto_atTop.mp h_nat ε εpos with ⟨ N, hN ⟩ ; filter_upwards [ Filter.eventually_ge_atTop ( N : ℝ ) ] with t ht; simp_all +decide [ abs_of_nonneg ] ;
  exact lt_of_le_of_lt ( h_monotone _ _ ( Nat.cast_nonneg _ ) ht ) ( hN _ le_rfl )

/-
Asymptotic convergence: the Lyapunov function tends to zero along trajectories.
Direct consequence of `lyapunov_convergence`.
-/
theorem lyapunov_tends_to_zero
    {n : ℕ}
    {Ω : Type*} [MetricSpace Ω] [CompactSpace Ω]
    (constraints : Fin n → (Ω → ℝ))
    (thresholds : Fin n → ℝ)
    (weights : Fin n → NNReal)
    (hweights_pos : ∀ i, 0 < weights i)
    (flow : ℝ → Ω → Ω)
    (hflow_prop : FlowProperty flow)
    (hflow_cont : Continuous (fun p : ℝ × Ω => flow p.1 p.2))
    (V : Ω → ℝ := lyapunovFunction constraints thresholds weights)
    (Ω_sat : Set Ω := satisfyingSet constraints thresholds)
    (hΩ_sat_inv : ∀ ω ∈ Ω_sat, ∀ t ≥ 0, flow t ω ∈ Ω_sat)
    (hV_cont : Continuous V)
    (hV_nonneg : ∀ ω, 0 ≤ V ω)
    (hV_zero_iff : ∀ ω, V ω = 0 ↔ ω ∈ Ω_sat)
    (hV_decreasing : ∀ ω, ω ∉ Ω_sat → ∀ t > 0, V (flow t ω) < V ω)
    (ω₀ : Ω) :
    Filter.Tendsto (fun t => V (flow t ω₀)) Filter.atTop (nhds 0) := by
  -- Apply the Lyapunov convergence theorem with the given hypotheses.
  apply lyapunov_convergence;
  all_goals tauto

/-! ## Stability Characterization -/

/-
The constraint-satisfying set is asymptotically stable.
-/
theorem satisfying_set_asymptotically_stable
    {n : ℕ}
    {Ω : Type*} [MetricSpace Ω] [CompactSpace Ω]
    (constraints : Fin n → (Ω → ℝ))
    (thresholds : Fin n → ℝ)
    (weights : Fin n → NNReal)
    (hweights_pos : ∀ i, 0 < weights i)
    (flow : ℝ → Ω → Ω)
    (hflow_prop : FlowProperty flow)
    (hflow_cont : Continuous (fun p : ℝ × Ω => flow p.1 p.2))
    (V : Ω → ℝ := lyapunovFunction constraints thresholds weights)
    (Ω_sat : Set Ω := satisfyingSet constraints thresholds)
    (hΩ_sat_inv : ∀ ω ∈ Ω_sat, ∀ t ≥ 0, flow t ω ∈ Ω_sat)
    (hV_cont : Continuous V)
    (hV_nonneg : ∀ ω, 0 ≤ V ω)
    (hV_zero_iff : ∀ ω, V ω = 0 ↔ ω ∈ Ω_sat)
    (hV_decreasing : ∀ ω, ω ∉ Ω_sat → ∀ t > 0, V (flow t ω) < V ω) :
    ∀ ε > 0, ∃ δ > 0, ∀ ω₀, (∃ ω_sat ∈ Ω_sat, dist ω₀ ω_sat < δ) →
      ∃ T, ∀ t ≥ T, ∃ ω_sat ∈ Ω_sat, dist (flow t ω₀) ω_sat < ε := by
  intro ε εpos;
  by_cases hne : {ω | ∀ ω' ∈ Ω_sat, ε ≤ dist ω ω'}.Nonempty;
  · obtain ⟨ η, ηpos, hη ⟩ := V_pos_away_from_sat V Ω_sat hV_cont hV_nonneg hV_zero_iff ε εpos hne;
    -- By lyapunov_convergence, there exists T such that for all t ≥ T, V (flow t ω₀) < η.
    have h_converge : ∀ ω₀, ∃ T, ∀ t ≥ T, V (flow t ω₀) < η := by
      intro ω₀
      have h_converge : Filter.Tendsto (fun t => V (flow t ω₀)) Filter.atTop (nhds 0) := by
        convert lyapunov_convergence constraints thresholds weights hweights_pos flow hflow_prop hflow_cont ( fun ω => V ω ) Ω_sat hΩ_sat_inv hV_cont hV_nonneg hV_zero_iff hV_decreasing ω₀ using 1;
      simpa using h_converge.eventually ( gt_mem_nhds ηpos );
    use ε;
    exact ⟨ εpos, fun ω₀ hω₀ => by obtain ⟨ T, hT ⟩ := h_converge ω₀; exact ⟨ T, fun t ht => by_contra fun h => by have := hη ( flow t ω₀ ) ( fun ω' hω' => le_of_not_gt fun h' => h ⟨ ω', hω', h' ⟩ ) ; linarith [ hT t ht ] ⟩ ⟩;
  · simp_all +decide [ Set.Nonempty ];
    exact ⟨ 1, zero_lt_one ⟩