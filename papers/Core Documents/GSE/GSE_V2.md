---
tags: [paper, reference]
type: reference
stream: semantic-ai
concepts: [Geometric Semantic Encoding, Orthogonal Ternary Projection, Multi-Scale Lens Architecture]
---

# GSE Full System Architecture Refactor

## Overview

Complete replacement of the current GSE architecture with a geometrically-optimized encoding system featuring:
1. Redesigned primitive set with collapsed antonym dimensions
2. Hierarchical ordinal modifiers (not arbitrary scalars)
3. Length-normalized D/N sentence encoding
4. Merkle tree-structured lexicon
5. Scale-specific learning networks

**Migration Strategy**: Clean break - archive old code, implement new architecture from scratch.

---

## Phase 1: Primitive System Redesign

### 1.1 Core Architecture

**8 Semantic Banks** (8192-D = 8 × 1024 dims each):
```
Bank 0: SUBSTANTIVES  - Entities and reference
Bank 1: QUANTITY      - Amount and cardinality (with HIERARCHY)
Bank 2: EVALUATORS    - Value and magnitude judgments (BIPOLAR)
Bank 3: MENTAL        - Cognitive and perceptual states
Bank 4: ACTION        - Events, states, and existence
Bank 5: TEMPORAL      - Time relations and duration (BIPOLAR)
Bank 6: SPATIAL       - Location and spatial relations (BIPOLAR)
Bank 7: LOGICAL       - Modality, causation, and HIERARCHY markers
```

### 1.2 True Antonym Pairs (Collapsed as +1/-1 in same dimension)

| Dimension Name | Positive (+1) | Negative (-1) | Bank |
|----------------|---------------|---------------|------|
| EVALUATION     | GOOD          | BAD           | 2    |
| SIZE           | BIG           | SMALL         | 2    |
| DURATION       | LONG_TIME     | SHORT_TIME    | 5    |
| TEMPORAL_ORDER | BEFORE        | AFTER         | 5    |
| VERTICAL       | ABOVE         | BELOW         | 6    |
| DISTANCE       | FAR           | NEAR          | 6    |
| CONTAINMENT    | OUTSIDE       | INSIDE        | 6    |
| IDENTITY       | SAME          | OTHER         | 0    |
| TRUTH          | TRUE          | FALSE         | 7    |
| TEMPORAL_REF   | THEN          | NOW           | 5    |

**REMOVED**: LIVE/DIE (aspectual mismatch - DIE is punctual, LIVE is stative)
**ADDED**: TRUE/FALSE, INSIDE/OUTSIDE, NOW/THEN, SAME/OTHER

### 1.3 Hierarchical Quantity Encoding

Instead of arbitrary scalar multipliers, use **ordinal stacking** with a fixed hierarchy:

```
QUANTITY HIERARCHY (7 levels, middle-anchored):
──────────────────────────────────────────────
Level -3: NONE     = [−][−][−][QUANTITY]
Level -2: FEW      = [−][−][QUANTITY]
Level -1: SOME     = [−][QUANTITY]
Level  0: MIDDLE   = [QUANTITY]           ← Anchor point
Level +1: MORE     = [+][QUANTITY]
Level +2: MANY     = [+][+][QUANTITY]
Level +3: ALL      = [+][+][+][QUANTITY]

Encoding: Each [+] or [−] is a HIERARCHY MARKER primitive in Bank 7
```

**Implementation**:
- `QUANTITY` is the base primitive (Bank 1)
- `HIER_PLUS` (+1 in hierarchy dims) and `HIER_MINUS` (-1 in hierarchy dims)
- Stack additively: "most" = QUANTITY ⊕ HIER_PLUS ⊕ HIER_PLUS ⊕ HIER_PLUS

**Intensity Hierarchy** (for non-quantity modifiers):
```
INTENSITY HIERARCHY (5 levels):
──────────────────────────────
Level -2: BARELY   = [−][−][INTENSITY]
Level -1: SLIGHTLY = [−][INTENSITY]
Level  0: MODERATE = [INTENSITY]
Level +1: VERY     = [+][INTENSITY]
Level +2: EXTREMELY= [+][+][INTENSITY]
```

### 1.4 Redesigned Primitive Set (~45 primitives)

**Bank 0: SUBSTANTIVES (8)**
- I, YOU, SOMEONE, SOMETHING, PEOPLE, BODY, KIND, PART
- SAME/OTHER collapsed as bipolar IDENTITY dimension

**Bank 1: QUANTITY (3 base + hierarchy)**
- ONE, TWO, QUANTITY (base)
- Hierarchy encoding replaces SOME, ALL, MUCH, LITTLE, MORE

**Bank 2: EVALUATORS (2 bipolar)**
- EVALUATION (GOOD/BAD)
- SIZE (BIG/SMALL)

**Bank 3: MENTAL (6)**
- THINK, KNOW, WANT, FEEL, SEE, HEAR

**Bank 4: ACTION (8)**
- SAY, WORDS, DO, HAPPEN, MOVE, BE, HAVE, EXIST
- Removed: TRUE (→ Bank 7), LIVE/DIE (problematic)

**Bank 5: TEMPORAL (3 bipolar + 1)**
- TEMPORAL_ORDER (BEFORE/AFTER)
- DURATION (LONG_TIME/SHORT_TIME)
- TEMPORAL_REF (THEN/NOW)
- MOMENT (unipolar)

**Bank 6: SPATIAL (4 bipolar + 3)**
- VERTICAL (ABOVE/BELOW)
- DISTANCE (FAR/NEAR)
- CONTAINMENT (OUTSIDE/INSIDE)
- WHERE, HERE, SIDE, TOUCH (unipolar)

**Bank 7: LOGICAL (5 + hierarchy markers)**
- TRUTH (TRUE/FALSE bipolar)
- NOT, MAYBE, CAN, BECAUSE, IF
- HIER_PLUS, HIER_MINUS (hierarchy markers)
- INTENSITY (base for intensity hierarchy)

### 1.5 Files to Create/Modify

```
gse/
├── primitives_v2.py      # NEW: Redesigned primitive system
│   ├── SEMANTIC_BANKS    # 8 bank definitions
│   ├── BIPOLAR_DIMS      # 10 antonym pairs
│   ├── HIERARCHY_LEVELS  # Quantity + Intensity hierarchies
│   └── UNIPOLAR_PRIMS    # Non-antonym primitives
└── vectors_v2.py         # NEW: Hadamard encoding for new primitives
```

---

## Phase 2: Sentence Encoding Architecture

### 2.1 Length-Normalized D/N Encoding

**Core Formula**:
- D = 8192 total dimensions (fixed)
- N = word count in sentence (variable)
- Each word position gets D/N dimensions

**10 Syntactic Primitives in 3 Orthogonal Banks**:

```
Bank A: CORE STRUCTURE (40% of word dims)
────────────────────────────────────────
SYN_SUBJ    - Subject position
SYN_PRED    - Predicate position
SYN_OBJ     - Object position
SYN_COMPL   - Complement position

Bank B: MODIFICATION (30% of word dims)
───────────────────────────────────────
SYN_ADJ_MOD  - Adjectival modifier
SYN_ADV_MOD  - Adverbial modifier
SYN_DET      - Determiner position

Bank C: TAM FEATURES (30% of word dims)
───────────────────────────────────────
SYN_TENSE_PAST   - Past tense marker
SYN_ASPECT_PERF  - Perfect aspect marker
SYN_MOOD_INTER   - Interrogative mood marker
```

### 2.2 Stretching Algorithm for Non-Integer D/N

When D/N doesn't yield integers, use Gaussian projection:

```python
def stretch_to_dimensions(signal, target_start, target_end, D, sigma=0.5):
    """Project signal with Gaussian falloff to neighbors."""
    result = np.zeros(D)
    for i, val in enumerate(signal):
        target_pos = target_start + (i / len(signal)) * (target_end - target_start)
        left_dim = int(floor(target_pos))
        frac = target_pos - left_dim
        # Gaussian weights for neighbors
        left_weight = exp(-(frac**2) / (2 * sigma**2))
        right_weight = exp(-((1-frac)**2) / (2 * sigma**2))
        # Normalize and apply
        result[left_dim] += val * left_weight / (left_weight + right_weight)
        result[left_dim + 1] += val * right_weight / (left_weight + right_weight)
    return result
```

### 2.3 Metadata for Position Recovery

```python
@dataclass
class SentenceVectorMetadata:
    word_count: int                      # N
    total_magnitude: float               # sum(|v[i]|)
    per_position_magnitude: List[float]  # For position recovery
    bank_magnitudes: Dict[str, float]    # Per-bank signal strength
```

### 2.4 Files to Create

```
gse/
├── encoders/
│   └── sentence_structure_encoder.py  # NEW: D/N positional encoder
├── scales/
│   └── syntactic_structure.py         # NEW: 10 syntactic primitives
```

---

## Phase 3: Merkle Tree Lexicon

### 3.1 5-Level Tree Structure

```
Level 0: ROOT HASH (single node verifying entire lexicon)
    ↓
Level 1: BANK NODES (8 nodes - one per semantic bank)
    ↓
Level 2: PRIMITIVE FAMILY NODES (~15 families)
    ↓
Level 3: HUB PRIMITIVE NODES (24 hubs - bank representatives)
    ↓
Level 4: LEXEME LEAF NODES (18k+ entries)
```

### 3.2 Hard-Coded Polarity Format

Every lexeme decomposition explicitly encodes +1/0/-1 for EACH primitive:

```python
@dataclass
class LexemeLeafNode:
    lemma: str
    pos: str
    decomposition: List[Tuple[str, str, int]]  # (primitive, role, polarity)
    vector_positive: np.ndarray
    vector_negative: np.ndarray
    merkle_hash: str
```

### 3.3 Modified Bellman-Ford Routing

Exploits tree structure for O(47 + L/15) vs Dijkstra's O(L log L):

1. **Bank-level pruning**: Skip orthogonal banks (O(8))
2. **Family-level shortcuts**: Pre-computed centroids (O(15))
3. **Hub-level routing**: 24 representatives (O(24))
4. **Lexeme lookup**: Only in relevant families (O(L/15))

### 3.4 HDC Fuzzy Decomposition for New Words

```python
def decompose_new_word(word, pos, context_vector):
    """Decompose unknown word using HDC fuzzy match."""
    # 1. Route through Merkle tree to find nearest families
    # 2. Extract primitive activations from routes
    # 3. Infer roles using K-line patterns
    # 4. Determine polarities from alignment
    return [(primitive, role, polarity), ...]
```

### 3.5 Files to Create

```
gse/
├── merkle/
│   ├── __init__.py
│   ├── tree.py           # MerkleLexiconTree class
│   ├── nodes.py          # Node dataclasses
│   ├── hash_chain.py     # SHA-256 utilities
│   ├── router.py         # Modified Bellman-Ford
│   ├── decomposer.py     # HDC fuzzy decomposition
│   └── translator.py     # SQLite ↔ Merkle conversion
```

---

## Phase 4: Learning Network Architecture

### 4.1 Scale-Specific Networks

```
TEXT-SCALE NETWORK
──────────────────
Nodes: 12 text primitives (genre, register, domain)
Learns: "FORMAL + TECHNICAL → ACADEMIC"
Matrix: 12 × 12 = 144 weights

PARAGRAPH-SCALE NETWORK
───────────────────────
Nodes: 15 paragraph primitives (RST relations)
Learns: "CLAIM + EXAMPLE → EVIDENCE next"
Matrix: 15 × 15 = 225 weights

SENTENCE-SCALE NETWORK
──────────────────────
Nodes: 10 syntactic primitives (from Phase 2)
Learns: "SUBJECT(animate) + PREDICATE(mental) → OBJECT(prop)"
Matrix: 10 × 10 = 100 weights

WORD-SCALE NETWORK
──────────────────
Nodes: ~24 hub primitives (from Merkle tree Level 3)
Learns: "FEEL + EVALUATION(+) + INTENSITY(+) → 'ecstatic'"
Matrix: 24 × 24 = 576 weights
```

### 4.2 Orchestrator Network

```
ORCHESTRATOR NETWORK
────────────────────
Nodes: 36 routing nodes
- Scale routing (4): ROUTE_TEXT, ROUTE_PARA, ROUTE_SENT, ROUTE_WORD
- Task types (8): CLASSIFY, EXTRACT, COMPARE, GENERATE, etc.
- Confidence (4): HIGH, MEDIUM, LOW, AMBIGUOUS
- Combination (8): BUNDLE, BIND, PERMUTE, WEIGHT, etc.
- Error handling (4): RETRY, FALLBACK, ESCALATE, ACCEPT
- Context (8): PRIOR, POSTERIOR, RESET, CACHE_*, FREQUENCY, etc.
Matrix: 36 × 36 = 1,296 weights
```

### 4.3 Merkle ↔ Learning Bridge

The Merkle tree structure maps 1-1 to learning networks:
- Level 1 (Banks) → OrchestratorNetwork routing
- Level 2 (Families) → Cross-family affinity matrix
- Level 3 (Hubs) → WordScaleNetwork nodes
- Level 4 (Lexemes) → K-Line patterns

### 4.4 Files to Create/Modify

```
gse/
├── patterns/
│   ├── networks_v2.py     # NEW: Scale-specific networks
│   └── orchestrator.py    # NEW: Cross-scale coordination
├── merkle/
│   └── learning_bridge.py # NEW: Tree ↔ Network integration
```

---

## Phase 5: Implementation Order

### Step 1: Core Primitives & Vectors (Week 1)
1. Create `primitives_v2.py` with redesigned primitive set
2. Define BIPOLAR_DIMS for 10 antonym pairs
3. Implement HIERARCHY encoding for quantity/intensity
4. Create `vectors_v2.py` with Hadamard basis generation
5. Write tests verifying orthogonality and antonym cosine = -1.0

### Step 2: Merkle Tree Foundation (Week 2)
1. Create `merkle/nodes.py` with all node dataclasses
2. Create `merkle/hash_chain.py` for SHA-256 utilities
3. Create `merkle/tree.py` for tree construction
4. Create `merkle/translator.py` for SQLite migration
5. Migrate existing lexicon to Merkle format

### Step 3: Sentence Encoding (Week 3)
1. Create `scales/syntactic_structure.py` with 10 primitives
2. Create `encoders/sentence_structure_encoder.py` with D/N encoding
3. Implement stretching algorithm for non-integer boundaries
4. Write metadata encoding for position recovery
5. Test sentence topology comparison

### Step 4: Routing & Decomposition (Week 4)
1. Create `merkle/router.py` with modified Bellman-Ford
2. Create `merkle/decomposer.py` for HDC fuzzy match
3. Implement morphological hints for new words
4. Connect to existing parser (spaCy)
5. Test end-to-end word decomposition

### Step 5: Learning Networks (Week 5)
1. Create `patterns/networks_v2.py` with 4 scale networks
2. Create `patterns/orchestrator.py` for cross-scale routing
3. Create `merkle/learning_bridge.py` for tree integration
4. Implement Hebbian learning rules
5. Test pattern learning from training corpus

### Step 6: Integration & Cleanup (Week 6)
1. Create new `pipeline_v2.py` integrating all components
2. Archive old code to `gse/_archive/`
3. Update all imports and entry points
4. Run full test suite
5. Re-train on training corpus

---

## Key Design Decisions

| Decision | Choice | Rationale |
|----------|--------|-----------|
| Antonym encoding | +1/-1 same dimension | Perfect geometric opposition |
| Modifier encoding | Ordinal hierarchy stacking | No arbitrary multipliers, ternary-aligned |
| Sentence encoding | D/N per word | Exact position recovery, full D utilization |
| Migration | Clean break | Simpler codebase, no backward compat cruft |
| Lexicon structure | Merkle tree | O(log N) verification, semantic routing |

---

## Files Summary

### New Files (18)
```
gse/
├── primitives_v2.py
├── vectors_v2.py
├── pipeline_v2.py
├── encoders/
│   └── sentence_structure_encoder.py
├── scales/
│   └── syntactic_structure.py
├── merkle/
│   ├── __init__.py
│   ├── tree.py
│   ├── nodes.py
│   ├── hash_chain.py
│   ├── router.py
│   ├── decomposer.py
│   ├── translator.py
│   └── learning_bridge.py
└── patterns/
    ├── networks_v2.py
    └── orchestrator.py
```

### Archived Files
```
gse/_archive/
├── primitives.py
├── vectors.py
├── pipeline.py
├── lexicon_generator.py
├── cascade.py
├── encoders/sentence_encoder.py
├── scales/lexical.py
├── scales/syntactic.py
└── patterns/compound_network.py
```

---

## Success Criteria

1. **Antonym Test**: cos(GOOD, BAD) = -1.0, cos(BIG, SMALL) = -1.0, etc.
2. **Hierarchy Test**: cos(MANY, SOME) > cos(MANY, FEW) > cos(MANY, NONE)
3. **Sentence Test**: Position recovery exact for N ≤ 30 words
4. **Merkle Test**: Root hash changes iff lexeme content changes
5. **Routing Test**: 100x speedup over naive lexicon scan
6. **Learning Test**: Networks converge on training corpus patterns

## Related Concepts

- [[Geometric Semantic Encoding]] -- 8-bank Hadamard-OTP architecture
- [[Orthogonal Ternary Projection]] -- Bipolar antonym encoding in ternary space
- [[Multi-Scale Lens Architecture]] -- Scale-specific learning networks
