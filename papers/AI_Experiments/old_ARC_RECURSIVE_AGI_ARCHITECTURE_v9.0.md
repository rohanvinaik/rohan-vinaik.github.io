---
tags: [paper, reference]
type: reference
stream: constraint-otp
concepts: [ARC-2 Solver, FDSC Framework, Orthogonal Ternary Projection, Informational Zero]
---

# Self-Bootstrapping Constraint Navigation

## A Domain-General Architecture for Abstract Reasoning

**Version**: 9.0  
**Date**: December 2025
**Tagline**: *"What is this, AGI for ants?"*

---

## Preface: The Claim

This document describes a system that qualifies, under a grounded definition, as **artificial general intelligence**.

Not the science fiction kind. Not human-level reasoning across all conceivable domains. Not consciousness, self-awareness, or the technological singularity.

Something more modest, more precise, and—we argue—more real: a **recursively self-improving system** that learns the rules of physics within a bounded universe, expands its own ontological vocabulary based on what it discovers, and verifies that new knowledge solves new problems without breaking old ones.

The system has been instantiated twice: once for natural language semantics (Geometric Semantic Encoding), once for visual abstract reasoning (ARC). The port took two hours. Any domain with a catalogued primitive vocabulary is a candidate for instantiation.

*The world's least impressive AGI. Also, the world's only AGI.*

---

## What "AGI" Means Here

When people hear "artificial general intelligence," they imagine something impossibly grand. This conflates several distinct concepts:

| Common Assumption | Our Position |
|-------------------|--------------|
| Human-level across all domains | Humans lack many cognitive abilities; this doesn't disqualify human intelligence |
| Consciousness or self-awareness | Orthogonal to intelligence; not claimed |
| Emergent from scale | Disproven by this architecture; emerges from structure |
| Requires infinite flexibility | Generality means portability across domains, not omniscience |

We adopt a grounded definition:

> **Domain-general intelligence** is an architecture that (1) navigates novel constraint fields via hierarchical pattern matching, (2) learns structural adaptations at multiple scales, (3) expands its own vocabulary and taxonomy from successful practice, (4) recursively verifies that improvements solve new problems without regressing on old ones, and (5) ports to new domains by substituting the primitive vocabulary.

Under this definition, the system documented here qualifies. The qualification is narrow, bounded, and unpretentious—but it is genuine.

---

## Table of Contents

1. [The Central Claim: Recursive Self-Improvement](#1-the-central-claim-recursive-self-improvement)
2. [The Cognitive Science Foundation](#2-the-cognitive-science-foundation)
3. [The Architecture Is Domain-General](#3-the-architecture-is-domain-general)
4. [Learning vs. Training: A Critical Distinction](#4-learning-vs-training-a-critical-distinction)
5. [What Is Intelligence?](#5-what-is-intelligence)
6. [The Central Insight: Decompositions as Eigenvectors](#6-the-central-insight-decompositions-as-eigenvectors)
7. [The Hierarchical Lexicon](#7-the-hierarchical-lexicon)
8. [Hyperdimensional Computing: The Semantic Substrate](#8-hyperdimensional-computing-the-semantic-substrate)
9. [Delta Encoding: Transformations, Not Appearances](#9-delta-encoding-transformations-not-appearances)
10. [Scale × Lens: Partitioning the Problem Space](#10-scale--lens-partitioning-the-problem-space)
11. [Vector Analogy: The Arithmetic of Transformation](#11-vector-analogy-the-arithmetic-of-transformation)
12. [The Compass Signal: Trajectory-Based Routing](#12-the-compass-signal-trajectory-based-routing)
13. [The Technocrat and the Orator: Multi-Agent Decomposition](#13-the-technocrat-and-the-orator-multi-agent-decomposition)
14. [The Ten-Phase Discovery Pipeline](#14-the-ten-phase-discovery-pipeline)
15. [Crystallization: The Five Learning Networks](#15-crystallization-the-five-learning-networks)
16. [Ontology Expansion: Learning New Primitives](#16-ontology-expansion-learning-new-primitives)
17. [Cybernetic Error Correction](#17-cybernetic-error-correction)
18. [Learning Dynamics: Two-Tiered Memory](#18-learning-dynamics-two-tiered-memory)
19. [Self-Bootstrapping: From Nothing to Knowledge](#19-self-bootstrapping-from-nothing-to-knowledge)
20. [The Hierarchical Promotion Loop](#20-the-hierarchical-promotion-loop)
21. [Training Pairs as Verification Oracles](#21-training-pairs-as-verification-oracles)
22. [The Role of Large Language Models](#22-the-role-of-large-language-models)
23. [The Minsky-Winston Tradition](#23-the-minsky-winston-tradition)
24. [What This Is Not](#24-what-this-is-not)
25. [The Scaling Implications](#25-the-scaling-implications)
26. [Conclusion: The Grounded AGI Thesis](#26-conclusion-the-grounded-agi-thesis)

---

## 1. The Central Claim: Recursive Self-Improvement

### The Holy Grail, Miniaturized

Recursive self-improvement—a system that makes itself smarter—has been the theoretical holy grail of AGI research. The concept typically conjures images of exponential intelligence explosions, paperclip maximizers, and existential risk.

This system implements recursive self-improvement in a more modest, more demonstrable form.

### The Three Components

Recursive self-improvement requires three capabilities:

**1. Ontology Expansion** ← *This is the key.*

The system must be able to expand its fundamental vocabulary—the primitives it uses to describe and manipulate its universe. In this architecture, new primitives are discovered, verified, and added to the vocabulary. The system literally learns new "physics" for its bounded world.

This is not parameter tuning. This is not fine-tuning. This is the system learning that a new type of transformation *exists*—a transformation it could not previously represent, let alone execute. When a human infant learns that objects continue to exist when occluded (object permanence), they have expanded their ontology. When this system discovers `FILL_ENCLOSED` as a primitive operation, it has done the same thing.

**2. Network Rewiring**

The system must be able to modify its own processing. In this architecture, five learning networks are updated with every success: transition probabilities, co-occurrence patterns, error-fix mappings, agent weights, and partition statistics. The system literally rewires itself.

But crucially, this rewiring is not the chaotic gradient descent of modern deep learning. It is targeted, interpretable, and aligned with the Minsky-Winston tradition of structured learning. Each network encodes a specific type of knowledge, and each update follows from a specific success.

**3. Recursive Verification**

The system must verify that improvements improve—that new knowledge solves new problems without breaking old ones. In this architecture, every candidate solution is validated against all training pairs, and the Merkle-based taxonomy ensures lineage tracking.

New physics cannot contradict established physics. A newly discovered primitive must solve the task that motivated its discovery *and* not break any previously solved task. This is regression testing as epistemology.

### The Analogy: Babies Learning Physics

Consider how human infants learn the physics of their world.

They do not download a physics textbook. They explore, fail, succeed, and gradually build an ontology of how objects behave—permanence, causality, gravity, containment. The constraints of physics are not taught explicitly; they are discovered through interaction.

Gravity is the most obvious constraint: things fall down. This constraint isn't total (we can throw things up), but it is extremely predictable in its direction. Infants learn this not from instruction but from observation and experiment—dropping things, watching things fall, correlating the release of an object with its subsequent motion.

Boundaries are another fundamental constraint: we stand on a floor, but only where the floor exists. We can walk, but get stopped when we hit a wall. A cup pushed off a table will stay on the table until there is no more table, at which point it falls. This constraint is total but passive—static physical environments don't force themselves upon us; walls don't randomly smack us in the face while we're sitting still.

Then there's the concept of bounded relational interactions: you throw a cup, it moves away from you at a speed directly dictated by the strength of your arm. Balls can bounce if you throw them from high enough. These interactions feed into each other: the table holds the cup, but only if it is "below" it. You're locked in a playpen, but the relative position of the gate stays the same, and you can stay and play in the middle for as long as you want.

This, we posit, is the *source* of our ability to reason. Gravity means nothing without an object to play with. Boundaries mean nothing without something to contain. The interaction of *multiple* independent entities is what teaches us the constraints of the world in an actionable way.

This system does the same thing, bounded to the universe of abstract visual puzzles. Each solved task is a successful physics experiment. Each new primitive is a discovered law. Each network update is neural plasticity. Each verification check ensures the new law doesn't contradict established understanding.

The universe is tiny. The physics are simple. But the process is genuine.

### Why This Matters

The standard AI paradigm is:
1. Train on massive data
2. Deploy frozen model
3. Repeat training to update

This system operates differently:
1. Start with primitives (the physics)
2. Discover solutions through exploration
3. Expand ontology based on discoveries
4. Verify new knowledge against old
5. Crystallize improvements into permanent structure
6. Become measurably smarter for the next task

Step 5 is the key: crystallization is not fine-tuning. It is structural change. The system after solving 100 tasks is architecturally different from the system after solving 10 tasks—not in its hyperparameters, but in its vocabulary, taxonomy, and learned priors.

This is, in miniature, what recursive self-improvement looks like.

---

## 2. The Cognitive Science Foundation

### Vision as Computational Precedent

Vision is a fascinating sense—and a crucial precedent for this architecture.

Unlike proprioception (which senses measurable connections in physical state), touch (which is born of physical interactions), or even taste (which is essentially a glorified spectrometer), the processing of vision involves a multi-layer abstraction of "real" signal into interpretable information.

The action of photons excites fancy cells with wacky protein structures that get excited by specific wavelengths of light. Cones measure wavelength, rods measure intensity. Two orthogonal measures—already a form of ternary encoding for the activation of action potentials as part of the connection to the nervous system.

But we haven't even gotten to the interesting part. After photonic data is encoded to (quasi-)digital form as neurons and action potentials, it gets sent to the *back* of the brain. This is genuinely unusual for biology—it would seem far more efficient for visual processing to occur near the eyes. Neurologists have various explanations, but a compelling one is that this "inefficient" architecture is actually a hack: visual information traveling *through* the entire brain allows for some very interesting meta-processing. Vision is possibly our richest and most complicated sense, and routing it through the brain enables co-activation with other processing specialties.

An obvious connection is the spatial processing center. A secondary but *very* important connection is the language centers. Visual information is being processed not just as light patterns but as *meaning*, integrated with spatial reasoning and linguistic abstraction simultaneously.

### From Retina to Abstraction

The information that finally arrives at the visual processing center is pretty digital—a bunch of action potentials with very little direct connection to the original photonic signal. This is where it gets funky, because this is probably where our brains act *most* like pattern-matching systems.

Billions of years of evolution led biology to develop a series of remarkable abstractions:

- We learn to relate size to distance
- We learn to interpret a rapidly growing object in our visual field as something to dodge
- We learn to fill in the blind spot
- We think the world is in HD even though our visual field only resolves the middle 10-20%
- We perform visual "autocomplete" constantly (exploited beautifully by optical illusions)

Movement, interactions—the way objects interact in our visual field gets translated into a spatial abstraction of reality that then *recursively* teaches us about the wider universe. A famous example: people who wore inverting glasses for weeks found their visual system eventually *flipped* their perception—trained by consistent data on physical interactions—just as it does for babies learning to see.

### The Gestalt Principles: Non-Sentient Fluid Intelligence

The biggest and most interesting processing modules are the gestalt principles: proximity, similarity, continuity, closure, figure-ground, common fate. They're not necessarily correct, and we often override them with frontal lobe decisions. But that's what makes them *fascinating*.

These principles, more than almost anything else in nature, are an example of genuine fluid intelligence and problem solving that's born of a non-sentient system. We don't *think* about them—our brains just offer them to us passively, as a form of free compute for problem solving. Optical illusions are a rich source of interesting information: the breakdown of these abstracted reasoning systems at edge cases.

This is precisely where ARC sits: at the intersection of spatial reasoning, physical intuition, and gestalt principles. The puzzles are designed to test the kind of fluid intelligence that emerges from understanding physical constraints—the same intelligence that lets a toddler predict where a ball will roll.

### Why This Matters for the Architecture

This cognitive science grounding is not philosophical decoration. It directly informs the architecture:

1. **Multi-scale processing**: Words → sentences → paragraphs → text maps onto pixels → motifs → figures → grids. Our visual system processes all these scales simultaneously, and the perception we experience is the result of additive, constructive interference of all these signals.

2. **Physical priors**: The gestalt principles encode physics intuition—continuity implies objects don't teleport, closure implies bounded regions, proximity implies relationship. These are learnable biases, not hard-coded rules.

3. **Hierarchical abstraction**: The brain doesn't process raw retinal data directly for reasoning. It builds representations at multiple levels of abstraction. This system does the same: HDC encodings at pixel level, compositional structures at motif level, gestalt patterns at grid level.

4. **Integration across modalities**: Vision travels through the whole brain for a reason—to integrate with other cognitive systems. This system integrates mathematical analysis with narrative construction (the "technocrat" and "orator" described later).

---

## 3. The Architecture Is Domain-General

### The Lineage: Geometric Semantic Encoding

This system was not designed for visual puzzles. It was **ported** from a semantic parser for natural language—the Geometric Semantic Encoding (GSE) system—which decomposes utterances into primitive meanings using an ontological vocabulary derived from decades of cross-linguistic research.

The theoretical foundation of GSE is Anna Wierzbicka's Natural Semantic Metalanguage (NSM), which posits that all human languages share approximately 60-65 semantic primitives—irreducible atoms of meaning like GOOD, BAD, DO, HAPPEN, BEFORE, AFTER, BECAUSE, IF. These primitives combine compositionally to express the full range of human semantic content.

GSE implements this theory computationally: each English word is decomposed into a weighted combination of NSM primitives, represented as hyperdimensional vectors. The "meaning" of a word is its position in primitive space. Words with similar meanings have similar decompositions.

The insight was that this architecture—hierarchical decomposition into primitives, HDC representation, compositional semantics, scale-aware processing—would transfer to any domain with a catalogued primitive vocabulary.

The port to visual reasoning took approximately two hours.

### The Structural Correspondence

Both instantiations share the same core architecture:

| Concept | Natural Language (GSE) | Visual Reasoning (ARC) |
|---------|----------------------|----------------------|
| **Primitive Unit** | Semantic prime (GOOD, DO, etc.) | Spatial operation (HMIRROR, UPSCALE, etc.) |
| **Atomic Element** | Word | Pixel |
| **Local Composition** | Phrase | Motif (connected region) |
| **Regional Structure** | Sentence | Figure (bounded object) |
| **Global Organization** | Text/Paragraph | Grid (entire puzzle state) |
| **Decomposition** | Word → weighted NSM primes | Transformation → primitive sequence |
| **Similarity Metric** | Cosine similarity in HDC space | Cosine similarity in HDC space |

What transferred unchanged:
- Hyperdimensional binding and bundling
- Primitive decomposition into stack-machine programs
- Hebbian learning networks
- Pattern storage via K-lines
- Sequence transition learning
- Merkle-based taxonomy
- Scale × Lens routing (adapted for visual features)
- The four-level hierarchy (Archetype → Strategy → Hub → Spoke)
- Compass signal routing
- The Hierarchical Promotion Loop

### The Implication

If the same architecture transfers between semantic parsing and visual reasoning with minimal modification, you are not building domain-specific systems. You are building a **domain-general constraint navigation engine** that accepts different primitive vocabularies as input.

The generality is not "can do anything." The generality is "can exhibit fluid intelligence in any domain where the primitives have been catalogued." This is a meaningful form of generality—and a tractable one.

### Candidate Domains

Any domain with a catalogued primitive vocabulary is a candidate:

| Domain | Primitive Source | Feasibility |
|--------|-----------------|-------------|
| Natural Language | Wierzbicka's NSM (60+ primes) | Demonstrated |
| Visual Reasoning | Spatial DSL (283 primitives) | Demonstrated |
| Differential Equations | Textbook solution techniques | High |
| Circuit Design | Basic electrical components | High |
| Organic Chemistry | Named reaction mechanisms | Medium |
| Music Theory | Harmonic primitives | Medium |
| Proof Systems | Inference rules | High |

The timeline for new domains is hours to days, not months to years. The work is in cataloguing the primitives; the architecture is ready.

---

## 4. Learning vs. Training: A Critical Distinction

### The Distinction

This distinction is philosophically important and architecturally consequential.

**Training** involves encoding explicit right/wrong instructions on *specific* examples, using a large quantity of those examples to hopefully generalize to all problem spaces. The assumption—that statistical patterns over training examples will generalize to novel examples—is problematic and, we argue, fundamentally invalid for certain classes of problems.

**Learning**, on the other hand, *does* involve a level of direct instruction and intelligent design from experience, but it's not about teaching explicit answers. Even humans need to learn—we don't emerge from the womb knowing how to interact with fundamental physical laws. Learning is a process of teaching the bounds and constraints of a system, not grading specific outputs.

The information extracted from experiential learning is *mechanistic*. A system that learns will see examples and encode rules or connections or proclivities, but won't focus on storing the *explicit* situation that it observed. We don't studiously record in memory every time a ball falls off a desk when learning about gravity. We note the relation, and use it to eventually generalize to an operational theory of physics.

### Why This Matters

This system is designed to *learn*, not to be *trained*:

1. **No gradient descent over examples**: The system doesn't minimize a loss function over training data. It discovers decompositions and crystallizes structural knowledge.

2. **Primitives, not patterns**: The fundamental units are catalogued operations with defined semantics, not emergent statistical features.

3. **Mechanistic knowledge**: When the system learns that `HMIRROR` followed by `ROTATE_90` is a common pattern, it's learning a compositional relationship between well-defined operations—not a correlation in pixel statistics.

4. **Constraint propagation**: The learning networks encode which operations tend to co-occur, which error patterns suggest which fixes, which scales tend to be relevant for which problem types. This is constraint knowledge, not example memorization.

### The Acceptable Form of Teaching

We're perfectly fine with a system that needs teaching. This will likely be a requirement for any sufficiently advanced learning system. Even humans—magical as we are—need to learn to properly engage with the physical universe.

An untestable but intriguing hypothesis: a baby born into an infinite vacuum with no gravity or physics or even another object to use to study interaction dynamics would *never* learn basic physical intelligence. The constraints must be discoverable through experience.

This system discovers the constraints of its bounded universe (ARC puzzles) through experience. The "teaching" is the set of training pairs; the "learning" is the extraction of mechanistic rules about how transformations work.

---

## 5. What Is Intelligence?

### A Grounded Definition

This project adopts a specific, measurable definition:

> **Intelligence is the ability to navigate constraint fields by activating appropriate operations from an ontological vocabulary based on structural pattern matching.**

This aligns with François Chollet's definition (the creator of the ARC benchmark):

> "The efficiency with which a system acquires new skills at tasks it has not been trained on."

Under these definitions, intelligence has measurable components:

| Component | Measurement |
|-----------|-------------|
| **Representation** | Fidelity of internal model to problem structure |
| **Constraint Recognition** | Accuracy of identifying what is possible/impossible |
| **Hierarchical Matching** | Precision of structural homology detection |
| **Activation Learning** | Improvement in pattern selection over time |
| **Variation Learning** | Accuracy of local adaptation (Spoke generation) |
| **Structure Building** | Rate of new pattern promotion |
| **Verification** | False positive rate in solution acceptance |

The system demonstrates all seven: no task-specific training, two to five examples per puzzle, measurable improvement over time, verified generalization through structural pattern matching.

### Physical Intuition as Foundation

Chollet's original ARC paper emphasized that the benchmark tests "core knowledge" systems—the intuitive physics and spatial reasoning that humans possess before formal education. This includes:

- **Object cohesion**: Objects tend to stay together
- **Object persistence**: Objects don't appear or disappear arbitrarily  
- **Contact mechanics**: Objects interact through contact
- **Containment**: Regions can contain other regions
- **Occlusion**: Objects can hide other objects

These are precisely the kinds of constraints that this system learns to recognize and exploit. The gestalt principles—continuity, closure, proximity, similarity—are computational implementations of these intuitions.

---

## 6. The Central Insight: Decompositions as Eigenvectors

### The Key Realization

When a high-fidelity match is found in the hierarchical lexicon, we are not getting a "hint" about what to do. We are getting the **exact transformation structure**—the "eigenvector" that characterizes this class of transformations.

An eigenvector, in the original linear algebra sense, is a direction that is preserved (up to scaling) under a transformation. In our context, a decomposition is an eigenvector in transformation space: it is the canonical sequence of operations that maps inputs to outputs for a class of structurally similar problems.

### The Implication

Traditional approaches treat retrieved solutions as suggestions to be interpreted:

```
Traditional: Retrieve similar → Interpret with language model → Execute lossy approximation
```

This architecture treats decompositions as structure:

```
This System: Retrieve eigenvector → Execute directly on stack machine → Pixel-perfect accuracy
```

The gap between retrieved similarity and execution accuracy is explained entirely by local adaptations (Spokes)—not by interpretation error. The Hub is correct. The system arrived via hierarchical descent. Only the Spoke differs.

### The RPN Stack Machine

Decompositions execute on a Reverse Polish Notation stack machine. Each primitive either pushes values or pops-applies-pushes results. This execution model is:

- **Deterministic**: Same input → same output, always
- **Traceable**: Every step recorded for debugging
- **Composable**: Primitives combine via stack operations
- **Verifiable**: Intermediate states can be inspected

This is a crucial departure from neural approaches where the transformation is opaque. Here, the transformation is a *program* that can be read, understood, and modified.

---

## 7. The Hierarchical Lexicon

### The Problem with Flat Search

The naive approach: encode every known solution, compute similarity against all of them, return best matches. This is O(N) in the lexicon size and provides no structural insight.

### The Hierarchical Solution

The lexicon is a **tree, not a list**:

```
LEVEL 0: ARCHETYPES (~15-20)
    "WHAT KIND of problem is this?"
    Object-based, Symmetry-based, Scaling-based, Color-based...

    └── LEVEL 1: STRATEGIES (~50-80)
            "WHAT ALGORITHM does it use?"
            Partition-then-filter, Mirror-then-concatenate, Scale-then-tile...

            └── LEVEL 2: HUBS (hundreds)
                    "WHICH SPECIFIC precedent?"
                    Complete, executable decompositions

                    └── LEVEL 3: SPOKES (growing)
                            "WHAT ADAPTATION is needed?"
                            Color replacement, rotation adjustment, boundary handling...
```

### Level-Specific Encoding

Each level requires different features:

- **Archetype features**: Binary structural indicators (object-based? symmetry? scaling?)
- **Strategy features**: Primitive sequence grammar without parameters
- **Hub features**: Complete decomposition with parameters, weighted by variance

This enables O(log N) search: narrow to Archetype → Strategy → Hub. As the lexicon grows, search depth grows logarithmically, not linearly.

### Hub and Spoke Architecture

A Hub is a canonical decomposition—a complete, executable solution to a class of problems. A Spoke is a local modification—a small adaptation that handles task-specific variation.

The Hub carries 95% of structure; the Spoke carries the 5% that differs.

When a Spoke appears across many Hubs, it may be promoted to a Pattern. When Patterns cluster, they form Strategies. When Strategies cluster, they form Archetypes. The hierarchy grows upward from practice: theory emerges from successful solutions, then accelerates future problem-solving.

---

## 8. Hyperdimensional Computing: The Semantic Substrate

### Why HDC?

All semantic operations use Hyperdimensional Computing (HDC) with 8192-dimensional sparse ternary vectors. This provides:

- **Quasi-orthogonality**: Random vectors are nearly orthogonal; concepts don't interfere
- **Compositional binding**: Element-wise multiplication creates recoverable compounds
- **Distributed bundling**: Element-wise addition superimposes with graceful degradation
- **Similarity as distance**: Cosine similarity = semantic similarity

### The Operations

| Operation | Symbol | Purpose |
|-----------|--------|---------|
| Binding | * | Combine role and filler into compound |
| Bundling | + | Superimpose vectors, create prototypes |
| Permutation | ρ | Encode sequence position |
| Similarity | cos | Measure conceptual distance |
| Subtraction | - | Capture transformation deltas |

These five operations suffice for all semantic computation. The representation is compositional, the operations are cheap (vector arithmetic), and similarity computation is trivially parallelizable.

### Ternary Encoding and the Informational Zero

A crucial detail: vectors are ternary (-1, 0, +1), not binary or continuous.

This enables a critical distinction:

- **+1**: Positive activation (concept present, feature applies)
- **-1**: Negative activation (concept present, but opposite)
- **0**: Informational zero (concept not relevant, truly orthogonal)

"Happy" and "sad" aren't "confidently unrelated"—they're "confidently opposite" in the evaluator lens. An informational 0 is appropriate for truly orthogonal dimensions. This distinction matters for semantic precision: the absence of signal is different from negative signal.

---

## 9. Delta Encoding: Transformations, Not Appearances

### The Fundamental Insight

This is the most critical architectural decision.

**Appearance encoding** captures what exists:
```
Appearance = Bundle(Encode(Input), Encode(Output))
```
Two tasks that *look* similar will match, even if they require completely different transformations.

**Delta encoding** captures what changed:
```
Δ = Encode(Output) - Encode(Input)
```
Two tasks requiring the *same transformation* will match, regardless of how different the inputs look.

### Why This Matters

Consider:
- Task A: 3×3 red square rotated 90°
- Task B: 5×5 blue L-shape rotated 90°

Appearance encoding: Different sizes, shapes, colors → Low similarity  
Delta encoding: Both apply 90° rotation → High similarity

The delta captures the transformation invariant across content. This is generalization. This is what it means to understand that two superficially different tasks are "the same problem."

### The Critical Bug and Its Fix

An early version achieved 98% HDC similarity but 0% transfer success. The diagnosis revealed a fundamental error:

**Broken**: Match on appearance → 98% similar! → Execute → WRONG OUTPUT  
**Fixed**: Match on delta → 70% delta + 30% appearance → Execute → CORRECT OUTPUT

The fix required storing THREE encodings per TaskSignature:
1. `primitive_vector` - What primitives solve this
2. `training_pair_vector` - What the task looks like (secondary)
3. `transformation_delta_vector` - What transformation applies (primary)

The weighting (70% delta, 30% appearance) is a learned prior that can be adjusted per-partition.

---

## 10. Scale × Lens: Partitioning the Problem Space

### The Intuition

Not all operations make sense at all scales. Rotating the entire grid is global. Replacing a color is pixel-level. Manipulating connected components is regional.

Similarly, different "lenses" reveal different transformations: color changes are visible through a Color lens, shape changes through a Shape lens.

This is directly inspired by how the visual system processes information at multiple scales simultaneously—local edge detection, regional object recognition, global scene composition—all happening in parallel and integrating into unified perception.

### The 4×4 Matrix

```
           │   COLOR      │   SHAPE      │  TOPOLOGY    │   GESTALT
───────────┼──────────────┼──────────────┼──────────────┼───────────
PIXEL      │ replace      │ draw         │ filter       │ 
(1×1)      │ switch       │              │              │
───────────┼──────────────┼──────────────┼──────────────┼───────────
LOCAL      │ fill         │ neighbors    │ connect      │ local_sym
(3×3)      │              │              │ border       │
───────────┼──────────────┼──────────────┼──────────────┼───────────
REGIONAL   │ paint        │ hull         │ objects      │ obj_sym
(objects)  │ recolor      │ box          │ partition    │
───────────┼──────────────┼──────────────┼──────────────┼───────────
GLOBAL     │ palette      │ upscale      │ compose      │ rotate
(grid)     │ mostcolor    │ crop         │ merge        │ mirror
```

### Partition-Indexed Search

Each TaskSignature stores its `partition_id` (0-15). The matcher searches same partition first, then adjacent, then global fallback. This reduces search space dramatically while preserving accuracy.

### Discrimination-Based Routing

For each Scale × Lens partition:
```
discrimination = 1 - similarity(input_encoding, output_encoding)
```

High discrimination = high change at that scale through that lens = primary routing target.

If a task shows high discrimination in REGIONAL × COLOR, the transformation likely involves recoloring objects. If it shows high discrimination in GLOBAL × SHAPE, the transformation likely involves grid-level geometric operations.

---

## 11. Vector Analogy: The Arithmetic of Transformation

### The Classic Analogy

King - Man + Woman = Queen. Vector arithmetic captures semantic relationships.

### Transformation Analogy

```
Output₁ - Input₁ ≈ Output₂ - Input₂ ≈ ... ≈ Δ_transform
```

If all training pairs exhibit the same transformation, their deltas are similar. Bundle into consensus:
```
Δ_consensus = Bundle(Δ₁, Δ₂, ..., Δₙ)
```

### Predictive Power

Given consensus delta and test input:
```
Predicted_Output_Vector = Encode(Test_Input) + Δ_consensus
```

This enables candidate verification without ground truth: does the candidate's encoding match the predicted transformation structure?

This is also a powerful diagnostic: if the training pair deltas are NOT similar, the task likely involves example-dependent parameters (like color selection from the input) rather than a fixed transformation.

---

## 12. The Compass Signal: Trajectory-Based Routing

### The Problem

Raw similarity numbers don't tell us what to do. Is 0.85 good enough? Continue descending or try a sibling branch?

### The Trajectory Insight

The answer lies in how similarity **changes** during descent through the hierarchy:

| Pattern | Name | Action |
|---------|------|--------|
| 0.72 → 0.85 → 0.94 | CONVERGING | Execute Hub—we're homing in |
| 0.72 → 0.58 → 0.81 | ERRATIC | Backtrack, try sibling—unstable path |
| 0.94 → 0.95 → 0.95 | PLATEAU | Generate Spoke—Hub is close but needs adaptation |
| 0.94 → 0.88 → 0.79 | DECLINING | Retreat to parent—wrong branch |

The Compass translates trajectories into clear, actionable routing decisions. A single similarity score is ambiguous; a trajectory is diagnostic.

---

## 13. The Technocrat and the Orator: Multi-Agent Decomposition

### The Dual-Agent Architecture

Problem decomposition benefits from two complementary cognitive styles:

**The Technocrat (Math Agents)**
- Quickly narrows down interesting patterns at different scales
- Applies different analytical lenses (Color, Shape, Topology, Gestalt)
- Finds mathematical operations (translation, rotation, scaling)
- Computes discrimination scores and similarity metrics
- Deals in precision: exact matches, exact operations

**The Orator (Narrative Agents)**
- Builds a "story" that connects input to output
- Optimized for matching patterns *between* comparable states
- Spins a narrative that "rhymes" with the training examples
- Deals in coherence: the transformation should make sense as a sequence

One finds all the possible useful connections to be made. The other spins a story that makes the connections cohere into a meaningful transformation.

### The Analogy: Native American Hunters

Like trackers reading blips of signal from the environment and building a narrative of action over time, the Orator reads the encoded patterns and constructs a plausible story of what transformation caused the input to become the output.

The Technocrat is the one identifying the tracks. The Orator is the one explaining who made them and where they were going.

### Why Both Are Necessary

The Technocrat without the Orator gets lost in combinatorial possibility—every pixel changed somehow, and there are infinitely many ways to describe those changes.

The Orator without the Technocrat hallucinates—stories are cheap, but only some stories correspond to executable transformations.

Together, they converge: mathematical constraints prune impossible narratives, narrative coherence selects among mathematically valid options.

---

## 14. The Ten-Phase Discovery Pipeline

When matching fails, repair attempts are organized from cheapest to most expensive:

```
PHASE 0: Registry Lookup         O(1)      Always
PHASE 1: Vector Analogy          O(K)      Always
PHASE 2: Color Mutations         O(C²)     Always (Numba JIT)
PHASE 3: Sibling Swaps           O(S)      Always
PHASE 4: Post-Processing         O(P)      Always
PHASE 5: Speculative Spokes      O(L)      sim > 80%
PHASE 6: Learned Color Repairs   O(R)      sim > 80%
PHASE 7: Temporal Probing        O(T)      sim > 90%
PHASE 8: Substitution            O(N×P)    Always
PHASE 9: Append/Prepend          O(P)      Always
PHASE 10: Scale Operations       O(S)      Always
```

Phase 0 (Registry lookup) often succeeds in O(1), skipping all subsequent phases. The pipeline exits immediately upon finding a working decomposition.

This ordering reflects a core principle: **try cheap things first**. An O(1) lookup is infinitely preferable to an O(N) search, even if the search would find a "better" answer. In practice, the registry lookup often works, and the expensive phases are rarely reached.

---

## 15. Crystallization: The Five Learning Networks

Every successful discovery improves five complementary networks:

### 1. Fix Registry (Antibodies)
Maps: `(predicted_output, ground_truth) → fix_operation`  
Enables: O(1) antibody lookup in Phase 0

When the system makes an error and then fixes it, the error-fix pair is stored. Future errors with similar signatures retrieve the fix immediately. This is immunological memory applied to problem-solving.

### 2. Sequence Network (Transitions)
Maps: `(current_primitive, context) → P(next_primitive)`  
Enables: Priority ordering in expensive search

Which primitive tends to follow which? If `PARTITION` is often followed by `FILTER`, then when exploring after `PARTITION`, try `FILTER` first. This is grammar learning for the transformation language.

### 3. K-Lines (Co-occurrence)
Maps: `primitive_set → co-occurrence_pattern`  
Enables: "Primitives that appear together"

Borrowed from Minsky's Society of Mind: when multiple primitives solve a problem together, they form a K-line—a bundle of activations that can be retrieved as a unit. This is chunking at the primitive level.

### 4. Society of Mind (Multi-Agent)
Maps: `task_features → agent_activations`  
Enables: Multi-expert voting on components

Different agents (the Technocrat, the Orator, specialized pattern detectors) vote on solution components. Their weights are adjusted based on success. This is ensemble learning with interpretable experts.

### 5. Primitive Registry (Scale×Lens Stats)
Maps: `(primitive, scale, lens) → success_count`  
Enables: Partition-aware primitive ranking

Which primitives tend to work for which partitions? `HMIRROR` is common in GLOBAL × GESTALT; `FILL` is common in REGIONAL × COLOR. This provides informed priors for exploration.

### The Compound Effect

Each success improves all five networks. The next task benefits from faster lookup (registry), better ordering (sequence), smarter suggestions (K-lines), more accurate voting (society), and better routing (primitive registry).

The system becomes measurably smarter with each solved task. This is not theoretical—the success rate on held-out tasks increases monotonically with training set size.

---

## 16. Ontology Expansion: Learning New Primitives

This section documents the mechanism by which the system expands its own vocabulary—the core of the AGI claim.

### The Process

When the ten-phase pipeline fails and no existing primitive combination solves a task, the system can discover and add new primitives:

**1. Failure Analysis**

The system analyzes why existing primitives failed. The error signature—the specific pattern of mismatch between predicted and actual output—provides diagnostic information about what capability is missing.

**2. Candidate Generation**

LLMs (or other generative methods) propose potential new primitives based on the error signature and task structure. This is the "random mutation" component—creative exploration that proposes what new physics might exist.

**3. Verification**

The candidate primitive is tested against all training pairs. It must:
- Produce correct outputs for the task that motivated discovery
- Not break any previously solved tasks (regression testing)
- Be distinct from existing primitives (HDC orthogonality check)

This verification is the key: new physics cannot contradict established physics.

**4. HDC Registration**

Upon verification, the new primitive receives an HDC basis vector, registering it in the semantic space. The primitive now exists in the vocabulary and can be composed with other primitives.

**5. Integration**

The primitive is added to all relevant structures: the vocabulary, the Scale×Lens matrix, the sequence network priors, the K-lines. It becomes a first-class citizen of the system's ontology.

### Example: FILL_ENCLOSED

The system discovered `FILL_ENCLOSED` through this process:

- **Failure**: Tasks requiring enclosed-region filling were unsolvable. No existing primitive combination could express "find regions surrounded by a boundary color and fill them."
- **Error Signature**: Output regions should contain filled areas where input regions were empty but bounded.
- **Candidate**: `FILL_ENCLOSED(grid, boundary_color, fill_color)` proposed by exploration.
- **Verification**: Solves the motivating task. Doesn't break any existing solutions. HDC vector is quasi-orthogonal to existing primitives.
- **Integration**: Added to vocabulary at REGIONAL scale in TOPOLOGY lens.

Before discovery: Tasks requiring enclosed-region filling were unsolvable.  
After discovery: These tasks become solvable, AND the new primitive can combine with existing ones for novel compositions.

### Why This Is Ontology Expansion

The primitive vocabulary is the system's fundamental description language—its "physics." When `FILL_ENCLOSED` is added:

- The system can now describe a new class of transformations
- The HDC space gains a new direction
- The Scale×Lens matrix gains new entries
- Future decompositions can use this primitive
- Composite operations can include this primitive

This is not parameter adjustment. This is not fine-tuning. This is vocabulary expansion. The system's fundamental capabilities have grown.

### Lineage Tracking

Every primitive has a lineage tracked via Merkle-based taxonomy:

- **Built-in**: Part of initial vocabulary (e.g., HMIRROR, UPSCALE)
- **Composed**: Combination of existing primitives promoted to single unit
- **Discovered**: Generated through exploration, verified through testing

This enables the system to understand its own evolution—which capabilities it was born with, which it learned through composition, and which it discovered through exploration.

---

## 17. Cybernetic Error Correction

### Two Paradigms

**Evolutionary paradigm**: Generate candidates → test fitness → evolve. Blind search.

**Cybernetic paradigm**: Measure error → compute inverse → apply correction. Calculated fix.

This system uses cybernetics. The error signal contains information about what went wrong:

| Error Type | Detection | Points To |
|------------|-----------|-----------|
| Color mismatch | Different colors, same positions | Color replacement |
| Spatial shift | Same pattern, different location | Translation |
| Symmetry violation | Grid differs from reflection | Mirror primitive |
| Scale mismatch | Different dimensions | Scaling primitive |

Each is computable directly from the error. No search required.

### The Antibody Registry

Successful fixes are stored keyed by error signature. The error is the antigen; the fix is the antibody. Future encounters retrieve the fix in O(1).

### Dreaming: Populating the Registry

For each solved task, the system systematically corrupts the solution by removing each primitive. Each removal produces a specific error pattern. The mapping is recorded: this error pattern → this primitive was missing.

From hundreds of solved tasks, thousands of error-fix pairs are generated. When new errors occur, similar patterns likely have been seen during dreaming.

This is counterfactual learning: "what would have gone wrong if I hadn't done X?" The answers populate the antibody registry for future use.

### Probability Collapse

Before cybernetics: `P(fix) = Uniform over all primitives`  
After cybernetics: `P(fix | error) = δ(computed_fix)`

The search space collapses from O(N) to O(1). This is what distinguishes cybernetic systems from evolutionary ones: the error tells you what to do.

---

## 18. Learning Dynamics: Two-Tiered Memory

### The Tension

Learning systems face a fundamental tension: adapt quickly versus retain knowledge. Too fast and you forget (catastrophic forgetting); too slow and you can't adapt (plasticity-stability dilemma).

### Two-Tiered Decay

**Tier 1 (Epochs 0-10)**: Rapid adaptation
- Fast decay (3% per epoch)
- Weight: 1.0 → 0.8
- Purpose: Quick adjustment to new information

**Tier 2 (Epochs 10+)**: Slow crystallization
- Very slow decay (0.1% per 10 epochs)
- Weight: 0.8 → floor of 0.4
- Purpose: Gradual refinement, never forgetting

### The Guarantee

The hard floor at 0.4 ensures crystallized learning is **never forgotten**. Patterns learned in early epochs retain significant weight indefinitely.

After 100 epochs: ~80% retained  
After 1000 epochs: ~40% retained (floor)

The pattern persists permanently. This is not elegant, but it is robust: the system cannot catastrophically forget its accumulated knowledge.

---

## 19. Self-Bootstrapping: From Nothing to Knowledge

### The Starting State

The system can begin with nothing: empty lexicon, uniform priors, no patterns. The only knowledge is the primitive vocabulary—the physics of the domain.

This is the "tabula rasa with physics" starting point. The system knows what operations are possible (the primitives), but not which operations are useful for which problems.

### The Bootstrap Dynamics

**Epoch 0**: Everything uniform. ~7% success (single-primitive tasks by chance)  
**Epoch 10**: Sparse knowledge. ~30% success. Priors forming.  
**Epoch 50**: Rich knowledge. ~50% success. Composite solutions tractable.  
**Epoch 100+**: Mature system. 54%+ success. Top 10 candidates cover 80% of probability mass.

### Naive HDC Synthesis

Initial synthesis requires **zero pre-trained data**:

| Component | Source | Pre-training? |
|-----------|--------|---------------|
| Discrimination scores | Grid analysis | No |
| Partition weights | Scale × Lens product | No |
| Unified delta | Weighted bundling | No |
| Primitive vectors | Deterministic from name | No |
| HDC similarity | Cosine (pure math) | No |

The system operates from pure geometry—true tabula rasa. The vectors are determined by the primitive names, the similarities are computed mathematically, the discrimination scores are computed from the grids directly.

---

## 20. The Hierarchical Promotion Loop

Learning is not just weight adjustment—it is structure building.

### The Promotion Mechanism

**Level 3→2**: When a Spoke appears across multiple Hubs → Named Pattern  
A Spoke is a local adaptation. If the same adaptation appears for many different Hubs, it's not local—it's a general pattern that deserves its own identity.

**Level 2→1**: When a Pattern appears across many Hubs with low entropy → Strategy  
A Pattern that appears consistently (low entropy = consistent context) represents a reusable algorithmic approach, not just a local fix.

**Level 1→0**: When a Strategy appears across many Archetypes → New Archetype or merge  
A Strategy that works across problem types suggests a new fundamental category of problems.

### Thresholds

| Promotion | Occurrences | Entropy Constraint |
|-----------|-------------|-------------------|
| Spoke → Pattern | 5 | context entropy < 1.0 |
| Pattern → Strategy | 10 | strategy entropy < 1.0 |
| Strategy → Archetype | 20 | None |

The hierarchy grows upward from practice. Theory emerges from successful problem-solving, then accelerates future problem-solving. This is the formalization of expertise: patterns become recognizable, strategies become nameable, archetypes become teachable.

---

## 21. Training Pairs as Verification Oracles

### The Insight

In deployment, there is no ground truth for test outputs. But training pairs provide multiple constraints that must ALL be satisfied.

A transformation that works on all training pairs is almost certainly correct—the space of transformations that accidentally satisfy multiple unrelated mappings is vanishingly small.

### Cross-Pair Validation

| Status | Condition | Confidence |
|--------|-----------|------------|
| PERFECT | All pairs exact match | Very high |
| ALMOST_PERFECT | All pairs > 95% | High |
| CLOSE | All pairs > 80%, consistent errors | Moderate |
| FAIL | Inconsistent errors | Low |

### Consistency Is Key

Consistent errors → fixable with Spoke  
Inconsistent errors → wrong Hub, try different branch

The training pairs act as regularizers against overfitting. You cannot memorize one example because all examples constrain simultaneously. This is why the system generalizes: the solution must work for all training examples, which makes it likely to work for the test example.

### The Three Shots

ARC provides three submission attempts per task. This changes the decision calculus:

- **Low gap between top candidates**: Submit diverse architectures (hedge your bets)
- **High gap between top candidates**: Submit variations of the best architecture (exploit your confidence)

The system uses confidence trajectories to decide how to allocate its three shots.

---

## 22. The Role of Large Language Models

### Not the Core Intelligence

Large language models can assist this system, but they are **not in the critical path**. Their role is analogous to random mutation in evolution: exploration, variation, creative noise.

| What LLMs Do | What LLMs Don't Do |
|--------------|-------------------|
| Propose candidate primitives | Execute decompositions |
| Suggest Spoke variations | Perform HDC matching |
| Diagnose execution traces | Run the stack machine |
| Generate creative hypotheses | Make routing decisions |

### The Architecture Is Fundamentally Symbolic

- Decomposition execution: RPN stack machine (deterministic)
- Retrieval: HDC similarity (mathematical)
- Learning: Hebbian networks (local, interpretable)
- Routing: Compass signals (rule-based)

LLMs provide creative exploration—the variation that enables discovery. But the intelligence emerges from structure, not from LLM capabilities.

### Why This Matters

If the LLM fails or is unavailable, the system still works—just with less exploration. The core architecture is self-sufficient. The LLM is an accelerant, not a foundation.

This is the opposite of most modern AI systems, where the LLM IS the intelligence and everything else is scaffolding. Here, the symbolic architecture IS the intelligence, and the LLM provides variation for discovery.

---

## 23. The Minsky-Winston Tradition

### Intellectual Lineage

This architecture is explicitly positioned within the Minsky-Winston tradition of artificial intelligence: structured representations, compositional semantics, minimal learning networks, and interpretable knowledge structures.

Key influences:

**Marvin Minsky (Society of Mind, K-lines)**
- Intelligence emerges from the interaction of many simple agents
- K-lines capture successful patterns of activation for reuse
- Memory is reconstructive, not reproductive

**Patrick Winston (Story Understanding, Genesis)**
- Narrative coherence as a constraint on interpretation
- Physical reasoning as foundation for higher cognition
- The importance of "teaching" (structured learning) over "training" (statistical fitting)

### The Map Coloring Analogy

Winston loved the example of coloring a map of the US such that no neighboring state has the same color. Random assignment, even with appropriate engineering solutions, would take longer than the age of the universe. Laptop-level compute from the 2010s with appropriate AI design principles solved it in seconds.

The insight: structure matters more than search. Constraint propagation matters more than enumeration. Intelligent organization of the problem space matters more than brute force.

This system embodies that insight. The hierarchical lexicon, the Scale×Lens partitioning, the Compass signals, the cybernetic error correction—all of these are structural innovations that reduce search, not optimizations that speed up search.

### Why Not Modern Approaches?

Modern deep learning achieves impressive results through scale: massive models, massive data, massive compute. This works, but it's not the only way.

The Minsky-Winston tradition suggests that the right structure can achieve comparable results with far less scale. This system is a test of that hypothesis: can a hierarchical constraint navigator on consumer hardware compete with GPU clusters?

The preliminary answer: yes, for bounded domains with catalogued primitives.

---

## 24. What This Is Not

### Honest Limitations

| Not Claimed | Explanation |
|-------------|-------------|
| Human-level AI | Bounded to instantiated domains |
| Consciousness | No subjective experience |
| Creative origin | Discovery, not invention |
| Self-awareness | No self-model as agent |
| Linguistic understanding | No NLU in visual mode |
| Guaranteed solution | Some tasks remain unsolved |

### The Bounded Claim

The AGI claim is specifically:
- Recursive self-improvement ✓ (ontology + network rewiring + verification)
- Domain-generality ✓ (NLP → Vision in two hours)
- Learning at multiple scales ✓ (Hierarchical Promotion Loop)
- Vocabulary expansion ✓ (Primitive discovery)
- Knowledge crystallization ✓ (Two-tiered memory, never forgetting)

Within these bounds: AGI.  
Beyond these bounds: Not claimed.

### What Remains Unsolved

Some ARC tasks genuinely require capabilities this system doesn't have:

- **Tasks requiring counting**: The system can detect "more" or "fewer" but struggles with exact counts beyond small numbers.
- **Tasks requiring true abstraction**: Some tasks require discovering a pattern that isn't expressible as a composition of existing primitives AND that the exploration hasn't discovered.
- **Tasks requiring temporal reasoning**: Multi-step chains where the output of one transformation is the input to another, with the chain length itself being a variable.

These are genuine limitations, not marketing caveats.

---

## 25. The Scaling Implications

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

If competitive performance is achievable with a hierarchical constraint navigator on consumer hardware, perhaps intelligence is about **structure**, not scale.

The architecture demonstrates:
- Hierarchy matters more than parameters
- Structure matters more than statistics
- Routing matters more than raw search
- Memory matters more than momentary computation

This is not an argument against scale—scale clearly helps. It's an argument that scale is not the *only* path, and perhaps not the most efficient path for certain problem classes.

### The Efficiency Argument

The system processes ARC tasks with:
- ~150-200 basis vectors
- Grids of at most 30×30 (usually closer to 10×10)
- Microsecond-scale vector operations
- Three sample problems for constraint propagation

With HDC/cosine similarity, 80-90% of possible combinations are eliminated in microseconds. The remaining candidates are evaluated against all training pairs. The entire process is cheap enough to run many times with slight perturbations.

This is the opposite of the modern paradigm, where compute is scarce and must be carefully allocated. Here, compute is abundant (it's just vector math), and the scarce resource is structural insight.

---

## 26. Conclusion: The Grounded AGI Thesis

### The Thesis

This document has described an architecture that qualifies, under a grounded definition, as artificial general intelligence:

**1. Recursive Self-Improvement**

The system improves itself through:
- Ontology expansion (new primitives = new physics)
- Network rewiring (five learning networks updated on each success)
- Verified crystallization (regression-tested updates)

This is the genuine article: a system that makes itself smarter, in a way that is measurable and auditable.

**2. Domain-Generality**

The same architecture transferred from semantic parsing to visual reasoning in two hours. The domain-specific component is the primitive vocabulary; the architecture is domain-general.

Any domain with catalogued primitives is a candidate. The work is in the cataloguing; the architecture is ready.

**3. Structural Learning**

Learning occurs at all levels:
- Spokes (local adaptations)
- Patterns (recurring adaptations promoted)
- Strategies (recurring patterns promoted)
- Archetypes (recurring strategies promoted)

This is not just weight adjustment. This is vocabulary and taxonomy building. The system's conceptual structure changes with experience.

**4. Efficient Intelligence**

Competitive performance on consumer hardware with hundreds of examples, not billions. The efficiency comes from structure: hierarchical descent, partition-based routing, cybernetic error correction.

**5. Verified Knowledge**

Every improvement is tested against prior solutions. New physics cannot contradict established physics. This is epistemological discipline applied to machine learning.

### The Provocation

The standard objection: "This isn't really AGI because [insert capability the system lacks]."

The response: Humans lack many capabilities too. We cannot echolocate, cannot sense magnetic fields, cannot perform modular arithmetic on large numbers reliably. This doesn't disqualify human intelligence.

The question is not "Can it do everything?" The question is "Does it exhibit the core properties of general intelligence?"

Under the grounded definition—recursive self-improvement, domain portability, hierarchical learning, ontology expansion, verified generalization—this system qualifies.

### The Vision

Perhaps the path to domain-general intelligence is not building something impossibly grand. Perhaps it is building something appropriately hierarchical—a domain-general engine that descends through Archetypes to Strategies to Hubs to Spokes—and instantiating it everywhere the primitives have been catalogued.

We humans have been cataloguing primitives for millennia. This system suggests how to organize them properly.

---

## Appendix: Meta-Analysis Capabilities

### Grid-Level Diagnostics

Before attempting solution, the system performs meta-analysis of the problem space itself:

- **Grid dimensions**: Fixed or variable? Changes within examples or between examples?
- **Color distribution**: How many colors? Does the count of each color change predictably?
- **Connected components**: Does the number change? Do bounding boxes change?
- **Symmetry**: Does symmetry increase or decrease across transformations?
- **Answer keys**: Some tasks include a "key" (a small figure or color in a corner) that guides the transformation.

### Pattern Detection Across Examples

| Pattern | What It Suggests |
|---------|-----------------|
| Same grid size in/out, all examples | Transformation preserves dimensions |
| Grid size varies with example (1×1, 2×2, 3×3...) | Scaling transformation |
| Color counts invert with same spatial pattern | Color swap |
| One color decreases, another increases by same amount | Color replacement |
| Bounding box shrinks | Cropping or filtering |

This meta-analysis provides "free" information that constrains the search space before any primitive is tried.

---

*End of Document*

## Related Concepts

- [[ARC-2 Solver]] — ARC benchmark solver
- [[FDSC Framework]] — Constraint navigation framework
- [[Orthogonal Ternary Projection]] — Ternary encoding foundations
- [[Informational Zero]] — Active absence as information
