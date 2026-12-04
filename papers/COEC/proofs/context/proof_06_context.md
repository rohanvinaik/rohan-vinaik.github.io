# Context for Proof 06: Turing Universality of COEC

## Aristotle Run Status (2026-01-10)
- **`coec_turing_universal`**: ⚠️ AXIOM-DEPENDENT (requires tm_halting_undecidable)
- **`coec_halting_undecidable`**: ⚠️ AXIOM-DEPENDENT (uses undecidability axiom)
- **`coec_equilibrium_undecidable`**: ⚠️ AXIOM-DEPENDENT (follows from above)
- **`encoding_preserves_halting`**: ⚠️ Sorry required (construction verification)

## CRITICAL: Axiom Dependencies

This proof file uses the `tm_halting_undecidable` axiom from COEC_Shared.lean.
This axiomatizes Turing's 1936 result that the halting problem is undecidable.

**Required Axiom:**
```lean
axiom tm_halting_undecidable :
    ¬∃ (decide : TuringMachine → List Bool → Bool),
    ∀ tm input, decide tm input = true ↔ tm.halts input
```

Without this axiom (or a full Turing machine formalization in Lean), the
undecidability results cannot be proven from first principles.

## Overview

This proof establishes that COEC systems are Turing-complete.
There are 3 main theorems (plus supporting construction):
1. `coec_turing_universal` - COEC can simulate any Turing machine
2. `coec_halting_undecidable` - COEC halting is undecidable
3. `coec_equilibrium_undecidable` - COEC equilibrium reachability is undecidable
4. `encoding_preserves_halting` - Supporting lemma for explicit encoding

---

## Background: Turing Machine Structures in the File

```lean
structure TuringMachine where
  numStates : ℕ
  transition : Fin numStates → Bool → Fin numStates × Bool × Bool
  initial : Fin numStates
  accept : Set (Fin numStates)

structure TMConfig (tm : TuringMachine) where
  state : Fin tm.numStates
  tape : ℤ → Bool
  head : ℤ

def TuringMachine.halts (tm : TuringMachine) (input : List Bool) : Prop := ...

structure COECSystem (n : ℕ) where
  Ω : Type*
  meas : MeasurableSpace Ω
  constraints : Fin n → (Ω → ℝ)
  ...
  Φ : Ω → Ω  -- Evolution operator
```

---

## Theorem 1: coec_turing_universal

### Statement
```lean
theorem coec_turing_universal :
    ∃ (n : ℕ) (encode : TuringMachine → COECSystem n),
    ∀ tm input, tm.halts input ↔ ∃ ω₀ : (encode tm).Ω, (encode tm).reachesEquilibrium ω₀
```

### Proof Strategy

Construct explicit encoding of TM as COEC system.

**State Space:**
```
Ω = (ℤ → Bool) × ℤ × Fin numStates
    ↑ tape       ↑ head  ↑ current state
```

**Evolution Operator Φ:**
```
Φ(tape, head, state) =
  let (newState, writeSymbol, moveRight) = tm.transition state (tape head)
  (tape.update head writeSymbol,
   head + (if moveRight then 1 else -1),
   newState)
```

**Constraints:**
For each (state, symbol) pair, define a constraint that is 1 when the TM is in that
configuration and correctly transitions.

```lean
theorem coec_turing_universal := by
  -- Number of constraints = 2 * numStates (for binary alphabet)
  -- But numStates varies per TM, so we need a uniform bound

  -- Option 1: Use Universal TM with fixed state count
  -- Option 2: Parameterize by TM

  -- Construct the encoding
  let encode : TuringMachine → COECSystem _ := fun tm => {
    Ω := (ℤ → Bool) × ℤ × Fin tm.numStates
    meas := inferInstance
    constraints := fun ⟨q, a⟩ ⟨tape, head, state⟩ =>
      if state = q ∧ tape head = a then 1 else 0
    constraints_measurable := fun _ => measurable_const  -- Simplified
    constraints_bounded := fun _ _ => ⟨le_refl 0, le_refl 1⟩  -- 0 or 1
    Φ := fun ⟨tape, head, state⟩ =>
      let symbol := tape head
      let (newState, writeSymbol, moveRight) := tm.transition state symbol
      (Function.update tape head writeSymbol,
       head + (if moveRight then 1 else -1),
       newState)
    Φ_measurable := by measurability  -- May need work
    R := 1
    I := fun _ => 1
    P := fun _ => 1
  }

  -- The key issue: n must be uniform across all TMs
  -- This requires either:
  -- 1. Universal TM encoding (fixed n)
  -- 2. Accepting that n depends on tm.numStates

  sorry
```

### Mathematical Justification

The encoding preserves halting behavior:
- TM reaches accepting state ⟺ COEC reaches fixed point of Φ
- Fixed point: Φ(ω) = ω means state is unchanging
- For accepting states, we can define Φ to be identity

### Difficulty Assessment
HARD - Requires careful construction and type management.
The main challenge is handling variable numStates across different TMs.

---

## Theorem 2: coec_halting_undecidable

### Statement
```lean
theorem coec_halting_undecidable :
    ¬∃ (n : ℕ) (decide : COECSystem n → Bool), ∀ sys, decide sys = true ↔ sys.systemHalts
```

### Proof Strategy

Reduction from TM halting problem.

```lean
theorem coec_halting_undecidable := by
  intro ⟨n, decide, h_correct⟩

  -- If we have a decider for COEC halting, we can decide TM halting

  -- Get encoding from universality theorem
  obtain ⟨m, encode, h_encode⟩ := coec_turing_universal

  -- Problem: m might not equal n
  -- Need to show we can still reduce

  -- If COEC halting decidable, then for encoded TMs:
  -- decide (encode tm) = true ↔ (encode tm).systemHalts
  --                          ↔ tm.halts input  (by h_encode)

  -- But TM halting is undecidable (Turing 1936)
  -- This is an axiom or imported from computability theory

  sorry -- Requires Turing undecidability axiom
```

### Required Axiom

```lean
axiom turing_halting_undecidable :
    ¬∃ (decide : TuringMachine → List Bool → Bool),
    ∀ tm input, decide tm input = true ↔ tm.halts input
```

### Proof Outline

```lean
theorem coec_halting_undecidable := by
  intro ⟨n, decide, h_correct⟩
  apply turing_halting_undecidable
  obtain ⟨m, encode, h_encode⟩ := coec_turing_universal

  -- Construct TM decider from COEC decider
  use fun tm input =>
    -- Need to handle type mismatch between n and m
    sorry

  intro tm input
  -- Show equivalence using h_encode and h_correct
  sorry
```

### Difficulty Assessment
HARD - Requires:
1. Computability theory axioms
2. Handling type mismatches in n
3. Proper reduction construction

---

## Theorem 3: coec_equilibrium_undecidable

### Statement
```lean
theorem coec_equilibrium_undecidable :
    ¬∃ (n : ℕ) (decide : (sys : COECSystem n) → sys.Ω → Bool),
    ∀ sys ω₀, decide sys ω₀ = true ↔ sys.reachesEquilibrium ω₀
```

### Proof Strategy

Corollary of `coec_halting_undecidable`.

```lean
theorem coec_equilibrium_undecidable := by
  intro ⟨n, decide, h_correct⟩

  -- If we can decide equilibrium reachability for each initial state,
  -- we can decide system halting (∃ ω₀ with equilibrium)

  -- For finite state spaces, this is decidable
  -- For infinite, the existential quantifier may not be decidable

  -- The reduction: given decide for individual states,
  -- construct decider for system halting

  apply coec_halting_undecidable
  use n
  use fun sys =>
    -- If Ω is finite, we could enumerate
    -- Otherwise, this construction fails
    sorry

  intro sys
  -- Show equivalence
  sorry
```

### Difficulty Assessment
MEDIUM - Follows from `coec_halting_undecidable` but needs careful handling of
the quantifier over initial states.

---

## Key Mathematical Concepts

### Turing Machine ↔ COEC Correspondence

| TM Concept | COEC Equivalent |
|------------|-----------------|
| State | Fin numStates component of Ω |
| Tape | ℤ → Bool component of Ω |
| Head position | ℤ component of Ω |
| Transition | Evolution operator Φ |
| Accepting state | Fixed point of Φ |
| Halting | Reaching equilibrium |

### Why This Works

1. **Turing completeness**: Any computation can be expressed as TM
2. **Faithful simulation**: COEC Φ exactly mimics TM transitions
3. **Halting correspondence**: Fixed points ⟺ accepting configurations
4. **Undecidability transfer**: If TM halting undecidable, COEC halting undecidable

---

## Mathlib Support

Mathlib has limited computability theory support. You may need:

```lean
-- Define or axiomatize:
axiom turing_halting_undecidable :
    ¬∃ (decide : TuringMachine → List Bool → Bool),
    ∀ tm input, decide tm input = true ↔ tm.halts input

-- Or use Mathlib.Computability if available
-- import Mathlib.Computability.TuringMachine
```

### Key Tactics

```lean
-- For construction:
use       -- Provide witnesses for existentials
refine    -- Partial construction with placeholders
exact     -- Exact match

-- For contradiction:
intro     -- Assume the negated statement
apply     -- Apply known undecidability
absurd    -- Derive contradiction
```

---

## Alternative Approach: Axiomatize

If direct proof is too complex, axiomatize the key results:

```lean
-- Axiom: COEC simulates TMs
axiom coec_simulates_tm : ∀ tm, ∃ (n : ℕ) (sys : COECSystem n),
    ∀ input, tm.halts input ↔ sys.systemHalts

-- Axiom: TM halting is undecidable
axiom tm_halting_undecidable : ¬∃ f, ∀ tm input, f tm input = true ↔ tm.halts input

-- Then theorems follow by simple reduction
theorem coec_halting_undecidable : ... := by
  intro ⟨n, decide, h⟩
  apply tm_halting_undecidable
  -- Construct TM decider using coec_simulates_tm
  sorry
```

---

## Summary

| Theorem | Difficulty | Key Challenge |
|---------|------------|---------------|
| `coec_turing_universal` | HARD | Type management, uniform n |
| `coec_halting_undecidable` | HARD | Needs computability axioms |
| `coec_equilibrium_undecidable` | MEDIUM | Follows from above |

All three theorems are fundamentally about computability theory.
Direct Lean proofs require either:
1. Mathlib computability imports, OR
2. Custom axioms for Turing undecidability, OR
3. Documented `sorry` with mathematical justification
