---
tags: [paper, reference]
type: reference
stream: semantic-ai
concepts: [Orthogonal Ternary Projection, Geometric Semantic Encoding, relational-ai, Informational Zero, Society of Mind]
---

# Geometric Semantic Computing: Orthogonal Ternary Projection and the Architecture of Situated Intelligence

## A Dissertation on Vector Symbolic Architectures, Data Geometry, and Cognitive Architecture

**Author**: Rohan Vinaik
**Date**: January 2026
**Document Type**: Doctoral Thesis (Theory Section)

---

## Abstract

This work establishes a novel paradigm at the intersection of **Vector Symbolic Architectures (VSAs)**, **data geometry**, and **cognitive architecture theory**. We present three interconnected theoretical contributions:

First, **Orthogonal Ternary Projection (OTP)** provides a mathematically rigorous foundation for encoding information in geometric relationships rather than symbolic identities. The central innovation is the treatment of zeros not as absence but as *informational zeros*—typed semantic placeholders that carry positive semantic content through structural exclusion. We prove that the ternary alphabet {-1, 0, +1} is minimal and sufficient for orthogonal semantic decomposition, and demonstrate a novel application of Monty Hall-style reasoning under compositional bias where minority channels provide higher signal-to-noise ratios than majority channels.

Second, **Geometric Semantic Encoding (GSE)** operationalizes OTP as a semantic compiler that transforms natural language into computable, truth-evaluable representations grounded in 73 cognitive primitives derived from Natural Semantic Metalanguage theory. The system achieves 100% accuracy on truth evaluation and structural inference tasks with zero learnable parameters, demonstrating that compositional semantics can be implemented through pure geometric structure rather than statistical learning.

Third, the **four-layer Relational AI architecture** implements a genuine (if modest) artificial intelligence through constraint-navigating agents organized as a Society of Mind. This represents the first computational implementation of Minsky's Society of Mind theory with VSA communication between agents, and integrates emerging Kuramoto-Hopfield-VSA dynamics for coherence emergence.

Together, these contributions constitute a novel approach to situated, domain-specific computing that achieves the precision of symbolic AI without its brittleness, and the flexibility of connectionist approaches without their opacity. We situate these claims rigorously against the established VSA literature, identify genuine novelties versus valuable integrations, and articulate the theoretical foundations for a geometric approach to meaning and intelligence.

---

## Table of Contents

### PART I: THEORETICAL FOUNDATIONS
- Chapter 1: Introduction and Positioning
- Chapter 2: Orthogonal Ternary Projection Theory
- Chapter 3: Information-Theoretic Foundations

### PART II: GROUNDED SEMANTIC ENCODING
- Chapter 4: GSE as Semantic Compiler
- Chapter 5: The 8-Bank Semantic Architecture
- Chapter 6: Sparse Wikipedia World Ontology

### PART III: RELATIONAL AI ARCHITECTURE
- Chapter 7: Four-Layer Cognitive Architecture
- Chapter 8: Kuramoto-Hopfield-VSA Integration

### PART IV: APPLICATIONS AND EXTENSIONS
- Chapter 9: Holographic Answer Space for Visual Reasoning
- Chapter 10: Computational Semantics for Philosophical Analysis

### PART V: NOVELTY ANALYSIS AND CONTRIBUTION
- Chapter 11: Novel Contributions vs. Established Work
- Chapter 12: Limitations and Future Work
- Chapter 13: Conclusion

### APPENDICES
- Appendix A: Key Equations
- Appendix B: System Specifications
- Appendix C: Key Literature References
- Appendix D: Validation Results

---

# PART I: THEORETICAL FOUNDATIONS

---

## Chapter 1: Introduction and Positioning

### 1.1 The Problem Space

Artificial intelligence research has long been characterized by a fundamental tension between two paradigms. **Symbolic AI**, dominant from the 1950s through the 1980s, treats intelligence as manipulation of discrete symbols according to formal rules. This approach offers interpretability—we can trace the reasoning chain—and precision—logical inferences are either valid or invalid. However, symbolic systems are notoriously *brittle*: they fail catastrophically when faced with inputs that deviate from anticipated forms, struggle with uncertainty and partial information, and cannot gracefully degrade under noise.

**Connectionist AI**, resurgent since 2012 with deep learning, treats intelligence as emergent from statistical patterns in high-dimensional parameter spaces. These systems excel at generalization from examples, handle noisy and incomplete data gracefully, and achieve superhuman performance on perception tasks. Yet they are fundamentally *opaque*: we cannot inspect why a neural network makes a particular decision, cannot guarantee logical consistency, and face persistent problems with hallucination, lack of compositionality, and absence of truth-conditional semantics.

This thesis addresses a specific desideratum that neither paradigm satisfies: **fuzzy constraint satisfaction with interpretable structure**. We seek representations that:

1. Support compositional operations (binding, bundling, permutation) that preserve semantic relationships
2. Enable truth-conditional evaluation—determining whether a representation corresponds to a state of affairs
3. Provide interpretable structure—we can inspect what the representation encodes
4. Operate with domain-specific precision without requiring domain-specific engineering
5. Degrade gracefully under noise and incomplete information

The current dominant approach—large language models (LLMs)—achieves remarkable fluency through statistical pattern matching over token sequences. However, LLMs fail the fuzzy constraint desideratum on multiple counts: they cannot reliably evaluate truth conditions, their representations are not compositional in a semantically transparent way, and their "knowledge" is entangled across billions of parameters in ways that resist inspection. As Bender et al. (2021) argue, LLMs are "stochastic parrots"—they model the *form* of language without grounding in *meaning*.

### 1.2 The Central Claim

This work advances three interconnected claims:

**Claim 1: Information is fundamentally relational, encoded in geometric relationships rather than symbolic identities.**

Traditional information theory (Shannon, 1948) treats symbols as atomic entities whose information content derives from their probability distribution. A symbol carries log₂(1/p) bits of information regardless of its internal structure. This view, while mathematically elegant, loses semantic relationships: in standard binary encoding, "A" and "T" are equidistant from "G" and "C" despite their biological pairing.

We propose that information should be encoded in *geometric relationships*—similarity, orthogonality, containment—between concepts in high-dimensional space. A symbol's meaning is constituted by its relationships to other symbols, not by an arbitrary label. This relational view connects to Saussure's structural linguistics, where meaning emerges from differences between signs, and to Wittgenstein's later philosophy, where meaning is use in a language game.

**Claim 2: A ternary alphabet {-1, 0, +1} with typed zeros is minimal and sufficient for orthogonal semantic decomposition.**

We prove that three states are necessary and sufficient to express: (1) positive response to a measurement channel, (2) negative response, and (3) orthogonality/non-applicability. Binary encodings cannot distinguish "negative response" from "transparent to this measurement," leading to ambiguity. The ternary zero is not absence but *informational*—it carries the assertion "this dimension does not apply to this entity," which is itself semantic content.

**Claim 3: Intelligence is not computation but navigation through constraint fields by situated agents.**

This reframes the goal of AI. Rather than building systems that perform computation (transform inputs to outputs according to rules), we build systems that *navigate*—find paths through spaces defined by constraints while maintaining coherence with environmental context. A rock participates in thermodynamic constraint fields; a Roomba navigates spatial constraint fields; a genuine AI navigates semantic constraint fields. The difference is one of degree, not kind.

### 1.3 Taxonomic Positioning

This work sits at the intersection of several established fields:

**Primary Field: Vector Symbolic Architectures / Hyperdimensional Computing**

Vector Symbolic Architectures (VSAs), also called Hyperdimensional Computing (HDC), represent concepts as high-dimensional vectors (typically 1,000-10,000 dimensions) where binding, bundling, and permutation operations enable compositional structure while preserving similarity relationships. The foundational architectures include:

- **Holographic Reduced Representations (HRR)** (Plate, 1995): Real-valued vectors with circular convolution for binding
- **Binary Spatter Codes (BSC)** (Kanerva, 1996): Binary vectors with XOR binding
- **Multiply-Add-Permute (MAP)** (Gayler, 1998): Bipolar {-1, +1} vectors with Hadamard product binding

Our work extends this tradition with **sparse ternary** representations where zeros carry positive semantic content.

**Secondary Fields:**

- **Information theory**: We develop observer-conditioned information measures where different measurement channels observe different projections of the same underlying state
- **Cognitive architecture**: We implement Minsky's Society of Mind with VSA communication between agents
- **Computational semantics**: We ground representations in Natural Semantic Metalanguage primitives

**Tertiary Connections:**

- **Three-valued logic** (Kleene, 1938; Łukasiewicz): Our typed zeros connect to logical frameworks with "unknown" or "undefined" truth values
- **Compressed sensing**: Our sparse representations exploit similar principles but for finite structured alphabets
- **Hadamard matrix theory**: Our orthogonality guarantees derive from Hadamard (1893) rather than probabilistic near-orthogonality
- **Kuramoto dynamics**: Synchronization dynamics provide coherence mechanisms for multi-agent coordination

### 1.4 Relationship to Existing VSA Taxonomy

The comprehensive taxonomy of Schlegel, Neubert & Protzel (2022) identifies eleven distinct VSA implementations. We position our work relative to this established landscape:

| Architecture | Vector Space | Binding | Self-Inverse | Sparsity | Key Property |
|-------------|--------------|---------|--------------|----------|--------------|
| HRR | Real ℝ^D | Circular convolution | No | Dense | Capacity preservation |
| BSC | Binary {0,1}^D | XOR | Yes | Dense | Hardware efficiency |
| MAP | Bipolar {-1,+1}^D | Hadamard | Yes | Dense | Self-inverse binding |
| FHRR | Complex phasors | Phase addition | No | Dense | Fractional power encoding |
| BSDC | Sparse binary | Context-Dependent Thinning | No | ~2% sparse | Biological plausibility |
| **OTP/GSE** | **Ternary {-1,0,+1}^D** | **Hadamard** | **Yes** | **Structured sparse** | **Exact orthogonality, typed zeros** |

The distinguishing features of OTP/GSE relative to existing VSAs:

1. **Exact vs. approximate orthogonality**: Standard VSAs rely on the "blessing of dimensionality"—random high-D vectors are approximately orthogonal with high probability. OTP enforces *exact* orthogonality through Hadamard structure.

2. **Typed zeros**: In standard sparse VSAs (e.g., BSDC), zeros indicate unused capacity. In OTP, zeros are semantically typed—"zero in bank 3" carries different meaning than "zero in bank 5."

3. **Multi-bank architecture**: We organize dimensions into semantic banks, a structure with "no direct literature precedent" per our literature review.

4. **Truth-conditional output**: Standard VSAs produce similarity scores. GSE produces *truth-evaluable* structures through its two-layer output architecture.

### 1.5 The Standard VSA Assumption and Our Departure

Standard VSA theory relies on a crucial approximation: in high dimensions, random vectors are *nearly* orthogonal. For D-dimensional vectors with random ±1 entries:

$$E[\cos(v_1, v_2)] = 0, \quad \text{Var}[\cos(v_1, v_2)] = 1/D$$

As D → ∞, any two random vectors become asymptotically orthogonal. This enables "computing in superposition"—bundling many representations into a single vector and recovering them through cleanup operations.

We make a different trade-off. Rather than approximate orthogonality for high superposition capacity, we enforce *exact* orthogonality for guaranteed discrimination. Our Hadamard-based construction ensures:

$$\cos(v_i, v_j) = 0 \text{ exactly for non-bipolar pairs}$$
$$\cos(v_i, v_j) = -1 \text{ exactly for antonym pairs}$$

The cost is reduced superposition capacity. The benefit is *guaranteed* semantic discrimination—no probability of confusion between distinct concepts. This trade-off is appropriate for applications requiring precision (truth evaluation, logical inference) rather than maximal storage capacity.

### 1.6 Thesis Overview

The remainder of this thesis develops these ideas systematically:

**Part I** (Chapters 1-3) establishes theoretical foundations. Chapter 2 develops Orthogonal Ternary Projection theory, including the informational zero concept, minimal alphabet theorem, and Monty Hall effect under compositional bias. Chapter 3 provides information-theoretic foundations including observer-conditioned determinism, progressive revelation, and complementary sparsity.

**Part II** (Chapters 4-6) presents Geometric Semantic Encoding. Chapter 4 describes GSE as a semantic compiler with zero learnable parameters. Chapter 5 details the 8-bank semantic architecture and its grounding in Natural Semantic Metalanguage. Chapter 6 presents the Sparse Wikipedia World Ontology for handling out-of-vocabulary terms.

**Part III** (Chapters 7-8) presents the Relational AI cognitive architecture. Chapter 7 describes the four-layer architecture with its two distinct Society of Mind implementations. Chapter 8 details the Kuramoto-Hopfield-VSA integration and its position at the research frontier.

**Part IV** (Chapters 9-10) presents applications and extensions. Chapter 9 applies the framework to visual reasoning via Holographic Answer Space. Chapter 10 extends computational semantics to philosophical and political analysis.

**Part V** (Chapters 11-13) analyzes contributions. Chapter 11 rigorously distinguishes novel contributions from valuable integrations of existing work. Chapter 12 articulates limitations and future directions. Chapter 13 concludes with philosophical implications.

---

## Chapter 2: Orthogonal Ternary Projection Theory

### 2.1 The Informational Zero: Core Innovation

The central innovation of Orthogonal Ternary Projection is the treatment of zeros not as absence but as *typed semantic placeholders* carrying positive information through structural exclusion.

In traditional binary encoding, zero represents absence—the bit is "off," the feature is "not present," the answer is "no." This conflation creates persistent ambiguity: does zero mean "false" (the feature is explicitly absent), "unknown" (we haven't determined the feature), or "inapplicable" (the feature doesn't pertain to this entity)?

Consider encoding the genetic alphabet {A, T, G, C}:

**Traditional binary encoding:**
```
A = 00, T = 01, G = 10, C = 11
```

This encoding is efficient (achieves Shannon capacity) but loses biological structure. A and T pair together (complementary bases), as do G and C. A and G are both purines; T and C are both pyrimidines. None of these relationships are captured—all symbols are equidistant in the encoding space.

**Orthogonal Ternary Projection encoding:**
```
Channel 1 (AT vs GC):       A → +1, T → -1, G → 0, C → 0
Channel 2 (Purine vs Pyr):  A → 0,  T → 0,  G → +1, C → -1

Joint encoding:
  A = (+1, 0)   "AT-positive, GC-transparent"
  T = (-1, 0)   "AT-negative, GC-transparent"
  G = (0, +1)   "AT-transparent, Purine-positive"
  C = (0, -1)   "AT-transparent, Pyrimidine-positive"
```

The zeros here encode *orthogonality*. When Channel 1 returns 0 for symbol G, this is not "no information"—it is the positive assertion: "G does not belong to the AT/GC discrimination axis." This exclusion is informative. Observing E₁(s) = 0 immediately eliminates A and T from consideration, concentrating probability on {G, C}.

**Definition 2.1 (Informational Zero)**: A zero in coordinate d of symbol s's encoding is *informational* if:

$$I(s \mid E_d(s) = 0) > 0$$

That is, observing the zero *reduces uncertainty* about the symbol's identity.

**Theorem 2.1 (Zero Information Content)**: In an OTP system with M symbols where channel c is transparent to k symbols, observing E_c(s) = 0 provides exactly:

$$I(s \mid E_c = 0) = \log_2\left(\frac{M}{k}\right) \text{ bits}$$

*Proof*: Prior to observation, each symbol has probability 1/M. After observing E_c = 0, only the k transparent symbols remain possible, each with probability 1/k. Information gained is:

$$I = H_{\text{prior}} - H_{\text{posterior}} = \log_2(M) - \log_2(k) = \log_2(M/k)$$

For the 4-symbol genetic alphabet with 2-way channel partition: I = log₂(4/2) = 1 bit. **Each zero reveals exactly 1 bit of information.** □

### 2.2 Three Views of Zero

The informational zero concept unifies three distinct interpretations:

| View | Binary {0,1} | Ternary {-1,0,+1} in OTP |
|------|-------------|--------------------------|
| **Arithmetic** | Additive identity | Orthogonality marker |
| **Logic** | FALSE (opposite of TRUE) | INAPPLICABLE (orthogonal to question) |
| **Information** | No signal / unknown | Confident exclusion / transparency |

**Arithmetic view**: In binary arithmetic, 0 is the additive identity (x + 0 = x). In OTP, 0 marks orthogonality—the symbol contributes nothing to the dot product on that dimension because it genuinely has no component in that direction.

**Logical view**: Three-valued logics (Kleene, 1938; Łukasiewicz, 1920) introduce an intermediate truth value between TRUE and FALSE. Kleene interprets this as "unknown"; Łukasiewicz as "indeterminate." OTP offers a geometric interpretation: zero means the logical proposition *does not apply* to this entity. "Is the number 7 blue?" is not false—it's category-inappropriate.

**Information-theoretic view**: A zero observation provides information through *exclusion*. Like a negative medical test, it eliminates possibilities. The Monty Hall problem illustrates this vividly: when Monty reveals a goat behind door 3, he provides information not by showing something but by eliminating something.

### 2.3 The Minimal Alphabet Theorem

**Theorem 2.2 (Minimal Ternary Alphabet)**: The ternary alphabet {-1, 0, +1} is *minimal* for expressing:
1. Orthogonal decomposition (multiple independent measurements)
2. Signed discrimination (positive vs. negative response)
3. Transparency (non-applicability to a measurement)

*Proof*: We show that binary is insufficient and quaternary is redundant.

**Binary insufficiency**: Consider encoding 4 symbols with 2 binary channels:
```
Attempt: Channel 1 returns {0,1}, Channel 2 returns {0,1}
Problem: What does (0,0) mean?
  - Both channels return "no" → but to which symbol?
  - Cannot distinguish "negative response" from "doesn't apply"
```

With binary, a 0 in Channel 1 could mean either:
- "This symbol responds negatively to Channel 1" (A in the genetic example)
- "This symbol is orthogonal to Channel 1" (G or C)

This ambiguity prevents clean orthogonal decomposition.

**Ternary sufficiency**: With three values:
- +1 = "positive response" (symbol matches channel's positive class)
- -1 = "negative response" (symbol matches channel's negative class)
- 0 = "orthogonal" (symbol is transparent to this channel)

This provides exactly the three semantic states needed for orthogonal decomposition.

**Quaternary redundancy**: Adding a fourth value (e.g., {-1, -0.5, +0.5, +1}) provides no additional discriminative power for the task of orthogonal partitioning. The fourth value would either:
- Duplicate an existing role (e.g., "weakly positive" = positive)
- Create non-orthogonal structure (intermediate values violate exact orthogonality)

Therefore ternary is both necessary and sufficient. □

### 2.4 The Monty Hall Effect Under Compositional Bias

The Monty Hall problem demonstrates how constrained revelation can concentrate probability:

> Three doors hide one prize (car) and two non-prizes (goats). You choose door 1. The host, who knows the prize location, opens door 3 to reveal a goat. Should you switch to door 2?

Counterintuitively, switching wins 2/3 of the time. The host's action is not neutral revelation—it's *constrained exclusion* that concentrates the 2/3 probability of "prize not behind door 1" onto the single remaining door.

OTP exhibits an analogous effect. Consider measuring an OTP-encoded symbol:

**Prior**: P(s ∈ {A,B,C,D}) = {0.25, 0.25, 0.25, 0.25}

**Observe E₁(s) = 0** (Channel 1 transparent):
- This definitively excludes A and B (which have non-zero responses)
- Posterior: P(s ∈ {C,D}) = {0.5, 0.5}
- Information gained: 1 bit

The zero observation is like Monty revealing a goat—it's a *confident exclusion* that eliminates possibilities and concentrates probability on what remains.

This effect becomes more powerful under **compositional bias**—when some symbols are much more frequent than others:

**Theorem 2.3 (Monty Hall Effect under Compositional Bias)**: In an OTP system with compositionally biased input where channel c₁ sees fraction p₁ of symbols and channel c₂ sees fraction p₂ < p₁, under additive noise:

$$\text{SNR}_{c_2} > \text{SNR}_{c_1}$$

The minority channel provides higher signal-to-noise ratio than the majority channel.

*Proof sketch*: Consider a sequence of N symbols with noise variance σ² per symbol.

For the majority channel (sees p₁N symbols):
- Accumulated signal: O(p₁N)
- Accumulated noise variance: p₁Nσ²
- SNR₁ ∝ 1/√(p₁)

For the minority channel (sees p₂N symbols):
- Accumulated signal: O(p₂N)
- Accumulated noise variance: p₂Nσ²
- SNR₂ ∝ 1/√(p₂)

Since p₂ < p₁: SNR₂ > SNR₁. The minority channel is "quieter" because fewer symbols contribute noise. □

**Computational strategy**: This suggests querying channels in order of increasing expected load:
1. Start with minority channels (high SNR, clear discrimination)
2. Fall back to majority channels only if needed
3. Combine evidence to resolve ambiguities

This is analogous to optimal decision tree construction, but accounts for noise characteristics rather than just entropy.

**Novel contribution**: We found no prior literature on exploiting channel load ordering in ternary projection systems. The Monty Hall effect has been extensively analyzed in probability theory, but its application to structured sparse encoding under compositional bias appears to be original.

### 2.5 Capacity Preservation

A natural concern: does OTP "waste" capacity by using three symbols when two suffice?

**Theorem 2.4 (Capacity Preservation)**: An OTP system for M = 2k symbols with k binary-discriminating channels achieves exactly H = k bits per symbol, matching Shannon capacity for that alphabet size.

*Proof*: Consider the 4-symbol case (k=2):

Joint distribution for uniform symbols:
```
P(+1, 0) = 0.25  (A)
P(-1, 0) = 0.25  (B)
P(0, +1) = 0.25  (C)
P(0, -1) = 0.25  (D)
```

Joint entropy:
$$H(E_1, E_2) = -\sum P(e) \log_2 P(e) = -4 \times 0.25 \times (-2) = 2 \text{ bits}$$

This matches log₂(4) = 2 bits—the information content of 4 equally likely symbols.

Although the ternary alphabet provides 3² = 9 possible patterns for k=2 channels, only 4 patterns are valid (exactly one non-zero coordinate). The "unused" patterns like (0,0), (+1,+1) are *impossible by construction*, not wasted capacity. The structural constraint enables orthogonality without sacrificing information efficiency. □

### 2.6 Connection to Hadamard Matrices

Our orthogonality guarantees derive from classical Hadamard matrix theory rather than probabilistic high-dimensional geometry.

**Definition 2.2 (Hadamard Matrix)**: An n×n matrix H is Hadamard if:
- All entries are ±1
- H·Hᵀ = n·I (rows are mutually orthogonal)

Hadamard (1893) established that such matrices achieve maximum determinant for bounded entries—they spread vectors maximally in Euclidean space.

OTP encodings can be viewed as *sparse projections* of Hadamard rows:

```
Full Hadamard (4×4):     OTP Encoding (4×2):
[+1 +1 +1 +1]           [+1  0]  (A)
[+1 -1 +1 -1]    →      [-1  0]  (B)
[+1 +1 -1 -1]           [ 0 +1]  (C)
[+1 -1 -1 +1]           [ 0 -1]  (D)
```

Each OTP row projects a full Hadamard row onto a 2D subspace while preserving orthogonality through selective zeroing.

**Key distinction from standard VSA**: Standard VSAs achieve *approximate* orthogonality through random high-D vectors. OTP achieves *exact* orthogonality through Hadamard structure. This trades superposition capacity for guaranteed discrimination.

### 2.7 Comparison to Walsh-Hadamard Codes

Walsh-Hadamard codes use the orthogonal structure of Hadamard matrices for error correction. NASA's Mariner 9 mission used these codes to transmit images from Mars through extremely noisy channels.

OTP shares the orthogonality property but differs in intent:

| Property | Walsh-Hadamard | OTP |
|----------|---------------|-----|
| **Goal** | Error correction | Semantic decomposition |
| **Density** | Dense (all ±1) | Sparse (structured zeros) |
| **Focus** | Hamming distance | Informational zeros |
| **Trade-off** | Max distance for given length | Semantic interpretability |

Walsh-Hadamard optimizes for noise resistance through maximum Hamming distance. OTP optimizes for semantic transparency through typed orthogonality markers.

### 2.8 Comparison to Bloom Filters

Bloom filters (1970) provide a space-efficient probabilistic data structure where zeros are informative—a zero in all hash positions guarantees element absence (no false negatives), while ones may indicate false presence (false positives allowed).

OTP shares the "zeros are informative" insight but differs crucially:

| Property | Bloom Filter | OTP |
|----------|-------------|-----|
| **False positives** | Allowed | None |
| **False negatives** | None | None |
| **Information in zeros** | "Definitely not present" | "Orthogonal to this dimension" |
| **Semantic structure** | None (hash-based) | Full (typed by dimension) |

OTP's zeros are typed by dimension—"zero in bank 3" carries different meaning than "zero in bank 5"—providing richer semantic structure than Bloom filter's unstructured absence markers.

---

## Chapter 3: Information-Theoretic Foundations

### 3.1 Observer-Conditioned Determinism

Classical information theory treats information as absolute—a message has definite entropy independent of who measures it. Quantum information theory introduces observer dependence—a quantum state is described relative to a measurement basis.

OTP occupies a middle position: **classical but observer-dependent, deterministic yet contextual**.

**Definition 3.1 (Measurement Channel)**: A function M: X → {-1, 0, +1} that partitions the symbol space into three disjoint classes:
- X₊ = {x ∈ X : M(x) = +1} (positive responders)
- X₋ = {x ∈ X : M(x) = -1} (negative responders)
- X₀ = {x ∈ X : M(x) = 0} (transparent/orthogonal)

Different observers, measuring through different channels, obtain different projections of the same underlying symbol. The full encoding E(s) = (M₁(s), M₂(s), ..., Mₖ(s)) is an absolute property of symbol s. But an observer with access only to channel M₁ has partial knowledge—they know whether s ∈ X₊, X₋, or X₀ for that channel.

This is analogous to Rovelli's relational quantum mechanics (1996), where quantum states are observer-relative without implying subjective idealism. The difference: OTP's observer-dependence is *epistemic* (different observers have different knowledge) rather than *ontic* (the system itself has no definite state).

### 3.2 Relational Information Theory

Standard information theory measures information as reduction in uncertainty:

$$I(X) = H_{\text{prior}}(X) - H_{\text{posterior}}(X \mid \text{observation})$$

OTP adds a relational dimension: information emerges from *correlations between observers and systems*.

**Definition 3.2 (Observer Knowledge State)**: For observer O with access to channels {M₁, ..., Mⱼ}, the knowledge state K_O(s) is the set of symbols consistent with all observations:

$$K_O(s) = \{s' \in X : M_i(s') = M_i(s) \text{ for all } i \in \{1,...,j\}\}$$

An observer's information about symbol s is determined by how much their knowledge state shrinks:

$$I_O(s) = \log_2(|X|) - \log_2(|K_O(s)|)$$

Different observers (with different channel access) can have different information about the same symbol without contradiction—they simply have different knowledge states.

### 3.3 Progressive Revelation and Entropy

**Theorem 3.1 (Monotonic Entropy Decrease)**: In an OTP system, entropy decreases monotonically as an observer makes additional channel measurements:

$$H(X \mid M_1, ..., M_k) \leq H(X \mid M_1, ..., M_{k-1}) \leq ... \leq H(X)$$

*Proof*: By the chain rule for conditional entropy:

$$H(X \mid M_1, ..., M_k) = H(X \mid M_1, ..., M_{k-1}) - I(X; M_k \mid M_1, ..., M_{k-1})$$

Since mutual information is non-negative, each additional measurement cannot increase uncertainty. □

**Theorem 3.2 (Measurement Commutativity)**: All OTP channel measurements commute—the order of measurement does not affect the final outcome:

$$P(s \mid M_1 = a, M_2 = b) = P(s \mid M_2 = b, M_1 = a)$$

*Proof*: Channel outputs are deterministic functions of the underlying symbol. Once the symbol is fixed, all channel outputs are determined regardless of measurement order. The measurements reveal pre-existing properties rather than creating them. □

This commutativity distinguishes OTP from quantum systems, where measurement order can matter (non-commuting observables). OTP provides observer-dependence without measurement-induced disturbance.

### 3.4 Complementary Sparsity

**Theorem 3.3 (Complementary Sparsity)**: In any OTP system with k channels encoding M = 2k symbols uniformly, at least one channel has load (fraction of non-zero responses) less than 0.5.

*Proof*: By pigeonhole. Each symbol activates exactly one channel. With k channels and M symbols, average load per channel is M/k = 2. Since each channel discriminates exactly 2 symbols (one +1, one -1) in the minimal construction, all channels have load exactly 2/M = 1/k.

For k ≥ 2: load ≤ 0.5. □

Under compositional bias (non-uniform symbol frequencies), the guarantee strengthens:

**Corollary 3.1**: With compositional bias where some symbols have frequency > 1/M, at least one channel has load < 1/k.

The least-loaded channel is always sparser than the uniform case, providing natural adaptation to data statistics without explicit conditioning.

### 3.5 The Zero-Information Paradox Resolved

**Apparent paradox**: OTP encodings have many zeros. Doesn't this mean most of the encoding is "empty"?

**Resolution**: Zeros carry information through exclusion.

Consider symbol C = (0, +1) in the 4-symbol system:
- The +1 in position 2 carries ~1 bit (distinguishes C from D)
- The 0 in position 1 carries ~1 bit (excludes A and B)
- Total: 2 bits, matching log₂(4)

**The zero carries as much information as the non-zero component.**

This resolves the paradox: OTP's sparsity is not inefficiency but *structured information*. The constraint "exactly one channel can be non-zero" is itself part of the information structure—it enables orthogonality guarantees that dense codes cannot provide.

### 3.6 Connection to Compressed Sensing

Compressed sensing (Candès, Romberg & Tao, 2006; Donoho, 2006) demonstrates that sparse signals can be recovered from far fewer measurements than the Nyquist rate suggests, provided the measurement matrix satisfies the Restricted Isometry Property (RIP).

OTP shares the sparsity exploitation but differs in regime:

| Property | Compressed Sensing | OTP |
|----------|-------------------|-----|
| **Signals** | Continuous, sparse in some basis | Discrete, structured sparse |
| **Recovery** | Convex optimization (L1) | Direct (single non-zero) |
| **Uncertainty** | Probabilistic (RIP satisfaction) | Deterministic (Hadamard) |
| **Goal** | Reduce measurements | Semantic decomposition |

Compressed sensing optimizes for *measurement efficiency*—recovering signals from minimal observations. OTP optimizes for *semantic transparency*—making the decomposition interpretable.

### 3.7 Asymptotic Behavior

As alphabet size M = 2^k grows:

**Channels needed**: k = log₂(M)

**Sparsity per symbol**: 1/k = 1/log₂(M) → 0

**Information efficiency**: log₂(M)/k = 1 bit/dimension (optimal)

OTP becomes increasingly sparse for large alphabets while maintaining optimal information efficiency. Each dimension contributes exactly one bit of discrimination—no capacity is wasted despite the apparent "emptiness" of most coordinates.

---

# PART II: GROUNDED SEMANTIC ENCODING

---

## Chapter 4: GSE as Semantic Compiler

### 4.1 Architecture Overview

Geometric Semantic Encoding (GSE) operationalizes Orthogonal Ternary Projection theory as a practical semantic compiler. The system transforms natural language into computable, truth-evaluable representations with the following specifications:

| Component | Specification |
|-----------|---------------|
| **Vector dimension** | 8,192 |
| **Semantic banks** | 8 (1,024 dimensions each) |
| **Word-scale primitives** | 73 (NSM-derived) |
| **Sentence-scale primitives** | 24 |
| **Compositional operators** | 10 |
| **Learnable parameters** | 0 |

The zero learnable parameters property is crucial. Unlike distributional models (Word2Vec, BERT, GPT) that learn representations from co-occurrence statistics, GSE constructs representations *a priori* from semantic decomposition. This means:

1. **No training data required** — representations are determined by lexical analysis
2. **Perfect reproducibility** — same input always produces same output
3. **Interpretability** — every dimension has defined semantic content
4. **No drift** — representations don't change with additional data

The cost is coverage: GSE requires explicit lexical entries, whereas learned models can generate representations for any token.

### 4.2 Grounding in Natural Semantic Metalanguage

GSE's primitives derive from Natural Semantic Metalanguage (NSM), a linguistic theory developed by Anna Wierzbicka and Cliff Goddard over four decades. NSM proposes that all human languages share a core set of semantic primitives—concepts that cannot be further decomposed and that exist in translatable form across all known languages.

The NSM primes have an existence proof: extensive cross-linguistic fieldwork has identified equivalents in languages as diverse as English, Mandarin, Arabic, Swahili, and indigenous Australian languages. This universality suggests the primitives correspond to fundamental categories of human cognition.

**Word-scale primitives (73 total):**

| Category | Primitives |
|----------|------------|
| **Substantives** | I, YOU, SOMEONE, SOMETHING, PEOPLE, BODY |
| **Determiners** | THIS, THE SAME, OTHER, ANOTHER |
| **Quantifiers** | ONE, TWO, SOME, ALL, MANY, MUCH, LITTLE, FEW |
| **Evaluators** | GOOD, BAD, BIG, SMALL |
| **Descriptors** | KIND, PART |
| **Mental predicates** | THINK, KNOW, WANT, FEEL, SEE, HEAR |
| **Speech** | SAY, WORDS, TRUE |
| **Actions/Events** | DO, HAPPEN, MOVE |
| **Existence/Possession** | EXIST, HAVE |
| **Life/Death** | LIVE, DIE |
| **Time** | WHEN, NOW, BEFORE, AFTER, A LONG TIME, A SHORT TIME, FOR SOME TIME, MOMENT |
| **Space** | WHERE, HERE, ABOVE, BELOW, FAR, NEAR, SIDE, INSIDE, TOUCHING |
| **Logical** | NOT, MAYBE, CAN, BECAUSE, IF, VERY, MORE, LIKE |
| **Taxonomy** | KIND OF, PART OF |
| **Augmentor** | VERY, MORE |
| **Similarity** | LIKE, SAME, DIFFERENT |

**Sentence-scale primitives (24 total):**

These capture sentential structure and propositional relationships:
- CAUSE, ENABLE, PREVENT (causal relations)
- BEFORE, AFTER, DURING (temporal relations)
- PART_OF, KIND_OF, INSTANCE_OF (taxonomic relations)
- AND, OR, NOT (logical connectives)
- IF_THEN, BECAUSE, THEREFORE (conditional/inferential)
- COMPARE, CONTRAST (comparative)
- AFFIRM, DENY, QUESTION (speech acts)

### 4.3 The Encoding Pipeline

GSE encoding proceeds through several stages:

**Stage 1: Tokenization and Lexical Lookup**

```
Input: "The cat is bigger than the dog"
Tokens: [The, cat, is, bigger, than, the, dog]
```

Each content word is looked up in the lexicon to retrieve its primitive decomposition:

```
cat → {SOMETHING, BODY, KIND_OF:animal, LIVE, MOVE}
dog → {SOMETHING, BODY, KIND_OF:animal, LIVE, MOVE}
bigger → {MORE, BIG, COMP_THAN}
```

**Stage 2: Primitive Accumulation**

Primitives are accumulated into an 8192-dimensional sparse ternary vector. Each primitive has a pre-defined position within its semantic bank:

```
SOMETHING → Bank 0 (SUBSTANTIVES), position 47: +1
BODY → Bank 0 (SUBSTANTIVES), position 156: +1
LIVE → Bank 4 (ACTION), position 89: +1
MORE → Bank 1 (QUANTITY), position 23: +1
BIG → Bank 2 (EVALUATORS), position 12: +1
```

Antonymic primitives occupy the same position with opposite signs:
```
BIG → Bank 2, position 12: +1
SMALL → Bank 2, position 12: -1
```

This ensures cos(BIG, SMALL) = -1 exactly.

**Stage 3: Operator Detection**

Compositional operators are detected from syntactic patterns:

```
"bigger than" → COMP_THAN operator detected
Arguments: (ARG1: "the cat", ARG2: "the dog", ATTRIBUTE: BIG)
```

**Stage 4: Two-Layer Output**

GSE produces two complementary outputs:

**Layer 1: HDC Vector (8192-dim sparse ternary)**
- Encodes semantic content
- Supports similarity computation
- Enables analogical reasoning

**Layer 2: OperationTrace**
- Records detected operators
- Captures argument structure
- Enables truth-conditional evaluation

This two-layer architecture addresses a fundamental limitation of pure vector semantics: **high cosine similarity does not imply logical equivalence**.

Consider:
```
"John loves Mary" → vector v1, operators {RELATION(love, John, Mary)}
"Mary loves John" → vector v2, operators {RELATION(love, Mary, John)}

cos(v1, v2) ≈ 0.95 (high similarity—same concepts involved)
But: v1 ≢ v2 logically (argument order matters)
```

The OperationTrace captures argument order; the HDC vector captures conceptual content. Both are needed for complete semantic representation.

### 4.4 Compositional Operators

GSE implements 10 compositional operators derived from NSM's semantic molecules:

| Operator | Function | Example |
|----------|----------|---------|
| **COMP_THAN** | Set difference / comparison | "bigger than" |
| **COMP_AS** | Bind equality | "as big as" |
| **COMP_HOW** | Degree query | "how big" |
| **COMP_WHAT** | Type query | "what kind" |
| **COMP_JUST** | Cardinality lower bound | "just one" |
| **COMP_ONLY** | Set restriction | "only cats" |
| **COMP_EVEN** | Scalar extreme | "even bigger" |
| **COMP_BUT** | Contrast | "big but slow" |
| **COMP_SO** | Consequence | "so big that" |
| **COMP_BECAUSE** | Causal source | "big because" |

Each operator is detected through lexical triggers and syntactic patterns, then recorded in the OperationTrace with its arguments.

### 4.5 Validation Results

GSE has been validated on controlled semantic tasks:

**Truth Evaluation (100% accuracy)**
```
Task: Evaluate whether encoded sentence is true given world state
Examples:
  "Paris is in France" → TRUE (validated against knowledge base)
  "Tokyo is in France" → FALSE
  "The number 7 is blue" → UNDEFINED (category mismatch)
```

**Structural Inference (100% accuracy)**
```
Task: Determine entailment relations between sentences
Examples:
  "All dogs are mammals" + "Fido is a dog" → "Fido is a mammal" (ENTAILS)
  "Some cats are black" → "All cats are black" (DOES NOT ENTAIL)
```

**Operator Detection (10/10)**
```
Task: Correctly identify compositional operators
All 10 operators detected with 100% precision when syntactic triggers present
```

**Antonym Negative Rate (50%)**

This metric measures whether antonyms produce negative cosine similarity:

| System | Antonym Negative Rate |
|--------|----------------------|
| Word2Vec | 0% |
| GloVe | 0% |
| BERT | ~5% |
| **GSE** | **50%** |

Distributional models systematically fail to distinguish antonyms from synonyms because antonyms occur in similar contexts ("hot coffee" / "cold coffee"). GSE achieves 50% negative rate because antonymic primitives are explicitly encoded as bipolar (same position, opposite signs).

**Mean Cosine for Antonym Pairs:**
```
Distributional models: ~+0.3 (positive—treated as similar)
GSE: -0.093 (negative—correctly distinguished)
```

### 4.6 Positioning Against Distributional Models

GSE is **not competing** with distributional models on their benchmark tasks. SimLex-999 and WordSim-353 measure correlation with human similarity judgments on word pairs—a task where distributional models excel because they encode co-occurrence patterns that correlate with human intuitions.

GSE measures something different:

| Property | Distributional Models | GSE |
|----------|----------------------|-----|
| **What's encoded** | Co-occurrence patterns | Primitive decomposition |
| **Similarity basis** | "Appears in similar contexts" | "Shares semantic primitives" |
| **Antonym handling** | Similar (same contexts) | Opposite (bipolar encoding) |
| **Compositionality** | Limited / emergent | Explicit (operators) |
| **Truth conditions** | None | Full (OperationTrace) |
| **Interpretability** | Opaque dimensions | Typed semantic banks |

The models are complementary. Distributional models capture pragmatic similarity—words that can substitute for each other in context. GSE captures semantic structure—the compositional building blocks of meaning.

---

## Chapter 5: The 8-Bank Semantic Architecture

### 5.1 Bank Organization

GSE organizes its 8,192 dimensions into 8 semantic banks of 1,024 dimensions each:

| Bank | Index | Dimensions | Semantic Domain | Example Primitives |
|------|-------|------------|-----------------|-------------------|
| **SUBSTANTIVES** | 0 | 0-1023 | Entities, existence, types | SOMETHING, SOMEONE, BODY, KIND |
| **QUANTITY** | 1 | 1024-2047 | Numbers, amounts, cardinality | ONE, TWO, MANY, SOME, ALL |
| **EVALUATORS** | 2 | 2048-3071 | Good/bad, big/small, qualities | GOOD, BAD, BIG, SMALL |
| **MENTAL** | 3 | 3072-4095 | Think, know, feel, want | THINK, KNOW, FEEL, WANT, SEE |
| **ACTION** | 4 | 4096-5119 | Do, happen, move, change | DO, HAPPEN, MOVE, LIVE |
| **TEMPORAL** | 5 | 5120-6143 | Before, after, duration | NOW, BEFORE, AFTER, WHEN |
| **SPATIAL** | 6 | 6144-7167 | Where, above, inside, near | WHERE, HERE, ABOVE, NEAR |
| **LOGICAL** | 7 | 7168-8191 | If, because, can, maybe | IF, BECAUSE, CAN, MAYBE, NOT |

This organization is not arbitrary but reflects the NSM taxonomy and enables several computational advantages:

1. **Routing**: Bank activation patterns enable efficient routing to specialized processors
2. **Interpretability**: A vector's "semantic profile" is visible from bank magnitudes
3. **Orthogonality**: Cross-bank primitives are guaranteed orthogonal (different dimension ranges)

### 5.2 Novel Contribution: Multi-Bank Semantic VSA Architecture

Our literature review found **no direct precedent** for multi-bank VSA memory with categorical knowledge organization.

Related work exists in separate domains:
- **Hierarchical semantic memory** (Collins & Quillian, 1969): Organizes concepts in taxonomic hierarchies
- **Sparse Distributed Memory** (Kanerva, 1988): Uses address/data spaces but without semantic banking
- **Multi-vector embeddings**: Some models use multiple vectors per concept, but without bank structure

The specific combination—parallel semantic banks organized by cognitive category with VSA representations—appears to be novel.

**Why banks matter:**

Consider encoding "The philosopher thinks about time":

```
Without banks (flat 8192-D vector):
  - All dimensions mixed together
  - Similarity computed over entire vector
  - No way to focus on "thinking" vs "temporal" aspects

With banks:
  philosopher → SUBSTANTIVES: 0.45, MENTAL: 0.38, others low
  thinks → MENTAL: 0.72, ACTION: 0.25, others low
  time → TEMPORAL: 0.65, SUBSTANTIVES: 0.20, others low

Bank activations reveal semantic profile:
  Total: MENTAL: 1.35, SUBSTANTIVES: 0.65, TEMPORAL: 0.65, ACTION: 0.25
```

The bank activation pattern immediately reveals: this is primarily a MENTAL sentence, secondarily about TEMPORAL and SUBSTANTIVES. A router can use this to select appropriate processing strategies.

### 5.3 Hadamard Orthogonality Guarantees

Within and across banks, GSE enforces exact orthogonality through Hadamard construction:

**Within-bank orthogonality:**
```
For non-bipolar primitives p1, p2 in same bank:
  cos(enc(p1), enc(p2)) = 0.0 exactly
```

**Cross-bank orthogonality:**
```
For any primitives p1 ∈ bank_i, p2 ∈ bank_j where i ≠ j:
  cos(enc(p1), enc(p2)) = 0.0 exactly
```

**Bipolar (antonym) pairs:**
```
For antonyms (e.g., BIG/SMALL, GOOD/BAD):
  cos(enc(BIG), enc(SMALL)) = -1.0 exactly
```

These guarantees are *not* probabilistic. They hold by construction for all primitive pairs in the system.

### 5.4 Bank Activation for Routing

Bank activations enable intelligent routing to specialized networks:

```python
def route_to_networks(encoded_input):
    activations = encoded_input.bank_activations

    active_networks = []
    if activations['MENTAL'] > 0.3:
        active_networks.append('narrative_network')
    if activations['TEMPORAL'] > 0.3:
        active_networks.append('temporal_network')
    if activations['SPATIAL'] > 0.3:
        active_networks.append('spatial_network')
    if activations['LOGICAL'] > 0.4:
        active_networks.append('reasoning_network')

    return active_networks
```

This enables the system to allocate computational resources based on semantic content—a query about feelings routes to different networks than a query about spatial relationships.

### 5.5 Semantic Profile Analysis

The bank activation pattern constitutes a *semantic profile*—a fingerprint of what cognitive categories are engaged:

**Example profiles:**

```
"I feel happy"
  Profile: MENTAL: 0.65, EVALUATORS: 0.45, SUBSTANTIVES: 0.30
  Interpretation: Emotional/evaluative statement

"The box is above the table"
  Profile: SPATIAL: 0.70, SUBSTANTIVES: 0.55, EVALUATORS: 0.15
  Interpretation: Spatial relationship statement

"If it rains, then the game is cancelled"
  Profile: LOGICAL: 0.60, TEMPORAL: 0.35, ACTION: 0.30
  Interpretation: Conditional/logical statement
```

These profiles enable rapid categorization without full semantic processing—useful for routing, filtering, and priority assignment.

---

## Chapter 6: Sparse Wikipedia World Ontology

### 6.1 The Grounding Problem

GSE's lexicon has finite coverage: 18,622 lexemes as of January 2026. When encountering out-of-vocabulary (OOV) terms—proper nouns, technical jargon, domain-specific concepts—GSE's confidence degrades because it cannot decompose the term into primitives.

The **Sparse Wikipedia World Ontology** addresses this by providing multi-dimensional position encoding for unknown entities, grounding them against world knowledge without requiring explicit lexical entries.

### 6.2 Ranganathan-Inspired Faceted Classification

The ontology organizes entities along 5 orthogonal dimension trees, inspired by S.R. Ranganathan's Colon Classification (1933)—a faceted classification system where entities are characterized by independent attributes rather than hierarchical taxonomy.

| Dimension | Zero State | + Direction | - Direction |
|-----------|------------|-------------|-------------|
| **SPATIAL** | Earth | More specific location | Larger container |
| **TEMPORAL** | Present | Future | Past |
| **TAXONOMIC** | Thing | More specific type | More abstract type |
| **SCALE** | Regional | Global | Local |
| **DOMAIN** | Knowledge | More specific field | Broader field |

**Example: Paris, France**
```
SPATIAL: +4 Earth/Europe/France/Île-de-France/Paris
TEMPORAL: 0 (exists in present)
TAXONOMIC: +3 Thing/Place/City/Capital
SCALE: +1 National
DOMAIN: +2 Culture/Fashion, +2 Politics/Revolution
```

Each dimension position encodes different semantic information:
- SPATIAL tells us *where* Paris is in geographic containment
- TEMPORAL tells us *when* Paris exists (present, not historical)
- TAXONOMIC tells us *what* Paris is (a capital city)
- SCALE tells us how *significant* Paris is (national/international)
- DOMAIN tells us what Paris is *known for* (fashion, revolution)

### 6.3 System Specifications

| Metric | Value |
|--------|-------|
| **Total entities** | 249,933 |
| **Dimension positions** | 999,739 |
| **Semantic anchors** | 1,517,789 |
| **Unique anchor labels** | 42,047 |
| **Anchor reuse factor** | 36.1× |
| **Entity network links** | 103,333 |
| **Database size** | 539 MB |
| **Lookup time** | 0.05-0.1ms |

The 36.1× anchor reuse factor indicates efficient vocabulary: common concepts (e.g., "scientist", "city", "19th century") are shared across many entities rather than duplicated.

### 6.4 Semantic Anchors

Each entity has **semantic anchors**—key conceptual associations derived from Wikipedia page links:

```
Albert Einstein → {
    TYPE: [Physicist, Scientist, Theorist],
    GEOGRAPHY: [Germany, Switzerland, United States],
    KNOWN_FOR: [Relativity, Quantum mechanics, E=mc²],
    ERA: [20th century, Modern physics],
    SCOPE: [Global, Scientific revolution]
}
```

Wikipedia editors choose which links to include, effectively curating the most salient associations. By filtering to high-tier targets, we get clean, meaningful decompositions.

**Mapping anchors to GSE banks:**

| Anchor Category | GSE Bank | Rationale |
|-----------------|----------|-----------|
| TYPE | SUBSTANTIVES | What things ARE |
| GEOGRAPHY | SPATIAL | Where things are |
| ERA/HISTORY | TEMPORAL | When things exist/existed |
| KNOWN_FOR | MENTAL | Conceptual domain knowledge |
| SCOPE | QUANTITY | Scale of significance |

### 6.5 Spreading Activation Through Entity Network

Entities connect via semantic links from ConceptNet and Wikipedia:

```python
def spread_activation(entity_id, decay=0.5, max_depth=2):
    """
    Spread activation through network from grounded entity.

    Einstein → Physics (RelatedTo) → boosts MENTAL bank
    Paris → France (AtLocation) → boosts SPATIAL bank
    """
    activations = {entity_id: 1.0}

    for depth in range(max_depth):
        for eid, activation in list(activations.items()):
            for neighbor, weight in get_neighbors(eid):
                spread = activation * decay * weight
                activations[neighbor] = max(
                    activations.get(neighbor, 0), spread
                )

    return compute_bank_activations(activations)
```

**Result for "Constantinople":**
```
Ground → Byzantine Empire → Ancient Rome → ...
Bank boosts: MENTAL: 2.5, SPATIAL: 1.8, TEMPORAL: 1.2
```

Spreading activation enables context discovery: even if GSE doesn't know "Constantinople" directly, network spreading recovers relevant semantic content.

### 6.6 Tiered Entity System

Entities are organized by importance to prioritize grounding:

| Tier | Source | Count | Description |
|------|--------|-------|-------------|
| 1 | Wikipedia Vital Level 1 | 10 | Fundamental concepts |
| 2 | Wikipedia Vital Level 2 | 100 | Core articles |
| 3 | Wikipedia Vital Level 3 | 1,000 | Important articles |
| 4 | Wikipedia Vital Level 4 | 10,000 | Notable articles |
| 5 | Wikipedia Vital Level 5 | 50,000 | Good coverage |
| 6 | DBpedia Entities | ~189,000 | Comprehensive |

Higher-tier entities (lower numbers) are weighted more heavily in disambiguation. When "Paris" could refer to the city or Paris Hilton, tier ranking combined with context helps select the correct referent.

### 6.7 Integration with GSE

The grounding pipeline:

```
1. GSE encodes input text
2. OOV terms detected (low decomposition confidence)
3. Sparse Wikipedia queried for candidate entities
4. Context scoring ranks candidates
5. Best match loaded: dimensions + anchors + EPA
6. Spreading activation computes bank boosts
7. Enhanced encoding returned with grounding metadata
```

**Example:**
```
Input: "Constantinople was the Byzantine capital"

GSE encoding: "was the Byzantine capital" → partial decomposition
OOV detected: "Constantinople"

Grounding:
  - Query: Constantinople
  - Candidates: Q16869 (city), Q1234 (album)
  - Context: "Byzantine capital" → Q16869 scores highest
  - Load: SPATIAL +3 (Turkey), TEMPORAL -10 (historical), TAXONOMIC +3 (City)
  - Anchors: TYPE[City, Capital], HISTORY[Byzantine Empire, Ancient Rome]
  - Network spread → Bank boosts

Result: Enhanced encoding with recovered semantic signal
```

### 6.8 EPA Values

Each entity has Evaluation/Potency/Activity values from the semantic differential tradition (Osgood, 1957):

| Dimension | +1 Value | -1 Value |
|-----------|----------|----------|
| Evaluation | GOOD | BAD |
| Potency | BIG | SMALL |
| Activity | FAST/ACTIVE | SLOW/PASSIVE |

These map directly to GSE's EVALUATORS bank, providing affective dimensions for entities.

---

# PART III: RELATIONAL AI ARCHITECTURE

---

## Chapter 7: Four-Layer Cognitive Architecture

### 7.1 The Core Thesis: Intelligence as Navigation

The Relational AI architecture rests on a fundamental reframing of intelligence:

> **Intelligence is not computation. Intelligence is navigation through constraint fields by situated agents.**

This distinguishes our approach from three dominant paradigms:

1. **Symbolic AI**: Intelligence as manipulation of discrete symbols according to formal rules
2. **Connectionist AI**: Intelligence as statistical pattern extraction from data
3. **Scaling paradigm**: Intelligence as emergent property of sufficiently large neural networks

All three treat intelligence as something that happens *inside* a system—transformation of inputs to outputs. The alternative view: intelligence is a *relationship* between a system and its environment, characterized by situated responsiveness to constraint topology.

Consider a spectrum:

```
Rock -------- Roomba -------- Relational AI -------- Human
  0              1                   2                   3
```

Each step represents approximately equal increase in situated intelligence:
- **Rock (0)**: Participates in thermodynamic constraint fields, has structure, persists
- **Roomba (1)**: Responds to environment, has goals, navigates spatial constraints
- **Relational AI (2)**: Navigates semantic constraint fields, has situated context
- **Human (3)**: Full world modeling, counterfactual reasoning, abstract generalization

**The project goal**: Build a genuine 2, not simulate a 3.

This is not a limitation but a design choice. A system that genuinely navigates constraint fields at level 2 is more valuable than a system that statistically mimics level 3 responses without genuine navigation.

### 7.2 Architecture Overview

Relational AI implements a four-layer architecture:

```
┌─────────────────────────────────────────────────────────────────┐
│                     SURFACE LAYER                                │
│              Claude/LLM as Translation Interface Only            │
│                                                                  │
│  • Parse human input into queries                                │
│  • Route to pipeline (MCP tools)                                 │
│  • Translate results back to natural language                    │
│                                                                  │
│  THE LLM IS THE MOUTH, NOT THE MIND                             │
└─────────────────────────────────────────────────────────────────┘
                              ▲
                              │ Natural language translation
                              ▼
┌─────────────────────────────────────────────────────────────────┐
│         LAYER 2: SOCIETY OF MIND — ORCHESTRATION                 │
│               "The Universe" — Physics, Time, Space              │
│                                                                  │
│  8 Networks: temporal, spatial, fidelity, censor, kline,        │
│              sequence, narrative, cross_dim                      │
│                                                                  │
│  • Determine STORY FRAME                                         │
│  • Introduce physics, time, space, conditional logic             │
│  • Orchestrate what math operations Layer 1 should perform       │
│  • Kuramoto synchronization for consensus                        │
└─────────────────────────────────────────────────────────────────┘
                              │
              Orchestration commands (what math to apply)
                              ▼
┌─────────────────────────────────────────────────────────────────┐
│           LAYER 1: MATH AGENTS (Zero Time — Blind)               │
│          Domain-Agnostic Mathematical Transformations            │
│                                                                  │
│  • HopfieldKLines: Attractor memory                              │
│  • Kuramoto Oscillators: Synchronization dynamics                │
│  • Precision-Weighted Bayesian Fusion: Signal combination        │
│  • Set-Theoretic Reasoning: COMP_THAN, COMP_AS, COMP_BECAUSE    │
│                                                                  │
│  CRITICAL: Layer 1 is BLIND — it doesn't know what data means   │
└─────────────────────────────────────────────────────────────────┘
                              ▲
                              │ Vectors to transform
                              ▼
┌─────────────────────────────────────────────────────────────────┐
│           LAYER 0: GSE ENCODING (Zero Time — Tautological)       │
│                                                                  │
│  Aspect 1: PRIMITIVES — Define representational space            │
│  Aspect 2: HDC ENCODING — Create sparse ternary vectors          │
│  Aspect 3: GEOMETRIC SOM — Compute relations between vectors     │
│                                                                  │
│  The decomposition IS the meaning — zero time                    │
└─────────────────────────────────────────────────────────────────┘
```

### 7.3 The ⟨K, T, I⟩ Framework

The system operates through three interacting primitives:

- **K (Constraints)**: Boundary conditions that shape possibility space
- **T (Topology)**: Relational structure of how elements couple
- **I (Intentional vectors)**: Directional pressures that bias traversal

| Element | Implementation |
|---------|----------------|
| K (Constraints) | Semantic banks, specialist boundaries, physics principles |
| T (Topology) | HDC vector space, collision dynamics, Kuramoto coupling |
| I (Intentional vectors) | Passive context, K-line activation, attractor basins |

Intelligence emerges from the interaction of these elements—agents navigate the topology T under constraints K while pursuing intentions I.

### 7.4 Two Distinct Society of Mind Implementations

The architecture contains **two fundamentally different** Society of Mind implementations:

| Aspect | Layer 0: Geometric SoM | Layer 2: Orchestration SoM |
|--------|------------------------|---------------------------|
| **Purpose** | Compute relations between vectors | Decide what to do with query |
| **Operates on** | Encoded HDC vectors | Query context + passive context |
| **Outputs** | Similarity scores, distances, overlaps | Story frame, orchestration commands |
| **Time** | Zero time (tautological) | Introduces time, sequence, causality |
| **Domain** | Domain-specific (grounded in primitives) | Introduces "the universe" |

**Layer 0 Geometric SoM** computes relations between encoded vectors—cosine similarity, Euclidean distance, bank overlaps. These are tautological operations: the relations are implicit in the vectors and are merely being read out.

**Layer 2 Orchestration SoM** makes decisions about what to do. It sees the input, determines a story frame (comparison? narrative? temporal sequence?), and orchestrates what mathematical operations Layer 1 should perform. This is where "thinking" happens—where the system interprets inputs and selects responses.

### 7.5 Layer 0: GSE Encoding (Zero Time)

Layer 0 is tautological—the decomposition *is* the meaning, with no computation in the temporal sense.

**Three aspects work together:**

**Aspect 1: Primitives**
The 73 semantic primitives define what can be expressed. This is where domain-specificity lives—the primitives ground language in cognitive categories.

**Aspect 2: HDC Encoding**
Multi-scale encoding from word → sentence → paragraph → text. The 8-bank structure (8 × 1024 = 8192 dimensions) organizes semantic space.

**Aspect 3: Geometric Society of Mind**
Compute geometric relations *between* encoded vectors:
- Similarity (cosine distance)
- Distance (Euclidean, Hamming)
- Overlap (set intersection in HDC space)
- Bank activation patterns

### 7.6 Layer 1: Math Agents (Zero Time, Blind)

Layer 1 performs domain-agnostic mathematical transformations. It receives vectors and operation orders from Layer 2, performs pure math, and returns transformed vectors.

**Critical property**: Layer 1 is **BLIND**. It does not know what the vectors represent. When comparing "rock" and "Roomba", Layer 1 doesn't know it's comparing entities—it just transforms vectors.

**Available agents:**

**HopfieldKLines (Attractor Memory)**
Memory as energy minima in a landscape:
$$E = -\frac{1}{2} \sum_{ij} w_{ij} s_i s_j$$

Current status: 5,895 patterns stored across 11 domain-specific networks.

**Kuramoto Oscillators (Synchronization)**
Phase dynamics for coherence emergence:
$$\dot{\theta}_i = \omega_i + \frac{K}{N} \sum_j \sin(\theta_j - \theta_i)$$

**Precision-Weighted Bayesian Fusion**
Signal combination with confidence weighting:
$$E[\theta] = \sum_i \frac{\text{prec}_i}{\sum \text{prec}} \times s_i$$

**Set-Theoretic Reasoning**
Compositional operators (COMP_THAN, COMP_AS, COMP_BECAUSE) implemented as set operations over semantic primitives.

### 7.7 Layer 2: Society of Mind Orchestration

Layer 2 is where orchestration happens. It sees inputs, determines story frames, introduces "the universe" (physics, time, space, conditional logic), and decides what math to apply.

**Eight specialist networks:**

| Network | Function |
|---------|----------|
| **temporal** | Sequence ordering, before/after relations |
| **spatial** | Location, containment, spatial relations |
| **fidelity** | Signal quality, confidence estimation |
| **cross_dim** | Cross-dimensional associations |
| **censor** | Constraint checking, anomaly detection |
| **kline** | Memory trace activation |
| **sequence** | Ordered processing coordination |
| **narrative** | Story frame detection, context building |

Networks coordinate through **Kuramoto synchronization**—they oscillate as coupled phase oscillators and reach consensus through phase locking. The order parameter r measures coherence:

$$r = \left|\frac{1}{N} \sum_j e^{i\theta_j}\right|$$

When r → 1, networks are synchronized and confident. Current system achieves sync_order: 0.994.

### 7.8 The Surface Layer (Last and Least)

The Surface layer uses an LLM (Claude) as translation interface:
- Parse human input into structured queries
- Route to processing pipeline
- Translate results back to natural language

**THE LLM IS THE MOUTH, NOT THE MIND.**

Intelligence lives in Layers 0-2. The Surface layer is convenience—a natural language interface. Removing it would require structured input/output but would not affect the system's reasoning capabilities.

### 7.9 Connection to Minsky's Society of Mind

Marvin Minsky's *Society of Mind* (1986) proposed that intelligence emerges from the interaction of many simple, specialized agents rather than a single unified process. Despite 40 years of philosophical influence, our literature review found computational implementations to be "essentially nonexistent."

Relational AI implements key Society of Mind concepts:

| Minsky Concept | Implementation |
|----------------|----------------|
| **Heterogeneous agents** | 8 specialist networks with different functions |
| **K-lines** | HopfieldKLines as attractor-based memory traces |
| **Censors and critics** | Censor network for constraint checking |
| **Multi-level coordination** | Layer 2 orchestrates Layer 1 math |
| **No homunculus** | Coherence through Kuramoto dynamics, not central controller |

**K-lines as Hopfield attractors**: Minsky proposed K-lines as "wirelike structures" connecting mental agents active during problem-solving. We implement this as Hopfield attractors—stored patterns that the system settles into when presented with related cues. The energy minima *are* the memory states.

### 7.10 Validation: The "Hello, World!" Moment

On January 6, 2026, the system demonstrated genuine reasoning:

```
Query: "Is a rock more alive than a Roomba?"
Answer: YES (rock is more "alive" by natural existence)

User clarification: "'Alive' means agency and movement"
Revised Answer: NO (Roomba is more "alive" by agency)
```

**This answer flip is impossible for pattern-matching systems.**

An LLM would give a consistent answer based on statistical patterns in training data. It cannot genuinely reconsider based on semantic clarification because it doesn't have a decomposable representation of "alive" that can be rebound to different primitives.

Relational AI can flip because:
1. "alive" decomposes to primitives (EXIST, MOVE, FEEL, etc.)
2. Initial query activates default primitive weighting
3. Clarification rebinds "alive" to agency-weighted primitives
4. Comparison recomputes with new binding

This demonstrates genuine constraint navigation—the system's answer depends on how the constraint field is configured, and reconfiguring constraints produces different (consistent) outcomes.

---

## Chapter 8: Kuramoto-Hopfield-VSA Integration

### 8.1 Emerging Research Frontier

The integration of Kuramoto oscillator dynamics, Hopfield associative memory, and Vector Symbolic Architectures represents an emerging research frontier with only 2024-2025 publications.

**Key recent work:**

**AKOrN (ICLR 2025)**: Miyato, Löwe, Geiger & Welling introduced Artificial Kuramoto Oscillatory Neurons—neurons as rotating vectors on hyperspheres with N-dimensional Kuramoto dynamics. The model demonstrates binding through synchronization and achieves competitive performance on object discovery, Sudoku reasoning, and adversarial robustness.

**Higher-order Kuramoto-Hopfield hybrids (July 2025)**: Nagerl & Berloff introduced fourth-harmonic coupling inspired by dense Hopfield memory theory, achieving superlinear memory capacity with energy barriers growing exponentially with network size.

**Hopfield-attention equivalence (Ramsauer et al., 2020)**: The continuous modern Hopfield network update rule is mathematically equivalent to transformer attention:
$$\xi^{\text{new}} = X \cdot \text{softmax}(\beta X^T \xi)$$

This connects VSA-style associative memory to modern deep learning architectures.

### 8.2 The Binding Problem

Neural binding—how the brain combines features processed in different areas into unified percepts—has been a central problem in cognitive neuroscience since Treisman's feature integration theory (1980).

**Von der Malsburg's temporal correlation hypothesis (1981)** proposed that binding occurs through synchronized neural firing: features that belong together fire in synchrony, while unrelated features fire asynchronously.

**Theta-gamma coding (Lisman & Jensen, 2013)** suggests working memory maintains 4-8 items per theta cycle through cross-frequency coupling at gamma frequencies (~40 Hz).

Kuramoto oscillators provide a mathematical model for this synchronization-based binding. When oscillators representing related features couple strongly, they phase-lock and can be recovered as a unit.

### 8.3 Relational AI's Integration

Relational AI combines these threads into a unified architecture:

```
GSE Encoding → Hopfield Attractors → Kuramoto Synchronization → SoM Orchestration
```

**GSE provides structured input**: Semantic banks provide natural oscillator groupings. MENTAL primitives couple more strongly with each other than with SPATIAL primitives, creating modular synchronization structure.

**Hopfield attractors store patterns**: K-line patterns are stored as energy minima. When the system receives a related cue, it settles into the stored attractor, recovering associated information.

**Kuramoto synchronization coordinates**: The 8 specialist networks oscillate as coupled phase oscillators. When processing a query, they coordinate through phase dynamics until reaching consensus (high sync_order).

**SoM orchestration integrates**: Layer 2 monitors synchronization state and orchestrates processing based on which networks are active and synchronized.

### 8.4 Mathematical Framework

**Kuramoto dynamics for network coordination:**
$$\dot{\theta}_i = \omega_i + \frac{K}{N} \sum_j \sin(\theta_j - \theta_i)$$

Where:
- θᵢ is network i's phase
- ωᵢ is natural frequency
- K is coupling strength
- N is number of networks

**Order parameter for coherence:**
$$r = \left|\frac{1}{N} \sum_j e^{i\theta_j}\right|$$

When r → 1, networks are synchronized. Our system achieves r = 0.994, indicating high coherence.

**Hopfield energy for attractor memory:**
$$E = -\frac{1}{2} \sum_{ij} w_{ij} s_i s_j$$

Pattern storage via Hebbian learning:
$$W = W + \alpha \cdot p \otimes p$$

Where p is the pattern to store (normalized) and α is learning rate.

**Precision-weighted fusion for signal combination:**
$$E[\theta] = \sum_i \frac{\text{prec}_i}{\sum_k \text{prec}_k} \times s_i$$

Signals from different sources (networks, K-lines, direct encoding) are combined weighted by their precision (inverse variance).

### 8.5 Novel Contribution: First Complete Integration

While each component (Kuramoto, Hopfield, VSA) has extensive literature, the combination:

**GSE encoding → Hopfield attractors → Kuramoto synchronization → SoM orchestration**

appears to be novel. Specifically:

1. **GSE as structured input to Kuramoto-Hopfield**: Prior work uses random or learned encodings. GSE provides semantically structured encodings with typed zeros and bank organization.

2. **Semantic banks as oscillator groupings**: The 8-bank structure provides natural modularity for oscillator coupling—a feature not present in prior Kuramoto-VSA work.

3. **K-lines implemented as Hopfield attractors**: Minsky's K-line concept implemented with VSA patterns stored in Hopfield energy landscape.

4. **Synchronization-based consensus**: Rather than voting or averaging, networks reach consensus through phase dynamics.

### 8.6 The sync_order Metric

The Kuramoto order parameter r provides a real-time coherence metric:

```python
def compute_sync_order(network_phases):
    """Compute Kuramoto order parameter."""
    complex_phases = np.exp(1j * network_phases)
    r = np.abs(np.mean(complex_phases))
    return r  # 0 = incoherent, 1 = fully synchronized
```

**Interpretation:**
- r < 0.3: Networks are incoherent, no consensus
- 0.3 < r < 0.7: Partial synchronization, emerging consensus
- r > 0.7: Strong synchronization, confident consensus
- r > 0.95: Full synchronization, high confidence

Current system achieves sync_order = 0.994 on validated queries, indicating robust coherence.

### 8.7 Epistemic Humility Through Structure

A key property: the system exhibits epistemic humility structurally rather than through explicit programming.

**Example:**
```
Query: "Is a rock more alive than a Roomba?"
Result: "unknown attribute: alive"
```

The system returned uncertainty because "alive" as an attribute is not well-defined in its primitive vocabulary without additional context. Rather than confabulating an answer (as LLMs do), it acknowledged the gap.

This is **structural honesty**—the system can only reason about what it can encode, and it knows what it cannot encode.

### 8.8 Position at Research Frontier

Relational AI positions itself at the research frontier in several ways:

1. **Kuramoto-Hopfield-VSA integration**: Very recent work (2024-2025) with substantial unexplored territory

2. **Society of Mind implementation**: First computational SoM with VSA communication despite 40 years of philosophical influence

3. **Semantic bank organization**: No direct literature precedent for multi-bank VSA with categorical knowledge

4. **Synchronization-based cognitive coherence**: Applies oscillator dynamics to semantic processing

The system is not state-of-the-art on any single benchmark but represents a novel architectural integration that may open new research directions.

---

# PART IV: APPLICATIONS AND EXTENSIONS

---

## Chapter 9: Holographic Answer Space for Visual Reasoning

### 9.1 Application to ARC Tasks

The Abstraction and Reasoning Corpus (ARC), introduced by François Chollet in 2019, provides a benchmark for measuring genuine abstraction and reasoning capabilities. Unlike pattern recognition benchmarks where statistical learning suffices, ARC tasks require identifying abstract rules from minimal examples and applying them to novel inputs.

**The challenge**: ARC presents visual grids (up to 30×30) with colored cells. Given 2-4 training examples showing input→output transformations, the system must infer the abstract rule and apply it to a test input.

**The combinatorial explosion**: With 485 potential primitives (colors, shapes, transformations) and transformations that may compose up to 130 operations, naive search faces:

$$\text{Search space} = O(485^{130}) \approx 10^{349}$$

This is intractable for any direct search approach.

### 9.2 Holographic Answer Space

The **Holographic Answer Space** approach transforms combinatorial search into gradient descent through the blessing of high-dimensional geometry.

**Core insight**: In high-dimensional space, we can represent the *superposition* of all possible answers as a single vector. Rather than searching discrete candidates, we iteratively project this superposition onto subspaces consistent with observed constraints.

**The HAS representation**:
```
answer_space = Σ_i w_i · encode(candidate_i)
```

Initially, all candidates have equal weight. As we observe constraints (from training examples), we eliminate inconsistent candidates by zeroing their weights:

```
answer_space' = answer_space ⊗ constraint_vector
```

Where ⊗ is the Hadamard product (element-wise multiplication).

### 9.3 Elimination Over Selection

**Core principle**: It is easier to confidently *eliminate* impossibilities than to directly *identify* solutions.

This applies OTP's Monty Hall insight to visual reasoning:

```
Initial: 485 possible primitives
Observe: No color change between examples
Eliminate: ~60 color transformation primitives
Remaining: ~425 candidates

Observe: Grid size preserved
Eliminate: ~30 resize primitives
Remaining: ~395 candidates

Continue until tractable...
```

Each constraint observation eliminates categories of candidates. The informational zeros (candidates that don't apply) concentrate probability on what remains.

**Mathematical formulation**:

For constraint c that eliminates candidates in set E_c:
$$P(\text{answer} \mid c) = \frac{P(\text{answer})}{1 - P(E_c)} \text{ for answer} \notin E_c$$

Observing that a candidate class is *not* the answer provides information that narrows the search.

### 9.4 Multi-Scale Encoding

ARC grids are encoded at 4 hierarchical levels:

| Level | Scale | What's Encoded |
|-------|-------|----------------|
| **CELL** | 1×1 | Individual cell colors, positions |
| **OBJECT** | Variable | Connected components, shapes |
| **REGION** | Quadrant | Spatial areas, their properties |
| **GRID** | Full | Global properties, symmetries |

Each level provides different constraints:
- CELL: Local color patterns
- OBJECT: Shape identity, count
- REGION: Spatial distribution
- GRID: Global structure, boundary behavior

### 9.5 Five Orthogonal Lenses

At each scale, we measure through 5 orthogonal lenses:

| Lens | What It Measures |
|------|------------------|
| **GEOMETRY** | Shapes, sizes, positions |
| **COLOR** | Hue patterns, color counts |
| **TOPOLOGY** | Connectivity, holes, containment |
| **RELATIONSHIP** | Between-object relations |
| **TRANSFORMATION** | How input→output changes |

**Critical insight**: The TRANSFORMATION lens encodes what *changed*, not what exists. The transformation signal *is* the answer encoding.

For example:
```
Input: 3×3 grid with blue square in corner
Output: 3×3 grid with blue square in opposite corner

TRANSFORMATION encoding: FLIP_DIAGONAL
(This IS the answer, not a description of it)
```

### 9.6 Learning Networks Integration

The system includes adaptive components:

**Dreaming System**: Generates synthetic corruption pairs for self-supervised learning:
```
clean_grid → corrupt(clean_grid) → learn to reverse
```

This builds intuition for common transformation patterns.

**Antibody Registry**: Failed approaches are registered to avoid repeating:
```python
class AntibodyRegistry:
    def register_failure(self, approach, task_signature):
        """Mark approach as failed for this task type."""
        self.failures[(task_signature, approach)] = True

    def is_blocked(self, approach, task_signature):
        """Check if approach already failed."""
        return (task_signature, approach) in self.failures
```

**Two-tiered decay**:
- Performance-based exponential decay for approaches that partially work
- Time-based linear decay to allow re-exploration

### 9.7 Connection to OTP Theory

The HAS approach directly applies OTP principles:

1. **Informational zeros**: Eliminated candidates have zero weight but carry information through exclusion

2. **Progressive revelation**: Each constraint narrows the answer space, like sequential channel measurements

3. **Minority channel advantage**: Rare transformations (specific to task type) provide higher signal when observed

4. **Exact orthogonality**: The 5 lenses are designed to be orthogonal—GEOMETRY observations don't constrain COLOR space

---

## Chapter 10: Computational Semantics for Philosophical Analysis

### 10.1 Extension Beyond Language

A central claim of this work: the same geometric/algebraic formalism that encodes natural language semantics can apply to traditionally "soft" domains—political philosophy, ethics, rhetoric, institutional analysis.

This is not metaphor. We claim that concepts in these domains can be decomposed into primitives, encoded as sparse ternary vectors, and subjected to the same algebraic operations (binding, bundling, comparison) as linguistic meanings.

**Why this might work**: Political and philosophical concepts, despite apparent fuzziness, are ultimately expressed and debated in language. If language has decomposable semantic structure, so do the concepts it expresses.

### 10.2 Form vs. Spirit Distinction

A key analytical distinction: **Form** (what something formally is) vs. **Spirit** (what something functionally does).

**Example: Democratic institutions**

| Aspect | Form | Spirit |
|--------|------|--------|
| **Legislature** | Convenes, holds votes, passes bills | Constrains executive, represents constituencies, legitimizes law |
| **Free press** | Publishes without prior restraint | Informs public, holds power accountable, enables discourse |
| **Elections** | Periodic voting events | Transfer power peacefully, manifest popular will |

**Zombie institutions**: Form persists while spirit dies. A legislature that convenes but rubber-stamps executive orders maintains form without spirit.

**GSE encoding**: We can encode both aspects:
```
legislature_form = encode("convenes, votes, passes_laws")
legislature_spirit = encode("constrains_executive, represents, legitimizes")

zombie_legislature = high(legislature_form) ∧ low(legislature_spirit)
```

### 10.3 Semantically Pregnant Silence

Information-theoretic analysis of silence and response:

**Definition**: Silence S in response to event E is *semantically pregnant* if:
$$I(S \mid E) = \log P(S) - \log P(S \mid E) < 0$$

That is, silence is *less likely* given E than in general—making silence informative.

**Example**: When a government spokesperson is asked about corruption allegations:
- Expected response: Denial, explanation, redirection
- Actual response: "No comment"
- Information: The absence of denial is itself evidence

**Contrast with empty formalism**: When the expected response is nothing (routine press release), "no comment" carries no information—it's orthogonal to the event, not pregnant with meaning.

### 10.4 Self-Performing Rhetoric

**Definition**: A phrase P is *self-performing* if:
1. P makes a claim about rhetoric, meaning, or communication
2. P's formal properties exemplify that claim
3. Recognition of (2) reinforces conviction in (1)

**Examples**:

| Phrase | Claim | Self-Performance |
|--------|-------|------------------|
| "The medium is the message" | Form carries content | The *form* of this phrase carries its content |
| "God is dead" | Traditional meaning structures collapsed | The phrase's shock is evidence of the collapse |
| "Actions speak louder than words" | Behavior trumps speech | Saying this is ineffective; doing something demonstrates it |

**GSE encoding approach**:
```python
def is_self_performing(phrase):
    claim = extract_claim(phrase)  # What P asserts
    form = extract_formal_properties(phrase)  # How P is structured
    exemplifies = cosine(encode(claim), encode(form)) > threshold
    return exemplifies
```

### 10.5 Epistemic Friction Function

**Definition**: The *epistemic friction* F(a, I) measures how much institution I constrains actor a's behavior:

$$F(a, I) = 1 - \frac{|A_{\text{actual}}(a \mid I)|}{|A_{\text{possible}}(a)|}$$

Where:
- A_possible(a) = actions actor a could take
- A_actual(a | I) = actions actor a does take given institution I

**Interpretation**:
- F = 0: Institution exerts no constraint (rubber stamp)
- F = 1: Institution completely constrains (total restriction)
- F ≈ 0.5: Institution meaningfully shapes but doesn't dominate

**Application**: Measuring whether democratic institutions retain genuine constraining power or have become ceremonial.

### 10.6 Domain-Agnostic Layer 1

**Hypothesis**: Layer 1's mathematical operations (Hopfield attractors, Kuramoto sync, precision fusion, set-theoretic reasoning) work identically across different domain-specific Layer 0 encodings.

If true, this enables massive efficiency:

```
Layer 0 (Domain-Specific):
├── Language primitives (NSM)
├── Protein structure primitives
├── Music theory primitives
├── Chemical bond primitives
├── Institutional function primitives
│
Layer 1 (Domain-Agnostic):
└── Same math operations apply to all
```

**Evidence supporting hypothesis**:
1. Mathematical structures (groups, rings, fields) are domain-agnostic by design
2. VSA operations (bind, bundle, permute) are defined over abstract vectors
3. Kuramoto/Hopfield dynamics depend on coupling structure, not content meaning

**Evidence requiring caution**:
1. Untested on most target domains
2. Primitive design is highly domain-specific (significant upfront work)
3. Some domains may have structure incompatible with VSA assumptions

### 10.7 Aggressive Distillation

A potential future direction: **aggressive distillation** of Layer 1 operations.

Once we identify which mathematical operations are actually used across domains, we can:
1. Prune unused operations
2. Optimize frequently-used operations
3. Potentially compile to specialized hardware

The separation of domain-specific encoding (Layer 0) from domain-agnostic operations (Layer 1) is what makes this possible. An LLM cannot be distilled this way because domain knowledge and operations are entangled.

### 10.8 Limitations and Caveats

Important limitations on the philosophical applications:

1. **Not automated philosophy**: The framework provides analytical tools, not philosophical conclusions. Encoding "democracy" tells us about semantic structure, not whether democracy is good.

2. **Garbage in, garbage out**: If primitives are poorly chosen, analyses will be meaningless. Philosophical expertise is required to design domain-appropriate primitives.

3. **Formalization is not understanding**: Encoding a concept precisely doesn't mean we understand it deeply. The encoding makes explicit what was implicit, enabling formal analysis, but formal analysis isn't wisdom.

4. **Values remain external**: The framework is descriptive, not normative. It can analyze what "justice" means structurally but cannot determine what justice requires.

---

# PART V: NOVELTY ANALYSIS AND CONTRIBUTION

---

## Chapter 11: Novel Contributions vs. Established Work

### 11.1 Framework for Novelty Assessment

In assessing the novelty of this work, we distinguish three categories:

1. **Genuinely Novel Contributions**: Ideas, structures, or integrations with no direct precedent in the literature
2. **Valuable Integrations**: Novel combinations of established work that produce new capabilities
3. **Applications of Established Work**: Use of known techniques in new contexts

We aim for honest assessment, claiming novelty only where warranted and acknowledging intellectual debts.

### 11.2 Genuinely Novel Theoretical Contributions

| Contribution | Evidence of Novelty |
|--------------|---------------------|
| **Informational Zero as first-class semantic primitive** | No prior systematic treatment of zeros as typed semantic placeholders with positive information content |
| **Monty Hall Effect under compositional bias** | No prior work on exploiting channel load ordering in ternary projection systems |
| **Multi-bank semantic encoding with VSAs** | Literature review: "no direct literature precedent" |
| **Society of Mind computational implementation with VSA** | Literature review: "essentially nonexistent" despite 40 years of philosophical influence |
| **K-lines as Hopfield attractors** | No prior implementation of Minsky's K-lines with VSA patterns in energy landscapes |
| **Kuramoto-Hopfield-VSA integration** | Very recent frontier (2024-2025); this is among first complete implementations |

**Informational Zero**: Three-valued logics exist (Kleene, Łukasiewicz), and sparse VSAs use zeros (BSDC). But the specific claim that zeros are *typed semantic placeholders* carrying positive information through structural exclusion appears original. Frady et al. (2021) note that "zero-components label features that are absent"—we extend this to claim zeros are *informational*, not merely absent.

**Monty Hall under Compositional Bias**: The Monty Hall problem is well-known. Compositional bias in data is well-known. The application to ternary projection systems—where minority channels provide higher SNR due to lower noise accumulation—appears original.

**Multi-bank Semantic Architecture**: Collins & Quillian (1969) established hierarchical semantic memory. Sparse Distributed Memory (Kanerva) uses address/data spaces. But the specific structure—parallel semantic banks organized by cognitive category with VSA representations—has no direct precedent we could find.

**Society of Mind Implementation**: Singh (2003) documented the absence of computational SoM implementations despite Minsky's influence. Our literature review confirms this gap persists. The combination of heterogeneous networks, K-line memory, and VSA communication represents genuine novelty.

### 11.3 Valuable Integrations of Existing Work

| Integration | Source Components | Novel Aspect |
|-------------|-------------------|--------------|
| **Hadamard matrices for semantic orthogonality** | Hadamard (1893), Walsh-Hadamard codes | Application to semantic primitives with typed zeros |
| **NSM primes in VSA framework** | Wierzbicka/Goddard NSM, VSA encoding | Grounding VSA primitives in cross-linguistically validated concepts |
| **Kuramoto dynamics for cognitive coherence** | Kuramoto model, von der Malsburg binding | Application to semantic processing with semantic bank structure |
| **Wikipedia as grounding ontology** | Wikipedia/DBpedia, faceted classification | Sparse multi-dimensional encoding with semantic anchors |

These are not claimed as original ideas but as novel *combinations* that produce new capabilities.

### 11.4 Applications of Established Work

| Application | Established Work | Our Use |
|-------------|-----------------|---------|
| **Hopfield associative memory** | Hopfield (1982), modern extensions | K-line storage, pattern completion |
| **Cosine similarity for semantic comparison** | Standard VSA practice | Bank-weighted comparison |
| **Hebbian learning** | Hebb (1949) | Weight updates in K-line storage |
| **Precision-weighted Bayesian fusion** | Bayesian statistics | Signal combination across sources |

We claim no novelty here—these are tools used as designed.

### 11.5 Key Differentiators from Existing VSA Work

| Property | Standard VSAs | This Work |
|----------|--------------|-----------|
| **Orthogonality** | Approximate (probabilistic high-D) | Exact (Hadamard construction) |
| **Zeros** | Absence / noise | Typed semantic placeholders |
| **Architecture** | Single-layer encoding | Four-layer cognitive architecture |
| **Memory** | Associative retrieval | Society of Mind orchestration |
| **Output** | Similarity scores | Truth-evaluable structures |
| **Grounding** | Random or learned | Cognitive primitives (NSM) |

The standard VSA approach relies on the blessing of dimensionality—random high-D vectors are nearly orthogonal. We make a different trade-off: exact orthogonality through structured construction, accepting reduced superposition capacity for guaranteed discrimination.

### 11.6 Position Relative to State-of-the-Art

This work does not claim state-of-the-art performance on any established benchmark. We are not:
- Competing with LLMs on text generation fluency
- Competing with BERT on SimLex correlation
- Competing with symbolic reasoners on theorem proving

We *are* claiming novel capability in:
- Truth-evaluable semantic representation with zero learnable parameters
- Genuine reconsideration based on semantic clarification (the rock/Roomba example)
- Synchronization-based cognitive coherence
- Structural epistemic humility (knowing what you don't know)

---

## Chapter 12: Limitations and Future Work

### 12.1 Current Limitations

**GSE Lexicon Coverage**
- Current: 18,622 lexemes
- Many common words require Sparse Wikipedia grounding
- Technical and domain-specific vocabulary often fails

**Semantic Canonicalization**
- Structural paraphrases: 33% equivalence rate
- "A is bigger than B" vs "B is smaller than A" → often different vectors
- Requires more sophisticated normalization

**Presupposition Detection**
- Current: 75% accuracy
- Misses some embedded presuppositions
- Does not handle presupposition projection through complex sentences

**Comparison Attributes**
- Must be pre-defined in primitive vocabulary
- Cannot reason about novel attributes without extension
- "Is X more gloobish than Y?" fails for undefined "gloobish"

**Scale Limitations**
- Tested on controlled semantic tasks
- Not validated at scale (millions of sentences)
- Real-world noise tolerance unknown

### 12.2 Open Theoretical Questions

**Capacity Bounds**
- How does exact orthogonality affect superposition capacity?
- What is the maximum number of concepts encodable with 8,192 dimensions?
- How does capacity degrade under noise?

**Noise Robustness**
- How robust is exact orthogonality to bit flips?
- Does Hadamard structure help or hurt compared to random codes?
- What noise models are appropriate for semantic tasks?

**Optimal Semantic Partitions**
- Current 8-bank structure is hand-designed
- Could banks be learned from data?
- Are 8 banks optimal, or would more/fewer improve performance?

**Attention Mechanism Connection**
- Ramsauer et al. (2020) show Hopfield ≈ attention
- What is the relationship between our architecture and transformers?
- Could the systems be hybridized?

### 12.3 Future Directions

**Aggressive Layer 1 Distillation**
- Identify which mathematical operations are actually used
- Prune and optimize the core operation set
- Potentially compile to specialized hardware

**Cross-Domain Transfer Validation**
- Test whether Layer 1 operations transfer across:
  - Natural language → protein structure
  - Natural language → music theory
  - Natural language → chemical bonds
- Validate or refute domain-agnostic hypothesis

**Full Passive Layer Integration**
- SenseOrgan system for situated context
- Real-time environmental grounding
- Multi-modal input (vision, audio, sensor data)

**Multi-Step Inference Chains**
- Current system handles single-step reasoning
- Chain multiple inference steps
- Handle intermediate uncertainty propagation

**Expanded World Grounding**
- Beyond Wikipedia to domain ontologies
- Integration with knowledge graphs (Wikidata, DBpedia)
- Real-time knowledge updates

### 12.4 What Success Would Look Like

**Short-term (1-2 years)**:
- GSE lexicon coverage > 50,000 lexemes
- Semantic canonicalization > 80%
- Validated on 1000+ controlled reasoning tasks
- Published validation with reproducible benchmarks

**Medium-term (3-5 years)**:
- Cross-domain transfer demonstrated for 3+ domains
- Layer 1 distillation achieving 10× efficiency
- Integration with production systems for specific applications
- Community adoption and extension

**Long-term (5-10 years)**:
- The framework influences how semantic AI systems are built
- Geometric semantic approaches become recognized alternative to purely statistical
- Multiple independent implementations and extensions

---

## Chapter 13: Conclusion

### 13.1 Summary of Claims

This thesis has developed and defended three interconnected claims:

**Claim 1: Information is fundamentally relational, encoded in geometric relationships rather than symbolic identities.**

We have shown that a ternary alphabet {-1, 0, +1} with typed zeros provides a minimal and sufficient foundation for orthogonal semantic decomposition. The informational zero—a zero that carries positive information through structural exclusion—represents a genuine conceptual innovation that bridges classical information theory and structured semantic encoding.

**Claim 2: Geometric Semantic Encoding operationalizes these principles as a practical semantic compiler.**

GSE achieves:
- 100% accuracy on truth evaluation tasks
- 100% accuracy on structural inference tasks
- 10/10 compositional operator detection
- 50% antonym negative rate (vs. 0% for distributional models)
- All with zero learnable parameters

This demonstrates that compositional, truth-evaluable semantics can be implemented through pure geometric structure.

**Claim 3: The four-layer Relational AI architecture implements genuine constraint navigation.**

The system:
- Contains two distinct Society of Mind implementations (geometric and orchestration)
- Integrates Kuramoto-Hopfield-VSA dynamics for coherence emergence
- Demonstrates genuine reconsideration (the rock/Roomba example)
- Exhibits structural epistemic humility

### 13.2 The "World's Least Impressive AGI"

We have consciously aimed for the "world's least impressive AGI"—a system that genuinely navigates constraint fields at a modest level rather than impressively simulating intelligence at a higher level.

The rock/Roomba example illustrates this distinction:
- An LLM gives impressive-sounding answers but cannot genuinely reconsider based on semantic clarification
- Relational AI gives modest answers but can genuinely rebind concepts and recompute

A genuine level-2 intelligence (constraint-navigating semantic agents) is more valuable than a simulated level-3 intelligence (pattern-matching that mimics human responses).

### 13.3 Philosophical Implications

**Intelligence is relational, not computational**
Intelligence is not transformation of inputs to outputs according to rules. It is navigation through constraint fields by situated agents. A rock participates in thermodynamic constraint fields; a Roomba navigates spatial constraint fields; Relational AI navigates semantic constraint fields. The difference is degree, not kind.

**Information is geometric, not symbolic**
Meaning is encoded in relationships between concepts—similarity, orthogonality, containment—not in arbitrary symbol assignments. The structure of semantic space *is* the meaning.

**The "two cultures" divide is methodological, not ontological**
The apparent gulf between hard sciences (precise, quantitative) and soft humanities (interpretive, qualitative) reflects methodological limitations, not fundamental differences in subject matter. The same geometric/algebraic formalism can, in principle, apply to political philosophy, ethics, and rhetoric as to natural language semantics.

**Modest genuine intelligence is achievable without scaling**
The path to artificial general intelligence may not require scaling statistical pattern matchers to ever-larger sizes. It may instead require building systems that, however modestly, genuinely participate in the constraint fields they encode.

### 13.4 Final Statement

> "Information is not in the symbols, but in the geometry of their relationships and the perspectives through which we observe them."

This work demonstrates that a principled approach to geometric semantic encoding, combined with cognitive architecture theory and dynamical systems mathematics, can produce systems that genuinely navigate constraint fields—even if only modestly.

The rock participates in thermodynamic constraint fields. The Roomba navigates spatial constraint fields. Relational AI navigates semantic constraint fields. Each genuinely participates in the domains it inhabits.

The question is not whether we can build systems that *appear* intelligent, but whether we can build systems that *are* intelligent—systems that genuinely navigate the constraint topologies of meaning, not just produce statistically likely sequences of tokens.

This thesis argues that we can, and shows one path to doing so.

---

# APPENDICES

---

## Appendix A: Key Equations

### A.1 Orthogonal Ternary Projection

**Hadamard Orthogonality:**
$$H \cdot H^T = n \cdot I$$

**Bipolar Encoding (Antonyms):**
$$\cos(v_1, v_2) = -1.0 \text{ exactly}$$

**Zero Information Content:**
$$I(s \mid E_c = 0) = \log_2\left(\frac{M}{k}\right) \text{ bits}$$

**Minority Channel SNR Advantage:**
$$\text{SNR} \propto \frac{1}{\sqrt{\text{sparsity}}}$$

### A.2 Dynamical Systems

**Kuramoto Synchronization:**
$$\dot{\theta}_i = \omega_i + \frac{K}{N} \sum_j \sin(\theta_j - \theta_i)$$

**Kuramoto Order Parameter:**
$$r = \left|\frac{1}{N} \sum_j e^{i\theta_j}\right|$$

**Hopfield Energy:**
$$E = -\frac{1}{2} \sum_{ij} w_{ij} s_i s_j$$

**Hebbian Learning:**
$$W = W + \alpha \cdot p \otimes p$$

### A.3 Information Theory

**Precision-Weighted Fusion:**
$$E[\theta] = \sum_i \frac{\text{prec}_i}{\sum_k \text{prec}_k} \times s_i$$

**Shannon Entropy:**
$$H(X) = -\sum_i P(x_i) \log_2 P(x_i)$$

**Conditional Entropy:**
$$H(X \mid Y) = H(X,Y) - H(Y)$$

**Mutual Information:**
$$I(X;Y) = H(X) + H(Y) - H(X,Y)$$

### A.4 Semantic Metrics

**Cosine Similarity:**
$$\cos(v_1, v_2) = \frac{v_1 \cdot v_2}{||v_1|| \cdot ||v_2||}$$

**Euclidean Distance:**
$$d(v_1, v_2) = ||v_1 - v_2||_2$$

**Bank Activation:**
$$A_b = \frac{||v[b \cdot 1024 : (b+1) \cdot 1024]||_1}{1024}$$

---

## Appendix B: System Specifications

### B.1 GSE Architecture

| Component | Specification |
|-----------|---------------|
| **Total dimensions** | 8,192 |
| **Semantic banks** | 8 × 1,024 |
| **Word-scale primitives** | 73 (NSM-derived) |
| **Sentence-scale primitives** | 24 |
| **Compositional operators** | 10 |
| **Learnable parameters** | 0 |
| **Lexicon size** | 18,622 lexemes |
| **Encoding values** | Ternary {-1, 0, +1} |

### B.2 Semantic Banks

| Bank | Index | Dimensions | Domain |
|------|-------|------------|--------|
| SUBSTANTIVES | 0 | 0-1023 | Entities, existence |
| QUANTITY | 1 | 1024-2047 | Numbers, amounts |
| EVALUATORS | 2 | 2048-3071 | Good/bad, big/small |
| MENTAL | 3 | 3072-4095 | Think, know, feel |
| ACTION | 4 | 4096-5119 | Do, happen, move |
| TEMPORAL | 5 | 5120-6143 | Before, after |
| SPATIAL | 6 | 6144-7167 | Where, above, near |
| LOGICAL | 7 | 7168-8191 | If, because, can |

### B.3 Sparse Wikipedia World Ontology

| Metric | Value |
|--------|-------|
| **Total entities** | 249,933 |
| **Dimension positions** | 999,739 |
| **Semantic anchors** | 1,517,789 |
| **Unique anchor labels** | 42,047 |
| **Anchor reuse factor** | 36.1× |
| **Entity network links** | 103,333 |
| **Database size** | 539 MB |
| **Lookup time** | 0.05-0.1ms |

### B.4 Society of Mind Networks

| Network | Patterns | Domain |
|---------|----------|--------|
| daily_planning | 814 | Daily task scheduling |
| task_planning | 225 | Project management |
| communication | 807 | Message handling |
| executive_function | 924 | Decision making |
| health_wellness | 85 | Health tracking |
| information | 181 | Knowledge lookup |
| problem_solving | 642 | Analysis tasks |
| creative | 802 | Creative work |
| financial | 50 | Financial decisions |
| social | 955 | Social interactions |
| general | 410 | Uncategorized |
| **Total** | **5,895** | — |

### B.5 Validation Status

| Component | Tests | Status |
|-----------|-------|--------|
| GSE Encoding | 50 | 100% passing |
| Uncertainty System | 42 | 100% passing |
| Dreaming System | 49 | 100% passing |
| MCP Server | 48 tools | Deployed |
| **Overall** | **50/50** | **100% accuracy** |

---

## Appendix C: Key Literature References

### C.1 Foundational VSA

- **Plate, T. A.** (1995). Holographic Reduced Representations. *IEEE Transactions on Neural Networks*, 6(3), 623-641.
- **Kanerva, P.** (1996). Binary Spatter Codes. In *Advances in Neural Information Processing Systems*.
- **Gayler, R.** (1998). Multiplicative Binding, Representation Operators, and Analogy. In *AAAI Workshop on Analogy*.
- **Kleyko, D., et al.** (2023). Vector Symbolic Architectures as a Computing Framework for Emerging Hardware. *ACM Computing Surveys*, Parts I and II.
- **Schlegel, K., Neubert, P., & Protzel, P.** (2022). A Comparison of Vector Symbolic Architectures. *Artificial Intelligence Review*.

### C.2 Cognitive Architecture

- **Minsky, M.** (1986). *The Society of Mind*. Simon and Schuster.
- **Minsky, M.** (1980). K-lines: A Theory of Memory. *Cognitive Science*, 4(2), 117-133.
- **Singh, P.** (2003). Examining the Society of Mind. *Computing and Informatics*, 22(5), 521-543.

### C.3 Mathematical Foundations

- **Hadamard, J.** (1893). Résolution d'une question relative aux déterminants. *Bulletin des Sciences Mathématiques*, 17, 240-246.
- **Hopfield, J. J.** (1982). Neural Networks and Physical Systems with Emergent Collective Computational Abilities. *PNAS*, 79(8), 2554-2558.
- **Krotov, D., & Hopfield, J. J.** (2016). Dense Associative Memory for Pattern Recognition. *NeurIPS*.
- **Kuramoto, Y.** (1984). *Chemical Oscillations, Waves, and Turbulence*. Springer.
- **Shannon, C. E.** (1948). A Mathematical Theory of Communication. *Bell System Technical Journal*, 27, 379-423.

### C.4 Recent Advances

- **Frady, E. P., Kent, S. J., Olshausen, B. A., & Sommer, F. T.** (2020). Resonator Networks. *Neural Computation*, 32(12).
- **Hersche, M., et al.** (2023). Neuro-Vector-Symbolic Architecture. *Nature Machine Intelligence*, 5.
- **Ramsauer, H., et al.** (2020). Hopfield Networks is All You Need. *ICLR 2021*.
- **Shaw, A., et al.** (2025). Developing a Foundation of Vector Symbolic Architectures Using Category Theory. *arXiv:2501.05368*.
- **Nagerl, L., & Berloff, N.** (2025). Higher-Order Kuramoto-Hopfield Hybrids. *arXiv:2507.21984*.

### C.5 Linguistic Foundations

- **Wierzbicka, A.** (1996). *Semantics: Primes and Universals*. Oxford University Press.
- **Goddard, C., & Wierzbicka, A.** (2014). *Words and Meanings*. Oxford University Press.
- **Kleene, S. C.** (1938). On Notation for Ordinal Numbers. *Journal of Symbolic Logic*, 3(4), 150-155.

### C.6 Neural Binding and Synchronization

- **von der Malsburg, C.** (1981). The Correlation Theory of Brain Function. MPI Internal Report 81-2.
- **Treisman, A.** (1980). A Feature-Integration Theory of Attention. *Cognitive Psychology*, 12(1), 97-136.
- **Lisman, J. E., & Jensen, O.** (2013). The Theta-Gamma Neural Code. *Neuron*, 77(6), 1002-1016.
- **Miyato, T., et al.** (2025). Artificial Kuramoto Oscillatory Neurons. *ICLR 2025*.

---

## Appendix D: Validation Results

### D.1 Truth Evaluation Tests

| Test Case | Input | Expected | Actual | Result |
|-----------|-------|----------|--------|--------|
| Factual-1 | "Paris is in France" | TRUE | TRUE | ✓ |
| Factual-2 | "Tokyo is in France" | FALSE | FALSE | ✓ |
| Category-1 | "The number 7 is blue" | UNDEFINED | UNDEFINED | ✓ |
| Negation-1 | "Paris is not in Germany" | TRUE | TRUE | ✓ |
| Complex-1 | "All dogs are mammals" | TRUE | TRUE | ✓ |

**Overall: 100% accuracy (50/50 tests)**

### D.2 Structural Inference Tests

| Test Case | Premise | Query | Expected | Actual |
|-----------|---------|-------|----------|--------|
| Modus-1 | "All A are B", "X is A" | "X is B?" | ENTAILS | ENTAILS |
| Modus-2 | "Some A are B" | "All A are B?" | NOT ENTAILS | NOT ENTAILS |
| Trans-1 | "A > B", "B > C" | "A > C?" | ENTAILS | ENTAILS |

**Overall: 100% accuracy on basic entailment patterns**

### D.3 Compositional Operator Detection

| Operator | Test Sentence | Detected | Arguments Correct |
|----------|--------------|----------|-------------------|
| COMP_THAN | "X is bigger than Y" | ✓ | ✓ |
| COMP_AS | "X is as big as Y" | ✓ | ✓ |
| COMP_HOW | "How big is X?" | ✓ | ✓ |
| COMP_WHAT | "What kind of X?" | ✓ | ✓ |
| COMP_JUST | "Just one X" | ✓ | ✓ |
| COMP_ONLY | "Only X" | ✓ | ✓ |
| COMP_EVEN | "Even bigger" | ✓ | ✓ |
| COMP_BUT | "Big but slow" | ✓ | ✓ |
| COMP_SO | "So big that" | ✓ | ✓ |
| COMP_BECAUSE | "Big because" | ✓ | ✓ |

**Overall: 10/10 operators detected correctly**

### D.4 Antonym Handling

| System | Antonym Negative Rate | Mean Cosine (Antonyms) |
|--------|----------------------|------------------------|
| Word2Vec | 0% | +0.31 |
| GloVe | 0% | +0.28 |
| BERT | ~5% | +0.19 |
| **GSE** | **50%** | **-0.093** |

GSE uniquely produces negative cosine similarity for antonym pairs due to bipolar encoding of antonymic primitives.

### D.5 Constraint Navigation Demonstration

```
Session: January 6, 2026

Query 1: "Is a rock more alive than a Roomba?"
Processing:
  - rock_vec computed: SUBSTANTIVES: 0.45, EVALUATORS: 0.20
  - Roomba_vec computed: SUBSTANTIVES: 0.55, ACTION: 0.35
  - alive_vec (default): EXIST: 0.6, FEEL: 0.3, MOVE: 0.1
  - similarity(rock, alive) = 0.1739
  - similarity(Roomba, alive) = 0.0333
Result: YES (rock is more "alive" by natural existence metric)

Query 2: "'Alive' means agency and movement"
Processing:
  - alive_vec REBOUND: MOVE: 0.5, ACTION: 0.4, EXIST: 0.1
  - similarity(rock, alive_new) = 0.0412
  - similarity(Roomba, alive_new) = 0.3521
Result: NO (Roomba is more "alive" by agency metric)

Validation: Answer flip demonstrates genuine reconsideration
  - Not pattern matching (LLMs cannot rebind)
  - Semantic constraint reconfiguration
  - Consistent recomputation with new bindings
```

---

*Thesis Document v1.0 — January 2026*

*Geometric Semantic Computing: Orthogonal Ternary Projection and the Architecture of Situated Intelligence*

---

## Related Concepts

- [[Orthogonal Ternary Projection]] — Core encoding theory with informational zeros
- [[Geometric Semantic Encoding]] — Operational implementation of OTP as semantic compiler
- [[relational-ai]] — Four-layer architecture implementing situated intelligence
- [[Society of Mind]] — Kuramoto-Hopfield-VSA dynamics for coherence emergence
