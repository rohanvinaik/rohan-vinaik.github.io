import Mathlib

/-!
# GAP-06: T5.12 Greedy Set Cover — Derived Harmonic Bound

## Gap being closed

The current `T5_12_greedy_approximation_ratio` in
`MutationTheory/Phase7/Internal/Backbone.lean` assumes the core harmonic
inequality as an input:

    (h_step_decay :
      ∀ i, (survivors(i+1).card : ℝ) ≤ survivors(i).card * (1 - 1/OPT.card))

While this `h_step_decay` hypothesis is the key step, the current file does not
*derive* it from the greedy property. In the full Chvátal argument, this decay
follows from the greedy maximality condition via a pigeonhole argument on the
optimal cover. The downstream `T7_7_trajectory_comparison` also consumes the
same unproved assumption.

## What this file proves

We build the full greedy set cover argument from first principles:

1. **Set cover instance**: universe U (Finset), covering family S₁...Sₖ.
2. **Greedy algorithm**: at each step, pick the set covering the most uncovered
   elements.
3. **Pigeonhole step decay**: at each greedy step, the uncovered count decreases
   by at least `uncovered/OPT` (because the OPT sets collectively cover everything
   remaining, so by pigeonhole at least one covers ≥ 1/OPT fraction, and greedy
   picks the best).
4. **Geometric decrease**: uncovered(t) ≤ n · (1 - 1/OPT)^t.
5. **Harmonic bound**: greedy terminates in at most OPT · H(n) steps, where
   H(n) = Σ_{i=1}^{n} 1/i is the n-th harmonic number.
6. **Log conversion**: H(n) ≤ ln(n) + 1, giving the ln(n)+1 approximation ratio.

## Pipeline status

All theorems use `sorry` — ready for Wayfinder→Aristotle.

## Key Mathlib references

- `Finset.card_sdiff_le`, `Finset.card_pos`
- `Finset.sum_eq_zero_iff`, `Finset.card_biUnion_le`
- `Real.log`, `harmonic`, `harmonic_le_one_add_log`
- Geometric series / exponential decay bounds
-/

open Finset Real

noncomputable section

namespace GapT5_12

variable {U S : Type} [DecidableEq U] [DecidableEq S]

/-!
## Set Cover Instance
-/

/-- A set cover instance: a finite universe and a family of covering sets. -/
structure SetCoverInstance where
  /-- The finite universe to be covered. -/
  universe : Finset U
  /-- The available sets (identified by index). -/
  sets : Finset S
  /-- Which elements each set covers. -/
  covers : S → Finset U
  /-- Every set's coverage is within the universe. -/
  covers_sub : ∀ s ∈ sets, covers s ⊆ universe
  /-- The universe is nonempty. -/
  universe_nonempty : universe.Nonempty

/-- A valid cover: a subcollection of sets whose union covers the universe. -/
def IsValidCover (inst : SetCoverInstance) (C : Finset S) : Prop :=
  C ⊆ inst.sets ∧ inst.universe ⊆ C.biUnion inst.covers

/-- The size of an optimal cover. -/
def optimalCoverSize (inst : SetCoverInstance) : ℕ :=
  sInf { k | ∃ C : Finset S, IsValidCover inst C ∧ C.card = k }

/-!
## Greedy Algorithm
-/

/-- The uncovered elements after selecting `k` sets from a sequence. -/
def uncovered (inst : SetCoverInstance) (seq : ℕ → S) (k : ℕ) : Finset U :=
  inst.universe \ (Finset.range k).biUnion (fun i => inst.covers (seq i))

/-- Number of new elements covered by set `s` given current uncovered set. -/
def newlyCovered (inst : SetCoverInstance) (s : S) (remaining : Finset U) : ℕ :=
  (inst.covers s ∩ remaining).card

/-- A greedy sequence: at each step, the chosen set maximizes the number
    of newly covered elements among all available sets. -/
def IsGreedySequence (inst : SetCoverInstance) (seq : ℕ → S) : Prop :=
  ∀ k, ∀ s ∈ inst.sets,
    newlyCovered inst s (uncovered inst seq k) ≤
      newlyCovered inst (seq k) (uncovered inst seq k)

/-- The greedy algorithm terminates: there exists a finite `k` where
    everything is covered. -/
def greedyTerminates (inst : SetCoverInstance) (seq : ℕ → S) (k : ℕ) : Prop :=
  uncovered inst seq k = ∅

/-!
## Harmonic Number
-/

/-- The n-th harmonic number: H(n) = Σ_{i=1}^{n} 1/i. -/
def harmonicNumber (n : ℕ) : ℝ :=
  (Finset.range n).sum (fun i => (1 : ℝ) / (↑i + 1))

/-- Harmonic number agrees with Mathlib's `harmonic`. -/
lemma harmonicNumber_eq_harmonic (n : ℕ) :
    harmonicNumber n = (harmonic n : ℝ) := by
  unfold harmonicNumber harmonic
  norm_num [Rat.cast_sum, Rat.cast_inv, Rat.cast_natCast]

/-- H(n) ≤ ln(n) + 1 (the classical bound). -/
lemma harmonicNumber_le_log_add_one (n : ℕ) :
    harmonicNumber n ≤ Real.log n + 1 := by
  rw [harmonicNumber_eq_harmonic]
  simpa [add_comm, add_left_comm, add_assoc] using (harmonic_le_one_add_log n)

/-- H(0) = 0. -/
lemma harmonicNumber_zero : harmonicNumber 0 = 0 := by
  simp [harmonicNumber]

/-- H(n) is nonneg. -/
lemma harmonicNumber_nonneg (n : ℕ) : 0 ≤ harmonicNumber n := by
  sorry

/-- H is monotone. -/
lemma harmonicNumber_mono {m n : ℕ} (h : m ≤ n) :
    harmonicNumber m ≤ harmonicNumber n := by
  sorry

/-!
## Step Decay: The Pigeonhole Argument

This is the heart of the Chvátal proof. At each greedy step:
- Let `r` = |uncovered elements|.
- The OPT cover uses at most `OPT` sets to cover all of `r`.
- By pigeonhole, some optimal set covers ≥ r/OPT of the remaining elements.
- Greedy picks the *best* set, so it covers ≥ r/OPT elements.
- Therefore uncovered(t+1) ≤ uncovered(t) - uncovered(t)/OPT
                            = uncovered(t) · (1 - 1/OPT).
-/

/-- **Pigeonhole lemma**: If `OPT` sets collectively cover a set of size `r`,
    then some single set covers at least `r / OPT` elements.

    This is the combinatorial core of the greedy analysis. -/
lemma pigeonhole_cover
    (inst : SetCoverInstance)
    (C_opt : Finset S)
    (hCover : ∀ u ∈ inst.universe, ∃ s ∈ C_opt, u ∈ inst.covers s)
    (remaining : Finset U)
    (hRemSub : remaining ⊆ inst.universe)
    (hRemNonempty : remaining.Nonempty)
    (hOptNonempty : C_opt.Nonempty) :
    ∃ s ∈ C_opt,
      remaining.card ≤ C_opt.card * (inst.covers s ∩ remaining).card := by
  sorry

/-- **Step decay**: Under the greedy rule, the uncovered count satisfies
    the multiplicative decay bound at each step. -/
theorem greedy_step_decay
    (inst : SetCoverInstance)
    (seq : ℕ → S)
    (hGreedy : IsGreedySequence inst seq)
    (C_opt : Finset S)
    (hOpt : IsValidCover inst C_opt)
    (k : ℕ)
    (hUncoveredNonempty : (uncovered inst seq k).Nonempty) :
    ((uncovered inst seq (k + 1)).card : ℝ) ≤
      (uncovered inst seq k).card * (1 - 1 / (C_opt.card : ℝ)) := by
  sorry

/-!
## Geometric Decrease and Termination
-/

/-- **Geometric decrease**: After `t` greedy steps, the uncovered count is
    at most n · (1 - 1/OPT)^t. -/
theorem geometric_decrease
    (inst : SetCoverInstance)
    (seq : ℕ → S)
    (hGreedy : IsGreedySequence inst seq)
    (C_opt : Finset S)
    (hOpt : IsValidCover inst C_opt)
    (hOptPos : 0 < C_opt.card)
    (n : ℕ) (hn : n = inst.universe.card)
    (t : ℕ) :
    ((uncovered inst seq t).card : ℝ) ≤
      n * (1 - 1 / (C_opt.card : ℝ)) ^ t := by
  sorry

/-- **Termination bound**: The uncovered set becomes empty (greedy terminates)
    after at most OPT · ⌈ln(n)⌉ + 1 steps.

    Proof sketch: We need n · (1-1/OPT)^t < 1. Using (1-1/x)^x ≤ 1/e,
    after OPT · ln(n) steps: n · (1/e)^{ln(n)} = n · (1/n) = 1.
    So OPT · ln(n) + 1 steps suffice. -/
theorem greedy_terminates_in_log_steps
    (inst : SetCoverInstance)
    (seq : ℕ → S)
    (hGreedy : IsGreedySequence inst seq)
    (C_opt : Finset S)
    (hOpt : IsValidCover inst C_opt)
    (hOptPos : 0 < C_opt.card)
    (n : ℕ) (hn : n = inst.universe.card) (hn_pos : 0 < n) :
    ∃ k, k ≤ C_opt.card * (Nat.log 2 n + 1) + 1 ∧
      greedyTerminates inst seq k := by
  sorry

/-!
## The Harmonic Bound (Chvátal's Theorem)

The refined analysis: instead of the crude geometric → log bound, we use the
*charging argument*. When the uncovered count drops from `r` to `r - Δ`, we
charge `Δ` elements each `1/Δ'` where Δ' is the marginal gain. Summing over
all elements gives the harmonic series.
-/

/-- **Charging argument**: The total "charge" accumulated by the greedy algorithm
    across all steps where it covers elements is at most H(n), where each
    element that transitions from uncovered to covered when the uncovered count
    is `r` contributes a charge of `1/r` to its covering set. -/
theorem greedy_harmonic_charging
    (inst : SetCoverInstance)
    (seq : ℕ → S)
    (hGreedy : IsGreedySequence inst seq)
    (C_opt : Finset S)
    (hOpt : IsValidCover inst C_opt)
    (hOptPos : 0 < C_opt.card)
    (n : ℕ) (hn : n = inst.universe.card) (hn_pos : 0 < n)
    (k_greedy : ℕ)
    (hTerminates : greedyTerminates inst seq k_greedy) :
    (k_greedy : ℝ) ≤ C_opt.card * harmonicNumber n := by
  sorry

/-- **T5.12 (Derived Greedy Approximation Ratio)**: The greedy set cover
    algorithm uses at most OPT · H(n) sets, where H(n) is the n-th harmonic
    number and OPT is the optimal cover size.

    This is the Chvátal (1979) bound. The key difference from the current
    codebase: `h_step_decay` is no longer an assumption — it is derived from
    the greedy property via the pigeonhole argument. -/
theorem T5_12_greedy_approximation_ratio
    (inst : SetCoverInstance)
    (seq : ℕ → S)
    (hGreedy : IsGreedySequence inst seq)
    (C_opt : Finset S)
    (hOpt : IsValidCover inst C_opt)
    (hOptPos : 0 < C_opt.card)
    (n : ℕ) (hn : n = inst.universe.card) (hn_pos : 0 < n)
    (k_greedy : ℕ)
    (hTerminates : greedyTerminates inst seq k_greedy) :
    (k_greedy : ℝ) ≤ C_opt.card * (Real.log n + 1) := by
  sorry

/-!
## Log+1 Corollary and OPT Formulation
-/

/-- **Corollary**: Greedy uses at most OPT · (ln n + 1) sets.
    This follows from `T5_12` + `harmonicNumber_le_log_add_one`. -/
theorem T5_12_log_form
    (inst : SetCoverInstance)
    (seq : ℕ → S)
    (hGreedy : IsGreedySequence inst seq)
    (C_opt : Finset S)
    (hOpt : IsValidCover inst C_opt)
    (hOptPos : 0 < C_opt.card)
    (n : ℕ) (hn : n = inst.universe.card) (hn_pos : 0 < n)
    (k_greedy : ℕ)
    (hTerminates : greedyTerminates inst seq k_greedy) :
    (k_greedy : ℝ) ≤ C_opt.card * (Real.log ↑n + 1) := by
  sorry

/-- **Approximation ratio**: greedy / OPT ≤ H(n). -/
theorem greedy_approximation_ratio
    (inst : SetCoverInstance)
    (seq : ℕ → S)
    (hGreedy : IsGreedySequence inst seq)
    (C_opt : Finset S)
    (hOpt : IsValidCover inst C_opt)
    (hOptPos : 0 < C_opt.card)
    (n : ℕ) (hn : n = inst.universe.card) (hn_pos : 0 < n)
    (k_greedy : ℕ)
    (hTerminates : greedyTerminates inst seq k_greedy)
    (hk_pos : 0 < k_greedy) :
    (k_greedy : ℝ) / C_opt.card ≤ harmonicNumber n := by
  sorry

/-!
## Connection to Mutation Theory Formulation

The mutation testing set cover instance:
- Universe U = non-equivalent mutants
- Sets Sₜ = mutants killed by test t
- Greedy sequence = greedy test selection trajectory
- OPT = minimum test suite for full specification completeness (= κ)

Under this instantiation, T5.12 gives:
  |greedy trajectory| ≤ κ · H(|mutants|)
-/

/-- Specification complexity as minimum cover size. -/
def specComplexityAsCover (inst : SetCoverInstance) : ℕ :=
  sInf { k | ∃ C : Finset S, IsValidCover inst C ∧ C.card = k }

/-- **Mutation theory form**: The greedy test selection trajectory has length
    at most κ · H(n) where κ is the specification complexity (minimum cover)
    and n is the number of non-equivalent mutants. -/
theorem greedy_trajectory_bound_mutation
    (inst : SetCoverInstance)
    (seq : ℕ → S)
    (hGreedy : IsGreedySequence inst seq)
    (C_opt : Finset S)
    (hOpt : IsValidCover inst C_opt)
    (hOptPos : 0 < C_opt.card)
    (hMinimal : ∀ C' : Finset S, IsValidCover inst C' → C_opt.card ≤ C'.card)
    (n : ℕ) (hn : n = inst.universe.card) (hn_pos : 0 < n)
    (k_greedy : ℕ)
    (hTerminates : greedyTerminates inst seq k_greedy) :
    (k_greedy : ℝ) ≤ C_opt.card * (Real.log ↑n + 1) := by
  sorry

/-!
## Exponential Decay Lemma (standalone, for downstream use)

This is the key lemma that the current Backbone.lean uses as `h_step_decay`.
Here we state it as a *derived* consequence of greedy maximality.
-/

/-- **Exponential decay of survivors** (derived, not assumed):
    If the greedy sequence has the maximality property, then the survivor
    count satisfies the multiplicative decay bound at every step.

    This replaces `h_step_decay` as an assumption in the original codebase. -/
theorem exponential_decay_derived
    (inst : SetCoverInstance)
    (seq : ℕ → S)
    (hGreedy : IsGreedySequence inst seq)
    (C_opt : Finset S)
    (hOpt : IsValidCover inst C_opt)
    (hOptPos : 0 < C_opt.card) :
    ∀ k, ((uncovered inst seq (k + 1)).card : ℝ) ≤
      (uncovered inst seq k).card * (1 - 1 / (C_opt.card : ℝ)) := by
  sorry

/-- **Zero survivors from exponential decay**: If the survivor count drops
    geometrically, then after enough steps all elements are covered.
    Specifically, if t > OPT · ln(n), then uncovered(t) = 0.

    This is a pure analysis fact: n · (1-1/κ)^t < 1 when t > κ · ln(n). -/
theorem zero_survivors_from_decay
    (n κ : ℕ)
    (hκ_pos : 0 < κ)
    (hn_pos : 0 < n)
    (S_card : ℕ → ℕ)
    (hS0 : S_card 0 = n)
    (hDecay : ∀ i, (S_card (i + 1) : ℝ) ≤ S_card i * (1 - 1 / (κ : ℝ)))
    (t : ℕ)
    (ht : (t : ℝ) > κ * Real.log n) :
    S_card t = 0 := by
  sorry

end GapT5_12
