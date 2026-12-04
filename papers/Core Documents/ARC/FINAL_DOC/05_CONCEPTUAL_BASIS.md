---
tags: [paper, reference]
type: reference
stream: constraint-otp
concepts: [ARC-2 Solver, Orthogonal Ternary Projection, Informational Zero, Geometric Semantic Encoding]
---

# The Holographic Answer Space: A Theory of Structured Visual Reasoning

**A Conceptual Foundation for the ARC System**

---

## Preface

This document articulates the theoretical foundations of the ARC system—not as a technical reference, but as a conceptual framework for understanding how structured reasoning can emerge from the geometry of high-dimensional representation.

**The central claim has two parts:**

1. **Elimination over enumeration**: Intelligence in the domain of visual spatial reasoning can be understood as navigation through a holographic solution space where the absence of signal carries as much information as its presence. Zero activity in a semantic bank categorically eliminates entire transformation families.

2. **Solutions as basis vectors**: Each crystallized solution is not merely an answer but a reusable transformation lens—a basis vector that spans a region of the solution manifold. As the lexicon grows, novel tasks increasingly fall within the span of existing solutions, transforming "solving" from exponential search into geometric recognition.

These claims are developed throughout the document, with Part VII-B ("The Iterative Architecture") articulating the second claim in detail. This iterative aspect—that the system becomes more efficient as it learns—is essential to understanding how the architecture scales.

---

## Architecture at a Glance

This section provides a high-level map of the system's pipeline stages and the mechanisms that implement each. Readers may find it useful as a reference while reading the detailed theory that follows.

### Pipeline Overview

```
┌─────────────────────────────────────────────────────────────────────────────┐
│  INPUT: Task (training pairs + test input)                                  │
└─────────────────────────────────────────────────────────────────────────────┘
                                    │
                                    ▼
┌─────────────────────────────────────────────────────────────────────────────┐
│  1. ENCODING/DETECTION                                                      │
│     Extract features, compute delta, build perceptual representation        │
└─────────────────────────────────────────────────────────────────────────────┘
                                    │
                                    ▼
┌─────────────────────────────────────────────────────────────────────────────┐
│  2. CONSTRAINT ACCUMULATION                                                 │
│     Narrow search space via OTP elimination, perception, censor queries     │
└─────────────────────────────────────────────────────────────────────────────┘
                                    │
                                    ▼
┌─────────────────────────────────────────────────────────────────────────────┐
│  3. ROUTING/ORCHESTRATION                                                   │
│     Select synthesis strategy, match story templates, detect special cases  │
└─────────────────────────────────────────────────────────────────────────────┘
                                    │
                                    ▼
┌─────────────────────────────────────────────────────────────────────────────┐
│  4. RETRIEVAL                                                               │
│     Query lexicon, retrieve fragments, run holographic sequence resolver    │
└─────────────────────────────────────────────────────────────────────────────┘
                                    │
                                    ▼
┌─────────────────────────────────────────────────────────────────────────────┐
│  5. SYNTHESIS                                                               │
│     Generate candidate programs from constraints + retrieved structure      │
└─────────────────────────────────────────────────────────────────────────────┘
                                    │
                                    ▼
┌─────────────────────────────────────────────────────────────────────────────┐
│  6. VERIFICATION/REPAIR                                                     │
│     Test candidates, repair near-misses, verify uniformity                  │
└─────────────────────────────────────────────────────────────────────────────┘
                                    │
                           ┌────────┴────────┐
                           │                 │
                      [SUCCESS]          [FAILURE]
                           │                 │
                           ▼                 ▼
┌──────────────────────────────────┐  ┌──────────────────────────────────────┐
│  7. LEARNING                     │  │  8. FALLBACK                         │
│     Crystallize, update networks │  │     Transductive matching (last      │
│     Extract fragments            │  │     resort, non-crystallizable)      │
└──────────────────────────────────┘  └──────────────────────────────────────┘
                           │
                           ▼
┌─────────────────────────────────────────────────────────────────────────────┐
│  OUTPUT: Verified program (compositional, inspectable, reusable)            │
└─────────────────────────────────────────────────────────────────────────────┘
```

### Stage-by-Stage Mechanism Reference

| Stage | Mechanisms | Document Section |
|-------|------------|------------------|
| **1. Encoding/Detection** | | |
| Delta encoding | Compute `encode(output) - encode(input)` to capture transformation | Part II |
| OTP bank profiling | Map delta to 8 semantic banks (MOV/ROT/SCL/CRE/COL/STR/CND/CMP) | Part III |
| Scale×Lens discrimination | 4 scales × 5 lenses = 20-cell perceptual matrix | Part IV |
| Multi-scale direct encoding | Pixel → Local → Regional → Global hierarchy | Part II |
| Background detection | 5-stage exclusion (border, majority, zero, noise, explicit) | Part IV |
| Object/symmetry/motion detection | Extract objects, symmetries, motion vectors, color mappings | Part IV, V |
| Focus window / region detection | Identify active region for localized transformations | Part VII |
| Grid hashing | Content hash for DAG cache keys | Part VII-C |
| **2. Constraint Accumulation** | | |
| Constraint ledger | Unified structure accumulating all hard constraints | Part VII |
| OTP elimination | Zero-bank → categorical family elimination (Monty Hall effect) | Part III, VII |
| Tier -1 inference | Pre-compute arguments from perception (locked values) | Part VII |
| Cross-pair intersection | Intersect (not average) constraints across training pairs | Part VII |
| Censor network queries | Retrieve suppressed primitives for current context | Part V |
| **3. Routing/Orchestration** | | |
| RED ALERT / O(1) patterns | Early-exit for trivially recognizable transformations | Part VII |
| Smart router | Select synthesis path based on constraint profile | Part VII |
| Story template matching | Match task to narrative patterns (Gravity Drop, Fill, etc.) | Part V |
| Society of Mind / Kuramoto | Agent consensus via coupled oscillator dynamics | Part V |
| Backwards stacker trigger | Detect output-smaller-than-input for regional decomposition | Part VII-C |
| Object D&C trigger | Detect multi-object with common transformation | Part VII-C |
| **4. Retrieval** | | |
| Lexicon query (hub-and-spoke) | Retrieve similar crystallized solutions by HDC signature | Part VII-B |
| Fragment library query | Retrieve prefix/suffix/chunk fragments by bank activation | Part VII-B |
| Holographic sequence resolver | Extract structural consensus from multiple retrieved solutions | Part VII-B |
| Test-time augmentation | D4 symmetry + color permutations for expanded matching | Part VII-C |
| **5. Synthesis** | | |
| Tier synthesizer | Structured search: Perception → Selector → Role → Transform → Force → Combinator | Part VI |
| Holographic search | Navigate constrained space via HDC gradient | Part VII |
| DAG cache/dedup | Memoize sub-computations across program branches | Part VII-C |
| Backwards stacker | Decompose regional tasks: extract → transform → (re-embed) | Part VII-C |
| Object divide-and-conquer | Solve per-object, compose with FOREACH | Part VII-C |
| Argument currying / pre-binding | Create curried primitives with inferred arguments | Part VII-C |
| Primitive executor | Stack-based execution of primitive sequences | Implementation |
| **6. Verification/Repair** | | |
| Uniformity check | All training pairs must match exactly (not approximately) | Part VII |
| Near-miss detection | Identify 75-99% accuracy candidates for repair | Part VII |
| Residual synthesis | Compute residual delta, single-primitive repair | Part VII |
| Hindsight relabeling | Convert near-miss to partial solution + residual task | Part VII-C |
| Replay verification | Fresh executor instance confirms no state leakage | Part VII |
| Program normalization | Canonical format for consistent storage/comparison | Part VII |
| **7. Learning** | | |
| Crystallization | Store verified program with HDC signature in lexicon | Part VII |
| Fragment extraction | Decompose solution into prefix/suffix/chunk/complete | Part VII-B |
| Super-primitive creation | Program becomes retrievable "lens" for future tasks | Part VII-B |
| Hub-and-spoke organization | Canonical solutions with variant adaptations | Part VII-B |
| Sequence network update | Strengthen observed primitive transitions | Part V, VI |
| K-line update | Record primitive co-occurrence patterns | Part V, VI |
| Story network update | Reinforce matched templates, create new ones | Part V |
| Censor network update | Record (context, primitive) failure pairs | Part V |
| Error-based censor rules | Learn from systematic failures | Part V |
| Two-tiered decay | Exponential (recent) → Linear (established) → Floor (permanent) | Part VI |
| **8. Fallback** | | |
| Transductive fallback | Direct input→output mapping (not crystallizable) | Part VII-C |

### Key Theoretical Concepts (Quick Reference)

| Concept | One-Line Definition | Core Section |
|---------|---------------------|--------------|
| **Informational zero** | Zero activity = categorical elimination, not missing data | Part III |
| **Monty Hall effect** | Elimination compounds multiplicatively across banks | Part III |
| **OTP (Orthogonal Ternary Projection)** | {-1, 0, +1} encoding where 0 means "irrelevant" not "unknown" | Part III |
| **Delta encoding** | `encode(output) - encode(input)` captures transformation, not appearance | Part II |
| **Scale×Lens matrix** | 4 scales × 5 lenses = 20 orthogonal perceptual dimensions | Part IV |
| **Holographic answer space** | Solution space where presence/absence patterns encode structure | Part II, III |
| **Solutions as basis vectors** | Each crystallized program spans a region of transformation space | Part VII-B |
| **Holographic sequence resolver** | Infer structure from collective pattern of similar solutions | Part VII-B |
| **Constraint ledger** | Unified accumulator for all hard constraints before synthesis | Part VII |
| **Society of Mind** | Agent consensus via Kuramoto oscillator synchronization | Part V |
| **Story templates** | Narrative patterns (Gravity Drop, Fill, etc.) that guide synthesis | Part V |
| **Uniformity constraint** | All training pairs must match exactly (the verification oracle) | Part VII |
| **Super-primitive** | Crystallized program retrievable as single unit | Part VII-B |
| **Compositional imperative** | All solutions must be expressed as primitive sequences (not black boxes) | Part VI |
| **Teaching vs. training** | Explicit knowledge acquisition, not gradient descent | Part VI |

---

## Part I: The Problem of Visual Intelligence

### On the Nature of Spatial Reasoning

What does it mean to reason about visual transformations? Consider a child presented with a simple puzzle: three colored shapes on a grid, and a transformed version where the shapes have "fallen" to the bottom. The child solves this in seconds, recognizing immediately that gravity—or something like it—has been applied. No one taught the child this specific puzzle. The insight emerges from something deeper: an intuitive understanding of how physical objects behave in space.

This is the phenomenon the ARC benchmark attempts to capture. François Chollet designed these puzzles to probe fluid intelligence—the capacity to reason about novel problems without relying on memorized patterns. A system that merely retrieves solutions from a database cannot pass; it must genuinely understand the transformation being demonstrated and apply that understanding to a new input. This is precisely what makes ARC hard for current AI systems and precisely what makes it interesting as a target for understanding intelligence itself.

The question that motivates this work is: what are the computational primitives of this kind of reasoning? Not the neural primitives—the firing patterns and synaptic weights—but the functional primitives. What operations must a reasoning system perform to go from perceiving a visual transformation to understanding it to applying it? And crucially: can these operations be implemented in a way that scales with accumulated experience rather than requiring ever-larger models?

### The Visual System as Prototype

To approach this question, we turn to the one system we know that solves these problems reliably: the human visual system. And what we find there is deeply instructive.

Vision is perhaps the most abstract of our senses. Proprioception senses measurable connections in physical state; touch is born of direct physical interaction; even taste is essentially a glorified spectrometer operating on molecules in contact with receptors. But vision involves a multi-layer abstraction of "real" signal into interpretable information. Photons excite specialized cells with protein structures tuned to specific wavelengths. This photonic data is then encoded into the digital language of neurons and action potentials, sent on a long journey through the brain to the visual cortex at the back of the skull.

Why the back? This seemingly inefficient routing—visual processing happening as far as possible from the eyes—suggests that the "inefficiency" is actually a feature. Visual information, passing through the brain, gets mixed and processed by other systems: the spatial reasoning centers, the language areas, the emotional and memory systems. The visual stream picks up context, expectation, and interpretation on its journey. By the time it reaches the visual cortex, it is no longer raw photonic data but something richer—a prepared substrate for perception.

And then something remarkable happens. The visual cortex performs a series of abstractions that transform this electrical signal into what we experience as sight. We learn to relate size to distance. We learn that an object growing rapidly larger in our visual field is approaching and might need to be dodged. We fill in the blind spot, interpolate between the high-resolution fovea and the peripheral blur, and autocomplete partial information so seamlessly that we believe we see the world in high definition everywhere.

But the part most relevant to the ARC problem is this: our brains come equipped with a set of computational shortcuts for spatial reasoning—the gestalt principles. These are not learned from specific puzzles; they emerge from the interaction of the visual system with a world governed by consistent physical laws. Proximity suggests grouping. Continuity suggests extension. Closure suggests completion. Common fate suggests unified motion. These principles are not always correct—optical illusions exploit their failure modes—but they provide a kind of free computational infrastructure for visual reasoning. We do not think about them; our brains simply offer their outputs passively, as a form of offloaded computation.

This is the key insight: fluid intelligence in the visual domain is not produced by a general-purpose reasoning engine applied to visual input. It emerges from specialized perceptual machinery that has internalized the constraints of physical reality. The ARC system attempts to build computational analogs of this machinery.

### Physics as the Source of Reasoning

Where do these perceptual shortcuts come from? Why do we have intuitions about gravity, boundaries, containment, and object persistence? The answer, we believe, lies in the nature of physical reality itself.

Gravity is an obvious constraint. Things fall down. This rule is not absolute—birds fly, balloons rise—but it is so pervasive that our perceptual systems have internalized it as a default expectation. When objects in an ARC puzzle fall to the bottom of the grid, we recognize the pattern instantly because gravity is one of the deepest priors we possess.

Boundaries are equally fundamental. We stand on floors that support us, walk through spaces until walls stop us. A cup pushed across a table remains on the table until there is no more table, at which point it falls. This constraint is passive—walls do not actively push us—but it is total within its domain. Nothing passes through a solid boundary.

Then there are relational interactions. You throw a ball; it moves away from you at a speed dictated by the force you applied. Another ball approaches; you track its trajectory and predict where it will be. These relational dynamics—attraction, repulsion, following, avoiding—are the fabric of physical causation.

The crucial point is that these constraints are meaningless in isolation. Gravity means nothing without an object to fall. Boundaries mean nothing without something to contain. The interaction of multiple entities under physical constraints is what teaches us the rules of the world. And this suggests that a reasoning system for visual transformations should not encode gravity, boundaries, and relations as separate independent concepts, but as emergent properties of how entities interact in space.

This is what we attempt in the ARC system: to encode not specific transformations but the constraints that make those transformations possible. The system does not learn "gravity" as a primitive operation; it learns the pattern of movement-until-blocked that gravity produces. It does not learn "containment" as a static relationship; it learns the topological signature of inside-versus-outside. These patterns, once encoded, can be recognized across superficially different tasks.

---

## Part II: The Holographic Representation

### Hyperdimensional Computing as Substrate

The ARC system represents knowledge in an 8192-dimensional vector space using ternary values: each dimension can be -1, 0, or +1. This might seem like a technical implementation detail, but it is fundamental to the entire architecture. The choice of hyperdimensional computing (HDC) as the representational substrate is not arbitrary; it enables operations that would be expensive or impossible in other frameworks.

In high-dimensional spaces, randomly generated vectors are almost certainly nearly orthogonal. This is a consequence of the geometry—as dimensions increase, the space becomes so vast that any two random points are likely to be equidistant from any third point. This might seem useless, but it is precisely what enables content-addressable memory. If we assign each concept a random vector, concepts are automatically separated with no interference. If we then combine vectors through averaging (bundling), the combined vector remains similar to all its components. We can query "what is this similar to?" by computing dot products—a cheap operation—and the answer emerges from the geometry without explicit search.

But the ARC system goes further than standard HDC. The 8192-dimensional space is partitioned into eight banks of 1024 dimensions each, with each bank associated with a transformation family: movement, rotation, scaling, creation, color manipulation, structural modification, conditional operations, and composition. This partition is not merely organizational. It enables what we call the "holographic" property of the representation.

### The Holographic Insight

Consider what happens when we encode a family of related tasks—say, all tasks involving rotation. Each task produces a delta vector (the difference between input and output encodings) that has strong signal in the rotation bank and weak or zero signal in unrelated banks. Now bundle all these delta vectors together. The bundle has a characteristic signature: dense activity in the rotation bank, sparse activity elsewhere.

This family-level encoding is a "hologram" in the sense that it captures the essence of the family without representing any specific member. Query it against a new task, and if the new task involves rotation, there will be strong alignment in the rotation bank. But more importantly, if the family hologram has zero activity in a bank—if no rotation task ever involves that transformation family—then the zero itself becomes information.

This is the holographic answer space: a representation where the pattern of presence and absence across banks encodes the structure of the solution space. The "smear" of activity across family members reveals what they share in common; the "emptiness" in irrelevant banks reveals what they categorically exclude. A new task can be compared against family holograms, and the comparison tells us not just which families it resembles but which families it definitely does not resemble.

This is a different kind of computation than typical similarity matching. Standard approaches ask "how similar is X to Y?" and return a number. The holographic approach asks "what does X tell us about which families are possible?" and returns a constraint. Each family hologram is a filter; the intersection of all consistent filters narrows the solution space.

### The Four Layers of Encoding

The full encoding architecture has four layers, each serving a distinct purpose in the reasoning pipeline.

The ground layer contains what we call "ground symbols"—the proper nouns of the system. These are not transformations but reference points: the numbers 1 through 10 (for counting and iteration), canonical shapes (point, line, square, L-shape), reference states (empty grid, full grid, noise), and spatial directions (horizontal, vertical, diagonal). Ground symbols provide stable anchors in the vector space. They are constructed to be mutually orthogonal, forming a coordinate system against which all other encodings are measured.

The direct encoding layer captures the appearance of grids at multiple scales. The pixel scale encodes individual cells and their immediate neighbors. The motif scale encodes local patterns—3x3 neighborhoods, small structural elements. The shape scale encodes connected components—objects as coherent entities. The grid scale encodes global properties—overall symmetry, color distribution, dimensions. This multi-scale encoding mirrors the hierarchical nature of visual perception, where we simultaneously see pixels and shapes and scenes.

The delta encoding layer captures transformation. For each input-output pair, the system computes delta = encode(output) - encode(input). This subtraction eliminates static elements—whatever is the same in both grids cancels out—and highlights what changed. The delta vector encodes not what the grids look like but what transformation connects them. Two tasks with completely different visual content but the same underlying transformation (both involve rotation, for instance) will have similar delta encodings.

The lexicon layer stores solved tasks as bundled signatures: the delta encoding combined with the direct encoding and the primitive decomposition that solved the task. Each signature is a reference hologram against which new tasks can be compared. The family layer bundles signatures by transformation type, creating the family-level holograms that enable categorical routing.

This hierarchy—ground symbols, direct encodings, delta encodings, task signatures, family holograms—forms a complete system for representing visual reasoning tasks in a way that supports both similarity queries and categorical elimination.

---

## Part III: The Informational Zero

### Orthogonal Ternary Projection

The ternary alphabet {-1, 0, +1} is not a mere engineering convenience. It is the minimum required to express three semantically distinct states that are essential for structured reasoning.

+1 means positive assertion: "this feature is present in the positive direction." A movement primitive has +1 in movement-related dimensions because movement is what it does.

-1 means negative assertion: "this feature is present in the negative direction." If "rotate clockwise" has +1 in a rotation-direction dimension, "rotate counter-clockwise" has -1 in the same dimension. They are not merely different; they are opposites. Their dot product is -1, indicating maximal anti-correlation.

0 means orthogonality: "this dimension is irrelevant." A color-change primitive has 0 in movement dimensions because color change has nothing to do with movement. The zero is not absence of information. It is a confident assertion that this dimension does not apply.

This three-way distinction is the foundation of Orthogonal Ternary Projection (OTP). In traditional binary encoding, 0 is ambiguous—it could mean "feature absent," "feature unknown," or "feature irrelevant." This ambiguity is fatal for structured reasoning. If we cannot distinguish between "I don't know if this is a rotation" and "I know this is definitely not a rotation," we cannot perform categorical elimination.

OTP resolves this ambiguity by making zeros informative. A zero at position i carries a different semantic message than a zero at position j, because each position corresponds to a specific feature. The zero is a typed placeholder, explicitly signaling the absence of a particular attribute. This is what makes the holographic search possible: the pattern of zeros across banks tells us which transformation families are excluded.

### The Monty Hall Effect

The information-theoretic power of OTP is best understood through an analogy to the Monty Hall problem. In the classic puzzle, a contestant faces three doors: one hides a prize, two hide goats. The contestant picks a door, then the host (who knows what is behind each door) opens one of the other doors to reveal a goat. Should the contestant switch to the remaining door?

The counterintuitive answer is yes—switching wins 2/3 of the time. The key insight is that Monty's action is constrained: he must open a door with a goat, and he cannot open the contestant's door. This constraint means his reveal is not neutral information. It concentrates probability mass on the door he did not open.

The same principle applies to OTP elimination. When we observe that a bank has zero activity, we are watching Monty reveal a goat. The families associated with that bank are eliminated, and probability mass shifts to the remaining families. The elimination is not a guess; it is a logical consequence of the encoding structure. If the transformation does not involve rotation, the rotation bank will have no activity because no rotation-related features contributed to the delta. Eliminating rotation primitives is therefore logically sound.

But there is an additional effect that amplifies the power of this elimination. In the ARC domain, some transformation types are common (color changes, simple movements) and some are rare (complex compositional patterns). This creates an uneven distribution across banks. Banks that see fewer signals have higher signal-to-noise ratios—each signal is more distinct because there is less interference. A family that is quiet in most banks but active in a minority bank has a sharp, recognizable signature.

The Monty Hall effect compounds across banks. If five of eight banks show zero activity, we have eliminated not 5/8 of the primitives but a much larger fraction—all combinations that would have required any of those five banks. The holographic narrowing is multiplicative.

### The Topology of Solution Space

We can now describe the solution space geometrically. The codebook defines the topology—which dimensions belong to which banks, how the Hadamard sign patterns create orthogonal neighborhoods, where the ground symbols anchor the coordinate system. This topology does not change; it is the fixed map of the space.

The ternary signals are unit arrows on this map. They point in directions: +1 means "this way," -1 means "opposite way," 0 means "not relevant here." The arrows do not have magnitude; they indicate direction only. This is why ternary quantization does not destroy information—the direction is preserved, and magnitude can be recovered at decode time through agreement counting.

The learning networks provide flow strength. Bank weights indicate how much to trust each region of the map. Transition weights indicate preferred paths through the space. Censor weights indicate forbidden directions. These weights are learned from experience and modulate the navigation without changing the underlying topology.

Navigation through this space is gradient descent on a potential field. Low potential corresponds to high compatibility—many arrows agree, the proposed solution is consistent with the evidence. High potential corresponds to incompatibility—arrows disagree or are silent, the proposed solution contradicts the evidence. The system follows the direction of maximum agreement, descending toward solutions that satisfy the most constraints.

This is the holographic answer space: not a lookup table of solutions but a navigable geometry where the structure of the solution is implicit in the structure of the space itself.

---

## Part IV: Perception as Constrained Projection

### The Scale×Lens Matrix

Perception in the ARC system is not a single process but a parallel examination of the grid through multiple perspectives. The Scale axis controls granularity—how much of the grid is considered at once. The Lens axis controls the type of feature being extracted—what aspect of the grid is being examined.

The four scales correspond to natural levels of visual organization. Pixel scale examines individual cells, the atoms of the visual representation. Local scale examines 3x3 neighborhoods, the words of the visual vocabulary. Regional scale examines connected components—objects as coherent entities, the sentences of the visual grammar. Global scale examines the entire grid as a unit, the paragraph or complete narrative.

The five lenses correspond to different aspects of visual structure. The Color lens examines chromatic properties—what colors are present, how they are distributed. The Shape lens examines geometry—boundaries, aspect ratios, canonical forms. The Topology lens examines connectivity—what touches what, what is inside what. The Gestalt lens examines global patterns—symmetry, repetition, grouping. The Relational lens examines spatial relationships—the graph structure of how elements relate to each other.

Together, these create a 20-cell matrix of perceptual dimensions. Each cell answers a specific question: "What does this grid look like at this scale through this lens?" A color change might be visible in the Color lens but invisible in the Topology lens. A movement might be visible at the Regional scale but not at the Pixel scale (individual pixels don't "know" they are part of a moving object). The 20-cell encoding captures these orthogonal aspects of visual structure.

### Delta Discrimination

Not all cells contribute equally to any given transformation. A color change produces strong signal in Color cells, weak signal elsewhere. A rotation produces strong signal in Shape cells at Regional and Global scales. The system computes discrimination scores for each cell—how much did the transformation affect this perceptual dimension?

These discrimination scores serve two purposes. First, they guide routing. If the Color lens shows high discrimination, color-related primitives are prioritized. If the Topology lens shows high discrimination, structural primitives are prioritized. The perceptual analysis doesn't determine the solution, but it focuses attention on likely candidates.

Second, discrimination scores enable verification. When a candidate solution is proposed, its predicted delta can be compared against the actual delta. Agreement in high-discrimination cells is weighted more heavily than agreement in low-discrimination cells. A solution that matches the color change but misses the structural transformation is probably wrong, even if the pixel-level accuracy is high.

This is the multi-lens principle in action: different perspectives reveal different aspects of the transformation, and the integration of perspectives provides more robust identification than any single view.

### The GSE Mapping

The perceptual hierarchy of the ARC system deliberately parallels the linguistic hierarchy of the Geometric Semantic Encoding (GSE) system developed for natural language processing. This is not coincidence; it reflects a deep structural similarity between visual and linguistic cognition.

In GSE, words are the atomic units. They combine into sentences through syntactic structure. Sentences combine into paragraphs through discourse structure. Paragraphs combine into texts through narrative structure. Each level has its own regularities and its own information to encode.

In the ARC system, pixels are the atomic units—the words of the visual vocabulary. They combine into motifs—local patterns, the sentences of the visual grammar. Motifs combine into shapes—coherent objects, the paragraphs of the visual narrative. Shapes combine into the full grid—the complete visual text.

This mapping is not mere analogy; it is structural. The same HDC encoding techniques that capture linguistic regularities also capture visual regularities. Words that co-occur produce similar bundled vectors; pixels that co-occur produce similar bundled vectors. Syntactic dependencies create binding patterns; spatial relationships create binding patterns. The mathematics transfers because the underlying structure—hierarchical composition of discrete elements—is the same.

This is why the ARC system can leverage techniques developed for language processing. The gestalt principles that govern visual grouping are analogous to the discourse principles that govern textual coherence. Both are expressions of how minds organize complex structured input.

---

## Part V: The Society of Minds

### Collaborative Reasoning

The ARC system does not have a single reasoning module. It implements what Marvin Minsky called a "society of mind"—a collection of specialized agents that collaborate and compete to solve problems. Each agent has narrow expertise; intelligence emerges from their interaction.

The perceptual agency contains agents specialized for different aspects of visual analysis. The Segmentation agent focuses on object boundaries—where does one thing end and another begin? The Containment agent focuses on inside-versus-outside relationships—what is enclosed by what? The Symmetry agent focuses on reflection and rotation patterns—what invariances does the grid exhibit? The Noise agent distinguishes random elements from structured ones—what is signal and what is noise?

The transformation agency contains agents specialized for different transformation families. The Movement agent proposes translations, gravity, sliding. The Color agent proposes recoloring, swapping, filling. The Structure agent proposes connecting, splitting, outlining. The Scaling agent proposes upscaling, downscaling, tiling.

The repair agency contains agents specialized for fixing near-miss solutions. When a candidate solution is close but not exact, these agents propose refinements. The Pixel Fix agent corrects single-cell errors. The Region Fix agent adjusts region-level properties. The Sequence Fix agent modifies the order of operations.

The meta agency coordinates the others. The Compass agent provides high-level direction. The Confidence agent allocates attention and resources. The Backtrack agent detects dead ends and initiates recovery.

These agents do not simply vote. They synchronize through a mechanism inspired by Kuramoto oscillators in physics. Each agent has a phase (a position in a cycle) and a frequency (a rate of oscillation). Agents that agree tend to synchronize—their phases align. Agents that disagree tend to desynchronize—their phases drift apart. When phases align, the system has reached consensus; when they are spread, the system is still deliberating.

This mechanism enables emergent consensus without explicit voting. The agents do not need to communicate their preferences directly. Consensus emerges from the dynamics of coupled oscillation. And when agents strongly disagree—when the dynamics cannot achieve synchronization—the system recognizes the ambiguity rather than forcing a spurious decision.

### The Censor Network

One of the most important learning mechanisms in the system is negative learning—learning what NOT to do. The Censor Network implements this by recording context-primitive pairs that have led to failure.

When a primitive fails in a context, the failure is recorded. If the same (context, primitive) pair fails repeatedly, a censor is created that suppresses that primitive in that context. The censor does not prevent the primitive from being tried; it deprioritizes it, pushing it down in the search order.

This mechanism has several important properties. It is context-sensitive: a primitive that fails for rotation tasks might succeed for color tasks, and the censor only applies to the failure context. It is gradual: censors have strengths that increase with repeated failure and decay with time. It is reversible: censors fade if not reinforced, allowing the system to retry approaches that might now work due to other changes.

The censor network provides O(1) lookup during synthesis. Given a context, the system can immediately retrieve all censored primitives and their suppression strengths. This makes negative learning extremely cheap to apply.

The theoretical significance of the censor network is that it implements a form of constraint learning. Each censor is a constraint: "in this context, this primitive is unlikely to work." The accumulation of censors narrows the search space, and the narrowing is grounded in actual experience rather than a priori assumptions.

### Story Templates

Humans do not describe ARC solutions in terms of primitives; they describe them in terms of stories. "The blue shapes fall down." "The pattern repeats to fill the space." "The interior gets filled in." These narrative descriptions are not mere post-hoc explanations; they guide the reasoning process.

The Story Network implements this by maintaining a library of story templates—abstract descriptions of transformation patterns that can be matched against new tasks. Each template has trigger features (perceptual conditions that activate it), a plot (the sequence of abstract steps), variations (concrete implementations), and anti-patterns (conditions that should suppress it).

The built-in stories include canonical patterns: Containment Fill (interior regions get filled), Symmetry Completion (partial symmetry is completed), Gravity Drop (objects fall until blocked), Color Mapping (colors are systematically replaced), Pattern Tiling (a pattern is replicated). These stories were not learned from ARC tasks; they were derived from the physics priors that the system embeds—the same priors that children bring to visual reasoning.

When a story matches a task, it guides synthesis through four phases: PERCEIVE (focus attention on story-relevant features), IDENTIFY (assign perceptual features to story roles), TRANSFORM (apply the story's plot), VERIFY (check that results match story expectations). This guidance dramatically narrows the search space; instead of considering all primitives, the system considers only those relevant to the matched story.

---

## Part VI: Learning Without Training

### The Compositional Imperative

The ARC system acquires knowledge through learning, not training. This distinction is crucial. Training, in the neural network sense, involves gradient descent over weights: compute a loss, backpropagate, update parameters. The result is opaque weight matrices that encode patterns in ways that are difficult to inspect or modify.

Learning, in the ARC sense, involves explicit knowledge acquisition. When a solution is found, it is stored as a decomposed sequence of primitives—inspectable, modifiable, verifiable. When a failure occurs, the context is recorded in the censor network. When patterns co-occur in successful solutions, they are captured in K-lines. When a novel combination solves a task that matches no existing story, a new story template is created.

This compositional approach is fundamental, not incidental. If solutions were stored as black-box functions—procedures that transform input to output without revealing their internal structure—the learning networks would have nothing to work with. The sequence network learns which primitives tend to follow which; it cannot learn from functions. The K-lines store which primitives tend to co-occur; they cannot index into functions. The story network matches decompositions to narrative templates; there is no decomposition in a function.

The compositional imperative constrains what the system can learn. It cannot create task-specific black-box solutions that work perfectly on one task but contribute nothing to future reasoning. Every solution must be expressed in the vocabulary of primitives, and every solution therefore contributes to the growing knowledge base.

This constraint is essential to the iterative architecture described in Part VII-B. If solutions were opaque functions, they could not be encoded as HDC signatures, could not serve as basis vectors, could not be decomposed into reusable fragments. The compositional structure is what enables a solved program to become a "super-primitive"—a transformation lens that can be retrieved by similarity and adapted to novel contexts. Black-box solutions would be dead ends; compositional solutions are building blocks.

This is the trade-off at the heart of the architecture: flexibility for transparency, approximation for precision. The system may fail to solve tasks that could be solved by ad-hoc functions. But every task it does solve makes it slightly smarter, and these improvements compound.

### Teaching, Not Training

The ARC system acquires knowledge through teaching, not training. This terminological distinction reflects a deep architectural difference.

**Training (the neural paradigm):**
- Compute a loss function over predictions and targets
- Backpropagate gradients through network weights
- Update weights by gradient descent
- Repeat for millions of examples
- Result: opaque weight matrices that encode patterns implicitly

**Teaching (the ARC paradigm):**
- Present a task and observe the system's attempt
- If successful: crystallize the solution as explicit, inspectable knowledge
- If failed: record the failure context for negative learning
- Update associations between contexts and successful approaches
- Result: transparent knowledge structures that encode patterns explicitly

The distinction is not merely terminological. It has concrete implications:

**Inspectability**: A trained neural network cannot explain why it made a prediction. The explanation would require interpreting millions of floating-point weights, which is intractable. A taught ARC system can explain every solution: "I detected rotation in the delta, retrieved a similar solved task, adapted the program, verified on all pairs."

**Modifiability**: A trained network cannot have specific knowledge added or removed. Modifying weights directly produces unpredictable effects; retraining is required. A taught ARC system can have knowledge added (new primitives, new story templates) or removed (censored patterns, deprecated solutions) with predictable effects.

**Efficiency**: Training requires massive data and compute—millions of examples, billions of gradient steps. Teaching requires only enough examples to crystallize the relevant patterns—dozens to hundreds of tasks, each processed once.

**Incrementality**: Training is typically done in a single phase, after which the model is frozen or requires expensive retraining. Teaching is inherently incremental—each new task potentially adds to the knowledge base, and the system improves continuously.

The word "teaching" is chosen deliberately. What happens when a human teacher instructs a student? The teacher presents examples. The student attempts to solve them. Success is reinforced; failure is analyzed. Gradually, the student builds up explicit knowledge: rules, patterns, strategies.

This is what the ARC system does. The teaching loop presents tasks. The system attempts solutions. Success crystallizes into the lexicon; failure is recorded in the censor network. Gradually, the system builds up explicit knowledge: transformation patterns, failure contexts, narrative templates.

No gradients are computed. No weights are updated. Knowledge is acquired through structured experience, stored in transparent form, and applied through interpretable mechanisms.

This is teaching, not training.

### The Tier Hierarchy

Solutions in the ARC system are not flat sequences of primitives; they are organized into tiers of abstraction. This hierarchy captures the structure of visual reasoning, from low-level atomic operations to high-level narrative patterns.

At the bottom are Modifiers (Tier -1): parameters that control how other operations execute. Direction, iteration mode, stop condition—these are the adverbs of the visual grammar, modifying the verbs that actually perform transformations.

Above modifiers are Perceptions (Tier 0): operations that extract structure from grids without changing them. Detect objects, find symmetry, identify colors—these are the nouns of the visual grammar, naming the elements that will be transformed.

Selectors (Tier 0.5) filter the perceived elements: keep only the largest object, select pixels of a certain color, identify interior regions. These narrow the scope of subsequent operations.

Roles (Tier 0.75) assign functional designations: this object is mobile (it will move), this region is an anchor (it will block movement), this color is the source (it will be changed). Roles connect perceptions to transformations.

Atomic transforms (Tier 1) are the actual operations: rotate, recolor, translate, fill. These are the verbs of the visual grammar, performing the changes that distinguish input from output.

Forces (Tier 1.5) are higher-order dynamics: gravity, attraction, repulsion. These generate movement according to physical-like rules, applying atomic transforms repeatedly until some condition is met.

Combinators (Tier 2) orchestrate multiple operations: foreach (apply to each element), until_stable (repeat until no change), compose (chain operations). These provide control flow, the syntax that organizes verbs into sentences.

Narratives (Tier 3) are complete solution patterns: "Gravity Drop All Objects," "Fill Interior Regions," "Complete Symmetry." These are the crystallized stories that guide future reasoning.

This hierarchy enables transfer learning at the appropriate level of abstraction. If a new task involves attraction instead of gravity, only the Force tier changes; the Perceptions, Roles, Combinators, and even the broad Narrative structure can remain the same. The compositional structure localizes change.

### The Two-Tiered Decay

Knowledge in the system is not permanent. Weights decay over time, ensuring that old knowledge does not crowd out new knowledge. But the decay is structured to balance responsiveness with stability.

The first tier is exponential decay: recent knowledge weakens rapidly, with a multiplier of 0.97 per epoch. This ensures that recent patterns—which might be noise or might reflect temporary context—do not immediately become entrenched. Knowledge must prove its value through repeated application.

The second tier is linear decay: once knowledge reaches a certain age and strength, it transitions to slow linear decay at 0.001 per 10 epochs. This preserves established, proven patterns while still allowing gradual adaptation.

The hard floor at 0.4 ensures that knowledge never completely disappears. A solution that worked once should always be available for retrieval, even if it hasn't been used in many epochs. Rare-but-valid patterns are preserved indefinitely.

This two-tiered system mirrors the memory systems of biological minds, which have different dynamics for short-term and long-term storage. Recent experiences are volatile; consolidated memories are stable. The ARC system implements an analog of this structure.

---

## Part VII: The Holographic Search

### Elimination Before Enumeration

The central computational insight of the ARC system is that elimination is more powerful than enumeration. A naive approach to program synthesis would enumerate possible programs—all sequences of primitives up to some length—and test each against the training examples. This is intractable; even with just 200 primitives, 5-step programs number in the quadrillions.

The holographic approach inverts this. Instead of enumerating possibilities and testing each, it computes constraints from the evidence and eliminates impossible families before any testing begins. The delta encoding reveals which transformation families are relevant. The OTP elimination removes families with zero activity. The Scale×Lens discrimination focuses attention on active perceptual dimensions. The censor network suppresses approaches that have failed in similar contexts. The story templates prioritize approaches that match recognizable patterns.

By the time actual synthesis begins—actually trying primitive sequences—the search space has been narrowed from quadrillions to hundreds or thousands. This is not a constant-factor improvement; it is a qualitative change in the tractability of the problem.

### The Critical Distinction: Hard Constraints vs. Soft Scores

The theoretical power of the holographic approach depends entirely on how constraints are enforced. This distinction is subtle but fundamental:

**Hard Constraints (Theory Requirement)**:
- OTP bank zeros mean **categorical elimination**—primitives from that family are not candidates
- Cross-pair intersection **vetoes** any primitive that fails any training pair
- Scale×Lens routing **gates** which synthesis paths are even attempted
- Argument inference from perception **locks** computed values that synthesis must honor

**Soft Scores (Implementation Risk)**:
- OTP bank zeros treated as "low evidence" in a scoring function
- Cross-pair constraints averaged together, allowing contradictions to blur
- Scale×Lens treated as a heuristic that synthesis can override
- Argument inference treated as suggestions that search can explore around

When constraints are enforced softly, the Monty Hall effect breaks down. The multiplicative narrowing becomes additive. The search space that should have been pruned exponentially remains linear. The system explores branches that the holographic answer space has already ruled out.

**The alignment imperative**: Every constraint-generating component must emit hard eliminations, not soft scores. The constraint ledger must accumulate these eliminations. Synthesis must respect the ledger unconditionally.

### The Constraint Ledger Architecture

To ensure proper constraint enforcement, the system requires a unified **Constraint Ledger** that accumulates all hard constraints before synthesis begins:

```
ConstraintLedger:
    active_banks: Set[int]        # OTP banks with non-zero activity
    prohibited_banks: Set[int]    # OTP banks with definitive zeros
    scale_discrimination: Scale   # Dominant scale (PIXEL/LOCAL/REGIONAL/GLOBAL)
    lens_discrimination: Lens     # Dominant lens (COLOR/SHAPE/TOPOLOGY/etc.)
    focus_bbox: Optional[BBox]    # Spatial region where transformation occurs
    inferred_args: Dict[str, Any] # Tier -1 locked arguments from perception
    vetoed_primitives: Set[str]   # Primitives eliminated by cross-pair intersection
```

The ledger is built during DETECT and flows through every subsequent stage. No candidate generation—lexicon lookup, tier synthesis, holographic search, or repair—may propose primitives that violate the ledger. This is the implementation of "elimination before enumeration."

### Cross-Pair Constraint Intersection

A critical implementation detail: constraints must be **intersected** across training pairs, not averaged.

Consider a task with three training pairs. Pair 1 suggests the transformation involves color change. Pair 2 confirms color change and adds evidence of movement. Pair 3 shows color change and movement but eliminates rotation.

**Correct (Intersection)**:
- Color change: Required (all pairs show it)
- Movement: Required (pairs 2-3 show it, pair 1 is compatible)
- Rotation: Eliminated (pair 3 contradicts)
- Result: Search only color-change + movement primitives

**Incorrect (Averaging)**:
- Color change: High score (3/3 pairs)
- Movement: Medium score (2/3 pairs)
- Rotation: Low score (1/3 pairs contradicts)
- Result: Search still includes rotation candidates with low priority

The averaging approach allows false positives because contradictions are blurred into low scores rather than hard vetoes. The intersection approach preserves the "typed zero" effect—if any pair eliminates a family, that family is gone.

### Argument Inference as Tier -1

The tier hierarchy places Modifiers at Tier -1, but there is a deeper layer that precedes even modifiers: **computed arguments from perceptual analysis**.

Traditional program synthesis treats arguments as search parameters. The system tries `rotate(90)`, then `rotate(180)`, then `rotate(270)`. This is wasteful when perception already knows the answer.

Argument Inference as Tier -1 means:
1. **Motion vectors**: If objects have moved between input and output, detect the displacement vector directly
2. **Color mappings**: If colors have changed systematically, detect the mapping function directly
3. **Scale factors**: If the grid has scaled, compute the factor from dimension ratios
4. **Symmetry axes**: If symmetry exists, detect the axis orientation directly
5. **Containment boundaries**: If fill operations are needed, detect the container boundaries

These inferred arguments are not "hints" or "priors"—they are **locked values** that synthesis must honor. When perception determines that objects moved by (dy=1, dx=0), synthesis does not search over translation vectors; it uses the detected value.

This aligns with the CLAUDE.md principle of "vector arguments as modulators." The perception layer computes values; the synthesis layer composes primitives using those values. The computation happens once, in perception, not repeatedly in search.

### The Gradient Field

The narrowed search space is not flat; it has structure. Some primitive sequences are more likely than others, not because they were specified as such but because they are consistent with more evidence. The transition weights from the sequence network provide a prior over what follows what. The K-line activations provide evidence about what co-occurs with what. The story template matches provide narrative expectations. The family hologram alignments provide categorical compatibility.

These signals combine into a gradient field over the solution space. Each candidate sequence has a score: how compatible is it with all available evidence? The search follows the gradient, moving from lower-scoring to higher-scoring candidates.

This is gradient descent without backpropagation. The gradients are not computed by differentiating a loss function through layers of weights; they are computed by accumulating compatibility scores across evidence sources. The learning networks provide the scoring function; the search follows the function's gradient.

### Residual Delta Synthesis for Near-Misses

When a candidate achieves high but imperfect accuracy (75-99%), the system has found something close to the answer. The traditional approach is to search for better candidates. The holographic approach is more elegant: synthesize the residual.

A near-miss at 90% accuracy means the candidate program produces output that is 90% correct. The remaining 10% is the **residual delta**—the transformation still needed to reach the correct output. Instead of searching for a completely different program, we can:

1. Compute the residual: `residual = expected_output - candidate_output`
2. Encode the residual as a mini-delta
3. Perform single-primitive synthesis on the residual
4. If a repair primitive is found, append it to the original program

This is "gradient navigation" in the holographic space. The near-miss tells us we are close; the residual tells us which direction to move. A single repair step (or at most two) should close the gap.

The key insight is that repair should be **additive**, not **replacement**. The near-miss program did most of the work correctly. We preserve that work and add the missing piece. This is far more efficient than re-searching from scratch, and it respects the compositional structure of solutions.

### Focus Window as Mandatory Routing

Scale×Lens discrimination identifies not just what kind of transformation is occurring, but where it is occurring. When the transformation is localized—objects moving within a larger grid, a region being filled within a boundary—the focus window identifies the active region.

**The implementation requirement**: Focus window must be **routing**, not a heuristic.

When Scale×Lens indicates:
- REGIONAL scale with shrinking output: Force extraction first
- LOCAL scale with localized delta: Constrain synthesis to focus bbox
- GLOBAL scale with full-grid change: Allow full-grid operations

If the focus window shows that only a 5×5 region of a 20×20 grid is changing, synthesis should:
1. Extract the focus region
2. Solve the transformation on the extracted region
3. Re-embed the result

This is not a "hint" that helps search—it is a **required preprocessing step**. Attempting full-grid synthesis when the transformation is localized wastes search budget on impossible candidates (primitives that operate on the full grid when only a region should change).

The focus window also enables argument inference. If objects are contained within specific boundaries, those boundaries provide the `bbox` arguments for extraction primitives. If colors are concentrated in specific regions, those regions provide the `mask` arguments for selective operations.

### The Crystallization Moment

When a candidate sequence produces output that matches the expected output for all training examples, the system has found a solution. But finding is not the end; it is the beginning of crystallization.

The solution is decomposed into its tier structure: what perceptions were performed, what roles were assigned, what transforms were applied, what control flow was used. This decomposition is stored in the lexicon with its HDC signature—the bundled encoding of delta, direct features, and primitive sequence.

The learning networks are updated. The sequence network strengthens the transitions that appeared in the solution. The K-lines record the co-occurrence pattern. The story network checks for template matches; if a match is found, the template is reinforced; if not, a new template may be created.

Future tasks that produce similar signatures can retrieve this solution and adapt it. The holographic space gains a new reference point. The search gradient in that region of the space is now shaped by this crystallized experience.

This is cumulative intelligence: each solved task makes the system slightly smarter, and the improvements persist across sessions through the explicit storage of structured knowledge.

**Crucially, this crystallized solution is now a super-primitive**—a reusable transformation lens that can be retrieved and adapted for future tasks. The HDC signature of the program captures not just which primitives were used, but what class of transformation the program represents. This signature becomes a basis vector in the solution manifold. Part VII-B elaborates this point: the lexicon is not a lookup table but a growing basis for the transformation space, and as the basis grows, the system's effective search complexity decreases.

### Crystallization Integrity Requirements

Not every "solution" should be crystallized. The system must maintain strict integrity requirements:

1. **Verified**: The program produces exact output for all training pairs
2. **Normalized**: The program is in canonical format with consistent argument naming
3. **Replay-verified**: A fresh executor instance (no cached state) reproduces the result
4. **Compositionaly sound**: The program uses only registered primitives in proper sequence

Solutions that fail any of these checks should be routed differently:
- Near-misses (high accuracy but not 100%) → Near-miss store for repair analysis
- Normalization failures → Logged with residual signature for diagnostic review
- Replay failures → Flagged as potential executor state corruption

The lexicon and hub-spoke system must **always receive the same verified program** that passed execution. This prevents drift between what is stored and what actually works.

### The Uniformity Guarantee

The verification oracle in the ARC system is not a heuristic. It is a mathematical guarantee.

ARC tasks provide multiple training pairs: input₁→output₁, input₂→output₂, input₃→output₃. A candidate program P is verified by checking:
```
P(input₁) = output₁  AND
P(input₂) = output₂  AND
P(input₃) = output₃
```

If P satisfies all pairs, it has passed the uniformity constraint. This constraint is the difference between overfitting and generalization.

**Why uniformity implies generalization:**

Consider what it would mean for a program to satisfy multiple diverse pairs by accident. The program would need to:
- Produce the exact correct output for input₁ (a specific grid)
- Produce the exact correct output for input₂ (a different specific grid)
- Produce the exact correct output for input₃ (yet another specific grid)

The probability of a wrong program accidentally satisfying even two diverse pairs is vanishingly small. ARC inputs are diverse by design—they vary in size, color distribution, object arrangement. A program that maps all of them to their correct outputs has captured the *rule*, not a coincidence.

This is why ARC uses multiple training pairs. Each additional pair exponentially reduces the probability of false positives. By the time a program satisfies 3-4 diverse pairs, it has almost certainly captured the underlying transformation.

**The contrast with neural approaches:**

Neural networks optimize a loss function that measures average error across training examples. A network can achieve low loss while making errors on individual examples. The optimization target is statistical fit, not exact satisfaction.

The ARC system requires exact satisfaction. 99% accuracy on training pairs is failure. Only 100% passes verification. This binary criterion—either the program works on all pairs or it doesn't—is what makes the uniformity constraint a guarantee rather than a heuristic.

**Implications for crystallization:**

When a program is crystallized into the lexicon, it carries the uniformity guarantee with it. The program is not "probably correct" or "usually works." It is verified to produce exact outputs for all training examples. This verified status is what makes crystallized solutions trustworthy as super-primitives for future tasks.

The lexicon is not a collection of guesses. It is a library of proven transformations.

---

## Part VII-A: Alignment Metrics

### Proving the Theory is Implemented

The gap between theoretical elegance and implementation reality is where systems fail. The following metrics provide evidence that the holographic theory is actually being enforced:

**1. Elimination Efficacy**
- Metric: Percentage of primitive families pruned by OTP zero banks per task
- Target: >40% on most tasks (some banks should always be zero)
- Failure mode: If elimination is consistently <20%, OTP is being used as soft scoring

**2. Constraint Consistency**
- Metric: Fraction of constraints that survive intersection across all training pairs
- Target: >80% (most constraints should be consistent)
- Failure mode: If many constraints fail intersection, encoding may be noisy or pairs may be contradictory

**3. Argument Inference Coverage**
- Metric: Percentage of tasks with inferred motion/color/scale parameters
- Target: >30% (many tasks have detectable patterns)
- Failure mode: If <10%, perception layer is not extracting actionable features

**4. Residual Synthesis Success Rate**
- Metric: Percentage of near-misses successfully repaired by residual synthesis
- Target: >30% (simple residuals should be solvable)
- Failure mode: If <10%, repair is re-searching instead of targeting residuals

**5. Replay Verification Rate**
- Metric: Percentage of stored solutions that pass replay verification
- Target: 100% (no exceptions)
- Failure mode: Any replay failure indicates crystallization integrity breach

**6. Stage Contribution Ratio**
- Metric: Solutions found per stage vs. candidates generated per stage
- Target: Early stages (DETECT, LEXICON) should have high contribution ratio
- Failure mode: If most solutions come from exhaustive TIER/HOLO search, constraints aren't narrowing effectively

---

## Part VII-B: The Iterative Architecture — Solutions as Transformation Lenses

### The Central Claim

This section articulates what is perhaps the most important theoretical claim of the holographic answer space, and the one most likely to be underestimated: **a solved task is not merely an answer—it is a reusable transformation lens**.

When a program like `[extract_region → rot90 → recolor → gravity]` solves a task, the system does not simply store "task X maps to program Y." It encodes the program's HDC signature—a vector that captures *what class of transformation this program represents* in delta space. This signature becomes a point in the holographic answer space, and that point exerts influence on future searches.

This is the key insight: **the lexicon is not a lookup table. It is a growing basis for the solution manifold.**

### Crystallized Solutions as Super-Primitives

Consider the primitive library. The canonical vocabulary currently contains ~275 atomic operations: `rotate`, `fill`, `gravity`, `recolor`, and so on. Each primitive spans a direction in transformation space. When we search for a 3-step solution, we are searching through O(275³) ≈ 20.8 million combinations. For a 5-step solution, O(275⁵) ≈ 1.6 trillion. This is the curse of compositionality.

Now consider a crystallized solution. The program `[detect_objects → foreach → gravity → recolor]` is a 4-step sequence that has been verified to work. Its HDC signature encodes not the individual primitives but the *composite transformation*—what kind of delta it produces, which banks are active, what perceptual features it requires.

This crystallized solution functions as a **super-primitive**: a single unit that spans a 4-step subspace of the solution manifold. When a new task arrives with a similar delta signature, the system does not need to search through 275⁴ combinations. It can retrieve the super-primitive directly and ask: "Does this (or an adaptation of it) solve the new task?"

The lexicon thus performs **dimensionality reduction over the program space**. Instead of searching through primitives^N for an N-step solution, we search through super-primitives^M where each super-primitive is an already-validated composition, and M << N for most novel tasks.

### The Basis Vector Interpretation

The solution space for ARC transformations has some intrinsic dimensionality—the actual complexity of transformations that appear in the benchmark. This dimensionality is unknown but finite. The primitive library spans this space at the atomic level, providing complete coverage but requiring exponential search.

Each crystallized solution adds a **basis vector** to a more efficient representation of this space. The basis vector is not the program itself but its HDC signature—the direction in transformation space that this program represents.

As the lexicon grows, we are not merely adding points to a database. We are adding basis vectors for regions of the solution manifold. The span of these basis vectors covers an increasing fraction of the transformation space. Eventually, novel tasks fall within this span, and "solving" transforms from "searching through primitives" to "recognizing which linear combination of known solutions applies."

This is the iterative architecture: each solved task makes future tasks easier, not through pattern matching on surface features, but through **geometric coverage of the transformation manifold**.

### The Compositional Smoothness Assumption

This architecture rests on a crucial assumption: **ARC transformations are compositionally smooth**. That is, similar deltas imply similar programs.

If a new task's delta signature is close to the signature of `[extract → gravity → recolor]`, then the new task probably requires something like extraction, then gravity, then recoloring. The primitives might differ in arguments (different extraction region, different color mapping), but the structure transfers.

This assumption could fail. Some tasks might have delta signatures that are misleadingly similar to known solutions but require fundamentally different approaches. The delta encoding might not capture the relevant structure, or two transformations might look similar in HDC space while requiring opposite primitives.

But this is precisely what the learning networks are designed to handle.

### The Censor Network as False-Match Suppression

When compositional smoothness fails—when a retrieved super-primitive consistently fails on tasks with similar signatures—the censor network learns to suppress that retrieval.

The censor records (context, primitive) pairs that have led to failure. In the iterative architecture, "primitive" extends to "super-primitive": if the solution `[extract → gravity → recolor]` fails on tasks with a particular signature pattern, a censor is created that deprioritizes this super-primitive in that context.

This is negative learning at the super-primitive level. The censor network does not just learn "don't try `rotate` for color-change tasks." It learns "don't try the `gravity-drop-and-recolor` super-primitive for tasks that look like X but are actually Y."

The censor network makes the compositional smoothness assumption tractable. We do not require the assumption to hold universally—only that failures are learnable and that the learning converges faster than the growth of misleading cases.

### Fragment Retrieval and Composition

The super-primitive concept extends naturally to **program fragments**. A full solution might be `[A → B → C → D → E]`, but this can be decomposed into fragments:
- Prefix `[A → B]` (how the solution starts)
- Suffix `[D → E]` (how the solution ends)
- Chunk `[B → C → D]` (a reusable middle section)

Each fragment has its own HDC signature, capturing what class of partial transformation it represents. The fragment library grows alongside the solution lexicon, providing basis vectors at multiple granularities.

When a novel task arrives, the system can ask:
1. Does any complete solution match? (Lexicon retrieval)
2. Does any known prefix + suffix combination work? (Fragment composition)
3. Does any known chunk fit as part of a new solution? (Fragment insertion)

This hierarchical retrieval is the "stacking lenses" metaphor made operational. Each lens (fragment) resolves part of the delta. Stack the right lenses, and the full transformation emerges.

### The Color-Filter Analogy

Imagine a painting with a hidden message encoded in specific color channels. To read the message, you need the right combination of color-filtering lenses. Each lens removes some noise and reveals some signal. The wrong lens reveals nothing; the right combination reveals everything.

The holographic answer space works similarly:
- The "painting" is the delta between input and output
- Each "lens" is a crystallized program fragment with a specific HDC signature
- "Filtering" is the dot-product similarity that measures alignment
- The "hidden message" is the program that transforms input to output

When the system has solved enough tasks, it has accumulated enough lenses. Novel tasks—even complex ones requiring 5, 7, or 10 steps—become readable because they can be decomposed into combinations of known lenses.

The system is not memorizing task-solution pairs. It is building a library of transformation lenses, each with a characteristic signature, that can be combined to resolve novel transformations.

But the metaphor raises a crucial question: *how* are the lenses actually combined? What mechanism takes multiple similar solutions and extracts their collective structure? The "Holographic Sequence Resolver" section below provides the answer—it is the operational core that transforms the lens metaphor from poetic description into computational reality.

### From Exponential to Polynomial

The practical consequence of this architecture is a transition from exponential to polynomial search complexity as the lexicon grows.

**Early phase (sparse lexicon)**:
- Most tasks require primitive-level search
- Search complexity: O(primitives^depth)
- Each solution adds one basis vector

**Middle phase (moderate lexicon)**:
- Many tasks can be solved by adapting known solutions
- Some tasks solved by fragment composition
- Search complexity: O(solutions × adaptation_cost)
- Basis vectors begin to span common transformation patterns

**Mature phase (dense lexicon)**:
- Most tasks fall within span of existing basis vectors
- Novel tasks decompose into known fragments
- Search complexity: O(fragments^2) for two-fragment compositions
- "Solving" becomes "recognition" for tasks within the span

This is the scaling promise of the holographic approach: as the system learns, it does not merely accumulate solutions—it accumulates **basis vectors that make future search cheaper**.

### The Linear Combination Principle

In the mature phase, solving a novel task is analogous to expressing a new vector as a linear combination of basis vectors.

Given a task with delta signature D, and a lexicon of solutions with signatures S₁, S₂, ..., Sₙ, the question becomes: can D be approximated as a combination of the Sᵢ?

In HDC terms, this is multi-query retrieval:
1. Find the Sᵢ with highest dot product to D (primary match)
2. Compute residual: D' = D - project(D onto Sᵢ)
3. Find the Sⱼ with highest dot product to D' (secondary match)
4. Continue until residual is small or no matches remain

If the residual becomes negligible, the task can be solved by composing the matched fragments. If the residual remains large, the task requires primitive-level synthesis for the unspanned component—but only for that component, not for the entire transformation.

This is "solving by recognition": identifying which known transformation patterns combine to produce the novel delta.

But this description remains abstract. *How* does the system actually perform this recognition? What mechanism converts a set of similarity scores into actionable synthesis constraints? The multi-query retrieval algorithm sketched above describes the *what* but not the *how*. The following section provides the operational answer.

### The Holographic Sequence Resolver

The theoretical claim that crystallized solutions function as "lenses" requires a mechanism for actually using those lenses. This mechanism is the **Holographic Sequence Resolver**—the component that transforms similarity signals from multiple retrieved solutions into a structured hypothesis about the current task's decomposition.

#### The Core Insight: Collective Pattern Analysis

The naive approach to using a lexicon is template matching: retrieve similar solutions one by one, try each in order, hope one works. This approach fails to exploit the most valuable property of the holographic representation—that the *collective pattern* across similar solutions encodes structural information that no individual solution contains.

Consider a novel task T with delta signature D. The lexicon contains 50 solutions with varying similarity to D. The naive approach ranks them by similarity and tries the top-5 sequentially. But this ignores crucial information: what do those 50 solutions have *in common*? Where do they *diverge*?

If 48 of 50 similar solutions begin with `detect_objects`, that near-unanimity is a strong signal—the novel task probably begins with `detect_objects`. If position 3 shows high variance (20 different primitives across 50 solutions), that variance is also a signal—position 3 is where the solutions diverge, and the novel task's specific requirements will determine the choice.

The holographic sequence resolver extracts this collective structure.

#### Position-Bound vs. Bag Encoding

The resolver uses two complementary encodings of crystallized solutions:

**Position-bound encoding** preserves order. Each primitive is bound to its position index:
```
Program: [A → B → C]
Position-bound: bundle(bind(A, pos_0), bind(B, pos_1), bind(C, pos_2))
```

This encoding supports queries like "what primitives typically appear at position 2 in similar solutions?" The binding operation (multiplication by a position vector) creates distinct signatures for the same primitive at different positions.

**Bag encoding** ignores order. All primitives are bundled without position binding:
```
Program: [A → B → C]
Bag: bundle(A, B, C)
```

This encoding supports queries like "what primitives typically appear *somewhere* in similar solutions?" Bag similarity identifies family membership without constraining structure.

The resolver queries with both encodings. Position-bound similarity identifies structural patterns (what goes where). Bag similarity identifies primitive vocabulary (what primitives are likely involved at all).

#### Bank Fingerprinting

Beyond primitive-level encoding, each crystallized solution has an 8-bank activation fingerprint: which OTP banks were active in the solution's delta.
```
Solution S solves task with delta D_S
Bank fingerprint: [0.8, 0.0, 0.2, 0.0, 0.9, 0.1, 0.0, 0.3]
                   MOV  ROT  SCL  CRE  COL  STR  CND  CMP
```

The fingerprint captures the transformation's categorical signature independent of specific primitives. Two solutions with similar fingerprints operate in the same region of transformation space, even if they use different primitives.

Bank fingerprint similarity provides a third retrieval signal, complementing position-bound and bag similarity.

#### Multi-Signal Retrieval

The resolver combines all three similarity signals:
```
similarity(query, solution) =
    w_seq × seq_similarity(query, solution.position_bound) +
    w_bag × bag_similarity(query, solution.bag) +
    w_bank × bank_similarity(query.fingerprint, solution.fingerprint)
```

The weights (w_seq, w_bag, w_bank) are tunable, but typical values emphasize sequential structure while using bag and bank as supporting signals:
```
w_seq = 0.5   # Position structure matters most
w_bag = 0.3   # Primitive vocabulary matters
w_bank = 0.2  # Categorical family matters
```

Multi-signal retrieval finds solutions that are similar in structure (seq), vocabulary (bag), and transformation category (bank). Solutions scoring high on all three signals are strong matches; solutions scoring high on only one signal are weaker but still informative.

#### Weighted Alignment

Retrieved solutions have varying lengths and structures. A 3-step solution and a 5-step solution cannot be directly compared position-by-position. The resolver performs **weighted sequence alignment** (analogous to Needham-Wunsch in bioinformatics) to align retrieved solutions into a common frame.
```
Solution 1: [A → B → C]
Solution 2: [A → X → B → C]
Solution 3: [A → B → Y → C]

Aligned:
Position:    0    1    2    3
Solution 1:  A    B    -    C
Solution 2:  A    X    B    C
Solution 3:  A    B    Y    C
```

Gaps (indicated by `-`) represent positions where a solution lacks a primitive that others have. The alignment maximizes primitive agreement across positions while allowing for insertions and deletions.

Each aligned position now contains a distribution over primitives (including gap), weighted by the similarity scores of the contributing solutions.

#### Slot-Wise Consensus

After alignment, each position (slot) has a weighted distribution over primitives:
```
Position 0: {A: 0.95, B: 0.03, other: 0.02}  → High consensus (A)
Position 1: {B: 0.45, X: 0.35, Y: 0.15, other: 0.05} → Low consensus
Position 2: {B: 0.40, Y: 0.30, gap: 0.25, other: 0.05} → Low consensus
Position 3: {C: 0.90, other: 0.10} → High consensus (C)
```

The **entropy** of each slot's distribution measures consensus:
- Low entropy = high consensus = the slot is constrained
- High entropy = low consensus = the slot is uncertain

Slots with entropy below a threshold become **hard constraints**: the primitive is fixed. Slots with entropy above the threshold become **soft constraints**: multiple primitives are candidates.
```
Position 0: HARD → A (entropy 0.15 < threshold 0.5)
Position 1: SOFT → {B, X, Y} (entropy 1.2 > threshold 0.5)
Position 2: SOFT → {B, Y, gap} (entropy 1.1 > threshold 0.5)
Position 3: HARD → C (entropy 0.25 < threshold 0.5)
```

#### Constrained Search

The slot-wise consensus converts the open-ended synthesis problem into a **constrained search** problem:
```
Without resolver:
  Search space: all primitives^all_positions = huge

With resolver:
  Position 0: fixed (A)
  Position 1: 3 candidates
  Position 2: 3 candidates (including gap)
  Position 3: fixed (C)
  Search space: 1 × 3 × 3 × 1 = 9 candidates
```

The resolver has transformed exponential search into enumeration of a small candidate set. Each candidate is a specific instantiation of the soft slots, with hard slots already determined.

The search evaluates candidates in order of their consensus-weighted probability:
1. `[A → B → B → C]` (highest probability assignment)
2. `[A → B → Y → C]`
3. `[A → X → B → C]`
4. ... (remaining combinations)

Most tasks are solved by the first few candidates. The resolver's consensus mechanism has identified the most likely structure; search merely confirms which specific instantiation is correct.

#### Integration with the Constraint Ledger

The resolver's output integrates with the constraint ledger:
```
Constraint Ledger (after resolver):
  hard_positions: {0: A, 3: C}
  soft_positions: {1: [B, X, Y], 2: [B, Y, gap]}
  estimated_length: 3-4 steps
  bank_constraints: [from OTP elimination]
  arg_constraints: [from Tier -1 perception]
```

The synthesis engine receives this ledger and:
1. Never considers primitives at hard positions other than the fixed choice
2. Only considers the listed candidates at soft positions
3. Explores gap/no-gap variations at positions where gap is a candidate
4. Applies OTP and argument constraints as additional filters

The ledger accumulates constraints from multiple sources (OTP, perception, resolver), and synthesis respects all of them. The resolver's contribution is positional structure—knowing not just *what* primitives are likely but *where* they likely appear.

#### The Lens Metaphor Operationalized

The holographic sequence resolver is the operational meaning of "solutions as lenses":

- Each crystallized solution is a **lens** with a characteristic signature
- Retrieving similar solutions is **collecting relevant lenses**
- Alignment is **stacking lenses** to find their common focal point
- Consensus extraction is **seeing what the stacked lenses reveal**
- Constrained search is **examining the revealed image** to find the exact solution

A single lens (one retrieved solution) provides a blurry image—it might be right, or it might be misleadingly similar. Multiple lenses (many retrieved solutions), properly aligned, produce a sharp image—the collective pattern reveals structure that no individual solution contains.

This is the holographic principle in action: information about the solution is distributed across the lexicon, and the resolver integrates that distributed information into a coherent hypothesis.

#### Failure Modes and Recovery

The resolver can fail in two ways:

**Sparse retrieval**: Too few similar solutions exist in the lexicon. The consensus distributions are based on insufficient evidence, and the "hard" constraints may be wrong.

*Recovery*: When retrieval returns fewer than N solutions (e.g., N=5), the resolver reduces its confidence. Hard constraint thresholds become stricter (requiring higher consensus). Soft constraints expand to include more candidates. In the limit, the resolver provides no constraints, and synthesis falls back to full search.

**Misleading consensus**: The retrieved solutions are similar in signature but structurally different from the novel task. The consensus is confident but wrong.

*Recovery*: If the top-K consensus candidates all fail verification, the resolver's constraints are relaxed or discarded. The censor network records the (query signature, failed constraint) pair to suppress similar misleading consensus in the future.

These failure modes are handled by the broader architecture. The resolver is one source of constraints; when its constraints lead to failure, other mechanisms (primitive-level search, repair, censor learning) take over.

#### Theoretical Status

The holographic sequence resolver is not an optional optimization. It is the mechanism that makes the "solutions as basis vectors" theory operational.

Without the resolver, crystallized solutions are merely a lookup table—useful for exact matches, useless for novel tasks. With the resolver, crystallized solutions become a **generative model** of solution structure—useful for any task within the span of the accumulated basis vectors.

The resolver implements the core theoretical claim: that the holographic representation supports not just similarity retrieval but **structural inference** from the collective pattern of similar solutions.

### Uncertainty and the Censor Network Revisited

The linear combination principle—and its operational implementation in the holographic sequence resolver—can fail in several ways:

1. **False positive at retrieval**: High dot product but wrong solution. The delta looks similar to a known pattern but requires different primitives. This is the compositional smoothness violation.

2. **False positive at consensus**: The resolver retrieves genuinely similar solutions, but their collective pattern points to the wrong structure. The consensus is confident but misleading—the novel task happens to be an exception to the pattern.

3. **False negative**: Low dot product but right solution exists. The delta encoding fails to capture the relevant structure, so valid super-primitives are not retrieved, and the resolver has insufficient material to work with.

The censor network addresses both types of false positives:

- **Retrieval-level censoring**: When a high-similarity retrieved solution fails, the (query signature, solution) pair is censored, reducing future false matches at the retrieval stage.

- **Consensus-level censoring**: When the resolver's constraint hypothesis (the hard/soft position structure) leads to failure across all candidates, the (query signature, constraint pattern) pair is censored, reducing future misleading consensus.

This two-level censoring is important. A solution might be correctly retrieved (it really is similar) but incorrectly used by the resolver (the structural pattern doesn't transfer). Censoring only the solution would be too aggressive; censoring the constraint pattern is more precise.

False negatives are harder. They require either:
- Improving the delta encoding to capture missed structure
- Falling back to primitive-level search, which then crystallizes a new super-primitive that fills the gap

Both mechanisms are present in the architecture. The encoding can be refined (though this is expensive). Primitive-level search remains available as fallback. And crucially, every successful fallback adds a new basis vector, reducing future false negatives. The newly crystallized solution enters the lexicon and becomes available for future resolver queries.

This is why the iterative architecture is self-improving: failures that require primitive-level search today become resolver-guided recognition tomorrow.

### The Convergence Hypothesis

The theoretical claim, stated precisely:

> As the lexicon grows, the fraction of novel tasks solvable by super-primitive retrieval and adaptation approaches 1, provided that:
> 1. The delta encoding captures transformation-relevant structure
> 2. The holographic sequence resolver correctly extracts collective patterns from similar solutions
> 3. The censor network learns to suppress false matches at both retrieval and consensus levels
> 4. The ARC transformation space has finite intrinsic dimensionality

Conditions (1), (2), and (3) are implementation requirements addressed in this document. Condition (4) is an assumption about the domain—that ARC transformations, despite their surface variety, draw from a finite vocabulary of compositional patterns.

The resolver is central to conditions (1)-(3). It is the mechanism that transforms raw similarity scores into structural hypotheses. Without the resolver, the lexicon is a lookup table that helps only with exact matches. With the resolver, the lexicon becomes a generative model that helps with any task whose structure can be inferred from the collective pattern of similar tasks.

If these conditions hold, the system will eventually span the transformation space. Novel tasks will fall within the span. "Solving" will become "recognizing"—not just recognizing *which* solution matches, but recognizing *what structure* the collective pattern of solutions implies.

This is the deepest promise of the holographic answer space: not just that individual tasks can be solved, but that the space of all tasks can be progressively conquered through the accumulation of geometrically-structured knowledge—and that this knowledge can be *used* through the resolver's structural inference mechanism.

---

## Part VII-C: Program Synthesis Enhancements

### Beyond the Core Architecture

The holographic answer space provides the representational foundation for efficient search. But representation alone does not solve the synthesis problem. This section articulates program synthesis techniques that amplify the holographic approach, transforming theoretical efficiency into practical performance.

These techniques are not ad-hoc optimizations. Each addresses a specific structural property of the ARC domain and integrates with the constraint-based elimination framework.

### DAG Deduplication and Caching

**The Problem**: During multi-step synthesis, the same sub-computation is often performed repeatedly. If we explore `[A → B → C]` and `[A → B → D]`, the sub-computation `[A → B]` is executed twice. For deep searches, this redundancy compounds exponentially.

**The Solution**: Maintain a per-task cache keyed by `(grid_hash, primitive, arguments)`. Before executing any primitive, check the cache. If the result exists, return it immediately. If not, execute and store.
```
cache_key = (hash(input_grid), primitive_name, frozen(args))
if cache_key in cache:
    return cache[cache_key]
result = execute(primitive, input_grid, args)
cache[cache_key] = result
return result
```

**Why This Matters for HDC**: The holographic search explores multiple branches that share common prefixes. Without caching, each branch re-executes the shared prefix. With caching, the shared prefix is computed once, and branches diverge only at their actual divergence points.

**Implementation Note**: The cache key must use a canonical grid hash (e.g., tuple of tuples or stable content hash), not the HDC encoding. HDC similarity is approximate; cache lookup must be exact.

**Theoretical Alignment**: This is memoization over the program DAG. It does not change what programs are explored—only how efficiently they are evaluated. The constraint ledger still governs which branches are attempted; the cache ensures that shared sub-branches are not redundantly computed.

### Backwards Stacking for Regional Tasks

**The Problem**: Many ARC tasks involve extracting a region, transforming it, and (implicitly or explicitly) re-embedding it. The forward synthesis approach asks: "What sequence of primitives transforms the full input to the full output?" But when the output is smaller than the input, forward synthesis wastes effort on primitives that operate on the full grid.

**The Solution**: When Scale×Lens analysis indicates:
- Output dimensions smaller than input dimensions, OR
- Transformation localized to a detected region (focus window), OR
- Shape mismatch suggesting extraction

...trigger **backwards stacking**: decompose the target output into its structural components, hypothesize what source regions could have produced them, and solve the extraction + transformation problem on the reduced grids.
```
Forward: input (20×20) → ??? → output (5×5)
         Search space: all primitives applicable to 20×20 grids

Backward: output (5×5) ← what transformation? ← source region (???×???)
          Detect candidate source regions in input
          For each candidate: solve input_region → output
          Search space: primitives applicable to small grids
```

**Why This Matters for HDC**: The delta encoding of a regional task shows localized activity—the transformation "lives" in a subspace corresponding to the active region. Backwards stacking respects this locality by focusing synthesis on the relevant subspace.

**Integration with Constraint Ledger**: The backwards stacker adds constraints to the ledger:
- `extraction_required: True`
- `source_candidates: [bbox1, bbox2, ...]`
- `target_structure: <decomposition of output>`

Subsequent synthesis honors these constraints, attempting only programs that begin with extraction from candidate regions.

### Object Divide-and-Conquer

**The Problem**: Tasks involving multiple objects often apply the same transformation to each object independently. Forward synthesis treats this as a single complex transformation of the full grid. But the transformation is actually simple—it just applies repeatedly.

**The Solution**: When object detection identifies multiple discrete objects:
1. Spawn per-object sub-tasks, each treating one object as the focus
2. Solve the single-object transformation (typically much simpler)
3. Compose per-object solutions with `FOREACH` or explicit iteration
```
Full task: 5 objects, each rotated 90°
Forward synthesis: Search for program that rotates all 5 objects
                   Complexity: Must handle all object positions, interactions

Divide-and-conquer:
  Sub-task 1: Single object → rotated version
  Solution: rot90
  Composition: FOREACH(objects, rot90)
```

**Why This Matters for HDC**: The delta encoding of a multi-object task bundles the per-object deltas. This bundling preserves the common structure (all objects undergo the same transformation) but obscures it with positional variance. Divide-and-conquer extracts the common structure by solving instances separately and recognizing their equivalence.

**Integration with Fragment Library**: Per-object solutions are themselves crystallizable. If the system solves "single object rotation" in one sub-task, that solution becomes a fragment available for future multi-object tasks. The fragment library grows not just from full-task solutions but from sub-task solutions.

**Role Assignment**: Divide-and-conquer integrates with Tier 0.75 (Roles):
- Objects identified as `MOBILE` (subject to transformation)
- Background identified as `STATIC` (preserved)
- The role assignment constrains which objects receive the per-object solution

### Test-Time Augmentation via Symmetry

**The Problem**: ARC transformations are often symmetric under the dihedral group D4 (rotations and reflections). A task involving "rotate 90° clockwise" is structurally identical to "rotate 90° counter-clockwise" under reflection. But the HDC signatures are different, so lexicon retrieval may miss the match.

**The Solution**: At retrieval time, augment the query signature with all D4 transformations:
1. Compute delta signature D for the task
2. Generate D_rot90, D_rot180, D_rot270, D_hmirror, D_vmirror, D_diag1, D_diag2
3. Query the lexicon with all 8 variants
4. For any match, un-transform the retrieved program before execution
```
Query: delta D suggests "unknown transformation"
Augmented queries: D, rot90(D), rot180(D), ..., diag_flip(D)
Match found: rot180(D) matches crystallized solution S
Un-transform: S was [extract → rot90 → recolor]
              Under rot180 inverse: [extract → rot270 → recolor]
```

**Why This Matters for HDC**: The 8-fold augmentation effectively multiplies lexicon coverage by 8 without storing 8× as many solutions. A single crystallized solution for "clockwise rotation" now matches tasks requiring any of the 8 D4-equivalent rotations.

**Color Permutation Augmentation**: Beyond geometric symmetry, color permutations provide additional augmentation. If a solution works for "red → blue," it likely works for "green → yellow" with color remapping. The system can augment queries with canonical color permutations and un-permute retrieved solutions.

**Cost**: Augmentation increases retrieval cost by the augmentation factor (8 for D4, more with color permutations). This cost is paid at retrieval time, which is cheap (dot products). The benefit—massively increased effective lexicon coverage—outweighs the cost.

### Hindsight Relabeling for Near-Misses

**The Problem**: A program that achieves 85% accuracy is a failure under the uniformity constraint—it does not produce exact outputs. But the 85% match contains information. The program did *something* right. Discarding this information wastes learning signal.

**The Solution**: Treat high-accuracy near-misses as successful solutions to implicit sub-tasks:
```
Full task: transform grid A to grid B
Candidate program P achieves: P(A) = B' where B' is 85% similar to B
Standard treatment: P is a failure, discard

Hindsight relabeling:
  Implicit sub-task: transform grid A to grid B'
  P is a verified solution for this sub-task
  Crystallize (A → B', P) as a partial solution
  Record (B' → B) as a residual to be solved
```

**Why This Matters for HDC**: The signature of P encodes what class of transformation P represents. Even though P doesn't fully solve the original task, its signature is useful for tasks where B' *is* the correct output. Hindsight relabeling allows the lexicon to accumulate useful signatures from "failures."

**Integration with Fragment Library**: Hindsight-relabeled solutions become fragments—partial transformation lenses that can be composed with other fragments. A fragment that "gets 85% of the way" plus a fragment that "fixes the remaining 15%" composes to a full solution.

**Integration with Sequence Network**: The sequence network learns transition probabilities. Near-miss programs provide evidence about which primitive sequences are *almost* right. This "almost right" signal is incorporated with reduced weight:
```
Full success: transition A→B gets weight 1.0
Near-miss (85%): transition A→B gets weight 0.85 × discount_factor
```

The discount factor (e.g., 0.5) ensures that near-misses contribute but don't overwhelm verified successes.

### Argument Currying and Pre-Binding

**The Problem**: Primitive search explores both primitive selection and argument selection. For a primitive like `translate(dx, dy)`, the search must try multiple (dx, dy) values. This multiplies the search space by the number of argument combinations.

**The Solution**: When perception infers argument values with high confidence, pre-bind those arguments before search:
```
Without currying:
  Search space: {translate} × {dx: -5..5} × {dy: -5..5} = 121 candidates

With currying (perception detected motion vector (1, 0)):
  Pre-bound: translate_dx1_dy0 = curry(translate, dx=1, dy=0)
  Search space: {translate_dx1_dy0} = 1 candidate
```

**Tier -1 Integration**: Argument currying is the operational meaning of Tier -1 (Modifiers). The perception layer computes modifier values; the synthesis layer receives pre-bound primitives. The modifier search space is eliminated because perception has already resolved it.

**Partial Currying**: When perception infers some but not all arguments, partial currying narrows the search:
```
Perception detects: motion is horizontal (dy = 0), magnitude unknown
Partial curry: translate_dy0 = curry(translate, dy=0)
Remaining search: {translate_dy0} × {dx: -5..5} = 11 candidates
```

**HDC Signature Boosting**: Pre-bound arguments modify the HDC signature of the primitive. A curried `translate_dx1_dy0` has a more specific signature than generic `translate`. This specificity improves lexicon retrieval—queries match the specific variant rather than the generic primitive.

### Transductive Fallback

**The Problem**: Some tasks may resist inductive synthesis—finding a program that works for all pairs—but admit direct transformation from test input to test output based on pattern recognition.

**The Solution**: When synthesis fails after exhausting the constraint-guided search:
1. Attempt transductive matching: find correspondences between test input structure and training output structure
2. Apply learned mappings directly (e.g., K-nearest-neighbor on local patches)
3. Verify the result; if correct, flag as "transductive solution" (not crystallizable as a program)
```
Inductive (normal): Find program P such that ∀i: P(input_i) = output_i
Transductive (fallback): Find mapping M such that M(test_input) = test_output
                         using patterns observed in training pairs
```

**Why This Is a Fallback**: Transductive solutions are not compositional. They do not contribute to the lexicon or fragment library. They are "one-off" solutions that work for the specific task but do not generalize. The system prefers inductive solutions; transduction is only attempted when induction fails.

**Integration with Constraint Ledger**: Transductive mode is gated by a synthesis failure flag. The ledger records that inductive synthesis was exhausted before transduction is attempted. This prevents the system from "giving up" too early on inductive approaches.

### The Synthesis Pipeline with Enhancements

The enhanced synthesis pipeline integrates all techniques:
```
1. DETECT
   - Compute delta encoding
   - Compute Scale×Lens discrimination
   - Detect objects, regions, symmetries
   - Infer arguments (Tier -1 pre-binding)
   - Canonicalize detected primitive names and validate composite detections
   - Build initial constraint ledger

2. ROUTE
   - If output smaller than input: flag backwards stacking
   - If multiple objects with common transformation: flag divide-and-conquer
   - Select synthesis mode based on flags

3. RETRIEVE (with augmentation)
   - Generate D4 + color augmentations of query signature
   - Query lexicon and fragment library with all variants
   - Un-transform matched solutions/fragments
   - Add retrieved candidates to search queue

4. SYNTHESIZE (with caching)
   - Initialize DAG cache for this task
   - If backwards mode: decompose target, solve sub-problems
   - If divide-and-conquer mode: spawn per-object sub-tasks
   - For each candidate: execute with caching, verify against all pairs

5. REPAIR (with hindsight)
   - For near-misses (>75% accuracy): compute residual
   - Attempt single-primitive residual synthesis
   - If repair succeeds: crystallize full program
   - If repair fails: hindsight-relabel as partial solution

6. FALLBACK
   - If synthesis exhausted: attempt transductive matching
   - If transduction succeeds: return solution (not crystallized)
   - If transduction fails: record failure, update censors

7. CRYSTALLIZE
   - Verify solution on all pairs
   - Normalize to canonical form (name_map + registry)
   - Store in lexicon with HDC signature
   - Extract fragments for fragment library
   - Update learning networks
```

### Theoretical Status of Enhancements

These enhancements do not change the fundamental theory. The holographic answer space remains the representational foundation. OTP elimination remains the primary search narrowing mechanism. The uniformity constraint remains the verification oracle.

What the enhancements provide is **operational efficiency**—techniques that reduce the constant factors and improve the practical tractability of search within the theoretically bounded space.

| Enhancement | Theoretical Status |
|-------------|-------------------|
| DAG caching | Implementation efficiency (no theoretical change) |
| Backwards stacking | Exploits Scale×Lens discrimination (theoretically grounded) |
| Divide-and-conquer | Exploits object compositionality (theoretically grounded) |
| Test-time augmentation | Exploits D4 symmetry of transformation space (theoretically grounded) |
| Hindsight relabeling | Extracts signal from near-misses (extends learning theory) |
| Argument currying | Operationalizes Tier -1 perception (theoretically grounded) |
| Transductive fallback | Escape hatch for non-inductive tasks (outside core theory) |

The enhancements are not "tricks" or "hacks." They are principled techniques from the program synthesis literature, adapted to integrate with the holographic constraint framework. Each exploits a genuine structural property of the ARC domain.

---

## Part VIII: The Closed Loop

### The Four Necessary Components

Any system capable of learning to solve novel problems must have four components. This is not an empirical observation but a logical requirement:

1. **A hypothesis space**: A language in which candidate solutions can be expressed. Without this, there is nothing to search through.

2. **A search mechanism**: A way to navigate the hypothesis space toward promising candidates. Without this, enumeration is the only option, and enumeration is intractable.

3. **A learning mechanism**: A way to improve search based on experience. Without this, each problem is solved in isolation, and no cumulative intelligence emerges.

4. **A verification oracle**: A way to know when a candidate is correct. Without this, search has no termination condition, and "solution" has no meaning.

The ARC system implements all four:

| Component | Implementation |
|-----------|----------------|
| Hypothesis space | DSL of ~275+ composable primitives organized in tiers |
| Search mechanism | HDC similarity + OTP elimination + holographic sequence resolver + gradient navigation |
| Learning mechanism | Censor, K-line, Story, Sequence networks + crystallized lexicon |
| Verification oracle | Uniformity constraint (all training pairs must match exactly) |

The holographic sequence resolver deserves special mention in the search mechanism. While OTP elimination narrows the search space by removing impossible families, the resolver narrows it further by inferring likely *structure*—which primitives appear where—from the collective pattern of similar crystallized solutions. Without the resolver, the lexicon is a lookup table; with the resolver, the lexicon becomes a generative source of structural constraints.

This is a closed loop. There is no missing piece. The system can express solutions (DSL), find solutions (HDC-guided search with resolver-inferred structure), improve at finding solutions (learning networks), and confirm solutions (verification). Any failure to solve a task is attributable to one of:

- **Coverage failure**: The DSL cannot express the required transformation (fixable by extending primitives)
- **Search failure**: The search mechanism fails to find an expressible solution (fixable by improving guidance)
- **Learning failure**: Experience is not properly accumulated (fixable by debugging the learning networks)

None of these are architectural gaps. They are engineering challenges within a complete framework.

### The Significance of Completeness

Many AI systems are incomplete in non-obvious ways. A neural network trained on examples has a hypothesis space (the function class it can approximate) and implicit search (gradient descent) and a verification signal (the loss function), but it lacks explicit learning in the sense of accumulating inspectable, reusable knowledge. Its "learning" is opaque weight adjustment, not knowledge acquisition.

A pure program synthesis system has a hypothesis space (the program language) and verification (test cases), but often lacks learning—each synthesis problem is solved from scratch, with no transfer from previous solutions.

The ARC system is designed to be complete in all four dimensions. The crystallized lexicon provides explicit, inspectable knowledge that persists across sessions. The learning networks modulate search based on accumulated experience. The compositional DSL ensures that every solution contributes to future reasoning.

This completeness is why the system can bootstrap from nothing. Given zero prior knowledge—empty lexicon, untrained networks—it can solve tasks, crystallize solutions, update networks, and become incrementally better. The loop is closed, and the loop is self-improving.

### The Human Benchmark Reframe

The goal of the ARC system is not to solve ARC perfectly. It is to demonstrate fluid intelligence at human-comparable levels with laptop-scale compute.

Humans do not achieve 100% on ARC. On ARC-2, skilled humans score approximately 85%. Some tasks require reasoning that exceeds typical human working memory. Some require noticing patterns that humans systematically miss. Some are simply very hard.

If the ARC system achieves 70-85% accuracy, it has not failed—it has succeeded at the actual goal. The system demonstrates fluid intelligence if it can:

- Solve novel tasks it has never seen (not just retrieve memorized solutions)
- Transfer knowledge across superficially different tasks (generalization)
- Improve with experience (learning)
- Do all of this efficiently (without billion-parameter models or data-center compute)

The ceiling is not architectural. It is a function of primitive coverage (can the DSL express the transformation?) and search efficiency (can the system find the expression in time?). Both are expandable without changing the fundamental architecture.

---

## Part IX: The Efficiency Thesis

### The Headline Claim

The ARC system achieves competitive accuracy at orders of magnitude less compute than existing approaches.

This is not an incremental improvement. It is a qualitative change in the resource requirements for visual reasoning.

| Approach | Compute requirement | Accuracy range |
|----------|---------------------|----------------|
| Large language models (GPT-4, Claude) | Billions of parameters, data-center inference | 10-30% |
| Neural program synthesis | Hours of GPU search per task | 15-25% |
| Classical program synthesis (Icecuber-style) | Minutes to hours of CPU search per task | 20-40% |
| **This system** | **Seconds of laptop CPU per task** | **10-50%** |

The accuracy ranges overlap, but the compute requirements differ by 3-6 orders of magnitude.

### Why This Matters

The dominant paradigm in AI assumes that capability scales with compute. Larger models, trained on more data, with more inference-time computation, achieve better results. This paradigm has produced remarkable successes, but it has a cost: the resources required for frontier capabilities are accessible only to well-funded organizations.

The ARC system suggests an alternative: that structured representation and principled elimination can substitute for brute-force scaling. The holographic answer space is not a neural network that needs billions of parameters to capture visual regularities. It is a geometric structure where the regularities are encoded by design, and the geometry itself guides search.

This matters for two reasons:

**Accessibility**: If visual reasoning can be achieved on a laptop, it can be deployed anywhere. Edge devices, resource-constrained environments, applications where cloud inference is impractical or undesirable.

**Scientific understanding**: The ARC system is transparent. Every reasoning step can be inspected. Failures can be traced to specific components. This is not true of neural approaches, where capability emerges from opaque weight matrices. A system that achieves comparable results through interpretable means provides scientific insight that a black box cannot.

### The Source of Efficiency

The efficiency of the ARC system comes from three sources:

**1. Elimination before enumeration**: The OTP bank structure enables categorical pruning. Instead of searching through all primitives, the system eliminates families that cannot apply. This is multiplicative, not additive—eliminating 5 of 8 banks removes far more than 5/8 of the search space.

**2. Crystallized knowledge as dimensionality reduction**: Each solved task adds a basis vector to the solution manifold. As the lexicon grows, novel tasks increasingly fall within the span of known solutions. Search over primitives^N becomes search over super-primitives^M where M << N.

**3. Hard constraints, not soft scores**: The constraint ledger enforces eliminations categorically. Synthesis never explores branches that the holographic analysis has ruled out. This prevents the wasted computation that occurs when constraints are treated as heuristics.

These three sources compound. A task that would require hours of brute-force search can be solved in seconds because most of the search space was eliminated before enumeration began, and much of the remaining space is covered by crystallized super-primitives.

### The Scaling Prediction

If the theory is correct, the system should become *more* efficient as it learns—not asymptotically approaching some limit, but actively improving its compute efficiency per task.

Early in learning (sparse lexicon), most tasks require primitive-level search. Search complexity is O(primitives^depth).

Late in learning (dense lexicon), most tasks match crystallized solutions or decompose into known fragments. Search complexity approaches O(fragments^2) for two-fragment compositions.

This is the opposite of the neural scaling paradigm, where larger models require more compute. The ARC system requires *less* compute as it accumulates knowledge, because knowledge provides shortcuts through the search space.

The efficiency thesis is therefore not just a claim about current performance. It is a prediction about scaling behavior: that the system will become faster, not slower, as it solves more tasks.

### Transfer as Validation

The strongest evidence against overfitting is transfer to out-of-distribution benchmarks.

The ARC system was designed exclusively with ARC-2 in mind. The primitive library, the OTP bank structure, the learning networks, the story templates—all were developed by reasoning about ARC-2 task structure. No ARC-1 tasks were examined during design or development.

When the system was tested on ARC-1 in a completely naive state (empty lexicon, untrained networks), it achieved comparable performance to its ARC-2 results.

This transfer is significant for several reasons:

**1. ARC-1 and ARC-2 have different distributions**: ARC-2 was specifically designed to be harder than ARC-1 and to resist approaches that had made progress on the original benchmark. If the system were overfit to ARC-2's specific patterns, ARC-1 would be out-of-distribution, and performance would degrade.

**2. The system had no opportunity to tune**: Transfer was tested with zero exposure to ARC-1 during development. No hyperparameters were adjusted, no primitives were added, no special cases were handled. The same system that targets ARC-2 was applied unchanged to ARC-1.

**3. Performance was equivalent, not degraded**: If the architecture were capturing ARC-2-specific patterns, ARC-1 performance would be worse. Equivalent performance suggests the architecture is capturing something more general—the structure of visual transformations as such, not the structure of ARC-2 specifically.

This transfer result is preliminary (based on early evaluation) but directionally significant. It suggests that the primitive vocabulary and the holographic elimination framework are not tuned to one benchmark but capture genuine regularities in visual reasoning.

The implication: performance on ARC-2's private evaluation set is likely to be consistent with performance on the development set, because the system is not overfitting to the specific tasks it has seen. It is learning generalizable transformation patterns.

---

## Part X: Boundaries of the Architecture

### What This System Is Not

The ARC system demonstrates fluid intelligence within a domain. It does not demonstrate general intelligence across domains. The distinction is precise and important.

**The system cannot learn from linguistic description.**

If a human tells the system "try treating the colors as numbers and doing arithmetic," the system has no pathway to convert this hint into a modification of its search strategy. The hint exists in linguistic space; the search operates in HDC space. There is no bridge.

A human can take such a hint and immediately generate new hypotheses: "Maybe the colors encode digits. Maybe I should add them. Maybe the output color is the sum modulo 10." The linguistic hint activates conceptual knowledge that restructures the problem.

The ARC system has no conceptual knowledge in this sense. It has primitives (operations), encodings (representations), and learned associations (which primitives tend to work in which contexts). But it has no understanding of what "color" means, what "number" means, or why treating one as the other might be sensible.

**The system cannot discriminate sensible from nonsensical extensions.**

Consider two hints for a hypothetical task:
- "Try treating the colors as numbers and adding them"
- "Try eating the colors"

To a human, the first hint is unusual but coherent. Colors can be mapped to numbers; numbers can be added; the result can be mapped back to colors. The second hint is nonsense. Colors are not edible. The suggestion violates category boundaries.

To the ARC system, both hints are equally meaningless. Neither maps to existing primitives. Neither activates learned associations. The system cannot distinguish "weird but potentially useful" from "categorical nonsense" because it has no semantic grounding for the concepts involved.

**The system operates only in the spatial reasoning domain.**

The primitives encode spatial transformations: movement, rotation, color change, structural modification. The HDC encoding captures grid structure at multiple scales. The learning networks accumulate knowledge about which transformations work in which visual contexts.

None of this transfers to non-spatial domains. The system cannot reason about text, social situations, causal chains, or abstract mathematics. It is a specialist, not a generalist.

### The Boundary Is Precise

These limitations are not vague handwaving about "we haven't achieved AGI yet." They are precise architectural boundaries:

| Capability | Human | ARC System |
|------------|-------|------------|
| Solve novel spatial reasoning tasks | ✓ | ✓ |
| Learn from experience in the domain | ✓ | ✓ |
| Transfer across superficially different tasks | ✓ | ✓ |
| Learn from linguistic hints | ✓ | ✗ |
| Discriminate sensible from nonsensical extensions | ✓ | ✗ |
| Apply reasoning to non-spatial domains | ✓ | ✗ |

The first three capabilities are sufficient for ARC. The last three are required for general intelligence.

### Why This Boundary Exists

The boundary exists because the system lacks a unified semantic substrate.

Human cognition has a remarkable property: concepts from different domains can be connected through shared semantic structure. "Color" connects to "wavelength" connects to "number" connects to "quantity" connects to "addition." These connections are not stored explicitly; they emerge from a shared representational space where concepts have positions relative to each other.

This shared space is what enables sensible extension. When someone suggests "treat colors as numbers," a human can traverse the semantic space from COLOR to NUMBER and evaluate whether the connection is coherent. When someone suggests "eat the colors," the traversal leads nowhere—EATING and COLOR have no connection in the semantic space, and the suggestion is recognized as nonsense.

The ARC system has no such space. Its HDC vectors encode transformation signatures, not conceptual meanings. The vectors for "rotate" and "recolor" are useful for similarity matching during search, but they do not encode what rotation or color *mean* in any deeper sense. There is no semantic structure to traverse.

Building such a structure—a "common sense" architecture that grounds concepts in a unified semantic space—is a separate research problem. Some approaches exist (knowledge graphs, conceptual embeddings, neuro-symbolic integration), but none have achieved the fluid common-sense reasoning that humans exhibit.

The ARC system does not attempt to solve this problem. It solves the narrower problem of fluid intelligence within a domain where the primitive vocabulary is fixed and the semantic grounding is unnecessary. This is enough for ARC. It is not enough for AGI.

### The Value of Precise Boundaries

Stating these boundaries precisely is more valuable than pretending they don't exist.

The ARC system demonstrates something real: that fluid intelligence in spatial reasoning can be achieved without massive models or extensive training, through structured representation and principled elimination. This is a genuine contribution.

The system does not demonstrate general intelligence. Claiming otherwise would be false, and the falsity would eventually be exposed, undermining the genuine contribution.

By stating exactly what the system can and cannot do, we enable:
- Accurate evaluation of the contribution
- Clear identification of what remains unsolved
- Honest comparison with other approaches
- Productive directions for future work

The boundaries are not failures. They are the edges of a well-defined capability. Understanding where the edges are is essential to understanding what has been achieved.

---

## Part XI: Philosophical Reflections

### Intelligence as Constraint Navigation

The ARC system suggests a reconceptualization of intelligence—at least in the domain of visual reasoning—as constraint navigation rather than pattern recognition. The system does not match inputs to outputs through learned associations; it navigates a space of constraints, eliminating possibilities until a solution emerges.

This is a different computational paradigm than the dominant one in current AI. Deep learning systems learn to approximate functions from inputs to outputs; they are fundamentally interpolation machines. The ARC system learns to prune search spaces; it is fundamentally an elimination machine.

Both paradigms have their place. For tasks with vast amounts of training data and smooth input-output relationships, interpolation is powerful. For tasks requiring reasoning about novel situations from few examples, elimination may be more appropriate. The ARC benchmark was designed to test the latter, and the ARC system was designed to demonstrate that elimination is computationally tractable.

### The Crystal and the Fluid

The system implements what might be called "crystal intelligence"—rigid, transparent, and structured—as opposed to the fluid intelligence of neural approaches. Every reasoning step is explicit. Failures can be traced to specific components. Knowledge can be cleanly added or removed. Solutions can be verified and regression-tested.

This crystalline nature is both a strength and a limitation. It enables the kind of systematic debugging that is impossible with opaque weight matrices. But it also requires that all knowledge be expressible in the vocabulary of primitives. Tasks requiring capabilities outside that vocabulary cannot be solved by refining the search; they require extending the vocabulary.

The ideal system might combine both approaches: fluid neural components for perception and generation, crystal symbolic components for reasoning and verification. The ARC system demonstrates that the crystal component alone can achieve non-trivial visual reasoning. The question of how to integrate it with fluid components remains open.

### The Holographic Metaphor

The metaphor of holography is apt. In a hologram, every part contains information about the whole. Shine light through any fragment, and you see a complete (if degraded) image. The information is not localized but distributed.

Similarly, in the ARC system, information about solutions is distributed across the encoding space. A family hologram contains information about all tasks in the family. A task signature contains information about similar tasks in the lexicon. The constraints encoded in delta, censor network, K-lines, and story templates collectively narrow down the solution space.

There is no single location where "the answer" is stored. The answer emerges from the intersection of constraints. The holographic representation enables this emergence by encoding knowledge in a form where partial matches provide partial constraints, and the accumulation of partial constraints yields complete solutions.

---

## Conclusion

The ARC system is an attempt to build a reasoning architecture grounded in the principles that seem to underlie human visual cognition: hierarchical perception, physics-based priors, compositional representation, constraint-based elimination, and cumulative learning through explicit knowledge acquisition.

The architecture rests on three interlocking innovations:

**First, the informational zero.** The holographic answer space is a representation where the pattern of activity and silence across semantic banks encodes not just similarity but categorical structure. Zero activity enables elimination; the Monty Hall effect compounds across banks; the search space shrinks multiplicatively before enumeration begins.

**Second, the iterative accumulation of basis vectors.** Each crystallized solution is not merely stored but encoded as an HDC signature that captures its transformation class. These signatures function as basis vectors for the solution manifold. The holographic sequence resolver transforms these basis vectors into actionable constraints: by aligning similar solutions and extracting their collective consensus, the resolver infers the likely structure of novel tasks from the distributed pattern across the lexicon. As the lexicon grows, the span of these vectors covers an increasing fraction of transformation space. Novel tasks that once required exponential primitive-level search become decomposable into known patterns. "Solving" transforms into "recognition."

**Third, the closed loop of learning.** The system is architecturally complete: a compositional DSL provides the hypothesis space, HDC-guided search navigates it, learning networks improve navigation over time, and the uniformity constraint provides verification. This completeness enables bootstrapping from nothing and continuous improvement with experience. The loop is self-contained and self-improving.

These three innovations are complementary. The informational zero makes individual tasks tractable by eliminating impossible families. The basis vector accumulation makes the problem space tractable by reducing the dimensionality of what must be searched. The closed loop ensures that progress compounds—each solved task makes future tasks easier.

The lens metaphor captures all three aspects. Each solved task is a lens that filters transformation space. The OTP zeros are lenses that block entire frequencies—families that cannot contribute. The crystallized programs are lenses that resolve specific patterns—the shapes of transformations that have been seen before. The learning networks are lenses that adjust focus based on experience. The holographic sequence resolver is the mechanism that *stacks* the lenses—aligning multiple similar solutions, extracting their collective consensus, and converting that consensus into constraints that guide synthesis. Stack enough lenses through the resolver, and the hidden message emerges: the program that transforms input to output.

The system has precise boundaries. It demonstrates fluid intelligence within the spatial reasoning domain; it does not demonstrate general intelligence across domains. It cannot learn from linguistic hints, cannot discriminate sensible from nonsensical extensions, cannot transfer its reasoning to non-spatial problems. These are not failures to be excused but edges to be understood.

This is the promise of the holographic approach: that intelligence in the visual domain can be understood as navigation through a geometrically structured space where the very structure of the representation guides the search for solutions. The observer-dependence of the representation—different lenses revealing different aspects—mirrors the observer-dependence that characterizes quantum information while remaining classical in implementation. The progressive revelation of information through sequential orthogonal projections—the Monty Hall effect in semantic space—provides an efficient mechanism for converging on answers. And the iterative accumulation of basis vectors provides a mechanism for the system to become more efficient as it learns.

The world's least impressive AGI, perhaps. But also, perhaps, a proof of concept that the principles underlying human visual reasoning can be computationally instantiated without recourse to the brute force of scale—and that such a system can genuinely improve with experience, not through opaque weight updates, but through the transparent accumulation of structured knowledge.

---

## Implementation Pointers

For those wishing to trace the theory to code, the key implementations are:

**Core HDC Infrastructure:**
- **HDC Encoding**: `src/vectors.py`, `src/basis.py`
- **Ground Symbols**: `src/encoding/ground_symbols.py`
- **Delta Encoding**: `src/encoding/delta_encoder.py`
- **Scale×Lens**: `src/encoding/scale_context.py`, `src/otp/scale_lens.py`
- **OTP Elimination**: `src/otp/elimination.py`, `src/encoding/bank_metadata.py`

**Search and Synthesis:**
- **Holographic Search**: `src/synthesis/holographic_search.py`
- **Tier Decomposition**: `src/synthesis/tier_synthesizer.py`
- **Holographic Sequence Resolver**: `src/synthesis/holographic_sequence_resolver.py`

**Learning Networks:**
- **Censor Network**: `src/learning/censor_network.py`
- **K-Lines**: `src/learning/kline_store.py`
- **Story Network**: `src/learning/story_network.py`
- **Sequence Network**: `src/learning/sequence_network.py`
- **Society of Mind**: `src/learning/agencies.py`, `src/patterns/society_of_mind.py`

**Lexicon and Super-Primitive Retrieval (Part VII-B):**
- **Task Lexicon**: `src/lexicon/task_lexicon.py` — stores crystallized solutions as HDC signatures
- **Hub-Spoke System**: `src/lexicon/hub_spoke_lexicon.py` — canonical solutions with adaptations
- **Near-Miss Store**: `src/learning/near_miss_analyzer.py` — partial solutions for fragment learning

**Holographic Sequence Resolver (Part VII-B):**
- **Holographic Sequence Resolver**: `src/synthesis/holographic_sequence_resolver.py` — position-bound encoding, bag encoding, bank fingerprinting, weighted alignment, slot-wise consensus, constraint conversion
- **Position Binding**: `src/encoding/position_binding.py` — bind(primitive, position) operation for order-sensitive encoding
- **Sequence Alignment**: `src/synthesis/sequence_alignment.py` — Needleman-Wunsch style weighted alignment across variable-length solutions
- **Consensus Extractor**: `src/synthesis/consensus_extractor.py` — entropy-based threshold for hard vs. soft constraints

**Phase 5: Iterative Architecture — Fragment-Based Compositional Retrieval:**
- **Program Signature Encoder**: `src/encoding/program_signature.py` — encodes programs as HDC vectors with presence/sequential/transition/bank components
- **Fragment Extractor**: `src/learning/fragment_extractor.py` — decomposes crystallized solutions into prefix/suffix/chunk/complete fragments
- **Fragment Library**: `src/lexicon/fragment_library.py` — the "basis vector library" with O(1) bank-based indexing
- **Delta Decomposer**: `src/encoding/delta_decomposer.py` — decomposes task deltas by OTP bank partition
- **Compositional Retriever**: `src/synthesis/compositional_retriever.py` — main wiring: OTP → library → story → ledger
- **Fragment Adapter**: `src/synthesis/fragment_adapter.py` — adapts retrieved fragments via ledger-guided args, variations, substitutions
- **Super-Primitive Censor**: `src/learning/super_primitive_censor.py` — program-level negative learning for composition failures
- **Convergence Tracker**: `src/metrics/convergence_tracker.py` — measures progress toward mature phase (>60% retrieval solves)

**Program Synthesis Enhancements (Part VII-C):**
- **DAG Cache**: `src/synthesis/dag_cache.py` — memoization over program execution
- **Backwards Stacker**: `src/synthesis/backwards_stacker.py` — regional task decomposition
- **Object Decomposer**: `src/synthesis/object_decomposer.py` — divide-and-conquer for multi-object tasks
- **Symmetry Augmenter**: `src/synthesis/symmetry_augmenter.py` — D4 and color permutation augmentation
- **Hindsight Relabeler**: `src/learning/hindsight_relabeler.py` — near-miss to fragment conversion
- **Argument Currier**: `src/synthesis/argument_currier.py` — Tier -1 pre-binding

**Primitive Library:**
- **Primitives**: `src/transformation/primitives.py`
- **Canonical Vocabulary**: `src/primitives/__init__.py` (ALL_PRIMITIVES + family mapping)
- **Primitive Registry**: `src/primitives/primitive_registry.py` (auto-registers full vocabulary + Scale×Lens)
- **Name Canonicalization**: `src/primitives/name_map.py`
- **Primitive Executor**: `src/transformation/primitive_executor.py`

---

*Document 05 of 7 | ARC Documentation Suite | January 2026*
*Last Updated: January 24, 2026 -- Added Architecture at a Glance (pipeline overview + mechanism reference), Holographic Sequence Resolver (Part VII-B), Parts VIII-X (Closed Loop, Efficiency Thesis, Boundaries), Part VII-C (Program Synthesis Enhancements), Teaching/Uniformity sections*

## Related Concepts

- [[ARC-2 Solver]] -- ARC benchmark solver conceptual foundations
- [[Orthogonal Ternary Projection]] -- Holographic answer space theory
- [[Informational Zero]] -- Zero activity as categorical elimination
- [[Geometric Semantic Encoding]] -- Basis vector lexicon growth
