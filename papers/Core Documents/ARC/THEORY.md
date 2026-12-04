---
tags: [paper, reference]
type: reference
stream: constraint-otp
concepts: [ARC-2 Solver, Orthogonal Ternary Projection, Geometric Semantic Encoding, Informational Zero, FDSC Framework]
---

# The Theory of Constraint-Navigating Intelligence

## A Scale-Aware Architecture for Fluid Reasoning

**Version**: 1.0
**Date**: January 2026
**Tagline**: *"What is this, an AGI for ants?"*

---

## Abstract

This document articulates the theoretical foundations of a constraint-navigating intelligence system that solves ARC (Abstraction and Reasoning Corpus) tasks without language models, neural training, or brute force search. The architecture demonstrates that **fluid intelligence emerges from principled elimination within structured representation spaces**, not from pattern matching over massive datasets.

The key insight: it is far easier to confidently exclude impossibilities than to directly identify solutions. By encoding transformations in high-dimensional vector space and exploiting sparse ternary representations where "silence itself becomes a powerful signal," we transform an intractable O(n^k) exhaustive search into guided O(k log n) descent through principled elimination.

---

## 1. Introduction: The Problem of Fluid Intelligence

### 1.1 What ARC Tests

The Abstraction and Reasoning Corpus was designed by Fran&ccedil;ois Chollet specifically to test *fluid intelligence*—the ability to solve novel problems through reasoning rather than retrieved knowledge. Unlike benchmarks that reward crystallized knowledge (facts, patterns, procedures learned from training), ARC tasks require:

- **Novel recombination**: Each task is unique; memorization provides no advantage
- **Few-shot learning**: Only 2-4 example input-output pairs per task
- **Spatial reasoning**: Grid-based transformations requiring geometric understanding
- **Compositionality**: Complex transformations built from simpler operations

Current AI systems struggle with ARC precisely because they excel at crystallized intelligence—learning statistical regularities from massive datasets—while lacking the compositional reasoning mechanisms that humans naturally employ.

### 1.2 The Domain-General Claim

This architecture was not designed for ARC. It was **ported** from Geometric Semantic Encoding (GSE), a symbolic semantic parser for natural language that decomposed words into 62 primitives from Anna Wierzbicka's Natural Semantic Metalanguage.

| System | Domain | Primitives | Lexicon | Performance |
|--------|--------|------------|---------|-------------|
| GSE | NLP | 62 NSM primes | 16,004 words | 100% antonym detection |
| ARC | Vision | 200+ spatial ops | 400+ task decompositions | Growing solve rate |

**The port took approximately two hours.** The core architecture transferred unchanged because both domains share the same fundamental structure:

```
GSE:  word → sentence → paragraph → text
ARC:  pixel → motif → figure → grid
```

Both are hierarchical compositions where meaning emerges from binding primitives into structures.

### 1.3 What This Document Demonstrates

We articulate a theory of intelligence that:

1. **Defines intelligence operationally** as constraint field navigation
2. **Provides mathematical foundations** via hyperdimensional computing
3. **Shows why elimination beats selection** for tractable search
4. **Demonstrates emergent reasoning** from simple learning rules
5. **Runs on a laptop** in milliseconds per task

This is not a language model, not a neural network, not a search algorithm. It is a **cognitive architecture** that exhibits the hallmarks of general intelligence: representation, routing, learning, and compositional generalization.

---

## 2. What is Intelligence? A Grounded Definition

### 2.1 The Operational Definition

> **Intelligence is the ability to navigate constraint fields by activating appropriate operations from an ontological vocabulary based on structural pattern matching.**

This definition has measurable components:

| Component | Description | Implementation |
|-----------|-------------|----------------|
| **Representation** | Internal model of the world | HDC vectors in 8192-D space |
| **Constraint Recognition** | Identifying what's possible/impossible | Delta encoding, semantic routing |
| **Hierarchical Matching** | Finding structural homologies | Archetype → Strategy → Hub descent |
| **Activation Learning** | Improving pattern activation | Hebbian updates, sequence learning |
| **Variation Learning** | Adapting known solutions | Hub-and-Spoke with near-miss repair |
| **Structure Building** | Promoting successful patterns | Spoke → Primitive promotion |
| **Verification** | Confirming correctness | Delta reduction, vector analogy |

### 2.2 Fluid vs. Crystallized Intelligence

**Crystallized intelligence** retrieves learned facts and procedures. A language model predicting the next token in "The capital of France is ___" demonstrates crystallized intelligence—it learned this fact during training.

**Fluid intelligence** reasons about novel situations using general principles. Solving an ARC task that requires inferring "reflect the colored region across the diagonal, then fill the interior" demonstrates fluid intelligence—no training example taught this specific transformation.

This system targets fluid intelligence by:
- Never memorizing task-specific solutions
- Learning *transformation families*, not individual tasks
- Composing solutions from primitive operations
- Generalizing through structural analogy

### 2.3 The Chollet Criterion

Fran&ccedil;ois Chollet proposed that intelligence should be measured as *skill-acquisition efficiency*: how quickly can a system learn new skills given limited experience? ARC operationalizes this by providing only 2-4 examples per task, making pattern matching infeasible and requiring genuine abstraction.

Our architecture meets this criterion by:
- Extracting the *transformation signature* from examples, not memorizing patterns
- Using that signature to guide constrained search
- Learning general principles that transfer across tasks

---

## 3. The Holographic Answer Space

### 3.1 The Core Insight

The fundamental insight driving this architecture: **it is far easier to confidently exclude impossibilities than to directly identify solutions.**

Consider: given 500 possible primitives and transformations requiring up to 10 steps, exhaustive search faces 500^10 ≈ 10^27 possibilities. This is intractable by any known method.

But if we can confidently eliminate 60% of primitives at each step based on transformation signatures, the search space collapses:
- Step 1: 500 → 200 candidates (eliminate impossible families)
- Step 2: 200 → 80 (eliminate based on learned constraints)
- Step 3: 80 → 30 (eliminate based on bank activity)
- ...and so on

This transforms O(n^k) exhaustive search into O(k log n) guided descent.

### 3.2 The Monty Hall Analogy

The Monty Hall problem illustrates how elimination increases confidence in remaining options. When Monty opens a door revealing no prize, the probability of the unchosen door being correct jumps from 1/3 to 2/3.

Our system exploits this principle systematically:

```
Initial state: 500 primitives, uniform prior
Observation: Bank 4 (COLOR) shows zero activity
Inference: Eliminate ~60 color-related primitives
Remaining: 440 primitives
Confidence boost: Prior on remaining primitives increases by ~14%

Second observation: Bank 0 (MOVEMENT) shows zero activity
Inference: Eliminate ~50 movement primitives
Remaining: 390 primitives
Confidence boost: Cumulative reduction of 22%
```

Each elimination step increases confidence in the remaining possibilities. The system doesn't need to identify the correct primitive directly—it eliminates what the transformation *definitely isn't* until only viable candidates remain.

### 3.3 The Informational Zero

In sparse ternary vectors, zero is not merely "absence of signal." Zero is an **active assertion**: "this dimension is definitively not relevant to this symbol."

This reframing is crucial. Traditional dense vectors cannot distinguish between:
- "I have no information about X" (agnostic)
- "I know X is not relevant" (informed absence)

Our Hadamard-OTP vectors make this distinction explicit. When a transformation's encoding shows zero in certain banks, we can confidently eliminate entire families of primitives associated with those banks.

### 3.4 The Holographic Property

When we bundle multiple task solutions into a family hologram, a fascinating property emerges: **silent banks become the strongest signals.**

A family of "rotation" primitives, when bundled, shows:
- High activity in Bank 1 (ROTATION): confirms what the family does
- Zero activity in Bank 4 (COLOR): **confirms what the family never does**

The zero signal carries 99%+ confidence because it represents the intersection of many independent observations. This enables powerful elimination:

```
If new_task shows zero in ROTATION bank:
    Eliminate all rotation primitives with 99%+ confidence
```

---

## 4. Hadamard-OTP: The Mathematical Foundation

### 4.1 Why Hyperdimensional Computing?

Hyperdimensional computing (HDC) provides several properties essential for cognitive architectures:

1. **Holographic representation**: Information distributed across all dimensions
2. **Compositionality**: Structures built from binding and bundling operations
3. **Noise tolerance**: Degradation is graceful, not catastrophic
4. **Efficient similarity**: Cosine distance captures semantic relatedness
5. **Orthogonal basis**: Random vectors are quasi-orthogonal in high dimensions

Our system uses 8192-dimensional sparse ternary vectors—values in {-1, 0, +1}—partitioned into 8 semantic banks of 1024 dimensions each.

### 4.2 The Hadamard Advantage

Traditional HDC implementations generate random basis vectors with approximately Gaussian properties. These produce *nearly* orthogonal vectors with small but non-zero cosine similarities (typically ≈0.02).

We use **Hadamard matrices** instead, which guarantee *exact* mathematical orthogonality:

```
Hadamard basis: cosine(v_i, v_j) = 0.0 exactly (for i ≠ j)
Random basis:   cosine(v_i, v_j) ≈ 0.02 ± 0.01 (noisy zero)
```

This exactness matters because our elimination mechanism depends on distinguishing true zeros (informational silence) from noise. With random bases, we cannot be certain whether a near-zero value represents genuine absence or accumulated noise. With Hadamard bases, zero means exactly zero.

### 4.3 The 8 Semantic Banks

The 8192-D space is partitioned into 8 banks of 1024 dimensions, each encoding a transformation family:

| Bank | Family | Example Primitives |
|------|--------|-------------------|
| 0 | MOVEMENT | translate, slide, shift |
| 1 | ROTATION | rot90, rot180, flip, mirror |
| 2 | SCALING | upscale, downscale, crop |
| 3 | CREATION | draw, fill, stamp |
| 4 | COLOR | recolor, swap_colors |
| 5 | STRUCTURE | segment, merge, connect |
| 6 | CONDITIONAL | if_color, if_size, pattern_match |
| 7 | COMPOSITION | overlay, sequence, tile |

When encoding a transformation, we observe which banks show activity. A translation shows activity in Bank 0 (MOVEMENT), while a color swap shows activity in Bank 4 (COLOR). This bank profile guides elimination and routing.

### 4.4 The Three Operations

HDC provides three fundamental operations:

**BINDING (XOR)**: Creates a vector dissimilar to both inputs, encoding relationships:
```
role_filler = bind(ROLE_agent, FILLER_cat)
// Encodes "the agent is a cat"
```

**BUNDLING (Majority Vote)**: Creates a vector similar to all inputs, encoding sets:
```
set_encoding = bundle([apple, orange, banana])
// Encodes "the set containing apple, orange, banana"
```

**PERMUTATION (Rotation)**: Creates a dissimilar vector while preserving internal structure:
```
second_position = permute(element, shift=1)
// Encodes positional information
```

These operations compose: we can bind roles to fillers, bundle multiple role-filler pairs, and permute to encode sequence order. This compositional algebra enables representing arbitrarily complex structures.

---

## 5. The Scale × Lens Matrix

### 5.1 Four Scales of Perception

Visual reasoning operates at multiple scales simultaneously. Our architecture encodes at four hierarchical levels:

| Scale | Receptive Field | What It Captures |
|-------|----------------|------------------|
| PIXEL | 1×1 | Individual cell colors, positions |
| LOCAL | 3×3 | Edge patterns, local textures, neighborhoods |
| REGIONAL | Subgrid | Connected components, object shapes, figures |
| GLOBAL | Full grid | Symmetry, periodicity, color distribution |

A transformation might be:
- **Pixel-scale**: Change specific cells (e.g., set background to black)
- **Local-scale**: Apply neighborhood operations (e.g., edge detection)
- **Regional-scale**: Transform objects (e.g., move all red shapes left)
- **Global-scale**: Apply whole-grid operations (e.g., reflect across diagonal)

### 5.2 Five Lenses of Analysis

Independent of scale, we analyze through five complementary lenses:

| Lens | What It Measures |
|------|-----------------|
| COLOR | Palette, frequencies, color transitions |
| SHAPE | Boundaries, geometric properties, aspect ratios |
| TOPOLOGY | Connectivity, holes, number of components |
| GESTALT | Symmetry, periodicity, grouping patterns |
| RELATIONAL | Object-to-object relationships, spatial arrangements |

### 5.3 The 20-Partition Matrix

Crossing 4 scales with 5 lenses produces 20 distinct analytical partitions:

```
             COLOR   SHAPE   TOPOLOGY   GESTALT   RELATIONAL
PIXEL          0       1         2         3          4
LOCAL          5       6         7         8          9
REGIONAL      10      11        12        13         14
GLOBAL        15      16        17        18         19
```

Each partition corresponds to primitives that operate at that scale through that lens. When we route a task to partition 12 (REGIONAL × TOPOLOGY), we know to prioritize primitives that manipulate object connectivity at the component level.

### 5.4 Why This Matches Human Reasoning

Cognitive science research suggests humans naturally decompose visual scenes along similar dimensions. We perceive color independently from shape, distinguish local patterns from global structure, and process topology (connectedness) separately from geometry (shape).

The Scale × Lens matrix isn't an arbitrary design choice—it's an engineering instantiation of how hierarchical visual processing naturally works.

---

## 6. Delta Encoding: Transformations, Not Appearances

### 6.1 The Core Insight

Traditional approaches encode *what grids look like*. We encode *what transformations do*.

```
Standard:  Encode(Input), Encode(Output)
Delta:     Δ = Encode(Output) - Encode(Input)
```

The delta vector captures what changed between input and output, abstracting away the specific content to reveal the transformation signature.

### 6.2 Why Deltas Matter

Consider two ARC tasks:
- Task A: Translate a red square 2 cells right
- Task B: Translate a blue triangle 2 cells right

Standard encoding would see these as completely different (different colors, different shapes). Delta encoding recognizes they share the same transformation signature: *translate-right-2*.

This enables:
- **Transfer across content**: Learn "translate" once, apply to any object
- **Similarity via transformation**: Tasks that transform the same way cluster together
- **Compositional reasoning**: Compound transformations decompose into delta sequences

### 6.3 Vector Analogy Solving

With delta encoding, we can solve novel tasks through vector arithmetic:

```
Given: Training example (Input_train, Output_train)
Compute: Δ = Encode(Output_train) - Encode(Input_train)
Apply: Output_test ≈ Encode(Input_test) + Δ
```

This is literal vector analogy: "Input_test is to Output_test as Input_train is to Output_train." The delta captures the transformation relationship, enabling direct prediction.

### 6.4 Multi-Example Consistency

ARC tasks provide 2-4 training examples. For valid solutions, all examples must share the same transformation:

```
Δ_1 = Encode(Output_1) - Encode(Input_1)
Δ_2 = Encode(Output_2) - Encode(Input_2)
Δ_3 = Encode(Output_3) - Encode(Input_3)

Valid iff: Δ_1 ≈ Δ_2 ≈ Δ_3
```

When deltas are consistent, we have high confidence in our transformation signature. When they diverge, the task requires different treatment per example (rare but possible in ARC).

---

## 7. Decompositions as Eigenvectors

### 7.1 Programs as Vectors

A decomposition is a sequence of primitives that transforms input to output:

```
decomposition = [primitive_1, primitive_2, primitive_3]
```

Each primitive has its own HDC encoding. The full decomposition's encoding is the bound-and-bundled composition:

```
decomp_vector = bundle([
    bind(permute(p1, 0), POSITION_1),
    bind(permute(p2, 1), POSITION_2),
    bind(permute(p3, 2), POSITION_3)
])
```

This vector lives in the same space as delta encodings, enabling direct comparison.

### 7.2 The Eigenvector Metaphor

In linear algebra, eigenvectors are vectors that remain unchanged (up to scaling) when a transformation is applied. Our decompositions function analogously: they are the "natural directions" in transformation space.

A decomposition that perfectly solves a task has the property:
```
cosine(decomp_vector, delta_vector) ≈ 1.0
```

The decomposition "aligns with" the transformation—it points in the same direction through high-dimensional space.

### 7.3 Compositional Complexity

Complex transformations are built by composing simpler ones:

```
complex_transform = [translate_right, then rotate_90, then fill_interior]
```

The vector representation captures this composition. Two decompositions with different primitive orderings will have different vectors, even if they contain the same primitives:

```
[A, B, C] ≠ [C, B, A] in vector space
```

This order-sensitivity is essential for correct execution.

---

## 8. Society of Mind: Mutual Teaching Networks

### 8.1 Minsky's Insight

Marvin Minsky proposed that intelligence emerges not from a single unified system but from the interaction of many specialized "agents," each contributing partial expertise. No single agent is intelligent; intelligence is an emergent property of their collaboration.

Our architecture implements this via 8 specialized learning networks that process the same input and negotiate consensus:

| Network | Question It Answers |
|---------|---------------------|
| **Temporal** | "When in the sequence should this primitive appear?" |
| **Sequence** | "What primitive typically follows this one?" |
| **K-Lines** | "Have we seen this pattern before? What completed it?" |
| **Color** | "What color transformations co-occur?" |
| **Spatial** | "What spatial relationships matter?" |
| **Fidelity** | "How confident are we in this prediction?" |
| **Cross-Dimensional** | "How do insights from different networks relate?" |
| **Censor** | "What should we definitely NOT try?" |

### 8.2 Consensus Through Collision

Networks propose candidate primitives independently. These proposals "collide" in a fusion zone where we measure alignment:

```
alignment = mean([cosine(proposal_i, proposal_j) for all pairs i,j])

If alignment > 0.7: CONSTRUCTIVE (consensus, use averaged proposal)
If 0.3 < alignment < 0.7: INTERFERENCE (productive disagreement, explore)
If alignment < 0.3: DESTRUCTIVE (noise, backtrack)
```

The **interference zone** (0.3-0.7) is where creativity happens. Partial agreement means networks are onto something but haven't converged—worth exploring further.

### 8.3 Mutual Teaching

Networks don't just vote—they teach each other. When one network's prediction proves correct:
- That network's confidence increases
- Other networks update to align with the successful prediction
- Connection weights between agreeing networks strengthen

This creates an evolving ecosystem where successful patterns propagate and unsuccessful ones fade.

---

## 9. Negative Learning: The Censor Network

### 9.1 Why Negative Learning?

Learning what NOT to do is often more efficient than learning what to do. If we observe that "rotate_90 never works for color-only transformations," encoding this as a censor rule immediately eliminates rotation primitives for all future color tasks—exponential leverage from a single observation.

### 9.2 Three Types of Censors

**Perceptual Censors**: "If I see feature X, don't try primitive Y"
```
Example: "If scale shows COLOR-only changes, don't try MOVEMENT primitives"
```

**Sequential Censors**: "After primitive X, don't try primitive Y"
```
Example: "After fill_interior, don't immediately try fill_interior again"
```

**Outcome Censors**: "For archetype X, primitive Y never works"
```
Example: "For tasks matching 'isolated object' archetype, don't try global_symmetry"
```

### 9.3 Activation and Decay

Censors activate after observing 3+ failures in similar contexts. They impose suppression weights that reduce (but never fully eliminate) a primitive's selection probability:

```
suppression = min(0.95, 0.2 * failure_count)
```

Censors decay over time (0.99 per epoch), allowing occasional re-exploration in case early failures were context-specific.

### 9.4 Error-to-Censor Learning

When near-miss analysis reveals specific error patterns, these convert directly to censor rules:

```
Error: "boundary_overshoot" with primitive "expand_all"
→ Censor: "If near boundary, suppress expand_all by 0.15"
```

This creates a feedback loop: failures generate censors that prevent similar future failures.

---

## 10. Exponential Learning: The Dreaming System

### 10.1 The Scaling Problem

Teaching systems face a fundamental challenge: solving N tasks generates N training examples, but learning requires orders of magnitude more data. How do we scale?

### 10.2 Generating Millions from Hundreds

The dreaming system exploits a simple insight: every solved task can generate k training pairs (where k = decomposition length) by **removing one primitive at a time**:

```
Solved task: [A, B, C, D] → correct_output

Dream pairs:
1. Execute [B, C, D] → corrupted_1 → Training: (corrupted_1, correct, "needs A at position 0")
2. Execute [A, C, D] → corrupted_2 → Training: (corrupted_2, correct, "needs B at position 1")
3. Execute [A, B, D] → corrupted_3 → Training: (corrupted_3, correct, "needs C at position 2")
4. Execute [A, B, C] → corrupted_4 → Training: (corrupted_4, correct, "needs D at position 3")
```

From one solved task, we generate 4 training pairs teaching "what's wrong" and "how to fix it."

### 10.3 Antibody Registry

Each dream pair generates an "error signature"—a compact representation of what went wrong. These signatures map to fixes:

```
error_signature("missing_fill_at_interior") → fix: add fill_interior
error_signature("incomplete_rotation") → fix: add rotate_90
```

When we encounter a similar error signature in real problem-solving, we retrieve the fix in O(1) time:

```
if current_error_signature in antibody_registry:
    proposed_fix = antibody_registry[current_error_signature]
    try proposed_fix
```

### 10.4 Exponential Leverage

100 solved tasks with average decomposition length 5:
- Naively: 100 training examples
- With dreaming: 100 × 5 = 500 training pairs
- With variations (scale/lens permutations): 500 × 4 = 2,000 pairs
- With error augmentation: 2,000 × 3 = 6,000 pairs

The dreaming system provides 60× leverage from raw solutions.

---

## 11. Why This Works

### 11.1 The Three Pillars

The architecture rests on three foundational principles:

**1. Representation**: HDC vectors with Hadamard orthogonality enable:
- Compositional structure (binding, bundling)
- Clean elimination signals (exact zeros)
- Efficient similarity computation (cosine distance)

**2. Routing**: The Scale × Lens matrix plus semantic banks enable:
- Principled search space reduction (20 partitions)
- Hard pruning of incompatible primitives
- Soft boosting of relevant candidates

**3. Learning**: The Society of Mind with negative learning enables:
- Mutual teaching between specialized networks
- Exponential training pair generation
- Error-driven improvement via censors

### 11.2 Comparison to Neural Approaches

| Property | Neural Networks | This Architecture |
|----------|-----------------|-------------------|
| Training data | Millions of examples | Hundreds sufficient |
| Computation | GPU clusters | Single laptop |
| Interpretability | Opaque | Fully traceable |
| Generalization | Statistical patterns | Compositional rules |
| Few-shot learning | Poor | Native design goal |

### 11.3 The Efficiency Argument

This system solves tasks in ~150ms on a laptop. It requires no pre-training, no GPU acceleration, no external API calls. The entire codebase is ~15,000 lines of Python.

This efficiency isn't accidental—it's a direct consequence of the theoretical principles:
- Elimination-based routing avoids exponential search
- Delta encoding abstracts away content-specific details
- Compositional representation enables transfer across tasks
- Negative learning prevents wasted exploration

---

## 12. Conclusion: Intelligence Without Language Models

### 12.1 What This Demonstrates

This architecture demonstrates that fluid intelligence—the ability to solve novel problems through reasoning—does not require:
- Massive training datasets
- Language model architectures
- Gradient-based optimization
- Distributed computing infrastructure

Instead, intelligence emerges from:
- **Structured representation** that captures the right abstractions
- **Principled elimination** that makes search tractable
- **Compositional operations** that enable transfer and generalization
- **Multi-agent collaboration** that combines specialized expertise
- **Negative learning** that accelerates positive learning

### 12.2 The Path Forward

ARC remains a challenging benchmark. This system does not (yet) achieve human-level performance. But it demonstrates a viable path: intelligence through constraint navigation in structured representation spaces.

The architecture is domain-general. The same principles that enable visual reasoning for ARC enable semantic parsing for NLP. The primitives change; the cognitive architecture remains.

### 12.3 Final Thought

The tagline "The World's Least Impressive AGI" is deliberately provocative. There is nothing flashy about this system—no chat interfaces, no emergent behaviors from scale, no mysterious capabilities from training on internet-scale data.

Instead, there is a clean theory, a principled implementation, and measurable performance on a benchmark designed to test genuine reasoning. Perhaps that is impressive after all.

---

*This document describes the theoretical foundations of the ARC Progressive Teaching System. For practical implementation details, see WALKTHROUGH.md. For the full 7-system architecture, see ARCHITECTURE.md.*

## Related Concepts

- [[ARC-2 Solver]] -- ARC benchmark solver
- [[Orthogonal Ternary Projection]] -- Ternary encoding foundations
- [[Geometric Semantic Encoding]] -- Domain-general primitive decomposition
- [[Informational Zero]] -- Silence as signal for elimination
