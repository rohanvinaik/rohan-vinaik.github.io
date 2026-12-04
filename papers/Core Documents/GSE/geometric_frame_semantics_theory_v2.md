---
tags: [paper, reference]
type: reference
stream: semantic-ai
concepts: [Geometric Semantic Encoding, Orthogonal Ternary Projection, Society of Mind, Informational Zero]
---

# Geometric Frame Semantics: A Unified Theory of Computational Meaning

**Author**: Rohan Vinaik  
**With theoretical synthesis by Claude (Anthropic)**  
**Version**: 2.0 — December 2025

---

## Abstract

We present **Geometric Frame Semantics (GFS)**, a theoretical framework for natural language processing that treats meaning as fundamentally geometric structure navigated by situated agents. GFS synthesizes five intellectual traditions: (1) Wierzbicka's Natural Semantic Metalanguage and universal semantic primitives, (2) Montague's formal semantics and compositional logic, (3) Kanerva's hyperdimensional computing and vector symbolic architectures, (4) Orthogonal Ternary Projection theory with its informational zeros and observer-dependent information, and (5) Minsky and Winston's Society of Mind architecture with frames, K-lines, and agent-based cognition.

The central thesis is that natural language admits deterministic symbolic decomposition into a finite set of universal primitives, which can be encoded as high-dimensional sparse ternary vectors with exact orthogonality guarantees. Critically, this encoding distinguishes three semantic states: *presence* (+1), *opposition* (−1), and *orthogonality* (0)—enabling the system to differentiate synonymy, antonymy, and unrelatedness geometrically. Meaning composition follows algebraic operations (binding, bundling, permutation) that preserve semantic relationships through interference patterns. A primitive pattern network learns compound activation patterns from decomposition corpora, providing pattern completion and coherence scoring without gradient descent.

GFS further recognizes that meaning is multi-scale: word meaning, sentence structure, paragraph coherence, and document context each require their own primitive vocabularies that compose rather than conflate. This multi-scale architecture, combined with graph-theoretic semantic distance that exploits primitives as a natural bottleneck layer, enables constraint compression that reduces the problem space before expensive computation.

---

## Table of Contents

1. [Introduction: The Case for Geometric Semantics](#1-introduction)
2. [Historical Context and Intellectual Lineage](#2-historical-context)
3. [Foundational Frameworks](#3-foundations)
4. [The GFS Framework](#4-gfs-framework)
5. [Ternary Polarity: Zeros, Ones, and Opposites](#5-ternary-polarity)
6. [The Primitive Pattern Network](#6-pattern-network)
7. [Multi-Scale Hierarchy](#7-multi-scale)
8. [Graph Topology and Semantic Distance](#8-graph-topology)
9. [Mathematical Formalism](#9-mathematical-formalism)
10. [Linguistic Operations](#10-linguistic-operations)
11. [The Montague-GFS Bridge](#11-montague-bridge)
12. [Comparison to Neural Approaches](#12-neural-comparison)
13. [Research Program and Open Problems](#13-research-program)
14. [Conclusion](#14-conclusion)

---

<a name="1-introduction"></a>
## 1. Introduction: The Case for Geometric Semantics

### 1.1 The Central Claim

Natural language is humanity's most sophisticated symbolic system. It is learned by children without formal instruction, evolves across cultures while maintaining universal structural properties, and enables the transmission of arbitrarily complex ideas between minds. Despite this fundamentally symbolic nature, contemporary natural language processing has largely abandoned symbolic methods in favor of statistical pattern matching over token sequences.

This paper argues that meaning in natural language is **fundamentally geometric**—that semantic content corresponds to positions and orientations in a high-dimensional space where relationships between concepts are encoded as distances, angles, and projections. This is not merely a useful metaphor but a precise mathematical claim: there exists a finite-dimensional vector space and an encoding function such that:

1. Every meaningful linguistic unit maps to a vector in this space
2. Semantic similarity corresponds to geometric proximity
3. **Semantic opposition corresponds to geometric opposition** (negative cosine)
4. Semantic orthogonality corresponds to geometric orthogonality (zero cosine)
5. Compositional meaning follows algebraic operations on vectors
6. Disambiguation corresponds to projection onto subspaces
7. The structure admits verification and error-detection through hash-like properties

### 1.2 The Ternary Insight

Previous geometric approaches to semantics have used binary or continuous encodings that conflate two fundamentally different relationships:

**Antonymy vs. Unrelatedness**: "Happy" and "sad" are not *unrelated*—they are *opposites*. They share the same semantic dimension (emotional valence) with opposite values. A system that encodes them as orthogonal (cosine ≈ 0) loses critical structural information.

GFS resolves this through **ternary polarity encoding**:
- **+1**: Presence / positive activation / alignment
- **−1**: Opposition / negative activation / antonym
- **0**: Orthogonality / non-applicability / exclusion

This allows:
- `cosine(happy, joyful) ≈ +0.9` → synonyms (aligned)
- `cosine(happy, sad) ≈ −0.7` → antonyms (opposed)
- `cosine(happy, rectangular) ≈ 0.0` → unrelated (orthogonal)

### 1.3 Zero-Time vs. Relational Intelligence

A foundational distinction clarifies what GFS aims to support:

**Zero-time intelligence** operates instantaneously without reference to history, context, or relationship. Pure logic: f(x) = y. The input determines the output. Modern deep learning, despite processing sequences, performs inference in zero-time—the model does not change as it interacts; it does not build shared meaning through exchange.

**Relational intelligence** emerges from trajectories through state space. Understanding depends on where you've been, who you're addressing, what shared context exists. This is Winston's "societies of minds": cognition that is fundamentally social, emerging from interaction rather than computation in isolation.

GFS is an *encoding layer* designed to support relational intelligence at higher levels. By encoding meaning geometrically with explicit compositional structure, the framework enables:
- Context-dependent interpretation that evolves through interaction
- Shared semantic spaces where meaning accumulates across exchanges
- Verification of understanding through geometric alignment
- Progressive refinement rather than one-shot inference

### 1.4 Frame Over Compute

The dominant computational paradigm assumes more computation yields better results. GFS adopts the inverse principle: **add frame, not compute**. When representational structure matches problem structure, solutions become tractable without optimization.

This has a crucial corollary: **encoding is constitutive, not implementational**. The choice of ternary encoding with meaningful zeros *and* meaningful opposites, the primitive basis structure, the multi-scale hierarchy—these aren't performance optimizations. They're what make the framework possible at all.

---

<a name="2-historical-context"></a>
## 2. Historical Context and Intellectual Lineage

### 2.1 Reassessing the Symbolic Tradition

The history of computational linguistics is marked by a dramatic paradigm shift. From the 1950s through the 1980s, the dominant approach was symbolic: parse trees, formal grammars, semantic networks, and logical representations. By the 2000s, symbolic NLP had largely been abandoned in favor of statistical methods.

We distinguish two claims about this shift:

**Operational Claim**: Given the tools and compute available at the time, symbolic methods could not scale as effectively as statistical methods. *(Well-supported)*

**Fundamental Claim**: There is something intrinsic about language that makes symbolic approaches inferior in principle. *(Not established)*

The failure of 1980s symbolic NLP may reflect limitations of 1980s mathematics and hardware rather than limitations of symbolic approaches per se. Several developments since that era warrant renewed investigation:
- Hyperdimensional Computing (Kanerva, 1988, 2009)
- Sparse Coding and Compressed Sensing (Candès & Tao, 2006)
- Vector Symbolic Architectures (Plate, 1995; Gayler, 2003)
- Orthogonal Ternary Projection (Vinaik, 2025)

### 2.2 The Synthesis

GFS synthesizes five traditions:

| Tradition | Key Insight | Contribution to GFS |
|-----------|-------------|---------------------|
| **Natural Semantic Metalanguage** (Wierzbicka) | Universal semantic primitives exist | Finite basis vocabulary (~62 primes) |
| **Montague Grammar** | Natural language has formal semantics | Compositional algebra in vector space |
| **Hyperdimensional Computing** (Kanerva) | High-D vectors enable symbolic operations | Bind/bundle/permute operations |
| **Orthogonal Ternary Projection** | Zeros carry information; opposites are distinct | Ternary encoding, bank structure |
| **Society of Mind** (Minsky/Winston) | Intelligence emerges from agent interaction | K-lines, frames, pattern networks |

---

<a name="3-foundations"></a>
## 3. Foundational Frameworks

### 3.1 Natural Semantic Metalanguage

Anna Wierzbicka's Natural Semantic Metalanguage (NSM) theory proposes that beneath the apparent diversity of human languages lies a universal core: a finite set of **semantic primitives** (or primes) that are:

1. **Universal**: Present in all human languages
2. **Primitive**: Cannot be defined in terms of simpler concepts
3. **Sufficient**: Can express any complex meaning through combination

After decades of cross-linguistic research, NSM identifies approximately 62 semantic primitives:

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

Complex meanings are expressed as **explications**—structured combinations of primitives.

### 3.2 Hyperdimensional Computing

Hyperdimensional Computing (HDC) exploits a remarkable property of high-dimensional spaces: randomly chosen vectors are nearly orthogonal with high probability.

**Core Operations**:
- **Binding (⊗)**: Element-wise multiplication → creates compound concepts dissimilar to inputs
- **Bundling (⊕)**: Vector addition → creates superpositions similar to inputs
- **Permutation (ρ)**: Coordinate rotation → encodes sequence position

**Key Properties**:
- Binding is self-inverse: A ⊗ A = I
- Bundling distributes over binding: A ⊗ (B ⊕ C) = (A ⊗ B) ⊕ (A ⊗ C)
- Permutation dissimilarity: ρ(A) is nearly orthogonal to A

### 3.3 Orthogonal Ternary Projection

OTP encodes symbols using vectors with components in {−1, 0, +1}. The critical innovation is treating zeros as **informational**—encoding orthogonality/transparency rather than absence.

**Key properties**:
1. **Sparse representation**: Most components are zero
2. **Exact orthogonality**: Symbols in different subspaces have zero dot product
3. **Observer-dependent revelation**: Different measurement channels reveal different information
4. **Progressive disambiguation**: Sequential observations concentrate probability

### 3.4 Society of Mind

Minsky's Society of Mind provides crucial architectural insights:

**Frames**: Data structures for representing stereotyped situations, with slots, default values, constraints, and relations to other frames. Understanding a word means activating the appropriate frame and filling its slots.

**K-lines**: Knowledge lines connect agents that were active during a meaningful experience. Later activation of the K-line partially reactivates that configuration—not retrieving stored content, but reconstructing a pattern.

**No Homunculus**: Intelligence doesn't require a unified central self. It emerges from the interaction of simple agents, each handling specific cognitive tasks.

---

<a name="4-gfs-framework"></a>
## 4. The GFS Framework

### 4.1 Core Principles

GFS rests on seven foundational principles:

**Principle 1 (Geometric Grounding)**: Meaning is constituted by geometric relationships in a high-dimensional vector space. Similarity is proximity; opposition is negative proximity; unrelatedness is orthogonality.

**Principle 2 (Primitive Basis)**: The semantic vector space has a finite basis corresponding to universal semantic primitives. All meanings are constructible from this basis through algebraic operations.

**Principle 3 (Ternary Polarity)**: Primitive activation uses three values: +1 (presence), −1 (opposition), 0 (orthogonality). This distinguishes synonymy, antonymy, and unrelatedness.

**Principle 4 (Compositional Algebra)**: Meaning composition follows algebraic operations (binding, bundling, permutation) that preserve and transform geometric relationships systematically.

**Principle 5 (Pattern Networks)**: Compound primitive patterns are learned from decomposition corpora (not through gradient descent) and stored as K-lines for pattern completion.

**Principle 6 (Multi-Scale Separation)**: Different linguistic scales (word, sentence, paragraph, document) have distinct primitive vocabularies that compose rather than conflate.

**Principle 7 (Constraint Compression)**: Each level of structure provides constraints that eliminate possibilities. Meaning is not found by searching—it's what remains after constraints collapse the space.

### 4.2 The Hierarchical Density Gradient

The semantic space has increasing interconnection density as you descend:

```
LEVEL 0: BANKS (8 nodes)
═══════════════════════════════════════════════════════════════════
Highly isolated by Hadamard construction. EVALUATORS and SPATIAL are 
orthogonal. Cross-bank connections are ~0. This is BY DESIGN.

LEVEL 1: PRIMITIVES (62 nodes) ← THE BOTTLENECK LAYER
═══════════════════════════════════════════════════════════════════
Compound patterns emerge from decomposition corpus. Cross-bank bridges form.
ALL paths between words MUST transit through this layer.

    GOOD ──────── FEEL         (frequently co-occur: emotions involve evaluation)
      │             │
    WANT ──────── SOMEONE      (desires have agents)
    
    But: GOOD ╌╌╌╌╌ WHERE      (rarely co-occur: near-zero connection)

LEVEL 2: WORDS (~16K nodes)
═══════════════════════════════════════════════════════════════════
Dense, complex combinations. Each word = unique primitive activation pattern.

    "ecstatic" = {GOOD+++, FEEL++, VERY, SOMEONE}
    "furious"  = {BAD→GOOD⁻, FEEL++, VERY, SOMEONE}  
```

**Key Insight**: The primitive layer is a natural bottleneck—the "influential nodes" through which all semantic paths must transit.

---

<a name="5-ternary-polarity"></a>
## 5. Ternary Polarity: Zeros, Ones, and Opposites

### 5.1 The Problem with Binary

Standard semantic encoding treats antonyms as either:
- Orthogonal (cosine ≈ 0) — conflates opposition with unrelatedness
- Different clusters — loses the shared semantic dimension

But antonyms are structurally related: "happy" and "sad" share the dimension of emotional valence, with opposite values on that dimension.

### 5.2 The Ternary Solution

GFS uses three activation values:

| Value | Meaning | Geometric Effect |
|-------|---------|------------------|
| **+1** | Positive activation | Contributes positively to cosine |
| **−1** | Negative activation (opposition) | Contributes negatively to cosine |
| **0** | Orthogonality (non-applicable) | Does not contribute to cosine |

### 5.3 Canonical Forms with Polarity

To ensure antonyms share vectors (with opposite signs), GFS uses **canonical forms**:

```python
ANTONYM_CANONICAL = {
    "BAD": ("GOOD", Polarity.NEGATIVE),
    "SMALL": ("BIG", Polarity.NEGATIVE),
    "LITTLE": ("MUCH", Polarity.NEGATIVE),
    "NEAR": ("FAR", Polarity.NEGATIVE),
    "BELOW": ("ABOVE", Polarity.NEGATIVE),
    "AFTER": ("BEFORE", Polarity.NEGATIVE),
    "DIE": ("LIVE", Polarity.NEGATIVE),
}
```

**Example Encodings**:
```
"happy" → [(FEEL, +1), (GOOD, +1)]
"sad"   → [(FEEL, +1), (GOOD, −1)]    ← GOOD with negative polarity
```

**Result**:
- `cosine(happy, sad) ≈ −0.7` — opposites (shared dimensions, opposite signs)
- `cosine(happy, joyful) ≈ +0.9` — synonyms (shared dimensions, same signs)
- `cosine(happy, rectangular) ≈ 0.0` — unrelated (no shared dimensions)

### 5.4 Polarity-Aware Similarity

Beyond raw cosine, GFS provides polarity-aware analysis:

```python
def polarity_aware_similarity(v1, v2):
    shared = v1.support ∩ v2.support
    
    same_sign = count dimensions where v1[d] * v2[d] > 0
    opposite_sign = count dimensions where v1[d] * v2[d] < 0
    
    return {
        "cosine": standard_cosine(v1, v2),
        "alignment": same_sign / |union|,      # synonymy signal
        "opposition": opposite_sign / |union|,  # antonymy signal
        "orthogonality": 1 - |shared| / |union| # unrelatedness signal
    }
```

---

<a name="6-pattern-network"></a>
## 6. The Primitive Pattern Network

### 6.1 Learning vs. Training

GFS makes a fundamental distinction:

**Training** (rejected for core semantics):
- Process: Gradient descent on labeled pairs
- Output: Opaque weights
- Problem: Encodes *answers*, not *rules*

**Learning** (adopted):
- Process: Extract patterns from observed structure
- Output: Interpretable connections and templates
- Result: Rules that generalize by construction

The pattern network uses learning, not training. It extracts patterns from the decomposition corpus without gradient descent.

### 6.2 Architecture

The pattern network operates on **primitives (~62 nodes)**, not words (~16K):

```
┌─────────────────────────────────────────────────────────────────┐
│                    PRIMITIVE PATTERN NETWORK                     │
├─────────────────────────────────────────────────────────────────┤
│                                                                  │
│   Co-occurrence Matrix (62 × 62)                                │
│   ═══════════════════════════════════════════════════════════   │
│   M[i,j] = P(primitive_j active | primitive_i active)           │
│                                                                  │
│   Learned from ~16K decompositions via frequency counting.      │
│   Example: M[GOOD, FEEL] = 0.7 (often co-occur)                │
│            M[GOOD, WHERE] = 0.02 (rarely co-occur)             │
│                                                                  │
├─────────────────────────────────────────────────────────────────┤
│                                                                  │
│   K-Line Pattern Templates                                       │
│   ═══════════════════════════════════════════════════════════   │
│   Frequent multi-primitive patterns stored for fast matching    │
│                                                                  │
│   K1: {SOMEONE, DO, SOMETHING} → agent-action-patient           │
│   K2: {GOOD, FEEL, SOMEONE} → positive-emotion                  │
│   K3: {KNOW, THINK, TRUE} → epistemic                           │
│                                                                  │
└─────────────────────────────────────────────────────────────────┘
```

### 6.3 K-Lines

K-lines (Minsky) are stored activation patterns that record successful interpretations:

- Each K-line stores a **frozenset of (primitive, polarity) pairs**
- K-lines are indexed by their constituent primitives for fast lookup
- Reinforcement strengthens frequently-used patterns; decay weakens unused ones

**Pattern Completion**: Given partial activation, find matching K-lines and use their stored patterns to complete the interpretation.

### 6.4 Cross-Bank Bridges

The pattern network identifies **cross-bank connections**—primitives that frequently co-occur despite being in different (supposedly orthogonal) banks:

```
GOOD (Bank 2: EVALUATORS) ─── FEEL (Bank 3: MENTAL)

These form despite bank orthogonality because emotions inherently 
involve both evaluation AND mental experience.
```

These bridges are informationally dense—they indicate concepts that span semantic domains.

---

<a name="7-multi-scale"></a>
## 7. Multi-Scale Hierarchy

### 7.1 Scale Separation

Each scale has its **own primitive vocabulary**. They compose, not conflate.

| Scale | Scope | Primitives | Count |
|-------|-------|------------|-------|
| **Lexical** | Word meaning | NSM semantic primes | ~62 |
| **Syntactic** | Sentence structure | Grammatical roles | ~20 |
| **Discourse** | Paragraph coherence | Rhetorical moves | ~15 |
| **Textual** | Document frame | Constraints (derived) | N/A |

### 7.2 Lexical Scale

Uses the ~62 NSM primitives. This is the primary encoding scale.

### 7.3 Syntactic Scale

Uses grammatical primitives that decompose **structure**, not meaning:

**Core Structure**: SYN_SUBJ, SYN_PRED, SYN_OBJ, SYN_COMPL  
**Modification**: SYN_ADJ_MOD, SYN_ADV_MOD, SYN_DET  
**TAM Features**: SYN_TENSE_PAST, SYN_ASPECT_PERF, SYN_MOOD_INTER

The syntactic scale doesn't need to know what "happy" *means*. It only needs to know that "happy" functions as ATTRIBUTIVE COMPLEMENT in a given sentence.

### 7.4 Discourse Scale

Uses rhetorical primitives that decompose **coherence relations**:

**Coherence**: D_CONTINUATION, D_CONTRAST, D_ELABORATION, D_RESULT  
**Progression**: D_ESCALATION, D_RESOLUTION, D_COMPLICATION  
**Topic**: D_TOPIC_MAINTAIN, D_TOPIC_SHIFT

**Critical**: Discourse detection happens via **vector similarity**, not string matching:

```python
# WRONG - Never do this
if "however" in sentence:
    discourse_relation = "contrast"

# CORRECT - Always do this
sentence_vec = encode(sentence)
contrast_vec = get_primitive_vector("D_CONTRAST")
if sentence_vec.cosine(contrast_vec) > threshold:
    discourse_relation = "contrast"
```

### 7.5 Textual Scale

Not a vector encoding—**constraints derived from vector structure**:

- Genre, register, complexity inferred from bank activation patterns
- Cross-bank surprise indicates domain-bridging text
- These constraints shape interpretation at lower scales

---

<a name="8-graph-topology"></a>
## 8. Graph Topology and Semantic Distance

### 8.1 The Primitive Bottleneck

GFS implements a three-layer graph:

```
LEXEMES (~16K nodes)    ──→ PRIMITIVES (~62 nodes) ──→ LEXEMES
                            (THE BOTTLENECK)
```

**Key Insight**: All paths between lexemes **must transit through primitives**. This means:
1. Never search the lexeme layer directly
2. Find which primitives both lexemes share (O(1) via decomposition lookup)
3. Only compute paths within the primitive layer (~62 nodes)

This is the insight from the Duan algorithm: identify "influential nodes" that many shortest paths pass through. In GFS, **primitives ARE the influential nodes by construction**.

### 8.2 Edge Types

**DECOMPOSES_TO**: word → primitive  
**BELONGS_TO**: primitive → bank  
**CO_OCCURS**: primitive ↔ primitive (from pattern network)  
**INSTANTIATES**: word → concept hub

### 8.3 Semantic Distance

Similarity between lexemes is computed through primitive overlap:

```python
def semantic_similarity(word_a, word_b):
    prims_a = get_primitives(word_a)  # O(1) lookup
    prims_b = get_primitives(word_b)  # O(1) lookup
    
    shared = prims_a ∩ prims_b
    union = prims_a ∪ prims_b
    
    return jaccard(shared, union)
```

For more nuanced similarity, graph traversal within the primitive layer accounts for co-occurrence patterns.

### 8.4 Finding Similar Words

To find words similar to a given word:
1. Get the word's primitives (O(1))
2. Use the inverted index to find all words sharing those primitives
3. Score by primitive overlap

This is **O(k·m)** where k is number of primitives per word (~3-5) and m is average words per primitive, rather than **O(n)** comparison against all words.

---

<a name="9-mathematical-formalism"></a>
## 9. Mathematical Formalism

### 9.1 Vector Space Construction

**Definition (Semantic Vector Space)**. The semantic vector space is a tuple (V, ⟨·,·⟩, ⊗, ⊕, ρ) where:
- V = ℝ^d for large d (typically d = 8192 = 8 banks × 1024 dims)
- ⟨·,·⟩ is the standard inner product
- ⊗: V × V → V is binding (element-wise multiplication)
- ⊕: V × V → V is bundling (element-wise addition + normalization)
- ρ: V → V is permutation (circular shift)

### 9.2 The 8 Semantic Banks

The 8192-dimensional space is organized into 8 orthogonal banks of 1024 dimensions each:

| Bank | Category | Example Primitives |
|------|----------|-------------------|
| 0 | SUBSTANTIVES | I, YOU, SOMEONE, SOMETHING |
| 1 | DETERMINERS | THIS, SAME, ONE, ALL |
| 2 | EVALUATORS | GOOD, BAD, BIG, VERY |
| 3 | MENTAL | THINK, KNOW, WANT, FEEL |
| 4 | ACTION | SAY, DO, HAPPEN, MOVE, LIVE |
| 5 | TEMPORAL | NOW, BEFORE, AFTER |
| 6 | SPATIAL | WHERE, ABOVE, NEAR |
| 7 | LOGICAL | NOT, MAYBE, IF, BECAUSE |

Banks are constructed via Hadamard matrices to ensure exact orthogonality.

### 9.3 Ternary Encoding

Each primitive p_i has an encoding b_i ∈ {−1, 0, +1}^d with:
- **Sparsity**: ||b_i||₀ = k for fixed k << d
- **Balance**: Σⱼ b_i[j] = 0
- **Orthogonality**: ⟨b_i, b_j⟩ ≈ 0 for i ≠ j

### 9.4 Collision Dynamics

The ⟨K, T, I⟩ framework formalizes semantic composition:

- **K (Constraints)**: Boundary conditions shaping possibility space
- **T (Topology)**: Relational structure emerging from constraint navigation
- **I (Intentional Vectors)**: Directional biases shaping traversal

When multiple mechanisms (vector similarity, graph traversal, pattern network) are queried, their outputs **collide**:

| Collision Type | Condition | Action |
|----------------|-----------|--------|
| **UNANIMOUS** | Agreement > 0.85 | High confidence |
| **CONSTRUCTIVE** | Agreement 0.60-0.85 | Weighted synthesis |
| **INTERFERENCE** | Agreement 0.40-0.60 | Flag uncertainty |
| **DESTRUCTIVE** | Agreement < 0.40 | Return ambiguous |

---

<a name="10-linguistic-operations"></a>
## 10. Linguistic Operations

### 10.1 Lexical Encoding

Each word w receives an encoding ⟦w⟧ ∈ V:

1. **Decompose** w into primitives with roles: {(p₁, r₁), (p₂, r₂), ...}
2. **Canonicalize** antonyms: BAD → (GOOD, NEGATIVE)
3. **Encode** each (primitive, role, polarity):
   - Get primitive basis vector b_p
   - Apply polarity: if negative, flip signs
   - Bind with role: b_p ⊗ role_vec
4. **Bundle** all components

### 10.2 Sentential Composition

Sentences are encoded by composing lexical vectors according to syntactic structure:

```
⟦John loves Mary⟧ = (ROLE_subj ⊗ ⟦John⟧) ⊕ 
                     (ROLE_pred ⊗ ⟦loves⟧) ⊕ 
                     (ROLE_obj ⊗ ⟦Mary⟧)
```

### 10.3 Contextual Disambiguation

Context acts as a projection operator:

```
⟦bank⟧_contextual = argmax_sense cosine(⟦bank⟧_sense, ⟦context⟧)
```

Pattern completion from K-lines aids disambiguation by predicting which primitives are likely given the activated context.

### 10.4 Graceful Degradation

When disambiguation confidence is low, GFS returns "ambiguous" with alternatives rather than guessing:

```python
class DisambiguationResult:
    interpretation: Optional[SenseSelection]
    confidence: float
    is_ambiguous: bool
    alternatives: List[SenseSelection]
```

---

<a name="11-montague-bridge"></a>
## 11. The Montague-GFS Bridge

### 11.1 Types as Subspaces

Montague types correspond to subspaces:
- Type e (entities): Subspace V_e ⊂ V
- Type t (truth values): Subspace V_t ⊂ V
- Type ⟨e,t⟩ (properties): Linear maps V_e → V_t

### 11.2 Lambda Calculus as Binding

Lambda abstraction creates functions via binding:

⟦λx.φ⟧ = LAMBDA ⊗ x ⊗ ⟦φ⟧

Application β-reduction uses unbinding:

⟦(λx.φ)(a)⟧ = ⟦λx.φ⟧ ⊗ x ⊗ a ≈ ⟦φ[a/x]⟧

### 11.3 Quantification and Scope

Scope is encoded via permutation levels:

```
"Every student read some book" (∀ > ∃):
= (ρ⁰(SCOPE) ⊗ ⟦every student⟧) ⊕ 
  (ρ¹(SCOPE) ⊗ ⟦some book⟧) ⊕ 
  ⟦read⟧
```

---

<a name="12-neural-comparison"></a>
## 12. Comparison to Neural Approaches

### 12.1 Key Differences

| Aspect | Neural (Transformers) | GFS |
|--------|----------------------|-----|
| Representation | Learned embeddings | Constructed from primitives |
| Composition | Attention-weighted combination | Algebraic operations |
| Training | Billions of examples | Decomposition corpus (~16K) |
| Interpretability | Opaque | Explicit primitive structure |
| Antonymy | Often confused with similarity | Explicitly modeled via polarity |
| Generalization | Statistical extrapolation | Compositional by construction |

### 12.2 Compositional Generalization

Neural models fail on compositional generalization benchmarks (SCAN, COGS). GFS handles this by construction:
- If primitives and composition rules are known
- Novel combinations follow algebraically

### 12.3 Hybrid Potential

GFS and neural approaches may be complementary:
- **GFS for**: Structured reasoning, interpretable analysis, formal verification
- **Neural for**: Surface form processing, statistical disambiguation, open-domain generation

---

<a name="13-research-program"></a>
## 13. Research Program and Open Problems

### 13.1 Validation Phases

**Phase 1**: Validate primitive encoding and polarity-aware similarity  
**Phase 2**: Validate pattern network learning from decomposition corpus  
**Phase 3**: Validate multi-scale composition and discourse detection  
**Phase 4**: Benchmark against neural alternatives on semantic tasks

### 13.2 Open Problems

**Primitive Completeness**: Are 62 NSM primes truly sufficient?

**Cross-Linguistic Validity**: Do encodings transfer across languages?

**Grounding**: How do primitives connect to perception and action?

**Discourse at Scale**: How does GFS extend to multi-paragraph and document-level structure?

**Learning vs. Training Boundaries**: Where might gradient-based learning be appropriate?

---

<a name="14-conclusion"></a>
## 14. Conclusion

Geometric Frame Semantics provides a principled framework for computing meaning through:

1. **Ternary polarity** distinguishing synonymy, antonymy, and unrelatedness
2. **Primitive basis** providing finite, universal vocabulary
3. **Pattern networks** learning compound structures without gradient descent
4. **Multi-scale hierarchy** with scale-appropriate primitives
5. **Graph-theoretic distance** exploiting the primitive bottleneck
6. **Constraint compression** before expensive computation

The framework synthesizes Wierzbicka (primitives), Montague (compositional semantics), Kanerva (hyperdimensional computing), OTP (ternary encoding), and Minsky/Winston (society of mind) into a coherent system for symbolic language processing.

GFS is an encoding layer—one "kami" among many in a larger relational AI architecture. Its role is to transform natural language into structured geometric representations that support genuine understanding through constraint navigation rather than statistical pattern matching.

---

## Appendix A: The Complete Primitive Inventory

**Substantives**: I, YOU, SOMEONE, SOMETHING, PEOPLE, BODY, KIND, PART

**Determiners**: THIS, SAME, OTHER, ONE, TWO, SOME, ALL, MUCH, LITTLE

**Evaluators**: GOOD, BAD, BIG, SMALL, VERY, MORE, LIKE

**Mental**: THINK, KNOW, WANT, FEEL, SEE, HEAR

**Actions/Speech**: SAY, WORDS, TRUE, DO, HAPPEN, MOVE, BE, HAVE, EXIST, LIVE, DIE

**Time**: WHEN, NOW, BEFORE, AFTER, LONG_TIME, SHORT_TIME, MOMENT

**Space**: WHERE, HERE, ABOVE, BELOW, FAR, NEAR, INSIDE, SIDE, TOUCH

**Logical**: NOT, MAYBE, CAN, BECAUSE, IF

---

## Appendix B: Antonym Canonical Forms

| Surface Primitive | Canonical Form | Polarity |
|------------------|----------------|----------|
| BAD | GOOD | NEGATIVE |
| SMALL | BIG | NEGATIVE |
| LITTLE | MUCH | NEGATIVE |
| SHORT_TIME | LONG_TIME | NEGATIVE |
| NEAR | FAR | NEGATIVE |
| BELOW | ABOVE | NEGATIVE |
| AFTER | BEFORE | NEGATIVE |
| DIE | LIVE | NEGATIVE |

---

*Document Version 2.0*  
*December 2025*

**"Meaning is not in the symbols, but in the geometry of their relationships—and opposites are not orthogonal to meaning, but its geometric complement."**

---

*End of Document*

## Related Concepts

- [[Geometric Semantic Encoding]] -- 8-bank semantic encoding framework
- [[Orthogonal Ternary Projection]] -- Ternary encoding with informational zeros
- [[Society of Mind]] -- Minsky/Winston cognitive architecture
- [[Informational Zero]] -- Zeros as active semantic assertions
