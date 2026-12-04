---
tags: [paper, reference]
type: reference
stream: constraint-otp
concepts: [ARC-2 Solver, FDSC Framework, Orthogonal Ternary Projection, Informational Zero]
---

# Self-Bootstrapping Constraint Navigation

## A Domain-General Architecture for Abstract Reasoning

**Version**: 12.0
**Date**: December 29, 2025
**Tagline**: *"What is this, AGI for ants?"*

---

## Preface: The Claim

This document describes a system that qualifies, under a grounded definition, as **artificial general intelligence**.

Not the science fiction kind. Not human-level reasoning across all conceivable domains. Not consciousness, self-awareness, or the technological singularity.

Something more modest, more precise, and—we argue—more real: a **recursively self-improving system** that learns the rules of physics within a bounded universe, expands its own ontological vocabulary based on what it discovers, and verifies that new knowledge solves new problems without breaking old ones.

The system has been instantiated twice: once for natural language semantics (Geometric Semantic Encoding), once for visual abstract reasoning (ARC). The port took two hours. Any domain with a catalogued primitive vocabulary is a candidate for instantiation.

*The world's least impressive AGI. Also, the world's only AGI.*

### The Honest Numbers (December 2025)

Before we proceed, let's be honest about where we are:

| Metric | Value | Interpretation |
|--------|-------|----------------|
| **Tuning Set** | 44% solve rate | System works on known patterns |
| **New Tasks** | 10% solve rate | Up from 8% baseline with OTP routing |
| **Compound Primitives** | 17 implemented | Vocabulary is growing |
| **Tasks Examined** | 89 cumulative | Still early |
| **OTP Search Reduction** | 58.5% | 5.1 families eliminated per task average |

The gap between 44% and 10% is not a bug—it's the central insight. **Most primitives don't generalize.** The vocabulary must be grown iteratively from failures, not designed top-down. The recent addition of **Orthogonal Ternary Projection (OTP) routing** improved new-task performance from 8% to 10% by using *informational zeros*—bank-level silence as active elimination signals—to prune the search space before enumeration. This document describes both the architecture that enables that growth and the empirical lessons learned from watching it work (and fail).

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

### The Four Pillars (v12.0)

The architecture rests on four orthogonal pillars that work together:

| Pillar | Dimension | Key Concept |
|--------|-----------|-------------|
| **HDC** | 8192 dims | Cosine similarity as semantic compass |
| **Lexicon** | TaskSignatures | Crystallized experience from solved tasks |
| **Multi-Scale Lens** | 4×5 Grid | PIXEL→LOCAL→REGIONAL→GLOBAL × 5 Lenses |
| **OTP Routing** | 8 Banks | Informational zeros; Monty Hall elimination |

These pillars are **orthogonal** in the mathematical sense: each provides information the others cannot. HDC measures semantic similarity. The Lexicon provides retrieved solutions. The Multi-Scale Lens encodes at different spatial granularities. OTP Routing uses bank-level sparsity patterns to eliminate entire transformation families before search.

The interaction of these pillars produces emergent capabilities neither possesses alone.

---

## Table of Contents

**Part I: Foundations**
1. [The Central Claim: Recursive Self-Improvement](#1-the-central-claim-recursive-self-improvement)
2. [The Cognitive Science Foundation](#2-the-cognitive-science-foundation)
3. [The Architecture Is Domain-General](#3-the-architecture-is-domain-general)
4. [Learning vs. Training: A Critical Distinction](#4-learning-vs-training-a-critical-distinction)
5. [What Is Intelligence?](#5-what-is-intelligence)

**Part II: The Core Architecture**
6. [The Central Insight: Decompositions as Eigenvectors](#6-the-central-insight-decompositions-as-eigenvectors)
7. [The Hierarchical Lexicon](#7-the-hierarchical-lexicon)
8. [Hyperdimensional Computing: The Semantic Substrate](#8-hyperdimensional-computing-the-semantic-substrate)
9. [Orthogonal Ternary Projection: Bank-Based Routing](#9-orthogonal-ternary-projection-bank-based-routing) *(NEW v12.0)*
10. [Delta Encoding: Transformations, Not Appearances](#10-delta-encoding-transformations-not-appearances)
11. [Scale × Lens: Partitioning the Problem Space](#11-scale--lens-partitioning-the-problem-space)
12. [Vector Analogy: The Arithmetic of Transformation](#12-vector-analogy-the-arithmetic-of-transformation)
13. [The Compass Signal: Trajectory-Based Routing](#13-the-compass-signal-trajectory-based-routing)

**Part III: Perception and Execution**
13. [Perceptual Interpretation: Building the PIR](#13-perceptual-interpretation-building-the-pir)
14. [The Tiered Primitive System](#14-the-tiered-primitive-system)
15. [The Primitive Executor](#15-the-primitive-executor)
16. [The RED ALERT System: Early-Exit Pattern Matching](#16-the-red-alert-system-early-exit-pattern-matching) *(NEW)*

**Part IV: Learning and Coordination**
17. [The Society of Mind: Agency Architecture](#17-the-society-of-mind-agency-architecture)
18. [Negative Learning: The Censor Network](#18-negative-learning-the-censor-network)
19. [Narrative Intelligence: The Story Network](#19-narrative-intelligence-the-story-network)
20. [Core Physics: Soft Constraints on Valid Transformations](#20-core-physics-soft-constraints-on-valid-transformations)
21. [The Tiered Network Architecture](#21-the-tiered-network-architecture)

**Part V: The Learning Loop**
22. [The Discovery Pipeline](#22-the-discovery-pipeline)
23. [The Iterative Learning Loop](#23-the-iterative-learning-loop) *(NEW)*
24. [Failure Categories: The Curriculum](#24-failure-categories-the-curriculum) *(NEW)*
25. [Ontology Expansion: Learning New Primitives](#25-ontology-expansion-learning-new-primitives)
26. [The Vocabulary Growth Hypothesis](#26-the-vocabulary-growth-hypothesis) *(NEW)*

**Part VI: Dynamics and Memory**
27. [Learning Dynamics: Two-Tiered Memory](#27-learning-dynamics-two-tiered-memory)
28. [Self-Bootstrapping: From Nothing to Knowledge](#28-self-bootstrapping-from-nothing-to-knowledge)
29. [The Hierarchical Promotion Loop](#29-the-hierarchical-promotion-loop)
30. [Training Pairs as Verification Oracles](#30-training-pairs-as-verification-oracles)

**Part VII: Philosophy and Implications**
31. [The Role of Large Language Models](#31-the-role-of-large-language-models)
32. [The Minsky-Winston Tradition](#32-the-minsky-winston-tradition)
33. [What This Is Not](#33-what-this-is-not)
34. [The Generalization Problem: Lessons from Implementation](#34-the-generalization-problem-lessons-from-implementation) *(NEW)*
35. [The Scaling Implications](#35-the-scaling-implications)
36. [Conclusion: The Grounded AGI Thesis](#36-conclusion-the-grounded-agi-thesis)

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

The system must be able to modify its own processing. In this architecture, a tiered hierarchy of learning networks is updated with every success and failure: transition probabilities, co-occurrence patterns, error-fix mappings, agent weights, partition statistics, story templates, and censor suppressions. The system literally rewires itself.

But crucially, this rewiring is not the chaotic gradient descent of modern deep learning. It is targeted, interpretable, and aligned with the Minsky-Winston tradition of structured learning. Each network encodes a specific type of knowledge at a specific tier, and each update follows from a specific experience.

**3. Recursive Verification**

The system must verify that improvements improve—that new knowledge solves new problems without breaking old ones. In this architecture, every candidate solution is validated against all training pairs, physics constraints are checked, and the Merkle-based taxonomy ensures lineage tracking.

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
2. Perceive the problem structure (build the PIR)
3. Discover solutions through narrative-guided exploration
4. Learn from both successes and failures
5. Expand ontology based on discoveries
6. Verify new knowledge against old
7. Crystallize improvements into permanent structure
8. Become measurably smarter for the next task

Step 7 is the key: crystallization is not fine-tuning. It is structural change. The system after solving 100 tasks is architecturally different from the system after solving 10 tasks—not in its hyperparameters, but in its vocabulary, taxonomy, learned priors, censor suppressions, and story templates.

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

2. **Physical priors**: The gestalt principles encode physics intuition—continuity implies objects don't teleport, closure implies bounded regions, proximity implies relationship. These are learnable biases, not hard-coded rules—and in this system, they are formalized as soft physics constraints.

3. **Hierarchical abstraction**: The brain doesn't process raw retinal data directly for reasoning. It builds representations at multiple levels of abstraction. This system does the same: the Perceptual Interpretation Record (PIR) captures objects, containment, symmetry, and gestalt features before any transformation is attempted.

4. **Integration across modalities**: Vision travels through the whole brain for a reason—to integrate with other cognitive systems. This system integrates mathematical analysis with narrative construction through the Agency Architecture—multiple specialized agencies deliberating and communicating.

5. **Negative knowledge**: The brain learns what NOT to do as much as what to do. This system implements negative learning through the Censor Network, which learns suppressions from failures.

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
- Tiered learning networks
- Pattern storage via K-lines
- Sequence transition learning
- Merkle-based taxonomy
- Scale × Lens routing (adapted for visual features)
- The four-level hierarchy (Archetype → Strategy → Hub → Spoke)
- Compass signal routing
- The Hierarchical Promotion Loop
- Agency-based deliberation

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

4. **Constraint propagation**: The learning networks encode which operations tend to co-occur, which error patterns suggest which fixes, which scales tend to be relevant for which problem types, which perceptual patterns suggest which story templates. This is constraint knowledge, not example memorization.

5. **Negative learning**: The system learns what NOT to do from failures, not just what to do from successes. The Censor Network encodes suppressions that prevent the system from repeating mistakes.

### The Acceptable Form of Teaching

We're perfectly fine with a system that needs teaching. This will likely be a requirement for any sufficiently advanced learning system. Even humans—magical as we are—need to learn to properly engage with the physical universe.

An untestable but intriguing hypothesis: a baby born into an infinite vacuum with no gravity or physics or even another object to use to study interaction dynamics would *never* learn basic physical intelligence. The constraints must be discoverable through experience.

This system discovers the constraints of its bounded universe (ARC puzzles) through experience. The "teaching" is the set of training pairs; the "learning" is the extraction of mechanistic rules about how transformations work—and equally important, mechanistic rules about what doesn't work.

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
| **Perception** | Fidelity of PIR to problem structure |
| **Constraint Recognition** | Accuracy of identifying what is possible/impossible |
| **Hierarchical Matching** | Precision of structural homology detection |
| **Activation Learning** | Improvement in pattern selection over time |
| **Suppression Learning** | Accuracy of censor predictions |
| **Narrative Coherence** | Story template match rate |
| **Structure Building** | Rate of new pattern promotion |
| **Verification** | False positive rate in solution acceptance |

The system demonstrates all eight: no task-specific training, two to five examples per puzzle, measurable improvement over time, verified generalization through structural pattern matching.

### Physical Intuition as Foundation

Chollet's original ARC paper emphasized that the benchmark tests "core knowledge" systems—the intuitive physics and spatial reasoning that humans possess before formal education. This includes:

- **Object cohesion**: Objects tend to stay together
- **Object persistence**: Objects don't appear or disappear arbitrarily  
- **Contact mechanics**: Objects interact through contact
- **Containment**: Regions can contain other regions
- **Occlusion**: Objects can hide other objects

These are precisely the kinds of constraints that this system formalizes through the Physics Constraint system—soft constraints that influence decomposition scoring without rigidly prohibiting solutions. The gestalt principles—continuity, closure, proximity, similarity—are computational implementations of these intuitions, detected during perceptual interpretation.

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

### The Three Types of Zero

The OTP theory (§9 below) distinguishes **three types of zeros**:

| Type | Name | Meaning | Information Content |
|------|------|---------|---------------------|
| 1 | **Absence** | Unused capacity | None |
| 2 | **Structural** | Predetermined by structure | Low |
| **3** | **Orthogonality** | Active exclusion | **HIGH** |

In our 8-bank HDC system, zeros are primarily **Type 3: Orthogonality zeros**. When a task encoding has zero activity in a bank, it says:

> "This transformation is **orthogonal** to this bank's family—it cannot be a GEOMETRIC/SIZE/POSITION/COLOR/SHAPE/STRUCTURE/COMPOSITE/LOGIC transformation."

This is **positive information through exclusion**—the Monty Hall effect applied to semantic search.

### The Four-Layer HDC Encoding Hierarchy

The HDC system operates across **four encoding layers**, each capturing different aspects of task structure:

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                    HDC ENCODING HIERARCHY (OTP-Enhanced)                    │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│   LAYER 0: GROUND SYMBOLS ("Basement Level") ← PLANNED, NOT YET IMPLEMENTED│
│   ──────────────────────────────────────────                                │
│   • NOT transformations—proper nouns/reference points                       │
│   • Numeric ground: N_1, N_2, N_3... (iteration counts)                     │
│   • Shape ground: S_point, S_line, S_square, S_L... (canonical shapes)      │
│   • Reference ground: R_empty, R_full, R_noise (baseline signals)           │
│   • Axis ground: A_horizontal, A_vertical, A_diagonal (directions)          │
│                                                                             │
│   Purpose: Grounding layer for relational primitives                        │
│   OTP Role: These are the "null space" against which signals are measured   │
│                                                                             │
│   LAYER 1: DIRECT ENCODING (Appearance) ✓ IMPLEMENTED                       │
│   ─────────────────────────────────────                                     │
│   • Pixel-level features (color at position)                                │
│   • Motif-level features (local 3×3 patterns)                               │
│   • Shape-level features (connected components, bounding boxes)             │
│   • Grid-level features (dimensions, symmetry, density)                     │
│                                                                             │
│   Key files: src/encoding/multi_scale.py, src/encoding/pixel_vectors.py    │
│   Banks: Each scale encoded across all 8 OTP banks                          │
│                                                                             │
│   LAYER 2: DELTA ENCODING (Transformation) ✓ IMPLEMENTED                    │
│   ─────────────────────────────────────────                                 │
│   • Δ = Encode(Output) - Encode(Input)                                      │
│   • Captures WHAT CHANGED, not what exists                                  │
│   • Bank-specific deltas reveal transformation type                         │
│                                                                             │
│   Key files: src/encoding/delta_encoder.py                                  │
│   Insight: Zero delta in a bank = transformation ORTHOGONAL to that bank    │
│                                                                             │
│   LAYER 3: LEXICON ENCODING (Solutions) ✓ IMPLEMENTED                       │
│   ──────────────────────────────────────                                    │
│   • Bundle(Delta, Direct, PrimitiveStack)                                   │
│   • Each TaskSignature is a complete "reference hologram"                   │
│   • Query new task against lexicon via cosine similarity                    │
│                                                                             │
│   Key files: src/lexicon/task_lexicon.py                                    │
│   Weighting: 70% delta similarity + 30% appearance similarity               │
│                                                                             │
│   LAYER 4: FAMILY ENCODING (Bundled Holograms) ✓ IMPLEMENTED                │
│   ─────────────────────────────────────────────                             │
│   • Bundle ALL tasks of a family into single hologram                       │
│   • The "smear" reveals family-level structure                              │
│   • EMPTY BANKS become routing signals (OTP principle)                      │
│   • SPARSE BANKS have amplified discriminative power                        │
│                                                                             │
│   Key files: src/reference/family_holograms.py                              │
│   OTP Role: Family-level encoding is the primary application of             │
│   informational zeros. A family quiet in COLOR banks = "not a color task"   │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

### Layer Interactions

The four layers form a **constructive interference pattern**:

```
                         LAYER 4: Family Hologram
                              (route to family)
                                    │
                                    ▼
    ┌──────────────────────────────────────────────────────────┐
    │  OTP Bank Elimination: Zero banks → Eliminate families   │
    │  Minority Bank Boost: Sparse banks → Amplified signal    │
    └──────────────────────────────────────────────────────────┘
                                    │
                                    ▼
                         LAYER 3: Lexicon Match
                              (find similar)
                                    │
                                    ▼
    ┌──────────────────────────────────────────────────────────┐
    │  Cosine Similarity: 70% delta + 30% appearance           │
    │  Retrieve: TaskSignature with decomposition              │
    └──────────────────────────────────────────────────────────┘
                                    │
                                    ▼
                         LAYER 2: Delta Encoding
                              (what changed?)
                                    │
                                    ▼
    ┌──────────────────────────────────────────────────────────┐
    │  Per-Pair: Δᵢ = Encode(outputᵢ) - Encode(inputᵢ)         │
    │  Consensus: Bundle(Δ₁, Δ₂, ..., Δₙ)                      │
    └──────────────────────────────────────────────────────────┘
                                    │
                                    ▼
                         LAYER 1: Direct Encoding
                              (what exists?)
                                    │
                                    ▼
    ┌──────────────────────────────────────────────────────────┐
    │  4 Scales × 5 Lenses = 20 partition encodings            │
    │  PIXEL → LOCAL → REGIONAL → GLOBAL                       │
    │  COLOR | SHAPE | TOPOLOGY | GESTALT | RELATIONAL         │
    └──────────────────────────────────────────────────────────┘
```

### The Vector Field Metaphor

With universal ternary encoding, the HDC space becomes a navigable vector field:

```
The CODEBOOK defines the TOPOLOGY of the space
  - Which dimensions belong to which positions
  - The Hadamard sign patterns create orthogonal neighborhoods
  - This is the "map" that doesn't change

The TERNARY SIGNALS are UNIT ARROWS on this map
  - Direction only, no magnitude
  - +1 = "this way", -1 = "opposite way", 0 = "not relevant here"
  - The arrows point toward compatible solutions

The LEARNING NETWORKS provide FLOW STRENGTH
  - Bank weights = how much to trust each region of the map
  - Transition weights = preferred paths through the space
  - Censor weights = forbidden directions

NAVIGATION is GRADIENT DESCENT on a potential field
  - Low potential = high compatibility (many arrows agree)
  - High potential = incompatibility (arrows disagree or silent)
  - The path follows the direction of maximum agreement
```

This metaphor explains why bank-level metadata (zero/minority/majority) enables O(1) routing decisions via bitwise operations, rather than O(D) similarity calculations.

---

## 9. Orthogonal Ternary Projection: Bank-Based Routing

### The Theoretical Foundation

Orthogonal Ternary Projection (OTP) theory provides the mathematical foundation for using ternary encoding to guide routing decisions. The core insight is that **observing zero in a channel carries more information than observing activity**, because under compositional bias, minority channels have higher signal-to-noise ratio.

### The 8-Bank Architecture

The 8192-dimensional HDC space is partitioned into **8 banks** of 1024 dimensions each. Each bank corresponds to a **transformation family**:

```
Bank 0: GEOMETRIC    dims [0, 1023]       rot90, hmirror, transpose
Bank 1: SIZE         dims [1024, 2047]    upscale, downscale, crop
Bank 2: POSITION     dims [2048, 3071]    translate, gravity, wrap
Bank 3: COLOR        dims [3072, 4095]    recolor, fill, flood_fill
Bank 4: SHAPE        dims [4096, 5119]    hline, vline, outline
Bank 5: STRUCTURE    dims [5120, 6143]    select_largest, split
Bank 6: COMPOSITE    dims [6144, 7167]    hconcat, vconcat
Bank 7: LOGIC        dims [7168, 8191]    and, or, xor
```

When a task's delta encoding is computed (§10), we can measure **per-bank activity**. This bank-level analysis enables powerful routing decisions.

### The Monty Hall Effect

Named after the famous probability puzzle, the Monty Hall effect in OTP means: **each zero-bank observation concentrates probability on remaining families**.

Consider 8 families, each equally likely a priori (12.5% each). If we observe that banks 3, 4, 5, 6, 7 are all zero:

```
Prior probability per family:   1/8 = 12.5%
Observe 5 zero banks:           Eliminate 5 families
Remaining probability:          Concentrated on 3 families
Posterior per remaining:        ~33% each
```

The observation of *nothing* in 5 channels is highly informative—it rules out 5/8 of the search space. This is OTP's "positive information through exclusion."

### Minority Channel SNR

Under **compositional bias** (the typical case for transformations), minority channels—those with low activity—have **higher signal-to-noise ratio** than majority channels:

```
SNR ∝ 1/√(channel_load)

Minority channel (low load)  → HIGH SNR  → Strong signal
Majority channel (high load) → LOW SNR   → Noisy signal
```

This leads to a counterintuitive but powerful principle: **agreement on zero banks is stronger evidence than agreement on active banks**.

### The OTP Routing Algorithm

```
1. Encode task as delta vector (8192 dims)
2. Analyze per-bank activity:
   - Zero banks (nnz = 0): ELIMINATE family
   - Minority banks (load < 1/8): BOOST family
   - Majority banks (load ≥ 1/8): Standard weighting
3. Compute concentration boost: 1 + (eliminated_fraction × 0.3)
4. Score remaining families using hologram similarity + OTP match
5. Apply minority boost (×1.3) to minority-bank families
6. Return ranked families with primitive recommendations
```

### Theory Seeds: Cold Start Priors

For each transformation family, we maintain **theory seeds**—cold-start priors that define expected bank patterns:

```python
GEOMETRIC_SEED = {
    expected_zero_banks: {1, 2, 3, 4, 5, 6, 7},  # Only bank 0 active
    expected_minority_banks: {},                  # No minority banks
    expected_majority_banks: {0},                 # Bank 0 dominant
    primitives: {"rot90": 0.9, "hmirror": 0.9, ...}
}
```

When a task's observed bank pattern matches a seed's expected pattern (especially on zeros), that family scores higher.

### Empirical Results

On 50-task validation runs with OTP routing:

| Metric | Value |
|--------|-------|
| Average families eliminated | 5.1 per task |
| Search space reduction | 58.5% |
| Tasks with minority boost | 38% |
| Solve rate improvement | 8% → 10% |

The 58.5% search space reduction means OTP eliminates more than half of the primitive families *before* any synthesis attempt—a substantial speedup with no accuracy loss.

### Why This Matters

OTP routing represents a fundamental shift in how the system navigates the search space:

1. **Elimination before enumeration**: Families are ruled out mathematically, not through failed attempts
2. **Zeros as signals**: Silence in a bank is treated as strong positive evidence
3. **Minority advantage**: Low-activity banks get *more* weight, not less
4. **Theory-guided cold start**: Even without learned data, seeds provide reasonable routing

This is the closest thing in the system to "reasoning before doing"—using the structure of the encoding space to make intelligent routing decisions without executing a single primitive.

---

## 10. Delta Encoding: Transformations, Not Appearances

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

### The 4×5 Matrix (v12.0: 20 Partitions)

The original 4×4 matrix has been extended to 4×5 with the addition of the **RELATIONAL** lens, which captures graph-theoretic properties of object relationships:

```
           │   COLOR      │   SHAPE      │  TOPOLOGY    │   GESTALT    │ RELATIONAL
───────────┼──────────────┼──────────────┼──────────────┼──────────────┼────────────
PIXEL      │ replace      │ draw         │ filter       │              │ neighbor
(1×1)      │ switch       │              │              │              │ adjacency
───────────┼──────────────┼──────────────┼──────────────┼──────────────┼────────────
LOCAL      │ fill         │ neighbors    │ connect      │ local_sym    │ local_graph
(3×3)      │              │              │ border       │              │ cluster
───────────┼──────────────┼──────────────┼──────────────┼──────────────┼────────────
REGIONAL   │ paint        │ hull         │ objects      │ obj_sym      │ containment
(objects)  │ recolor      │ box          │ partition    │              │ hierarchy
───────────┼──────────────┼──────────────┼──────────────┼──────────────┼────────────
GLOBAL     │ palette      │ upscale      │ compose      │ rotate       │ spectral
(grid)     │ mostcolor    │ crop         │ merge        │ mirror       │ signature
```

The **RELATIONAL** lens uses spectral signatures (Laplacian eigenvalues) to capture how objects relate to each other—containment, adjacency, and topological structure. This is particularly important for tasks where the transformation depends on relationships between objects rather than their individual properties.

### Partition-Indexed Search

Each TaskSignature stores its `partition_id` (0-19). The matcher searches same partition first, then adjacent, then global fallback. This reduces search space dramatically while preserving accuracy.

### Discrimination-Based Routing

For each Scale × Lens partition:
```
discrimination = 1 - similarity(input_encoding, output_encoding)
```

High discrimination = high change at that scale through that lens = primary routing target.

If a task shows high discrimination in REGIONAL × COLOR, the transformation likely involves recoloring objects. If it shows high discrimination in GLOBAL × SHAPE, the transformation likely involves grid-level geometric operations.

### Cross-Scale Traversal Learning

The Cross-Scale Sequence Network learns characteristic traversal patterns. Different problem types have different signatures:

- **Containment problems**: GLOBAL → REGIONAL → LOCAL → REGIONAL
- **Symmetry problems**: GLOBAL → GLOBAL (stay at gestalt level)
- **Detail problems**: LOCAL → LOCAL → LOCAL (stay granular)

This learned traversal guides the search through Scale × Lens space efficiently.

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

## 13. Perceptual Interpretation: Building the PIR

### The Foundation of Understanding

Before attempting any transformation, the system must understand what it's looking at. The **Perceptual Interpretation Record (PIR)** is a complete structural analysis of the grid.

This mirrors how the human visual system works: we don't process raw pixels for reasoning. We build representations—objects, boundaries, symmetries, containment relationships—and then reason over those representations.

### PIR Components

The PIR captures multiple aspects of grid structure:

**Object-Level Analysis**
```
DetectedObject:
    id: unique identifier
    pixels: set of (row, col) positions
    color: dominant color
    bounding_box: (r_min, c_min, r_max, c_max)
    centroid: (row, col) center of mass
    area: pixel count
    perimeter: boundary pixel count
    is_noise: boolean flag for isolated pixels
```

**Containment Relations**
```
ContainmentRelation:
    container: object ID of outer region
    contained: list of object IDs within
    depth: nesting level
```

**Symmetry Detection**
```
symmetry_type: horizontal, vertical, diagonal_main, diagonal_anti, point, none
symmetry_axis: line/point of symmetry
symmetry_confidence: 0.0 - 1.0
```

**Noise Detection**
```
noise_mask: binary mask of noise pixels
noise_ratio: fraction of grid that is noise
```

**Gestalt Features**
```
figure_ground_ratio: foreground vs background
quadrant_distribution: pixel density per quadrant
dominant_axis: horizontal vs vertical emphasis
```

### Perception Primitives

The PIR is built by **Tier 0: Perception Primitives**—read-only primitives that analyze but don't transform:

| Primitive | Output |
|-----------|--------|
| `DETECT_OBJECTS` | List of DetectedObject |
| `DETECT_CONTAINMENT` | List of ContainmentRelation |
| `DETECT_SYMMETRY` | Symmetry type, axis, confidence |
| `DETECT_NOISE` | Noise mask and ratio |
| `DETECT_PERIODICITY` | Tile pattern and period |
| `DETECT_CORRESPONDENCE` | Object matching across grids |

These perception primitives run first, before any transformation is attempted. Their output—the PIR—guides all subsequent processing.

### Why PIR Matters

The PIR enables:

1. **Story Matching**: The Story Network matches PIR features to narrative templates
2. **Agency Routing**: Different agencies activate based on PIR contents
3. **Censor Contextualization**: Censors are keyed by perceptual features
4. **Physics Validation**: Core physics constraints operate over objects, not pixels

Without the PIR, the system would be operating on raw pixels—exactly the mistake that neural approaches make.

---

## 14. The Tiered Primitive System

### Beyond Flat Primitives

The original system had a flat vocabulary of primitives—atomic transformations like HMIRROR, UPSCALE, FILL. This works but misses important structure.

Real problem-solving operates at multiple levels of abstraction. "Fill the interior" is not the same cognitive operation as "identify pixels, check if enclosed, apply fill operation." The former is a compound operation with semantic meaning; the latter is its mechanical expansion.

### The Four Tiers

**Tier 0: Perception (Read-Only Analysis)**
```
DETECT_OBJECTS, DETECT_CONTAINMENT, DETECT_SYMMETRY, DETECT_NOISE, 
DETECT_PERIODICITY, DETECT_CORRESPONDENCE
```
These produce the PIR. They analyze but don't transform. They always run first.

**Tier 1: Atomic (Single Discrete Transformations)**
```
HMIRROR, VMIRROR, ROT90, UPSCALE, FILL, RECOLOR, TRANSLATE, ...
```
These are the existing DSL primitives—single, well-defined operations. There are 283 built-in atomic primitives.

**Tier 2: Compound (Frequently-Occurring Sequences)**
```
FILL_INTERIOR → [DETECT_CONTAINMENT, IDENTIFY_INNER, FILL]
COMPLETE_SYMMETRY → [DETECT_SYMMETRY, IDENTIFY_MISSING, MIRROR, OVERLAY]
DENOISE → [DETECT_NOISE, DELETE_NOISE, FILL_BACKGROUND]
```
These are named sequences that occur frequently enough to deserve their own identity. Each expands to an atomic sequence but carries semantic meaning as a unit. Compound primitives are registered as **macros** in the primitive executor.

**Tier 3: Narrative (Story-Level Patterns)**
```
"The objects inside get filled with the color of the boundary"
"The pattern completes its symmetry"
"The noise is removed to reveal the underlying structure"
```
These are story templates—abstract patterns that map to multiple possible compound implementations.

### Tier Expansion

Higher-tier primitives can be expanded to atomic sequences:

```python
def expand_to_atomic(primitive_name, pir):
    tier = registry.get_tier(primitive_name)
    
    if tier == ATOMIC:
        return [primitive_name]
    
    if tier == COMPOUND:
        expansion = registry.get_expansion(primitive_name)
        return flatten([expand_to_atomic(p, pir) for p in expansion])
    
    if tier == NARRATIVE:
        # Bind story to concrete primitives based on PIR
        story = registry.get_story(primitive_name)
        bindings = create_bindings(story, pir)
        return expand_with_bindings(story.plot, bindings)
```

### Why Tiers Matter

The tiered system enables:

1. **Semantic Compression**: "FILL_INTERIOR" is easier to reason about than its 3-step expansion
2. **Learning at Multiple Levels**: The system can learn that "containment problems often involve FILL_INTERIOR" without knowing the atomic details
3. **Story Integration**: Narrative templates reference compound operations, not atomic ones
4. **Hierarchical Promotion**: Frequently successful atomic sequences get promoted to Tier 2

---

## 15. The Primitive Executor

### The Execution Engine

The Primitive Executor is the component that actually runs primitive operations on grids. It serves as the bridge between the high-level decomposition (a sequence of primitive names) and the low-level grid transformations.

### Grid Priority Primitives

A critical architectural decision: certain primitives have **grid-priority** implementations that override the default DSL versions. These are primitives where direct grid manipulation is more reliable than the DSL interpretation:

```
Grid Priority Primitives (38 total):

Color Operations:
  REPLACE_COLOR, SWITCH_COLOR, MAP_COLOR, MOST_COMMON_COLOR, RECOLOR_BY_SIZE

Scaling Operations:
  UPSCALE, UPSCALE_BY_FACTOR, DOWNSCALE, CROP, TILE, REPEAT

Structure Operations:
  FILL, FILL_RECTANGLE, FILL_INTERIOR, FILL_HOLES, FILL_BOUNDARY

Movement Operations:
  TRANSLATE, MOVE_OBJECT, SHIFT, GRAVITY

Rotation Operations:
  ROT90, ROT180, ROT270, ROTATE_CW, ROTATE_CCW

Creation Operations:
  CREATE_GRID, COPY_REGION, EXTRACT_OBJECT, MASK

Extension Operations:
  EXTEND, EXTEND_PATTERN, CONTINUE_SEQUENCE

Conditional Operations:
  IF_COLOR, IF_SIZE, IF_POSITION, FILTER_BY
```

When the executor encounters one of these primitives, it uses the grid-priority implementation directly rather than routing through the DSL layer. This ensures consistent, predictable behavior for the most common operations.

### The Macro System

The executor includes a **macro system** for registering compound primitives as named sequences:

```python
class PrimitiveExecutor:
    def __init__(self):
        self.macros: Dict[str, List[str]] = {}  # Registry for sequential macros
    
    def register_macro(self, name: str, program: List[str]):
        """Register a sequential macro."""
        self.macros[name] = program
    
    def execute(self, primitive: str, grid: np.ndarray, **kwargs) -> np.ndarray:
        # Check if this is a registered macro
        if primitive in self.macros:
            result = grid
            for step in self.macros[primitive]:
                result = self.execute(step, result, **kwargs)
            return result
        
        # Check grid-priority list
        if primitive in GRID_PRIORITY_PRIMITIVES:
            return self._execute_grid_priority(primitive, grid, **kwargs)
        
        # Fall back to DSL
        return self._execute_dsl(primitive, grid, **kwargs)
```

Macros enable Tier 2 compound primitives to be registered and executed seamlessly. When the system discovers a frequently-successful sequence like `[HMIRROR, ROT90]`, it can be promoted to a macro named `HMIRROR_ROT90` and executed as a single unit.

### Simple Execute Interface

The executor provides a `simple_execute()` method for direct primitive invocation:

```python
def simple_execute(self, primitive: str, grid, **kwargs) -> np.ndarray:
    """
    Direct primitive invocation with automatic type handling.
    
    - Handles numpy/tuple grid conversion automatically
    - Supports argument alias mapping (old_color ↔ from_color)
    - Returns numpy array
    """
    # Convert input to numpy if needed
    if isinstance(grid, tuple):
        grid = np.array(grid)
    
    # Map argument aliases
    kwargs = self._map_argument_aliases(primitive, kwargs)
    
    # Execute
    result = self.execute(primitive, grid, **kwargs)
    
    return np.array(result)
```

This interface simplifies testing and debugging by handling common type conversions and argument variations automatically.

### Why Executor Design Matters

The executor design enables:

1. **Reliability**: Grid-priority primitives ensure consistent behavior for critical operations
2. **Extensibility**: New macros can be registered without modifying core code
3. **Debugging**: Clear separation between execution paths aids troubleshooting
4. **Performance**: Direct grid operations avoid DSL interpretation overhead for common cases

---

## 16. The RED ALERT System: Early-Exit Pattern Matching

### The Problem with Exhaustive Search

The naive approach to program synthesis is exhaustive enumeration: try every possible primitive with every possible parameter combination until something works. This is computationally intractable—even with aggressive pruning, the search space explodes.

The insight: **most ARC tasks exhibit strong perceptual signals** that indicate the transformation type. A task with intersection patterns almost certainly needs `mark_intersections`. A task with objects sliding to boundaries almost certainly needs `slide_to_boundary`. Why search exhaustively when you can detect the pattern and jump directly to the right primitive?

### The RED ALERT Architecture

The RED ALERT system implements **early-exit pattern matching**. When a high-confidence pattern is detected across all training pairs, the system:

1. Triggers a RED ALERT with the pattern type
2. Locks to a specific set of candidate primitives
3. Tries only those primitives with likely parameter values
4. Exits immediately upon success

```
┌─────────────────────────────────────────────────────────────────┐
│                    RED ALERT FLOW                               │
├─────────────────────────────────────────────────────────────────┤
│  Training Pairs → Pattern Detection → Confidence Check          │
│                          │                                      │
│                          ▼                                      │
│                   confidence > 0.7?                             │
│                    YES ↓      NO → Normal synthesis             │
│                          │                                      │
│              ┌───────────▼───────────┐                          │
│              │ RED ALERT TRIGGERED   │                          │
│              │ Pattern: CELLULAR     │                          │
│              │ Primitives: [A, B, C] │                          │
│              └───────────┬───────────┘                          │
│                          │                                      │
│              Try A with params → Success? → EXIT                │
│              Try B with params → Success? → EXIT                │
│              Try C with params → Success? → EXIT                │
│                          │                                      │
│              All failed → Fall back to normal synthesis         │
└─────────────────────────────────────────────────────────────────┘
```

### Current RED ALERT Handlers

| Pattern Type | Detection Signal | Primitives Tried | Success Rate |
|--------------|------------------|------------------|--------------|
| **COMPOSITE** | Intersection detection | `mark_intersections` | High |
| **RIGID TOPOLOGY** | Object count preserved + adjacency stable | 14 rigid-body primitives | Medium |
| **PROPAGATION cellular** | Neighbor-dependent state changes | `cellular_automaton_step`, `propagate_to_neighbors` | Low (impl issues) |
| **COLOR MAPPING** | Consistent color swaps across pairs | `conditional_recolor`, `color_swap` | Medium |
| **SLIDE TO BOUNDARY** | Objects move toward boundary color | `slide_to_boundary`, `gravity_drop` | Low (validation bugs) |
| **NOISE REMOVAL** | PIR detects consistent noise removal | `remove_noise` | Medium |
| **FILL INTERIOR** | PIR detects containment creation | `fill_interior` | Medium |
| **PERIODIC RECOLOR** | Regular period in color changes | `recolor_periodic` | Medium |

### Confidence Calculation

Each pattern detector computes confidence based on cross-pair agreement:

```python
def compute_pattern_confidence(training_pairs, pattern_type):
    matches = 0
    for inp, out in training_pairs:
        if pattern_type.detect(inp, out):
            matches += 1

    base_confidence = matches / len(training_pairs)

    # Pre-validation adjustment: boost if structure matches tightly
    if structure_match(inp, out, pattern_type):
        base_confidence = min(1.0, base_confidence * 1.2)

    return base_confidence
```

A RED ALERT fires only when confidence exceeds threshold (typically 0.7). This prevents false positives from triggering expensive primitive generation.

### The Log Pattern

RED ALERT events are logged for debugging:

```
# Successful early exit
RED ALERT SUCCESS: [('mark_intersections', {'marking_color': 6})]

# Pattern detected but no primitive solved it
RED ALERT: PROPAGATION cellular (conf=0.85) - trying 4 primitives
  [NAIVE] No solution found (12 candidates in 8.2s)
  ✗ TIMEOUT after 10s

# Generated primitive failed validation
SLIDE TO BOUNDARY RED ALERT: marker=3, boundary=8, dir=left, conf=0.95
Generated primitive failed validation: gen_slide_3_to_8_left
```

### Why RED ALERT Matters

1. **Dramatic speedup**: Tasks that would take 30 seconds of exhaustive search solve in milliseconds
2. **Focused generation**: Only relevant parameter combinations are tried
3. **Diagnostic value**: "RED ALERT but no solution" tells us exactly what's missing
4. **Learning signal**: Failed RED ALERTs identify vocabulary gaps for compound primitive extraction

---

## 17. The Society of Mind: Agency Architecture

### Beyond Flat Voting

The original system used a flat multi-agent voting scheme—multiple agents vote on primitives, votes are aggregated, highest-scored primitive is tried. This works but misses the structure of expert deliberation.

Real problem-solving involves multiple specialized subsystems that communicate, disagree, and negotiate. A visual system that detects symmetry should communicate that detection to the transformation system. A meta-system should be able to override local decisions based on global coherence.

### The Four Agencies

The system organizes agents into four **agencies**—hierarchical groupings of related expertise:

**1. Perceptual Agency**
```
Agents: Segmentation, Containment, Symmetry, Noise
Role: Interpret the grid, broadcast structural findings
Output: PIR-based recommendations and cross-agency messages
```

**2. Transformation Agency**
```
Sub-agencies: Geometric, Color, Scaling, Composition
Role: Propose transformations based on detected structure
Output: Primitive recommendations with confidence scores
```

**3. Repair Agency**
```
Agents: Fix, ColorMutation, Adjustment
Role: Handle near-miss repairs when main transformation fails
Output: Spoke-level modifications
```

**4. Meta Agency**
```
Networks: Story Network, Censor Network, Compass
Role: Coordinate across agencies, apply narrative guidance, enforce suppressions
Output: Final recommendation ordering and constraints
```

### Cross-Agency Communication

Agencies communicate via structured messages:

```python
AgencyMessage:
    sender: AgencyType
    message_type: "interpretation" | "request" | "constraint"
    content: Dict[str, Any]
    priority: float
```

Example flow:
1. Perceptual Agency detects containment, broadcasts message
2. Transformation Agency receives message, boosts FILL_INTERIOR
3. Meta Agency applies story guidance, checks censors
4. Final aggregation produces ranked recommendations

### The Society of Mind Coordinator

The `SocietyOfMind` class orchestrates the full deliberation:

```python
class SocietyOfMind:
    def __init__(self):
        self.perceptual_agency = PerceptualAgency()
        self.transformation_agency = TransformationAgency()
        self.repair_agency = RepairAgency()
        self.meta_agency = MetaAgency()
    
    def set_networks(self, color_network, pixel_lifter, story_network, 
                     censor_network, compass):
        """Bind external networks for coordination."""
        self.color_network = color_network
        self.pixel_lifter = pixel_lifter
        self.meta_agency.set_networks(story_network, censor_network, compass)
    
    def deliberate(self, context):
        # Phase 1: Perceptual interpretation
        perceptual_decision = self.perceptual_agency.deliberate(context)
        
        # Broadcast perceptual findings
        for msg in perceptual_decision.messages:
            for agency in self.all_agencies:
                agency.receive_message(msg)
        
        # Phase 2: Transformation proposals
        transform_decision = self.transformation_agency.deliberate(context)
        
        # Phase 3: Meta coordination
        meta_decision = self.meta_agency.deliberate(context)
        
        # Phase 4: Aggregate with weights
        weights = {PERCEPTUAL: 0.3, TRANSFORMATION: 0.4, META: 0.3}
        final_scores = self._aggregate(decisions, weights)
        
        # Apply constraints (meta agency can veto)
        for constraint in self.meta_agency.get_constraints():
            if constraint in final_scores:
                final_scores[constraint] *= 0.1  # Heavy penalty
        
        return sorted(final_scores.items(), key=lambda x: -x[1])
```

### Integration with Inference

The Society of Mind is integrated directly into the inference pipeline. In `brute_force.py`, the solver maintains a reference to the Society and uses its shared networks:

```python
class BruteForceSolver:
    def __init__(self, society: SocietyOfMind = None, ...):
        self.society = society
        
        # Share networks from society
        if society:
            self.color_network = society.color_network
            self.pixel_lifter = society.pixel_lifter
```

This ensures that all components of the system work with consistent, shared state.

### Why Agencies Matter

The agency architecture enables:

1. **Structured Communication**: Agencies share interpretations, not just votes
2. **Hierarchical Override**: Meta Agency can constrain lower agencies
3. **Specialization**: Each agency develops expertise in its domain
4. **Debugging**: We can trace which agency contributed what

---

## 17. Negative Learning: The Censor Network

### The Missing Half of Intelligence

Most learning systems learn what TO do. They rarely learn what NOT to do.

But negative knowledge is crucial. An expert doesn't just know the right answer—they've internalized thousands of wrong approaches and learned to avoid them instantly. The master chess player doesn't consider most moves because they've learned those moves are bad.

Minsky called these **censors**—agents that suppress actions rather than propose them. A censor says "don't even try that."

### The Censor Network

The Censor Network learns suppressions from failures. It implements three types of censors:

**1. Perceptual Censors**
```
"If the PIR shows no containment, don't try FILL_INTERIOR"
Key: (perceptual_signature, primitive) → suppression_weight
```

**2. Sequential Censors**
```
"After UPSCALE, don't immediately try DOWNSCALE"
Key: (last_primitive, candidate_primitive) → suppression_weight
```

**3. Outcome Censors**
```
"For symmetry-type problems, PARTITION rarely works"
Key: (archetype, primitive) → suppression_weight
```

### Learning from Failure

When a primitive fails, the Censor Network strengthens relevant censors:

```python
def learn_from_failure(primitive, pir, last_primitive, archetype):
    increment = 0.1
    
    # Perceptual censor
    if pir:
        key = (pir_to_signature(pir), primitive)
        strengthen_censor(perceptual_censors, key, increment)
    
    # Sequential censor
    if last_primitive:
        key = (last_primitive, primitive)
        strengthen_censor(sequential_censors, key, increment)
    
    # Outcome censor
    if archetype:
        key = (archetype, primitive)
        strengthen_censor(outcome_censors, key, increment)
```

### Censor Activation

Censors only activate after multiple failures (default: 3). This prevents over-fitting to single bad experiences.

```python
ACTIVATION_THRESHOLD = 3  # Failures before censor activates
MAX_STRENGTH = 0.95       # Maximum suppression (never 100%)
```

The `MAX_STRENGTH = 0.95` is crucial: censors suppress but never completely prohibit. A 5% chance remains. This prevents the system from being trapped by early bad experiences.

### Self-Correction

When a suppressed primitive succeeds, the censor weakens:

```python
def learn_from_success(primitive, ...):
    decay_factor = 0.9  # Reduce strength by 10%
    
    for censor_store in [perceptual, sequential, outcome]:
        if key in censor_store:
            censor_store[key].strength *= decay_factor
```

This enables recovery: what we thought wouldn't work might work in different contexts.

### Generalization

When the same primitive fails across many different contexts, the system generalizes:

```python
def maybe_generalize(primitive, pir):
    failure_count = count_failures_across_contexts(primitive)
    
    if failure_count >= GENERALIZATION_THRESHOLD:
        abstract_key = get_abstract_key(pir, primitive)
        create_abstract_censor(abstract_key, primitive)
```

Abstract censors apply across specific contexts: "fill operations rarely work without containment" rather than "FILL_INTERIOR doesn't work with this specific PIR."

### Why Negative Learning Matters

The Censor Network enables:

1. **Efficient Search**: Bad paths are pruned before exploration
2. **Context-Sensitive Suppression**: The same primitive can be suppressed in some contexts and allowed in others
3. **Self-Correction**: Suppressions decay on success
4. **Generalization**: Patterns emerge from specific failures

---

## 18. Narrative Intelligence: The Story Network

### Winston's Insight

Patrick Winston argued that intelligence requires narrative coherence. We don't solve problems as a bag of independent operations—we construct stories that explain why one thing leads to another.

"The container is filled" is not just a sequence of primitives. It's a story with a beginning (detect containment), middle (identify inner region), and end (fill it). The story has internal logic that constrains what makes sense.

### Story Templates

The Story Network stores **story templates**—abstract narratives that map to transformation sequences:

```python
StoryTemplate:
    name: "containment_fill"
    description: "Fill interior of contained regions"
    
    trigger_features:  # When does this story apply?
        has_containment: True
        containment_depth: ">0"
    
    plot:  # What happens in the story?
        [PERCEIVE: DETECT_CONTAINMENT,
         IDENTIFY: inner_region,
         TRANSFORM: FILL_INTERIOR,
         VERIFY: containment_preserved]
    
    variations:  # Alternative implementations
        ["fill_dominant_color", "fill_new_color", "fill_boundary_color"]
    
    anti_patterns:  # What to avoid (feed to Censor Network)
        ["FILL_EXTERIOR", "DELETE_BOUNDARY"]
```

### Built-In Stories

The system starts with several built-in story templates:

| Story | Trigger | Plot |
|-------|---------|------|
| containment_fill | has_containment | Detect containment → Fill interior |
| symmetry_completion | partial_symmetry | Detect symmetry → Mirror to complete |
| noise_removal | high_noise_ratio | Detect noise → Remove noise |
| pattern_propagation | has_periodicity | Detect tile → Propagate across grid |
| object_transform | multiple_objects | Detect objects → Transform each |
| boundary_trace | has_objects | Detect boundaries → Modify boundary |

### Story Matching

Given a PIR, the Story Network finds matching stories:

```python
def query(pir, delta):
    candidates = []
    
    for story in all_stories:
        # Check trigger match
        trigger_score = evaluate_trigger(story, pir)
        if trigger_score < 0.3:
            continue
        
        # Check delta alignment
        delta_score = cosine_similarity(delta, story.trigger_vector)
        
        # Combine scores, boost by historical success
        confidence = (trigger_score * 0.6 + delta_score * 0.4) 
                    * (0.5 + 0.5 * story.success_rate)
        
        candidates.append(StoryInstance(story, bindings, confidence))
    
    return top_k(candidates, k=3)
```

### Story Guidance

When a strong story match is found, it provides:

1. **Decomposition Hints**: The plot suggests which primitives to try
2. **Constraints**: Anti-patterns feed into the Censor Network
3. **Variations**: Alternative implementations to try if first fails
4. **Verification**: Expected invariants to check

### Learning New Stories

Stories are learned from successful decompositions:

```python
def learn_from_success(decomposition, pir):
    # Check if this matches an existing story
    matches = find_matching_stories(decomposition, pir)
    
    if matches:
        # Update story statistics
        for story in matches:
            story.success_count += 1
    else:
        # Consider creating new story
        if decomposition_is_novel_and_reusable(decomposition):
            new_story = create_story_from_decomposition(decomposition, pir)
            register_story(new_story)
```

### Why Narrative Matters

The Story Network enables:

1. **Top-Down Guidance**: Stories constrain search before bottom-up exploration
2. **Semantic Chunking**: "Fill the interior" is a meaningful unit, not just [DETECT, IDENTIFY, FILL]
3. **Anti-Pattern Learning**: Stories encode what NOT to do alongside what to do
4. **Transfer**: Stories abstract over specific tasks to enable generalization

---

## 19. Core Physics: Soft Constraints on Valid Transformations

### The Physics of ARC

Chollet explicitly designed ARC to test "core knowledge"—the intuitive physics that humans acquire before formal education. This includes:

- Objects tend to stay together (cohesion)
- Objects don't appear or disappear arbitrarily (persistence)
- Objects interact through contact (contact mechanics)
- Regions can contain other regions (containment)
- Objects can hide other objects (occlusion)

These are not absolute laws—some ARC tasks intentionally violate them. But they are strong priors that should influence decomposition scoring.

### The Physics Validator

The Physics Validator checks decompositions against soft physical constraints:

```python
PhysicsConstraint:
    OBJECT_COHESION       # Connected pixels stay connected
    OBJECT_PERSISTENCE    # Objects don't appear/disappear
    CONTACT_MECHANICS     # Movement implies adjacency
    CONTAINMENT_PRESERVATION  # Nesting relationships preserved
    OCCLUSION_ORDERING    # Occluded objects stay occluded
```

### Constraint Checking

Each constraint has a violation detector:

```python
def check_cohesion(before, after):
    """Check if connected objects were split."""
    before_count = count_connected_components(before)
    after_count = count_connected_components(after)
    
    if after_count > before_count + 1:
        return ConstraintViolation(
            constraint=OBJECT_COHESION,
            severity=(after_count - before_count) * 0.3,
            description=f"Objects split: {before_count} -> {after_count}"
        )
    return None

def check_persistence(before, after):
    """Check if objects appeared or disappeared."""
    before_colors = set(before.flatten()) - {0}
    after_colors = set(after.flatten()) - {0}
    
    new_colors = after_colors - before_colors
    lost_colors = before_colors - after_colors
    
    if new_colors or lost_colors:
        return ConstraintViolation(
            constraint=OBJECT_PERSISTENCE,
            severity=len(new_colors | lost_colors) * 0.2,
            description=f"Colors changed: new={new_colors}, lost={lost_colors}"
        )
    return None
```

### Soft Constraints

Critically, these are **soft** constraints—violations reduce score but don't prohibit:

```python
def compute_physics_score(violations):
    if not violations:
        return 1.0  # Perfect physics
    
    total_penalty = 0.0
    for v in violations:
        cost = COSTS[v.constraint]  # e.g., 0.8 for COHESION
        total_penalty += cost * v.severity
    
    return max(0.0, 1.0 - total_penalty)
```

Some tasks intentionally violate physics (splitting objects, teleporting pixels). Soft constraints allow these while penalizing physically implausible decompositions.

### Learning Physics Profiles

The system learns which primitives tend to violate which physics:

```python
primitive_physics_profile = {
    'SPLIT': {COHESION: 0.8, PERSISTENCE: 0.1, ...},
    'FILL': {COHESION: 0.1, PERSISTENCE: 0.3, ...},
    'TRANSLATE': {COHESION: 0.0, CONTACT: 0.5, ...}
}
```

This enables physics-aware primitive ranking before execution.

### Why Physics Matters

The Physics Validator enables:

1. **Plausibility Scoring**: Physically plausible decompositions rank higher
2. **Search Pruning**: Highly implausible paths can be de-prioritized
3. **Diagnostic Information**: Violations explain why a decomposition "feels wrong"
4. **Learned Profiles**: Primitive-physics associations improve over time

---

## 20. The Tiered Network Architecture

### Beyond Flat Networks

The original system had five learning networks operating at the same level. The upgraded system organizes networks into **tiers** based on their computational profile and role:

### The Four Network Tiers

**Tier A: Reactive Networks (O(1) Response)**
```
Censor Network: Suppression lookup by context
Fix Registry: Error → Fix mapping
```
These respond instantly to queries. No deliberation, no search—just lookup.

**Tier B: Sequential Networks (Within-Decomposition Patterns)**
```
Sequence Network: P(next_primitive | current_primitive, context)
Cross-Scale Network: P(next_scale | current_scale, primitive)
```
These learn temporal patterns within a single decomposition.

**Tier C: Structural Networks (Cross-Decomposition Memory)**
```
K-Lines: Primitive co-occurrence clusters
Hub Registry: Complete decomposition storage
Spoke Registry: Adaptation patterns
Primitive Stats Registry: Scale×Lens success/failure tracking
```
These maintain memory across decompositions and tasks. The Primitive Stats Registry tracks which primitives succeed in which Scale×Lens partitions.

**Tier D: Orchestration Networks (Meta-Coordination)**
```
Story Network: Narrative template matching
Agency Weights: Expert voting calibration
Compass: Trajectory-based routing
```
These coordinate other components and provide high-level guidance.

### Tier Interaction

Higher tiers coordinate lower tiers:

```
Tier D (Story Network)
    ↓ provides narrative guidance
Tier C (K-Lines, Hubs, Primitive Stats)
    ↓ provides structural templates
Tier B (Sequence, Cross-Scale)
    ↓ provides transition probabilities
Tier A (Censors, Fixes)
    → provides instant responses
```

### Network Orchestrator

The `NetworkOrchestrator` coordinates queries across tiers:

```python
class NetworkOrchestrator:
    def query_all(self, context):
        # Tier A: Instant responses
        suppressions = censor_network.query(context)
        fixes = fix_registry.query(context)
        
        # Tier B: Sequential predictions
        next_prims = sequence_network.query(context)
        next_scales = cross_scale_network.query(context)
        
        # Tier C: Structural retrieval
        klines = kline_store.query(context)
        hubs = hub_registry.query(context)
        partition_stats = primitive_stats.query(context)
        
        # Tier D: High-level guidance
        stories = story_network.query(context)
        routing = compass.query(context)
        
        return aggregate(all_results)
    
    def learn_all(self, experience, success):
        # Propagate learning to all relevant networks
        for network in all_networks:
            network.learn(experience, success)
```

### The Complete Network Inventory

| Network | Tier | Query | Learn |
|---------|------|-------|-------|
| Censor Network | A | Suppression weights | From failures |
| Fix Registry | A | Error → Fix | From repairs |
| Sequence Network | B | Next primitive | From successes |
| Cross-Scale Network | B | Next scale/lens | From traversals |
| K-Lines | C | Co-occurrence | From decompositions |
| Hub Registry | C | Complete solutions | From successes |
| Spoke Registry | C | Adaptations | From variations |
| Primitive Stats | C | Partition statistics | From all executions |
| Story Network | D | Narratives | From patterns |
| Agency Weights | D | Expert calibration | From accuracy |
| Compass | D | Routing decisions | From trajectories |

---

## 21. The Discovery Pipeline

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

### Story-Guided Search

Before the pipeline runs, the Story Network provides top-down guidance:

```python
def solve(task):
    # Build perceptual interpretation
    pir = build_pir(task.test_input)
    
    # Query story network
    stories = story_network.query({'pir': pir, 'delta': delta})
    
    # If strong story match, try story-guided search first
    if stories and stories[0].confidence > 0.7:
        result = solve_with_story(task, stories[0], pir)
        if result.success:
            learn_all_networks(task, result, pir, stories[0])
            return result
    
    # Fall back to standard pipeline
    return standard_pipeline(task, pir)
```

### Agency Deliberation

Candidate primitives come from agency deliberation, not flat voting:

```python
def get_candidates(context):
    # Society of Mind deliberation
    candidates = society.deliberate(context)
    
    # Apply censor suppressions
    suppressions = censor_network.query(context)
    for primitive, score in candidates:
        candidates[primitive] = score * (1 - suppressions.get(primitive, 0))
    
    # Filter heavily suppressed
    candidates = [(p, s) for p, s in candidates if s > 0.01]
    
    return sorted(candidates, key=lambda x: -x[1])
```

### Predictive Fixes and Scoped Learning

The inference pipeline includes two specialized learning components:

**Fix Registry**: Stores error → fix mappings learned from successful repairs. When a particular error pattern is encountered, the registry can predict which fix is likely to work.

**Selector Learner**: Learns scoped fixes that apply to specific contexts. Unlike global fixes, scoped fixes are conditioned on PIR features, enabling context-sensitive repair strategies.

```python
class BruteForceSolver:
    def __init__(self, society=None, ...):
        self.society = society
        self.fix_registry = FixRegistry()      # Predictive fixes
        self.selector_learner = SelectorLearner()  # Scoped fixes
```

### Physics Validation

Results are validated against physics constraints:

```python
def validate_result(result, task):
    if result.success:
        physics_score, violations = physics_validator.validate_decomposition(
            task.test_input, result.program, executor
        )
        result.physics_score = physics_score
        result.physics_violations = violations
        
        # Log violations for diagnostics
        if violations:
            log_physics_violations(task, result, violations)
```

---

## 23. The Iterative Learning Loop

### The Core Learning Mechanism

The system improves through a disciplined cycle that treats **failures as curriculum**:

```
┌─────────────────────────────────────────────────────────────────────────┐
│                        ITERATIVE LEARNING LOOP                          │
├─────────────────────────────────────────────────────────────────────────┤
│   ┌─────────────┐    ┌──────────────┐    ┌─────────────────────────┐   │
│   │ 50 New Tasks│───►│ Run Discovery│───►│ Analyze Failures        │   │
│   │ (Exclusion) │    │ (Naive Mode) │    │ → Compound Primitives   │   │
│   └─────────────┘    └──────────────┘    └───────────┬─────────────┘   │
│         ▲                                            │                 │
│         │            ┌──────────────────────────────┘                 │
│   ┌─────┴──────┐    ▼                                                 │
│   │ Update     │◄───┤ Implement & Register New Primitives             │
│   │ Exclusions │    └─────────────────────────────────────────────────┘
│   └────────────┘                                                        │
└─────────────────────────────────────────────────────────────────────────┘
```

### Each Iteration: 50 New Tasks

The key insight is using **fresh tasks each cycle**. The exclusion file (`data/used_tasks.txt`) tracks previously-seen task IDs. Each iteration:

1. **Selects 50 random tasks** not in the exclusion list
2. **Runs discovery** with timeout per task (typically 10 seconds)
3. **Captures logs** for failure analysis
4. **Updates exclusions** with solved task IDs

This prevents overfitting to a fixed test set. The system must generalize to truly novel tasks.

### Why 50 Tasks?

The batch size balances several concerns:

- **Statistical significance**: 50 tasks provide meaningful solve rate estimates
- **Failure diversity**: Enough failures to identify patterns
- **Human analysis**: Small enough for detailed failure review
- **Iteration speed**: Completes in 5-10 minutes

### The Command

```bash
PYTHONPATH=/Users/rohanvinaik/ARC python3 run_discovery.py \
    --max-tasks 50 \
    --timeout 10 \
    --max-length 15 \
    --shuffle \
    --seed $(date +%s) \
    --exclude-file /Users/rohanvinaik/ARC/data/used_tasks.txt \
    2>&1 | tee /tmp/iteration_$(date +%Y%m%d_%H%M%S).log
```

### The Insight: Failures Are Not Bugs

Traditional ML treats failures as noise to be minimized. This system treats failures as **the primary learning signal**. Each failure tells us:

- What pattern the system detected (or failed to detect)
- What primitive was tried (or was missing)
- Where the gap in vocabulary lies

Failures are the curriculum. They define what concepts are missing.

---

## 24. Failure Categories: The Curriculum

### The Four Failure Types

Comprehensive analysis of 89 ARC-2 tasks revealed four distinct failure modes, each requiring different interventions:

| Category | Count | Signal | Root Cause | Action |
|----------|-------|--------|------------|--------|
| **Validation Failure** | 11 | "Generated primitive failed validation" | Generator bugs | Fix the generator code |
| **Pattern Detected, No Solution** | 32 | RED ALERT + timeout | Missing primitive | Implement new primitive |
| **Silent Failure** | 46 | No RED ALERT + timeout | Missing detector | Add pattern detector to PIR |
| **False Positive** | — | Wrong primitive triggered | Detection too loose | Tighten threshold |

### Validation Failures (11 Tasks)

The pattern detector fires, the primitive generator creates code, but the code fails validation. This means **we know what to do, but our implementation is broken**.

Example bugs discovered:

**Bug 1: Multi-Marker Collision**
```python
# BROKEN: Uses original grid for collision detection
if grid[next_r][next_c] == boundary_color:
    break  # Doesn't see markers that already moved!

# FIXED: Use result grid for collision
if result[next_r][next_c] != background:
    break  # Sees previously-placed markers
```

**Bug 2: Tuple/NumPy Type Mismatch**
```python
# BROKEN: Validation passes tuple, generator expects numpy
result = grid.copy()  # Tuples don't have .copy()!

# FIXED: Convert to numpy before validation
arr_inp = np.array(inp)
result = func(arr_inp)
```

Fixing validation bugs immediately unblocks multiple tasks.

### Pattern Detected, No Solution (32 Tasks)

A RED ALERT fires with good confidence, but no primitive solves the task. This means **we detected the pattern but lack the primitive to handle it**.

These failures directly indicate vocabulary gaps:

| Pattern Detected | Tasks | Missing Primitive |
|------------------|-------|-------------------|
| PROPAGATION cellular | 9 | `cellular_automaton_step` |
| COLOR MAPPING | 13 | `conditional_recolor` |
| SLIDE TO BOUNDARY | 8 | `slide_to_boundary` (with multi-marker support) |
| RIGID TOPOLOGY | 19 | Various rigid-body operations |

Each pattern-detected-but-unsolved failure becomes a specification for a new compound primitive.

### Silent Failures (46 Tasks — The Biggest Category!)

No RED ALERT fires. The system has no idea what's happening. **We don't even know what we don't know.**

Routing analysis of silent failures:

| Routing | Count | % of Failures |
|---------|-------|---------------|
| regional/color | 18 | 39% |
| regional/relational | 15 | 33% |
| pixel/color | 8 | 17% |
| Others | 5 | 11% |

**72% of silent failures are regional/* tasks.** The encoding system handles pixel-level and global-level well but struggles with object-level (regional) reasoning. This is exactly where ARC is hard.

Silent failures require adding new pattern detectors to the PIR.

### The Failure Priority Protocol

Fix failures in this order:

1. **Validation bugs** → Immediate unblocking, highest ROI
2. **Pattern detected, no solution** → Implement missing primitives
3. **Silent failures** → Add pattern detectors (hardest, requires deep analysis)
4. **False positives** → Tighten thresholds (only if causing real problems)

---

## 25. Ontology Expansion: Learning New Primitives

This section documents the mechanism by which the system expands its own vocabulary—the core of the AGI claim.

### The Process

When the discovery pipeline fails and no existing primitive combination solves a task, the system can discover and add new primitives:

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

**5. Tier Classification**

The new primitive is classified into the appropriate tier:
- If atomic, Tier 1
- If a sequence of existing atomics, Tier 2 (registered as a macro)
- If a story-level pattern, Tier 3

**6. Integration**

The primitive is added to all relevant structures: the vocabulary, the Scale×Lens matrix, the sequence network priors, the K-lines, and the executor's macro registry if applicable. It becomes a first-class citizen of the system's ontology.

### Example: FILL_ENCLOSED

The system discovered `FILL_ENCLOSED` through this process:

- **Failure**: Tasks requiring enclosed-region filling were unsolvable. No existing primitive combination could express "find regions surrounded by a boundary color and fill them."
- **Error Signature**: Output regions should contain filled areas where input regions were empty but bounded.
- **Candidate**: `FILL_ENCLOSED(grid, boundary_color, fill_color)` proposed by exploration.
- **Verification**: Solves the motivating task. Doesn't break any existing solutions. HDC vector is quasi-orthogonal to existing primitives.
- **Tier**: Classified as Tier 2 (Compound) because it expands to [DETECT_CONTAINMENT, IDENTIFY_INNER, FILL]. Registered as a macro in the executor.
- **Integration**: Added to vocabulary at REGIONAL scale in TOPOLOGY lens. Story "containment_fill" updated to reference it.

Before discovery: Tasks requiring enclosed-region filling were unsolvable.  
After discovery: These tasks become solvable, AND the new primitive can combine with existing ones for novel compositions.

### Why This Is Ontology Expansion

The primitive vocabulary is the system's fundamental description language—its "physics." When `FILL_ENCLOSED` is added:

- The system can now describe a new class of transformations
- The HDC space gains a new direction
- The Scale×Lens matrix gains new entries
- Future decompositions can use this primitive
- Composite operations can include this primitive
- Stories can reference this primitive
- The macro registry contains the expansion

This is not parameter adjustment. This is not fine-tuning. This is vocabulary expansion. The system's fundamental capabilities have grown.

---

## 26. The Vocabulary Growth Hypothesis

### The Central Claim

**ARC cannot be solved by a fixed vocabulary.** The space of transformations is too large, too varied, and too task-specific for any pre-designed primitive set to cover.

Evidence from our implementation:

| Observation | Implication |
|-------------|-------------|
| 44% tuning vs 10% new tasks | Vocabulary doesn't transfer |
| Only 2 primitive types generalize | Core must be minimal |
| 32 tasks with pattern detected but no solution | Missing primitives |
| 46 silent failures | Missing detectors |
| 17 compound primitives from failure analysis | Growth mechanism works |

### What Actually Generalizes

From 89 tasks on ARC-2, only two primitive types consistently solve new tasks:

| Primitive Type | Tasks Solved | Why It Generalizes |
|----------------|--------------|-------------------|
| Basic transforms (hmirror, transpose, UPSCALE) | 3/89 | Pure geometric operations with no content dependence |
| `mark_intersections` | 4/89 | Fundamental compositional pattern appearing across many task types |

**Everything else is task-specific.** Specialized primitives like `pyramid_propagate`, `mark_object_centers`, `diagonal_cross_from_hole` work on exactly the tasks they were designed for and nothing else.

### The Growth Protocol

The vocabulary must be grown iteratively from failures:

```python
def vocabulary_growth_cycle():
    while not converged:
        # 1. Run on NEW tasks (exclude previously seen)
        failures = run_discovery(tasks=50, exclude=used_tasks)

        # 2. Classify failures
        validation_bugs = [f for f in failures if f.type == 'validation']
        missing_prims = [f for f in failures if f.type == 'pattern_no_solution']
        missing_detectors = [f for f in failures if f.type == 'silent']

        # 3. Fix in priority order
        fix_generator_bugs(validation_bugs)
        implement_compound_primitives(missing_prims)
        add_pattern_detectors(missing_detectors)

        # 4. Update exclusions
        used_tasks.extend([f.task_id for f in failures])

        # 5. Verify regression
        assert regression_test() == 100%
```

### Current Compound Primitives (17 Total)

These were extracted from failure analysis and encode complex spatial reasoning:

| Category | Primitives | Tasks Benefited |
|----------|------------|-----------------|
| PROPAGATION | `cellular_automaton_step`, `propagate_to_neighbors`, `inverse_pyramid_propagate`, `flood_fill` | 9+ |
| COLOR | `conditional_recolor`, `color_swap` | 13+ |
| TOPOLOGY | `remove_noise`, `fill_interior` | 2+ |
| MOVEMENT | `gravity_drop`, `slide_to_edge` | 8+ |
| SHAPE | `expand_object`, `contract_object` | 2+ |
| CONTAINMENT | `wrap_object` | 2+ |
| VOTING | `majority_color_per_row`, `majority_color_per_column` | 2+ |

### The Theoretical Grounding

This connects to established research traditions:

- **Program synthesis literature**: Vocabulary expansion as search space refinement
- **Developmental psychology**: Concept acquisition through exemplars
- **Machine learning**: Online learning with curriculum

The key insight is that **ARC tasks ARE the curriculum**. Failures define what concepts are missing. The system improves by failing—each failure teaches a new spatial reasoning concept.

### The Path Forward

Based on current failure analysis:

1. **Fix generator validation bugs** → Unblocks 11 tasks immediately
2. **Add regional encoding layer** → Addresses 72% of silent failures
3. **Implement missing compound primitives** → Addresses 32 pattern-detected failures
4. **Run more iteration cycles** → Grow vocabulary from failures
5. **Target: 25%+ on new tasks** → Up from current 10%

---

## 27. Learning Dynamics: Two-Tiered Memory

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

## 24. Self-Bootstrapping: From Nothing to Knowledge

### The Starting State

The system can begin with nothing: empty lexicon, uniform priors, no patterns, empty censor network, default story templates. The only knowledge is the primitive vocabulary—the physics of the domain.

This is the "tabula rasa with physics" starting point. The system knows what operations are possible (the primitives), but not which operations are useful for which problems.

### The Bootstrap Dynamics

**Epoch 0**: Everything uniform. ~7% success (single-primitive tasks by chance)  
**Epoch 10**: Sparse knowledge. ~30% success. Priors forming. Censors activating.  
**Epoch 50**: Rich knowledge. ~50% success. Composite solutions tractable. Stories learned.  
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
| PIR | Perception primitives | No |

The system operates from pure geometry—true tabula rasa. The vectors are determined by the primitive names, the similarities are computed mathematically, the PIR is computed directly from grids.

---

## 25. The Hierarchical Promotion Loop

Learning is not just weight adjustment—it is structure building.

### The Promotion Mechanism

**Level 3→2**: When a Spoke appears across multiple Hubs → Named Pattern  
A Spoke is a local adaptation. If the same adaptation appears for many different Hubs, it's not local—it's a general pattern that deserves its own identity.

**Level 2→1**: When a Pattern appears across many Hubs with low entropy → Strategy  
A Pattern that appears consistently (low entropy = consistent context) represents a reusable algorithmic approach, not just a local fix.

**Level 1→0**: When a Strategy appears across many Archetypes → New Archetype or merge  
A Strategy that works across problem types suggests a new fundamental category of problems.

**Primitive Tier Promotion**: When atomic sequences appear frequently → Compound primitive  
Frequently successful [A, B, C] sequences become "ABC" at Tier 2 and are registered as macros in the executor.

**Story Creation**: When compound patterns appear with consistent PIR triggers → New story  
Patterns that consistently solve problems with specific perceptual features become named stories.

### Thresholds

| Promotion | Occurrences | Entropy Constraint |
|-----------|-------------|-------------------|
| Spoke → Pattern | 5 | context entropy < 1.0 |
| Pattern → Strategy | 10 | strategy entropy < 1.0 |
| Strategy → Archetype | 20 | None |
| Sequence → Compound | 5 | high co-occurrence |
| Pattern → Story | 5 | PIR trigger consistency |

The hierarchy grows upward from practice. Theory emerges from successful problem-solving, then accelerates future problem-solving. This is the formalization of expertise: patterns become recognizable, strategies become nameable, archetypes become teachable.

---

## 26. Training Pairs as Verification Oracles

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

### Physics Consistency

Beyond training pair consistency, physics constraints provide additional verification:

```python
def validate_fully(decomposition, task):
    # Training pair consistency
    pair_score = validate_against_pairs(decomposition, task.train_pairs)
    
    # Physics consistency
    physics_score = physics_validator.validate(decomposition, task)
    
    # Story consistency (if applicable)
    story_score = validate_story_coherence(decomposition, active_story)
    
    return aggregate(pair_score, physics_score, story_score)
```

### The Three Shots

ARC provides three submission attempts per task. This changes the decision calculus:

- **Low gap between top candidates**: Submit diverse architectures (hedge your bets)
- **High gap between top candidates**: Submit variations of the best architecture (exploit your confidence)

The system uses confidence trajectories to decide how to allocate its three shots.

---

## 27. The Role of Large Language Models

### Not the Core Intelligence

Large language models can assist this system, but they are **not in the critical path**. Their role is analogous to random mutation in evolution: exploration, variation, creative noise.

| What LLMs Do | What LLMs Don't Do |
|--------------|-------------------|
| Propose candidate primitives | Execute decompositions |
| Suggest Spoke variations | Perform HDC matching |
| Diagnose execution traces | Run the stack machine |
| Generate creative hypotheses | Make routing decisions |
| Propose new story templates | Validate physics constraints |

### The Architecture Is Fundamentally Symbolic

- Decomposition execution: RPN stack machine (deterministic)
- Retrieval: HDC similarity (mathematical)
- Learning: Tiered networks (structured, interpretable)
- Routing: Compass signals (rule-based)
- Perception: PIR construction (algorithmic)
- Physics: Constraint checking (explicit)
- Stories: Template matching (symbolic)
- Macros: Sequential expansion (deterministic)

LLMs provide creative exploration—the variation that enables discovery. But the intelligence emerges from structure, not from LLM capabilities.

### Why This Matters

If the LLM fails or is unavailable, the system still works—just with less exploration. The core architecture is self-sufficient. The LLM is an accelerant, not a foundation.

This is the opposite of most modern AI systems, where the LLM IS the intelligence and everything else is scaffolding. Here, the symbolic architecture IS the intelligence, and the LLM provides variation for discovery.

---

## 28. The Minsky-Winston Tradition

### Intellectual Lineage

This architecture is explicitly positioned within the Minsky-Winston tradition of artificial intelligence: structured representations, compositional semantics, minimal learning networks, interpretable knowledge structures, and narrative coherence.

Key influences:

**Marvin Minsky (Society of Mind, K-lines, Censors)**
- Intelligence emerges from the interaction of many simple agents
- K-lines capture successful patterns of activation for reuse
- Censors suppress actions based on negative experience
- Agencies organize related agents hierarchically
- Memory is reconstructive, not reproductive

**Patrick Winston (Story Understanding, Genesis)**
- Narrative coherence as a constraint on interpretation
- Physical reasoning as foundation for higher cognition
- The importance of "teaching" (structured learning) over "training" (statistical fitting)
- Stories as the fundamental unit of human reasoning

### The Map Coloring Analogy

Winston loved the example of coloring a map of the US such that no neighboring state has the same color. Random assignment, even with appropriate engineering solutions, would take longer than the age of the universe. Laptop-level compute from the 2010s with appropriate AI design principles solved it in seconds.

The insight: structure matters more than search. Constraint propagation matters more than enumeration. Intelligent organization of the problem space matters more than brute force.

This system embodies that insight. The hierarchical lexicon, the Scale×Lens partitioning, the Compass signals, the agency architecture, the censor network, the story templates, the physics constraints, the macro system—all of these are structural innovations that reduce search, not optimizations that speed up search.

### Why Not Modern Approaches?

Modern deep learning achieves impressive results through scale: massive models, massive data, massive compute. This works, but it's not the only way.

The Minsky-Winston tradition suggests that the right structure can achieve comparable results with far less scale. This system is a test of that hypothesis: can a hierarchical constraint navigator on consumer hardware compete with GPU clusters?

The preliminary answer: yes, for bounded domains with catalogued primitives.

---

## 29. What This Is Not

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
- Negative learning ✓ (Censor Network)
- Narrative coherence ✓ (Story Network)
- Physical grounding ✓ (Physics Constraints)

Within these bounds: AGI.  
Beyond these bounds: Not claimed.

### What Remains Unsolved

Some ARC tasks genuinely require capabilities this system doesn't have:

- **Tasks requiring counting**: The system can detect "more" or "fewer" but struggles with exact counts beyond small numbers.
- **Tasks requiring true abstraction**: Some tasks require discovering a pattern that isn't expressible as a composition of existing primitives AND that the exploration hasn't discovered.
- **Tasks requiring temporal reasoning**: Multi-step chains where the output of one transformation is the input to another, with the chain length itself being a variable.

These are genuine limitations, not marketing caveats.

---

## 34. The Generalization Problem: Lessons from Implementation

### The Brutal Finding

44% on tuning set. **10% on new tasks** (with OTP routing, up from 8% baseline). This gap is the most important empirical finding from the implementation.

It reveals something fundamental: **most of what we build doesn't generalize**. The primitives that solve tuning tasks are highly specific to those tasks. When faced with genuinely novel tasks, the system reverts to the small core of truly general operations.

The recent addition of OTP routing improved new-task performance from 8% to 10%—a 25% relative improvement—by eliminating 58% of the search space before enumeration. This tells us that **better routing is part of the solution**, not just more primitives.

### What Theory Got Right

- **Holographic Constraint Collapse works**: Cross-pair agreement really does signal the transformation type
- **RED ALERT early-exit is effective**: When the pattern is detected, the right primitive is usually in the candidate set
- **Variance-based suppression is sound**: The mathematics of delta encoding is correct
- **Tiered learning networks crystallize patterns**: The architecture stores and retrieves knowledge appropriately
- **OTP routing eliminates effectively**: Bank-silence as active signal achieves 58.5% search reduction
- **Theory seeds enable cold start**: Expected bank patterns provide useful priors even without learned data

### What Theory Underestimated

- **The generalization gap**: 10% on new tasks (up from 8% baseline) is humbling
- **The dominance of silent failures**: 52% of failures produce no diagnostic signal
- **The difficulty of regional encoding**: Object-level reasoning is the hardest part
- **The importance of bug-free generators**: Validation bugs are the biggest bottleneck

### Key Implementation Lessons

**1. Failures are the curriculum**

Every failure tells us something. Validation failures tell us our generators are broken. Pattern-detected failures tell us we're missing primitives. Silent failures tell us we're missing detectors.

**2. Detection must precede generation**

You cannot generate a primitive for a pattern you cannot detect. The bottleneck is detection—51.7% of failures are silent because the PIR doesn't extract the relevant signal.

**3. Compound primitives are necessary but not sufficient**

We've implemented 17 compound primitives. They encode complex spatial reasoning. But implementing them doesn't mean they'll solve tasks—they must also be detected, generated correctly, and validated.

**4. The regional gap is real**

72% of silent failures are regional/* tasks. The encoding system handles pixel-level (local) and grid-level (global) reasonably well. Regional reasoning—operations on objects, containment, spatial relationships—is where we struggle.

**5. Iteration velocity matters**

Each 50-task cycle teaches us something. The faster we can iterate (run → analyze → fix → verify), the faster the vocabulary grows. The system improves through practice, not architecture tweaking.

### The Meta-Lesson

The gap between theory and practice is where the learning happens. The architecture enables learning. The primitives define what can be learned. But the actual learning comes from running tasks, failing, analyzing failures, and growing the vocabulary.

**The system is only as good as its last iteration cycle.**

---

## 35. The Scaling Implications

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
- Negative knowledge matters as much as positive knowledge
- Narrative coherence constrains more efficiently than exploration
- Physical grounding prunes implausible paths
- Macros compress frequent patterns

This is not an argument against scale—scale clearly helps. It's an argument that scale is not the *only* path, and perhaps not the most efficient path for certain problem classes.

### The Efficiency Argument

The system processes ARC tasks with:
- ~150-200 basis vectors
- Grids of at most 30×30 (usually closer to 10×10)
- Microsecond-scale vector operations
- Three sample problems for constraint propagation
- O(1) censor lookups
- Story template matching
- Macro expansion for compound primitives

With HDC/cosine similarity, 80-90% of possible combinations are eliminated in microseconds. Censors eliminate another chunk. Story guidance focuses the remainder. The remaining candidates are evaluated against all training pairs and physics constraints. The entire process is cheap enough to run many times with slight perturbations.

This is the opposite of the modern paradigm, where compute is scarce and must be carefully allocated. Here, compute is abundant (it's just vector math), and the scarce resource is structural insight.

---

## 36. Conclusion: The Grounded AGI Thesis

### The Honest Assessment

Let's be clear about what we have built and where we are:

| Metric | Value | Assessment |
|--------|-------|------------|
| Tuning set | 44% | Architecture works |
| New tasks | 10% | Up from 8% with OTP routing |
| Compound primitives | 17 | Vocabulary is growing |
| Silent failures | 52% | Detection is the bottleneck |
| OTP search reduction | 58.5% | Routing works |

This is not a finished system. This is a learning system in its early iterations. The 10% on new tasks is humbling—but it's also honest. And importantly, it's **improvable through a well-defined process**.

### What We Can Claim

**1. Recursive Self-Improvement** ✓

The system improves itself through:
- Ontology expansion (17 compound primitives derived from failure analysis)
- Network rewiring (tiered learning networks updated on each experience)
- Verified crystallization (regression-tested updates)

This is measurable. We can track the vocabulary growing. We can measure solve rates before and after each cycle. The improvement is auditable.

**2. Domain-Generality** ✓

The same architecture transferred from semantic parsing to visual reasoning in two hours. The architecture is domain-general; only the primitive vocabulary is domain-specific.

**3. Failure-Driven Learning** ✓

The system uses failures as curriculum:
- Validation failures → Fix generator bugs
- Pattern-detected failures → Implement new primitives
- Silent failures → Add pattern detectors

Each failure category has a specific intervention. The learning process is systematic, not ad hoc.

**4. The Learning Loop** ✓

```
DISCOVER (50 tasks) → DIAGNOSE (failures) → IMPLEMENT (primitives) → VERIFY (regression)
      ↑                                                                        │
      └────────────────────── Update exclusions, repeat ───────────────────────┘
```

This cycle is the core of the system. Everything else is infrastructure supporting this loop.

### What We Cannot Claim (Yet)

- **Human-level reasoning**: 10% on new tasks vs ~80%+ for humans
- **Robust generalization**: Most primitives are task-specific
- **Complete vocabulary**: Silent failures indicate large gaps in detection
- **Mature system**: Only 89 tasks examined, 17 compound primitives

These are honest limitations, not marketing caveats.

### The Thesis, Revised

The original claim was: "This is AGI, miniaturized."

The revised claim is: "This is **the beginning** of AGI, miniaturized."

The architecture is sound. The learning loop is well-defined. The failure analysis is systematic. But the vocabulary is still sparse, the detection is still incomplete, and the generalization is still poor.

The system is **on the path** to domain-general intelligence. It is not there yet.

### What Makes This Interesting

The interesting part is not the current performance. It's the **improvability**.

Each 50-task iteration teaches us something. Each compound primitive expands the vocabulary. Each pattern detector reduces silent failures. The trajectory is more interesting than the current position.

```
Iteration 1: 8%  → vocabulary gap identified
Iteration 2: 10% → OTP routing added, 58% search reduction
Iteration 3: ?%  → validation bugs fixed
Iteration 4: ?%  → compound primitives added
Iteration N: 25%? 50%? → vocabulary mature
```

We don't know where the ceiling is. But we know how to iterate toward it.

### The Vision (Unchanged)

Perhaps the path to domain-general intelligence is not building something impossibly grand. Perhaps it is building something appropriately **iterative**—a learning loop that grows vocabulary from failures, guided by principled architecture.

The architecture provides the scaffold. The failures provide the curriculum. The vocabulary grows from practice.

*The system improves by failing. That's the most AGI thing about it.*

---

## Appendix: Meta-Analysis Capabilities

### Grid-Level Diagnostics

Before attempting solution, the system performs meta-analysis of the problem space itself through the PIR:

- **Grid dimensions**: Fixed or variable? Changes within examples or between examples?
- **Color distribution**: How many colors? Does the count of each color change predictably?
- **Connected components**: Does the number change? Do bounding boxes change?
- **Symmetry**: Does symmetry increase or decrease across transformations?
- **Containment**: Are there nested regions? Do containment relationships change?
- **Noise**: Is there noise? Does it get removed or transformed?
- **Answer keys**: Some tasks include a "key" (a small figure or color in a corner) that guides the transformation.

### Pattern Detection Across Examples

| Pattern | What It Suggests |
|---------|-----------------|
| Same grid size in/out, all examples | Transformation preserves dimensions |
| Grid size varies with example (1×1, 2×2, 3×3...) | Scaling transformation |
| Color counts invert with same spatial pattern | Color swap |
| One color decreases, another increases by same amount | Color replacement |
| Bounding box shrinks | Cropping or filtering |
| Containment present | Likely containment_fill story |
| Partial symmetry | Likely symmetry_completion story |
| High noise ratio | Likely noise_removal story |

This meta-analysis—encoded in the PIR—provides "free" information that constrains the search space before any primitive is tried.

---

## Version History

**v12.0 (December 29, 2025)**: OTP integration and architectural updates.
- Added §9: Orthogonal Ternary Projection (OTP) theory and bank-based routing
- Updated §8: Expanded ternary encoding with "Three Types of Zero"
- Updated §11: Scale × Lens now 4×5 matrix with RELATIONAL lens (20 partitions)
- Updated all performance metrics from 8% to 10% with OTP routing
- Added OTP search reduction metrics (58.5%, 5.1 families/task)
- Added theory seeds and family holograms documentation
- Updated "What Theory Got Right" with OTP insights
- New key files: `src/reference/otp_router.py`, `src/reference/theory_seeds.py`, `src/otp/profile.py`

**v11.0 (December 29, 2025)**: Major revision based on implementation experience.
- Added empirical performance numbers (8% on new tasks)
- Added §16: RED ALERT System (early-exit pattern matching)
- Added §23: The Iterative Learning Loop (50-task cycles)
- Added §24: Failure Categories (validation, pattern-detected, silent, false positive)
- Added §26: The Vocabulary Growth Hypothesis
- Added §34: The Generalization Problem (lessons from implementation)
- Revised conclusion to be honest about current state
- Reorganized table of contents into logical parts
- Updated all sections with implementation insights
- Added compound primitives inventory (17 total)

**v10.0 (December 2025)**: Previous theoretical framework.

---

*End of Document*

## Related Concepts

- [[ARC-2 Solver]] — ARC benchmark solver
- [[FDSC Framework]] — Constraint navigation framework
- [[Orthogonal Ternary Projection]] — Ternary encoding foundations
- [[Informational Zero]] — Active absence as information
