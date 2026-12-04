import Mathlib

open Filter Topology

theorem target_independence {X : Type*} [TopologicalSpace X] [CompactSpace X] [Nonempty X]
    (Φ : X → ℝ) (hcont : Continuous Φ) (hnn : ∀ x, 0 ≤ Φ x)
    (ρ : ℝ) (hρ0 : 0 ≤ ρ) (hρ1 : ρ < 1)
    (x : ℕ → X) (hstep : ∀ n, Φ (x (n + 1)) ≤ ρ * Φ (x n)) :
    ∃ p, Φ p = 0 ∧ MapClusterPt p Filter.atTop x := by
  -- geometric decay of the values `Φ (x n)`
  have hgeom : ∀ n, Φ (x n) ≤ ρ ^ n * Φ (x 0) := by
    intro n
    induction n with
    | zero => simp
    | succ n ih =>
      calc Φ (x (n + 1)) ≤ ρ * Φ (x n) := hstep n
        _ ≤ ρ * (ρ ^ n * Φ (x 0)) := by
            exact mul_le_mul_of_nonneg_left ih hρ0
        _ = ρ ^ (n + 1) * Φ (x 0) := by ring
  have htend : Tendsto (fun n => Φ (x n)) atTop (𝓝 0) := by
    refine squeeze_zero (fun n => hnn _) hgeom ?_
    have : Tendsto (fun n : ℕ => ρ ^ n) atTop (𝓝 0) :=
      tendsto_pow_atTop_nhds_zero_of_lt_one hρ0 hρ1
    simpa using this.mul_const (Φ (x 0))
  obtain ⟨p, hp⟩ : ∃ p : X, ClusterPt p (map x atTop) :=
    exists_clusterPt_of_compactSpace _
  refine ⟨p, ?_, hp⟩
  have hΦp : MapClusterPt (Φ p) atTop (Φ ∘ x) :=
    MapClusterPt.continuousAt_comp hcont.continuousAt hp
  have hle : map (Φ ∘ x) atTop ≤ 𝓝 (0 : ℝ) := htend
  have hne : (𝓝 (Φ p) ⊓ map (Φ ∘ x) atTop).NeBot := hΦp
  exact eq_of_nhds_neBot (Filter.NeBot.mono hne (inf_le_inf_left _ hle))
