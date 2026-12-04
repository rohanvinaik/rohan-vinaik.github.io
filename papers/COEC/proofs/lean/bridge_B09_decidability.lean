import Mathlib

/-!
# Bridge Theorem B9: Decidability Boundary

Determining whether two COEC equilibria are equivalent is:
- Decidable when the state space is finite (exhaustive comparison)
- Undecidable when the state space is infinite (reduces to halting)

This follows from Mutation Theory Phase 1: equivalent mutant detection
is decidable for finite domains, undecidable for Turing-complete languages.
Under the B1 embedding, COEC equilibrium equivalence = mutant equivalence.

## Contents
- decidability_finite: equivalence is decidable for finite domains
- undecidability_infinite: equivalence is undecidable for infinite domains (axiom)
-/

open MeasureTheory Topology Filter Real

/--
**B9: Decidability boundary for COEC equivalence (finite case).**

Determining whether two COEC equilibria are equivalent is decidable
when the state space is finite (exhaustive comparison).

This follows from Mutation Theory Phase 1: equivalent mutant detection
is decidable for finite domains. Under the B1 embedding,
COEC equilibrium equivalence = mutant equivalence.
-/
def decidability_finite
    (D R : Type) [Fintype D] [DecidableEq D] [DecidableEq R]
    (sem : D → R) (sem' : D → R) :
    -- Equivalence is decidable: we can check forall x, sem x = sem' x
    Decidable (∀ x, sem x = sem' x) :=
  Fintype.decidableForallFintype

/--
The undecidability result for infinite domains is stated as an axiom,
following the pattern of COEC proofs 06-07 (Turing 1936 / Rado 1962).
The proof reduces from the halting problem.
-/
axiom undecidability_infinite :
  ¬∃ (decide : (ℕ → ℕ) → (ℕ → ℕ) → Bool),
    ∀ f g, decide f g = true ↔ ∀ n, f n = g n
