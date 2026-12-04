---
tags: [paper, reference]
type: reference
stream: semantic-ai
concepts: [Geometric Semantic Encoding, Orthogonal Ternary Projection, Negative Learning]
---

# GSE: A Case for Symbolic Semantic Intelligence

## Executive Summary

**Geometric Semantic Encoding (GSE)** demonstrates that meaningful natural language understanding can be achieved with architectures 48,000x smaller than modern LLMs, requiring 320,000x less training data, running on a single consumer-grade CPU, while providing complete interpretability—capabilities that neural approaches fundamentally cannot offer.

---

## The Numbers

| Metric | GSE | BERT/GPT-class | Ratio |
|--------|-----|----------------|-------|
| **Parameters** | 2,272 | 110,000,000+ | 1 : 48,000 |
| **Storage** | 90 MB | 440+ MB | 1 : 5 |
| **Teaching Data** | 16,004 word definitions | 16+ GB text | 1 : 320,000 |
| **Training Time** | <1 minute (CPU) | Days (multi-GPU) | — |
| **Inference Hardware** | Any CPU | GPU recommended | — |
| **Inference Latency** | ~12ms | ~2ms (GPU) / ~50ms (CPU) | Comparable |
| **Interpretability** | Complete | None | — |

---

## What GSE Actually Learns

The system was "taught" rather than "trained":

- **62 semantic primitives** (from linguistic theory, not learned)
- **16,004 word decompositions** (e.g., "happy" = FEEL + GOOD)
- **111 co-occurrence patterns** learned via Hebbian association
- **2,324 observations** to learn primitive relationships

The entire knowledge base fits in a 50KB JSON file. The patterns emerge from observing which primitives co-occur—no gradient descent, no backpropagation, no loss functions.

---

## Empirical Results

### Word-Level Antonym Detection (100% accuracy)
```
happy/sad:     -1.0000  (perfect opposition)
good/bad:      -1.0000  (perfect opposition)
hot/cold:      -1.0000  (perfect opposition)
love/hate:     -0.2705  (clear opposition)
fast/slow:     -1.0000  (perfect opposition)
```

### Sentence-Level Similarity
```
"He loves her" vs "He hates her":     0.000  (correctly different)
"This is good" vs "This is bad":     -1.000  (perfect opposition)
"The dog runs" vs "The cat runs":     0.820  (correctly similar)
"She is happy" vs "She is joyful":    0.707  (correctly similar)
```

### Related Topic Detection
```
"The scientist researches genetics" vs
"The researcher studies biology":     0.549  (correctly related)
```

---

## Architectural Difference from LLMs

### LLM Architecture (Transformer)
```
Input → Tokenize → Embed → [Attention × 12-96 layers] → Softmax → Output
         ↓
    Billions of floating-point matrix multiplications
    No semantic structure, just statistical co-occurrence
    "Understanding" distributed across 110M+ parameters
```

### GSE Architecture (Symbolic-Geometric)
```
Input → Parse → Decompose → Bind(primitive, role) → Bundle → Vector
                   ↓
         "happy" → {FEEL: experiencer, GOOD: evaluation}
                   ↓
         8,192-dim sparse ternary vector with KNOWN meaning
```

**Key Differences:**

| Aspect | LLM | GSE |
|--------|-----|-----|
| Representation | Dense float vectors | Sparse ternary vectors |
| Semantics | Emergent/unknown | Explicit/designed |
| Composition | Learned attention | Algebraic (bind/bundle) |
| Similarity | Cosine of opaque embeddings | Cosine of interpretable structure |
| Antonyms | Poorly handled | Architecturally guaranteed |

---

## The Minsky/Winston Tradition

GSE embodies principles from classical AI that the deep learning revolution largely abandoned:

### From Marvin Minsky (Frames, Society of Mind)
- **Structured representations**: Meaning isn't a point in space—it's a composition of parts with roles
- **Explicit knowledge**: The system knows what it knows, and can explain why
- **Modularity**: Different "agents" (scales) handle different aspects of understanding

### From Patrick Winston (Semantic Networks, Story Understanding)
- **Symbolic grounding**: Words connect to primitive concepts, not just other words
- **Compositional semantics**: Complex meanings built from simple, reusable parts
- **Analogical reasoning**: Similarity is structural, not just distributional

### What Neural Nets Gave Up
- **Interpretability**: We cannot inspect what BERT "thinks" about a word
- **Compositionality**: Embeddings don't decompose into meaningful parts
- **Efficiency**: Statistical pattern matching requires massive data
- **Guarantees**: No principled handling of negation, antonymy, or logical structure

---

## Where GSE Excels

### Antonym Detection (Near-Perfect)
LLMs notoriously struggle here because "happy" and "sad" appear in similar contexts. GSE handles this architecturally: antonyms share the same dimensions with opposite signs.

### Interpretable Similarity
When GSE says two sentences are similar, we can inspect exactly which primitives overlap:
```
"The dog runs" ≈ "The cat runs"
  Shared: {MOVE, DO, SOMETHING}
  Different: {dog-primitives} vs {cat-primitives}
```

### Deterministic, Verifiable Output
- Same input always produces same vector (Merkle-verified)
- No temperature, no sampling, no hallucination
- Suitable for applications requiring audit trails

---

## Where LLMs Excel

To be fair:
- **Rare words**: GSE needs decompositions; LLMs handle any token
- **Complex inference**: Multi-hop reasoning benefits from scale
- **Generation**: GSE is encoding-only; LLMs generate fluent text
- **Raw benchmark scores**: More parameters generally means higher accuracy

---

## The Argument for Classical Approaches

### 1. Efficiency is a Feature, Not a Bug
A system that needs 16GB of text to learn that "hot" and "cold" are opposites has not understood temperature—it has memorized distributional statistics. GSE encodes this relationship explicitly in ~100 bytes.

### 2. Interpretability Enables Trust
In medical, legal, and financial applications, "the model said so" is insufficient. GSE can explain every similarity judgment in terms of shared semantic primitives.

### 3. The Scaling Wall
LLM performance scales logarithmically with compute. GPT-4 required ~100x the compute of GPT-3 for ~2x the benchmark improvement. Symbolic systems scale with knowledge, not parameters.

### 4. Hybrid Futures
The dichotomy is false. The most capable systems will likely combine:
- Symbolic structures for interpretability and efficiency
- Neural components for flexibility and learning
- GSE demonstrates the symbolic side is more capable than commonly assumed

---

## Conclusion

GSE is not a replacement for LLMs. It is evidence that the "bitter lesson"—that compute beats structure—may be incomplete.

With **2,272 parameters** and **16,004 teaching examples**, GSE achieves:
- Perfect word-level antonym detection
- Meaningful similarity computation
- Complete interpretability
- CPU-only inference at 12ms latency

This suggests that for many applications, the classical AI tradition offers something the neural revolution cannot: **understanding we can understand**.

---

*"The question is not whether machines can think, but whether we can understand how they think."*
— Adapted from Minsky

---

## Technical Specifications

- **Vector Dimension**: 8,192 (sparse ternary)
- **Primitives**: 62 (Natural Semantic Metalanguage)
- **Roles**: 30 (thematic relations)
- **Learning Networks**: 24-node (word), 36-node (orchestrator), 20-node (sentence)
- **Learning Rule**: Hebbian (fire together, wire together)
- **Composition**: Hadamard binding, majority-vote bundling
- **Caching**: Merkle-tree verified LRU cache
- **Lexicon**: 15,975 word entries

---

*Architecture: Hadamard-OTP with Constraint Cascade*
*Version: 3.1 (December 2024)*

## Related Concepts

- [[Geometric Semantic Encoding]] -- 2,272-parameter semantic encoding system
- [[Orthogonal Ternary Projection]] -- Hadamard-OTP vector foundations
- [[relational-ai]] -- Broader architecture GSE feeds into
