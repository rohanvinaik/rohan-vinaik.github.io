---
tags: [paper, reference]
type: reference
stream: semantic-ai
concepts: [Geometric Semantic Encoding, Orthogonal Ternary Projection, Multi-Scale Lens Architecture]
---

# Geometric Frame Semantics: A Multi-Scale Architecture for Computational Meaning

**Author**: Rohan Vinaik  
**With architectural synthesis by Claude (Anthropic)**  
**Version**: 1.0 — December 2025  
**Status**: Architectural Specification

---

## Abstract

This document presents the complete architecture for **Geometric Frame Semantics (GFS)**, a framework for encoding natural language meaning as computable geometric structure. GFS extends Geometric Semantic Encoding (GSE) by introducing multi-scale hierarchical processing, ternary encoding with meaningful zeros *and* meaningful opposites, graph-theoretic semantic distance, minimal learning networks that extract rules rather than memorize mappings, and Merkle-verified computation for both integrity and efficiency.

The core insight: meaning is not a single quantity but a multi-scale structure requiring different primitives at each level—semantic primitives for words, grammatical primitives for sentences, discourse primitives for paragraphs, and meta-constraints for complete texts. These levels form a constraint hierarchy that compresses the problem space from "the entire universe of possible meanings" to "a few specific interpretations" before any heavy computation occurs. The only compute-intensive operations are HDC vector math at the final layer, which modern hardware executes extremely efficiently.

---

## Table of Contents

1. [Design Philosophy](#1-design-philosophy)
2. [Theoretical Foundations](#2-theoretical-foundations)
3. [The Multi-Scale Hierarchy](#3-the-multi-scale-hierarchy)
4. [Ternary Encoding: Zeros, Ones, and Opposites](#4-ternary-encoding)
5. [Graph Topology and Semantic Distance](#5-graph-topology)
6. [Learning Networks: Rules, Not Mappings](#6-learning-networks)
7. [The Orchestration Layer](#7-orchestration-layer)
8. [HDC as Universal Interface](#8-hdc-interface)
9. [Merkle Structures: Verification and Caching](#9-merkle-structures)
10. [Information Flow and Constraint Compression](#10-information-flow)
11. [Implementation Roadmap](#11-implementation-roadmap)
12. [Open Questions](#12-open-questions)

---

<a name="1-design-philosophy"></a>
## 1. Design Philosophy

### 1.1 Frame Over Compute

The dominant paradigm assumes more computation yields better results. GFS adopts the inverse principle: **add frame, not compute**. When representational structure matches problem structure, solutions become tractable without optimization.

The historical failure of symbolic NLP reflected inadequate frames (production rules, semantic networks), not inadequate symbolism. GFS proposes that the geometric frame—meaning as multi-scale structure in high-dimensional space—is the frame that makes language processing tractable.

### 1.2 Constraint Compression, Not Search

Language understanding is conventionally framed as search. GFS reframes it as **constraint satisfaction**. Each level of structure (word, sentence, paragraph, text) provides constraints that eliminate possibilities. Meaning is not found by searching—it's what remains after constraints collapse the space.

The architecture enforces strict constraint ordering: no expensive operation is invoked until cheaper constraints have been applied.

### 1.3 Learning vs. Training

GFS makes a fundamental distinction between two approaches to acquiring knowledge:

**Training** (rejected for core semantics):
- Input: Many examples of (situation, correct_answer)
- Process: Adjust weights to minimize error on examples
- Hope: Generalization emerges from sufficient examples
- Problem: Encodes *answers*, not *rules*

**Learning** (adopted for minimal interface networks):
- Input: Examples of *relationships* and *structure*
- Process: Extract the *topology* that explains why things relate
- Output: Rules, connections, bounds—not memorized mappings
- Result: Generalization is *guaranteed* because the mechanism is encoded

A system trained on falling objects has learned a lookup table of visual patterns. A system that *learned* physics has extracted the rule "unsupported objects accelerate downward." The lookup table fails on novel objects; the rule applies universally.

GFS uses learning for the minimal interface networks (~24-48 nodes) that learn *connection rules*, not content. The semantic graph itself is built from linguistic analysis, not statistical training.

### 1.4 Multi-Scale Primitives

A key insight: different scales of language require different primitive vocabularies.

| Scale | Primitives | What They Decompose |
|-------|-----------|---------------------|
| Word | ~65 NSM semantic primes | Meaning |
| Sentence | ~40 grammatical roles | Structure |
| Paragraph | ~30 discourse relations | Rhetoric |
| Text | Meta-constraints | Context |

Attempting to use semantic primitives for grammatical analysis (or vice versa) is a category error. Each scale has its own language.

### 1.5 Encoding Is Constitutive

The choice of sparse ternary encoding with meaningful zeros *and* meaningful opposites is not an optimization—it's constitutive. The properties of the encoding substrate (quasi-orthogonality, superposition, ternary polarity) enable the operations the architecture requires. Different encoding would yield a different system, not a slower version of the same system.

---

<a name="2-theoretical-foundations"></a>
## 2. Theoretical Foundations

### 2.1 Intellectual Lineage

GFS synthesizes five traditions:

| Tradition | Key Insight | Contribution to GFS |
|-----------|-------------|---------------------|
| **Natural Semantic Metalanguage** (Wierzbicka) | Universal semantic primitives exist | Word-scale primitive vocabulary |
| **Frame Semantics** (Fillmore, Winston) | Understanding is frame activation and slot-filling | Frame patterns as subgraph templates |
| **Hyperdimensional Computing** (Kanerva) | High-D vectors enable symbolic operations | Computational substrate |
| **Orthogonal Ternary Projection** (Vinaik) | Zeros carry information through exclusion | Ternary encoding, bank structure |
| **Society of Mind** (Minsky) | Intelligence emerges from agent interaction | Orchestration layer, K-lines |

### 2.2 The ⟨K, T, I⟩ Framework

Semantic structure is formalized through a triplet:

- **K (Constraints)**: Boundary conditions shaping the possibility space
- **T (Topology)**: Relational structure emerging from constraint navigation
- **I (Intentional Vectors)**: Directional biases shaping traversal

At each scale, these manifest differently:

| Scale | K (Constraints) | T (Topology) | I (Intentional Vectors) |
|-------|-----------------|--------------|-------------------------|
| Word | Primitive decomposition rules | Dense graph of semantic relations | Contextual priming |
| Sentence | Grammatical well-formedness | Parse tree structure | Pragmatic expectation |
| Paragraph | Coherence relations | Discourse graph | Rhetorical purpose |
| Text | Genre/register conventions | Cross-paragraph dependencies | Communicative goal |

### 2.3 Winston's Story Understanding

Patrick Winston's Genesis system demonstrated that intelligence requires story understanding—the ability to recognize narrative patterns and make inferences based on them. GFS implements this through:

1. **Frames as subgraph templates**: A frame (CAUSATION, PREDICATION, TRANSFER, etc.) is a pattern of nodes and edges that can be matched against input
2. **Trans-frames for sequences**: Narrative structure is encoded as sequences of frame transitions
3. **K-lines for memory**: Successful interpretations are stored as activation patterns that can be re-invoked

### 2.4 The Logarithmic Intelligence Spectrum

GFS targets what might be called "Level 2" intelligence on a logarithmic scale:

```
Rock -------- Roomba -------- GFS -------- Human -------- ???
  0              1              2             3             4
```

The goal is not to simulate human-level understanding, but to build something that genuinely *is* more intelligent than current symbolic systems—by having more of the actual thing (situated constraint navigation), not by faking it (statistical pattern matching).

---

<a name="3-the-multi-scale-hierarchy"></a>
## 3. The Multi-Scale Hierarchy

### 3.1 Overview

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                         ORCHESTRATION LAYER                                 │
│                    (Minsky/Winston Minimal Network)                         │
│                                                                             │
│   Few dozen nodes • Learns RULES not MAPPINGS • Routes and interprets      │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│   ┌─────────────────────────────────────────────────────────────────────┐   │
│   │                    TEXT-SCALE CONSTRAINTS                           │   │
│   │                                                                     │   │
│   │  Not primitives—META-CONTEXT that shapes network architecture      │   │
│   │  GENRE • REGISTER • PURPOSE • AUDIENCE • MODE • DOMAIN             │   │
│   └─────────────────────────────────────────────────────────────────────┘   │
│                                    │                                        │
│                                    ▼                                        │
│   ┌─────────────────────────────────────────────────────────────────────┐   │
│   │                    PARAGRAPH-SCALE NETWORK                          │   │
│   │                                                                     │   │
│   │  Discourse Primitives (~30)                                        │   │
│   │  CONTINUATION • CONTRAST • ELABORATION • RESULT • ESCALATION       │   │
│   │  RESOLUTION • TOPIC_SHIFT • CONCESSION • ATTRIBUTION ...           │   │
│   └─────────────────────────────────────────────────────────────────────┘   │
│                                    │                                        │
│                                    ▼                                        │
│   ┌─────────────────────────────────────────────────────────────────────┐   │
│   │                    SENTENCE-SCALE NETWORK                           │   │
│   │                                                                     │   │
│   │  Grammatical Primitives (~40)                                      │   │
│   │  SUBJECT • PREDICATE • OBJECT • TENSE • ASPECT • MOOD              │   │
│   │  VOICE • EMBEDDING • COORDINATION • FOCUS • POLARITY ...           │   │
│   └─────────────────────────────────────────────────────────────────────┘   │
│                                    │                                        │
│                                    ▼                                        │
│   ┌─────────────────────────────────────────────────────────────────────┐   │
│   │                    WORD-SCALE NETWORK                               │   │
│   │                                                                     │   │
│   │  Semantic Primitives (~65 NSM primes)                              │   │
│   │  I • YOU • SOMEONE • THINK • KNOW • GOOD • BAD • BEFORE • AFTER    │   │
│   │                                                                     │   │
│   │  ┌─────────────────────────────────────────────────────────────┐   │   │
│   │  │  DENSE INTERCONNECTIONS                                      │   │   │
│   │  │  Graph traversal • Shortest path similarity                  │   │   │
│   │  │  "incredible" bridges EVALUATORS + INTENSIFIERS + MENTAL    │   │   │
│   │  └─────────────────────────────────────────────────────────────┘   │   │
│   └─────────────────────────────────────────────────────────────────────┘   │
│                                    │                                        │
├────────────────────────────────────▼────────────────────────────────────────┤
│                                                                             │
│                         HDC / VECTOR LAYER                                  │
│                    (The Actual Compute Engine)                              │
│                                                                             │
│   Encodes outputs from all layers as sparse ternary vectors               │
│   Matrix math: bind, bundle, permute, cosine similarity                   │
│   Fast on modern hardware (GPU, TPU, specialized chips)                   │
│   The ONLY part that does heavy computation                               │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

### 3.2 Word Scale: Semantic Primitives

The word-scale network uses the ~65 primes from Natural Semantic Metalanguage:

**Substantives**: I, YOU, SOMEONE, SOMETHING, PEOPLE, BODY  
**Relational**: KIND, PART  
**Determiners**: THIS, SAME, OTHER  
**Quantifiers**: ONE, TWO, SOME, ALL, MUCH, LITTLE  
**Evaluators**: GOOD, BAD  
**Descriptors**: BIG, SMALL  
**Mental Predicates**: THINK, KNOW, WANT, FEEL, SEE, HEAR  
**Speech**: SAY, WORDS, TRUE  
**Actions/Events**: DO, HAPPEN, MOVE  
**Existence**: BE, HAVE, EXIST  
**Life**: LIVE, DIE  
**Time**: WHEN, NOW, BEFORE, AFTER, LONG_TIME, SHORT_TIME, MOMENT  
**Space**: WHERE, HERE, ABOVE, BELOW, FAR, NEAR, INSIDE, SIDE, TOUCH  
**Logical**: NOT, MAYBE, CAN, BECAUSE, IF  
**Intensifiers**: VERY, MORE  
**Similarity**: LIKE

Words decompose into weighted combinations of these primitives:

```
"happy"   → [FEEL: +1, GOOD: +1]
"joyful"  → [FEEL: +1, GOOD: +1, VERY: +1]
"sad"     → [FEEL: +1, BAD: +1]           (note: BAD, not GOOD)
"murder"  → [DO: +1, DIE: +1, WANT: +1, BAD: +1, SOMEONE: +1]
```

This network has the densest interconnections. At this level, graph traversal determines semantic distance.

### 3.3 Sentence Scale: Grammatical Primitives

The sentence-scale network uses grammatical primitives that decompose **structure**, not meaning:

**Roles**: SUBJECT, OBJECT, INDIRECT_OBJECT, COMPLEMENT  
**Predication**: PREDICATE, COPULA, AUXILIARY  
**Modification**: ADJUNCT, ADVERBIAL, ATTRIBUTIVE  
**Embedding**: RELATIVE_CLAUSE, COMPLEMENT_CLAUSE, SUBORDINATE  
**Coordination**: CONJUNCTION, DISJUNCTION, ADVERSATIVE  
**Determination**: DEFINITE, INDEFINITE, DEMONSTRATIVE, QUANTIFIED  
**Tense**: PAST, PRESENT, FUTURE  
**Aspect**: PERFECT, PROGRESSIVE, BOUNDED, UNBOUNDED  
**Mood**: INDICATIVE, SUBJUNCTIVE, IMPERATIVE, INTERROGATIVE  
**Voice**: ACTIVE, PASSIVE, MIDDLE  
**Polarity**: AFFIRMATIVE, NEGATIVE  
**Focus**: TOPIC, COMMENT, FOCUS, PRESUPPOSITION

This network doesn't need to know what "happy" means. It only needs to know that "happy" functions as ATTRIBUTIVE COMPLEMENT in a given sentence.

**Key insight**: Existing parsers (spaCy, Stanford NLP, etc.) already perform this analysis. The sentence-scale network may simply **interface** with a parser rather than learning grammar from scratch.

### 3.4 Paragraph Scale: Discourse Primitives

The paragraph-scale network uses discourse primitives that decompose **rhetorical structure**:

**Coherence**: CONTINUATION, CONTRAST, ELABORATION, RESULT, EXPLANATION  
**Progression**: ESCALATION, RESOLUTION, COMPLICATION, TURNING_POINT  
**Information**: GIVEN, NEW, BACKGROUND, FOREGROUND  
**Topic**: TOPIC_MAINTENANCE, TOPIC_SHIFT, TOPIC_RETURN  
**Stance**: ASSERTION, CONCESSION, QUALIFICATION, EMPHASIS  
**Sequence**: TEMPORAL, CAUSAL, CONDITIONAL, COMPARATIVE  
**Organization**: INTRODUCTION, BODY, CONCLUSION, TRANSITION  
**Attribution**: QUOTATION, REPORTED_SPEECH, CITATION

The **intentional act of paragraph separation** is itself encoded—it signals "new unit of thought" in a way that punctuation does not.

### 3.5 Text Scale: Meta-Constraints

The text-scale is not a network with primitives. It's an **operating system** that configures the other networks.

**Genre**: narrative, expository, argumentative, procedural, descriptive  
**Register**: formal, informal, technical, colloquial, literary  
**Purpose**: inform, persuade, entertain, instruct, express  
**Audience**: expert, general, child, peer, authority  
**Mode**: written, spoken, interactive, broadcast  
**Domain**: legal, medical, scientific, everyday, artistic

These aren't decomposed from text—they're **inferred** from patterns across all lower levels, and then they **constrain** interpretation of everything below.

If TEXT_SCALE determines GENRE=legal:
- Paragraph-scale expects STIPULATION and EXCEPTION patterns
- Sentence-scale expects PASSIVE_VOICE and NOMINALIZATION
- Word-scale activates legal terminology mappings

This is the "mind frame"—configuring *how* content is processed, not processing content itself.

### 3.6 Learning Networks by Scale

Not all scales need learning networks:

| Scale | Learning Network? | Rationale |
|-------|------------------|-----------|
| Word | Minimal (~24 nodes) | Learns connection rules between primitives, not meanings |
| Sentence | No | Interfaces with existing parsers; grammar is finite and specifiable |
| Paragraph | Maybe minimal | Discourse patterns are more variable; may need learned routing |
| Text | No | Meta-constraints are inferred via pattern matching, not learned |
| Orchestrator | Yes (~36 nodes) | Must learn task-specific routing and combination rules |

---

<a name="4-ternary-encoding"></a>
## 4. Ternary Encoding: Zeros, Ones, and Opposites

### 4.1 The Three Values

GFS uses ternary encoding with three semantically distinct values:

| Value | Meaning | Example |
|-------|---------|---------|
| **+1** | Positive activation / presence / alignment | "happy" activates GOOD |
| **-1** | Negative activation / opposite / opposition | "sad" activates GOOD with -1 (i.e., "opposite of GOOD") |
| **0** | Orthogonality / non-applicability / exclusion | "happy" has 0 on SPATIAL primitives |

This is richer than binary encoding, which cannot distinguish "opposite" from "unrelated."

### 4.2 Meaningful Opposites

"Happy" and "sad" are not orthogonal—they're **opposites** in the evaluator dimension:

```
"happy" → [FEEL: +1, GOOD: +1]
"sad"   → [FEEL: +1, GOOD: -1]    ← Note: -1, not 0
```

Both activate FEEL (+1). They are **aligned** on the experiential dimension.
But they have **opposite** polarity on the evaluative dimension (GOOD).

This allows the system to detect:
- **Synonymy**: Same primitives, same polarities
- **Antonymy**: Same primitives, opposite polarities
- **Unrelatedness**: Different primitives (orthogonal)

### 4.3 Meaningful Zeros (Informational Exclusion)

A zero encodes **confident non-applicability**. "Happy" has zero on SPATIAL primitives because emotional states are orthogonal to spatial location.

```
"happy" → [..., ABOVE: 0, BELOW: 0, NEAR: 0, FAR: 0, ...]
"tall"  → [..., ABOVE: +1, BELOW: -1, NEAR: 0, FAR: 0, ...]
```

The zero on ABOVE for "happy" is information: "this concept does not participate in vertical spatial relations."

This is the OTP insight: zeros aren't missing data, they're confident exclusions that constrain interpretation.

### 4.4 Bank Orthogonality

The 8 semantic banks have varying degrees of orthogonality:

**Nearly Orthogonal Banks** (zeros between them are strongly informational):
- MENTAL (Bank 3) ↔ SPACE (Bank 6)
- EVALUATORS (Bank 2) ↔ TIME (Bank 5)

**Overlapping Banks** (zeros are weaker signals; non-zeros are notable):
- EVALUATORS (Bank 2) ↔ INTENSIFIERS (in Bank 2)
- MENTAL (Bank 3) ↔ SPEECH (in Bank 4)

**Implication**: A non-zero weight in the learning network connecting MENTAL to SPATIAL primitives is itself a notable signal—it indicates a concept that bridges usually-orthogonal domains (e.g., "perspective," which is both cognitive and spatial).

### 4.5 The 8 Semantic Banks (8192 = 8 × 1024 dimensions)

```
Bank 0 - SUBSTANTIVES (1024 dims)
    I, YOU, SOMEONE, SOMETHING, PEOPLE, BODY, KIND, PART

Bank 1 - DETERMINERS/QUANTIFIERS (1024 dims)
    THIS, SAME, OTHER, ONE, TWO, SOME, ALL, MUCH, LITTLE

Bank 2 - EVALUATORS/INTENSIFIERS (1024 dims)
    GOOD, BAD, BIG, SMALL, VERY, MORE, LIKE

Bank 3 - MENTAL (1024 dims)
    THINK, KNOW, WANT, FEEL, SEE, HEAR

Bank 4 - ACTIONS/SPEECH (1024 dims)
    SAY, WORDS, TRUE, DO, HAPPEN, MOVE, BE, HAVE, EXIST, LIVE, DIE

Bank 5 - TIME (1024 dims)
    WHEN, NOW, BEFORE, AFTER, LONG_TIME, SHORT_TIME, MOMENT

Bank 6 - SPACE (1024 dims)
    WHERE, HERE, ABOVE, BELOW, FAR, NEAR, INSIDE, SIDE, TOUCH

Bank 7 - LOGICAL (1024 dims)
    NOT, MAYBE, CAN, BECAUSE, IF
```

Each bank contains basis vectors for its primitives, plus additional dimensions for compositional encoding.

---

<a name="5-graph-topology"></a>
## 5. Graph Topology and Semantic Distance

### 5.1 The Word-Scale Semantic Graph

At the word scale, semantic relations form a graph:

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                         WORD-SCALE SEMANTIC GRAPH                           │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│   LAYER 1: PRIMITIVE NODES (62 NSM primes)                                  │
│       [I] [YOU] [THINK] [KNOW] [GOOD] [BAD] [BEFORE] [AFTER] ...           │
│                                                                             │
│   LAYER 2: CATEGORY HUBS                                                    │
│       [EVALUATORS] [MENTAL] [TEMPORAL] [SPATIAL] [LOGICAL] ...             │
│       (Each hub connects to its member primitives)                          │
│                                                                             │
│   LAYER 3: LEXEME NODES (50K words)                                        │
│       [happy] [joyful] [sad] [incredible] [fast] [quick] ...               │
│       (Each word connects to primitives it activates)                       │
│                                                                             │
│   LAYER 4: CONCEPT HUBS (emergent clusters)                                │
│       [POSITIVE_EMOTION] [NEGATIVE_EMOTION] [HIGH_SPEED] ...               │
│       (Emerge from lexeme clustering, not specified a priori)              │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

### 5.2 Edge Types

**DECOMPOSES_TO**: word → primitive  
"happy" DECOMPOSES_TO FEEL, "happy" DECOMPOSES_TO GOOD

**BELONGS_TO**: primitive → category hub  
GOOD BELONGS_TO EVALUATORS

**INSTANTIATES**: word → concept hub  
"happy" INSTANTIATES POSITIVE_EMOTION

**OPPOSES**: word ↔ word (antonymy)  
"happy" OPPOSES "sad"

**RELATES_TO**: word ↔ word (other relations)  
"happy" RELATES_TO "cheerful" (synonymy)

### 5.3 Edge Weights

Edge weights are **computed from primitive overlap**, not learned:

```
weight(A, B) = f(primitives(A) ∩ primitives(B), polarity_alignment)
```

Two words with high primitive overlap and aligned polarities → strong positive weight.
Two words with high primitive overlap and opposing polarities → strong negative weight.
Two words with low primitive overlap → weak weight.

### 5.4 Shortest-Path Similarity

Semantic similarity is computed as inverse path distance:

```
similarity(A, B) = 1 / (1 + shortest_path_length(A, B))
```

Graph traversal algorithms (Dijkstra, Bellman-Ford, or the optimized variant from arXiv:2504.17033) compute shortest paths efficiently.

**Example**:
```
similarity(happy, joyful):
    path: happy → FEEL → joyful            (length 2)
    or:   happy → POSITIVE_EMOTION → joyful (length 2)
    
    similarity = 1/(1+2) = 0.33

similarity(happy, sad):
    path: happy → FEEL → sad               (length 2)
    BUT: happy → POSITIVE_EMOTION (hub)
         sad → NEGATIVE_EMOTION (hub)
         
    Path exists, but polarity is OPPOSITE.
    Antonymy = short path + opposing polarities.
```

### 5.5 Common Hub Detection

Beyond path distance, the system detects **common conceptual hubs**:

```
common_hub(happy, joyful) = POSITIVE_EMOTION
common_hub(happy, sad) = EMOTION (at higher level), but OPPOSITE valence hubs
common_hub(happy, fast) = None (orthogonal domains)
```

Common hubs provide categorical similarity beyond raw path distance.

### 5.6 Density Gradient

Connections become denser at lower levels of abstraction:

```
HIGH LEVEL (sparse connections)
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

   EVALUATORS ─────────────── QUANTIFIERS
        │                          │
        │    (orthogonal: 0)       │
        │                          │

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

LOWER LEVEL (increasingly dense)
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

   GOOD ──────┬───── "excellent"
              │
   VERY ──────┼───── "incredible" ─────── THINK
              │                             │
   BAD ───────┴───── "terrible"            FEEL
                                            │
                                          KNOW

   "incredible" exists in the OVERLAP region.
   It bridges multiple primitive neighborhoods.

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

---

<a name="6-learning-networks"></a>
## 6. Learning Networks: Rules, Not Mappings

### 6.1 The Distinction

GFS uses minimal learning networks that learn **mechanistic rules**, not **memorized mappings**.

**What the network learns**:
- When to form connections between primitives
- How to weight edge strengths
- Patterns that indicate relationship types
- Thresholds for categorical boundaries

**What the network does NOT learn**:
- What specific words mean
- The primitive decompositions themselves
- The graph structure
- Frame definitions
- Similarity between specific pairs

### 6.2 Feature Extraction (Not Identity)

The learning network extracts **structural features** that describe relationship type, not which specific words are involved:

**Primitive Overlap Features**:
- Intersection size
- Jaccard similarity
- Symmetric difference
- Polarity alignment ratio

**Bank Pattern Features**:
- Number of shared active banks
- Activity in evaluative banks (2, 3)
- Activity in action/temporal banks (4, 5)
- Activity in spatial/logical banks (6, 7)

**Graph Distance Features**:
- Shortest path length
- Number of common hubs
- Paths through primitives vs. through concepts

**Structural Features**:
- Same part of speech?
- Same semantic field?
- Inheritance distance
- Frame compatibility score

### 6.3 Rule Learning

From observations, the network extracts rules:

**Observation**: "happy" and "glad" are synonyms.  
**Extracted Rule**: Words sharing [FEEL, GOOD] primitives with aligned polarity → synonymy.

**Observation**: "happy" and "sad" are antonyms.  
**Extracted Rule**: Words sharing primitives with opposing polarity on evaluative dimension → antonymy.

The network learns the **pattern**, not the specific pair. Novel words matching the pattern are correctly classified without having been seen.

### 6.4 Network Size

The learning networks are intentionally minimal:

| Network | Nodes | Purpose |
|---------|-------|---------|
| Word-scale | ~24 | Connection rules between primitives |
| Paragraph-scale | ~24 (if needed) | Discourse pattern recognition |
| Orchestrator | ~36 | Routing and combination rules |

Total learnable parameters: hundreds, not billions.

Training data: ~300 curated examples of relationship types.

This is not "deep learning." It's extracting a small number of mechanistic rules from a small number of principled examples.

---

<a name="7-orchestration-layer"></a>
## 7. The Orchestration Layer

### 7.1 Purpose

The orchestration layer is a Minsky/Winston-style minimal network that **routes** and **interprets** rather than processes content.

It decides:
- Which scale networks to query for a given task
- In what order to apply them
- How to combine their outputs
- When to iterate vs. accept a result

### 7.2 Routing Decisions

| Task | Scales Queried | Rationale |
|------|----------------|-----------|
| "Are these synonyms?" | Word only | Synonym = same primitives |
| "Same meaning?" | Word + Sentence | Need grammatical role too |
| "Good summary?" | Paragraph + Sentence | Need discourse structure + propositions |
| "Same author style?" | All scales | Style emerges from all levels |
| "Legal validity?" | Text + Paragraph + Sentence | Structure matters as much as content |

### 7.3 Learned Routing Rules

The orchestrator learns routing rules from examples:

**Observation**: Synonym tasks need only word-scale.  
**Extracted Rule**: Task type "lexical similarity" → route to word-scale only.

**Observation**: Summarization tasks need paragraph + sentence scales.  
**Extracted Rule**: Task type "summarization" → route to paragraph-scale first, then sentence-scale.

### 7.4 Combination Functions

When multiple scales are queried, their outputs must be combined. The orchestrator learns:

- Weighting between scale outputs
- When to trust one scale over another
- How to detect conflicts between scales
- Resolution strategies for conflicts

### 7.5 Iteration Control

The orchestrator decides when to iterate:

- If confidence is below threshold → refine query and retry
- If scales disagree → query additional scale for arbitration
- If result is ambiguous → request human clarification
- If constraint compression is insufficient → fall back to deeper analysis

---

<a name="8-hdc-interface"></a>
## 8. HDC as Universal Interface

### 8.1 The Role of HDC

Hyperdimensional Computing is the **universal interface language** between all components. It is also the **only compute-heavy part** of the system.

Everything above the HDC layer is:
- Graph structure (static, queryable)
- Routing logic (learned rules, few parameters)
- Merkle verification (hash operations)

Only at the bottom do we perform actual vector math.

### 8.2 Core Operations

The HDC layer provides five operations:

**Bind (⊗)**: Element-wise multiplication  
Creates compound representations dissimilar to inputs.  
`A ⊗ B` encodes "A in the context of B."

**Bundle (⊕)**: Element-wise addition + normalization  
Creates superpositions similar to inputs.  
`A ⊕ B` encodes "A or B" or "A and B together."

**Permute (ρ)**: Circular shift  
Encodes sequence position.  
`ρⁿ(A)` encodes "A at position n."

**Cosine**: Similarity measurement  
Measures alignment between vectors.  
`cos(A, B) ∈ [-1, +1]`

**Project**: Subspace extraction  
Extracts bank-specific components.  
`project(V, bank_i)` returns the bank_i slice of V.

### 8.3 Encoding at Each Scale

**Word encoding**:
```
⟦word⟧ = bundle([prim₁ * weight₁, prim₂ * weight₂, ...])
```

**Sentence encoding**:
```
⟦sentence⟧ = bundle([
    bind(ROLE_subj, ⟦subject⟧),
    bind(ROLE_pred, ⟦predicate⟧),
    bind(ROLE_obj, ⟦object⟧),
    ...
])
```

**Paragraph encoding**:
```
⟦paragraph⟧ = bundle([
    permute(⟦sentence₁⟧, 0),
    permute(⟦sentence₂⟧, 1),
    bind(DISCOURSE_REL, ⟦relation⟧),
    ...
])
```

**Text encoding**:
```
⟦text⟧ = bundle([
    permute(⟦paragraph₁⟧, 0),
    permute(⟦paragraph₂⟧, 1),
    bind(META, ⟦genre⟧),
    bind(META, ⟦register⟧),
    ...
])
```

### 8.4 Hardware Efficiency

HDC operations are highly parallel and memory-efficient:

- Sparse vectors: most operations touch few elements
- Embarrassingly parallel: each dimension is independent
- GPU/TPU optimized: matrix operations are hardware-accelerated
- Fixed dimensionality: memory is predictable

Modern hardware executes these operations in microseconds.

---

<a name="9-merkle-structures"></a>
## 9. Merkle Structures: Verification and Caching

### 9.1 Dual Purpose

Merkle trees serve two functions in GFS:

1. **Verification**: Ensure integrity of semantic structure
2. **Caching**: Accelerate repeated queries through context reuse

### 9.2 Structure

Each level's encoding forms a Merkle tree:

```
TEXT_HASH = hash(paragraph_hashes, meta_constraints)
         │
         ├── PARA_1_HASH = hash(sentence_hashes, discourse_relations)
         │        │
         │        ├── SENT_1_HASH = hash(word_hashes, grammatical_structure)
         │        │        │
         │        │        ├── WORD_1_HASH = hash(primitive_activations)
         │        │        ├── WORD_2_HASH = hash(primitive_activations)
         │        │        └── ...
         │        │
         │        ├── SENT_2_HASH = hash(...)
         │        └── ...
         │
         ├── PARA_2_HASH = hash(...)
         └── ...
```

### 9.3 Verification

Changes at any level propagate upward. The TEXT_HASH verifies the entire interpretation.

To verify a claimed interpretation:
1. Recompute hashes bottom-up
2. Compare to claimed TEXT_HASH
3. Any mismatch indicates tampering or error

### 9.4 Caching for Computational Efficiency

**Key insight**: Once a prompt has been resolved, the Merkle tree can be stored as **limited context**.

**Implication**: Any further prompts in line with that context immediately have a pre-computed graph traversal map.

**Result**: Near-instant production of responses connected to any layer of the decoding pipeline.

**Mechanism**:
```
1. First prompt: Full processing, build Merkle tree
2. Store: TEXT_HASH → {graph_state, scale_outputs, routing_decisions}
3. Second prompt (same context): 
   - Check if context hash matches
   - If yes: reuse cached graph traversals
   - If no: recompute only changed portions
4. Incremental update: Changes propagate only to ancestors
```

### 9.5 Selective Recomputation

Not all changes require full recomputation:

| Change Type | Recomputation Required |
|-------------|----------------------|
| New word (same sentence) | SENT_HASH and above |
| New sentence (same paragraph) | PARA_HASH and above |
| New paragraph | TEXT_HASH only |
| Typo correction | WORD_HASH and above |
| Complete reinterpretation | Full recompute |

This enables efficient incremental processing of ongoing discourse.

---

<a name="10-information-flow"></a>
## 10. Information Flow and Constraint Compression

### 10.1 The Compression Principle

GFS is fundamentally a **constraint compression** system. Each layer reduces the space of possible interpretations:

```
INPUT: Raw text (infinite interpretation space)
   │
   ▼
TEXT-SCALE: Genre/register constraints
   │         (thousands of possibilities)
   ▼
PARAGRAPH-SCALE: Discourse structure constraints
   │              (hundreds of possibilities)
   ▼
SENTENCE-SCALE: Grammatical structure constraints
   │             (tens of possibilities)
   ▼
WORD-SCALE: Semantic decomposition
   │          (few possibilities)
   ▼
HDC COMPUTATION: Vector similarity
   │              (exact answer)
   ▼
OUTPUT: Semantic encoding + confidence + Merkle hash
```

### 10.2 Constraint Ordering

Constraints are applied in order of computational cost (cheapest first):

| Constraint Type | Cost | Reduction Factor |
|-----------------|------|------------------|
| Meta-constraints (genre, register) | O(1) pattern match | Eliminates 90% of interpretations |
| Discourse structure | O(n) paragraph analysis | Eliminates 80% of remaining |
| Grammatical structure | O(n) parsing | Eliminates 90% of remaining |
| Lexical lookup | O(1) dictionary | Handles 99% of tokens |
| Semantic composition | O(d) vector ops | Produces encoding |
| Graph traversal | O(V + E) path finding | Resolves similarity |

By the time expensive operations (graph traversal, HDC computation) are invoked, the problem space has been compressed by orders of magnitude.

### 10.3 Information Flow Example

**Input**: "The bank approved the loan."

**Text-scale**: 
- Context suggests BUSINESS register
- Constrains "bank" toward financial interpretation

**Sentence-scale**:
- "bank" is SUBJECT (noun)
- Eliminates verb senses of "bank"
- "approved" is PREDICATE (past tense, transitive)
- "loan" is OBJECT (noun)

**Word-scale**:
- "bank" (noun, business context) → FINANCIAL_INSTITUTION
- "approved" → [DO, GOOD, BECAUSE, authority-sense]
- "loan" → [HAVE, MONEY, TEMPORARY]

**HDC computation**:
- Bind roles with fillers
- Bundle into sentence vector
- Compute similarity if needed

**Result**: Single coherent interpretation with high confidence.

**Constraint reduction**: From millions of possible interpretations to one, with most reduction happening before any vector math.

---

<a name="11-implementation-roadmap"></a>
## 11. Implementation Roadmap

### 11.1 Phase 1: Word-Scale Foundation

**Objective**: Build and validate the word-scale semantic graph.

**Components**:
1. NSM primitive basis vectors (62 sparse ternary vectors)
2. Lexicon with primitive decompositions (~5K words initially)
3. Graph structure with edge weights from primitive overlap
4. Shortest-path similarity computation
5. Common hub detection

**Validation**:
- Synonym pairs show high similarity
- Antonym pairs show short path + opposite polarity
- Unrelated pairs show long path or no path

### 11.2 Phase 2: Ternary Encoding with Polarity

**Objective**: Implement meaningful zeros and meaningful opposites.

**Components**:
1. Ternary primitive activations (+1, -1, 0)
2. Bank structure (8 × 1024 dimensions)
3. Polarity-aware edge weights
4. Antonymy detection via opposite polarities

**Validation**:
- "happy" and "sad" detected as antonyms (short path, opposite polarity)
- "happy" and "fast" detected as unrelated (orthogonal banks)
- "incredible" bridges multiple categories

### 11.3 Phase 3: Sentence-Scale Integration

**Objective**: Connect grammatical analysis to HDC encoding.

**Components**:
1. Parser interface (spaCy or similar)
2. Grammatical role vectors
3. Role-filler binding
4. Sentence vector composition

**Validation**:
- "The cat is big" ≈ "The feline is large" (same frame, same slots)
- "The cat is big" ≉ "The big cat" (different structure despite same words)

### 11.4 Phase 4: Minimal Learning Networks

**Objective**: Implement the orchestrator and word-scale connection learner.

**Components**:
1. Feature extraction functions
2. Small networks (~24-36 nodes)
3. Rule learning from curated examples (~300)
4. Routing logic

**Validation**:
- Correct routing for different task types
- Rules generalize to unseen word pairs
- Network size remains minimal

### 11.5 Phase 5: Merkle Caching

**Objective**: Implement verification and caching infrastructure.

**Components**:
1. Hash computation at each level
2. Merkle tree construction
3. Cache storage and retrieval
4. Incremental update logic

**Validation**:
- Follow-up queries use cached structure
- Response time decreases for context-aligned queries
- Integrity verification catches modifications

### 11.6 Phase 6: Paragraph and Text Scales

**Objective**: Complete the multi-scale hierarchy.

**Components**:
1. Discourse primitive vocabulary
2. Paragraph-scale encoding
3. Meta-constraint inference
4. Text-scale configuration

**Validation**:
- Discourse structure correctly identified
- Genre/register affects lower-level interpretation
- Full text encoding captures multi-paragraph structure

---

<a name="12-open-questions"></a>
## 12. Open Questions

### 12.1 Theoretical Questions

**Primitive Completeness**: Are 62 NSM primes sufficient? Are there meanings that resist decomposition?

**Cross-Linguistic Validity**: Do the encodings transfer across languages? NSM claims universality, but encoding may be language-specific.

**Compositional Limits**: What semantic phenomena cannot be captured by bind/bundle/permute?

**Frame Inventory**: How many frames are needed? Is there a finite complete set?

### 12.2 Engineering Questions

**Lexicon Scale**: How do we scale from 5K to 50K words efficiently?

**Parser Integration**: Which parser is optimal? How do we handle parser errors?

**Graph Algorithm Choice**: When does Dijkstra suffice? When is the optimized Bellman-Ford needed?

**Caching Strategy**: How long should context caches persist? How do we manage cache invalidation?

### 12.3 Validation Questions

**Human Alignment**: Do similarity scores match human judgments?

**Task Performance**: Does the system improve downstream task performance?

**Edge Cases**: How do we handle metaphor, irony, ambiguity, novel constructions?

**Failure Modes**: When does the system fail? How does it report failure?

---

## Conclusion

Geometric Frame Semantics provides a principled architecture for computing meaning through:

1. **Multi-scale hierarchical processing** with appropriate primitives at each level
2. **Ternary encoding** distinguishing presence, absence, and opposition
3. **Graph-theoretic similarity** via shortest-path computation
4. **Minimal learning networks** that extract rules, not mappings
5. **Merkle-verified structures** for both integrity and computational efficiency
6. **Constraint compression** that reduces problem space before expensive computation

The result is a system where:
- Most processing is cheap constraint application
- Heavy computation (HDC) happens only at the final layer
- Context is cached for efficient incremental processing
- Interpretations are verifiable and interpretable
- Generalization follows from mechanistic rules, not statistical patterns

This is not a complete implementation specification—it is an architectural vision that provides the conceptual framework for building a tractable, interpretable, and principled approach to computational semantics.

---

**Document Version 1.0**  
**December 2025**

*"Meaning is not in the symbols, but in the geometry of their relationships."*

---

*End of Document*

## Related Concepts

- [[Geometric Semantic Encoding]] — Base encoding system
- [[Orthogonal Ternary Projection]] — Ternary encoding foundations
- [[Multi-Scale Lens Architecture]] — Multi-scale processing
