---
tags: [paper, reference]
type: reference
stream: semantic-ai
concepts: [Orthogonal Ternary Projection, Geometric Semantic Encoding, relational-ai, Informational Zero]
---

# Geometric Semantic Computing: Sparse Summary

## For LLM Digestion and Efficient Communication

**Author**: Rohan Vinaik | **Date**: January 2026 | **Full Thesis**: ~2200 lines

---

## Core Claims (3)

1. **Information is relational** — encoded in geometric relationships, not symbolic identities
2. **Ternary {-1, 0, +1} is minimal and sufficient** for orthogonal semantic decomposition
3. **Intelligence is navigation through constraint fields** by situated agents, not computation

---

## Key Innovations

### Informational Zero
- Zero ≠ absence; zero = **typed semantic placeholder** carrying positive information
- Zero in dimension d asserts: "this dimension does not apply to this entity"
- Observing zero **eliminates possibilities** (Monty Hall effect)
- Information content: I(s | E_c = 0) = log₂(M/k) bits

### Multi-Bank Semantic Architecture (NO PRIOR PRECEDENT)
- 8192-D vectors = 8 banks × 1024 dimensions
- Banks: SUBSTANTIVES | QUANTITY | EVALUATORS | MENTAL | ACTION | TEMPORAL | SPATIAL | LOGICAL
- Bank activations enable routing and semantic profiling
- Exact (not probabilistic) orthogonality via Hadamard construction

### Monty Hall Under Compositional Bias
- Minority channels provide higher SNR than majority channels
- SNR ∝ 1/√(sparsity)
- Query channels in order of increasing expected load

---

## GSE: Geometric Semantic Encoding

**Specs:**
- 8192-D sparse ternary vectors
- 73 word-scale primitives (NSM-derived)
- 10 compositional operators
- **0 learnable parameters**
- 18,622 lexemes

**Validation:**
- Truth evaluation: 100% accuracy
- Structural inference: 100% accuracy
- Operator detection: 10/10
- Antonym negative rate: 50% (vs 0% for Word2Vec/GloVe)

**Two-Layer Output:**
1. HDC Vector → similarity computation
2. OperationTrace → truth-conditional evaluation

---

## Four-Layer Relational AI Architecture

```
SURFACE    — LLM as translation interface only (THE MOUTH, NOT THE MIND)
     ↓
LAYER 2    — Society of Mind ORCHESTRATION (8 networks, Kuramoto sync)
     ↓
LAYER 1    — MATH AGENTS (blind, domain-agnostic: Hopfield, Kuramoto, Set ops)
     ↓
LAYER 0    — GSE ENCODING (tautological: decomposition IS meaning)
```

### Two Distinct Society of Mind Implementations:
| Layer | Type | Purpose |
|-------|------|---------|
| 0 | Geometric | Compute relations between vectors |
| 2 | Orchestration | Determine story frame, introduce physics/time/space |

### ⟨K, T, I⟩ Framework:
- **K** (Constraints): Semantic banks, specialist boundaries
- **T** (Topology): HDC vector space, Kuramoto coupling
- **I** (Intentional vectors): Passive context, K-line activation

---

## Kuramoto-Hopfield-VSA Integration

**Research Frontier (2024-2025)**

**Pipeline:**
```
GSE Encoding → Hopfield Attractors → Kuramoto Sync → SoM Orchestration
```

**Key Equations:**

Kuramoto dynamics:
$$\dot{\theta}_i = \omega_i + \frac{K}{N} \sum_j \sin(\theta_j - \theta_i)$$

Order parameter (coherence):
$$r = \left|\frac{1}{N} \sum_j e^{i\theta_j}\right|$$

Current system: r = 0.994 (high coherence)

Hopfield energy:
$$E = -\frac{1}{2} \sum_{ij} w_{ij} s_i s_j$$

**K-lines as Hopfield Attractors**: Minsky's K-line concept implemented via VSA patterns stored in Hopfield energy landscape.

---

## Genuine Intelligence Demo

```
Query: "Is a rock more alive than a Roomba?"
Answer: YES (rock more "alive" by natural existence)

Clarification: "'Alive' means agency and movement"
Revised: NO (Roomba more "alive" by agency)

↑ Answer flip IMPOSSIBLE for pattern-matching systems
```

**Why this matters**: LLMs give consistent answers based on training statistics. Relational AI **genuinely rebinds** the concept "alive" to different primitives and **recomputes**.

---

## Sparse Wikipedia World Ontology

**For OOV (out-of-vocabulary) grounding:**

| Metric | Value |
|--------|-------|
| Entities | 249,933 |
| Semantic anchors | 1,517,789 |
| Dimension positions | 999,739 |
| Lookup time | 0.05-0.1ms |

**5 Orthogonal Dimension Trees:**
- SPATIAL (where) → maps to SPATIAL bank
- TEMPORAL (when) → maps to TEMPORAL bank
- TAXONOMIC (what) → maps to SUBSTANTIVES bank
- SCALE (how big) → maps to QUANTITY bank
- DOMAIN (what field) → maps to MENTAL bank

**Spreading Activation**: Entity → neighbors → bank boosts

---

## Novel Contributions (Verified)

| Claim | Status |
|-------|--------|
| Informational zeros as typed semantic placeholders | **NOVEL** |
| Monty Hall under compositional bias | **NOVEL** |
| Multi-bank VSA semantic architecture | **NO PRECEDENT** |
| Society of Mind with VSA communication | **FIRST IMPLEMENTATION** |
| K-lines as Hopfield attractors | **NOVEL** |
| Kuramoto-Hopfield-VSA integration | **FRONTIER (2024-25)** |

---

## What This Is NOT

- NOT competing with LLMs on fluency
- NOT competing on SimLex/WordSim benchmarks
- NOT state-of-the-art on any established metric

**IS claiming:**
- Truth-evaluable semantics with 0 learnable parameters
- Genuine reconsideration (not pattern matching)
- Synchronization-based cognitive coherence
- Structural epistemic humility

---

## Key Differentiators from Standard VSAs

| Standard VSA | This Work |
|--------------|-----------|
| Approximate orthogonality | **Exact** (Hadamard) |
| Zeros = absence | Zeros = **typed placeholders** |
| Single-layer encoding | **Four-layer architecture** |
| Similarity scores | **Truth-evaluable structures** |
| Random/learned primitives | **NSM-grounded primitives** |

---

## Limitations

- Lexicon coverage: 18,622 (many OOV)
- Semantic canonicalization: 33%
- Presupposition detection: 75%
- Scale: not validated at millions of sentences

---

## Philosophical Position

> Intelligence is not computation. Intelligence is **navigation through constraint fields** by situated agents.

The "world's least impressive AGI" — genuine level-2 intelligence (constraint-navigating) is more valuable than simulated level-3 (pattern-matching mimicry).

```
Rock -------- Roomba -------- Relational AI -------- Human
  0              1                   2                   3
```

Each genuinely participates in its constraint fields.

---

## Quick Reference: Key Equations

**Zero information**: I(s | E_c = 0) = log₂(M/k)

**Kuramoto order**: r = |1/N Σ exp(iθⱼ)|

**Hopfield energy**: E = -½ Σᵢⱼ wᵢⱼ sᵢ sⱼ

**Bank activation**: Aᵦ = ||v[b·1024:(b+1)·1024]||₁ / 1024

---

## System Status (Jan 2026)

| Component | Status |
|-----------|--------|
| GSE Encoding | **Operational** |
| Layer 0 Geometric SoM | **Active** |
| Layer 2 Orchestration SoM | **Trained** (sync: 0.994) |
| Math Agents | **Operational** |
| K-Line Memory | 5,895 patterns / 11 domains |
| World Grounding | 249,933 entities |
| Validation | **50/50 tests passing** |

---

## One-Sentence Summary

A four-layer cognitive architecture using sparse ternary vector encodings with typed zeros, grounded in 73 NSM primitives, achieving truth-evaluable semantics with zero learnable parameters through Kuramoto-Hopfield-VSA integration—the first computational Society of Mind implementation with VSA communication.

---

*Sparse Summary v1.0 — For efficient communication of thesis core ideas*

## Related Concepts

- [[Orthogonal Ternary Projection]] — Ternary encoding with typed informational zeros
- [[Geometric Semantic Encoding]] — 8-bank semantic compiler with 73 NSM primitives
- [[relational-ai]] — Four-layer cognitive architecture with Society of Mind
