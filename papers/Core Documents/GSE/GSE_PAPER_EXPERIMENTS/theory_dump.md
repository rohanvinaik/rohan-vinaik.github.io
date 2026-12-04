---
tags: [paper, reference]
type: reference
stream: semantic-ai
concepts: [Geometric Semantic Encoding, Orthogonal Ternary Projection, Society of Mind, Multi-Scale Lens Architecture]
---

# GSE Full Theory Dump

## Abstract

This document presents the complete system architecture for **Geometric Frame Semantics (GFS)**, a framework for encoding natural language meaning as computable geometric structure. GFS implements the theoretical foundations described in the companion theory document through a modular architecture consisting of: (1) a ternary polarity encoding layer that distinguishes synonymy, antonymy, and unrelatedness; (2) a primitive pattern network that learns compound activation patterns from decomposition corpora; (3) a hierarchical semantic graph with primitives as the bottleneck layer; (4) multi-scale encoders for lexical, syntactic, discourse, and textual structure; and (5) an orchestration layer that routes between complementary mechanisms and handles collision when they disagree.

The architecture enforces critical constraints: no string matching for semantic detection (all semantics via vector similarity), learning from corpus structure rather than gradient descent training, graceful degradation returning "ambiguous" rather than guessing, and constraint compression that reduces the problem space before expensive HDC computation.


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


### 2.5 Graceful Degradation

The system may return "ambiguous" rather than guessing:

```python
class DisambiguationResult:
    interpretation: Optional[SenseSelection]
    confidence: float
    is_ambiguous: bool
    alternatives: List[SenseSelection]  # If ambiguous
```

### 4.2 Canonicalization Function

```python
def canonicalize_decomposition(decomp: List[Tuple]) -> List[PrimitiveActivation]:
    """
    Convert decomposition to canonical polarity form.
    
    Ensures antonyms share the same primitive with opposite polarity:
    - "happy" → [(GOOD, evaluation, +1), (FEEL, experiencer, +1), ...]
    - "sad"   → [(GOOD, evaluation, -1), (FEEL, experiencer, +1), ...]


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


### 10.1 Merkle-Based Caching

```python
class MerkleNavigator:
    """
    Content-addressable cache for navigation state.
    
    Key insight: Once a prompt has been resolved, the Merkle tree 
    can be stored as limited context. Further prompts in line with
    that context have pre-computed graph traversal maps.
    """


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






### 4.1 The Hierarchy of Semantic Similarity

Based on our empirical findings, we propose a hierarchy of similarity levels:

```
                    HIERARCHY OF SEMANTIC SIMILARITY
    ═══════════════════════════════════════════════════════════

    LEVEL 5: PRAGMATIC SIMILARITY
             "Does this achieve the same communicative goal?"
             Example: "Close the door" ≈ "It's cold in here"
             Measure: Effect on listener behavior/understanding

    ─────────────────────────────────────────────────────────────

    LEVEL 4: PROPOSITIONAL SIMILARITY
             "Do these make the same truth claims about the world?"
             Example: "The cat is big" ≈ "The feline is large"
             Measure: Shared truth conditions / logical entailment

    ─────────────────────────────────────────────────────────────

    LEVEL 3: CONCEPTUAL SIMILARITY
             "Do these refer to the same entities/concepts?"
             Example: "cat" ≈ "feline" ≈ "Felis catus"
             Measure: Reference overlap / ontological mapping

    ─────────────────────────────────────────────────────────────

    LEVEL 2: LEXICAL-COMPOSITIONAL SIMILARITY  ← GSE MEASURES HERE
             "Do these use the same words/primitives?"
             Example: "The cat sat" ≈ "The cat sat"
             Measure: Primitive decomposition overlap

    ─────────────────────────────────────────────────────────────

    LEVEL 1: ORTHOGRAPHIC SIMILARITY
             "Do these look the same as character strings?"
             Example: "cat" ≈ "cat" (but ≠ "kat")
             Measure: Edit distance / character overlap

    ═══════════════════════════════════════════════════════════
```

### 4.2 What GSE Actually Measures

GSE operates at **Level 2: Lexical-Compositional Similarity**. This means:

| GSE Measures | GSE Does NOT Measure |
|--------------|---------------------|
| Same words used | Same meaning expressed |
| Same primitives activated | Same truth conditions |
| Same compositional structure | Same referents |
| Same semantic bank distribution | Same communicative intent |

This is not a flaw—it is a precise characterization of what the architecture computes.


### 4.3 The Primitive Decomposition Problem

The synonym sensitivity arises from how words map to primitives:

```
HYPOTHETICAL PRIMITIVE DECOMPOSITIONS
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

"happy"  → [FEEL, GOOD]
"joyful" → [FEEL, GOOD, VERY, INTENSE]

Despite both meaning "positive emotional state", they have different
primitive compositions, leading to low similarity scores.

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

"gradual" → [TIME, PART, MOVE, SLOW]
"slow"    → [MOVE, TIME, NOT, VERY, FAST]

Both indicate reduced speed/rate, but different decomposition paths
lead to near-zero similarity.

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━


## 5. Toward Numerical Semantics

### 5.1 Definition

**Numerical Semantics** (or *Computational Semantics*, *Felific Encoding*) is the study of how to assign numerical representations to linguistic expressions such that mathematical operations on those representations correspond to semantic relationships.

More formally:

> Let L be a natural language, S be the space of meanings, and V be a vector space.
>
> A **numerical semantic encoding** is a function φ: L → V such that for meaningful
> semantic relations R ⊆ S × S, there exist computable functions f: V × V → ℝ
> where f(φ(a), φ(b)) correlates with R(meaning(a), meaning(b)).

### 5.2 The Multi-Dimensional Similarity Vector

Rather than a single similarity score, we propose a **similarity vector**:

```
S(a, b) = [S_lex, S_prop, S_concept, S_struct, S_pragmatic]

Where:
  S_lex      = Lexical-compositional similarity (GSE)
  S_prop     = Propositional similarity (truth conditions)
  S_concept  = Conceptual similarity (reference overlap)
  S_struct   = Structural similarity (syntactic/logical form)
  S_pragmatic = Pragmatic similarity (communicative function)
```

### 5.3 Computable vs Non-Computable Aspects

| Aspect | Computability | Current Approach | Challenge |
|--------|---------------|------------------|-----------|
| S_lex | **Fully Computable** | GSE with primitives | Lexicon completeness |
| S_struct | **Computable** | Parse tree comparison | Syntactic ambiguity |
| S_concept | **Partially Computable** | Named entity recognition, ontology mapping | Reference resolution |
| S_prop | **Partially Computable** | Logical form extraction, entailment checking | Implicit reasoning |
| S_pragmatic | **Difficult** | Discourse modeling, intent classification | Context dependence |

### 5.4 The Grounding Problem

A fundamental challenge: how do we verify that our numerical representations correspond to "real" meaning?

**Proposed Grounding Criteria:**

1. **Behavioral Equivalence**: If S(a,b) is high, systems should treat a and b equivalently
2. **Inferential Validity**: If a entails b, then operations on φ(a) should yield φ(b)
3. **Communicative Success**: High-similarity expressions should be interchangeable in dialogue
4. **Truth Preservation**: Propositionally equivalent statements should be recognizable


## 8. Philosophical Implications

### 8.1 The Symbol Grounding Problem

Our findings relate to the classic symbol grounding problem: how do symbols acquire meaning?

GSE's answer is **compositional grounding**: meaning comes from decomposition into primitives, which are themselves grounded in:

1. **Cross-linguistic universality**: NSM primes appear in all human languages
2. **Cognitive primitives**: They correspond to basic cognitive categories
3. **Relational structure**: Meaning emerges from how primitives combine

But this is only *lexical* grounding. *Propositional* and *referential* grounding require additional mechanisms.

### 8.2 The Chinese Room Revisited

Searle's Chinese Room argument asks: can symbol manipulation constitute understanding?


### 8.3 Meaning as Multi-Dimensional

Perhaps the deepest implication: **meaning is not a single quantity**.

There is no scalar "meaning score" that captures everything. Instead, meaning is a multi-dimensional construct with:

- Lexical dimensions (word choice)
- Propositional dimensions (truth claims)
- Referential dimensions (what is talked about)
- Structural dimensions (how it's organized)
- Pragmatic dimensions (what it's trying to do)

Different applications may weight these differently. Information retrieval cares about conceptual similarity. Logic cares about propositional similarity. Translation cares about pragmatic similarity.


### 9.3 Future Distillation Strategy

```
ENHANCED DISTILLATION PIPELINE
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

1. Generate teacher responses (current approach)

2. Compute multi-dimensional similarity:
   - S_lex: GSE similarity (what we have)
   - S_prop: Propositional overlap (new)
   - S_concept: Entity overlap (new)

3. Classify collisions by dimension:
   - Lexical disagreement only → Style difference
   - Propositional disagreement → Semantic disagreement
   - Conceptual disagreement → Topic drift

4. Weight samples for training:
   - High propositional agreement → Standard weight
   - High lexical agreement → May indicate overfitting
   - High diversity → Valuable for generalization

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

## 10. Open Questions and Future Work

### 10.1 Theoretical Questions

1. **Primitive Completeness**: Are 62 NSM primes sufficient to capture all meaning?
2. **Compositional Limits**: What meanings cannot be composed from primitives?
3. **Cross-Modal Semantics**: Can the same framework handle images, sounds, actions?
4. **Temporal Semantics**: How do we encode meaning change over time?

### 10.2 Engineering Questions

1. **Synonym Detection**: How do we automatically identify synonym clusters?
2. **Propositional Extraction**: Can we reliably extract truth claims from text?
3. **Context Integration**: How do we incorporate discourse context?
4. **Scalability**: Can this approach scale to massive corpora?

### 10.3 Validation Questions

1. **Human Alignment**: Do our similarity scores match human judgments?
2. **Task Performance**: Does better similarity improve downstream tasks?
3. **Cross-Linguistic**: Does the framework transfer across languages?
4. **Edge Cases**: How do we handle metaphor, irony, ambiguity?

---


## 11. Extended Experiment: HuggingFace Models and Architecture Effects

### 11.1 Motivation

The initial experiment used only Ollama-hosted models. To test whether our findings generalize across different model architectures and training approaches, we conducted a second experiment including:

- **Cerebrum-1.0-7b**: A HuggingFace model explicitly trained for chain-of-thought reasoning using targeted RLHF
- **General Ollama models**: qwen2.5:7b, phi3:3.8b, mistral:7b, llama3.1:8b
- **Specialist Ollama models**: deepseek-r1:7b (reasoning), deepseek-coder:6.7b (code)

Note: rwkv7-world (RNN architecture) could not be loaded due to missing dependencies. MPT-7B-StoryWriter and Qwen3-8B-Drama-Thinking were excluded for similar technical reasons.

### 11.2 Key Finding: Training Objective Shapes Lexical Distribution

```
CROSS-TYPE SIMILARITY ANALYSIS
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

  ollama_reasoning vs hf_reasoning    0.360  ████████████████████
  ollama_general vs hf_reasoning      0.299  ████████████████
  ollama_general vs ollama_reasoning  0.265  ██████████████
  ollama_general vs ollama_general    0.247  █████████████
  ollama_code vs hf_reasoning         0.227  ████████████
  ollama_reasoning vs ollama_code     0.184  ██████████
  ollama_general vs ollama_code       0.181  █████████

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

**Critical Discovery**: Models trained for similar objectives produce more lexically similar outputs.

- Reasoning models (Cerebrum + deepseek-r1) show the **highest** mutual similarity (0.360)
- Code specialists show the **lowest** similarity to other types (~0.18)
- This suggests GSE similarity partly reflects **training distribution similarity**

### 11.3 Cerebrum Analysis

Cerebrum-1.0-7b's similarity to each Ollama model:

| Model | Avg Similarity | Interpretation |
|-------|---------------|----------------|
| deepseek-r1:7b | 0.360 | Both reasoning-trained → lexical convergence |
| llama3.1:8b | 0.355 | Similar vocabulary to general model |
| mistral:7b | 0.325 | Moderate overlap |
| qwen2.5:7b | 0.264 | Lower overlap |
| phi3:3.8b | 0.254 | Lower overlap |
| deepseek-coder:6.7b | 0.227 | Code specialist → least overlap |

### 11.4 Domain-Specific Patterns

```
SIMILARITY BY PROMPT TYPE
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

  code            0.520  ██████████████████████████████████
  abstract        0.288  ███████████████████
  sequence        0.263  █████████████████
  verification    0.249  ████████████████
  narrative       0.207  █████████████
  math            0.149  █████████
  comparison      0.132  ████████

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

**Observations**:
- **Code prompts** show highest agreement (0.520) - constrained vocabulary (def, return, if, etc.)
- **Math prompts** show lowest agreement (0.149) - many equivalent ways to express calculations
- **Narrative prompts** show low agreement (0.207) - creative tasks allow maximal lexical diversity

### 11.5 Theoretical Implications

This experiment reveals a crucial refinement to our theory:

**GSE similarity measures THREE overlapping phenomena:**

1. **Lexical-compositional overlap**: Same words → same primitives → high similarity
2. **Training distribution overlap**: Similar training → similar vocabulary → higher similarity
3. **Task constraint level**: More constrained tasks → less vocabulary choice → higher similarity

The finding that reasoning-trained models (Cerebrum, deepseek-r1) cluster together lexically suggests that:

- Training objective is a strong predictor of vocabulary distribution
- "Destructive collisions" between model types may reflect **training bias divergence**, not semantic disagreement
- A model's "writing style" is shaped by what it was trained to do

## Related Concepts

- [[Geometric Semantic Encoding]] -- Full GFS architecture with multi-scale encoders
- [[Orthogonal Ternary Projection]] -- Ternary polarity encoding layer
- [[Society of Mind]] -- Orchestration layer routing between mechanisms
- [[Multi-Scale Lens Architecture]] -- Lexical, syntactic, discourse, and textual encoders


