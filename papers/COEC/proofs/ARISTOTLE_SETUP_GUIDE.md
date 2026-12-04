# Aristotle Proof Runner Setup Guide

A comprehensive guide for setting up and running Lean 4 proofs with the Aristotle theorem prover. This document captures lessons learned from extensive debugging sessions to prevent common pitfalls.

## Table of Contents

1. [Overview](#overview)
2. [Critical Requirements](#critical-requirements)
3. [Proof File Structure](#proof-file-structure)
4. [Common Pitfalls and Fixes](#common-pitfalls-and-fixes)
5. [Running the Pipeline](#running-the-pipeline)
6. [Monitoring and Debugging](#monitoring-and-debugging)
7. [Checklist Before Running](#checklist-before-running)

---

## Overview

Aristotle is an AI theorem prover CLI for Lean 4 that attempts to fill `sorry` placeholders with actual proofs. It works by:

1. Loading your Lean file into its environment
2. Analyzing the `sorry` placeholders
3. Attempting to construct proofs using Mathlib and provided context
4. Outputting a new file with proofs filled in (or the same `sorry` if it fails)

**Key Understanding:** Aristotle treats context files as *hints for the AI*, NOT as actual Lean imports. Your proof files must be **completely self-contained**.

---

## Critical Requirements

### 1. Proofs Must Be Self-Contained

**THE MOST IMPORTANT RULE:** Every proof file must compile standalone with only `import Mathlib`.

```lean
-- CORRECT: All types defined inline
import Mathlib

structure MyCustomType where
  field1 : ℕ
  field2 : Bool

theorem my_theorem : ... := by
  sorry
```

```lean
-- WRONG: Referencing types from another file
import Mathlib

-- This will FAIL - Aristotle cannot resolve COEC_Shared imports
theorem my_theorem (sys : COECSystem) : ... := by
  sorry
```

**Why:** When you pass `--context-files COEC_Shared.lean`, Aristotle uses that file as context for the AI to understand your code, but it does NOT actually import it into the Lean environment.

### 2. No Custom Axioms

Aristotle rejects files with `axiom` declarations, reporting "Unexpected axioms were added during verification."

```lean
-- WRONG: Will cause Aristotle to fail loading
axiom my_axiom : ∀ x, P x

-- CORRECT: Use theorem with sorry instead
/-- Well-known result (Citation). Stated as theorem for Aristotle compatibility. -/
theorem my_axiom : ∀ x, P x := by
  -- Standard result from [field]. Cannot be proven without [infrastructure].
  sorry
```

### 3. Avoid Mathlib Name Collisions

Mathlib defines many common names. If you define a type/class that collides, Aristotle will fail with "X has already been declared."

**Known Collisions:**
- `Computable` - use `TotalComputable` or namespace it
- `Problem` - generally safe but check
- `Configuration` - may collide in some contexts

```lean
-- WRONG: Collides with Mathlib.Computability.Primrec
class Computable (f : ℕ → ℕ) : Prop where
  computable : True

-- CORRECT: Renamed to avoid collision
class TotalComputable (f : ℕ → ℕ) : Prop where
  computable : True
```

**How to check:** Search Mathlib docs or try compiling your file standalone.

### 4. Avoid Trivially Satisfiable Predicates

If you define a class/predicate that Aristotle can trivially prove for ANY function,
your theorems may become provably FALSE.

```lean
-- WRONG: Any function is trivially TotalComputable since True is always provable
class TotalComputable (f : ℕ → ℕ) : Prop where
  computable : True

-- With this definition, Aristotle will CORRECTLY negate theorems like:
-- "∀ f, TotalComputable f → busyBeaver dominates f"
-- because busyBeaver itself is TotalComputable!

-- CORRECT: Use opaque to block trivial instantiation
opaque TotalComputable : (ℕ → ℕ) → Prop
```

**Rule:** If a predicate represents a non-trivial property (like computability),
make it `opaque` so Aristotle can't prove/disprove it for specific functions.

### 5. Use Proper Types, Not Type Aliases in Structures

Type aliases with anonymous constructor notation cause errors.

```lean
-- WRONG: stateSpace is a type alias, can't use ⟨...⟩ notation
structure TMtoCOECEncoding (tm : TuringMachine) where
  stateSpace : Type* := (ℤ → Bool) × ℤ × Fin tm.numStates
  evolve : stateSpace → stateSpace := fun ⟨tape, head, state⟩ => ...
  -- Error: "Invalid ⟨...⟩ notation: The expected type `stateSpace` is not an inductive type"

-- CORRECT: Define type alias separately, use explicit tuple access
abbrev TMStateSpace (tm : TuringMachine) := (ℤ → Bool) × ℤ × Fin tm.numStates

def TMStateSpace.evolve {tm : TuringMachine} (s : TMStateSpace tm) : TMStateSpace tm :=
  let tape := s.1
  let head := s.2.1
  let state := s.2.2
  -- ... use s.1, s.2.1, s.2.2 instead of ⟨tape, head, state⟩
```

### 6. Inline All Required Definitions

If your proof needs custom structures, they must be defined in the same file:

```lean
import Mathlib

open MeasureTheory Topology Filter

/-! ## Inline Definitions -/

/-- Custom structure for this proof -/
structure COECSystem (n : ℕ) where
  Ω : Type*
  meas : MeasurableSpace Ω
  constraints : Fin n → (Ω → ℝ)
  -- ... all fields

/-- Helper lemma -/
lemma helper_lemma : ... := by
  -- proof or sorry

/-! ## Main Theorems -/

theorem main_theorem : ... := by
  sorry
```

---

## Proof File Structure

### Recommended Template

```lean
import Mathlib

/-!
# Proof Title

Section: X.Y Section Name
Discipline: Mathematics Area
Complexity: Complexity Class
Dependencies: [list of proof numbers this depends on]

Brief description of what this proof establishes.

## Mathematical Background
Explain the theory behind the proof.

## Proof Strategy
Outline how the proof should work.
-/

open MeasureTheory Topology Filter  -- Common opens

/-! ## Inline Definitions -/

-- All structures, types, helper lemmas defined here
structure MyType where
  ...

/-- Helper lemma with proof or sorry -/
lemma helper : ... := by
  ...

/-! ## Main Theorems -/

/--
Detailed docstring explaining:
- What the theorem states
- Why it's true (mathematical intuition)
- Suggested proof approach

**Proof Strategy:**
1. Step one
2. Step two
3. etc.
-/
theorem main_theorem : statement := by
  sorry

/-! ## Summary -/
/-
| Theorem | Status | Notes |
|---------|--------|-------|
| theorem1 | sorry | Needs X |
-/
```

### Context Files

Context files (`context/proof_XX_context.md`) provide hints to Aristotle's AI:

```markdown
# Proof XX Context

## Key Mathlib Lemmas
- `Finset.sum_nonneg` - sum of non-negative terms is non-negative
- `Real.add_pow_le_pow_mul_pow_of_sq_le_sq` - power inequalities

## Proof Hints
- Use induction on the list length
- Apply `Function.iterate` for multi-step evolution
- The key insight is that X implies Y

## Similar Proofs in Mathlib
- `MeasureTheory.Measure.restrict_apply`
- `Topology.Compactness.isCompact_univ`
```

---

## Common Pitfalls and Fixes

### Pitfall 1: "Function expected at X"

**Cause:** Referencing a type from COEC_Shared.lean that isn't defined in the proof file.

**Fix:** Copy the type definition into your proof file.

```lean
-- Add this to your proof file:
structure FlowProperty {Ω : Type*} (flow : ℝ → Ω → Ω) : Prop where
  semigroup : ∀ s t ω, flow (s + t) ω = flow s (flow t ω)
  identity : ∀ ω, flow 0 ω = ω
```

### Pitfall 2: "Unexpected axioms were added"

**Cause:** Using `axiom` keyword.

**Fix:** Convert to theorem with sorry:

```lean
-- Before (fails)
axiom halting_undecidable : ¬∃ f, Decidable f

-- After (works)
theorem halting_undecidable : ¬∃ f, Decidable f := by
  sorry
```

### Pitfall 3: "X has already been declared"

**Cause:** Name collision with Mathlib.

**Fix:** Rename your type/class:

```lean
-- Before
class Computable (f : ℕ → ℕ) : Prop

-- After
class TotalComputable (f : ℕ → ℕ) : Prop
```

### Pitfall 4: Proof Regresses (more sorries after run)

**Cause:** Aristotle sometimes generates invalid proofs that add sorries.

**Fix:**
1. Check the `_aristotle.lean` output file
2. If it's worse, keep the original source file
3. Don't re-run proofs that are already in good state

### Pitfall 5: Proofs Take Forever

**Cause:** Complex proofs can take 5-6+ hours each.

**Fix:**
- Use `caffeinate -is` to prevent sleep (handled by `run_overnight.sh`)
- Run in background with `nohup`
- Monitor with `tail -f` on log files

### Pitfall 6: "Invalid ⟨...⟩ notation: not an inductive type"

**Cause:** Using anonymous constructor notation with type aliases.

**Fix:** Use explicit tuple access instead of pattern matching:

```lean
-- Before (fails)
structure Encoding where
  stateSpace : Type* := A × B × C
  evolve : stateSpace → stateSpace := fun ⟨a, b, c⟩ => ...

-- After (works)
abbrev StateSpace := A × B × C
def evolve (s : StateSpace) : StateSpace :=
  let a := s.1
  let b := s.2.1
  let c := s.2.2
  ...
```

### Pitfall 7: Aristotle Negates Your Theorem

**Cause:** Your theorem is actually FALSE with your definitions.

**Example:** With a trivially satisfiable class like `class Computable where computable : True`,
every function is Computable, so "BB dominates all computable functions" is false.

**Fix:** Use `opaque` for non-trivial predicates:

```lean
-- Makes TotalComputable truly opaque - can't prove it for arbitrary functions
opaque TotalComputable : (ℕ → ℕ) → Prop
```

### Pitfall 8: Universe Constraint Errors

**Cause:** Mixing Type and Type* in structures.

**Fix:** Be consistent with universe levels, or use `Type*` everywhere.

---

## Running the Pipeline

### Single Proof

```bash
python3 run_stage.py proof 2  # Run proof_02 only
```

### Sequence of Proofs

Edit `PROOF_SEQUENCE` in `run_stage.py`:

```python
# Only run proofs that need work
PROOF_SEQUENCE = [2, 3, 6, 7]  # Skip already-proven proofs
```

Then run:

```bash
python3 run_stage.py sequence
```

### Overnight Run (Recommended)

```bash
./run_overnight.sh background
```

This runs with:
- `nohup` for terminal disconnect protection
- `caffeinate -is` for sleep prevention
- Logging to `logs/overnight_run_YYYYMMDD_HHMMSS.log`

### Check Status

```bash
python3 run_stage.py status
```

Output shows:
- ✓ PROVEN - all sorries filled
- ◐ PARTIAL (X→Y) - some progress (X original sorries, Y remaining)
- ○ ATTEMPTED - ran but no progress
- PENDING - not yet run

---

## Monitoring and Debugging

### Log Files

```bash
# Main overnight log
tail -f logs/overnight_run_*.log

# Detailed run log
tail -f logs/coec_proofs_*.log

# Latest log symlink
tail -f logs/latest.log
```

### Check if Running

```bash
ps aux | grep aristotle
ps aux | grep run_stage
```

### Kill a Run

```bash
# Find PID from run_overnight.sh output or ps aux
kill <PID>
```

### View Aristotle Output

```bash
# Check what Aristotle produced
cat lean/proof_XX_aristotle.lean

# Compare to original
diff lean/proof_XX.lean lean/proof_XX_aristotle.lean
```

### Common Log Messages

| Message | Meaning |
|---------|---------|
| "Aristotle failed to load this code" | File has syntax error or forbidden construct |
| "Unexpected axioms" | Remove `axiom` declarations |
| "has already been declared" | Name collision with Mathlib |
| "◐ partial (sorries: X → Y)" | Made progress, Y sorries remain |
| "○ unchanged" | No progress made |

---

## Checklist Before Running

### Pre-Run Verification

- [ ] **Self-contained:** File compiles with only `import Mathlib`
- [ ] **No axioms:** All axioms converted to `theorem ... := by sorry`
- [ ] **No name collisions:** Custom types don't shadow Mathlib names
- [ ] **Inline definitions:** All required structures/types defined in file
- [ ] **Context file exists:** `context/proof_XX_context.md` has helpful hints

### Test Compilation

```bash
# Quick syntax check (doesn't verify proofs)
cd lean
lake env lean proof_XX.lean 2>&1 | head -20
```

### Verify PROOF_SEQUENCE

```bash
# Check which proofs will run
grep "PROOF_SEQUENCE" run_stage.py
```

### Check Current Status

```bash
python3 run_stage.py status
```

Ensure you're not re-running:
- Already proven proofs (waste of time)
- Proofs with only negated theorems as sorries (can't be fixed)

---

## Quick Reference

### File Locations

| File | Purpose |
|------|---------|
| `lean/proof_XX.lean` | Source proof files |
| `lean/proof_XX_aristotle.lean` | Aristotle output |
| `lean/COEC_Shared.lean` | Shared definitions (context only!) |
| `context/proof_XX_context.md` | AI hints for each proof |
| `logs/` | All log files |
| `run_stage.py` | Main runner script |
| `run_overnight.sh` | Background runner wrapper |

### Commands

```bash
# Status
python3 run_stage.py status

# Single proof
python3 run_stage.py proof 2

# Sequence
python3 run_stage.py sequence

# Overnight background
./run_overnight.sh background

# Monitor
tail -f logs/overnight_run_*.log
```

### Aristotle CLI (for reference)

```bash
aristotle prove-from-file proof.lean \
  --no-validate-lean-project \
  --no-auto-add-imports \
  --output-file proof_aristotle.lean \
  --context-files context1.lean context2.md
```

---

## Troubleshooting Flowchart

```
Aristotle fails to load file
    │
    ├─► "Function expected at X"
    │   └─► Inline the definition of X from COEC_Shared.lean
    │
    ├─► "Unexpected axioms"
    │   └─► Convert `axiom` to `theorem ... := by sorry`
    │
    ├─► "X has already been declared"
    │   └─► Rename X to avoid Mathlib collision
    │
    ├─► "Invalid ⟨...⟩ notation: not an inductive type"
    │   └─► Use s.1, s.2.1 instead of pattern matching on type aliases
    │
    ├─► "Universe constraint" errors
    │   └─► Check Type vs Type* consistency in structures
    │
    └─► Other syntax error
        └─► Test with `lake env lean file.lean`

Aristotle NEGATES your theorem
    │
    ├─► Your theorem is FALSE with current definitions!
    ├─► Check if predicates are trivially satisfiable
    ├─► Use `opaque` for non-trivial properties
    └─► Review mathematical correctness of statement

Proof runs but no progress
    │
    ├─► Check context file has good hints
    ├─► Simplify theorem statement if possible
    ├─► Add helper lemmas that are easier to prove
    └─► Check if theorem depends on another sorry

Proof regresses (more sorries)
    │
    └─► Keep original file, skip this proof in sequence
```

---

## Version History

- **2026-01-11 (v2):** Added new pitfalls discovered in second overnight run:
  - Pitfall 6: Type aliases with anonymous constructor notation
  - Pitfall 7: Aristotle negates theorems when predicates are trivially satisfiable
  - Pitfall 8: Universe constraint errors
  - Fixed proof_06: Replaced structure-embedded type alias with `abbrev`
  - Fixed proof_07: Changed `class TotalComputable` to `opaque TotalComputable`

- **2026-01-11 (v1):** Initial document created after extensive debugging
  - Captured lessons from proof_03 (FlowProperty), proof_06 (axiom), proof_07 (Computable collision)
