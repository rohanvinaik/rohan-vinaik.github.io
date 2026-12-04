---
tags: [paper, reference]
type: reference
stream: semantic-ai
concepts: [Geometric Semantic Encoding, Orthogonal Ternary Projection, Society of Mind]
---

# Geometric Frame Semantics: System Architecture

**Author**: Rohan Vinaik
**With architectural synthesis by Claude (Anthropic)**
**Version**: 2.1 — December 2025
**Status**: Implementation Complete (Constraint Cascade Architecture)

---

## Abstract

This document presents the complete system architecture for **Geometric Frame Semantics (GFS)**, a framework for encoding natural language meaning as computable geometric structure. GFS implements the theoretical foundations described in the companion theory document through a modular architecture consisting of: (1) a ternary polarity encoding layer that distinguishes synonymy, antonymy, and unrelatedness; (2) a primitive pattern network that learns compound activation patterns from decomposition corpora; (3) a hierarchical semantic graph with primitives as the bottleneck layer; (4) multi-scale encoders for lexical, syntactic, discourse, and textual structure; and (5) an orchestration layer that routes between complementary mechanisms and handles collision when they disagree.

The architecture enforces critical constraints: no string matching for semantic detection (all semantics via vector similarity), learning from corpus structure rather than gradient descent training, graceful degradation returning "ambiguous" rather than guessing, and constraint compression that reduces the problem space before expensive HDC computation.

---

## Table of Contents

1. [Architecture Overview](#1-architecture-overview)
2. [Critical Design Constraints](#2-critical-constraints)
3. [Component Specifications](#3-component-specs)
4. [Ternary Polarity System](#4-ternary-polarity)
5. [Primitive Pattern Network](#5-pattern-network)
6. [Semantic Graph and Traversal](#6-semantic-graph)
7. [Multi-Scale Encoders](#7-multi-scale)
8. [Orchestration Layer](#8-orchestration)
9. [HDC Operations Layer](#9-hdc-layer)
10. [Cache and Verification](#10-cache)
11. [Information Flow](#11-information-flow)
12. [Implementation Status](#12-implementation-status)

---

<a name="1-architecture-overview"></a>
## 1. Architecture Overview

### 1.1 System Diagram

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                              ORCHESTRATION LAYER                            │
│                         (Routing + Collision Handling)                      │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│  Three Complementary Mechanisms (route based on query type):                │
│                                                                             │
│  ┌───────────────────┐ ┌───────────────────┐ ┌───────────────────┐          │
│  │  VECTOR SIMILARITY│ │   GRAPH TRAVERSAL │ │  PATTERN NETWORK  │          │
│  │  (activation      │ │   (relational     │ │  (compound        │          │
│  │   overlap)        │ │    paths)         │ │   recognition)    │          │
│  └─────────┬─────────┘ └─────────┬─────────┘ └─────────┬─────────┘          │
│            │                     │                     │                    │
│            └─────────────────────┴─────────────────────┘                    │
│                                  │                                          │
│                          COLLISION HANDLING                                 │
│                    (unanimous → synthesize → ambiguous)                     │
│                                                                             │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│                           MULTI-SCALE ENCODERS                              │
│                                                                             │
│  ┌──────────────┐ ┌──────────────┐ ┌──────────────┐ ┌──────────────┐        │
│  │   TEXTUAL    │ │  DISCOURSE   │ │  SYNTACTIC   │ │   LEXICAL    │        │
│  │ (constraints)│ │ (~15 prims)  │ │ (~20 prims)  │ │ (~62 prims)  │        │
│  └──────────────┘ └──────────────┘ └──────────────┘ └──────────────┘        │
│                                                                             │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│                         SEMANTIC GRAPH LAYER                                │
│                                                                             │
│   BANKS (8)  ←─ orthogonal ─→  PRIMITIVES (~62)  ←─ dense ─→  LEXEMES       │
│                                   (bottleneck)                (~16K)        │
│                                                                             │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│                        PRIMITIVE PATTERN NETWORK                            │
│                                                                             │
│        Co-occurrence Matrix (62×62)  +  K-Line Store (patterns)             │
│                                                                             │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│                         TERNARY POLARITY LAYER                              │
│                                                                             │
│        +1 (presence)    −1 (opposition)    0 (orthogonality)                │
│        Canonical forms with polarity markers for antonyms                   │
│                                                                             │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│                            HDC OPERATIONS                                   │
│                                                                             │
│           bind(⊗)    bundle(⊕)    permute(ρ)    cosine                      │
│                                                                             │
│                    8192 dimensions = 8 banks × 1024                         │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

### 1.2 Directory Structure

```
gse/
├── primitives.py           # Scale enum, HUB_PRIMITIVES (24), ORCHESTRATOR_NODES (36)
├── vectors.py              # polarity_aware_similarity, cross_bank_surprise
├── lexicon.py              # Lexicon class, word lookup
├── lexicon_generator.py    # encode_decomposition with polarity
├── basis.py                # PrimitiveBasis class
├── parser.py               # spaCy-based parsing
├── composer.py             # Sentence composition
├── cascade.py              # ConstraintCascade, MerkleCache, ScaleFrame
├── pipeline.py             # GSEPipeline, CascadePipeline (unified interface)
├── cli.py                  # CLI with --cascade flag for cascade mode
│
├── patterns/               # Primitive pattern network
│   ├── __init__.py
│   ├── cooccurrence.py     # Co-occurrence matrix (62×62)
│   ├── klines.py           # K-line pattern storage
│   ├── pattern_network.py  # Integrated pattern network
│   └── compound_network.py # WordScaleNetwork (24), OrchestratorNetwork (36)
│
├── graph/                  # Semantic graph with hierarchical traversal
│   ├── __init__.py
│   ├── semantic_graph.py   # Graph structure
│   ├── builder.py          # Graph construction from lexicon
│   └── traversal.py        # Hierarchical traversal algorithms
│
├── scales/                 # Multi-scale encoding
│   ├── __init__.py
│   ├── lexical.py          # Word-level encoding
│   ├── syntactic.py        # Sentence structure
│   ├── discourse.py        # Paragraph coherence
│   └── textual.py          # Document constraints
│
├── orchestration/          # Mechanism coordination
│   ├── __init__.py
│   ├── coordinator.py      # Central routing
│   ├── collision.py        # Mechanism disagreement handling
│   └── ambiguity_handler.py
│
├── cache/                  # Navigation cache
│   ├── __init__.py
│   └── merkle.py          # Merkle-based caching
│
├── data/
│   ├── lexicon.db          # SQLite with ~16K word decompositions
│   └── networks/           # Trained cascade networks
│       ├── word_network.json
│       └── orchestrator_network.json
│
└── scripts/
    └── train_cascade.py    # Network training script
```

---

<a name="2-critical-constraints"></a>
## 2. Critical Design Constraints

### 2.1 No String Matching for Semantics

**ALL semantic detection happens via vector similarity.** The lexicon (`data/lexicon.db`) is the source of truth.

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

### 2.2 Learning vs. Training

| Training (REJECTED) | Learning (ADOPTED) |
|---------------------|-------------------|
| `loss = criterion(output, label)` | `patterns = extract_cooccurrence(decompositions)` |
| `loss.backward()` | No backpropagation |
| `optimizer.step()` | Direct pattern storage |
| Requires labeled pairs | Uses existing lexicon as corpus |
| Weights are opaque | Patterns are interpretable |

**The learning process**:
1. Load all ~16K decompositions from lexicon
2. For each decomposition, note which primitives co-occur
3. Build co-occurrence matrix over primitives (62×62)
4. Extract frequent compound patterns as K-lines
5. Store patterns for pattern completion during disambiguation

### 2.3 Hierarchical Density Gradient

```
LEVEL 0: BANKS (8 nodes)
════════════════════════════════════════════════════════════════════
Highly isolated by Hadamard construction. Cross-bank connections ≈ 0.

LEVEL 1: PRIMITIVES (62 nodes) ← THE BOTTLENECK
════════════════════════════════════════════════════════════════════
Compound patterns emerge from decomposition corpus. ALL paths between 
words MUST transit through this layer.

LEVEL 2: WORDS (~16K nodes)
════════════════════════════════════════════════════════════════════
Dense combinations. Each word = unique primitive activation pattern.
```

### 2.4 Multi-Scale Separation

Each scale has its OWN primitive vocabulary:

| Scale | Primitives | Purpose |
|-------|-----------|---------|
| Lexical | ~62 NSM primes | Word meaning |
| Syntactic | ~20 grammatical roles | Sentence structure |
| Discourse | ~15 rhetorical moves | Paragraph coherence |
| Textual | Constraints (derived) | Document frame |

### 2.5 Graceful Degradation

The system may return "ambiguous" rather than guessing:

```python
class DisambiguationResult:
    interpretation: Optional[SenseSelection]
    confidence: float
    is_ambiguous: bool
    alternatives: List[SenseSelection]  # If ambiguous
```

---

<a name="3-component-specs"></a>
## 3. Component Specifications

### 3.1 Core Data Structures

```python
class Polarity(IntEnum):
    """Ternary polarity for semantic encoding."""
    POSITIVE = 1    # Primitive applies with positive valence
    NEGATIVE = -1   # Primitive applies with opposite valence
    # Zero (orthogonal) = primitive ABSENT from decomposition


class PrimitiveActivation(NamedTuple):
    """A single primitive activation with role and polarity."""
    primitive: str
    role: str
    polarity: Polarity = Polarity.POSITIVE


class SparseVector:
    """Sparse ternary vector with bank structure."""
    dimension: int = 8192
    positive_indices: List[int]
    negative_indices: List[int]
    bank: Optional[int]
    
    @property
    def support(self) -> np.ndarray:
        """Indices with non-zero values."""
        return np.union1d(self.positive_indices, self.negative_indices)
```

### 3.2 The 8 Semantic Banks

```python
SEMANTIC_BANKS = {
    0: "SUBSTANTIVES",   # I, YOU, SOMEONE, SOMETHING, PEOPLE, BODY
    1: "DETERMINERS",    # THIS, SAME, OTHER, ONE, TWO, SOME, ALL
    2: "EVALUATORS",     # GOOD, BAD, BIG, SMALL, VERY, MORE
    3: "MENTAL",         # THINK, KNOW, WANT, FEEL, SEE, HEAR
    4: "ACTION",         # SAY, DO, HAPPEN, MOVE, LIVE, DIE
    5: "TEMPORAL",       # WHEN, NOW, BEFORE, AFTER
    6: "SPATIAL",        # WHERE, HERE, ABOVE, BELOW, FAR, NEAR
    7: "LOGICAL",        # NOT, MAYBE, CAN, BECAUSE, IF
}

DIMENSIONS_PER_BANK = 1024
TOTAL_DIMENSIONS = 8 * DIMENSIONS_PER_BANK  # 8192
```

---

<a name="4-ternary-polarity"></a>
## 4. Ternary Polarity System

### 4.1 Antonym Canonical Forms

```python
# Negative form → (Canonical positive form, polarity)
ANTONYM_CANONICAL = {
    "BAD": ("GOOD", Polarity.NEGATIVE),
    "SMALL": ("BIG", Polarity.NEGATIVE),
    "LITTLE": ("MUCH", Polarity.NEGATIVE),
    "SHORT_TIME": ("LONG_TIME", Polarity.NEGATIVE),
    "NEAR": ("FAR", Polarity.NEGATIVE),
    "BELOW": ("ABOVE", Polarity.NEGATIVE),
    "AFTER": ("BEFORE", Polarity.NEGATIVE),
    "DIE": ("LIVE", Polarity.NEGATIVE),
}
```

### 4.2 Canonicalization Function

```python
def canonicalize_decomposition(decomp: List[Tuple]) -> List[PrimitiveActivation]:
    """
    Convert decomposition to canonical polarity form.
    
    Ensures antonyms share the same primitive with opposite polarity:
    - "happy" → [(GOOD, evaluation, +1), (FEEL, experiencer, +1), ...]
    - "sad"   → [(GOOD, evaluation, -1), (FEEL, experiencer, +1), ...]
    """
    result = []
    for item in decomp:
        prim, role = item[0], item[1]
        polarity = Polarity(item[2]) if len(item) > 2 else Polarity.POSITIVE
        
        # Canonicalize: convert BAD → GOOD with negative polarity
        if prim in ANTONYM_CANONICAL:
            canonical_prim, canonical_pol = ANTONYM_CANONICAL[prim]
            final_pol = Polarity(int(polarity) * int(canonical_pol))
            result.append(PrimitiveActivation(canonical_prim, role, final_pol))
        else:
            result.append(PrimitiveActivation(prim, role, polarity))
    
    return result
```

### 4.3 Polarity-Aware Encoding

```python
def encode_decomposition(self, decomposition: List) -> SparseVector:
    """Convert decomposition to GFS vector with polarity support."""
    canonical = canonicalize_decomposition(decomposition)
    
    components = []
    for activation in canonical:
        prim_vec = self.basis.primitives[activation.primitive]
        
        # Apply polarity: negative flips the vector
        if activation.polarity == Polarity.NEGATIVE:
            prim_vec = SparseVector(
                positive_indices=prim_vec.negative_indices.copy(),
                negative_indices=prim_vec.positive_indices.copy(),
            )
        
        if activation.role in self.basis.roles:
            role_vec = self.basis.roles[activation.role]
            bound = bind(prim_vec, role_vec)
            components.append(bound)
    
    return bundle(components)
```

### 4.4 Polarity-Aware Similarity

```python
def polarity_aware_similarity(v1: SparseVector, v2: SparseVector) -> dict:
    """
    Compute similarity with polarity breakdown.
    
    Returns:
        cosine: Standard cosine similarity [-1, 1]
        alignment: Fraction with SAME sign (synonymy signal)
        opposition: Fraction with OPPOSITE sign (antonymy signal)
        orthogonality: Fraction non-overlapping (unrelatedness signal)
    """
    shared = np.intersect1d(v1.support, v2.support)
    union = np.union1d(v1.support, v2.support)
    
    dense1, dense2 = v1.to_dense(), v2.to_dense()
    
    same_sign = sum(1 for idx in shared if dense1[idx] * dense2[idx] > 0)
    opposite_sign = len(shared) - same_sign
    
    return {
        "cosine": v1.cosine(v2),
        "alignment": same_sign / len(union),
        "opposition": opposite_sign / len(union),
        "orthogonality": 1.0 - len(shared) / len(union),
    }
```

---

<a name="5-pattern-network"></a>
## 5. Primitive Pattern Network

### 5.1 Architecture

```
┌─────────────────────────────────────────────────────────────────┐
│                    PRIMITIVE PATTERN NETWORK                    │
│                         (~62 nodes)                             │
├─────────────────────────────────────────────────────────────────┤
│                                                                 │
│   Co-occurrence Matrix (62 × 62)                                │
│   ═══════════════════════════════════════════════════════════   │
│   M[i,j] = P(primitive_j active | primitive_i active)           │
│   Learned via frequency counting from lexicon decompositions    │
│                                                                 │
├─────────────────────────────────────────────────────────────────┤
│                                                                 │
│   K-Line Store                                                  │
│   ═══════════════════════════════════════════════════════════   │
│   Stored patterns: frozenset{(primitive, polarity), ...}        │
│   Indexed by constituent primitives for fast lookup             │
│   Reinforced on successful use                                  │
│                                                                 │
└─────────────────────────────────────────────────────────────────┘
```

### 5.2 Co-occurrence Matrix

```python
class CooccurrenceMatrix:
    """62×62 matrix of primitive co-occurrence probabilities."""
    
    def __init__(self, primitives: List[str]):
        self.primitives = primitives
        self.n = len(primitives)
        self.counts = np.zeros((self.n, self.n))
        self.probs = np.zeros((self.n, self.n))
    
    def learn_from_lexicon(self, lexicon_path: str):
        """Learn via frequency counting (NOT gradient descent)."""
        conn = sqlite3.connect(lexicon_path)
        
        for decomp in load_all_decompositions(conn):
            prims = extract_primitives(decomp)
            
            # Count co-occurrences
            for i, p1 in enumerate(prims):
                for p2 in prims[i+1:]:
                    self.counts[idx(p1), idx(p2)] += 1
                    self.counts[idx(p2), idx(p1)] += 1
        
        # Normalize to probabilities
        self.probs = self.counts / marginals
    
    def get_likely_companions(self, active: Set[str], top_k: int) -> List[Tuple[str, float]]:
        """Given active primitives, predict likely companions."""
        scores = np.ones(self.n)
        for prim in active:
            scores *= (self.probs[idx(prim), :] + 0.01)
        return top_k_by_score(scores)
```

### 5.3 K-Line Store

```python
@dataclass
class KLine:
    """A K-line records a primitive activation pattern."""
    id: str
    pattern: FrozenSet[Tuple[str, int]]  # {(primitive, polarity), ...}
    frequency: int = 1
    strength: float = 1.0
    
    def matches(self, query: Set[Tuple[str, int]], min_overlap: float) -> float:
        """Jaccard overlap with query pattern."""
        intersection = len(self.pattern & query)
        union = len(self.pattern | query)
        return intersection / union
    
    def reinforce(self, success: bool):
        if success:
            self.strength = min(10.0, self.strength + 0.1)
        else:
            self.strength = max(0.01, self.strength - 0.2)


class KLineStore:
    """Storage and retrieval for K-line patterns."""
    
    def __init__(self, max_patterns: int = 5000):
        self._klines: Dict[str, KLine] = {}
        self._primitive_index: Dict[str, Set[str]] = defaultdict(set)
    
    def add_or_reinforce(self, pattern: Set[Tuple[str, int]]) -> KLine:
        """Add new K-line or reinforce existing."""
        ...
    
    def find_matching(self, query: Set[Tuple[str, int]], 
                      top_k: int, min_overlap: float) -> List[Tuple[KLine, float]]:
        """Find K-lines matching query pattern."""
        ...
    
    def complete_pattern(self, partial: Set[Tuple[str, int]]) -> List[Tuple[str, int, float]]:
        """Predict missing primitives given partial pattern."""
        ...
```

### 5.4 Integrated Pattern Network

```python
class PrimitivePatternNetwork:
    """
    The ~62 node pattern network.
    
    Nodes are primitives (NOT words).
    Connections learned from corpus (NOT manually specified).
    Patterns emerge from observation (NOT gradient descent).
    """
    
    def __init__(self, primitives: List[str], bank_assignments: Dict[str, int]):
        self.primitives = primitives
        self.cooccurrence: CooccurrenceMatrix = None
        self.klines: KLineStore = None
    
    def learn(self, lexicon_path: str):
        """Learn patterns from lexicon (NOT training)."""
        self.cooccurrence = CooccurrenceMatrix(self.primitives)
        self.cooccurrence.learn_from_lexicon(lexicon_path)
        
        self.klines = KLineStore()
        self.klines.learn_from_lexicon(lexicon_path, self.primitives)
    
    def predict_primitives(self, active: Set[Tuple[str, int]]) -> List[Tuple[str, int, float, str]]:
        """Predict likely primitives given partial activation."""
        predictions = {}
        
        # Method 1: Co-occurrence
        companions = self.cooccurrence.get_likely_companions(active)
        for prim, prob in companions:
            predictions[(prim, 1)] = (prob, "cooccurrence")
        
        # Method 2: K-line completion (weighted higher)
        completions = self.klines.complete_pattern(active)
        for prim, pol, conf in completions:
            boosted = conf * 1.5
            if (prim, pol) not in predictions or predictions[(prim, pol)][0] < boosted:
                predictions[(prim, pol)] = (boosted, "kline")
        
        return sorted(predictions.items(), key=lambda x: -x[1][0])
    
    def score_coherence(self, pattern: Set[Tuple[str, int]]) -> float:
        """Score how coherent a primitive pattern is."""
        # Average pairwise co-occurrence probability
        ...
    
    def get_cross_bank_bridges(self, threshold: float) -> List[Tuple[str, str, float]]:
        """Find primitive pairs that co-occur across different banks."""
        ...
```

---

<a name="6-semantic-graph"></a>
## 6. Semantic Graph and Traversal

### 6.1 Graph Structure

```python
class NodeType(Enum):
    BANK = "bank"          # 8 nodes
    PRIMITIVE = "primitive" # ~62 nodes  
    LEXEME = "lexeme"      # ~16K nodes


class EdgeType(Enum):
    BELONGS_TO = "belongs_to"      # primitive → bank
    DECOMPOSES_TO = "decomposes"   # lexeme → primitive
    CO_OCCURS = "co_occurs"        # primitive ↔ primitive


class SemanticGraph:
    """
    Hierarchical semantic graph.
    BUILT from lexicon structure — not trained.
    """
    
    def __init__(self):
        self.nodes: Dict[str, Node] = {}
        self._lexeme_to_primitives: Dict[str, Set[str]] = {}
        self._primitive_to_lexemes: Dict[str, Set[str]] = {}
    
    def index_lexeme_primitives(self, lexeme_id: str, primitive_ids: Set[str]):
        """Index decomposition for fast lookup."""
        self._lexeme_to_primitives[lexeme_id] = primitive_ids
        for prim_id in primitive_ids:
            self._primitive_to_lexemes.setdefault(prim_id, set()).add(lexeme_id)
    
    def get_lexeme_primitives(self, lexeme_id: str) -> Set[str]:
        """O(1) lookup of primitives for a lexeme."""
        return self._lexeme_to_primitives.get(lexeme_id, set())
    
    def get_primitive_subgraph(self) -> Dict[str, List[Tuple[str, float]]]:
        """Extract just the primitive layer for efficient traversal."""
        ...
```

### 6.2 Hierarchical Traversal

```python
class HierarchicalTraversal:
    """
    Traversal that exploits the primitive bottleneck.
    
    Key insight: ALL paths between lexemes transit through primitives.
    Search happens in ~62 node space, not ~16K.
    """
    
    def __init__(self, graph: SemanticGraph, cooccurrence: CooccurrenceMatrix):
        self.graph = graph
        self.cooccurrence = cooccurrence
    
    def primitive_distance(self, prim_a: str, prim_b: str) -> float:
        """Distance between primitives (via co-occurrence)."""
        prob = self.cooccurrence.get_probability(prim_a, prim_b)
        return 1.0 - prob  # High co-occurrence = low distance
    
    def lexeme_similarity(self, lex_a: str, lex_b: str) -> float:
        """Similarity between lexemes via primitive overlap."""
        prims_a = self.graph.get_lexeme_primitives(lex_a)
        prims_b = self.graph.get_lexeme_primitives(lex_b)
        
        shared = prims_a & prims_b
        union = prims_a | prims_b
        
        return len(shared) / len(union) if union else 0.0
    
    def find_similar_lexemes(self, word: str, max_results: int) -> List[Tuple[str, float]]:
        """Find lexemes similar to given word."""
        prims = self.graph.get_lexeme_primitives(f"lex:{word}")
        
        # Find lexemes sharing primitives (via inverted index)
        candidates = set()
        for prim in prims:
            candidates.update(self.graph._primitive_to_lexemes.get(prim, set()))
        
        # Score by Jaccard overlap
        scored = []
        for cand in candidates:
            cand_prims = self.graph.get_lexeme_primitives(cand)
            similarity = len(prims & cand_prims) / len(prims | cand_prims)
            scored.append((cand, similarity))
        
        return sorted(scored, key=lambda x: -x[1])[:max_results]
```

---

<a name="7-multi-scale"></a>
## 7. Multi-Scale Encoders

### 7.1 Lexical Scale

```python
class LexicalScale:
    """Word-level semantic encoding using ~62 NSM primitives."""
    
    def __init__(self, lexicon, basis, composer):
        self.lexicon = lexicon
        self.basis = basis
        self.composer = composer
        self.dimension = 8192
    
    def encode_word(self, word: str, pos: str = None) -> SparseVector:
        entry = self.lexicon.lookup(word, pos)
        return entry.vector if entry else SparseVector.zeros(self.dimension)
    
    def encode_phrase(self, parsed_sentence) -> SparseVector:
        return self.composer.compose(parsed_sentence).sentence_vector
```

### 7.2 Syntactic Scale

```python
# Grammatical primitives (NOT semantic)
SYNTACTIC_PRIMITIVES = [
    "SYN_SUBJ", "SYN_PRED", "SYN_OBJ", "SYN_COMPL",
    "SYN_ADJ_MOD", "SYN_ADV_MOD", "SYN_DET",
    "SYN_REL_CL", "SYN_SUB_CL",
    "SYN_TENSE_PAST", "SYN_TENSE_PRES", "SYN_TENSE_FUT",
    "SYN_ASPECT_PERF", "SYN_ASPECT_PROG",
    "SYN_MOOD_DECL", "SYN_MOOD_INTER", "SYN_MOOD_IMP",
]


class SyntacticScale:
    """Sentence-level syntactic encoding."""
    
    def __init__(self, parser):
        self.parser = parser  # spaCy interface
    
    def analyze(self, text: str) -> SyntacticPattern:
        parsed = self.parser.parse_single(text)
        
        structure = {'subject': [], 'predicate': [], 'object': [], 'modifiers': []}
        
        for i, token in enumerate(parsed.tokens):
            dep = str(token.dep).lower()
            if dep in ['nsubj', 'nsubjpass']:
                structure['subject'].append(i)
            elif dep == 'root':
                structure['predicate'].append(i)
            elif dep in ['dobj', 'obj']:
                structure['object'].append(i)
        
        pattern_type = "SVO" if all([structure['subject'], structure['predicate'], 
                                      structure['object']]) else "SV"
        
        return SyntacticPattern(pattern_type=pattern_type, structure=structure)
```

### 7.3 Discourse Scale

```python
# Discourse primitives (NOT semantic or grammatical)
DISCOURSE_PRIMITIVES = [
    "D_CONTINUATION", "D_CONTRAST", "D_ELABORATION", "D_RESULT", "D_EXPLANATION",
    "D_ESCALATION", "D_RESOLUTION", "D_COMPLICATION",
    "D_TOPIC_MAINTAIN", "D_TOPIC_SHIFT",
]


class DiscourseScale:
    """
    Paragraph-level discourse encoding.
    
    CRITICAL: Detection via VECTOR SIMILARITY, not string matching.
    """
    
    def __init__(self, basis, lexicon):
        self.basis = basis
        self.discourse_vectors = {
            prim: basis.primitives[prim] 
            for prim in DISCOURSE_PRIMITIVES 
            if prim in basis.primitives
        }
    
    def detect_relations(self, sentence_vec: SparseVector) -> Dict[str, float]:
        """Detect discourse signals via cosine similarity."""
        return {
            prim: sentence_vec.cosine(vec)
            for prim, vec in self.discourse_vectors.items()
        }
    
    def analyze_paragraph(self, sentence_vecs: List[SparseVector]) -> List[DiscourseRelation]:
        """Analyze discourse structure of paragraph."""
        relations = []
        
        for i, vec in enumerate(sentence_vecs[1:], start=1):
            signals = self.detect_relations(vec)
            if signals:
                dominant = max(signals.items(), key=lambda x: x[1])
                if dominant[1] > 0.1:
                    relations.append(DiscourseRelation(
                        relation_type=dominant[0],
                        source_idx=i-1,
                        target_idx=i,
                        confidence=dominant[1]
                    ))
        
        return relations
```

### 7.4 Textual Scale

```python
class TextualScale:
    """
    Document-level constraints DERIVED from vector structure.
    NO string heuristics — all from vector characteristics.
    """
    
    def detect_constraints(self, doc_vector: SparseVector) -> TextualConstraints:
        # Analyze cross-bank activation pattern
        surprise = cross_bank_surprise(doc_vector)
        
        # High surprise = spanning multiple semantic domains
        if surprise['surprise_score'] > 0.5:
            genre = Genre.ACADEMIC  # Cross-domain = likely technical
        else:
            genre = Genre.GENERAL
        
        return TextualConstraints(
            genre=genre,
            complexity_score=surprise['bank_entropy'],
            bank_diversity=len(surprise['active_banks']) / 8
        )
```

---

<a name="8-orchestration"></a>
## 8. Orchestration Layer

### 8.1 Three Complementary Mechanisms

| Mechanism | Purpose | When Used |
|-----------|---------|-----------|
| **Vector Similarity** | Activation overlap | "How similar are X and Y?" |
| **Graph Traversal** | Relational paths | "How is X related to Y?" |
| **Pattern Network** | Compound recognition | "Complete this partial pattern" |

### 8.2 Collision Classification

```python
class CollisionType(Enum):
    UNANIMOUS = "unanimous"        # All agree (similarity > 0.85)
    CONSTRUCTIVE = "constructive"  # Partial agreement (0.60-0.85)
    INTERFERENCE = "interference"  # Weak agreement (0.40-0.60)
    DESTRUCTIVE = "destructive"    # Disagreement (< 0.40)


class CollisionClassifier:
    def classify(self, outputs: List[MechanismOutput]) -> CollisionType:
        if len(outputs) < 2:
            return CollisionType.UNANIMOUS
        
        # Compute pairwise similarities
        similarities = []
        for i, o1 in enumerate(outputs):
            for o2 in outputs[i+1:]:
                sim = o1.vector.cosine(o2.vector)
                similarities.append(sim)
        
        avg_sim = np.mean(similarities)
        
        if avg_sim > 0.85:
            return CollisionType.UNANIMOUS
        elif avg_sim > 0.60:
            return CollisionType.CONSTRUCTIVE
        elif avg_sim > 0.40:
            return CollisionType.INTERFERENCE
        else:
            return CollisionType.DESTRUCTIVE
```

### 8.3 Collision Resolution

```python
class CollisionResolver:
    def resolve(self, outputs: List[MechanismOutput], 
                collision_type: CollisionType) -> ResolutionResult:
        
        if collision_type == CollisionType.UNANIMOUS:
            # All agree: high confidence, use best
            best = max(outputs, key=lambda x: x.confidence)
            return ResolutionResult(
                vector=best.vector,
                confidence=0.95,
                is_ambiguous=False
            )
        
        elif collision_type == CollisionType.CONSTRUCTIVE:
            # Partial agreement: weighted synthesis
            weights = [o.confidence for o in outputs]
            synthesized = weighted_bundle([o.vector for o in outputs], weights)
            return ResolutionResult(
                vector=synthesized,
                confidence=0.75,
                is_ambiguous=False
            )
        
        elif collision_type == CollisionType.INTERFERENCE:
            # Weak agreement: flag uncertainty
            best = max(outputs, key=lambda x: x.confidence)
            return ResolutionResult(
                vector=best.vector,
                confidence=0.50,
                is_ambiguous=True,
                alternatives=[o.vector for o in outputs]
            )
        
        else:  # DESTRUCTIVE
            # Disagreement: return ambiguous
            return ResolutionResult(
                vector=None,
                confidence=0.20,
                is_ambiguous=True,
                alternatives=[o.vector for o in outputs]
            )
```

### 8.4 Coordinator

```python
class Coordinator:
    """
    Central routing between mechanisms.
    
    This is VALID constraint enforcement in a bounded domain,
    NOT a homunculus claim. The problem space is closed:
    3 mechanisms, known query types, structured input.
    """
    
    def __init__(self, lexical_scale, pattern_network, graph, traversal):
        self.lexical = lexical_scale
        self.patterns = pattern_network
        self.graph = graph
        self.traversal = traversal
        self.collision_classifier = CollisionClassifier()
        self.resolver = CollisionResolver()
    
    def route(self, query: Query) -> List[MechanismOutput]:
        """Route query to appropriate mechanisms."""
        outputs = []
        
        if query.type == QueryType.SIMILARITY:
            # Vector similarity is primary
            outputs.append(self._vector_similarity(query))
        
        elif query.type == QueryType.RELATION:
            # Graph traversal is primary
            outputs.append(self._graph_traversal(query))
        
        elif query.type == QueryType.COMPLETION:
            # Pattern network is primary
            outputs.append(self._pattern_completion(query))
        
        else:
            # Use all mechanisms
            outputs.append(self._vector_similarity(query))
            outputs.append(self._graph_traversal(query))
            outputs.append(self._pattern_completion(query))
        
        return outputs
    
    def process(self, query: Query) -> ResolutionResult:
        """Full processing pipeline."""
        outputs = self.route(query)
        collision_type = self.collision_classifier.classify(outputs)
        return self.resolver.resolve(outputs, collision_type)
```

---

<a name="9-hdc-layer"></a>
## 9. HDC Operations Layer

### 9.1 Core Operations

```python
def bind(v1: SparseVector, v2: SparseVector) -> SparseVector:
    """Element-wise multiplication. Creates compound concepts."""
    # For ternary: +1 * +1 = +1, +1 * -1 = -1, 0 * x = 0
    ...

def bundle(vectors: List[SparseVector], normalize: bool = True) -> SparseVector:
    """Element-wise addition. Creates superpositions."""
    result = np.sum([v.to_dense() for v in vectors], axis=0)
    if normalize:
        result = result / np.linalg.norm(result)
    return SparseVector.from_dense(result)

def permute(v: SparseVector, n: int = 1) -> SparseVector:
    """Circular shift. Encodes sequence position."""
    return SparseVector(
        positive_indices=[(i + n) % v.dimension for i in v.positive_indices],
        negative_indices=[(i + n) % v.dimension for i in v.negative_indices]
    )
```

### 9.2 Similarity Functions

```python
def cosine(v1: SparseVector, v2: SparseVector) -> float:
    """Standard cosine similarity."""
    dot = sum(v1[i] * v2[i] for i in v1.support & v2.support)
    return dot / (v1.norm * v2.norm)

def cross_bank_surprise(v: SparseVector, n_banks: int = 8) -> dict:
    """
    Measure how surprising the cross-bank activation pattern is.
    
    Most words activate 1-2 banks. Activating distant banks 
    (e.g., EVALUATORS and SPATIAL) is informationally dense.
    """
    bank_activations = []
    for bank in range(n_banks):
        start, end = bank * 1024, (bank + 1) * 1024
        activation = sum(abs(v[i]) for i in v.support if start <= i < end)
        bank_activations.append(activation)
    
    active_banks = [i for i, a in enumerate(bank_activations) if a > threshold]
    entropy = compute_entropy(bank_activations)
    
    return {
        "active_banks": active_banks,
        "bank_entropy": entropy,
        "surprise_score": len(active_banks) / n_banks
    }
```

---

<a name="10-cache"></a>
## 10. Cache and Verification

### 10.1 Merkle-Based Caching

```python
class MerkleNavigator:
    """
    Content-addressable cache for navigation state.
    
    Key insight: Once a prompt has been resolved, the Merkle tree 
    can be stored as limited context. Further prompts in line with
    that context have pre-computed graph traversal maps.
    """
    
    def __init__(self):
        self.cache: Dict[str, NavigationState] = {}
    
    def hash_context(self, context: Context) -> str:
        """Compute content hash of context."""
        return hashlib.sha256(context.to_bytes()).hexdigest()[:16]
    
    def store(self, context: Context, state: NavigationState):
        """Store navigation state for context."""
        key = self.hash_context(context)
        self.cache[key] = state
    
    def retrieve(self, context: Context) -> Optional[NavigationState]:
        """Retrieve cached state if available."""
        key = self.hash_context(context)
        return self.cache.get(key)
    
    def update_incremental(self, old_context: Context, delta: ContextDelta,
                           new_state: NavigationState):
        """Incremental update for context change."""
        # Only recompute affected portions
        old_key = self.hash_context(old_context)
        new_context = old_context.apply(delta)
        new_key = self.hash_context(new_context)
        
        if old_key in self.cache:
            base_state = self.cache[old_key]
            merged_state = base_state.merge_delta(new_state)
            self.cache[new_key] = merged_state
        else:
            self.cache[new_key] = new_state
```

---

<a name="11-information-flow"></a>
## 11. Information Flow

### 11.1 Constraint Compression Pipeline

```
INPUT: Raw text (infinite interpretation space)
   │
   ▼
TEXTUAL SCALE: Genre/register constraints
   │            (inferred from vector structure)
   │            ─────────────────────────────────→ Eliminates ~90%
   ▼
DISCOURSE SCALE: Discourse structure
   │              (coherence relations via vector similarity)
   │              ────────────────────────────────→ Eliminates ~80%
   ▼
SYNTACTIC SCALE: Grammatical structure
   │              (parser interface)
   │              ────────────────────────────────→ Eliminates ~90%
   ▼
LEXICAL SCALE: Semantic decomposition
   │            (lexicon lookup + polarity encoding)
   │            ─────────────────────────────────→ Handles ~99%
   ▼
HDC COMPUTATION: Vector similarity
   │              (the ONLY expensive operation)
   ▼
OUTPUT: Semantic encoding + confidence + collision type
```

### 11.2 Processing Example

**Input**: "The bank approved the loan."

**Textual**: Business register inferred from vocabulary → financial priors

**Syntactic**: 
- "bank" = SUBJECT (noun)
- "approved" = PREDICATE
- "loan" = OBJECT

**Lexical**:
- "bank" (noun, business context) → FINANCIAL_INSTITUTION primitives
- "approved" → [DO, GOOD, BECAUSE]
- "loan" → [HAVE, MONEY, TEMPORARY]

**HDC**: Bind roles with fillers, bundle into sentence vector

**Result**: Single coherent interpretation, high confidence

---

<a name="12-implementation-status"></a>
## 12. Implementation Status

### 12.1 Completed Components

| Component | Location | Status |
|-----------|----------|--------|
| Polarity enum & canonicalization | `primitives.py` | ✅ |
| Polarity-aware similarity | `vectors.py` | ✅ |
| Cross-bank surprise | `vectors.py` | ✅ |
| Co-occurrence matrix | `patterns/cooccurrence.py` | ✅ |
| K-line store | `patterns/klines.py` | ✅ |
| Pattern network | `patterns/pattern_network.py` | ✅ |
| Semantic graph | `graph/semantic_graph.py` | ✅ |
| Graph builder | `graph/builder.py` | ✅ |
| Hierarchical traversal | `graph/traversal.py` | ✅ |
| Lexical scale | `scales/lexical.py` | ✅ |
| Syntactic scale | `scales/syntactic.py` | ✅ |
| Discourse scale | `scales/discourse.py` | ✅ |
| Textual scale | `scales/textual.py` | ✅ |
| Collision classifier | `orchestration/collision.py` | ✅ |
| Ambiguity handler | `orchestration/ambiguity_handler.py` | ✅ |
| Coordinator | `orchestration/coordinator.py` | ✅ |
| **Constraint Cascade** | `cascade.py` | ✅ |
| **WordScaleNetwork (24 nodes)** | `patterns/compound_network.py` | ✅ |
| **OrchestratorNetwork (36 nodes)** | `patterns/compound_network.py` | ✅ |
| **CascadePipeline** | `pipeline.py` | ✅ |
| **MerkleCache** | `cascade.py` | ✅ |
| **Scale-specific primitives** | `primitives.py` | ✅ |
| **CLI cascade integration** | `cli.py` | ✅ |

### 12.2 Constraint Cascade Architecture (December 2025)

The Constraint Cascade unifies multi-scale processing:

```
Text → Paragraph → Sentence → Word → HDC Composition
  ↓        ↓           ↓         ↓          ↓
 12      15          20        62       8192-dim
prims   prims       prims     prims      vector
```

**Learning Networks**:
- **WordScaleNetwork (24 nodes)**: Hub primitives (3 per bank), Hebbian learning
  - Trained on 6,863 decompositions → 733 compound patterns
- **OrchestratorNetwork (36 nodes)**: Routing decisions between scales
  - 8 routing + 4 combination + 3 confidence + 12 bridges + 6 priority + 3 timing

**Performance**: ~10-15ms per sentence, 125 tests passing

### 12.3 Migration Script

```bash
# Train cascade networks
python scripts/train_cascade.py --lexicon data/lexicon.db --corpus /path/to/texts

# Or use CLI
python -m gse.cli train --cascade --corpus /path/to/texts
```

### 12.4 CLI Usage

```bash
# Encode with cascade architecture
python -m gse.cli encode --cascade --text "Your text here"

# Show scale activations at each level
python -m gse.cli frames --cascade --text "Your text here"

# Compute similarity
python -m gse.cli similarity --cascade --text "Text 1" --text2 "Text 2"
```

### 12.5 Testing Requirements

All tests verify the critical constraints:

```python
class TestNoStringMatching:
    """Verify no string matching for semantic detection."""
    
    def test_discourse_detection_via_vectors(self):
        # Detection should use cosine similarity, not string matching
        ...


class TestLearningNotTraining:
    """Verify learning from corpus, not gradient descent."""
    
    def test_cooccurrence_from_frequency(self):
        # Should be frequency counting, not backprop
        ...


class TestPrimitiveBottleneck:
    """Verify primitives serve as bottleneck layer."""
    
    def test_all_paths_through_primitives(self):
        # Lexeme → Primitive → Lexeme, never Lexeme → Lexeme
        ...


class TestGracefulDegradation:
    """Verify ambiguous returns multiple options."""
    
    def test_low_confidence_returns_ambiguous(self):
        # Should return is_ambiguous=True, not guess
        ...
```

---

## Summary: Key Architectural Points

1. **Pattern network nodes are PRIMITIVES (~62), not words (~16K)**
   - Learns compound activation patterns from decomposition corpus
   - NOT gradient descent — frequency counting and pattern extraction

2. **Density gradient in hierarchy**
   - Banks: isolated (by Hadamard construction)
   - Primitives: emergent cross-bank connections (the bottleneck)
   - Words: dense combinations

3. **Three complementary mechanisms with collision handling**
   - Vector similarity: activation overlap
   - Graph traversal: relational paths
   - Pattern network: compound recognition

4. **Multi-scale separation**
   - Lexical ≠ Syntactic ≠ Discourse ≠ Textual
   - Each scale has own primitives

5. **No string matching for semantics**
   - All detection via vector similarity
   - Lexicon is source of truth

6. **Graceful degradation**
   - Return "ambiguous" when uncertain
   - Don't guess

7. **Coordinator is valid constraint enforcement**
   - Bounded domain (3 mechanisms, known query types)
   - Not a homunculus claim

8. **Constraint Cascade Architecture** ✅ IMPLEMENTED
   - Unified pipeline: Text → Paragraph → Sentence → Word → HDC
   - 24-node WordScaleNetwork for primitive compound patterns
   - 36-node OrchestratorNetwork for scale routing
   - Scale-specific primitives (12 text, 15 paragraph, 20 sentence, 62 word)
   - MerkleCache for verification and computational efficiency
   - ~10-15ms processing time per sentence
   - 125 tests passing (including 44 cascade-specific)

---

*Document Version 2.1*
*December 2025*
*Updated with Constraint Cascade implementation*

**"GFS is one kami among many—an encoding layer that transforms language into geometry so that higher-level intelligence can navigate constraint fields rather than guess from statistics."**

---

*End of Document*

## Related Concepts

- [[Geometric Semantic Encoding]] -- 8-bank semantic encoding with Hadamard-OTP vectors
- [[Orthogonal Ternary Projection]] -- Ternary encoding with informational zeros
- [[Society of Mind]] -- Winston/Minsky architecture for agent-based cognition
