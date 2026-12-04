---
tags: [paper, reference]
type: reference
stream: constraint-otp
concepts: [ARC-2 Solver, FDSC Framework, Orthogonal Ternary Projection]
---

# Self-Bootstrapping Constraint Navigation

## A Domain-General Architecture for Abstract Reasoning

**Version**: 7.0
**Date**: December 2025

---

## Preface: What This Document Is

This document describes a **domain-general architecture** for constraint navigation that has been instantiated twice: first as a semantic parser for natural language, then as a visual reasoning system for abstract puzzles. The architecture discovers solutions from scratch, learns from its successes, and never forgets what it has learned.

The system demonstrates that intelligence—properly defined—is not about scale, parameters, or training data. It is about **structure**: the right hierarchy, the right routing signals, the right learning dynamics. This document explains what those structures are, why they work, and what they imply about the nature of intelligence itself.

---

## Table of Contents

1. [The Architecture Is Domain-General](#1-the-architecture-is-domain-general)
2. [What Is Intelligence?](#2-what-is-intelligence)
3. [The Central Insight: Decompositions as Eigenvectors](#3-the-central-insight-decompositions-as-eigenvectors)
4. [The Hierarchical Lexicon](#4-the-hierarchical-lexicon)
5. [Hyperdimensional Computing: The Semantic Substrate](#5-hyperdimensional-computing-the-semantic-substrate)
6. [Delta Encoding: Transformations, Not Appearances](#6-delta-encoding-transformations-not-appearances)
7. [Scale × Lens: Partitioning the Problem Space](#7-scale--lens-partitioning-the-problem-space)
8. [Vector Analogy: The Arithmetic of Transformation](#8-vector-analogy-the-arithmetic-of-transformation)
9. [The Compass Signal: Trajectory-Based Routing](#9-the-compass-signal-trajectory-based-routing)
10. [The Ten-Phase Discovery Pipeline](#10-the-ten-phase-discovery-pipeline)
11. [Crystallization: The Five Learning Networks](#11-crystallization-the-five-learning-networks)
12. [Cybernetic Error Correction](#12-cybernetic-error-correction)
13. [Learning Dynamics: Two-Tiered Memory](#13-learning-dynamics-two-tiered-memory)
14. [Self-Bootstrapping: From Nothing to Knowledge](#14-self-bootstrapping-from-nothing-to-knowledge)
15. [The Hierarchical Promotion Loop](#15-the-hierarchical-promotion-loop)
16. [Training Pairs as Verification Oracles](#16-training-pairs-as-verification-oracles)
17. [Why This Qualifies as Domain-General Intelligence](#17-why-this-qualifies-as-domain-general-intelligence)
18. [What This Is Not](#18-what-this-is-not)
19. [The Scaling Implications](#19-the-scaling-implications)

---

## 1. The Architecture Is Domain-General

### The Lineage

This system was not designed for visual puzzles. It was **ported** from a semantic parser for natural language—a system that decomposes words into primitive meanings using an ontological vocabulary derived from decades of cross-linguistic research.

The port took approximately two hours.

Both instantiations share the same core architecture:

```
Natural Language:   word → sentence → paragraph → text
Visual Reasoning:   pixel → motif → figure → grid
```

Both are hierarchical compositions where meaning emerges from binding primitives into structures. The primitives differ—semantic primes versus spatial operations—but the machinery is identical.

What transferred unchanged:
- Hyperdimensional binding and bundling
- Primitive decomposition into stack-machine programs
- Hebbian learning networks
- Pattern storage via K-lines
- Sequence transition learning
- Merkle-based taxonomy
- Hierarchical lens encoding
- The four-level hierarchy (Archetype → Strategy → Hub → Spoke)
- Compass signal routing
- The Promotion Loop

### The Implication

If the same architecture transfers between semantic parsing and visual reasoning with minimal modification, you are not building domain-specific systems. You are building a **domain-general constraint navigation engine** that accepts different primitive vocabularies as input.

The implication is significant: any domain with a catalogued primitive vocabulary is a candidate for instantiation.

---

## 2. What Is Intelligence?

### The Standard Definition (And Its Problems)

When people hear "AGI," they imagine human-level reasoning across all domains, consciousness, self-awareness, the stuff of science fiction. This definition is simultaneously too vague and too ambitious. It conflates intelligence with consciousness, generality with omniscience.

### A Grounded Definition

This project adopts a different view:

> **Intelligence is the ability to navigate constraint fields by activating appropriate operations from an ontological vocabulary based on structural pattern matching.**

Under this definition, intelligence has measurable components:

| Component | Description |
|-----------|-------------|
| **Representation** | Internal model of the problem space |
| **Constraint Recognition** | Identifying what is possible and impossible |
| **Hierarchical Matching** | Finding structural homologies at multiple scales |
| **Activation Learning** | Improving which patterns to activate |
| **Variation Learning** | Adapting solutions via local modifications |
| **Structure Building** | Promoting patterns up the hierarchy |
| **Verification** | Confirming solutions are correct |

This definition aligns with how the creator of the ARC benchmark defines intelligence:

> "The efficiency with which a system acquires new skills at tasks it has not been trained on."

The system demonstrates exactly this: no task-specific training, two to five examples per puzzle (not thousands), generalization through hierarchical structural pattern matching.

---

## 3. The Central Insight: Decompositions as Eigenvectors

### The Key Realization

When a high-fidelity match is found in the hierarchical lexicon, we are not getting a "hint" about what to do. We are getting the **exact transformation structure**—the eigenvector that characterizes this class of transformations.

An eigenvector, in the original linear algebra sense, is a direction that is preserved (up to scaling) under a transformation. In our context, a decomposition is an eigenvector in transformation space: it is the canonical sequence of operations that maps inputs to outputs for a class of structurally similar problems.

This reframing has profound implications:

**Before**: Retrieve a similar example, interpret it with a language model, execute lossy approximation.

**After**: Retrieve the structural eigenvector, execute it directly on the stack machine, achieve pixel-perfect accuracy.

The gap between retrieved similarity and execution accuracy is explained entirely by local adaptations (Spokes)—not by interpretation error. The Hub is correct. The system got there via hierarchical descent. Only the Spoke differs.

### Why Eigenvectors?

Traditional approaches treat retrieved solutions as suggestions to be interpreted. This loses information at every step: the retrieval is approximate, the interpretation is lossy, the execution is noisy.

The eigenvector framing preserves information. A decomposition is not advice—it is structure. It is directly executable. The transformation either applies or it does not. There is no interpretation step in the critical path.

### The RPN Stack Machine

Decompositions are executed on a Reverse Polish Notation (RPN) stack machine. Each primitive either:
- Pushes a value onto the stack (literals, grid references)
- Pops operands, applies an operation, pushes the result

This execution model is:
- **Deterministic**: Same input, same output, always
- **Traceable**: Every step recorded for debugging
- **Composable**: Primitives combine via stack operations
- **Verifiable**: Intermediate states can be inspected

The stack machine is the bridge between symbolic decomposition and numerical execution.

---

## 4. The Hierarchical Lexicon

### The Problem with Flat Search

The naive approach to solution retrieval: encode every known solution, compute similarity against all of them, return the best matches. This has O(N) complexity and provides no structural insight into why matches are good or bad.

### The Hierarchical Solution

The lexicon is a **tree, not a list**. Each level answers a different question:

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                         HIERARCHICAL LEXICON                                │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│   LEVEL 0: ARCHETYPES                                                       │
│   Question: "WHAT KIND of problem is this?"                                 │
│   Count: ~15-20 clusters                                                    │
│   Examples: Object-based, Symmetry-based, Scaling-based, Color-based        │
│                                                                             │
│   LEVEL 1: STRATEGIES                                                       │
│   Question: "WHAT ALGORITHM does it use?"                                   │
│   Count: ~50-80 clusters                                                    │
│   Examples: Partition-then-filter, Mirror-then-concatenate, Scale-then-tile │
│                                                                             │
│   LEVEL 2: HUBS                                                             │
│   Question: "WHICH SPECIFIC precedent?"                                     │
│   Count: Hundreds of verified solutions                                     │
│   Each Hub is a complete, executable decomposition                          │
│                                                                             │
│   LEVEL 3: SPOKES                                                           │
│   Question: "WHAT ADAPTATION is needed?"                                    │
│   Count: Growing through learning                                           │
│   Examples: Color replacement, rotation adjustment, boundary handling       │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

### Level-Specific Encoding

Each level requires different features, not just shorter prefixes of the same encoding:

**Archetype features** capture binary structural indicators: Is this object-based? Does it involve symmetry? Is scaling involved? Does the grid size change?

**Strategy features** capture the primitive sequence without parameters—the grammar of the transformation, with positional binding that encodes which operation comes first.

**Hub features** capture the complete decomposition including parameters, weighted by training pair variance.

This multi-resolution encoding enables O(log N) search: narrow to the right Archetype, then the right Strategy, then the right Hub. As the lexicon grows, search remains efficient because the tree depth grows logarithmically.

### The Hub and Spoke Architecture

A Hub is a canonical decomposition that solves a class of problems. A Spoke is a local modification that adapts a Hub to a variant.

This architecture reflects how expertise develops: you learn canonical solutions first, then learn the variations. The Hub carries 95% of the structure; the Spoke carries the 5% that differs.

When a Hub almost works, the system generates a Spoke. When a Spoke appears across many Hubs, it may be promoted to a Pattern. When Patterns cluster, they form new Strategies. When Strategies cluster, they form new Archetypes. The hierarchy grows upward from practice.

---

## 5. Hyperdimensional Computing: The Semantic Substrate

### Why HDC?

All semantic operations in this architecture use Hyperdimensional Computing (HDC). This is not an arbitrary choice—HDC provides properties essential to the architecture:

**Quasi-orthogonality**: Random high-dimensional vectors are nearly orthogonal with high probability. This means concepts can be represented without interference, and the space has enormous capacity.

**Compositional binding**: The binding operation (element-wise multiplication) creates compound representations where the parts can be recovered. Role-filler structures naturally emerge.

**Distributed bundling**: The bundling operation (element-wise addition) superimposes multiple vectors while preserving similarity to all components. This enables graceful degradation and prototype formation.

**Similarity as distance**: Cosine similarity between vectors corresponds to semantic similarity. Similar concepts have similar representations.

### The Architecture

The system uses 8192-dimensional sparse ternary vectors organized into semantic banks. Each bank contains a family of related primitives guaranteed to be orthogonal to other banks. This organization enables:

**Bank-aware similarity**: When comparing vectors from different banks, the result is guaranteed zero—no computation needed. This skips the majority of comparisons.

**Semantic inference**: Dynamically created primitives can be assigned to the correct bank based on name patterns, preserving the semantic organization.

**Color role encoding**: Colors are encoded by structural role (background, foreground, boundary) rather than numeric value. This enables palette-invariant matching—a task using red and blue can match a task using green and yellow if the structural roles align.

### The Operations

| Operation | Symbol | Purpose |
|-----------|--------|---------|
| Binding | * | Combines role and filler into compound representation |
| Bundling | + | Superimposes vectors, creates prototypes |
| Permutation | ρ | Encodes sequence position via rotation |
| Similarity | cos | Measures conceptual distance |
| Subtraction | - | Captures transformation deltas |

These five operations suffice for all semantic computation in the system.

---

## 6. Delta Encoding: Transformations, Not Appearances

### The Fundamental Insight

This is the most critical architectural decision. Traditional encoding captures what exists:

```
Appearance Vector = Bundle(Encode(Input), Encode(Output))
```

This encodes **appearances**. Two tasks that look similar will have similar vectors, even if they require completely different transformations.

Delta encoding captures what changed:

```
Δ = Encode(Output) - Encode(Input)
```

This encodes **transformations**. Two tasks that require the same transformation will have similar deltas, regardless of how different the inputs and outputs look.

### Why This Matters

Consider two tasks:
- Task A: A 3×3 red square is rotated 90 degrees
- Task B: A 5×5 blue L-shape is rotated 90 degrees

Traditional encoding sees two very different tasks—different sizes, different shapes, different colors. Low similarity.

Delta encoding sees two identical transformations—both apply a 90-degree rotation. High similarity.

The delta captures the transformation invariant across the specific content. This is precisely what we need for generalization: the ability to recognize that the same operation applies despite surface differences.

### The Critical Bug and Its Fix

An early version of the system achieved 98% HDC similarity on test tasks but 0% transfer success. The diagnosis revealed the flaw:

**Broken Flow**:
```
Training pairs → Extract APPEARANCE features → Match against lexicon appearances →
98% similar! → Retrieve decomposition → Execute → WRONG OUTPUT
```

**Corrected Flow**:
```
Training pairs → Compute TRANSFORMATION DELTA → Match against lexicon deltas →
Retrieve structurally similar decomposition → Execute → CORRECT OUTPUT
```

The fix required modifying the TaskSignature to store THREE encodings:

1. **primitive_vector** - HDC encoding of the decomposition (what primitives solve this)
2. **training_pair_vector** - HDC encoding of I/O pairs (what the task LOOKS LIKE) - SECONDARY
3. **transformation_delta_vector** - HDC encoding of transformation (what OPERATION is applied) - PRIMARY

The Barbie Method matcher now uses a combined score: **70% delta similarity + 30% appearance similarity**. Delta is primary; appearance is for tie-breaking only.

### Discrimination-Based Routing

For each combination of Scale (Pixel, Local, Regional, Global) and Lens (Color, Shape, Topology, Gestalt), the system computes:

```
discrimination = 1 - similarity(input_encoding, output_encoding)
```

High discrimination means high change—the transformation is most visible at that scale and through that lens. The partition with maximum discrimination is the primary routing target.

This enables the system to automatically detect whether a task is about color replacement (high discrimination in Color lens), geometric transformation (high discrimination in Gestalt lens), or object manipulation (high discrimination in Topology lens).

---

## 7. Scale × Lens: Partitioning the Problem Space

### The Intuition

Not all operations make sense at all scales. Rotating the entire grid is a global operation. Replacing a color is a pixel operation. Manipulating connected components is a regional operation. Moving a single cell is a local operation.

Similarly, not all lenses reveal all transformations. Color changes are visible through the Color lens. Shape changes through the Shape lens. Structural changes through the Topology lens. Symmetry through the Gestalt lens.

The intersection of Scale and Lens creates a 4×4 matrix of 16 partitions, each containing a subset of primitives that operate at that scale through that lens.

### The Matrix

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                    SCALE × LENS MATRIX                                      │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│              │   COLOR        │   SHAPE        │  TOPOLOGY      │ GESTALT   │
│   ───────────┼────────────────┼────────────────┼────────────────┼───────────│
│   PIXEL      │ replace        │ draw           │ filter         │           │
│   (1×1)      │ switch         │                │                │           │
│   ───────────┼────────────────┼────────────────┼────────────────┼───────────│
│   LOCAL      │ fill           │ neighbors      │ connect        │ local     │
│   (3×3)      │                │                │ border         │ symmetry  │
│   ───────────┼────────────────┼────────────────┼────────────────┼───────────│
│   REGIONAL   │ paint          │ hull           │ objects        │ object    │
│   (objects)  │ recolor        │ box            │ partition      │ symmetry  │
│   ───────────┼────────────────┼────────────────┼────────────────┼───────────│
│   GLOBAL     │ palette        │ upscale        │ compose        │ rotate    │
│   (grid)     │ mostcolor      │ crop           │ merge          │ mirror    │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

### Partition-Indexed Search

Each TaskSignature stores its partition_id (0-15), computed as:

```
partition_id = scale_index * 4 + lens_index
```

The Barbie Method uses this for focused search:

1. **Same partition**: Search tasks in the query's partition first
2. **Adjacent partitions**: Expand to neighboring Scale×Lens cells
3. **Global fallback**: If too few candidates, search all

This reduces search space dramatically while preserving accuracy. A task routed to REGIONAL/COLOR need not consider PIXEL/GESTALT primitives.

### Fuzzy Matching

Routing is not binary. Each primitive receives a graded compatibility score combining:
- Partition membership (is this the primitive's home partition?)
- Fuzzy weight (how strongly does this task activate this partition?)
- HDC similarity (how similar is this primitive's vector to the transformation delta?)

Primitives are ranked by this combined score, focusing the search on the most promising candidates first.

---

## 8. Vector Analogy: The Arithmetic of Transformation

### The Classic Analogy

The famous example: King - Man + Woman = Queen.

Vector arithmetic captures semantic relationships. The vector from "Man" to "King" is similar to the vector from "Woman" to "Queen"—both represent the relationship "royalty of."

### Transformation Analogy

The same principle applies to transformations:

```
Output₁ - Input₁ ≈ Output₂ - Input₂ ≈ ... ≈ Δ_transform
```

If all training pairs exhibit the same transformation, their deltas will be similar. We can bundle them into a consensus delta:

```
Δ_consensus = Bundle(Δ₁, Δ₂, ..., Δₙ)
```

### Predictive Power

Given this consensus delta and a test input, we can predict what the output should look like:

```
Predicted_Output_Vector = Encode(Test_Input) + Δ_consensus
```

This prediction serves two purposes:

**Candidate verification**: After generating a candidate output, compare its encoding to the prediction. High similarity indicates the candidate matches the expected transformation.

**Consistency checking**: Compute the pairwise similarity of deltas across training pairs. High consistency indicates a single clear transformation; low consistency indicates ambiguity or multiple transformations.

### The Analogy Engine

The Vector Analogy Engine implements this arithmetic:

1. Compute delta for each training pair
2. Measure transformation consistency
3. Bundle deltas into consensus
4. Predict test output vector
5. Verify candidates against prediction

This enables the system to recognize when it has found the right transformation—not because the output looks correct (which requires ground truth), but because the output matches the predicted transformation structure.

---

## 9. The Compass Signal: Trajectory-Based Routing

### The Problem

During hierarchical descent, we compute similarity at each level: Archetype similarity, Strategy similarity, Hub similarity. But raw similarity numbers don't tell us what to do. Is 0.85 good enough? Should we keep descending or try a sibling?

### The Trajectory Insight

The answer lies not in absolute similarity, but in the **trajectory**—how similarity changes as we descend:

| Trajectory Pattern | Name | Interpretation | Action |
|-------------------|------|----------------|--------|
| 0.72 → 0.85 → 0.94 | CONVERGING | Right path, getting closer | Continue, execute Hub |
| 0.72 → 0.58 → 0.81 | ERRATIC | Wrong branch, unstable | Backtrack, try sibling |
| 0.94 → 0.95 → 0.95 | PLATEAU | Right Hub, need adaptation | Generate Spoke |
| 0.94 → 0.88 → 0.79 | DECLINING | Overfit at higher level | Try parent's sibling |

A converging trajectory means we are approaching the right solution. An erratic trajectory means we took a wrong turn. A plateau means we found the right Hub but need a local adaptation. A declining trajectory means we went too deep.

### Actionable Routing

The Compass translates trajectories into actions:

- **CONVERGING** → Execute the Hub directly
- **PLATEAU** → The Hub is right; generate or retrieve a Spoke
- **BACKTRACK** → Wrong Archetype; try siblings
- **DECLINING** → Overfit; retreat to parent level

This provides clear, actionable routing at every step of the descent. The system does not guess; it follows the compass.

---

## 10. The Ten-Phase Discovery Pipeline

### The Problem

When the Barbie Method finds a high-similarity match but execution fails, the system needs a systematic way to repair the decomposition. Random mutations are expensive. Targeted repairs are efficient.

### The Ten Phases

The Brute Force Discovery Pipeline organizes repair attempts from cheapest to most expensive:

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                    TEN-PHASE DISCOVERY PIPELINE                             │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│   PHASE 0: PREDICTIVE REGISTRY (Antibody Check)                   O(1)     │
│   Query the Fix Registry for known error→fix mappings                       │
│   If hit: Apply fix directly, skip all other phases                         │
│                                                                             │
│   PHASE 1: VECTOR ANALOGY (HDC Ranking)                           O(K)     │
│   Use Vector Analogy Engine to suggest primitives                           │
│   Ranked by transformation delta similarity                                 │
│                                                                             │
│   PHASE 2: COLOR MUTATIONS (Numba Optimized)                      O(C²)    │
│   Batch-parallel color replacement testing                                  │
│   JIT-compiled for speed                                                    │
│                                                                             │
│   PHASE 3: SIBLING SWAPS                                          O(S)     │
│   Try semantically related primitives:                                      │
│   LEFTHALF↔RIGHTHALF, HMIRROR↔VMIRROR, etc.                                 │
│                                                                             │
│   PHASE 4: POST-PROCESSING                                        O(P)     │
│   Append rigid transforms: rotations, mirrors                               │
│                                                                             │
│   PHASE 5: SPECULATIVE SPOKES          (requires sim > 80%)       O(L)     │
│   Query lexicon for known Spokes that fix similar errors                    │
│                                                                             │
│   PHASE 6: LEARNED COLOR REPAIRS        (requires sim > 80%)       O(R)     │
│   Apply learned color transition patterns                                   │
│                                                                             │
│   PHASE 7: TEMPORAL PROBING             (requires sim > 90%)       O(T)     │
│   Inject primitives at specific decomposition positions                     │
│                                                                             │
│   PHASE 8: SUBSTITUTION                                            O(N×P)  │
│   Replace each primitive with priority-ordered alternatives                 │
│                                                                             │
│   PHASE 9: APPEND/PREPEND                                          O(P)    │
│   Add primitives at decomposition boundaries                                │
│                                                                             │
│   PHASE 10: SCALE OPERATIONS                                       O(S)    │
│   Try scale-changing combinations: UPSCALE, REPEAT, TILE                    │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

### Phase Dependencies

Some phases only activate under certain conditions:

| Phase | Activation Condition |
|-------|---------------------|
| 0-4 | Always |
| 5-6 | Best similarity > 80% |
| 7 | Best similarity > 90% |
| 8-10 | Always (but expensive) |

This ensures cheap phases run first, and expensive phases only run when there's evidence the decomposition is close to correct.

### Early Exit

The pipeline exits immediately upon finding a working decomposition. Phase 0 (Registry lookup) often succeeds in O(1) time, skipping all subsequent phases.

### Priority Ordering

Phases 8-10 use learning network priors to order candidates:

1. **K-line suggestions**: Primitives that co-occur with current decomposition
2. **Sequence network**: Primitives that typically follow the last primitive
3. **All remaining**: Exhaustive search of remaining primitives

This focuses expensive search on the most promising candidates first.

---

## 11. Crystallization: The Five Learning Networks

### The Insight

Discovery without memory is wasted effort. Every successful repair should improve future performance. Crystallization encodes discoveries into five complementary learning networks.

### The Five Networks

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                    CRYSTALLIZATION TARGETS                                  │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│   1. FIX REGISTRY                                                           │
│   Maps: (predicted_output, ground_truth) → fix_operation                    │
│   Enables: O(1) antibody lookup in Phase 0                                  │
│   Key insight: Same error pattern → same fix                                │
│                                                                             │
│   2. SEQUENCE NETWORK                                                       │
│   Maps: (current_primitive, context) → P(next_primitive)                    │
│   Enables: Priority ordering in expensive search                            │
│   Key insight: Primitives have transition probabilities                     │
│                                                                             │
│   3. K-LINES                                                                │
│   Maps: primitive_set → co-occurrence_pattern                               │
│   Enables: Suggesting primitives that appear together                       │
│   Key insight: Successful decompositions have recurring patterns            │
│                                                                             │
│   4. SOCIETY OF MIND                                                        │
│   Maps: task_features → agent_activations                                   │
│   Enables: Multi-agent voting on decomposition components                   │
│   Key insight: Different "experts" recognize different patterns             │
│                                                                             │
│   5. PRIMITIVE REGISTRY                                                     │
│   Maps: (primitive, scale, lens) → success_count                            │
│   Enables: Partition-aware primitive ranking                                │
│   Key insight: Primitives have Scale×Lens affinities                        │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

### The Crystallization Process

After every successful discovery:

```python
def _crystallize_success(task, original_decomp, final_decomp, ground_truth, scale_context):

    # 1. Fix Registry: Store the error→fix mapping
    if fix_registry and len(final_decomp) > len(original_decomp):
        fix_op = final_decomp[len(original_decomp):]  # The appended fix
        fix_registry.register_fix(predicted, ground_truth, fix_op)

    # 2. Sequence Network: Learn transition probabilities
    if sequence_network:
        sequence_network.observe_successful_sequence(final_decomp, context=partition)

    # 3. K-Lines: Store co-occurrence pattern
    if klines:
        pattern = extract_primitive_pattern(final_decomp)
        klines.add_or_reinforce(pattern)

    # 4. Society of Mind: Update agent weights
    if society:
        society.learn_from_success(task, final_decomp, confidence=1.0)

    # 5. Primitive Registry: Record Scale×Lens success
    if primitive_registry and scale_context:
        for primitive in final_decomp:
            primitive_registry.observe_success(primitive, scale_context)
```

### The Compound Effect

Each successful discovery improves all five networks. The next task benefits from:
- Faster Phase 0 lookup (Fix Registry)
- Better priority ordering (Sequence Network)
- Smarter primitive suggestions (K-Lines)
- More accurate agent voting (Society of Mind)
- Better partition routing (Primitive Registry)

The system becomes measurably smarter with each solved task.

---

## 12. Cybernetic Error Correction

### Two Paradigms

Most machine learning systems use the **evolutionary paradigm**: generate candidates, test fitness, evolve toward better solutions. This requires many iterations and provides no insight into why errors occur.

This system uses the **cybernetic paradigm**: measure error, compute the inverse, apply correction. When an error occurs, we do not try random mutations—we calculate the exact fix based on the error signature.

The difference is fundamental. Evolution searches blindly; cybernetics calculates directly. The error signal itself contains information about what went wrong and how to fix it.

### The Error-Fix Mapping

Different error types point to different fixes:

| Error Type | Detection | Points To |
|------------|-----------|-----------|
| Color mismatch | Different colors at same positions | Color replacement primitive |
| Spatial shift | Same pattern at different location | Translation primitive |
| Symmetry violation | Grid differs from its reflection | Mirror primitive |
| Scale mismatch | Different grid dimensions | Scaling primitive |
| Object count | Different number of components | Duplication or removal |

Each of these is computable directly from the error. No search required.

### The Antibody Registry (Fix Registry)

Successful fixes are stored in a registry keyed by error signature. The metaphor is immunological: the error is the antigen, the fix is the antibody. Once the system has encountered an error pattern and found its fix, future encounters retrieve the fix in O(1) time.

The error signature is computed from:
- Error type (color, spatial, structural)
- Context (what primitives preceded this point)
- Topology (local, regional, global pattern)

Different surface manifestations of the same underlying error produce the same signature and retrieve the same fix.

### The Dreaming System

How does the registry get populated? Through dreaming.

For each solved task, the system systematically corrupts the solution by removing each primitive in turn. Each removal produces a specific error pattern. The system records the mapping: this error pattern → this primitive was missing.

From hundreds of solved tasks, each with multiple primitives, the system generates thousands of error-fix pairs. The registry becomes densely populated with inverse mappings.

When a new error occurs, odds are high that a similar pattern has been seen during dreaming. The fix is retrieved, not computed.

### Probability Collapse

Before cybernetic correction:
```
P(fix) = Uniform over all primitives
```

After cybernetic correction:
```
P(fix | error) = δ(computed_fix)
```

The error signal collapses the probability distribution from uniform to a spike. The search space goes from O(N) to O(1).

---

## 13. Learning Dynamics: Two-Tiered Memory

### The Challenge

Learning systems face a fundamental tension: adapt quickly to new information versus retain what has been learned. Too fast, and you forget; too slow, and you cannot learn.

### Two-Tiered Decay

The system uses a two-tiered memory decay that resolves this tension:

**Tier 1 (Epochs 0-10)**: Rapid adaptation
- Fast decay rate (3% per epoch)
- Weight drops from 1.0 to floor of 0.8
- Purpose: Quick adjustment to new patterns

**Tier 2 (Epochs 10+)**: Slow crystallization
- Very slow decay rate (0.1% per 10 epochs)
- Weight drops from 0.8 toward floor of 0.4
- Purpose: Gradual refinement, never forgetting

The visual representation:

```
Weight
1.0 │■■■■
0.9 │    ■■■■
0.8 │        ■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■  ← Tier 1 floor
0.7 │                                        ■■■■■■■■
0.6 │                                                ■■■■■■■■
0.5 │                                                        ■■■■
0.4 │════════════════════════════════════════════════════════════  ← Hard floor
    └────────────────────────────────────────────────────────────►
      0    10    20    30    40    50    60    70    80    90   100
                              Epochs
```

### The Guarantee

Crystallized learning is **never forgotten**. The hard floor at 0.4 ensures that patterns learned in early epochs retain significant weight indefinitely. The system can adapt to new tasks without losing proven solutions.

After 100 epochs, an early discovery still retains approximately 80% of its initial weight. After 1000 epochs, it retains approximately 40%—the floor. The pattern remains, permanently.

### Hierarchical Backoff

Learning operates at multiple levels of specificity:

```
Level 1: P(Next | Current, Scale, Lens)  ← Most specific
Level 2: P(Next | Current, Scale)        ← Scale-only
Level 3: P(Next | Current, Lens)         ← Lens-only
Level 4: P(Next | Current)               ← Universal
Level 5: Uniform                         ← No data
```

When data exists at the most specific level, use it. Otherwise, back off to progressively less specific levels. This enables cold start while leveraging learned priors when available.

---

## 14. Self-Bootstrapping: From Nothing to Knowledge

### The Starting State

The system can begin with nothing: an empty lexicon, uniform priors in all learning networks, no patterns stored. The only knowledge is the primitive vocabulary—the "physics" of the domain.

### The Bootstrap Dynamics

From this blank state, the system teaches itself:

**Epoch 0**: Everything is uniform. The system tries primitives essentially at random within the routed partition. About 7% of single-primitive solutions succeed by chance.

**Epoch 10**: Sparse knowledge accumulates. Twenty or so solutions have been discovered. Priors begin to form. Single-primitive success rate climbs to 30%.

**Epoch 50**: Rich knowledge. A hundred solutions in the lexicon. Strong priors for common partitions. Composite primitives begin to emerge. Two-primitive solutions become tractable.

**Epoch 100+**: Mature system. Two hundred or more solutions. Dense, accurate priors. The top ten candidates cover 80% of the probability mass. The system can retrieve or synthesize with comparable speed.

### Naive HDC Synthesis

The initial synthesis—before any learning—uses only mathematical HDC properties:

| Component | Source | Pre-training Required? |
|-----------|--------|------------------------|
| Discrimination scores | Grid analysis | No |
| Partition weights | Scale × Lens product | No |
| Unified delta | Weighted bundling | No |
| Primitive vectors | Deterministic from name | No |
| HDC similarity | Cosine (pure math) | No |

The Naive HDC Synthesizer requires **zero pre-trained data**. It operates purely from the mathematical structure of hyperdimensional space. This is the true tabula rasa: no learned weights, no training examples, just geometry.

### Progressive Constraint Narrowing

As synthesis proceeds step by step, the delta is recomputed after each primitive application:

```
Input → [Primitive₁] → Intermediate → [Primitive₂] → ... → Target

After each step:
    New_Delta = Encode(Target) - Encode(Intermediate)
    Rescore all primitives using New_Delta
```

Each step focuses the search on what remains to be explained. Early primitives handle gross structure; later primitives handle residual details. The constraint field narrows progressively.

---

## 15. The Hierarchical Promotion Loop

### Learning at All Levels

Learning is not just weight adjustment—it is structure building. The system promotes successful patterns upward through the hierarchy:

**Level 3→2**: When a Spoke appears across multiple Hubs, it becomes a named Pattern.

**Level 2→1**: When a Pattern appears across many Hubs with low entropy, it becomes a Strategy.

**Level 1→0**: When a Strategy appears across many Archetypes, it may form a new Archetype or merge into an existing one.

### The Process

```
Specific Practice (individual Spoke)
       ↓ frequent success
Named Pattern (recognized solution type)
       ↓ appears across Hubs
Algorithm (Strategy)
       ↓ appears across Strategies
Problem Family (Archetype)
```

The hierarchy grows upward from practice. The system discovers theory from practice, then uses theory to accelerate future practice.

### Thresholds

| Promotion | Minimum Occurrences | Entropy Constraint |
|-----------|---------------------|-------------------|
| Spoke → Pattern | 5 | Context entropy < 1.0 |
| Pattern → Strategy | 10 | Strategy entropy < 1.0 |
| Strategy → Archetype | 20 | None |

The entropy constraint ensures promotions are coherent—a pattern that appears in wildly different contexts is not a true pattern.

---

## 16. Training Pairs as Verification Oracles

### The Competition Scenario

In deployment, there is no ground truth for the test output. But there is something almost as good: multiple training pairs that must ALL be satisfied by the same transformation.

This is a constraint satisfaction problem. The training pairs ARE the constraints. A candidate transformation that works on all training pairs is almost certainly the correct generalization—because the space of transformations that accidentally satisfy multiple unrelated input→output mappings is vanishingly small.

### The Insight

The training examples are not data to learn from in the traditional sense. They are **verification oracles**. A decomposition that produces correct outputs for all training inputs has demonstrated that it captures the underlying transformation rule.

```
Traditional ML:     Learn f(x) from (x, y) pairs, hope it generalizes
This System:        Find f such that f(xᵢ) = yᵢ for ALL i, then apply f(x_test)
```

### Multi-Scale Similarity

When comparing candidate outputs to expected outputs, the system uses multi-scale similarity:

| Level | Comparison | Weight |
|-------|------------|--------|
| Pixel | Exact cell match | 40% |
| Motif | 3×3 patch match | 25% |
| Shape | Non-zero mask overlap | 20% |
| Grid | Color histogram intersection | 15% |

This provides robust comparison that is sensitive to both fine details and overall structure.

### Cross-Pair Validation

When evaluating a candidate:

1. Execute the decomposition on every training input
2. Compare each output to the corresponding training output
3. Classify the result:

| Status | Condition | Confidence |
|--------|-----------|------------|
| PERFECT | All pairs exact match | Very high |
| ALMOST_PERFECT | All pairs > 95% similarity | High |
| CLOSE | All pairs > 80%, consistent errors | Moderate |
| FAIL | Inconsistent errors | Low |

### Consistency Is Key

The critical signal is not accuracy on individual pairs but **consistency across pairs**. If a decomposition produces the same type of error on all training pairs (say, a specific color is wrong), that error is systematic and likely fixable with a Spoke. If errors differ across pairs, the decomposition is fundamentally wrong.

This means:
- Consistent errors → Try to repair with Spoke
- Inconsistent errors → Wrong Hub, try different branch

### The Regularization Effect

The training pairs act as a regularizer against overfitting. You cannot memorize one example because you are simultaneously constrained by all of them. Any Spoke that fixes one pair but breaks another is rejected. Only generalizing fixes are accepted.

---

## 17. Why This Qualifies as Domain-General Intelligence

### The Positive Case

**Domain-general architecture**: The same core system works for semantic parsing and visual reasoning. The port between domains took two hours.

**Learning from few examples**: No task-specific training. Two to five examples per puzzle. Generalization through structural pattern matching.

**Hierarchical learning**: The system learns at all levels—Spokes, Patterns, Strategies, Archetypes. Not just weight adjustment but structure building.

**Compass-guided navigation**: The similarity trajectory provides actionable routing. CONVERGING means right path; BACKTRACK means wrong branch; PLATEAU means need adaptation.

**Verified, deterministic output**: Same input always produces same output. No interpretation step in the critical path.

### The Definition

Under a grounded definition of intelligence:

> **Domain-general intelligence**: An architecture that navigates novel constraint fields via hierarchical pattern matching, learns structural adaptations at multiple scales, builds new vocabulary and taxonomy from successful practice, and crystallizes successful strategies for future reuse.

Under this definition:
- "Domain-general" ✓ (NLP → Vision in two hours)
- "Hierarchical pattern matching" ✓ (Archetype → Strategy → Hub → Spoke)
- "Learns at multiple scales" ✓ (Hierarchical Promotion Loop)
- "Builds new vocabulary" ✓ (Spoke → Pattern promotion)
- "Crystallizes strategies" ✓ (Two-tiered memory, never forgetting)

---

## 18. What This Is Not

### Honest Limitations

| This System Is NOT | Explanation |
|--------------------|-------------|
| Human-level AI | Bounded to specific instantiated domains |
| Conscious | No subjective experience claimed |
| Creative (in origin) | Discovery, not invention |
| Self-aware | No model of itself as agent |
| Linguistic | No natural language understanding in visual mode |

### The Role of External Components

Large language models can assist with:
- Trace-aware refinement (diagnosing execution bugs)
- Synthesis when the entire hierarchy fails
- Novel Archetype discovery

But they are not in the critical path. The execution engine runs decompositions directly. Retrieval is HDC-based. Learning is Hebbian. The architecture is fundamentally symbolic and deterministic.

---

## 19. The Scaling Implications

### The Comparison

| Property | This System | Industry Standard |
|----------|-------------|-------------------|
| Pre-training | None | Trillions of tokens |
| Initial weights | Uniform | Internet-scale learning |
| Training data | Hundreds of tasks | Billions of examples |
| Hardware | Laptop, single core | GPU clusters |
| Time per task | Milliseconds | Minutes |
| Cost per task | Negligible | Often dollars |

### The Implication

If competitive performance is achievable with a hierarchical constraint navigator running on consumer hardware, perhaps the path to intelligence is not "more parameters" but "better structure."

The architecture demonstrates that:
- Hierarchy matters more than scale
- Structure matters more than statistics
- Routing matters more than raw search
- Memory matters more than momentary computation

### The Vision

Any domain with a catalogued primitive vocabulary is a candidate for instantiation:

| Domain | Primitive Source |
|--------|-----------------|
| Natural Language | Wierzbicka's Natural Semantic Metalanguage |
| Visual Reasoning | Spatial operation DSL |
| Differential Equations | Textbook solution techniques |
| Circuit Design | Electrical engineering fundamentals |
| Organic Chemistry | Named reaction mechanisms |
| Music Theory | Harmonic primitives |

Each domain instantiation requires:
1. Primitive vocabulary
2. Example decompositions for initial lexicon
3. Level-specific encoder configuration
4. Calibration run

The timeline for new domains is hours, not months.

---

## Conclusion

This document has described an architecture for domain-general constraint navigation. The key insights:

1. **Decompositions are eigenvectors** in transformation space—directly executable, not to be interpreted

2. **The lexicon is a tree** with Archetypes, Strategies, Hubs, and Spokes—enabling O(log N) navigation

3. **Delta encoding captures transformations** not appearances—enabling generalization across surface differences

4. **The Compass signal provides routing** based on similarity trajectory—CONVERGING, PLATEAU, BACKTRACK

5. **The Ten-Phase Pipeline** organizes discovery from cheap to expensive—Phase 0 often succeeds in O(1)

6. **Crystallization into five networks** ensures discoveries improve future performance—Fix Registry, Sequence Network, K-Lines, Society of Mind, Primitive Registry

7. **Cybernetic error correction** computes fixes from error signatures—O(1) retrieval after dreaming

8. **Two-tiered memory** enables adaptation without forgetting—crystallized patterns persist indefinitely

9. **Self-bootstrapping** from uniform priors to rich knowledge—no pre-training required

10. **Hierarchical promotion** builds structure from practice—Spokes become Patterns become Strategies

11. **Training pairs are verification oracles**—consistent success across pairs implies generalization

The architecture demonstrates that intelligence, properly grounded, is about structure: the right hierarchy, the right routing, the right learning dynamics. Scale helps, but structure is essential.

Perhaps the path to domain-general intelligence is not building something impossibly grand. Perhaps it is building something appropriately hierarchical—a domain-general engine that descends through Archetypes to Strategies to Hubs to Spokes—and then instantiating it everywhere the primitives have been catalogued.

We humans have been cataloguing primitives for millennia. It may be time to organize them properly.

---

*End of Document*

## Related Concepts

- [[ARC-2 Solver]] — ARC benchmark solver
- [[FDSC Framework]] — Constraint navigation framework
- [[Orthogonal Ternary Projection]] — Ternary encoding foundations
