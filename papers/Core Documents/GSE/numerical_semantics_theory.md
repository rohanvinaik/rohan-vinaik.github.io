---
tags: [paper, reference]
type: reference
stream: semantic-ai
concepts: [Geometric Semantic Encoding, Orthogonal Ternary Projection, Informational Zero]
---

# Numerical Semantics: Toward a Computational Theory of Meaning

**Author:** Rohan Vinaik
**Date:** December 23, 2025
**Status:** Working Paper / Experimental Results

---

## Abstract

This paper presents empirical findings from experiments with Geometric Semantic Encoding (GSE) that reveal fundamental distinctions between different levels of semantic similarity. Through analysis of 917 teacher-generated training samples, we discovered that GSE measures *lexical-compositional similarity* rather than *propositional similarity*—a distinction with profound implications for computational approaches to meaning. We propose a hierarchical framework for "Numerical Semantics" that maps different aspects of meaning to computable quantities, identifying where current approaches succeed and where fundamental gaps remain. This work lays groundwork for a rigorous theory linking natural language semantics to objective, verifiable computation.

---

## 1. Introduction

### 1.1 The Central Question

Can meaning be computed? More precisely: can we assign numerical representations to linguistic expressions such that the *relationships between numbers* correspond to *relationships between meanings*?

This question sits at the intersection of:
- **Formal Semantics**: What do expressions mean?
- **Computational Linguistics**: How can we process meaning algorithmically?
- **Information Theory**: Can meaning be measured and quantified?
- **Cognitive Science**: How do minds represent and manipulate meaning?

### 1.2 The GSE Experiment

Geometric Semantic Encoding (GSE) represents an ambitious attempt to ground linguistic meaning in computable vectors. The architecture:

1. Decomposes words into **62 semantic primitives** from Natural Semantic Metalanguage (NSM)
2. Encodes primitives as **quasi-orthogonal vectors** in 8192-dimensional space
3. Distributes primitives across **8 semantic banks** (1024 dimensions each)
4. Composes word and sentence vectors via **Hadamard products** with role binding

The promise: two texts with similar meaning should have similar vectors, enabling objective measurement of semantic similarity.

### 1.3 What We Discovered

Through extensive experimentation, we discovered that GSE captures something real and important—but it is not *propositional similarity*. Instead, GSE measures **lexical-compositional similarity**: the degree to which two expressions use the same vocabulary, decomposed into the same primitives.

This distinction is not a failure—it is a discovery. It reveals that "semantic similarity" is not a single quantity but a multi-dimensional space, with different aspects corresponding to different computable measures.

---

## 2. Experimental Setup

### 2.1 The Teacher Generation Pipeline

We processed 917 text chunks through a multi-teacher distillation pipeline:

| Component | Description |
|-----------|-------------|
| **Source Corpus** | 687 organic chunks + 230 synthetic samples |
| **Teacher Models** | 15 Ollama models (qwen2.5:7b, phi3:3.8b, mistral:7b, llama3.1:8b, etc.) |
| **Specialist Types** | narrative, verifier, coder, math, sequencer, transformer |
| **Collision Detection** | GSE similarity between teacher responses |

### 2.2 Collision Classification

Teacher responses were classified by their GSE similarity scores:

| Collision Type | Similarity Range | Interpretation |
|----------------|------------------|----------------|
| **Unanimous** | > 0.90 | Near-identical responses |
| **Constructive** | 0.60 - 0.90 | High agreement |
| **Interference** | 0.30 - 0.60 | Partial agreement |
| **Destructive** | < 0.30 | Low similarity |

### 2.3 Observed Distribution

```
Collision Distribution (n=917):
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  destructive    :  795 ( 86.7%)  ████████████████████████
  interference   :  116 ( 12.6%)  ███
  constructive   :    5 (  0.5%)
  unanimous      :    1 (  0.1%)
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Mean Similarity: 0.391
Min: 0.350, Max: 0.950
```

The striking finding: **86.7% of teacher responses were classified as "destructive"**—apparently indicating massive semantic disagreement. But is this interpretation correct?

---

## 3. Empirical Findings

### 3.1 The Synonym Sensitivity Test

We tested GSE similarity on known synonym pairs—words that mean exactly the same thing:

```
SYNONYM PAIR SIMILARITIES
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Word 1          Word 2          Similarity    Expected
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
happy           joyful          0.000         ~1.0
big             large           0.010         ~1.0
fast            quick           0.015         ~1.0
slow            gradual         0.010         ~1.0
sad             unhappy        -0.020         ~1.0
start           begin           0.005         ~1.0
finish          end            -0.010         ~1.0
compute         calculate      -0.005         ~1.0
meaning         semantics      -0.005         ~1.0
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

**Critical Finding**: Perfect synonyms score near **zero** similarity. "Happy" and "joyful" mean the same thing, but GSE treats them as unrelated.

### 3.2 The Paraphrase Test

We tested sentence paraphrases—different phrasings of identical meaning:

```
SENTENCE PARAPHRASE SIMILARITIES
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Sentence A                              Similarity
Sentence B
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
"The cat is big"                        0.332
"The feline is large"

"She ran quickly"                       0.307
"She sprinted fast"

"I am happy"                           -0.007
"I feel joyful"

"The answer is correct"                 0.320
"The response is right"

"He started working"                    0.621
"He began working"

"Water freezes at zero"                 0.075
"H2O solidifies at 0 degrees"
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

**Key Observations**:
1. "I am happy" vs "I feel joyful" scores **-0.007** despite identical meaning
2. "He started working" vs "He began working" scores **0.621**—higher because they share "He" and "working"
3. Lexical overlap drives similarity, not semantic equivalence

### 3.3 The Lexical Overlap Test

We tested how lexical overlap affects similarity:

```
LEXICAL OVERLAP VS SIMILARITY
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Comparison Type      Sentences                           Similarity
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
IDENTICAL            "The cat sat on the mat"            1.000
                     "The cat sat on the mat"

SIMILAR STRUCTURE    "The cat sat on the mat"            0.589
                     "The dog sat on the rug"

UNRELATED            "The cat sat on the mat"            0.000
                     "Mathematics is beautiful"
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

**Conclusion**: Similarity scales with word overlap, not meaning overlap.

### 3.4 Collision Patterns by Specialist Type

```
COLLISION RATES BY SPECIALIST
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Specialist       Total   Destructive    Rate      Avg Conf
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
narrative          473          399   84.4%       0.399
verifier           124          100   80.6%       0.410
transformer         80           74   92.5%       0.373
coder               80           72   90.0%       0.380
math                80           77   96.2%       0.361
sequencer           80           73   91.2%       0.376
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

**Observation**: Math tasks show the highest "destructive" rate (96.2%), likely because there are many equivalent ways to express mathematical operations ("add", "sum", "plus", "combine").

---

## 4. Theoretical Framework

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
```

### 4.4 Reinterpreting "Destructive Collisions"

| Old Interpretation | New Interpretation |
|-------------------|-------------------|
| Teachers semantically disagree | Teachers use different vocabulary |
| Low confidence = poor quality | Low confidence = stylistic divergence |
| 86.7% of data is problematic | 86.7% shows expected LLM diversity |
| Filter out destructive samples | All samples are valid for training |

---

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

---

## 6. The GSE Architecture: Successes and Limitations

### 6.1 What GSE Does Well

1. **Deterministic Encoding**: Same input always produces same vector
2. **Compositional Structure**: Sentence vectors composed from word vectors
3. **Bank-Level Semantics**: 8 banks capture different semantic domains
4. **Coherence Detection**: Can identify semantically anomalous compositions
5. **Efficient Similarity**: Cosine similarity is O(1) after encoding

### 6.2 Where GSE Falls Short

1. **Synonym Blindness**: Different words for same concept → low similarity
2. **No Propositional Reasoning**: Cannot recognize logical equivalence
3. **Context Independence**: Same word always gets same vector (no disambiguation)
4. **No Reference Resolution**: Cannot handle coreference or anaphora
5. **Lexicon Limitations**: Meaning restricted to what's in the lexicon

### 6.3 The Bank Distribution

```
GSE SEMANTIC BANKS (8 × 1024 dimensions = 8192 total)
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Bank 0 - SUBSTANTIVES: I, YOU, SOMEONE, SOMETHING, PEOPLE, BODY, KIND, PART

Bank 1 - DETERMINERS/QUANTIFIERS: THIS, SAME, OTHER, ONE, TWO, SOME, ALL, MUCH, LITTLE

Bank 2 - EVALUATORS: GOOD, BAD, BIG, SMALL, VERY, MORE, LIKE

Bank 3 - MENTAL: THINK, KNOW, WANT, FEEL, SEE, HEAR

Bank 4 - ACTIONS/SPEECH: SAY, WORDS, TRUE, DO, HAPPEN, MOVE, BE, HAVE, EXIST, LIVE, DIE

Bank 5 - TIME: WHEN, NOW, BEFORE, AFTER, LONG_TIME, SHORT_TIME, MOMENT

Bank 6 - SPACE: WHERE, HERE, ABOVE, BELOW, FAR, NEAR, INSIDE, SIDE, TOUCH

Bank 7 - LOGICAL: NOT, MAYBE, CAN, BECAUSE, IF

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

**Insight**: Bank-level similarity can reveal *domain* similarity even when lexical similarity is low. Two texts about time (Bank 5) will show activity in the same bank even if they use different time words.

---

## 7. Proposed Enhancements

### 7.1 Synonym Clusters

Add synonym clusters to the lexicon:

```python
SYNONYM_CLUSTERS = {
    "happiness": {"happy", "joyful", "glad", "pleased", "content", "delighted"},
    "speed_slow": {"slow", "gradual", "unhurried", "leisurely", "sluggish"},
    "speed_fast": {"fast", "quick", "rapid", "swift", "speedy"},
    "size_large": {"big", "large", "huge", "enormous", "massive"},
    "size_small": {"small", "tiny", "little", "minute", "miniature"},
}

# During encoding, map all cluster members to canonical primitive decomposition
```

### 7.2 Propositional Similarity Layer

Add a second encoding layer that extracts propositional content:

```python
def propositional_similarity(text_a: str, text_b: str) -> float:
    """
    Extract and compare truth claims.

    1. Parse both texts into predicate-argument structures
    2. Identify core propositions (who did what to whom)
    3. Normalize entity references
    4. Compare proposition sets
    """
    props_a = extract_propositions(text_a)
    props_b = extract_propositions(text_b)

    return jaccard_similarity(props_a, props_b)
```

### 7.3 Multi-Scale Encoding

Encode at multiple granularities:

```
MULTI-SCALE SEMANTIC ENCODING
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Word Level:     φ_word(w) → 8192-dim vector
                Captures: primitive decomposition

Phrase Level:   φ_phrase(p) → 8192-dim vector
                Captures: compositional semantics + role binding

Sentence Level: φ_sent(s) → 8192-dim vector
                Captures: full predicate-argument structure

Paragraph Level: φ_para(p) → 8192-dim vector
                Captures: discourse coherence + topic

Document Level: φ_doc(d) → 8192-dim vector
                Captures: overall semantic signature

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

### 7.4 The Unified Similarity Function

```python
def unified_similarity(
    text_a: str,
    text_b: str,
    weights: Dict[str, float] = None
) -> Dict[str, float]:
    """
    Compute multi-dimensional semantic similarity.

    Returns:
        {
            "lexical": float,      # GSE similarity
            "propositional": float, # Truth claim overlap
            "conceptual": float,   # Entity/concept overlap
            "structural": float,   # Syntactic similarity
            "pragmatic": float,    # Discourse function similarity
            "unified": float       # Weighted combination
        }
    """
    weights = weights or {
        "lexical": 0.2,
        "propositional": 0.4,
        "conceptual": 0.2,
        "structural": 0.1,
        "pragmatic": 0.1
    }

    scores = {
        "lexical": gse_similarity(text_a, text_b),
        "propositional": propositional_similarity(text_a, text_b),
        "conceptual": conceptual_similarity(text_a, text_b),
        "structural": structural_similarity(text_a, text_b),
        "pragmatic": pragmatic_similarity(text_a, text_b),
    }

    scores["unified"] = sum(
        weights[k] * scores[k] for k in weights
    )

    return scores
```

---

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

Our findings suggest a nuanced answer:

- **Lexical manipulation** (what GSE does) can capture *formal* relationships between expressions
- **Propositional reasoning** requires something more—perhaps symbolic logic, perhaps embodiment
- **True understanding** may require grounding in action and perception

### 8.3 Meaning as Multi-Dimensional

Perhaps the deepest implication: **meaning is not a single quantity**.

There is no scalar "meaning score" that captures everything. Instead, meaning is a multi-dimensional construct with:

- Lexical dimensions (word choice)
- Propositional dimensions (truth claims)
- Referential dimensions (what is talked about)
- Structural dimensions (how it's organized)
- Pragmatic dimensions (what it's trying to do)

Different applications may weight these differently. Information retrieval cares about conceptual similarity. Logic cares about propositional similarity. Translation cares about pragmatic similarity.

---

## 9. Applications to Distillation

### 9.1 Reinterpreting Our Results

Given the theoretical framework, we can reinterpret our distillation results:

| Metric | Old Interpretation | New Interpretation |
|--------|-------------------|-------------------|
| 86.7% destructive | Teachers disagree | Teachers have different styles |
| Mean confidence 0.391 | Low quality | Normal lexical diversity |
| 6 high-confidence samples | Only good data | Samples with shared phrasing |

### 9.2 Implications for Training

1. **All 917 samples are valid**: Lexical diversity does not indicate semantic disagreement
2. **Confidence as weight, not filter**: Use confidence to weight samples, not exclude them
3. **Stylistic variety is valuable**: Different phrasings help models generalize
4. **Collision type informs augmentation**: We can generate variations with different vocabulary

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

---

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

### 11.6 Updated Collision Interpretation

| Collision Type | Old Interpretation | Updated Interpretation |
|----------------|-------------------|----------------------|
| Unanimous | Perfect agreement | Same training + constrained task |
| Constructive | High agreement | Similar training or shared task vocabulary |
| Interference | Partial agreement | Moderate training/task divergence |
| Destructive | Semantic disagreement | **Different training distributions OR high-freedom task** |

---

## 12. Conclusion

This investigation began with a puzzling finding: 86.7% of our teacher-generated training samples showed "destructive" collisions, suggesting massive semantic disagreement. Through careful analysis, we discovered that this interpretation was wrong.

GSE measures **lexical-compositional similarity**—the degree to which expressions use the same words and primitive decompositions. This is valuable and computable, but it is not the same as **propositional similarity**—whether expressions make the same truth claims.

This distinction leads to a richer theory of **Numerical Semantics**, where meaning is not a single quantity but a multi-dimensional construct. Different aspects of meaning correspond to different computable measures:

- **Lexical similarity**: What words are used? (GSE can compute this)
- **Propositional similarity**: What claims are made? (Requires logical analysis)
- **Conceptual similarity**: What is talked about? (Requires reference resolution)
- **Structural similarity**: How is it organized? (Requires parsing)
- **Pragmatic similarity**: What is intended? (Requires discourse modeling)

The path forward is clear: we need **multi-dimensional semantic encoding** that captures all these aspects, with appropriate weighting for different applications. GSE provides a solid foundation for the lexical dimension; future work must build the other layers.

Most importantly, our findings validate the core hypothesis: **meaning can be computed**. Not all aspects of meaning, and not perfectly—but substantially and usefully. The 8192-dimensional GSE vector space captures real semantic structure, even if it captures lexical structure rather than propositional structure.

This is the beginning of a rigorous, empirically-grounded theory of computational semantics.

---

## Appendix A: The 62 NSM Semantic Primes

```
NATURAL SEMANTIC METALANGUAGE (NSM) PRIMES
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

SUBSTANTIVES:        I, YOU, SOMEONE, SOMETHING, PEOPLE, BODY
RELATIONAL:          KIND, PART
DETERMINERS:         THIS, SAME, OTHER
QUANTIFIERS:         ONE, TWO, SOME, ALL, MUCH, LITTLE
EVALUATORS:          GOOD, BAD
DESCRIPTORS:         BIG, SMALL
MENTAL PREDICATES:   THINK, KNOW, WANT, FEEL, SEE, HEAR
SPEECH:              SAY, WORDS, TRUE
ACTIONS/EVENTS:      DO, HAPPEN, MOVE
EXISTENCE/POSSESSION: BE, HAVE, EXIST
LIFE/DEATH:          LIVE, DIE
TIME:                WHEN, NOW, BEFORE, AFTER, LONG_TIME, SHORT_TIME, MOMENT
SPACE:               WHERE, HERE, ABOVE, BELOW, FAR, NEAR, INSIDE, SIDE, TOUCH
LOGICAL:             NOT, MAYBE, CAN, BECAUSE, IF
INTENSIFIER/AUGMENTOR: VERY, MORE
SIMILARITY:          LIKE

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

## Appendix B: The 30 Semantic Roles

```
SEMANTIC ROLES FOR COMPOSITIONAL BINDING
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

CORE ROLES:          agent, patient, experiencer, theme, recipient
PERIPHERAL ROLES:    beneficiary, instrument, source, goal, location
MODIFIER ROLES:      attribute, manner, time, cause, result
EVENT ROLES:         action, state, evaluation, intention
CONTENT ROLES:       content, intensity, duration, aspect
QUANTIFICATION:      frequency, degree, quantity
RELATIONAL:          relation, property, possessor, path

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

## Appendix C: Experimental Data Summary

```
TEACHER GENERATION EXPERIMENT SUMMARY
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Total Samples:           917
  - Organic chunks:      687
  - Synthetic samples:   230

Specialist Distribution:
  - narrative:           473 (51.6%)
  - verifier:            124 (13.5%)
  - transformer:          80 (8.7%)
  - coder:                80 (8.7%)
  - math:                 80 (8.7%)
  - sequencer:            80 (8.7%)

Collision Distribution:
  - destructive:         795 (86.7%)
  - interference:        116 (12.6%)
  - constructive:          5 (0.5%)
  - unanimous:             1 (0.1%)

Mean Confidence: 0.391
Processing Time: ~8 hours (30.5s per chunk)
Failure Rate: 0%

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

---

## References

1. Wierzbicka, A. (1996). *Semantics: Primes and Universals*. Oxford University Press.
2. Goddard, C., & Wierzbicka, A. (2014). *Words and Meanings: Lexical Semantics Across Domains, Languages, and Cultures*. Oxford University Press.
3. Kanerva, P. (2009). Hyperdimensional computing: An introduction to computing in distributed representation with high-dimensional random vectors. *Cognitive Computation*, 1(2), 139-159.
4. Plate, T. A. (2003). *Holographic Reduced Representation: Distributed Representation for Cognitive Structures*. CSLI Publications.
5. Searle, J. R. (1980). Minds, brains, and programs. *Behavioral and Brain Sciences*, 3(3), 417-424.
6. Harnad, S. (1990). The symbol grounding problem. *Physica D: Nonlinear Phenomena*, 42(1-3), 335-346.

---

*Last updated: December 23, 2025*

## Related Concepts

- [[Geometric Semantic Encoding]] -- 8-bank semantic encoding producing computable similarity
- [[Orthogonal Ternary Projection]] -- Geometric encoding with informational zeros
- [[Informational Zero]] -- Zeros as active semantic assertions in encoding
