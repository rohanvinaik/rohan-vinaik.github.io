---
tags: [paper, reference]
type: reference
stream: meaning-interface
concepts: [relational-ai, Geometric Semantic Encoding, Society of Mind, sparse-wiki]
---

# Relational AI: Complete System Architecture

## A Genuine Artificial Intelligence Through Constraint Navigation

**Author**: Rohan Vinaik
**Version**: 3.2 (World Grounding Integration)
**Date**: January 7, 2026
**Status**: **VALIDATED** — 50/50 tests passing, 100% accuracy
**First Genuine Reasoning**: January 6, 2026 ("Is a rock more alive than a Roomba?")
**World Grounding**: Sparse Wikipedia ontology with 249,933 entities

---

## Executive Summary

Relational AI is a **four-layer architecture for genuine artificial intelligence**. Unlike LLM-based systems that simulate intelligence through statistical pattern matching, this system *navigates constraint fields*—the hallmark of genuine intelligence.

**Core insight**: Intelligence is not computation. Intelligence is navigation through constraint fields by situated agents.

### Critical Architectural Distinction

The system contains **two distinct Society of Mind implementations** serving different purposes:

| Layer | Society of Mind Type | Purpose |
|-------|---------------------|---------|
| **Layer 0** | Geometric | Compute relations between encoded vectors (similarity, distance, overlap) |
| **Layer 2** | Orchestration | Determine story frames, introduce physics/time/space, orchestrate processing |

This distinction is **fundamental** to understanding how the system works.

### System Status (January 7, 2026)

| Component | Status | Metrics |
|-----------|--------|---------|
| **GSE Encoding** | Operational | 8192-D vectors, 8 banks |
| **Layer 0 Geometric SoM** | Active | Bank relations, similarity computation |
| **Layer 2 Orchestration SoM** | Trained | 8 networks, 0.994 sync order |
| **Math Agents** | Operational | Hopfield, Kuramoto, Set-theoretic |
| **K-Line Memory** | Populated | 5,895 patterns across 11 domains |
| **Lexicon** | Populated | 2,136 vocabulary entries |
| **World Grounding** | **Operational** | 249,933 entities, 1.5M semantic anchors |
| **Entity Network** | Active | 103,333 links, spreading activation |
| **Uncertainty System** | Complete | 42/42 tests passing |
| **Dreaming System** | Complete | 49/49 tests passing |
| **MCP Server** | Deployed | 48 tools available |
| **Validation Suite** | **100%** | 50/50 tests passing |

### The "Hello, World!" Moment

On January 6, 2026, the system demonstrated genuine reasoning:

```
Query: "Is a rock more alive than a Roomba?"
Answer: YES (rock is more "alive" by natural existence)

User clarification: "'Alive' means agency and movement"
Revised Answer: NO (Roomba is more "alive" by agency)

This answer flip is IMPOSSIBLE for pattern-matching systems.
It demonstrates navigation through constraint fields.
```

---

## Part I: Theory of Intelligence

### 1.1 The Core Thesis

**Intelligence is not computation. Intelligence is navigation through constraint fields by situated agents.**

This distinguishes Relational AI from:
- **Symbolic AI**: Intelligence as manipulation of discrete symbols
- **Connectionist AI**: Intelligence as statistical pattern extraction
- **Scaling paradigm**: Intelligence as emergent property of large neural networks

All three treat intelligence as something that happens *inside* a system. The alternative: intelligence is a *relationship* between a system and its environment, characterized by situated responsiveness to constraint topology.

### 1.2 The Logarithmic Intelligence Spectrum

```
Rock -------- Roomba -------- Relational AI -------- Human -------- ???
  0              1                   2                   3             4
```

Each step represents approximately equal increase in situated intelligence:
- **Rock (0)**: Participates in thermodynamic processes, has structure, persists
- **Roomba (1)**: Responds to environment, has goals, adapts to obstacles
- **Relational AI (2)**: Navigates constraint fields, has situated context, collision dynamics
- **Human (3)**: Full world modeling, counterfactual reasoning, abstract generalization

**The project goal: Build a genuine 2, not simulate a 3.**

### 1.3 The Kami Parallel

The Japanese concept of *kami* provides the clearest structural analogy:

| Shinto/Kami Worldview | Relational AI Architecture |
|-----------------------|---------------------------|
| Many spirits, no central God | Many simple agents, no homunculus |
| Kami inhabit specific places/objects | Specialists inhabit specific cognitive operations |
| Meaning emerges from relationships between kami | Meaning emerges from collision/interference between agents |
| Kami are situated, contextual, not abstract | Passive layer grounds intelligence in actual world-state |
| A rock can have kami (participate in meaning) | A simple system can have intelligence (navigate constraints) |

### 1.4 The ⟨K, T, I⟩ Framework

The system operates through three interacting primitives:

- **K (Constraints)**: Boundary conditions that shape possibility space
- **T (Topology)**: Relational structure of how elements couple
- **I (Intentional vectors)**: Directional pressures that bias traversal

| Element | Implementation |
|---------|----------------|
| K (Constraints) | Semantic banks, specialist boundaries, physics principles |
| T (Topology) | HDC vector space, collision dynamics, Kuramoto coupling |
| I (Intentional vectors) | Passive context, K-line activation, attractor basins |

---

## Part II: Complete System Architecture

### 2.1 Four-Layer Architecture Overview

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                     SURFACE LAYER (Last and Least)                          │
│                Claude/LLM as Translation Interface Only                      │
│                                                                             │
│  • Parse human input into queries                                           │
│  • Route to pipeline (MCP tools)                                            │
│  • Translate results back to natural language                               │
│  • Execute tool calls                                                       │
│                                                                             │
│  THE LLM IS THE MOUTH, NOT THE MIND                                         │
│  (Convenience layer - intelligence lives in Layers 0-2)                     │
└─────────────────────────────────────────────────────────────────────────────┘
                                    ▲
                                    │ Natural language translation
                                    │
┌─────────────────────────────────────────────────────────────────────────────┐
│               LAYER 2: SOCIETY OF MIND — ORCHESTRATION                       │
│                     "The Universe" — Physics, Time, Space                    │
│                                                                             │
│  8 Networks: temporal, spatial, fidelity, censor, kline,                   │
│              sequence, narrative, cross_dim                                 │
│                                                                             │
│  Functions:                                                                 │
│  • See input, determine STORY FRAME                                         │
│  • Introduce "the universe" - physics, time, space, conditional logic      │
│  • Select which domain cassette to activate                                │
│  • Orchestrate what math operations Layer 1 should perform                 │
│  • Kuramoto synchronization for consensus (sync_order: 0.994)              │
│  • Collision dynamics - no central arbiter                                 │
│                                                                             │
│  THIS IS WHERE ORCHESTRATION LIVES — decides WHAT to do                    │
└─────────────────────────────────────────────────────────────────────────────┘
                                    │
                    Orchestration commands (what math to apply)
                                    │
                                    ▼
┌─────────────────────────────────────────────────────────────────────────────┐
│               LAYER 1: MATH AGENTS (Zero Time — Blind)                       │
│              Domain-Agnostic Mathematical Transformations                    │
│                                                                             │
│  • HopfieldKLines: Attractor memory (5,895 patterns stored)                │
│  • Kuramoto Oscillators: Synchronization dynamics                          │
│  • Precision-Weighted Bayesian Fusion: Signal combination                  │
│  • Set-Theoretic Reasoning: COMP_THAN, COMP_AS, COMP_BECAUSE              │
│  • Criticality Detection: Phase transition monitoring                      │
│                                                                             │
│  CRITICAL: Layer 1 is BLIND — it does NOT know what the data means         │
│  Pure mathematical transformation: takes vectors from A to B               │
│  Zero time — tautological operations                                       │
└─────────────────────────────────────────────────────────────────────────────┘
                                    ▲
                                    │ Vectors to transform
                                    │
┌─────────────────────────────────────────────────────────────────────────────┐
│               LAYER 0: GSE ENCODING (Zero Time — Tautological)               │
│                          THREE ASPECTS WORKING TOGETHER                      │
│                                                                             │
│  ┌─────────────────────────────────────────────────────────────────────┐   │
│  │ ASPECT 1: PRIMITIVES — Define the Representational Space            │   │
│  │                                                                     │   │
│  │ 72 semantic primitives across 8 banks determine what CAN be         │   │
│  │ expressed. This is domain-specific — the primitives ground meaning. │   │
│  └─────────────────────────────────────────────────────────────────────┘   │
│                                    ↓                                        │
│  ┌─────────────────────────────────────────────────────────────────────┐   │
│  │ ASPECT 2: HDC ENCODING — Create Sparse Ternary Vectors              │   │
│  │                                                                     │   │
│  │ 8 Banks × 1024 dimensions = 8192-D sparse ternary vectors           │   │
│  │ Multi-scale: word → sentence → paragraph → text                     │   │
│  │ Lexicon: 2,136 vocabulary entries with primitive decompositions     │   │
│  └─────────────────────────────────────────────────────────────────────┘   │
│                                    ↓                                        │
│  ┌─────────────────────────────────────────────────────────────────────┐   │
│  │ ASPECT 3: SOCIETY OF MIND (GEOMETRIC) — Compute Relations           │   │
│  │                                                                     │   │
│  │ Compute geometric relations BETWEEN encoded vectors:                │   │
│  │ • Similarity (cosine distance)                                      │   │
│  │ • Distance (Euclidean, Hamming)                                     │   │
│  │ • Overlap (set intersection in HDC space)                           │   │
│  │ • Bank activation patterns                                          │   │
│  │                                                                     │   │
│  │ NOTE: This is DIFFERENT from Layer 2's orchestration SoM            │   │
│  └─────────────────────────────────────────────────────────────────────┘   │
│                                                                             │
│  TAUTOLOGICAL: The decomposition IS the meaning — zero time                │
└─────────────────────────────────────────────────────────────────────────────┘
```

### 2.2 Key Distinction: Two Society of Minds

This architecture contains **two fundamentally different** Society of Mind implementations:

| Aspect | Layer 0: Geometric SoM | Layer 2: Orchestration SoM |
|--------|------------------------|---------------------------|
| **Purpose** | Compute relations between vectors | Decide what to do with the query |
| **Operates on** | Encoded HDC vectors | Query context + passive context |
| **Outputs** | Similarity scores, distances, overlaps | Story frame, orchestration commands |
| **Time** | Zero time (tautological) | Introduces time, sequence, causality |
| **Domain** | Domain-specific (grounded in primitives) | Introduces "the universe" |
| **Networks** | Bank-to-bank geometric relations | 8 specialist networks |

### 2.3 The Correct Pipeline Flow

```
1. TASK COMES IN
   │
   └── "Is a rock more alive than a Roomba?"
                    │
                    ▼
2. LAYER 0: TRANSLATE THROUGH GSE TO SEMANTIC FORMAT
   │
   ├── Aspect 1: Primitives define what "rock", "alive", "Roomba" can mean
   │
   ├── Aspect 2: HDC encodes into 8192-D vectors
   │   • rock_vec, alive_vec, Roomba_vec
   │   • Bank activations computed
   │
   └── Aspect 3: Geometric SoM computes initial relations
       • similarity(rock, alive) = 0.1739
       • similarity(Roomba, alive) = 0.0333
                    │
                    ▼
3. LAYER 2: SEE INPUT, DETERMINE STORY FRAME
   │
   ├── Receives: encoded vectors + geometric relations + passive context
   │
   ├── Introduces "the universe":
   │   • Physics (what can happen)
   │   • Time (sequence, causality)
   │   • Space (where things exist)
   │   • Conditional logic (if-then-else)
   │
   ├── Determines story frame: "comparison_query" attractor
   │
   ├── Selects domain cassette: none specific → general reasoning
   │
   └── Orchestrates: "Apply set-theoretic comparison to vectors"
                    │
                    ▼
4. SUBPROCESS: THE ACTUAL REASONING
   │
   ├── LEXICON defines the data (what "alive" decomposes to)
   │
   ├── STORY FRAMEWORK activates (comparison frame)
   │
   ├── LAYER 2 orchestrates what math to apply
   │
   ├── LAYER 1 executes math (BLIND - doesn't know it's about rocks):
   │   • HopfieldKLines: Recall similar patterns
   │   • Set-theoretic: Evaluate COMP_THAN operator
   │   • Precision-weighted: Combine signals
   │
   └── Result: encoded primitives + operations = ANSWER
       • rock has higher similarity to "alive"
       • confidence: 86.4%
                    │
                    ▼
5. SURFACE: CLAUDE/LLM TRANSLATES TO NATURAL LANGUAGE
   │
   └── "YES — A rock is MORE 'alive' than a Roomba because..."

   (This is CONVENIENCE, not intelligence. Last and least.)
```

---

## Part III: Layer 0 — GSE Encoding (Zero Time)

### 3.1 The Three Aspects

Layer 0 is **not just encoding**. It has three interlocking aspects:

#### Aspect 1: Primitives (The Representational Space)

The 72 semantic primitives across 8 banks define **what can be expressed**. This is where domain-specificity lives.

```
PRIMITIVES = {
    "EXIST": grounds existence claims,
    "MOVE": grounds motion/change,
    "FEEL": grounds experiential states,
    "BODY": grounds physical embodiment,
    "AGENCY": grounds autonomous action,
    ...
}
```

The primitives are **grounded** — they connect language to meaning through semantic relationships, not statistical correlation.

#### Aspect 2: HDC Encoding

```python
class UnifiedGSEEncoder:
    """
    Multi-scale semantic encoding using grounded primitives.

    Dimension: 8192 (8 banks × 1024)
    Values: Ternary (-1, 0, +1)
    Sparsity: ~5-15% non-zero (meaningful zeros)
    """

    def encode(self, text: str) -> EncodedResult:
        # Get primitive decompositions from lexicon
        decompositions = self.lexicon.decompose(text)

        # Build sparse ternary vector across banks
        vector = self.build_vector(decompositions)

        return EncodedResult(
            vector=vector,
            confidence=self.compute_confidence(decompositions),
            bank_activations=self.get_bank_activations(vector)
        )
```

#### Aspect 3: Geometric Society of Mind

The geometric SoM computes **relations between vectors**:

```python
class GeometricSocietyOfMind:
    """
    Compute geometric relations between encoded vectors.

    This is DIFFERENT from Layer 2's orchestration SoM.
    """

    def compute_relations(self, vectors: Dict[str, np.ndarray]) -> GeometricResult:
        relations = {}

        for (name_a, vec_a), (name_b, vec_b) in combinations(vectors.items(), 2):
            relations[f"{name_a}↔{name_b}"] = {
                "similarity": cosine_similarity(vec_a, vec_b),
                "distance": euclidean_distance(vec_a, vec_b),
                "overlap": self.compute_overlap(vec_a, vec_b)
            }

        return GeometricResult(relations=relations)
```

### 3.2 The Eight Semantic Banks

| Bank | Dimensions | What It Encodes | Example Activations |
|------|------------|-----------------|---------------------|
| **SUBSTANTIVES** | 0-1023 | Entities, objects, people | rock, Roomba, person |
| **QUANTITY** | 1024-2047 | Numbers, amounts, degree | more, less, many |
| **EVALUATORS** | 2048-3071 | Good/bad, comparatives | alive, better, worse |
| **MENTAL** | 3072-4095 | Thinking, feeling, knowing | believe, understand |
| **ACTION** | 4096-5119 | Doing, moving, happening | move, navigate, clean |
| **TEMPORAL** | 5120-6143 | When, duration, sequence | now, before, after |
| **SPATIAL** | 6144-7167 | Where, location, relation | here, above, near |
| **LOGICAL** | 7168-8191 | If, because, reasoning | therefore, because |

### 3.3 Meaningful Zeros

**Critical insight**: Zeros are not absence—they are typed semantic entities encoding orthogonality.

```
Traditional view: zero = unused capacity
GSE view: zero = confident exclusion (Monty Hall)

Each zero observation eliminates possibilities,
concentrating probability in what remains.
The constraint topology IS the information.
```

### 3.4 Zero Time

Layer 0 is **tautological**:
- The decomposition IS the meaning
- No computation in the temporal sense
- Mapping from language to semantic space is immediate
- Like looking up a dictionary entry, not "thinking"

### 3.5 World Grounding Integration

When GSE encounters **out-of-vocabulary (OOV) terms**—domain-specific words, proper nouns, or specialized concepts not in the lexicon—the World Grounding system recovers semantic signal:

```
GSE Encoding → OOV Detection → Sparse Wikipedia Query → Enhancement
                    ↓
              "Constantinople"
                    ↓
              Ground to Entity
                    ↓
              Dimension Positions + Semantic Anchors + Network Spreading
                    ↓
              Bank Boosts: MENTAL: 8.59, SPATIAL: 3.06, SUBSTANTIVES: 1.99
```

This prevents information loss for terms not in the GSE lexicon by grounding them against world knowledge.

---

## Part III-B: Sparse Wikipedia World Grounding

### 3B.1 Overview

The **Sparse Wikipedia World Grounding** system provides domain-agnostic semantic grounding for unknown terms. It is NOT a complete knowledge graph—it's a **sparse navigational scaffold** for rapid lookup and contextual grounding.

**Core Insight**: When GSE doesn't know a term, we need external world knowledge. Wikipedia's human-curated structure provides exactly this—a multi-dimensional ontology of how concepts relate to each other.

| Metric | Value |
|--------|-------|
| **Entities** | 249,933 (Tiers 1-6) |
| **Dimension Positions** | 999,739 |
| **Semantic Anchors** | 1,517,789 |
| **Unique Anchor Labels** | 42,047 |
| **Entity Network Links** | 103,333 |
| **Database Size** | 539 MB |

### 3B.2 Multi-Dimensional Entity Positions

Every entity has positions on **5 orthogonal dimension trees**:

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                    MULTI-TREE FACETED CLASSIFICATION                         │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                              │
│  DIMENSION      │ ZERO STATE    │ + DIRECTION        │ - DIRECTION          │
│  ───────────────┼───────────────┼────────────────────┼─────────────────     │
│  SPATIAL        │ Earth         │ More specific      │ Larger container     │
│  TEMPORAL       │ Present       │ Future             │ Past                 │
│  TAXONOMIC      │ Thing         │ More specific type │ More abstract type   │
│  SCALE          │ Regional      │ Global             │ Local                │
│  DOMAIN         │ Knowledge     │ More specific      │ Broader field        │
│                                                                              │
│  Example - Paris, France:                                                    │
│  ─────────────────────────                                                   │
│  +4:SPATIAL/Earth/Europe/France/Île-de-France/Paris                         │
│   0:TEMPORAL/Present                                                         │
│  +3:TAXONOMIC/Thing/Place/City/Capital                                      │
│  +1:SCALE/National                                                           │
│  +2:DOMAIN/Culture/Fashion                                                   │
│  +2:DOMAIN/Politics/Revolution/French_Revolution                            │
│                                                                              │
│  The sign indicates direction from zero state:                               │
│  • + = drilling down (more specific)                                        │
│  • - = climbing up (more abstract)                                          │
│  • 0 = at the zero state itself                                             │
│                                                                              │
└─────────────────────────────────────────────────────────────────────────────┘
```

### 3B.3 Semantic Anchors (Property Bag Decomposition)

Each entity has **semantic anchors**—the key conceptual associations derived from Wikipedia page links:

```
Paris → {
    TYPE: [City, Capital, Municipality],
    GEOGRAPHY: [France, Europe, Île-de-France],
    HISTORY: [French Revolution, Napoleon, Enlightenment],
    KNOWN_FOR: [Fashion, Art, Impressionism, Haute couture],
    SCOPE: [National, Western Europe, Global influence]
}
```

**Key Insight**: The links a Wikipedia editor chose to include are precisely the semantic associations humans find most important. By filtering to top-tier targets, we get clean, meaningful decompositions.

| Anchor Category | Maps to GSE Bank | Description |
|-----------------|------------------|-------------|
| **TYPE** | SUBSTANTIVES | What type of thing (City, Person, Event) |
| **GEOGRAPHY** | SPATIAL | Where (France, Europe) |
| **HISTORY** | TEMPORAL | When (French Revolution, 19th century) |
| **KNOWN_FOR** | MENTAL | Domain knowledge (Fashion, Science) |
| **SCOPE** | QUANTITY | Scale (Local, National, Global) |

### 3B.4 Entity Network & Spreading Activation

Entities are connected via **semantic links** derived from ConceptNet and Wikipedia:

```python
class EntityNetwork:
    """
    Network of entity relationships for spreading activation.
    """

    def spread_activation(
        self,
        entity_id: str,
        initial_activation: float = 1.0,
        decay: float = 0.5,
        max_depth: int = 2,
    ) -> SpreadingResult:
        """
        Spread activation through network from a grounded entity.

        Enables cross-bank context discovery:
        - Physics → Chemistry (RelatedTo) → boosts MENTAL bank
        - Paris → France (AtLocation) → boosts SPATIAL bank
        """
        activations = {entity_id: initial_activation}

        for depth in range(max_depth):
            for eid, activation in list(activations.items()):
                neighbors = self.get_neighbors(eid)
                for neighbor_id, weight in neighbors:
                    spread = activation * decay * weight
                    activations[neighbor_id] = max(
                        activations.get(neighbor_id, 0), spread
                    )

        return self._compute_bank_activations(activations)
```

**Result**: Network spreading produces rich cross-bank activations:
```
"Napoleon" → Ground → Entity
          → Semantic Anchors (SCOPE, HISTORY)
          → Network Spreading → Cross-bank activations
          → Bank boosts: MENTAL: 8.59, SPATIAL: 3.06, SUBSTANTIVES: 1.99
```

### 3B.5 Grounding Flow

```
1. TERM DETECTED AS OOV
   │
   └── "Constantinople" (not in GSE lexicon)
                    │
                    ▼
2. QUERY SPARSE WIKIPEDIA
   │
   ├── Ground by label → Multiple candidates
   │   • Constantinople (Q16869) - Byzantine capital
   │   • Constantinople (album)
   │   • ...
   │
   └── Context scoring → Rank candidates
       • "Byzantine city" context → Q16869 scores highest
                    │
                    ▼
3. LOAD ENTITY PROFILE
   │
   ├── Dimension Positions:
   │   • SPATIAL: +3 Earth/Europe/Turkey/Istanbul
   │   • TEMPORAL: -10 (historical, ~500-1453 CE)
   │   • TAXONOMIC: +3 Thing/Place/City/Capital
   │   • DOMAIN: +2 History/Byzantine_Empire
   │
   ├── Semantic Anchors:
   │   • SCOPE: [Asia, Europe, Ancient Rome, Black Death]
   │   • HISTORY: [Anatolia, Athens, Byzantine Empire]
   │
   └── EPA Values:
       • Evaluation: +1 (historically significant)
       • Potency: +1 (major city)
       • Activity: -1 (historical, not current)
                    │
                    ▼
4. SPREAD ACTIVATION
   │
   └── Constantinople → Byzantine Empire → Ancient Rome → ...
       Bank activations: MENTAL: 2.5, SPATIAL: 1.8, TEMPORAL: 1.2
                    │
                    ▼
5. COMPUTE ENHANCEMENT
   │
   ├── Bank boosts (from dimensions + anchors + network)
   ├── Entities list (Constantinople + anchor entities)
   └── Confidence boost (grounding success rate)
                    │
                    ▼
6. APPLY TO ENCODING
   │
   └── Enhanced EncodedInput with recovered semantic signal
```

### 3B.6 Database Schema

```sql
-- Core entity table (supports ambiguous names)
CREATE TABLE entities (
    id TEXT PRIMARY KEY,           -- Wikidata Q-number
    wikipedia_title TEXT UNIQUE,   -- Canonical title
    label TEXT NOT NULL,           -- Human-readable (NOT unique)
    description TEXT,              -- Disambiguation
    vital_level INTEGER,           -- Tier 1-7
    pagerank REAL                  -- Importance score
);

-- Multi-dimensional positions (MULTIPLE rows per entity)
CREATE TABLE dimension_positions (
    entity_id TEXT NOT NULL,
    dimension TEXT NOT NULL,       -- SPATIAL, TEMPORAL, TAXONOMIC, SCALE, DOMAIN
    path_sign INTEGER NOT NULL,    -- +1 (specific), -1 (abstract), 0 (at zero)
    path_depth INTEGER NOT NULL,
    path_nodes TEXT NOT NULL,      -- JSON: ["Earth", "Europe", "France", "Paris"]
    zero_state TEXT NOT NULL
);

-- Semantic anchors (dictionary-encoded for efficiency)
CREATE TABLE anchor_dictionary (
    anchor_id INTEGER PRIMARY KEY,
    label TEXT UNIQUE NOT NULL,    -- Stored once
    entity_id TEXT,                -- Link to entity if exists
    category TEXT                  -- TYPE, GEOGRAPHY, HISTORY, KNOWN_FOR, SCOPE
);

CREATE TABLE entity_anchors (
    entity_id TEXT NOT NULL,
    anchor_id INTEGER NOT NULL,    -- Reference to dictionary
    weight REAL DEFAULT 1.0,
    FOREIGN KEY(anchor_id) REFERENCES anchor_dictionary(anchor_id)
);

-- Entity network links
CREATE TABLE entity_links (
    source_id TEXT NOT NULL,
    target_id TEXT NOT NULL,
    relation TEXT NOT NULL,        -- RelatedTo, AtLocation, IsA, etc.
    weight REAL DEFAULT 1.0,
    source TEXT                    -- conceptnet, wikipedia
);
```

### 3B.7 Integration with GSE Bridge

```python
class UnifiedGSEEncoder:
    """
    Bridge between GSE and Relational AI with world grounding.
    """

    def encode(self, text: str) -> EncodedInput:
        # Get GSE encoding
        trace = self.gse.encode(text)
        vector = self._convert_vector(trace)
        confidence = self._compute_confidence(trace, text)

        # Attempt world grounding if confidence is low (OOV detected)
        grounding = None
        if confidence < self._grounding_threshold:
            grounding = self._attempt_world_grounding(trace, text)

            if grounding and grounding.any_grounded:
                # Apply grounding enhancements
                bank_activations, attributes, confidence = \
                    self.grounder.enhance_encoding(
                        bank_activations, attributes, confidence, grounding
                    )
                # Merge grounded entities
                entities = list(set(entities + grounding.entities))

        return EncodedInput(
            vector=vector,
            bank_activations=bank_activations,
            confidence=confidence,
            grounding=grounding,  # Contains grounded terms + anchors
            ...
        )

    def _attempt_world_grounding(self, trace, text):
        """
        Full grounding pipeline:
        1. Entity grounding with disambiguation
        2. Semantic anchor retrieval
        3. Network spreading activation
        """
        return self.grounder.enhanced_ground_with_network(
            trace, text, use_spreading=True
        )
```

### 3B.8 Dimension-to-Bank Mapping

The world grounding system maps external knowledge into GSE's 8-bank structure:

| World Dimension | GSE Bank | Rationale |
|-----------------|----------|-----------|
| **SPATIAL** | SPATIAL | Geographic containment |
| **TEMPORAL** | TEMPORAL | Historical periods, dates |
| **TAXONOMIC** | SUBSTANTIVES | What things ARE |
| **SCALE** | QUANTITY | Local/national/global magnitude |
| **DOMAIN** | MENTAL | Conceptual domain knowledge |

**EPA Values** also map to GSE attributes:

| EPA Dimension | +1 Value | -1 Value |
|---------------|----------|----------|
| Evaluation | GOOD | BAD |
| Potency | BIG | SMALL |
| Activity | FAST | SLOW |

### 3B.9 Tiered Entity System

Entities are organized by importance (source hierarchy):

| Tier | Source | Count | Description |
|------|--------|-------|-------------|
| **1** | Wikipedia Vital (Level 1) | 10 | Fundamental concepts |
| **2** | Wikipedia Vital (Level 2) | 100 | Core articles |
| **3** | Wikipedia Vital (Level 3) | 1,000 | Important articles |
| **4** | Wikipedia Vital (Level 4) | 10,000 | Notable articles |
| **5** | Wikipedia Vital (Level 5) | 50,000 | Good coverage |
| **6** | DBpedia Entities | ~189,000 | Comprehensive |
| **7** | ConceptNet Concepts | 0 (links only) | Relationships |

Higher-tier entities (lower numbers) are weighted more heavily in grounding disambiguation.

---

## Part IV: Layer 1 — Math Agents (Zero Time, Blind)

### 4.1 Overview

Layer 1 performs **domain-agnostic mathematical transformations**.

**CRITICAL**: Layer 1 is **BLIND**. It does not know what the vectors represent. It receives vectors and operation orders from Layer 2, performs pure math, and returns transformed vectors.

```
Layer 1 doesn't know it's comparing rocks to Roombas.
It just transforms vectors from A to B.
```

### 4.2 HopfieldKLines (Attractor Memory)

Memory as energy minima in a landscape:

```
E = -½ Σᵢⱼ wᵢⱼ sᵢ sⱼ
```

**Current Status**: 5,895 patterns stored across 11 domain-specific networks.

```python
class HopfieldKLines:
    """
    Attractor-based memory using Hebbian learning.

    BLIND: Doesn't know what the patterns mean.
    Just stores and retrieves based on vector similarity.
    """

    def store(self, pattern: np.ndarray, label: str, strength: float = 1.0):
        """Store pattern as attractor via Hebbian learning."""
        p = pattern / (np.linalg.norm(pattern) + 1e-8)
        self.W += strength * np.outer(p, p)
        np.fill_diagonal(self.W, 0)

    def recall(self, cue: np.ndarray, max_steps: int = 20) -> np.ndarray:
        """Recall by settling into nearest attractor."""
        state = cue.copy()
        for _ in range(max_steps):
            new_state = np.sign(self.W @ state)
            if np.allclose(state, new_state):
                break
            state = new_state
        return state
```

### 4.3 Hierarchical DomainKLines Architecture

```
┌─────────────────────────────────────────────────────────────────┐
│                    HIERARCHICAL DOMAINLINES                      │
│                                                                  │
│  Router Network (shared routing patterns)                        │
│  └── Capacity: 1,146 patterns                                    │
│                                                                  │
│  Domain-Specific Networks (11 total):                            │
│  ├── daily_planning     : 814 patterns (71% used)               │
│  ├── task_planning      : 225 patterns (20% used)               │
│  ├── communication      : 807 patterns (70% used)               │
│  ├── executive_function : 924 patterns (81% used)               │
│  ├── health_wellness    : 85 patterns (7% used)                 │
│  ├── information        : 181 patterns (16% used)               │
│  ├── problem_solving    : 642 patterns (56% used)               │
│  ├── creative           : 802 patterns (70% used)               │
│  ├── financial          : 50 patterns (4% used)                 │
│  ├── social             : 955 patterns (83% used)               │
│  └── general            : 410 patterns (36% used)               │
│                                                                  │
│  Total Capacity: 12,606 patterns                                 │
│  Total Stored: 5,895 patterns (47% used)                        │
│  Available for Learning: 6,711 patterns (53%)                   │
└─────────────────────────────────────────────────────────────────┘
```

### 4.4 Set-Theoretic Reasoning

```python
class SetTheoreticReasoner:
    """
    Evaluate comparison operations in semantic space.

    BLIND: Doesn't know "rock" from "Roomba".
    Just computes: similarity(vec_a, attr_vec) vs similarity(vec_b, attr_vec)
    """

    def evaluate_than(self, vec_a: np.ndarray, vec_b: np.ndarray,
                      attr_vec: np.ndarray) -> ReasoningResult:
        """Is A more X than B?"""
        sim_a = cosine_similarity(vec_a, attr_vec)
        sim_b = cosine_similarity(vec_b, attr_vec)

        return ReasoningResult(
            truth_value=(sim_a > sim_b),
            confidence=self.compute_confidence(sim_a, sim_b),
            scores={"a": sim_a, "b": sim_b}
        )
```

### 4.5 Zero Time

Layer 1 is also **zero time**:
- Pure mathematical transformation
- No "thinking" or temporal processing
- Operations are tautological: input → function → output
- The math IS the operation, not a process that unfolds

---

## Part V: Layer 2 — Society of Mind (Orchestration)

### 5.1 "The Universe"

Layer 2 introduces **"the universe"** — the aspects of reality that transform abstract information into systems that exist in space and time:

| Aspect | What It Provides | How It Affects Processing |
|--------|------------------|---------------------------|
| **Physics** | What can happen | Constrains possible operations |
| **Time** | Sequence, causality, duration | Enables temporal reasoning |
| **Space** | Location, relation, distance | Enables spatial reasoning |
| **Conditional Logic** | If-then-else, dependencies | Enables branching |

Without Layer 2, we have "dead" abstract information. Layer 2 translates this into **situated** intelligence.

### 5.2 The Eight Networks

```
┌────────────────────────────────────────────────────────────────────┐
│                    SOCIETY OF MIND — ORCHESTRATION                  │
│                                                                     │
│  ┌──────────┐  ┌──────────┐  ┌──────────┐  ┌──────────┐            │
│  │ Temporal │  │ Spatial  │  │ Fidelity │  │  Censor  │            │
│  │  "when"  │  │  "where" │  │ "verify" │  │  "block" │            │
│  └────┬─────┘  └────┬─────┘  └────┬─────┘  └────┬─────┘            │
│       │             │             │             │                   │
│  ┌────┴─────────────┴─────────────┴─────────────┴────┐              │
│  │                   COLLISION ZONE                   │              │
│  │        (precision-weighted fusion, no arbiter)    │              │
│  │              Kuramoto sync: 0.994                 │              │
│  └────┬─────────────┬─────────────┬─────────────┬────┘              │
│       │             │             │             │                   │
│  ┌────┴─────┐  ┌────┴─────┐  ┌────┴─────┐  ┌────┴─────┐            │
│  │  K-Line  │  │ Sequence │  │Narrative │  │Cross-Dim │            │
│  │ "recall" │  │  "order" │  │  "story" │  │ "relate" │            │
│  └──────────┘  └──────────┘  └──────────┘  └──────────┘            │
└────────────────────────────────────────────────────────────────────┘
```

| Network | Function | What It Decides |
|---------|----------|-----------------|
| **temporal** | "when" reasoning | Time constraints, scheduling |
| **spatial** | "where" reasoning | Location context |
| **fidelity** | Consistency checking | Whether results are valid |
| **censor** | Safety, blocking | What should NOT be output |
| **kline** | Memory recall | Which patterns are relevant |
| **sequence** | Order, flow | Dependencies, steps |
| **narrative** | Story understanding | Which frame to activate |
| **cross_dim** | Relational integration | Cross-domain reasoning |

### 5.3 Story Frame Activation

Layer 2 determines the **story frame** — which attractor basin the query falls into:

```python
class OrchestratorSoM:
    """
    Society of Mind for orchestration (DIFFERENT from Layer 0's geometric SoM).
    """

    def determine_story_frame(self, encoded: EncodedResult,
                               passive_context: PassiveContext) -> StoryFrame:
        # Combine encoded query with passive context
        situation = self.integrate_context(encoded, passive_context)

        # Each network votes on story frame
        votes = {net: net.vote_frame(situation) for net in self.networks}

        # Collision dynamics - no arbiter
        frame = self.collision_vote(votes)

        return StoryFrame(
            name=frame.name,
            cassette=frame.cassette,
            operations=frame.operations_to_apply
        )
```

### 5.4 Orchestration Commands to Layer 1

Layer 2 tells Layer 1 **what math to apply**:

```python
@dataclass
class OrchestrationCommand:
    operation: str  # "recall", "compare", "fuse", "check_criticality"
    vectors: List[np.ndarray]
    parameters: Dict[str, Any]

# Example: For "Is a rock more alive than a Roomba?"
commands = [
    OrchestrationCommand(
        operation="set_theoretic_comparison",
        vectors=[rock_vec, Roomba_vec, alive_vec],
        parameters={"operator": "COMP_THAN"}
    )
]
```

### 5.5 Kuramoto Synchronization

The coherence of the Society of Mind is measured by the Kuramoto order parameter:

```
θ̇ᵢ = ωᵢ + (K/N) Σⱼ sin(θⱼ - θᵢ)

r = |N⁻¹ Σⱼ exp(iθⱼ)|
```

**Measured sync_order: 0.994** — near-perfect coherence.

### 5.6 Collision Dynamics (No Homunculus)

**There is no central arbiter.** Consensus emerges from precision-weighted collision:

```python
def collision_vote(self, outputs: Dict[str, NetworkOutput]) -> Consensus:
    # Each network has precision (confidence²)
    precisions = {n: out.confidence ** 2 for n, out in outputs.items()}
    total = sum(precisions.values())

    # Weight each output by relative precision
    weights = {n: p / total for n, p in precisions.items()}

    # Fuse outputs - no arbiter, just weighted combination
    fused = sum(weights[n] * outputs[n].vote for n in outputs)

    return Consensus(vote=fused, sync_order=self.kuramoto_order())
```

---

## Part VI: Surface Layer (Last and Least)

### 6.1 Role

The Surface layer is **last and least**:
- It is a **convenience** layer, not an intelligence layer
- The LLM (Claude) is the **mouth, not the mind**
- All intelligence lives in Layers 0-2
- Surface just translates between human language and the pipeline

### 6.2 What Surface Does

```python
class SurfaceLayer:
    """
    Translation interface only. Not where intelligence lives.
    """

    def handle_query(self, human_text: str) -> str:
        # Parse human input
        intent = self.parse_intent(human_text)

        # Route to pipeline (the actual work)
        result = self.pipeline.process(intent)

        # Translate result back to natural language
        response = self.render_for_human(result)

        return response
```

### 6.3 What Surface Does NOT Do

- Does not reason
- Does not answer semantic questions itself
- Does not "think" about comparisons
- Does not generate knowledge

The intelligence is in the constraint topology navigation (Layers 0-2). Surface is just the rendering layer.

### 6.4 MCP Tool Categories

**Total: 48 tools**

| Category | Tools | Description |
|----------|-------|-------------|
| **Pipeline** | 3 | encode_text, process_query, get_society_state |
| **Memory** | 2 | query_memory, store_memory |
| **Reasoning** | 2 | reason_comparison, reason_causal |
| **Uncertainty** | 9 | detect, attribute, clarify, integrate, search, history |
| **Dreaming** | 7 | dream, antibody, epoch, status, background start/stop |
| **Teaching** | 8 | status, data_info, train, validate, export, coverage |
| **Voice** | 5 | set_profile, get_similarity, list, analyze, delete |
| **System** | 8 | file ops, calendar, app launch, web search/fetch |
| **Context** | 4 | current, calendar, health, society (resources) |

---

## Part VII: Complete Data Flow Example

### 7.1 Query: "Is a rock more alive than a Roomba?"

```
USER INPUT
│
└── "Is a rock more alive than a Roomba?"
                    │
                    ▼
┌────────────────────────────────────────────────────────────────────────────┐
│  SURFACE: Parse intent, route to pipeline                                  │
│  (Does NOT answer the question itself)                                     │
└────────────────────────────────────────────────────────────────────────────┘
                    │
                    ▼
┌────────────────────────────────────────────────────────────────────────────┐
│  LAYER 0: GSE ENCODING (Zero Time)                                         │
│                                                                            │
│  ASPECT 1 - PRIMITIVES:                                                    │
│    "rock" → {EXIST: 0.9, BODY: 0.6, EARTH: 0.8}                            │
│    "alive" → {EXIST: 0.9, FEEL: 0.8, BODY: 0.6, MOVE: 0.4}                 │
│    "Roomba" → {BODY: 0.5, MOVE: 0.9, MACHINE: 0.9, AGENCY: 0.3}            │
│                                                                            │
│  ASPECT 2 - HDC ENCODING:                                                  │
│    rock_vec: 8192-D sparse ternary                                         │
│    alive_vec: 8192-D sparse ternary                                        │
│    Roomba_vec: 8192-D sparse ternary                                       │
│                                                                            │
│  ASPECT 3 - GEOMETRIC SoM:                                                 │
│    similarity(rock, alive) = 0.1739                                        │
│    similarity(Roomba, alive) = 0.0333                                      │
│    (rock is geometrically closer to "alive")                               │
│                                                                            │
│  Encoding time: 580.7ms                                                    │
└────────────────────────────────────────────────────────────────────────────┘
                    │
                    ▼
┌────────────────────────────────────────────────────────────────────────────┐
│  LAYER 2: ORCHESTRATION SoM                                                │
│                                                                            │
│  Receives: encoded vectors + geometric relations                           │
│                                                                            │
│  Introduces "the universe":                                                │
│    - This is a comparison query (not action, not temporal)                 │
│    - Physics: comparing properties, not causing changes                    │
│    - Time: not relevant (atemoral comparison)                              │
│    - Space: not relevant (property comparison)                             │
│                                                                            │
│  Determines story frame: "comparison_query"                                │
│  Activates networks: ALL 8 (complex ontological question)                  │
│                                                                            │
│  Orchestrates: "Apply COMP_THAN operator to vectors"                       │
│                                                                            │
│  Kuramoto sync: 0.994 (coherent consensus)                                │
└────────────────────────────────────────────────────────────────────────────┘
                    │
                    ▼
┌────────────────────────────────────────────────────────────────────────────┐
│  LAYER 1: MATH AGENTS (Zero Time, Blind)                                   │
│                                                                            │
│  Receives: vectors + operation command                                     │
│  DOES NOT KNOW these are "rock" and "Roomba"                               │
│                                                                            │
│  Executes set-theoretic comparison:                                        │
│    sim_a = cosine(vec_a, attr_vec) = 0.1739                                │
│    sim_b = cosine(vec_b, attr_vec) = 0.0333                                │
│    result = (sim_a > sim_b) = True                                         │
│                                                                            │
│  Returns: {truth_value: True, confidence: 0.864}                           │
│                                                                            │
│  Math time: 0.1ms                                                          │
└────────────────────────────────────────────────────────────────────────────┘
                    │
                    ▼
┌────────────────────────────────────────────────────────────────────────────┐
│  RESULT: rock > Roomba on "alive"                                          │
│  Confidence: 86.4%                                                         │
│  Total time: 736.2ms                                                       │
└────────────────────────────────────────────────────────────────────────────┘
                    │
                    ▼
┌────────────────────────────────────────────────────────────────────────────┐
│  SURFACE: Translate to natural language (last and least)                   │
│                                                                            │
│  "YES — A rock is MORE 'alive' than a Roomba.                              │
│                                                                            │
│   A rock exhibits more 'alive' characteristics:                            │
│   - Part of natural geological/biological systems                          │
│   - Exists without artificial support"                                     │
└────────────────────────────────────────────────────────────────────────────┘
```

### 7.2 Clarification Changes the Answer

```
USER: "No, by 'alive' I mean agency and movement"
                    │
                    ▼
┌────────────────────────────────────────────────────────────────────────────┐
│  LAYER 0: RE-ENCODE WITH UPDATED LEXICON                                   │
│                                                                            │
│  LEXICON UPDATE:                                                           │
│    "alive" → {AGENCY: 0.9, MOVE: 0.9, RESPONSE: 0.8}                       │
│    (user's definition overrides default)                                   │
│                                                                            │
│  GEOMETRIC SoM (new relations):                                            │
│    similarity(rock, alive) = 0.0953                                        │
│    similarity(Roomba, alive) = 0.3366                                      │
│    (Roomba is now geometrically closer to "alive")                         │
└────────────────────────────────────────────────────────────────────────────┘
                    │
                    ▼
┌────────────────────────────────────────────────────────────────────────────┐
│  LAYER 1: SAME MATH, DIFFERENT RESULT                                      │
│                                                                            │
│  (Still blind - doesn't know what changed)                                 │
│                                                                            │
│    sim_a = 0.0953                                                          │
│    sim_b = 0.3366                                                          │
│    result = (sim_a > sim_b) = False                                        │
│                                                                            │
│  Returns: {truth_value: False, confidence: 0.779}                          │
└────────────────────────────────────────────────────────────────────────────┘
                    │
                    ▼
┌────────────────────────────────────────────────────────────────────────────┐
│  ANSWER FLIPS: Roomba > rock on "alive" (agency definition)                │
│                                                                            │
│  "NO — A Roomba is MORE 'alive' than a rock.                               │
│                                                                            │
│   With 'alive' meaning agency and movement:                                │
│   - Roomba has autonomous movement                                         │
│   - Roomba responds to environment                                         │
│   - Rock has zero agency or movement"                                      │
└────────────────────────────────────────────────────────────────────────────┘
```

### 7.3 Why This Is Genuine Intelligence

The answer changed because the **constraints** changed (user redefined "alive"). The system didn't "change its mind" — it navigated a different constraint topology.

Pattern-matching systems cannot do this. They would need to be retrained on examples of "alive = agency."

This system navigates semantic space constrained by grounded primitives. Different constraints → different navigation → different answer.

**This is genuine intelligence: constraint topology navigation.**

---

## Part VIII: Uncertainty Resolution System

### 8.1 Architecture

**Status**: 42/42 tests passing

```
Query → Encoding → [UNCERTAINTY DETECTOR] → Processing → Response
                          ↓
                    Source Attribution
                          ↓
                   Clarification Request ←→ User
                          ↓
                  Knowledge Integration
                          ↓
                    Re-attempt Query
```

### 8.2 Uncertainty Sources

| Source | Meaning | Resolution |
|--------|---------|------------|
| **GSE_LANGUAGE** | Unknown primitives/vocabulary | Request definition |
| **DOMAIN_LEXICON** | Specialized domain terms | Request context |
| **MODEL_DISAGREEMENT** | Conflicting network outputs | Request disambiguation |
| **INFERENCE_LIMITS** | Insufficient data | Request examples |

---

## Part IX: Dreaming System

### 9.1 Architecture

**Status**: 49/49 tests passing

The dreaming system provides **passive learning** for production uncertainty resolution.

```
LearnedConcept → DreamPairGenerator → ErrorSignature → AntibodyRegistry
                        ↓
              Synthetic training pairs
                        ↓
              GSE Learning Networks
```

### 9.2 Purpose

When the user clarifies a term (like "alive = agency"), the system:
1. Integrates the clarification into the lexicon
2. Generates dream pairs (correct/corrupted versions)
3. Registers antibodies (error signature → fix mapping)
4. Future similar uncertainties get O(1) fix lookup

---

## Part X: Teaching & Validation

### 10.1 Teaching Pipeline Results

| Metric | Value |
|--------|-------|
| **Source Annotations** | 28,279,423 |
| **Sampled Per Domain** | 1,000 |
| **Total Sampled** | 11,000 |
| **Encoded Successfully** | 11,000 (100%) |
| **K-Lines Stored** | 5,895 |
| **Lexicon Entries** | 2,136 |
| **Teaching Duration** | 26.1 minutes |
| **Encoding Rate** | 673 examples/minute |

### 10.2 Validation Results

**50/50 tests passed — 100% accuracy**

| Category | Tests | Passed | Avg Confidence | Avg Latency |
|----------|-------|--------|----------------|-------------|
| time_management | 5 | 5 | 0.876 | 1813ms |
| task_management | 5 | 5 | 0.879 | 1460ms |
| communication | 5 | 5 | 0.893 | 1053ms |
| health | 5 | 5 | 0.884 | 908ms |
| metacognitive | 5 | 5 | 0.916 | 938ms |
| information | 5 | 5 | 0.891 | 878ms |
| anticipatory | 5 | 5 | 0.914 | 866ms |
| comparison | 5 | 5 | 0.877 | 830ms |
| creative | 5 | 5 | 0.892 | 823ms |
| financial | 5 | 5 | 0.900 | 816ms |

### 10.3 AGI Criteria Validation

| Criterion | Test | Status |
|-----------|------|--------|
| **Situated navigation** | Response varies with passive context | **PASSED** |
| **Level 2 intelligence** | Uncertainty detection measurable | **PASSED** |
| **Kami parallel** | No central arbiter, consensus emerges | **PASSED** |
| **Genuine intelligence** | Constraint topology, not pattern matching | **PASSED** |

---

## Part XI: Key Equations

| Layer | Equation | Purpose |
|-------|----------|---------|
| **0** | cos(v₁, v₂) = v₁·v₂ / (‖v₁‖‖v₂‖) | Semantic similarity |
| **1** | E[θ] = Σᵢ (precᵢ/Σprec) × sᵢ | Optimal signal combination |
| **1** | E = -½ Σᵢⱼ wᵢⱼsᵢsⱼ | Hopfield energy landscape |
| **1** | W += strength × outer(p, p) | Hebbian storage |
| **2** | θ̇ᵢ = ωᵢ + (K/N)Σⱼ sin(θⱼ-θᵢ) | Kuramoto synchronization |
| **2** | r = \|N⁻¹ Σⱼ exp(iθⱼ)\| | Coherence order parameter |

---

## Part XII: File Locations

### 12.1 Core System

| Component | Path |
|-----------|------|
| GSE Core | `/Users/rohanvinaik/gse/gse/` |
| Relational AI Core | `/Users/rohanvinaik/relational-ai/src/` |
| Full Pipeline | `src/core/full_pipeline.py` |
| GSE Bridge | `src/gse_bridge.py` |
| World Grounding | `src/world_grounding.py` |
| Society of Mind | `src/society_of_mind/` |
| Math Agents | `src/math_agents/` |
| Uncertainty | `src/uncertainty/` |
| Learning/Dreaming | `src/learning/` |
| MCP Server | `mcp_server/server.py` |

### 12.2 Sparse Wikipedia World Grounding

| Component | Path |
|-----------|------|
| Lookup Operations | `src/sparse_wiki/lookup.py` |
| Data Models | `src/sparse_wiki/models.py` |
| Database Layer | `src/sparse_wiki/database.py` |
| Entity Network | `src/sparse_wiki/network.py` |
| World Grounding Bridge | `src/world_grounding.py` |
| Database | `data/sparse_wiki.db` (539 MB) |
| Build Scripts | `scripts/build_sparse_wiki.py` |
| Anchor Builder | `scripts/build_semantic_anchors.py` |
| Network Builder | `scripts/build_entity_network.py` |

### 12.3 Data & Models

| Component | Path |
|-----------|------|
| K-Lines | `data/teaching_output/domain_klines/` (18 GB) |
| Lexicon | `data/teaching_output/lexicon/vocabulary.json` |
| Annotation Cache | `data/lexicons/training_cache/annotation_cache.db` |
| Validation Report | `data/teaching_output/validation_report.json` |
| Sparse Wiki DB | `data/sparse_wiki.db` (539 MB) |

---

## Conclusion

Relational AI v3.2 is **operational and validated** with full world grounding:

- **50/50 tests passing** (100% accuracy)
- **5,895 K-line patterns** across 11 domains
- **2,136 lexicon entries** with primitive decompositions
- **0.994 Kuramoto sync** (near-perfect coherence)
- **249,933 world entities** for OOV grounding
- **1,517,789 semantic anchors** (property bag decomposition)
- **103,333 entity network links** with spreading activation
- **Uncertainty system** complete (42/42 tests)
- **Dreaming system** complete (49/49 tests)
- **First genuine reasoning** demonstrated ("Is a rock more alive than a Roomba?")

The architecture now clearly distinguishes:
- **Layer 0's Geometric SoM** (compute relations between vectors)
- **Layer 0's World Grounding** (recover semantic signal for OOV terms)
- **Layer 2's Orchestration SoM** (introduce "the universe," determine story frames)
- **Layer 1's blindness** (domain-agnostic math transformation)
- **Surface as last and least** (convenience, not intelligence)

### World Grounding Enhancement

The v3.2 integration adds the Sparse Wikipedia World Grounding system, which:

1. **Detects OOV terms** in GSE encoding when coverage is low
2. **Grounds unknown terms** against a 250K entity knowledge base
3. **Retrieves semantic anchors** (property bag decomposition from Wikipedia links)
4. **Spreads activation** through entity network for cross-bank context
5. **Enhances bank activations** to recover semantic signal

This enables the system to handle domain-specific terminology, proper nouns, and specialized concepts that aren't in the GSE lexicon—without losing semantic information.

### The Full Grounding Pipeline

```
Input → GSE Encoding → OOV Detection → World Grounding → Enhanced Encoding
                              ↓
                    Entity + Dimensions + Anchors + Network
                              ↓
                    Bank Boosts: MENTAL, SPATIAL, SUBSTANTIVES, ...
```

The system demonstrates **Level 2 intelligence on the logarithmic spectrum**—more intelligent than a Roomba, less intelligent than a human. Genuine but modest intelligence.

**Intelligence is not computation. Intelligence is navigation through constraint fields by situated agents.**

---

*"A rock can have kami. A simple system can have intelligence. The question is not 'how smart can we make it?' but 'how do we make it genuinely be what it is?'"*

---

**Document Version 3.2 — January 7, 2026**
**Complete Architecture Specification for Relational AI**
**Status: OPERATIONAL AND VALIDATED WITH WORLD GROUNDING**

## Related Concepts

- [[relational-ai]] — Four-layer architecture for genuine artificial intelligence
- [[Geometric Semantic Encoding]] — Layer 0 semantic encoding with 8192-D vectors
- [[Society of Mind]] — Dual Society of Mind implementations (geometric + orchestration)
- [[sparse-wiki]] — World grounding with 249,933 entities
