---
tags: [paper, reference]
type: reference
stream: constraint-otp
concepts: [Orthogonal Ternary Projection, ARC-2 Solver, Informational Zero]
---

# OTP Framework for ARC-AGI: A Conceptual Summary

**Purpose**: This document distills the key concepts from Orthogonal Ternary Projection (OTP) theory that are relevant to the ARC-AGI architecture. It's designed to be readable without the full theoretical background.

---

## The Core Insight

Traditional binary encoding treats information as presence/absence:
- **1** = "this feature is present"
- **0** = "this feature is absent"

OTP uses a **ternary** alphabet that fundamentally changes what "zero" means:
- **+1** = "this feature is present"
- **-1** = "this feature is the opposite"
- **0** = "this feature is *orthogonal* to this measurement"

The crucial difference: **Zero doesn't mean "no information"—it means "this dimension doesn't apply."**

---

## 1. Informational Zeros

### The Concept

In OTP, a zero is not silence—it's a confident statement that the current observation is *perpendicular* to a particular measurement axis. It's like asking "how loud is this color?" The question doesn't make sense, so the answer is orthogonal (zero), not quiet (low value).

### Application to ARC

**Traditional view of ARC grids:**
```
Background pixel = absence of information (empty)
Foreground pixel = presence of information (signal)
```

**OTP view:**
```
Background pixel = "I am confidently NOT part of the transformation"
Foreground pixel = "I am confidently PART of the transformation"
```

The background is doing **active exclusion**. When you see empty space in an ARC puzzle, you're not seeing "nothing"—you're seeing "this region is transparent to the transformation."

**Why this matters:**
- The shape of negative space is as informative as positive space
- Objects clustered in corners tells you "the center is orthogonal to this transformation"
- Background should be encoded as a specific basis vector (not ignored)

---

## 2. Observer-Dependent Information (Multiple Lenses)

### The Concept

Information is not intrinsic to data—it exists in the relationship between data and the observer measuring it. Different observers (measurement frames) extract different information from the same data.

When you measure data through a particular "lens" and get a **flat distribution** (no prominent peaks), this tells you the data is "transparent" to that measurement axis. The flatness itself is information.

### Application to ARC

We encode each ARC grid through **5 orthogonal lenses**:

| Lens | What it measures | Good for detecting |
|------|------------------|-------------------|
| **Color** | Color identity, relationships | Recoloring, color swaps |
| **Position** | Spatial location, physics | Translation, gravity, alignment |
| **Shape** | Local patterns, gestalts | Rotation, reflection, scaling |
| **Topology** | Connectivity, containment | Nesting, flood fill, boundaries |
| **Gestalt** | Global structure, symmetry | Tiling, symmetry restoration |

**The key insight:** When a lens gives a **peaked distribution** (one transformation scores much higher than others), that lens is discriminative for this puzzle. When a lens gives a **flat distribution** (all transformations score similarly), the puzzle is "orthogonal" to that dimension.

**Both outcomes are information:**
- Peaked → "Use this lens to solve"
- Flat → "Solution doesn't involve this dimension" (constraint)

---

## 3. Complementary Sparsity

### The Concept

In any rich enough encoding, at least one channel will be sparse relative to the input. Dense activation in one channel implies sparse activation in complementary channels.

This is like rods vs. cones in the eye:
- Rods: High sensitivity, low resolution, no color
- Cones: Low sensitivity, high resolution, color

They're not redundant—they're **complementary**. Each is optimized for a different regime.

### Application to ARC

```
If puzzle has dense color changes → Position lens is sparse
If puzzle has dense movement    → Color lens is sparse
If puzzle has dense topology    → Gestalt lens might be sparse
```

The sparse channel provides cleaner signal for transformation detection. We automatically get noise robustness because we can use whichever channel has better signal-to-noise ratio for each puzzle.

---

## 4. Progressive Revelation (The Monty Hall Effect)

### The Concept

In the Monty Hall problem, when the host opens a door to reveal a goat, he's not just removing an option—he's **concentrating probability** on the remaining doors. The revealed goat is information that changes everything.

Similarly, in OTP, confident exclusions (zeros) concentrate probability mass on the remaining possibilities. Each "this isn't it" is as informative as "this is it."

### Application to ARC

Each training example acts like Monty revealing a goat:

```
Example 1: Generate candidates from discriminative lens
           → 1000 candidates

Example 2: Apply transformation, compare to expected output
           → 90% fail (these zeros are INFORMATION)
           → 100 survivors

Example 3: Apply again
           → 90% fail (more information)
           → 10 survivors
```

**The math:**
- If each example eliminates 90% of false candidates
- 3 examples: 1000 → 100 → 10 → 1

**Key principle:** Failed matches are not "noise to ignore"—they're confident exclusions that constrain the solution space.

---

## 5. The Ternary Encoding Strategy

### For Pixels

```
Color = 0 (background):
  → Encode as BASIS_BACKGROUND (orthogonal to transformation space)
  → NOT as zero vector (which would be invisible)

Color ≠ 0 (foreground):
  → Encode position, color, neighborhood, physics properties
  → This is SIGNAL: "I participate in the transformation"
```

### For Lenses

```
Peaked distribution (discrimination > threshold):
  → This lens is ACTIVE for this puzzle
  → Use it to generate/filter candidates

Flat distribution (discrimination < threshold):
  → This lens is ORTHOGONAL to this puzzle
  → Add to constraints: "solution doesn't require this lens"
```

### For Transformations

```
Match succeeded:
  → +1: "This transformation explains this example"

Match failed:
  → 0: "This transformation is orthogonal to this example"
  → (Not -1, because it's not the opposite—it just doesn't apply)
```

---

## 6. Summary: OTP Design Principles for ARC

| Principle | Implementation |
|-----------|----------------|
| **Informational zeros** | Background pixels are signal, not absence |
| **Multiple lenses** | 5 orthogonal encoding channels |
| **Discrimination analysis** | Peaked vs flat distributions |
| **Flat = constraint** | Orthogonal lenses constrain solution space |
| **Complementary sparsity** | Use the sparse channel for cleaner signal |
| **Progressive revelation** | Each example eliminates ~90% of candidates |
| **Zeros as information** | Failed matches concentrate probability |

---

## 7. Visual Intuition

Think of it like this:

**Traditional approach:** "What transformation fits?"
- Try transformations, count successes
- Ignore failures

**OTP approach:** "What can we eliminate?"
- Each lens that doesn't discriminate eliminates transformation families
- Each failed example eliminates specific candidates
- Each zero is a constraint that concentrates probability
- Solution emerges when only one possibility remains

It's the difference between:
- **Search** (looking for the needle)
- **Elimination** (removing everything that isn't the needle)

With good encoding, elimination is exponentially faster.

---

## 8. Why This Matters for ARC

ARC puzzles are designed to test fluid intelligence—the ability to solve novel problems without relying on memorized patterns. The OTP approach is well-suited because:

1. **No training required**: We eliminate possibilities, not learn patterns
2. **Handles novelty**: Each puzzle is fresh; we just encode and eliminate
3. **Small data works**: 3 examples is plenty for constraint propagation
4. **Exploits structure**: Background, symmetry, physics all provide constraints
5. **Natural compositionality**: Transformations compose; constraints compose

The hypothesis: With proper OTP-grounded encoding, most ARC puzzles reduce to 1-10 candidates after constraint propagation, solvable without any sophisticated reasoning.

---

*"The answer is what remains after you've eliminated everything that it can't be."*

## Related Concepts

- [[Orthogonal Ternary Projection]] — Ternary encoding theory
- [[ARC-2 Solver]] — ARC benchmark solver
- [[Informational Zero]] — Active absence as information
