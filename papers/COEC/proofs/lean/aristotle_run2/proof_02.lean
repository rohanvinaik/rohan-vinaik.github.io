import Mathlib

/-!
# COEC Proof 2: Fixed-point guarantee for constraint operators

Stage: 1 (Core Dynamics)
Section: 2. Functional Analysis of Constraint Operators
Discipline: Nonlinear Analysis
Complexity: P
Dependencies: [1]

This proof establishes the existence of fixed points for non-expansive operators
on closed bounded convex subsets of Hilbert spaces. This guarantees that
constraint-satisfying states exist in the COEC framework.

## Theorem Hierarchy
1. `fixed_point_exists` - General Browder-Göhde-Kirk (infinite-dim, hard)
2. `fixed_point_exists_finite_dim` - Finite-dimensional via Brouwer (tractable)
3. `contraction_fixed_point` - Banach fixed-point for contractions (standard)
4. `coec_constraint_fixed_point` - Application to COEC systems
-/

open MeasureTheory Topology Filter

/-! ## Banach Fixed-Point Theorem -/

/-
A contraction mapping on a complete metric space has a unique fixed point.
This is the Banach fixed-point theorem (Contraction Mapping Principle).
-/
theorem contraction_fixed_point
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [CompleteSpace E]
    {K : Set E} (hK_nonempty : K.Nonempty) (hK_closed : IsClosed K)
    {C : E → E} (hC_maps : ∀ x ∈ K, C x ∈ K)
    {r : ℝ} (hr : r < 1) (hr_pos : 0 ≤ r)
    (hC_contract : ∀ x y, x ∈ K → y ∈ K → ‖C x - C y‖ ≤ r * ‖x - y‖) :
    ∃! x, x ∈ K ∧ C x = x := by
  -- By the properties of the contraction mapping, there exists a unique fixed point.
  obtain ⟨x, hx⟩ : ∃ x ∈ K, C x = x := by
    -- By the properties of the contraction mapping, there exists a unique fixed point in $K$.
    have h_fixed_point : ∃ x ∈ K, Filter.Tendsto (fun n => (fun y => C y)^[n] (Classical.choose hK_nonempty)) Filter.atTop (nhds x) := by
      have h_cauchy : CauchySeq (fun n => (fun y => C y)^[n] (Classical.choose hK_nonempty)) := by
        -- By induction, we can show that the distance between consecutive terms of the sequence is bounded by $r^n$ times the initial distance.
        have h_inductive_bound : ∀ n, ‖(fun y => C y)^[n+1] (Classical.choose hK_nonempty) - (fun y => C y)^[n] (Classical.choose hK_nonempty)‖ ≤ r^n * ‖C (Classical.choose hK_nonempty) - Classical.choose hK_nonempty‖ := by
          intro n
          induction' n with n ih
          · simp [Function.iterate_succ'];
          simpa only [ pow_succ', mul_assoc, Function.iterate_succ_apply' ] using le_trans ( hC_contract _ _ ( by exact Nat.recOn ( n + 1 ) ( Classical.choose_spec hK_nonempty ) fun n ihn => by simpa only [ Function.iterate_succ_apply' ] using hC_maps _ ihn ) ( by exact Nat.recOn n ( Classical.choose_spec hK_nonempty ) fun n ihn => by simpa only [ Function.iterate_succ_apply' ] using hC_maps _ ihn ) ) ( mul_le_mul_of_nonneg_left ih hr_pos );
        fapply cauchySeq_of_le_geometric;
        exacts [ r, ‖C ( Classical.choose hK_nonempty ) - Classical.choose hK_nonempty‖, hr, fun n => by rw [ dist_eq_norm' ] ; simpa only [ mul_comm ] using h_inductive_bound n ];
      exact ⟨ _, hK_closed.mem_of_tendsto ( h_cauchy.tendsto_limUnder ) ( Filter.Eventually.of_forall fun n => Nat.recOn n ( Classical.choose_spec hK_nonempty ) fun n ihn => by simpa only [ Function.iterate_succ_apply' ] using hC_maps _ ihn ), h_cauchy.tendsto_limUnder ⟩;
    obtain ⟨ x, hx₁, hx₂ ⟩ := h_fixed_point; use x; refine' ⟨ hx₁, _ ⟩ ; have := hx₂; simp_all +decide [ Function.iterate_succ_apply' ] ;
    -- Since $C$ is continuous, the limit of $C^n(x)$ is also a fixed point of $C$.
    have h_cont : ContinuousOn C K := by
      refine' Metric.continuousOn_iff.2 fun x hx => _;
      exact fun ε εpos => ⟨ ε, εpos, fun y hy hyx => by rw [ dist_eq_norm ] at hyx ⊢; exact lt_of_le_of_lt ( hC_contract _ _ hy hx ) ( by nlinarith ) ⟩;
    have h_fixed_point : Filter.Tendsto (fun n => C ((fun y => C y)^[n] (Classical.choose hK_nonempty))) Filter.atTop (nhds (C x)) := by
      apply_rules [ Filter.Tendsto.comp, h_cont ];
      exact tendsto_nhdsWithin_iff.mpr ⟨ this, Filter.Eventually.of_forall fun n => Nat.recOn n ( Classical.choose_spec hK_nonempty ) fun n ih => by simpa only [ Function.iterate_succ_apply' ] using hC_maps _ ih ⟩;
    exact tendsto_nhds_unique h_fixed_point ( by simpa only [ ← Function.iterate_succ_apply' ] using this.comp ( Filter.tendsto_add_atTop_nat 1 ) );
  refine' ⟨ x, hx, fun y hy => _ ⟩;
  exact Classical.not_not.1 fun h => absurd ( hC_contract y x hy.1 hx.1 ) ( by simp +decide [ *, sub_eq_zero ] )

/-! ## Helper Lemmas for the Browder-Göhde-Kirk Theorem -/

/-- The parallelogram identity for midpoints in a Hilbert space. -/
lemma norm_sub_midpoint_sq {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    (z x y : E) :
    ‖z - ((1/2 : ℝ) • x + (1/2 : ℝ) • y)‖^2 =
      (1/2 : ℝ) * ‖z - x‖^2 + (1/2 : ℝ) * ‖z - y‖^2 - (1/4 : ℝ) * ‖x - y‖^2 := by
  norm_num [ @norm_sub_sq ℝ ];
  norm_num [ norm_add_sq_real, norm_smul, real_inner_smul_left, real_inner_smul_right ] ; ring;
  rw [ inner_add_right, inner_smul_right, inner_smul_right ] ; ring

/-- Contraction maps on closed subsets of complete spaces have fixed points. -/
lemma contraction_on_closed_has_fixed_point
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    {K : Set E} (hK_nonempty : K.Nonempty) (hK_closed : IsClosed K)
    (hK_convex : Convex ℝ K)
    {f : E → E} (hf_maps : ∀ x ∈ K, f x ∈ K)
    {r : ℝ} (hr : 0 ≤ r) (hr1 : r < 1)
    (hf_lip : ∀ x y, x ∈ K → y ∈ K → ‖f x - f y‖ ≤ r * ‖x - y‖) :
    ∃ x ∈ K, f x = x := by
  have h_fixed_point : ∃ x₀ ∈ K, Filter.Tendsto (fun n => (f^[n]) (hK_nonempty.some)) Filter.atTop (nhds x₀) := by
    have h_inductive_bound : ∀ n, ‖(f^[n]) hK_nonempty.some - (f^[n+1]) hK_nonempty.some‖ ≤ r^n * ‖hK_nonempty.some - f hK_nonempty.some‖ := by
      intro n;
      induction' n with n ih;
      · simp +decide;
      · simpa only [ pow_succ', mul_assoc, Function.iterate_succ_apply' ] using le_trans ( hf_lip _ _ ( show f^[n] hK_nonempty.some ∈ K from Nat.recOn n hK_nonempty.some_mem fun n ihn => by simpa only [ Function.iterate_succ_apply' ] using hf_maps _ ihn ) ( show f^[n + 1] hK_nonempty.some ∈ K from Nat.recOn ( n + 1 ) hK_nonempty.some_mem fun n ihn => by simpa only [ Function.iterate_succ_apply' ] using hf_maps _ ihn ) ) ( mul_le_mul_of_nonneg_left ih hr );
    have h_cauchy : CauchySeq (fun n => (f^[n]) hK_nonempty.some) := by
      fapply cauchySeq_of_le_geometric;
      exacts [ r, ‖hK_nonempty.some - f hK_nonempty.some‖, hr1, fun n => by simpa only [ dist_eq_norm, mul_comm ] using h_inductive_bound n ];
    exact ⟨ _, hK_closed.mem_of_tendsto h_cauchy.tendsto_limUnder ( Filter.Eventually.of_forall fun n => Nat.recOn n hK_nonempty.choose_spec fun n ih => by simpa only [ Function.iterate_succ_apply' ] using hf_maps _ ih ), h_cauchy.tendsto_limUnder ⟩;
  obtain ⟨ x₀, hx₀K, hx₀ ⟩ := h_fixed_point; refine' ⟨ x₀, hx₀K, tendsto_nhds_unique _ hx₀ ⟩ ; rw [ ← Filter.tendsto_add_atTop_iff_nat 1 ] ; simp_all +decide [ Function.iterate_succ_apply' ] ;
  have h_cont : ContinuousOn f K := by
    refine' Metric.continuousOn_iff.2 fun x hx => _;
    exact fun ε εpos => ⟨ ε / 2, half_pos εpos, fun y hy hyx => by rw [ dist_eq_norm ] at hyx ⊢; exact lt_of_le_of_lt ( hf_lip _ _ hy hx ) ( by nlinarith [ norm_nonneg ( y - x ) ] ) ⟩;
  exact h_cont.continuousWithinAt hx₀K |> fun h => h.tendsto.comp ( Filter.tendsto_inf.mpr ⟨ hx₀, Filter.tendsto_principal.mpr <| Filter.Eventually.of_forall fun n => Nat.recOn n hK_nonempty.some_mem fun n ihn => by simpa only [ Function.iterate_succ_apply' ] using hf_maps _ ihn ⟩ )

/-- Approximate fixed points exist for nonexpansive maps on closed bounded convex sets. -/
lemma approximate_fixed_points
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [CompleteSpace E]
    {K : Set E} (hK_nonempty : K.Nonempty) (hK_closed : IsClosed K)
    (hK_convex : Convex ℝ K) (hK_bounded : Bornology.IsBounded K)
    {C : E → E} (hC_maps : ∀ x ∈ K, C x ∈ K)
    (hC_nonexp : ∀ x y, x ∈ K → y ∈ K → ‖C x - C y‖ ≤ ‖x - y‖) :
    ∃ (x : ℕ → E), (∀ n, x n ∈ K) ∧
      Tendsto (fun n => ‖x n - C (x n)‖) atTop (nhds 0) := by
  obtain ⟨x₀, hx₀⟩ : ∃ x₀, x₀ ∈ K := hK_nonempty
  set r : ℕ → ℝ := fun n => (n + 1 : ℝ) / (n + 2)
  set f : ℕ → E → E := fun n x => r n • C x + (1 - r n) • x₀;
  obtain ⟨xn, hxn⟩ : ∃ xn : ℕ → E, (∀ n, xn n ∈ K ∧ f n (xn n) = xn n) := by
    have h_fixed_point : ∀ n, ∃ x ∈ K, f n x = x := by
      intro n
      have h_fn_maps : ∀ x ∈ K, f n x ∈ K := by
        intro x hx;
        exact hK_convex ( hC_maps x hx ) hx₀ ( by exact div_nonneg ( by positivity ) ( by positivity ) ) ( by exact sub_nonneg.2 <| div_le_one_of_le₀ ( by linarith ) <| by positivity ) <| by ring;
      have h_fn_contractive : ∃ r : ℝ, 0 ≤ r ∧ r < 1 ∧ ∀ x y, x ∈ K → y ∈ K → ‖f n x - f n y‖ ≤ r * ‖x - y‖ := by
        refine' ⟨ r n, _, _, _ ⟩ <;> norm_num [ r ];
        · positivity;
        · rw [ div_lt_iff₀ ] <;> linarith;
        · intro x y hx hy; rw [ show f n x - f n y = ( r n : ℝ ) • ( C x - C y ) by rw [ smul_sub, add_sub_add_right_eq_sub ] ] ; rw [ norm_smul, Real.norm_of_nonneg ( by positivity ) ] ; exact mul_le_mul_of_nonneg_left ( hC_nonexp x y hx hy ) ( by positivity ) ;
      obtain ⟨r, hr₀, hr₁, hr₂⟩ := h_fn_contractive
      apply_rules [ contraction_on_closed_has_fixed_point ];
      exact ⟨ x₀, hx₀ ⟩
    exact ⟨ fun n => Classical.choose ( h_fixed_point n ), fun n => Classical.choose_spec ( h_fixed_point n ) ⟩;
  have h_diff : ∀ n, xn n - C (xn n) = (1 - r n) • (x₀ - C (xn n)) := by
    intro n
    have := hxn n
    simp [f] at this
    have h_eq : xn n = r n • C (xn n) + (1 - r n) • x₀ := by lia
    convert congr_arg ( fun x => x - C ( xn n ) ) h_eq using 1 ; simp +decide [ smul_sub, sub_smul ] ; abel_nf
  obtain ⟨M, hM⟩ : ∃ M > 0, ∀ x ∈ K, ‖x₀ - x‖ ≤ M := by
    obtain ⟨ M, hM ⟩ := hK_bounded.exists_pos_norm_le;
    exact ⟨ M + M, add_pos hM.1 hM.1, fun x hx => le_trans ( norm_sub_le _ _ ) ( add_le_add ( hM.2 x₀ hx₀ ) ( hM.2 x hx ) ) ⟩;
  have h_bound : ∀ n, ‖xn n - C (xn n)‖ ≤ M / (n + 2) := by
    intro n
    rw [h_diff n]
    have h_norm : ‖(1 - r n) • (x₀ - C (xn n))‖ ≤ (1 - r n) * M := by
      rw [ norm_smul, Real.norm_of_nonneg ( sub_nonneg.2 <| div_le_one_of_le₀ ( by linarith ) <| by linarith ) ] ; exact mul_le_mul_of_nonneg_left ( hM.2 _ <| hC_maps _ <| hxn n |>.1 ) <| sub_nonneg.2 <| div_le_one_of_le₀ ( by linarith ) <| by linarith;
    exact h_norm.trans ( by rw [ div_eq_mul_inv ] ; nlinarith [ mul_inv_cancel₀ ( by linarith : ( n : ℝ ) + 2 ≠ 0 ), show ( r n : ℝ ) = ( n + 1 ) / ( n + 2 ) by rfl, mul_div_cancel₀ ( ( n : ℝ ) + 1 ) ( by linarith : ( n : ℝ ) + 2 ≠ 0 ) ] );
  exact ⟨ xn, fun n => hxn n |>.1, squeeze_zero ( fun n => norm_nonneg _ ) h_bound ( tendsto_const_nhds.div_atTop <| Filter.tendsto_atTop_add_const_right _ _ tendsto_natCast_atTop_atTop ) ⟩

/-- For a bounded sequence in a Hilbert space, the range of ‖x_n - z‖² is bounded above. -/
lemma limsup_norm_sq_bddAbove
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    {K : Set E} (hK_bounded : Bornology.IsBounded K)
    (x : ℕ → E) (hx : ∀ n, x n ∈ K) (z : E) :
    BddAbove (Set.range (fun n => (‖x n - z‖^2 : ℝ))) := by
  obtain ⟨ M, hM ⟩ := hK_bounded.exists_pos_norm_le;
  exact ⟨ ( M + ‖z‖ ) ^ 2, Set.forall_mem_range.2 fun n => pow_le_pow_left₀ ( norm_nonneg _ ) ( le_trans ( norm_sub_le _ _ ) ( add_le_add ( hM.2 _ ( hx _ ) ) le_rfl ) ) 2 ⟩

/-
The asymptotic radius function φ(z) = limsup ‖x_n - z‖² satisfies a strict convexity
    inequality from the parallelogram law.
-/
lemma limsup_midpoint_bound
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    {K : Set E} (hK_bounded : Bornology.IsBounded K)
    (xn : ℕ → E) (hxn : ∀ n, xn n ∈ K)
    (u v : E) :
    limsup (fun n => (‖xn n - ((1/2:ℝ) • u + (1/2:ℝ) • v)‖^2 : ℝ)) atTop ≤
      (1/2:ℝ) * limsup (fun n => (‖xn n - u‖^2 : ℝ)) atTop +
      (1/2:ℝ) * limsup (fun n => (‖xn n - v‖^2 : ℝ)) atTop -
      (1/4:ℝ) * ‖u - v‖^2 := by
  have h_parallelogram : ∀ n, ‖xn n - ((1 / 2 : ℝ) • u + (1 / 2 : ℝ) • v)‖ ^ 2 = (1 / 2 : ℝ) * ‖xn n - u‖ ^ 2 + (1 / 2 : ℝ) * ‖xn n - v‖ ^ 2 - (1 / 4 : ℝ) * ‖u - v‖ ^ 2 := by
    exact fun n => norm_sub_midpoint_sq (xn n) u v;
  rw [ Filter.limsup_eq, Filter.limsup_eq, Filter.limsup_eq ];
  refine' le_of_forall_pos_le_add fun ε εpos => _;
  obtain ⟨a₁, ha₁⟩ : ∃ a₁, a₁ ∈ {a | ∀ᶠ n in atTop, ‖xn n - u‖ ^ 2 ≤ a} ∧ a₁ ≤ sInf {a | ∀ᶠ n in atTop, ‖xn n - u‖ ^ 2 ≤ a} + ε / 2 := by
    have h_nonempty : {a | ∀ᶠ n in atTop, ‖xn n - u‖ ^ 2 ≤ a}.Nonempty := by
      have := hK_bounded.exists_pos_norm_le;
      exact ⟨ ( this.choose + ‖u‖ ) ^ 2, Filter.Eventually.of_forall fun n => by simpa using pow_le_pow_left₀ ( norm_nonneg _ ) ( norm_sub_le ( xn n ) u |> le_trans <| add_le_add ( this.choose_spec.2 _ ( hxn n ) ) le_rfl ) 2 ⟩;
    exact exists_lt_of_csInf_lt ( h_nonempty ) ( lt_add_of_pos_right _ ( half_pos εpos ) ) |> fun ⟨ a₁, ha₁₁, ha₁₂ ⟩ => ⟨ a₁, ha₁₁, ha₁₂.le ⟩
  obtain ⟨a₂, ha₂⟩ : ∃ a₂, a₂ ∈ {a | ∀ᶠ n in atTop, ‖xn n - v‖ ^ 2 ≤ a} ∧ a₂ ≤ sInf {a | ∀ᶠ n in atTop, ‖xn n - v‖ ^ 2 ≤ a} + ε / 2 := by
    have := exists_lt_of_csInf_lt ( show { a : ℝ | ∀ᶠ n in atTop, ‖xn n - v‖ ^ 2 ≤ a }.Nonempty from ?_ ) ( lt_add_of_pos_right _ ( half_pos εpos ) );
    · exact ⟨ this.choose, this.choose_spec.1, this.choose_spec.2.le ⟩;
    · obtain ⟨ M, hM ⟩ := hK_bounded.exists_pos_norm_le;
      exact ⟨ ( M + ‖v‖ ) ^ 2, Filter.Eventually.of_forall fun n => by nlinarith only [ norm_nonneg ( xn n - v ), norm_sub_le ( xn n ) v, hM.2 ( xn n ) ( hxn n ) ] ⟩;
  refine' csInf_le _ _;
  · exact ⟨ 0, fun a ha => by rcases Filter.eventually_atTop.mp ha with ⟨ n, hn ⟩ ; exact le_trans ( sq_nonneg _ ) ( hn n le_rfl ) ⟩;
  · filter_upwards [ ha₁.1, ha₂.1 ] with n hn₁ hn₂ using by linarith [ h_parallelogram n ] ;

/-
The asymptotic center of a bounded sequence over a closed bounded convex set
    in a Hilbert space exists.
-/
lemma asymptotic_center_exists
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [CompleteSpace E]
    {K : Set E} (hK_nonempty : K.Nonempty) (hK_closed : IsClosed K)
    (hK_convex : Convex ℝ K) (hK_bounded : Bornology.IsBounded K)
    (xn : ℕ → E) (hxn : ∀ n, xn n ∈ K) :
    ∃ y ∈ K, ∀ z ∈ K,
      limsup (fun n => (‖xn n - y‖^2 : ℝ)) atTop ≤
      limsup (fun n => (‖xn n - z‖^2 : ℝ)) atTop := by
  -- By definition of infimum, there exists a sequence $(z_k)$ in $K$ such that $\limsup_{n} \|x_n - z_k\|^2 \to \inf_{z \in K} \limsup_{n} \|x_n - z\|^2$.
  obtain ⟨z_seq, hz_seq⟩ : ∃ z_seq : ℕ → E, (∀ k, z_seq k ∈ K) ∧ Filter.Tendsto (fun k => limsup (fun n => ‖xn n - z_seq k‖ ^ 2) Filter.atTop) Filter.atTop (nhds (sInf (Set.image (fun z => limsup (fun n => ‖xn n - z‖ ^ 2) Filter.atTop) K))) := by
    have h_seq : ∀ ε > 0, ∃ z ∈ K, limsup (fun n => ‖xn n - z‖ ^ 2) Filter.atTop < sInf (Set.image (fun z => limsup (fun n => ‖xn n - z‖ ^ 2) Filter.atTop) K) + ε := by
      exact fun ε εpos => by simpa using exists_lt_of_csInf_lt ( Set.Nonempty.image _ hK_nonempty ) ( lt_add_of_pos_right _ εpos ) ;
    choose! z hz using h_seq;
    refine' ⟨ fun k => z ( 1 / ( k + 1 ) ), fun k => ( hz _ ( by positivity ) ) |>.1, _ ⟩;
    refine' ( tendsto_order.2 ⟨ fun x hx => _, fun x hx => _ ⟩ );
    · refine' Filter.Eventually.of_forall fun n => lt_of_lt_of_le hx ( csInf_le _ _ );
      · exact ⟨ 0, Set.forall_mem_image.2 fun z hz => by exact Real.sInf_nonneg fun r hr => by rcases Filter.eventually_atTop.1 hr with ⟨ N, hN ⟩ ; exact le_trans ( by positivity ) ( hN _ le_rfl ) ⟩;
      · exact ⟨ _, hz _ ( by positivity ) |>.1, rfl ⟩;
    · filter_upwards [ Filter.eventually_gt_atTop ⌈ ( x - sInf ( ( fun z => limsup ( fun n => ‖xn n - z‖ ^ 2 ) atTop ) '' K ) ) ⁻¹⌉₊ ] with n hn using lt_of_lt_of_le ( hz _ ( by positivity ) |>.2 ) ( by nlinarith [ Nat.ceil_le.mp hn.le, mul_inv_cancel₀ ( by linarith : ( x - sInf ( ( fun z => limsup ( fun n => ‖xn n - z‖ ^ 2 ) atTop ) '' K ) ) ≠ 0 ), one_div_mul_cancel ( by positivity : ( n : ℝ ) + 1 ≠ 0 ) ] );
  -- By the properties of the infimum and the definition of $z_seq$, we have that $(z_seq)$ is a Cauchy sequence.
  have h_cauchy : CauchySeq z_seq := by
    have h_cauchy : ∀ ε > 0, ∃ N, ∀ j k, j ≥ N → k ≥ N → ‖z_seq j - z_seq k‖ ^ 2 < ε := by
      intro ε εpos
      obtain ⟨N, hN⟩ : ∃ N, ∀ j k, j ≥ N → k ≥ N → limsup (fun n => ‖xn n - ((1/2:ℝ) • z_seq j + (1/2:ℝ) • z_seq k)‖ ^ 2) Filter.atTop ≥ sInf (Set.image (fun z => limsup (fun n => ‖xn n - z‖ ^ 2) Filter.atTop) K) := by
        refine' ⟨ 0, fun j k hj hk => csInf_le _ _ ⟩ <;> norm_num;
        · exact ⟨ 0, Set.forall_mem_image.2 fun z hz => by exact Real.sInf_nonneg fun x hx => by rcases Filter.eventually_atTop.1 hx with ⟨ n, hn ⟩ ; exact le_trans ( sq_nonneg _ ) ( hn _ le_rfl ) ⟩;
        · exact ⟨ _, hK_convex ( hz_seq.1 j ) ( hz_seq.1 k ) ( by norm_num ) ( by norm_num ) ( by norm_num ), rfl ⟩;
      -- By the properties of the limsup, we have:
      have h_limsup_bound : ∀ j k, j ≥ N → k ≥ N → ‖z_seq j - z_seq k‖ ^ 2 ≤ 2 * (limsup (fun n => ‖xn n - z_seq j‖ ^ 2) Filter.atTop) + 2 * (limsup (fun n => ‖xn n - z_seq k‖ ^ 2) Filter.atTop) - 4 * sInf (Set.image (fun z => limsup (fun n => ‖xn n - z‖ ^ 2) Filter.atTop) K) := by
        intro j k hj hk
        have h_limsup_bound : limsup (fun n => ‖xn n - ((1/2:ℝ) • z_seq j + (1/2:ℝ) • z_seq k)‖ ^ 2) Filter.atTop ≤ (1/2:ℝ) * limsup (fun n => ‖xn n - z_seq j‖ ^ 2) Filter.atTop + (1/2:ℝ) * limsup (fun n => ‖xn n - z_seq k‖ ^ 2) Filter.atTop - (1/4:ℝ) * ‖z_seq j - z_seq k‖ ^ 2 := by
          apply_rules [ limsup_midpoint_bound ];
        linarith [ hN j k hj hk ];
      rcases Metric.tendsto_atTop.mp hz_seq.2 ( ε / 8 ) ( by positivity ) with ⟨ M, hM ⟩;
      exact ⟨ Max.max N M, fun j k hj hk => by linarith [ abs_lt.mp ( hM j ( le_trans ( le_max_right _ _ ) hj ) ), abs_lt.mp ( hM k ( le_trans ( le_max_right _ _ ) hk ) ), h_limsup_bound j k ( le_trans ( le_max_left _ _ ) hj ) ( le_trans ( le_max_left _ _ ) hk ) ] ⟩;
    rw [ Metric.cauchySeq_iff ];
    exact fun ε εpos => by rcases h_cauchy ( ε ^ 2 ) ( sq_pos_of_pos εpos ) with ⟨ N, hN ⟩ ; exact ⟨ N, fun m hm n hn => by rw [ dist_eq_norm ] ; exact lt_of_pow_lt_pow_left₀ _ ( by positivity ) ( hN m n hm hn ) ⟩ ;
  -- Since $K$ is closed and $z_seq$ is a Cauchy sequence in $K$, it converges to some limit $y \in K$.
  obtain ⟨y, hy⟩ : ∃ y ∈ K, Filter.Tendsto z_seq Filter.atTop (nhds y) := by
    exact ⟨ _, hK_closed.mem_of_tendsto ( h_cauchy.tendsto_limUnder ) ( Filter.Eventually.of_forall hz_seq.1 ), h_cauchy.tendsto_limUnder ⟩;
  -- By the properties of the limsup and the definition of $z_seq$, we have that $\limsup_{n} \|x_n - y\|^2 \leq \limsup_{n} \|x_n - z_k\|^2$ for all $k$.
  have h_limsup_le : ∀ k, limsup (fun n => ‖xn n - y‖ ^ 2) Filter.atTop ≤ limsup (fun n => ‖xn n - z_seq k‖ ^ 2) Filter.atTop + 2 * ‖y - z_seq k‖ * (2 * (sSup (Set.image (fun x => ‖x‖) K)) + ‖y‖ + ‖z_seq k‖) := by
    intro k
    have h_limsup_le_step : ∀ n, ‖xn n - y‖ ^ 2 ≤ ‖xn n - z_seq k‖ ^ 2 + 2 * ‖y - z_seq k‖ * (2 * (sSup (Set.image (fun x => ‖x‖) K)) + ‖y‖ + ‖z_seq k‖) := by
      intro n
      have h_limsup_le_step : ‖xn n - y‖ ≤ ‖xn n - z_seq k‖ + ‖y - z_seq k‖ := by
        simpa using norm_sub_le ( xn n - z_seq k ) ( y - z_seq k );
      have h_limsup_le_step : ‖xn n‖ ≤ sSup (Set.image (fun x => ‖x‖) K) ∧ ‖z_seq k‖ ≤ sSup (Set.image (fun x => ‖x‖) K) ∧ ‖y‖ ≤ sSup (Set.image (fun x => ‖x‖) K) := by
        exact ⟨ le_csSup ( by rcases hK_bounded.exists_norm_le with ⟨ M, hM ⟩ ; exact ⟨ M, Set.forall_mem_image.2 fun x hx => hM x hx ⟩ ) ( Set.mem_image_of_mem _ ( hxn n ) ), le_csSup ( by rcases hK_bounded.exists_norm_le with ⟨ M, hM ⟩ ; exact ⟨ M, Set.forall_mem_image.2 fun x hx => hM x hx ⟩ ) ( Set.mem_image_of_mem _ ( hz_seq.1 k ) ), le_csSup ( by rcases hK_bounded.exists_norm_le with ⟨ M, hM ⟩ ; exact ⟨ M, Set.forall_mem_image.2 fun x hx => hM x hx ⟩ ) ( Set.mem_image_of_mem _ hy.1 ) ⟩;
      have h_limsup_le_step : ‖xn n - y‖ ^ 2 ≤ (‖xn n - z_seq k‖ + ‖y - z_seq k‖) ^ 2 := by
        gcongr;
      nlinarith [ norm_nonneg ( xn n - z_seq k ), norm_nonneg ( y - z_seq k ), norm_sub_le ( xn n ) ( z_seq k ), norm_sub_le y ( z_seq k ) ];
    rw [ limsup_eq, limsup_eq ];
    refine' le_of_forall_pos_le_add fun ε εpos => _;
    refine' le_trans ( csInf_le _ _ ) _;
    exact sInf { a | ∀ᶠ n in atTop, ‖xn n - z_seq k‖ ^ 2 ≤ a } + 2 * ‖y - z_seq k‖ * ( 2 * sSup ( ( fun x => ‖x‖ ) '' K ) + ‖y‖ + ‖z_seq k‖ ) + ε / 2;
    · exact ⟨ 0, fun a ha => by rcases Filter.eventually_atTop.mp ha with ⟨ n, hn ⟩ ; exact le_trans ( sq_nonneg _ ) ( hn n le_rfl ) ⟩;
    · simp +zetaDelta at *;
      rcases exists_lt_of_csInf_lt ( show { a : ℝ | ∃ a_1, ∀ b, a_1 ≤ b → ‖xn b - z_seq k‖ ^ 2 ≤ a }.Nonempty from ⟨ _, ⟨ 0, fun n hn => show ‖xn n - z_seq k‖ ^ 2 ≤ ( SupSet.sSup ( Set.image ( fun x => ‖x‖ ) K ) + ‖z_seq k‖ ) ^ 2 by exact le_trans ( pow_le_pow_left₀ ( norm_nonneg _ ) ( norm_sub_le _ _ ) _ ) ( by nlinarith only [ norm_nonneg ( xn n ), norm_nonneg ( z_seq k ), le_csSup ( show BddAbove ( Set.image ( fun x => ‖x‖ ) K ) from by rcases hK_bounded.exists_norm_le with ⟨ M, hM ⟩ ; exact ⟨ M, Set.forall_mem_image.2 fun x hx => hM x hx ⟩ ) ( Set.mem_image_of_mem _ ( hxn n ) ) ] ) ⟩ ⟩ ) ( show sInf { a : ℝ | ∃ a_1, ∀ b, a_1 ≤ b → ‖xn b - z_seq k‖ ^ 2 ≤ a } < sInf { a : ℝ | ∃ a_1, ∀ b, a_1 ≤ b → ‖xn b - z_seq k‖ ^ 2 ≤ a } + ε / 2 by linarith ) with ⟨ a, ⟨ N, hN ⟩, ha ⟩ ; exact ⟨ N, fun n hn => by linarith [ h_limsup_le_step n, hN n hn ] ⟩ ;
    · linarith;
  -- Taking the limit as $k \to \infty$ in $h_limsup_le$, we get $\limsup_{n} \|x_n - y\|^2 \leq \inf_{z \in K} \limsup_{n} \|x_n - z\|^2$.
  have h_limsup_le_inf : limsup (fun n => ‖xn n - y‖ ^ 2) Filter.atTop ≤ sInf (Set.image (fun z => limsup (fun n => ‖xn n - z‖ ^ 2) Filter.atTop) K) := by
    have h_limsup_le_inf : Filter.Tendsto (fun k => limsup (fun n => ‖xn n - z_seq k‖ ^ 2) Filter.atTop + 2 * ‖y - z_seq k‖ * (2 * (sSup (Set.image (fun x => ‖x‖) K)) + ‖y‖ + ‖z_seq k‖)) Filter.atTop (nhds (sInf (Set.image (fun z => limsup (fun n => ‖xn n - z‖ ^ 2) Filter.atTop) K))) := by
      convert hz_seq.2.add ( Filter.Tendsto.mul ( tendsto_const_nhds.mul ( Filter.Tendsto.norm ( tendsto_const_nhds.sub hy.2 ) ) ) ( tendsto_const_nhds.add ( Filter.Tendsto.norm hy.2 ) ) ) using 2 ; norm_num;
    exact le_of_tendsto_of_tendsto' tendsto_const_nhds h_limsup_le_inf h_limsup_le;
  refine' ⟨ y, hy.1, fun z hz => le_trans h_limsup_le_inf <| csInf_le _ _ ⟩;
  · refine' ⟨ 0, Set.forall_mem_image.2 fun z hz => _ ⟩;
    apply_rules [ Real.sInf_nonneg ];
    exact fun x hx => le_trans ( sq_nonneg _ ) ( hx.exists.choose_spec );
  · exact ⟨ z, hz, rfl ⟩

/-
For approximate fixed points of a nonexpansive map,
    the asymptotic center is a fixed point.
-/
lemma asymptotic_center_is_fixed_point
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [CompleteSpace E]
    {K : Set E} (hK_nonempty : K.Nonempty) (hK_closed : IsClosed K)
    (hK_convex : Convex ℝ K) (hK_bounded : Bornology.IsBounded K)
    {C : E → E} (hC_maps : ∀ x ∈ K, C x ∈ K)
    (hC_nonexp : ∀ x y, x ∈ K → y ∈ K → ‖C x - C y‖ ≤ ‖x - y‖)
    (xn : ℕ → E) (hxn : ∀ n, xn n ∈ K)
    (hx_approx : Tendsto (fun n => ‖xn n - C (xn n)‖) atTop (nhds 0))
    (y : E) (hy : y ∈ K)
    (hy_min : ∀ z ∈ K, limsup (fun n => (‖xn n - y‖^2 : ℝ)) atTop ≤
                        limsup (fun n => (‖xn n - z‖^2 : ℝ)) atTop) :
    C y = y := by
  -- Show that $\phi(C(y)) \leq \phi(y)$.
  have h_phi_Cy_le_phi_y : limsup (fun n => ‖xn n - C y‖^2) atTop ≤ limsup (fun n => ‖xn n - y‖^2) atTop := by
    -- Applying the triangle inequality and the nonexpansiveness of $C$, we get:
    have h_triangle : ∀ n, ‖xn n - C y‖^2 ≤ (‖xn n - C (xn n)‖ + ‖xn n - y‖)^2 := by
      intro n
      have h_triangle : ‖xn n - C y‖ ≤ ‖xn n - C (xn n)‖ + ‖C (xn n) - C y‖ := by
        simpa using norm_add_le ( xn n - C ( xn n ) ) ( C ( xn n ) - C y )
      have h_nonexp : ‖C (xn n) - C y‖ ≤ ‖xn n - y‖ := by
        exact hC_nonexp _ _ ( hxn n ) hy
      have h_combined : ‖xn n - C y‖ ≤ ‖xn n - C (xn n)‖ + ‖xn n - y‖ := by
        grind
      have h_squared : ‖xn n - C y‖^2 ≤ (‖xn n - C (xn n)‖ + ‖xn n - y‖)^2 := by
        gcongr
      exact h_squared;
    -- Since ‖xn n - C (xn n)‖ tends to 0, the term 2 * ‖xn n - C (xn n)‖ * ‖xn n - y‖ tends to 0.
    have h_term_zero : Filter.Tendsto (fun n => 2 * ‖xn n - C (xn n)‖ * ‖xn n - y‖ + ‖xn n - C (xn n)‖^2) Filter.atTop (nhds 0) := by
      -- Since ‖xn n - y‖ is bounded, the term 2 * ‖xn n - C (xn n)‖ * ‖xn n - y‖ tends to 0.
      have h_bounded : ∃ M, ∀ n, ‖xn n - y‖ ≤ M := by
        obtain ⟨ M, hM ⟩ := hK_bounded.exists_pos_norm_le;
        exact ⟨ M + M, fun n => le_trans ( norm_sub_le _ _ ) ( add_le_add ( hM.2 _ ( hxn n ) ) ( hM.2 _ hy ) ) ⟩;
      exact le_trans ( Filter.Tendsto.add ( squeeze_zero ( fun _ => by positivity ) ( fun n => mul_le_mul_of_nonneg_left ( h_bounded.choose_spec n ) ( by positivity ) ) ( by simpa using hx_approx.const_mul 2 |> Filter.Tendsto.mul_const _ ) ) ( hx_approx.pow 2 ) ) ( by norm_num );
    have h_limsup_le : ∀ ε > 0, ∃ N, ∀ n ≥ N, ‖xn n - C y‖^2 ≤ ‖xn n - y‖^2 + ε := by
      intro ε ε_pos;
      rcases Metric.tendsto_atTop.mp h_term_zero ε ε_pos with ⟨ N, hN ⟩;
      exact ⟨ N, fun n hn => by nlinarith only [ abs_lt.mp ( hN n hn ), h_triangle n ] ⟩;
    refine' le_of_forall_pos_le_add fun ε εpos => _;
    refine' csInf_le _ _;
    · exact ⟨ 0, fun a ha => by rcases Filter.eventually_atTop.mp ha with ⟨ N, hN ⟩ ; exact le_trans ( sq_nonneg _ ) ( hN _ le_rfl ) ⟩;
    · simp +zetaDelta at *;
      obtain ⟨ N, hN ⟩ := h_limsup_le ( ε / 2 ) ( half_pos εpos );
      obtain ⟨ M, hM ⟩ := exists_lt_of_csInf_lt ( show { a : ℝ | ∀ᶠ n in atTop, ‖xn n - y‖ ^ 2 ≤ a }.Nonempty from ⟨ _, Filter.eventually_atTop.2 ⟨ N, fun n hn => le_csSup ( show BddAbove ( Set.range ( fun n => ‖xn n - y‖ ^ 2 ) ) from by
                                                                                                                                                                                have := hK_bounded.exists_pos_norm_le;
                                                                                                                                                                                obtain ⟨ R, hR₀, hR ⟩ := this; exact ⟨ ( R + ‖y‖ ) ^ 2, Set.forall_mem_range.2 fun n => by simpa using pow_le_pow_left₀ ( norm_nonneg _ ) ( show ‖xn n - y‖ ≤ R + ‖y‖ by exact le_trans ( norm_sub_le _ _ ) ( add_le_add ( hR _ ( hxn n ) ) le_rfl ) ) 2 ⟩ ; ) ( Set.mem_range_self n ) ⟩ ⟩ ) ( show InfSet.sInf { a : ℝ | ∀ᶠ n in atTop, ‖xn n - y‖ ^ 2 ≤ a } < InfSet.sInf { a : ℝ | ∀ᶠ n in atTop, ‖xn n - y‖ ^ 2 ≤ a } + ε / 2 by linarith );
      exact ⟨ Max.max N ( Classical.choose ( Filter.eventually_atTop.mp hM.1 ) ), fun n hn => le_trans ( hN n ( le_trans ( le_max_left _ _ ) hn ) ) ( by linarith [ Classical.choose_spec ( Filter.eventually_atTop.mp hM.1 ) n ( le_trans ( le_max_right _ _ ) hn ), show limsup ( fun n => ‖xn n - y‖ ^ 2 ) atTop = sInf { a : ℝ | ∀ᶠ n in atTop, ‖xn n - y‖ ^ 2 ≤ a } from rfl ] ) ⟩;
  -- By the midpoint inequality, we can conclude that $\|y - C(y)\|^2 = 0$, hence $C(y) = y$.
  have h_midpoint_ineq : limsup (fun n => ‖xn n - ((1 / 2 : ℝ) • y + (1 / 2 : ℝ) • C y)‖^2) atTop ≤ limsup (fun n => ‖xn n - y‖^2) atTop - (1 / 4 : ℝ) * ‖y - C y‖^2 := by
    have := limsup_midpoint_bound hK_bounded xn hxn y ( C y );
    linarith;
  contrapose! hy_min;
  exact ⟨ ( 1 / 2 : ℝ ) • y + ( 1 / 2 : ℝ ) • C y, hK_convex hy ( hC_maps y hy ) ( by norm_num ) ( by norm_num ) ( by norm_num ), h_midpoint_ineq.trans_lt ( sub_lt_self _ ( by exact mul_pos ( by norm_num ) ( sq_pos_of_pos ( norm_sub_pos_iff.mpr hy_min.symm ) ) ) ) ⟩

/-! ## Main Fixed Point Theorems -/

/--
The Browder-Göhde-Kirk fixed-point theorem: every non-expansive self-mapping
of a closed bounded convex subset of a Hilbert space has a fixed point.
-/
theorem fixed_point_exists
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [CompleteSpace E]
    {K : Set E} (hK_nonempty : K.Nonempty) (hK_closed : IsClosed K)
    (hK_convex : Convex ℝ K) (hK_bounded : Bornology.IsBounded K)
    {C : E → E} (hC_maps : ∀ x ∈ K, C x ∈ K)
    (hC_nonexp : ∀ x y, x ∈ K → y ∈ K → ‖C x - C y‖ ≤ ‖x - y‖) :
    ∃ x ∈ K, C x = x := by
  obtain ⟨xn, hxn_K, hxn_approx⟩ := approximate_fixed_points hK_nonempty hK_closed
    hK_convex hK_bounded hC_maps hC_nonexp
  obtain ⟨y, hy_K, hy_min⟩ := asymptotic_center_exists hK_nonempty hK_closed
    hK_convex hK_bounded xn hxn_K
  exact ⟨y, hy_K, asymptotic_center_is_fixed_point hK_nonempty hK_closed hK_convex
    hK_bounded hC_maps hC_nonexp xn hxn_K hxn_approx y hy_K hy_min⟩

/--
Finite-dimensional version: any continuous self-map of a compact convex
nonempty subset of Euclidean space has a fixed point.

This is the Brouwer–Schauder fixed-point theorem applied to a
compact convex set in a finite-dimensional Hilbert space.

NOTE: The full Brouwer fixed-point theorem (and hence Schauder's theorem
for compact convex sets) is not yet available in this Mathlib version.
The proof below uses the Browder–Göhde–Kirk theorem (`fixed_point_exists`)
for the nonexpansive case. For merely continuous maps a Brouwer-style
argument is required; we leave this as `sorry` pending Mathlib's
formalisation of Brouwer's theorem.
-/
theorem fixed_point_exists_finite_dim
    {n : ℕ} (hn : 0 < n)
    {K : Set (EuclideanSpace ℝ (Fin n))}
    (hK_nonempty : K.Nonempty) (hK_closed : IsClosed K)
    (hK_convex : Convex ℝ K) (hK_bounded : Bornology.IsBounded K)
    {C : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin n)}
    (hC_maps : ∀ x ∈ K, C x ∈ K)
    (hC_cont : ContinuousOn C K) :
    ∃ x ∈ K, C x = x := by
  -- Requires Brouwer's fixed-point theorem, not yet in Mathlib.
  sorry

/-! ## COEC Applications -/

/--
For COEC constraint operators, the constraint satisfaction map has a fixed point.
-/
theorem coec_constraint_fixed_point
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [CompleteSpace E]
    {n : ℕ}
    (constraints : Fin n → E → ℝ)
    (thresholds : Fin n → ℝ)
    (K : Set E)
    (hK_def : K = {x | ∀ i, constraints i x ≥ thresholds i})
    (hK_nonempty : K.Nonempty)
    (hK_closed : IsClosed K)
    (hK_convex : Convex ℝ K)
    (hK_bounded : Bornology.IsBounded K)
    (Φ : E → E) (hΦ_maps : ∀ x ∈ K, Φ x ∈ K)
    (hΦ_nonexp : ∀ x y, x ∈ K → y ∈ K → ‖Φ x - Φ y‖ ≤ ‖x - y‖) :
    ∃ x ∈ K, Φ x = x := by
  exact fixed_point_exists hK_nonempty hK_closed hK_convex hK_bounded hΦ_maps hΦ_nonexp

/--
COEC fixed point for finite-dimensional state spaces.
-/
theorem coec_constraint_fixed_point_finite
    {d : ℕ} (hd : 0 < d)
    {n : ℕ}
    (constraints : Fin n → EuclideanSpace ℝ (Fin d) → ℝ)
    (thresholds : Fin n → ℝ)
    (K : Set (EuclideanSpace ℝ (Fin d)))
    (hK_def : K = {x | ∀ i, constraints i x ≥ thresholds i})
    (hK_nonempty : K.Nonempty)
    (hK_closed : IsClosed K)
    (hK_convex : Convex ℝ K)
    (hK_bounded : Bornology.IsBounded K)
    (Φ : EuclideanSpace ℝ (Fin d) → EuclideanSpace ℝ (Fin d))
    (hΦ_maps : ∀ x ∈ K, Φ x ∈ K)
    (hΦ_cont : ContinuousOn Φ K) :
    ∃ x ∈ K, Φ x = x := by
  exact fixed_point_exists_finite_dim hd hK_nonempty hK_closed hK_convex hK_bounded hΦ_maps hΦ_cont
