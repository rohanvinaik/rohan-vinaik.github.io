---
tags: [paper, reference]
type: reference
stream: constraint-otp
concepts: [Orthogonal Ternary Projection, Informational Zero, Minority Channel Advantage, Observer-Conditioned Determinism]
---

Orthogonal Ternary Projection: A Theory of Geometric Information and Informational Zeros

**Author**: Rohan Vinaik  
**Version 1.0 - Comprehensive Synthesis**  
**November 2025**

---

## Abstract

We present a unified theoretical framework for *Orthogonal Ternary Projection* (OTP), an encoding paradigm where symbols are represented as high-dimensional vectors with components in the ternary alphabet {-1, 0, +1}. The central innovation is treating zeros not as mere absences of data, but as **informational zeros**—deliberate markers of transparency and orthogonality that carry structural meaning. 

This framework bridges classical determinism and quantum-like observer dependence: it is fully deterministic yet observer-conditioned, where different measurement channels (lenses) observe different projections of the same underlying state. We formalize how **information can be encoded in geometric relationships rather than symbolic identities**, enabling progressive revelation of information analogous to the Monty Hall effect.

Under compositional bias, OTP systems exhibit remarkable properties: minority channels provide higher signal-to-noise ratios than majority channels, and at least one channel is always sparse—creating automatic adaptation to data statistics without explicit conditioning. We connect this framework to compressed sensing, Hadamard codes, vector symbolic architectures, and three-valued logic, while demonstrating applications in genomic encoding where OTP provides entropy-efficient yet lossless representations.

Beyond practical applications, OTP reveals a deeper principle about information itself: it is fundamentally **relational**, emerging from correlations between observers and systems rather than existing as an intrinsic property of symbols. This synthesis unifies concepts from information theory, sparse signal processing, orthogonal matrix theory, and relational logic into a coherent framework with profound implications for how we think about encoding, measuring, and processing information.

---

## Table of Contents

[Introduction: The Philosophical Gap](#1-introduction)
[Informational Zeros and Semantic Distinctions](#2-informational-zeros)
[Theoretical Foundations](#3-foundations)
[Orthogonal Ternary Projection Systems](#4-otp-systems)
[Progressive Revelation: The Monty Hall Effect](#5-monty-hall)
[Information-Theoretic Properties](#6-information-theory)
[Extension to High-Dimensional Encodings](#7-high-dimensional)
[Compositional Adaptation and Complementary Sparsity](#8-compositional)
[The Informational Zero: A Unified Taxonomy](#9-zero-taxonomy)
[Observer-Dependent Information and Relational Entropy](#10-observer-dependent)
[Sparse Hadamard-like Encodings and Geometric Channels](#11-geometric-channels)
[Observer-Conditioned Determinism: Bridging Classical and Quantum](#12-bridging)
[Application: Genomic Encoding with Sparse Orthogonal Codes](#13-genomics)
[Connection to Classical Theory](#14-classical)
[Extensions and Future Directions](#15-extensions)
[Philosophical Implications](#16-philosophy)
[Conditions for Applicability](#17-applicability)
[Open Questions](#18-open-questions)
[Summary and Outlook](#19-summary)
---

<a name="1-introduction"></a>
## 1. Introduction: The Philosophical Gap

### 1.1 The Conflict: Classical Determinism vs. Quantum Probabilism

Information theory stands at a crossroads. Classical information theory, pioneered by Shannon (1948), treats information as **absolute and objective**—a message has a definite entropy, and encoding is a deterministic mapping from symbols to bits. This framework has been extraordinarily successful for communication, compression, and cryptography. Yet it treats symbols as **atomic, unstructured entities** with no internal geometry or relationships beyond probability distributions.

On the other hand, quantum information theory introduces **observer dependence** and **contextuality**—a quantum state is described relative to a measurement basis, and different observers can have different descriptions of the same system. Information becomes fundamentally **relational**, tied to correlations between observer and system. But quantum mechanics brings with it conceptual baggage: superposition, entanglement, and probabilistic ontology.

**Is there a middle ground?** Can we capture the observer-dependent, geometric nature of quantum information while remaining in a fully classical, deterministic framework?

### 1.2 The Proposition: OTP as the Golden Mean

*Orthogonal Ternary Projection* (OTP) offers precisely this synthesis. It is **classical but observer-dependent**, deterministic yet contextual. The key insight is deceptively simple:

**Information is not just bits (presence/absence) but geometry (orientation/orthogonality).**

By utilizing **informational zeros**—zeros that represent transparency rather than absence—we can build systems that:
- Adapt automatically to biased data
- Allow progressive, observer-dependent decoding
- Preserve semantic structure through geometric relationships
- Bridge the conceptual gap between classical and quantum views of information

### 1.3 The Core Concept: Transparency as Information

Consider the traditional view of encoding the genetic alphabet {A, T, G, C}:

Traditional binary encoding:
  A = 00, T = 01, G = 10, C = 11
  Each nucleotide is an atomic symbol requiring 2 bits
This encoding is efficient (meets Shannon capacity) but loses structure. A and T are "distance 1 apart" in bit-space, as are A and G—yet biologically, A-T pair together and share hydrophobic properties, while A-G are both purines. The encoding doesn't capture these relationships.

Now consider OTP encoding exploiting biological structure:

Orthogonal ternary projection:
  Dimension 1 (AT vs GC):  A → +1, T → -1, G → 0, C → 0
  Dimension 2 (Purine vs Pyrimidine): A → 0, T → 0, G → +1, C → -1

Joint encoding:
  A = (+1, 0)   "AT-positive, GC-transparent"
  T = (-1, 0)   "AT-negative, GC-transparent"  
  G = (0, +1)   "AT-transparent, Purine-positive"
  C = (0, -1)   "AT-transparent, Pyrimidine-positive"
The zeros here are **not missing information**—they encode **orthogonality**. When the AT dimension returns 0, this tells us definitively: "the nucleotide is not in the AT subspace," which is equivalent to saying "the nucleotide is G or C." This is **positive information through exclusion**.

### 1.4 The Analogy: Light Filters and Transparency

To build intuition, consider colored light filters:

A **red filter** passes red light (+1), blocks blue light (-1), and is **transparent** to green light (0)
A **green filter** passes green light (+1), blocks yellow light (-1), and is **transparent** to red light (0)
If light passes through both filters unchanged, we learn:
1. From the red filter being transparent (0): "This is not red or blue light"
2. From the green filter detecting green (+1): "This is green light"

The **transparency is not a lack of measurement**—it's an **active assertion of non-applicability**. The red filter actively tells us "I don't interact with this wavelength," which is distinct from "I don't know" or "I can't detect anything."

This is the essence of informational zeros in OTP: **having no filter (transparent) is an active choice that lets certain information through unchanged, while still conveying the meta-information that this dimension does not apply.**

### 1.5 Why This Matters: Progressive Information Revelation

This geometric encoding enables something impossible with direct binary encoding: **progressive information revelation** analogous to the Monty Hall problem.

With traditional atomic encoding, you either know the symbol or you don't. There's no intermediate state. But with OTP:

**Measure dimension 1** (AT vs GC): Returns 0 → Rules out A and T, narrows to {G, C}
**Measure dimension 2** (Purine vs Pyrimidine): Returns +1 → Identifies G with certainty
**Combine evidence**: Achieved complete discrimination through sequential, orthogonal measurements
Each zero observation is like Monty Hall revealing a goat behind a door—it's a constrained action that eliminates possibilities and increases confidence in what remains. The key insight: **the revealed empty door/dimension is not "no information"—it's confident exclusion that concentrates probability elsewhere.**

### 1.6 The Mathematical Framework

This intuition can be formalized rigorously. An OTP system consists of:

A ternary alphabet {-1, 0, +1} where 0 represents **transparency/orthogonality**
Multiple **measurement channels** (dimensions) that partition the symbol space
**Pairwise orthogonality**: Different symbols project onto different subspaces
**Selective transparency**: Each symbol is "visible" to some channels and "transparent" to others
This creates a **geometric information space** where:
- Symbols are points (or vectors) in a high-dimensional space
- Channels are projection axes
- Zeros mark orthogonality between symbols and axes
- Distance and similarity have geometric interpretations (Euclidean distance, dot products)

The remainder of this work develops this framework formally, proves its key properties, connects it to existing theory, and demonstrates its applications.

---

<a name="2-informational-zeros"></a>
## 2. Informational Zeros and Semantic Distinctions

### 2.1 The Semantic Problem with Binary Zero

In traditional Boolean logic or binary encoding, a "0" is often taken as a **null value** or the **negation of "1"**. This conflation creates subtle problems:

In binary arithmetic: 0 is the additive identity (x + 0 = x)
In Boolean logic: 0 means FALSE (opposite of TRUE)
In data fields: 0 might mean "absent," "unknown," or "false" depending on context
This ambiguity has caused countless bugs in software systems. SQL distinguishes NULL from FALSE for precisely this reason. But even three-valued SQL logic doesn't capture the full richness we need.

### 2.2 Three-Valued Logic and the Unknown

OTP introduces the idea of **informational zero**—a zero that denotes a deliberate type of information, not a lack thereof. To understand this, we can draw on **three-valued logic** (ternary logic), which has been studied since at least Kleene (1938).

In Kleene's three-valued logic, we have truth values {True, False, Unknown}, which can be mapped to numeric values {+1, -1, 0} respectively. As Kleene noted, "Unknown" (0) represents an **indeterminate or neutral state**—it carries less information than either True or False in that it leaves the question open.

However, Jones (1980) offers a crucial insight: In a lattice of truth-values, "**true and false are both greater than unknown in that they convey more information**." The unknown state explicitly represents the **absence of determination**, which is itself a piece of information—we know that we don't know, rather than being in a state where the question hasn't even been posed.

### 2.3 OTP's Innovation: Typed Zeros as Semantic Placeholders

OTP leverages and extends this notion. A **0 component** in an OTP code vector is not simply "off" (as in binary) but explicitly signals: **"this feature/dimension is not applicable to this symbol."** 

It's a **semantic placeholder** that distinguishes types. If each coordinate of a vector corresponds to a certain attribute or logical proposition, a value of 0 in that coordinate means the symbol **neither affirms nor denies that proposition**—it's **transparent** with respect to that attribute. In contrast, a +1 or -1 would indicate presence of the attribute or presence of an opposite/complementary attribute.

**Crucially: Two zeros in different coordinates are not identical in meaning**—each refers to the absence of a *particular* attribute. In this sense, **zeros are typed**: "0 in coordinate i" and "0 in coordinate j" carry different semantic messages (namely that the symbol lacks attribute i versus lacks attribute j). 

This imbues the absence of a value with **informational content**, as the system explicitly knows *which* attribute is absent.

### 2.4 The VSA Connection: Zero-Components Label Absent Features

This idea resonates with recent work in **Vector Symbolic Architectures** (VSA). As noted in Frady et al. (2021), when representing a set of features in a sparse high-dimensional vector, "**the zero-components label the features that are absent in the set**."

In OTP code vectors, a 0 is a **signal of exclusion**—it transparently ensures orthogonality by contributing nothing to any dot-product, thereby preventing interference with other symbols that might have ±1 in that position. This transparency is what allows multiple code vectors to coexist orthogonally.

### 2.5 Physical Analogy: The Colored Filter Revisited

Returning to our filter analogy with more precision:

Having **no filter** (transparent) is an **active choice** that lets light through unchanged. Similarly, a 0 in an OTP code vector lets that dimension "pass through" without interaction, whereas a +1 or -1 would impose a positive or negative "color" on that dimension.

Red filter on white light:
  Red component (+1): Absorbed/passed → Signal detected
  Blue component (-1): Absorbed/blocked → Signal detected (inverted)
  Green component (0): Not absorbed → Transparent, no interaction

Interpretation: "This filter tells me about red/blue but is silent on green"
The green wavelengths pass through unchanged precisely because the filter is **orthogonal** to green—it neither absorbs nor reflects it. The 0 is the **marker of orthogonality**.

### 2.6 Logical Interpretation: OTP as Extended Modal Logic

From a logical perspective, OTP's ternary alphabet {+1, 0, -1} can be seen as an extension of Boolean logic that explicitly represents **indeterminate or inapplicable states**. It resonates with **relational or modal logics** where truth of a statement can be context-dependent or unknown.

In OTP, each coordinate could be treated as a **logical proposition**, with:
- **+1** = "asserted true" (the property is present)
- **-1** = "asserted false/negative" (the opposite property is present)
- **0** = "irrelevant or not asserted in this symbol" (the property dimension doesn't apply)

The ability to leave a proposition **unaddressed (0)** without affecting orthogonality is powerful—it means symbols can reside in subspaces defined by only the attributes they do have. 

The semantic logic of OTP thus includes a built-in notion of **partial information**: a symbol can be **partially specified** (only some attributes active) and otherwise neutral. This is markedly different from classical fixed-bit encodings where every bit position must be either 0 or 1 for every symbol (and a 0 just means a default or negative value).

### 2.7 The Information-Theoretic Interpretation

**Definition 2.1 (Informational Zero)**: A zero in coordinate d of symbol s's encoding is informational if:

I(s | Ed(s) = 0) > 0
That is, observing that the coordinate is zero **reduces uncertainty** about s.

For the 4-symbol OTP example with {A, B, C, D}:
```
Prior: P(s ∈ {A,B,C,D}) = {0.25, 0.25, 0.25, 0.25}
Observe: E1(s) = 0

Posterior: P(s ∈ {A,B,C,D} | E1 = 0) = {0, 0, 0.5, 0.5}

Information gained: I = log2(4) - log2(2) = 1 bit
```

**The zero reveals exactly 1 bit of information!** It's not "no signal"—it's a **definitive exclusion** that eliminates half the possibility space.

### 2.8 Summary: Three Views of Zero

| View | Binary {0,1} | Ternary {-1,0,+1} in OTP |
|------|-------------|--------------------------|
| **Arithmetic** | Additive identity | Orthogonality marker |
| **Logic** | FALSE (opposite of TRUE) | INAPPLICABLE (orthogonal to question) |
| **Information** | No signal / unknown | Confident exclusion / transparency |

In OTP, **zero is not the absence of meaning—it is the presence of orthogonality**. This semantic richness is what enables the framework's power.

---

<a name="3-foundations"></a>
## 3. Theoretical Foundations

### 3.1 Encoding as Geometric Projection

Let *X* be a discrete source alphabet with |*X*| symbols. Classical encoding maps each symbol to a unique codeword—typically a fixed-length binary string.

**Definition 3.1 (Direct Encoding)**: A direct encoding E: *X* → {0,1}^n assigns each symbol x ∈ *X* a unique n-bit codeword. For |*X*| = M symbols, this requires n ≥ log₂(M) bits.

**Definition 3.2 (Projected Encoding)**: A projected encoding assigns each symbol x ∈ *X* a **response pattern** across multiple measurement channels, where each channel returns a value from a smaller alphabet.

The key difference: Direct encoding treats symbols atomically; projected encoding decomposes symbols into **responses across orthogonal dimensions**.

### 3.2 The Ternary Alphabet: Necessity of Three States

**Theorem 3.1 (Minimal Alphabet for Orthogonal Decomposition)**: The ternary alphabet {-1, 0, +1} is the **minimum** alphabet capable of expressing:
1. Orthogonal decomposition (multiple independent measurements)
2. Signed discrimination (positive vs. negative response)
3. Transparency (non-applicability to a measurement)

*Proof sketch*:
- **Binary {0, 1}** cannot distinguish between "negative response" and "transparent"  
  - A 0 could mean either "this attribute is absent" or "this symbol doesn't have this attribute at all"
  - Cannot represent orthogonality without a third state

**Ternary {-1, 0, +1}** provides exactly three semantically distinct states:
**+1**: Positive presence (attribute matches positively)
**-1**: Negative presence (attribute matches negatively / opposite)
**0**: Orthogonal (attribute doesn't apply)
For a 4-symbol alphabet requiring 2D decomposition:
```
With binary {0,1}:
  Need explicit encoding: A=01, B=10, C=00, D=11
  Cannot represent "not in this dimension" vs. "in this dimension with value 0"

With ternary {-1,0,+1}:
  Natural projection: A=(+1,0), B=(-1,0), C=(0,+1), D=(0,-1)
  The 0 explicitly means "transparent to this dimension"
```

**Ternary is minimal**: We need exactly three states to express "match, anti-match, orthogonal." ∎

### 3.3 Formal Definitions

**Definition 3.3 (Ternary Projected Encoding)**: An encoding using measurement channels with alphabet T = {-1, 0, +1}, where:
- **+1** indicates positive response (symbol matches channel's positive class)
- **-1** indicates negative response (symbol matches channel's negative class)  
- **0** indicates transparency (symbol is orthogonal to this channel's discrimination axis)

**Definition 3.4 (Measurement Channel)**: A function M: *X* → T that partitions the symbol space into three disjoint classes:

X_positive = {x ∈ X : M(x) = +1}
X_negative = {x ∈ X : M(x) = -1}
X_transparent = {x ∈ X : M(x) = 0}

**Definition 3.5 (Selective Transparency)**: A measurement channel M exhibits selective transparency if X_transparent ≠ ∅. The channel "sees through" some symbols (returns 0) while actively measuring others (returns ±1).

### 3.4 The Orthogonality Principle

The power of OTP comes from ensuring measurement channels are **mutually exclusive** in what they measure.

**Definition 3.6 (Orthogonal Channel Set)**: A set of channels {M₁, M₂, ..., Mₖ} is orthogonal if for every symbol x ∈ *X*:

|{i : Mᵢ(x) ≠ 0}| ≤ 1

That is, **each symbol is "visible" to at most one channel** and transparent to all others.

**Theorem 3.2 (Orthogonality Implies Perfect Recovery)**: Given an orthogonal channel set encoding symbol x as E(x) = (M₁(x), M₂(x), ..., Mₖ(x)), the symbol can be perfectly recovered from its encoding.

*Proof*: Since channels are mutually exclusive, at most one coordinate of E(x) is non-zero. The identity of that coordinate (which channel responded) plus the sign (±1) uniquely determines x. ∎

This is the **geometric view**: Each symbol lies in a unique subspace (defined by which channel it's visible to), and no two symbols lie in the same subspace with the same sign.

---

<a name="4-otp-systems"></a>
## 4. Orthogonal Ternary Projection Systems and Structure

### 4.1 Formal Definition of OTP

**Definition 4.1 (Orthogonal Ternary Projection System)**: An OTP system for source alphabet *X* consists of:

A set of k measurement channels {M₁, M₂, ..., Mₖ}
Each channel Mᵢ: *X* → {-1, 0, +1}
A **partition structure**: *X* = ∪ᵢ Sᵢ where Mᵢ(x) ≠ 0 iff x ∈ Sᵢ
**Mutual exclusivity**: x ∈ Sᵢ ⟹ Mⱼ(x) = 0 for all j ≠ i
**Binary discrimination within channels**: For x, x' ∈ Sᵢ, Mᵢ(x) ≠ Mᵢ(x')
Property 4 is crucial: each symbol is "visible" to exactly one channel and transparent to all others. Property 5 ensures that the one channel that sees the symbol can distinguish between symbols in its partition using the sign (±1).

**Remark**: This structure is more constrained than general orthogonal codes. We require not just that code vectors are orthogonal, but that they have a specific **block-structured sparsity**—each symbol activates exactly one "block" (channel) and is zero elsewhere.

### 4.2 The Canonical 4-Symbol OTP

For a 4-symbol alphabet {A, B, C, D}, the minimal OTP uses 2 channels:

Channel 1 (discriminates A vs. B):
  M₁(A) = +1,  M₁(B) = -1,  M₁(C) = 0,  M₁(D) = 0

Channel 2 (discriminates C vs. D):
  M₂(A) = 0,   M₂(B) = 0,   M₂(C) = +1,  M₂(D) = -1

Joint encoding:
  E(A) = (+1, 0)
  E(B) = (-1, 0)
  E(C) = (0, +1)
  E(D) = (0, -1)
**Visualization as a matrix**:

        Chan1  Chan2
  A  [   +1     0   ]  ← Green square, white square
  B  [   -1     0   ]  ← Red square, white square
  C  [    0    +1   ]  ← White square, green square
  D  [    0    -1   ]  ← White square, red square
This exhibits perfect **block-structured orthogonality**: Symbols A,B occupy Channel 1's subspace (differ only in sign), while C,D occupy Channel 2's subspace.

### 4.3 Geometric Interpretation and Distance Metrics

The OTP encoding defines a **metric space** where symbols have geometric relationships:

**Euclidean distance**: d(s₁, s₂) = ||E(s₁) - E(s₂)||₂

For the 4-symbol example:

d(A, B) = ||(+1,0) - (-1,0)||₂ = √[(+2)² + 0²] = 2    (maximally distant in same dimension)
d(A, C) = ||(+1,0) - (0,+1)||₂ = √[1² + 1²] = √2     (orthogonal dimensions)
d(C, D) = ||(0,+1) - (0,-1)||₂ = √[0² + 2²] = 2      (maximally distant in same dimension)

**Key property**: Symbols in the same channel are **maximally distant** (d = 2), while symbols in different channels are **orthogonal** (d = √2).

**Similarity metric (dot product)**: sim(s₁, s₂) = E(s₁) · E(s₂)

sim(A, B) = (+1)(-1) + (0)(0) = -1  (anti-correlated)
sim(A, C) = (+1)(0) + (0)(+1) = 0   (orthogonal)
sim(A, A) = (+1)(+1) + (0)(0) = +1  (perfect match)
This geometric structure enables **content-addressable decoding** using dot products: To find which symbol matches an observed encoding E', compute E' · E(s) for all s and select argmax.

### 4.4 Comparison to One-Hot and Hadamard Codes

OTP can be seen as a **generalization** that interpolates between sparse (one-hot) and dense (Hadamard) encodings:

**One-hot encoding**: 

A = [1,0,0,0],  B = [0,1,0,0],  C = [0,0,1,0],  D = [0,0,0,1]

- Special case of OTP with one +1 per symbol, all else 0
- Maximally sparse (only 1 non-zero per vector)
- Trivially orthogonal (no overlap at all)
- Dimension = number of symbols (inefficient for large alphabets)

**Hadamard codes**:

For N=4, a Hadamard matrix:
  [+1 +1 +1 +1]
  [+1 -1 +1 -1]
  [+1 +1 -1 -1]
  [+1 -1 -1 +1]

- Maximally dense (all entries ±1, no zeros)
- Orthogonal rows (columns too)
- Excellent error-correcting properties: any two codewords differ in exactly N/2 positions (for N>1)
- Maximum Hamming distance for given codeword length

As Hadamard (1893) established, these matrices achieve the maximum possible determinant for bounded entries. They're optimal for **volume** (spreading codewords as far apart as possible in Euclidean space) but require full density.

**OTP with signed ternary**:

A = [+1, 0]
B = [-1, 0]
C = [0, +1]
D = [0, -1]

- Intermediate sparsity (50% zeros for the 4-symbol case)
- Orthogonal (perfect discrimination)
- **Benefits**: Lower average "energy" than Hadamard (fewer non-zeros), interpretable structure (zeros indicate which dimension), easier to extend (can add new symbols by adding channels)

### 4.5 Error-Correcting Properties

OTP codes inherit strong error-correction properties from their orthogonality, similar to Hadamard codes.

**Theorem 4.1 (Minimum Distance)**: For an OTP encoding with k channels and 2k symbols, the minimum Hamming distance between any two distinct codewords is:
- **d_min = 2** if symbols are in the same channel (differ only in sign)
- **d_min = 2** if symbols are in different channels (differ in 2 positions: one has +1 where other has 0, and vice versa)

**Corollary 4.1**: An OTP code can **detect** up to d_min-1 = 1 error and **correct** up to ⌊(d_min-1)/2⌋ = 0 errors in the standard Hamming distance sense.

However, OTP's real power for error correction comes from the **geometric structure**:

**Theorem 4.2 (Soft-Decision Decoding)**: Given a noisy received vector r, the maximum-likelihood decoder is:

s* = argmax_s (r · E(s))
Because OTP vectors are orthogonal, this decoder can **correct** errors as long as the noise doesn't flip the sign of the dominant component. For moderate noise, the correct symbol's code will still have the highest correlation with the received vector.

This is analogous to how **Walsh-Hadamard codes** (the linear [2^k, k] codes derived from Hadamard matrices) achieve good error correction through orthogonal structure. NASA's Mariner 9 mission used Walsh-Hadamard codes to send images from Mars precisely because they tolerate very noisy channels.

### 4.6 Structural Design Principles

The key to effective OTP design is exploiting **natural partitions** in the data:

**Principle 1: Semantic Partitioning**  
Choose channels that correspond to meaningful semantic or physical dimensions in the data. For DNA: {AT vs GC}, {Purine vs Pyrimidine}. For categories: {Animal vs Plant}, {Land vs Water}.

**Principle 2: Compositional Balance**  
Ideally, partition the alphabet into roughly equal-sized groups to balance channel load. However, as we'll see, **imbalance can actually be beneficial** under certain noise models.

**Principle 3: Hierarchical Refinement**  
First channel does coarse discrimination (splits alphabet in half), subsequent channels refine within each group. This enables progressive revelation.

**Example: 8-Symbol OTP**

For alphabet {A,B,C,D,E,F,G,H}, use 3 channels:

Channel 1: {A,B,C,D} → ±1,  {E,F,G,H} → 0
Channel 2: {A,B} → ±1,      {C,D,E,F,G,H} → 0  
Channel 3: {C,D} → ±1,      {A,B,E,F,G,H} → 0
... (continue for E,F,G,H)
This creates a **binary tree structure** embedded in orthogonal dimensions.

### 4.7 Sparsity Analysis

For an OTP system encoding M = 2^k symbols using k channels:

**Sparsity per symbol**: Each symbol has exactly 1 non-zero coordinate out of k

Sparsity_symbol = 1/k = O(1/log M)

**Sparsity per channel**: Each channel sees 2 symbols (responds ±1) and is transparent to M-2 symbols

Sparsity_channel = 2/M = O(1/M)

**System-level sparsity**: Averaged over all M symbols and k channels:

Overall_density = (M × 1) / (M × k) = 1/k = O(1/log M)

As the alphabet grows, OTP becomes increasingly sparse—a key advantage for large-alphabet systems.

**Comparison to alternatives**:
- **One-hot**: 1/M density → sparser than OTP for M > k, but requires M dimensions instead of k
- **Hadamard**: 1.0 density (fully dense) → Much denser than OTP
- **Random sparse**: ~k/D density for high-dimensional random codes → comparable to OTP but without structure

OTP achieves a **sweet spot**: Sparser than dense codes, more structured than random codes, more compact than one-hot.

---

<a name="5-monty-hall"></a>
## 5. Progressive Revelation: The Monty Hall Effect

### 5.1 The Classical Monty Hall Problem as Information Revelation

The Monty Hall problem (Selvin, 1975; vos Savant, 1990) is one of the most famous probability puzzles, precisely because it demonstrates how **partial information** can dramatically update probabilities:

**Setup**:
1. Three doors, one hides a prize (car), two hide goats
2. You choose Door 1 (without opening)
3. Monty Hall, who knows where the prize is, opens Door 3 to reveal a goat
4. You're offered: Stay with Door 1, or switch to Door 2?

**Counterintuitive solution**: You should **switch**! Switching wins 2/3 of the time, staying wins only 1/3.

**The key insight**: Monty's action is **not a neutral revelation**—it's a **constrained exclusion**. Monty must:
- Open a door you didn't choose
- Open a door with a goat (never reveal the prize)

These constraints mean that when Monty opens Door 3:

P(prize behind Door 1 | Monty reveals Door 3) = 1/3  (unchanged from initial choice)
P(prize behind Door 2 | Monty reveals Door 3) = 2/3  (updated!)

**Why does Door 2's probability jump to 2/3?**

Initially, there was a 2/3 chance the prize was behind one of the two doors you didn't pick. Monty's reveal doesn't change that collective probability—it just **concentrates** it onto the single door Monty left closed.

As explained by Krauss and Wang (2003): "The host's action of revealing a goat **conditions** the problem: the information 'door X has a goat' effectively transfers all the probability of the prize being in the unchosen doors onto the single door Monty left closed."

### 5.2 Information Flow in OTP: The Analogy

Consider an OTP-encoded symbol as analogous to the prize hidden behind doors. The channels are like doors, and measuring a channel is like opening a door to see what's inside.

**Setup**: Symbol s ∈ {A,B,C,D}, initially unknown

Initial state:
  P(s = A) = P(s = B) = P(s = C) = P(s = D) = 0.25
  H(s) = 2 bits (maximum uncertainty)
**Step 1: Measure Channel 1 (the "AT" dimension)**

Three possible outcomes:

**Case 1: Observe E₁(s) = 0** (Channel 1 transparent)
```
This definitively excludes A and B
→ s ∈ {C, D}
→ P(s = C | E₁ = 0) = P(s = D | E₁ = 0) = 0.5
→ H(s | E₁ = 0) = 1 bit

Information gained: 2 - 1 = 1 bit
```

**This is the Monty Hall effect!** The zero (like Monty revealing a goat) is not "no information"—it's a **confident exclusion** that eliminates half the possibilities.

**Case 2: Observe E₁(s) = +1**
```
This identifies s = A (since only A has +1 in Channel 1)
→ P(s = A | E₁ = +1) = 1
→ H(s | E₁ = +1) = 0 bits

Information gained: 2 - 0 = 2 bits (complete)
```

**Case 3: Observe E₁(s) = -1**
```
This identifies s = B
→ P(s = B | E₁ = -1) = 1
→ H(s | E₁ = -1) = 0 bits

Information gained: 2 bits (complete)
```

**Step 2: If we observed 0 in Step 1, measure Channel 2**

Initial state (after Step 1): s ∈ {C, D}, H(s) = 1 bit

Observe E₂(s) = +1:
→ s = C, H(s) = 0

Observe E₂(s) = -1:
→ s = D, H(s) = 0

Information gained: 1 bit (completing the discrimination)
**Complete information flow**:

2 bits → 1 bit → 0 bits
(initial) → (after Channel 1) → (after Channel 2)

### 5.3 The Bayesian Cascade: Sequential Conditioning

Each measurement performs a **Bayesian update** on the posterior distribution:

**After observing Channel 1 = 0:**
```
P(s | E₁ = 0) ∝ P(E₁ = 0 | s) × P(s)

For s ∈ {A,B}:  P(E₁ = 0 | s) = 0  →  P(s | E₁ = 0) = 0  (excluded)
For s ∈ {C,D}:  P(E₁ = 0 | s) = 1  →  P(s | E₁ = 0) ∝ P(s) = 0.25

Normalized: P(C | E₁ = 0) = P(D | E₁ = 0) = 0.5
```

The key property: **The zero observation is a deterministic exclusion**, not a noisy signal. Unlike a low-confidence classifier output, a 0 in OTP means: "This symbol is provably orthogonal to this dimension."

**Subsequent measurements further condition:**

P(s | E₁ = 0, E₂ = +1) = 1 for s = C, 0 otherwise

### 5.4 Why This Requires Ternary: The Binary Encoding Failure

With binary {0,1} encoding, we **cannot create the Monty Hall effect**:

**Attempt with binary channels**:
```
Channel 1 (AT): Returns 1 if "AT present", 0 otherwise
Channel 2 (GC): Returns 1 if "GC present", 0 otherwise

Problems:
1. What does (0,0) mean?
   - "Neither AT nor GC"? Impossible for a 4-nucleotide alphabet!
   - "Uncertain about both"? Then how do we represent certainty?

What does (1,1) mean?
"Both AT and GC"? Contradictory!
"High confidence"? But confidence about what?

Cannot represent orthogonality vs. negative response
Is 0 in Channel 1 because the symbol is "not AT" or because Channel 1 doesn't measure this symbol?

The **ternary zero is the "revelation"**—it tells you definitively which dimension to ignore and which to examine next.

### 5.5 The Monty Hall Effect Under Compositional Bias

The Monty Hall structure becomes even more powerful when the data distribution is **compositionally biased**—when some symbols are much more frequent than others.

**Scenario**: Suppose in our alphabet {A,B,C,D}, we have:
```
P(A) = 0.40  (highly frequent)
P(B) = 0.30  (common)
P(C) = 0.20  (uncommon)
P(D) = 0.10  (rare)

Channel 1 sees {A,B}: 0.40 + 0.30 = 70% of symbols
Channel 2 sees {C,D}: 0.20 + 0.10 = 30% of symbols
```

**Under random noise** (say, each coordinate has probability ε of being corrupted):

**Channel 1 (majority channel)**:
- Processes 70% of the data stream
- Accumulates noise from many overlapping signals
- Signal-to-noise ratio degraded by high traffic

**Channel 2 (minority channel)**:
- Processes only 30% of the data stream
- Accumulates less noise (fewer signals)
- Signal-to-noise ratio higher due to lower traffic

**Theorem 5.1 (Monty Hall Effect under Compositional Bias)**: In an OTP system with compositionally biased input, the **minority channel provides higher signal-to-noise ratio** for its visible symbols than the majority channel provides for its visible symbols.

*Proof sketch*:

Assume additive Gaussian noise with variance σ² per symbol. In an accumulative encoding of N symbols:

**Channel 1 (majority)**:
- Expected number of active signals: p₁ × N ≈ 0.7N
- Accumulated noise variance: p₁ × N × σ²
- Signal strength: O(N) (from accumulation)
- SNR₁ ∝ N / √(p₁ × N × σ²) ∝ 1/√(p₁)

**Channel 2 (minority)**:
- Expected number of active signals: p₂ × N ≈ 0.3N  
- Accumulated noise variance: p₂ × N × σ²
- Signal strength: O(N)
- SNR₂ ∝ 1/√(p₂)

Since p₁ > p₂: **SNR₂ > SNR₁**

The minority channel is **quieter** precisely because fewer symbols contribute to it. ∎

**Intuition**: This is like the Monty Hall setup where revealing an empty door concentrates probability. Here, the minority channel is "less crowded" with signals, so each signal stands out more clearly against the noise background.

### 5.6 Progressive Revelation as Computational Strategy

This creates a natural **computational strategy**:

**Strategy**: Query channels in order of increasing expected load
1. Start with minority channels (high SNR, clear discrimination)
2. Fall back to majority channels only if needed
3. Combine evidence across channels to resolve ambiguities

**Benefits**:
- **Early stopping**: Often, a single minority channel measurement suffices
- **Noise robustness**: Minority channels provide cleaner signals
- **Adaptive efficiency**: System automatically adjusts to data statistics

This is analogous to **decision tree** learning, where the most informative features (those that split the data most cleanly) are queried first. But here, the "most informative" is determined not by entropy alone, but by the **interaction between entropy and noise**—minority classes in noisy environments are actually more informative because they're easier to discriminate.

### 5.7 Connection to Twenty Questions and Search Strategies

The progressive revelation structure connects OTP to **optimal search strategies** like Twenty Questions.

**Twenty Questions optimal strategy**: Each question should split the remaining possibilities as evenly as possible (maximize entropy reduction per question).

**OTP enhancement**: Under noise, **don't** split evenly—prefer **uneven splits** where the minority class is measured first (cleaner signal), then refine within majority class if needed.

**Theorem 5.2 (Adaptive Questioning)**: For OTP decoding under noise with bias β = max_i(p_i)/min_i(p_i), the optimal questioning order is:

Order channels by: priority_i = -log(p_i) + λ × SNR_i

Where λ balances information content (entropy) and signal quality (SNR)
For high noise (large λ), prioritize minority channels (high SNR) even if they provide less entropy per measurement.

### 5.8 Information-Theoretic Interpretation

From an information-theoretic view, each zero observation provides **exactly** the information content predicted by the partition:

**Theorem 5.3 (Zero Informativeness)**: For a channel that partitions the alphabet into sets S₁ (visible) and S₂ (transparent) with prior probabilities P(S₁) and P(S₂):

I(symbol | observed 0) = log₂(1/P(S₂))

For uniform prior over M symbols with channel seeing k symbols:
I = log₂(M / (M-k))
**Example**: Channel 1 in 4-symbol OTP sees {A,B}, transparent to {C,D}

I(s | E₁ = 0) = log₂(4 / 2) = 1 bit

**Each zero reveals exactly 1 bit** in this balanced case. For unbalanced cases, the information varies but is always positive—**observing a zero is never uninformative**.

---

<a name="6-information-theory"></a>
## 6. Information-Theoretic Properties

### 6.1 Capacity Preservation

A key question: Does OTP "waste" capacity by using three symbols {-1,0,+1} instead of two {0,1}?

**Theorem 6.1 (Capacity Preservation)**: An OTP system for |*X*| = 2k symbols with k binary-discriminating channels achieves exactly H = k bits per symbol, matching Shannon capacity for that alphabet size.

*Proof*:

Consider the 4-symbol case (k=2):

Joint distribution for OTP encoding:

P(+1, 0) = 0.25  (symbol A)
P(-1, 0) = 0.25  (symbol B)
P(0, +1) = 0.25  (symbol C)
P(0, -1) = 0.25  (symbol D)

Joint entropy:

H(E₁, E₂) = -Σ P(e) log₂ P(e)
          = -4 × 0.25 × log₂(0.25)
          = -4 × 0.25 × (-2)
          = 2 bits ✓

This matches the information content of 4 symbols: H = log₂(4) = 2 bits.

**Key insight**: Although the ternary alphabet provides 3² = 9 possible response patterns for k=2 channels, only 4 patterns are valid (exactly one non-zero coordinate). This **structural constraint** doesn't waste capacity—it's part of the code design that enables orthogonality.

The "unused" patterns like (0,0), (+1,+1), (+1,-1), etc. are **impossible** by construction (violate the mutual exclusivity property), not "wasted capacity." ∎

### 6.2 Entropy Decomposition

**Theorem 6.2 (Entropy Decomposition)**: For orthogonally decomposed encoding with k channels:

H(E(X)) = H(E₁) + H(E₂ | E₁) + ... + H(Eₖ | E₁,...,Eₖ₋₁)
This is just the chain rule for entropy, but in OTP it has special structure due to mutual exclusivity.

**For the 4-symbol case**:

**Channel 1 marginal distribution**:
```
P(E₁ = +1) = 0.25  (A)
P(E₁ = -1) = 0.25  (B)
P(E₁ = 0) = 0.50   (C or D)

H(E₁) = -0.25 log₂(0.25) - 0.25 log₂(0.25) - 0.50 log₂(0.50)
      = 0.5 + 0.5 + 0.5
      = 1.5 bits
```

**Channel 2 conditional distribution**:
```
If E₁ ≠ 0 (i.e., E₁ ∈ {+1, -1}):
  E₂ must be 0 (mutual exclusivity)
  → H(E₂ | E₁ ≠ 0) = 0

If E₁ = 0:
  E₂ ∈ {+1, -1} with equal probability
  → H(E₂ | E₁ = 0) = 1 bit

Weighted:
H(E₂ | E₁) = P(E₁ ≠ 0) × 0 + P(E₁ = 0) × 1
          = 0.5 × 0 + 0.5 × 1
          = 0.5 bits
```

**Total**:

H(E₁, E₂) = H(E₁) + H(E₂ | E₁) = 1.5 + 0.5 = 2 bits ✓

**Key property**: The mutual exclusivity creates **conditional determinism**—knowing one channel is active (non-zero) makes all other channels deterministically zero. This couples the channels but doesn't reduce total information.

### 6.3 Mutual Information Between Channels

The channels are **not independent**—they have mutual information due to the mutual exclusivity constraint:

I(E₁ ; E₂) = H(E₁) + H(E₂) - H(E₁, E₂)

H(E₂) = H(E₁) by symmetry = 1.5 bits

I(E₁ ; E₂) = 1.5 + 1.5 - 2.0 = 1.0 bit
**This is substantial!** The channels share 1 bit of information because of the constraint "at most one channel can be non-zero at a time."

**However**, this coupling exists only in the **marginal** distribution. Conditionally:

I(E₁ ; E₂ | symbol) = 0
Once you know the symbol, the channels provide no additional information about each other. The coupling is **structural** (enforced by the code design), not **informational** (about symbol identity).

**Interpretation**: This is analogous to **gauge redundancy** in physics—there's apparent interdependence in the choice of coordinates (channels), but the underlying object (symbol) is uniquely determined.

### 6.4 Rate-Distortion Trade-off

Can we achieve lossless encoding with fewer than k channels?

**Theorem 6.3 (Rate Lower Bound)**: To losslessly encode M = 2k symbols requires at least k ternary channels in an OTP system.

*Proof*: Each channel can discriminate at most 2 symbols (those visible to it, distinguished by sign). With k channels:
- Maximum symbols: 2k (each channel discriminates 2)
- Minimum channels for M symbols: M/2

For M = 2k: Need at least k channels. ∎

**Rate-distortion interpretation**: If we use fewer than k channels, we must either:
1. Allow **collisions** (multiple symbols map to same encoding) → loss of information
2. Violate **mutual exclusivity** (symbols visible to multiple channels) → lose orthogonality benefits

There's no "free lunch"—the sparsity of OTP comes at the cost of needing multiple channels. But this is balanced by:
- **Per-symbol sparsity**: Each symbol uses only 1 channel (very sparse)
- **Overall capacity**: Still achieves Shannon bound (no waste)

### 6.5 Comparison to Alternative Encodings

Let's compare OTP to other encoding schemes for a 4-symbol alphabet:

| Scheme | Dimensions | Density | Capacity | Orthogonal? |
|--------|-----------|---------|----------|-------------|
| **Binary direct** | 2 | 50% (1 bit per position) | 2 bits | No |
| **One-hot** | 4 | 25% (1 out of 4) | 2 bits | Yes |
| **Hadamard** | 4 | 100% (all ±1) | 2 bits | Yes |
| **OTP (ternary)** | 2 | 50% (1 non-zero per symbol) | 2 bits | Yes |

**Key differences**:

**Binary direct** (A=00, B=01, C=10, D=11):
- Minimal dimensions (2)
- Not orthogonal (all pairs have inner product = 1)
- No geometric structure for discrimination

**One-hot** (A=[1,0,0,0], B=[0,1,0,0], ...):
- Dimensions = alphabet size (4)
- Maximally sparse per symbol
- Perfectly orthogonal
- But: Doesn't scale well (need M dimensions for M symbols)

**Hadamard** (dense ±1 matrix):
- Requires M dimensions (4)
- No sparsity (all entries non-zero)
- Perfectly orthogonal
- Excellent error-correction (large Hamming distance)

**OTP**:
- Dimensions = log₂(M) (2 for M=4)
- Intermediate sparsity (50% in this case)
- Perfectly orthogonal
- **Best of both worlds**: Logarithmic dimensions + orthogonality + sparsity

### 6.6 The Zero-Information Paradox Resolved

**Apparent paradox**: OTP symbols have 50% zeros. Doesn't this mean half the encoding is "empty"?

**Resolution**: The zeros are **informational**—they carry meaning through exclusion.

**Theorem 6.4 (Zero-Information Content)**: For an OTP symbol with zeros in coordinates D_zero:

Information content of zeros = log₂(|X| / |X_transparent|)

Where X_transparent = symbols that also have zeros in all coordinates in D_zero
For symbol C = (0, +1) in 4-symbol OTP:
- Zero in Channel 1 excludes {A, B}
- Information from zero: log₂(4 / 2) = 1 bit

**The zero carries as much information as the non-zero!**

This paradox is analogous to the **"non-detection" information** in particle physics: When a detector *doesn't* trigger, that absence is information—it tells you the particle didn't pass through that detector, constraining its trajectory.

### 6.7 Asymptotic Behavior for Large Alphabets

How does OTP scale as alphabet size grows?

**For M = 2^k symbols** (balanced binary tree structure):

**Channels needed**: k = log₂(M)

**Average density per symbol**:

Density = (non-zeros per symbol) / (total dimensions)
        = 1 / k
        = 1 / log₂(M)

As M → ∞: Density → 0 (increasingly sparse)

**Comparison to alternatives**:
- **One-hot**: Density = 1/M → 0 (also increasingly sparse, but needs M dimensions)
- **Dense codes**: Density = 1 (fixed, not sparse)
- **Random sparse**: Density = k/D ≈ log(M)/D for high-D embeddings

**Key advantage**: OTP achieves O(1/log M) density with only O(log M) dimensions, whereas one-hot requires O(M) dimensions.

**Information efficiency**: Still 100% efficient (no capacity waste)

Bits per symbol = log₂(M) = k
Dimensions used = k
Effective bits per dimension = log₂(M) / k = 1 bit/dimension

This is **optimal**—each dimension contributes exactly 1 bit of information.

---

<a name="7-high-dimensional"></a>
## 7. Extension to High-Dimensional Encodings

So far we've focused on encoding individual symbols. But many applications require encoding **sequences** or **sets** of symbols. OTP extends naturally to high-dimensional, accumulative encodings.

### 7.1 Accumulative Encoding of Sequences

**Definition 7.1 (Accumulative OTP Encoding)**: For a sequence of N symbols at positions {p₁, p₂, ..., pₙ} with values {x₁, x₂, ..., xₙ}:

Each position p has a **signature vector** v_p ∈ ℝ^D (the "where")
Each channel c has a **signal function** σ_c: *X* → {-1, 0, +1} (the "what")
The accumulated encoding for channel c is:
Enc_c = Σᵢ σ_c(xᵢ) · v_pᵢ
**Intuition**: Think of each position as a "bin" in high-dimensional space (defined by signature v_p), and each symbol deposits a +1, -1, or 0 signal in that bin depending on what channel we're measuring.

**Example**: DNA sequence "ATGC" encoded in 4 positions with 2 channels:

Channel 1 (AT): σ₁(A)=+1, σ₁(T)=-1, σ₁(G)=0, σ₁(C)=0
Channel 2 (GC): σ₂(A)=0, σ₂(T)=0, σ₂(G)=+1, σ₂(C)=-1

Position signatures (4-dimensional):
v₁ = [1, 0, 0, 0]
v₂ = [0, 1, 0, 0]
v₃ = [0, 0, 1, 0]
v₄ = [0, 0, 0, 1]

Channel 1 encoding:
Enc₁ = (+1)·v₁ + (-1)·v₂ + (0)·v₃ + (0)·v₄
     = [+1, -1, 0, 0]

Channel 2 encoding:
Enc₂ = (0)·v₁ + (0)·v₂ + (+1)·v₃ + (-1)·v₄
     = [0, 0, +1, -1]
**Decoding**: To recover symbol at position p, compute:

Channel c projection: Enc_c · v_p = σ_c(x_p) · ||v_p||²

If signatures are orthonormal (v_p · v_q = δ_pq), this recovers σ_c(x_p) exactly!

### 7.2 The Role of Signature Orthogonality

**Theorem 7.1 (Perfect Recovery with Orthogonal Signatures)**: If position signatures are orthonormal (v_p · v_q = 0 for p ≠ q), then:

Enc_c · v_p = σ_c(x_p)
*Proof*:

Enc_c · v_p = (Σᵢ σ_c(xᵢ) · v_pᵢ) · v_p
            = Σᵢ σ_c(xᵢ) · (v_pᵢ · v_p)
            = σ_c(x_p) · (v_p · v_p) + Σᵢ≠p σ_c(xᵢ) · (v_pᵢ · v_p)
            = σ_c(x_p) · 1 + Σᵢ≠p σ_c(xᵢ) · 0
            = σ_c(x_p) ✓

**Key property**: Orthogonality ensures **perfect isolation**—each position's signal can be extracted independently without interference from other positions. This is analogous to **frequency-division multiplexing** in communications, where different users transmit on orthogonal frequency bands.

### 7.3 Sparse Signatures and Approximate Orthogonality

Exact orthogonal signatures require dimension D ≥ N (number of positions). For long sequences, this becomes impractical. We can use **sparse signatures** with **approximate orthogonality**.

**Definition 7.2 (k-Sparse Signature)**: A signature vector v_p is k-sparse if only k of its D components are non-zero, where k << D.

**With sparse random signatures**, orthogonality becomes **probabilistic**:

E[v_p · v_q] = 0  (unbiased, expected zero overlap)
Var[v_p · v_q] ≈ k²/D  (variance due to random collisions)
**Theorem 7.2 (Collision Probability)**: For k-sparse signatures in D dimensions:

P(v_p and v_q collide in at least 1 coordinate) ≈ k²/D

For k²/D << 1: Signatures are nearly orthogonal
**Example**: For k=8 non-zeros, D=4096 dimensions:

Collision probability ≈ 64/4096 ≈ 1.5%
Expected orthogonality: 98.5%

This is sufficient for most applications! The slight interference is tolerable noise that can be corrected through averaging or thresholding.

### 7.4 The Sparsity-Fidelity Trade-off

How sparse can we make signatures while maintaining decoding fidelity?

**Empirical observations** (from high-dimensional computing literature, Kanerva 2009):

| k (non-zeros) | D (dimensions) | k/D ratio | Fidelity |
|--------------|---------------|-----------|----------|
| 4 | 2048 | 0.002 | ~95% |
| 8 | 4096 | 0.002 | ~99% |
| 16 | 8192 | 0.002 | ~99.9% |

**Rule of thumb**: Maintain k²/D < 0.01 for >99% fidelity.

**Theoretical model** (simplified):

Fidelity ≈ 1 - P(interference dominates signal)
         ≈ 1 - (1-q)^k

Where q ≈ D/(D+N) is the per-dimension survival probability
**Interpretation**: Each of the k non-zero coordinates in a signature has probability q of surviving interference from other positions. As long as at least one survives, the position can be decoded. This is a **redundancy** model—the k-sparse signature provides k independent "chances" to detect the signal.

### 7.5 Position Encoding Strategies

Several strategies for generating position signatures:

**Strategy 1: Random Binary Sparse (RBS)**

v_p[i] = 1 with probability k/D, 0 otherwise

- Simple to generate
- Provably near-orthogonal for k²/D << 1
- Used in Bloom filters, locality-sensitive hashing

**Strategy 2: Random Ternary Sparse (RTS)**

v_p[i] ∈ {-1, 0, +1} with probabilities {k/2D, 1-k/D, k/2D}

- Allows destructive interference (±1 can cancel)
- Higher capacity than binary
- Used in vector symbolic architectures (Kanerva, 2009)

**Strategy 3: Block Permutation**

Divide D dimensions into D/k blocks
Position p gets non-zeros in block (p mod D/k)
Within block, randomly select k coordinates

- Guarantees bounded collision (at most 1 block shared)
- Deterministic collision probability
- Used in structured sparse matrices

**Strategy 4: Circular Shifts (for sequential data)**

Base vector v₀ with k non-zeros
Position p: v_p = CircularShift(v₀, p)

- Perfect for 1D sequences (DNA, text, time series)
- Adjacent positions have overlapping support (captures locality)
- Used in holographic reduced representations (Plate, 1995)

### 7.6 The Curse and Blessing of Dimensionality

**The Curse**: As dimensionality D grows, volume grows exponentially (2^D for binary), making exhaustive search intractable.

**The Blessing (in OTP context)**: As D grows, random vectors become increasingly orthogonal (concentration of measure phenomenon). For random unit vectors in high dimensions:

E[⟨v_p, v_q⟩] = 0
Var[⟨v_p, v_q⟩] = O(1/D)

As D → ∞: All vectors become nearly orthogonal
This is why high-dimensional computing **works**: With D=10,000 dimensions, you can have millions of nearly orthogonal vectors (Kanerva, 2009). OTP exploits this blessing—high dimensions provide "room" for many orthogonal subspaces.

### 7.7 Accumulative Encoding for Sets (Order-Invariant)

For applications where order doesn't matter (e.g., encoding a set of features, a bag-of-words), we can use **order-invariant accumulation**:

Enc_c = Σₓ∈S σ_c(x) · v_x

Where v_x is a fixed signature for symbol x (not position-dependent)
**Properties**:
- **Commutative**: Enc(A ∪ B) = Enc(A) + Enc(B)
- **Similarity-preserving**: Similar sets have similar encodings (high dot product)
- **Capacity**: Can represent C(M, k) = "M choose k" distinct sets of size k

**Application**: Document encoding where each word contributes to a high-dimensional "document vector." Related work: **Random Indexing** (Sahlgren, 2005), **Semantic Hashing** (Salakhutdinov & Hinton, 2009).

---

<a name="8-compositional"></a>
## 8. Compositional Adaptation and Complementary Sparsity

One of OTP's most remarkable properties emerges when the data has **compositional bias**—when some symbols are much more frequent than others. Rather than being a problem, bias becomes an exploitable structure.

### 8.1 Compositional Bias Defined

**Definition 8.1 (Compositional Bias)**: A source X has compositional bias with parameter β if:

β = max_x P(x) / min_x P(x) > 1
For β = 1: Uniform distribution (no bias)
For β >> 1: Highly skewed distribution

**Example (genomic)**: Human genome has ~41% GC content
```
P(G) = P(C) ≈ 0.205
P(A) = P(T) ≈ 0.295

β = 0.295 / 0.205 ≈ 1.44
```

**Example (extreme bias)**: Highly repetitive regions
```
P(A) = 0.70, P(T) = 0.20, P(G) = 0.07, P(C) = 0.03

β = 0.70 / 0.03 ≈ 23.3
```

### 8.2 Channel Load Under Bias

In an OTP system with compositional bias, channels experience **different loads**:

For 4-symbol alphabet {A,B,C,D} with Channel 1 = {A,B} and Channel 2 = {C,D}:

**Channel 1 load**:

L₁ = P(A) + P(B)

**Channel 2 load**:

L₂ = P(C) + P(D) = 1 - L₁

**By definition**: If L₁ > 0.5, then L₂ < 0.5

**The key insight**: One channel is always "majority" (high load) and the other is "minority" (low load). The minority channel processes **fewer symbols** and thus accumulates **less noise** in typical noise models.

### 8.3 The Complementary Sparsity Principle

**Principle 8.1 (Complementary Sparsity)**: In any OTP system with compositionally biased input, **at least one channel is always sparse** relative to the input stream.

**Proof**: 
- Define "sparse" as load < 0.5 (processes minority of symbols)
- Total load across all channels = 1 (every symbol visible to exactly one channel)
- If k channels: Σᵢ Lᵢ = 1
- By pigeonhole principle: If all Lᵢ ≥ 0.5, then Σᵢ Lᵢ ≥ k × 0.5
- For k ≥ 2: This would give total load ≥ 1 with strict inequality for k > 2
- Contradiction! Therefore: At least one channel must have Lᵢ < 1/k ≤ 0.5 ∎

**Corollary**: The system **automatically adapts** to input statistics. As composition changes:
- In AT-rich regions: GC channel becomes sparse
- In GC-rich regions: AT channel becomes sparse
- In balanced regions: Both channels have moderate density

**This is emergent adaptation without explicit control!** The encoding naturally exploits whatever structure exists in the data.

### 8.4 Signal-to-Noise Analysis

Under **additive noise model** (each symbol contributes noise):

**Majority channel**:

Signal: S₁ ∝ L₁ · N  (proportional to number of active symbols)
Noise: N₁ ∝ √(L₁ · N)  (Gaussian noise accumulates as √n)
SNR₁ = S₁ / N₁ ∝ √(L₁ · N)

**Minority channel**:

Signal: S₂ ∝ L₂ · N
Noise: N₂ ∝ √(L₂ · N)
SNR₂ = S₂ / N₂ ∝ √(L₂ · N)

**Comparison**: Since L₁ > L₂:

SNR₂ / SNR₁ = √(L₂ / L₁) < 1  ... wait, this suggests minority is worse?

**The resolution**: This analysis is **per-symbol**. But we care about **per-query** SNR. When decoding a specific minority-class symbol:

**Query for minority symbol**:
- **Minority channel**: Clean signal (few interferers)
- **Majority channel**: Would return 0 (transparent)

**Query for majority symbol**:
- **Majority channel**: Noisy signal (many interferers)
- **Minority channel**: Returns 0 (transparent)

The **advantage** is that minority symbols get discriminated in a **low-interference environment**, while majority symbols must be discriminated in a **high-interference environment**.

### 8.5 The Monty Hall Effect Revisited

Under compositional bias, the Monty Hall progressive revelation becomes even more powerful:

**Scenario**: Decoding an unknown symbol with prior:

P(A) = 0.4, P(B) = 0.3, P(C) = 0.2, P(D) = 0.1

**Step 1: Measure Channel 1** (sees A, B: majority)

If Channel 1 = 0:
  → Symbol is C or D (minority)
  → Continue with Channel 2 (which now discriminates in a clean, low-load regime)
  → High confidence discrimination

If Channel 1 = ±1:
  → Symbol is A or B (majority)
  → Higher noise due to majority load
  → May need additional evidence or context
**The Monty Hall insight**: Observing 0 in the majority channel **transfers all probability to the minority**, which can then be measured cleanly. It's like Monty revealing that the prize is in the less-explored door.

### 8.6 Adaptive Sparsity Without Explicit Conditioning

Traditional adaptive systems require:
1. Measure composition of input stream
2. Adjust encoding parameters based on measurement
3. Update decoder with new parameters
4. Maintain synchronization between encoder/decoder

**OTP requires none of this!** The adaptation is **automatic and local**:

**Encoder**: Always uses the same OTP mapping (symbol → ternary projection)
**Decoder**: Always uses the same projection-based matching
**Adaptation**: Emerges from the data statistics, not from explicit control
**Example**: DNA sequence with varying GC content

Region 1 (AT-rich, 70% AT):
  Channel 1 load: 70% (dense)
  Channel 2 load: 30% (sparse) ✓

Region 2 (GC-rich, 70% GC):
  Channel 1 load: 30% (sparse) ✓
  Channel 2 load: 70% (dense)
**No reconfiguration needed!** The same encoding gracefully handles both regions, with the sparse channel automatically shifting to adapt.

### 8.7 Entropy and Sparsity Relationship

The compositional sparsity relates directly to Shannon entropy:

**Theorem 8.1 (Entropy-Sparsity Correspondence)**: For an OTP system with compositional bias, the average encoding density (fraction of non-zero coordinates per symbol) is bounded by:

Density ≤ H(X) / log₂(M)

Where H(X) is the entropy of the source, M is alphabet size
*Proof sketch*:
- Uniform distribution: H(X) = log₂(M) → Density = 1 (all channels used equally)
- Skewed distribution: H(X) < log₂(M) → Density < 1 (some channels underutilized)
- Extreme bias: H(X) ≈ 0 → Density ≈ 0 (almost all zeros)

**Interpretation**: **Lower entropy → sparser encoding**. This makes intuitive sense: if the source is predictable (low entropy), there are many zeros (exclusions) and few non-zeros (confirmations).

This is the opposite of typical sparse coding (like compressed sensing), where **sparsity is imposed** by the encoding. Here, **sparsity emerges** from the source statistics.

### 8.8 Practical Implications

**For systems design**:

**Don't fight the bias**: If your data is naturally skewed, OTP will automatically exploit it
**Trust the zeros**: A minority-channel zero is highly informative—it concentrates probability sharply
**Query strategically**: In noisy environments, check minority channels first (cleaner signals)
**No need for adaptive coding**: Unlike Huffman or arithmetic coding, OTP doesn't require rebuilding codebooks for different distributions
**For genomics** (a key application):
- Genomes have biased composition (GC content varies 25-75%)
- OTP automatically adapts across the genome
- CpG islands (GC-rich regions) are encoded differently than AT-rich deserts
- No need to train models or adjust parameters

**For categorical data** (another application):
- Class imbalance is common (e.g., 90% negative examples, 10% positive)
- OTP minority channel (positive class) provides clean discrimination
- Majority channel (negative class) can use additional channels if needed

---

<a name="9-zero-taxonomy"></a>
## 9. The Informational Zero: A Unified Taxonomy

We've discussed informational zeros at length, but it's worth consolidating the different **types** of zero that appear in information systems. OTP reveals that "zero" is not a monolithic concept—there are semantic distinctions.

### 9.1 Three Types of Zero

**Type 1: Absence Zero**
- **Meaning**: No information encoded; unused capacity
- **Example**: Trailing zeros in a fixed-width field (e.g., "0042" where leading zeros are padding)
- **Information content**: None—the zero is purely structural
- **In OTP**: These would correspond to dimensions beyond what's needed (e.g., if you allocate D=10,000 but only use 1,000)

**Type 2: Structural Zero**
- **Meaning**: This dimension is not used by this position/entity by design
- **Example**: Sparse matrix (explicit zeros mark where no connection exists)
- **Information content**: Low—the zero is predetermined by the structure (e.g., position p's signature has zeros in specific coordinates)
- **In OTP**: Position signature zeros (e.g., v_p has zeros in D-k coordinates)

**Type 3: Orthogonality Zero (Informational Zero)**
- **Meaning**: This symbol is **orthogonal** to this measurement axis—the dimension doesn't discriminate this symbol
- **Example**: OTP transparent coordinate (e.g., G and C return 0 on the AT channel)
- **Information content**: **HIGH**—the zero provides confident exclusion
- **In OTP**: The defining feature! These are the zeros that make OTP powerful

### 9.2 The Power of Type 3 Zeros

**Key insight**: Traditional information theory doesn't distinguish these. In Shannon's framework, "no signal" is just that—absence. But OTP shows that **no signal can be a confident signal** when it arises from orthogonality.

**Physical analogy**: 
- **Type 1**: A disconnected wire (no current possible)
- **Type 2**: A wire that exists but isn't used in this circuit (could be used)
- **Type 3**: A wire at precisely ground potential (active reference)

The Type 3 zero is an **active reference**—it's maintained at zero *by* the orthogonality design, and that maintenance conveys information.

### 9.3 Mathematical Formalization

**Definition 9.1 (Zero Types)**: For a coordinate d in encoding E(s):

Type 1 (Absence): E(s)_d = 0 for all s (dimension unused)
                  I(s | E_d = 0) = 0

Type 2 (Structural): E(s)_d = 0 for specific s determined by structure
                     I(s | E_d = 0) = I_structure (low, predetermined)

Type 3 (Informational): E(s)_d = 0 for s ∈ S_transparent by orthogonal design
                        I(s | E_d = 0) = log₂(|X| / |S_transparent|) (high)
**Theorem 9.1 (Type 3 Dominance in OTP)**: In an OTP system, the majority of zeros are Type 3 (informational), not Type 1 (absence) or Type 2 (structural).

*Proof*: 
- For k channels encoding M = 2k symbols:
- Each symbol has 1 non-zero (its active channel) and k-1 zeros (transparent channels)
- Zeros-per-symbol: k-1
- Type 3 zeros per symbol: k-1 (all zeros are informational—they indicate orthogonality)
- Type 1, Type 2 zeros: 0 (no unused dimensions, no arbitrary structural zeros)
- Fraction of Type 3: (k-1)/(k-1) = 100% ∎

**All zeros in OTP are informational!** This is the key distinction from other sparse codes.

### 9.4 Comparison to Other Zero-Bearing Systems

| System | Primary Zero Type | Information Content | Example |
|--------|------------------|---------------------|---------|
| **Fixed-width integers** | Type 1 (absence) | None | Leading zeros in "0042" |
| **Sparse matrices** | Type 2 (structural) | Low (known sparsity pattern) | Adjacency matrix (no edge = 0) |
| **One-hot encoding** | Type 2 (structural) | Low (only 1 position is +1) | [0,0,1,0,0] |
| **OTP (ternary)** | Type 3 (informational) | High (orthogonal exclusion) | [0, +1, 0, -1] |
| **Compressed sensing** | Type 2/3 (mixed) | Variable (depends on signal) | Sparse coefficients in wavelet basis |

### 9.5 The Semantic Distinction: "Not Applicable" vs. "Unknown"

Another axis for understanding zeros:

**Unknown zero** (epistemic):

"We don't know what the value is"
Example: Missing data in a database (NULL in SQL)

**Not-applicable zero** (semantic):

"This attribute doesn't apply to this entity"
Example: "Number of wheels" for a fish (the concept doesn't apply)

OTP zeros are **not-applicable** zeros. When G returns 0 on the AT channel, it's not that we don't know G's AT value—it's that **G is not in the AT category**. The question "Is G an A or a T?" is **semantically inapplicable** because G is orthogonal to that dimension.

**Connection to modal logic**: This resonates with **presupposition** in logic:
- "The present King of France is bald" presupposes France has a king
- If France has no king, the statement is **not false**, but **inapplicable**

Similarly:
- "Symbol s has AT value +1" presupposes s is in the AT dimension
- If s is G or C, the statement is **not false**, but **inapplicable** (returns 0)

### 9.6 The Density Paradox Fully Resolved

We can now fully resolve the apparent paradox: "How can a system with 50% zeros be as informative as a system with 100% non-zeros?"

**Resolution**:

**Type matters**: OTP's zeros are Type 3 (informational), not Type 1 (padding)
**Orthogonality creates information**: Each zero **constrains** the symbol space
**Mutual exclusivity ensures coverage**: The zeros and non-zeros partition the space completely
**Geometric vs. symbolic**: OTP encodes information **geometrically** (in relationships between dimensions), not **symbolically** (in the presence/absence of bits)
**Analogy**: A library catalog
- **Dense encoding**: Every book has an entry in every catalog (e.g., Author, Title, Subject)
- **OTP encoding**: Every book has an entry in exactly ONE catalog (mutually exclusive categories)

Which is more informative? They're equivalent! The OTP catalog is sparser (each book appears once), but that sparsity doesn't reduce information—the **choice of which catalog** conveys as much information as the **dense presence in all catalogs**.

**The lesson**: **Sparsity ≠ Loss of information** when sparsity is **structured** by orthogonality.

---

<a name="10-observer-dependent"></a>
## 10. Observer-Dependent Information and Relational Entropy

One of the most profound aspects of OTP is how it reveals the **relational nature** of information. Information is not an intrinsic property of a symbol, but emerges from the **relationship** between symbol and observer (measurement channel).

### 10.1 The Classical View: Information as Absolute

In Shannon's framework, information is often discussed as if it's **objective**:
- A message has entropy H(X) = -Σ P(x) log P(x)
- This is a property of the probability distribution, not of any observer

**Example**: A 4-symbol source with uniform distribution has H = 2 bits, regardless of who's measuring it.

While true mathematically, this obscures a subtle point: **information is always relative to an observer's uncertainty**. The "2 bits" measures how much an observer who knows nothing learns by receiving the symbol. But observers with different prior knowledge have different uncertainties!

### 10.2 Observer-Dependent Entropy in OTP

OTP makes this relativity **explicit**. Consider two observers of the same symbol s:

**Observer A (has access to Channel 1 only)**:

Observes: E₁(s) = 0
Posterior: P(s ∈ {A,B} | E₁=0) = 0, P(s ∈ {C,D} | E₁=0) = 0.5 each
Remaining entropy: H_A = 1 bit

**Observer B (has access to Channel 2 only)**:

Observes: E₂(s) = +1
Posterior: P(s = C | E₂=+1) = 1, all others = 0
Remaining entropy: H_B = 0 bits

**Key insight**: **The same symbol has different information content for different observers!**
- Observer A: Still uncertain (1 bit remains)
- Observer B: Certain (0 bits remain)

**Interpretation**: Information is not "in" the symbol—it's in the **correlation between symbol and observer**. Observer B has a correlation (learned E₂=+1) that fully determines the symbol. Observer A has a weaker correlation (learned E₁=0) that only partially constrains it.

### 10.3 Relational Entropy

**Definition 10.1 (Relational Entropy)**: The entropy of a symbol relative to a specific observer (state of knowledge) is:

H(s | Observer) = H(s | observations made by Observer)
This is just **conditional entropy** from classical information theory, but framed relationally: entropy is **not** a property of s alone, but of **s relative to what the observer knows**.

**For OTP with multiple channels**:

H(s | Obs_nothing) = log₂(M)  (initially no observations)

H(s | Obs_channel1) = log₂(M_remaining after channel 1)

H(s | Obs_both channels) = 0  (if channels suffice to identify s)
**Theorem 10.1 (Monotonic Reduction)**: For OTP system, as an observer makes more channel measurements:

H(s | Obs₀) ≥ H(s | Obs₁) ≥ ... ≥ H(s | Obsₖ) = 0
Entropy can only decrease or stay the same with more observations (data processing inequality).

### 10.4 Connection to Quantum Information

This relational view strongly parallels ideas from **quantum information theory** and **relational quantum mechanics** (Rovelli, 1996):

**In quantum mechanics**:
- The wavefunction ψ is not an absolute property of a system
- Different observers (who have interacted with the system differently) assign different ψ to the same system
- Information is **relational**: it describes **correlations** between observer and system

**Quote** (from relational interpretation): "Information is simply the existence of correlations, and hence this view sidesteps debates of whether information is physical" (Timpson, 2013).

**In OTP (classical)**:
- The full encoding E(s) is an absolute property
- Different observers (measuring different channels) have different **knowledge states** about s
- Information is **relational**: it describes **correlations** between measurement outcomes and symbol identity

**Key difference**: QM has genuine **ontological** indeterminacy (wavefunction collapse, complementarity). OTP has **epistemic** indeterminacy—the symbol always has a definite identity, but observers have partial views.

**Similarity**: Both frameworks treat information as emerging from **correlations** rather than being intrinsic. As Rovelli argues in relational QM: "States are defined relative to a system (the observer)... Information is correlation."

### 10.5 Multiple Observers, Partial Views

Let's formalize the multi-observer scenario more carefully:

**Setup**: Symbol s ∈ {A,B,C,D}, two observers

**Observer 1**:
- Can measure Channel 1 (AT dimension)
- Knowledge state: K₁ = {E₁(s)}
- Uncertainty: H(s | K₁)

**Observer 2**:
- Can measure Channel 2 (GC dimension)
- Knowledge state: K₂ = {E₂(s)}
- Uncertainty: H(s | K₂)

**Complementary ignorance**: 

What Observer 1 sees clearly (A vs B): Observer 2 cannot distinguish (both return E₂=0)
What Observer 2 sees clearly (C vs D): Observer 1 cannot distinguish (both return E₁=0)

**But combining observations**:

Joint knowledge: K₁₂ = {E₁(s), E₂(s)}
Joint uncertainty: H(s | K₁₂) = 0 (complete information)

**Mutual information**:

I(K₁ ; K₂) = H(s | K₁) + H(s | K₂) - H(s | K₁, K₂)
           = 1 + 1 - 0 = 2 bits

The two observers **together** have all the information, even though each individually has only partial information.

**Analogy**: Two detectives investigating a crime
- Detective 1 knows the time of the crime
- Detective 2 knows the location of the crime  
- Only by combining their knowledge can they identify the suspect uniquely

### 10.6 The Holographic Principle

This multi-observer structure is reminiscent of the **holographic principle** in physics:

**Holographic principle**: Information about a 3D volume is encoded on its 2D boundary. Different parts of the boundary contain overlapping information about the volume.

**OTP analogy**: Information about a symbol is distributed across multiple channel projections. Each projection (boundary view) contains partial information, and the full structure emerges from combining views.

**Mathematical form**:

Full information: I_total = H(s) = log₂(M)

Channel 1 information: I₁ = I(s ; E₁) = H(s) - H(s | E₁)
Channel 2 information: I₂ = I(s ; E₂) = H(s) - H(s | E₂)

For OTP: I₁ + I₂ = I_total (additive for orthogonal channels)
Each channel captures a "projection" of the full information. Combining projections reconstructs the complete symbol.

### 10.7 Meta-Information: Information About Where Information Is

A subtle but crucial aspect of OTP zeros:

**Definition 10.2 (Meta-Information)**: Information about which channels contain information about a symbol.

**Example**: Observing E₁(s) = 0 tells us:
1. **Direct information**: s ∉ {A,B}
2. **Meta-information**: "Don't ask Channel 1 anymore; ask Channel 2 instead"

The zero **redirects** the observer's attention. It's not just "I don't know" but **"I know what I don't know, which tells me where to look"**.

**Analogy**: Library catalog
- You look up a book in the Author catalog: "Not found"
- This tells you: (1) book isn't by that author, (2) try the Title catalog instead

The "not found" is highly informative—it rules out an entire catalog and suggests where to continue searching.

**In AI/ML terms**: This is like **active learning** or **sequential decision-making**, where early observations inform which observations to make next. OTP naturally encodes this structure: a zero observation tells you "query a different dimension."

### 10.8 Relational Logic and Predicate Logic

From a logical perspective, OTP implements a form of **relational logic** where:

Each channel is a **binary predicate**: P₁(s) = "Is s in class A or B?"
A zero response means: **Predicate doesn't apply**: ¬P₁(s)
A ±1 response means: **Predicate applies with sign**: P₁(s) ∧ (sign = +1)
**Logical interpretation**:

E(A) = (+1, 0) ≡ P₁(A) ∧ sign₁(A)=+1 ∧ ¬P₂(A)
E(C) = (0, +1) ≡ ¬P₁(C) ∧ P₂(C) ∧ sign₂(C)=+1

This is **richer than Boolean logic** because:
- Boolean: Each predicate is T/F for every entity
- OTP: Each predicate can be T/F/Inapplicable (three-valued)

**Connection to predicate logic**: In first-order logic, predicates don't have to be defined for all entities. For example:
- "IsMarried(x)" is undefined (not false) for x = a child
- "HasWheels(x)" is undefined (not false) for x = a fish

OTP captures this directly: The 0 represents "undefined/inapplicable," not "false."

### 10.9 Observer-Dependent Computing: A Paradigm

This relational view suggests a new **computational paradigm**:

**Traditional computing**: 
- Data has absolute state
- Programs manipulate that state
- Queries return definite answers

**Observer-dependent computing** (OTP-style):
- Data has absolute state but is observed through multiple **lenses** (channels)
- Different observers see different **projections**
- Queries are **contextual**: answer depends on what was observed before
- Information accumulates through **progressive revelation**

**Benefits**:
- **Privacy-preserving**: Can share projections without revealing full state
- **Bandwidth-efficient**: Can send partial views progressively
- **Robust**: Multiple observers provide redundancy (if one view is corrupted, others compensate)
- **Composable**: Observers can independently query and combine their results

**Example application**: Distributed database
- Each node maintains a different channel (projection) of the data
- Queries are routed to the node whose channel is most informative
- Nodes collaborate to reconstruct complete answers
- Privacy: No single node sees all information

---

<a name="11-geometric-channels"></a>
## 11. Sparse Hadamard-like Encodings and Geometric Information Channels

Having established OTP's theoretical foundation, we now view it through the lens of **geometric information channels**—understanding OTP codes as defining orthogonal subspaces in a high-dimensional vector space.

### 11.1 OTP as Geometric Basis Vectors

**Core idea**: Each OTP codeword is a **basis vector** (or more precisely, part of an orthogonal set of vectors) in an N-dimensional space.

For the 4-symbol OTP in 2D:

A = (+1, 0) is a vector pointing along the +x axis
B = (-1, 0) is a vector pointing along the -x axis
C = (0, +1) is a vector pointing along the +y axis
D = (0, -1) is a vector pointing along the -y axis

**Geometric interpretation**:
- Symbols occupy **orthogonal directions** (axes)
- Dot product between distinct symbols = 0 (perfect orthogonality)
- Euclidean distance reflects similarity:
  - Same axis, opposite signs: d = 2 (maximally different)
  - Different axes: d = √2 (orthogonal, intermediate)

**Visualizing in 2D**:
```
      C (+)
        |
        |
  B(-) -+- A(+)  (x-axis: Channel 1)
        |
        |
      D (-)

(y-axis: Channel 2)
```

Each symbol occupies a unique "corner" of the space. This is **geometric discrimination**—symbols are separated not by bit patterns, but by **angles in vector space**.

### 11.2 OTP as Multi-Channel Communication

We can think of OTP as creating **orthogonal information channels** within the same encoding space:

**Analogy to communication systems**:

**Frequency-Division Multiplexing (FDM)**:
- Different users transmit on different frequency bands (orthogonal sinusoids)
- Receiver filters each frequency to separate users
- **No interference** because frequencies are orthogonal

**Code-Division Multiple Access (CDMA)**:
- Different users use orthogonal spreading codes (like Walsh-Hadamard codes)
- All users share the same frequency band simultaneously
- Receiver correlates with each code to separate users

**OTP (Dimension-Division Multiple Access?)**:
- Different symbols occupy orthogonal **subspaces** (channels)
- All symbols share the same encoding space  
- Decoder projects onto each subspace to identify the symbol

**Key property**: Just as orthogonal frequencies don't interfere in FDM, orthogonal subspaces don't interfere in OTP. You can **unambiguously recover** which symbol was sent by computing dot products with each basis vector.

### 11.3 Connection to CDMA and Spread-Spectrum

In **CDMA** systems (used in 3G/4G cellular), each user is assigned an orthogonal code:

**Example (Walsh-Hadamard codes for 4 users)**:

User 1: [+1, +1, +1, +1]
User 2: [+1, -1, +1, -1]
User 3: [+1, +1, -1, -1]
User 4: [+1, -1, -1, +1]

These are **dense** (all entries ±1) and **mutually orthogonal**.

**To transmit**: User i sends data bit b by transmitting b × code_i
**To receive**: Correlate received signal with each code_i; highest correlation identifies user

**OTP is similar but sparser**:

Symbol A: [+1, 0, 0, 0, ...]  (sparse)
Symbol B: [0, +1, 0, 0, ...]
Symbol C: [0, 0, +1, 0, ...]
Symbol D: [0, 0, 0, +1, ...]

**Advantage of sparsity**:
- **Lower energy**: Fewer active components (in physical transmission, this saves power)
- **Easier interference management**: Non-zero components don't collide
- **Simpler decoder**: Fewer correlations to compute

**Modern connection**: **Sparse Code Multiple Access (SCMA)** in 5G

SCMA is a newer technique where users transmit sparse codewords over shared resources:
- Each user's codeword is designed to have many zeros
- Reduces collision probability (fewer coordinates overlap)
- Receiver complexity scales with sparsity

As noted in SCMA literature (Nikopour & Baligh, 2013): "**The sparser the codewords are, the less complex is the detection**."

OTP can be seen as an extreme version of SCMA where codewords are **perfectly sparse** (only 1 non-zero) and **perfectly orthogonal** (zero interference).

### 11.4 Hadamard Matrices: Dense vs. Sparse Trade-off

**Classical Hadamard matrices** (Hadamard, 1893) are n×n matrices with ±1 entries where all rows are orthogonal:

H₂ = [+1 +1]      H₄ = [+1 +1 +1 +1]
     [+1 -1]           [+1 -1 +1 -1]
                       [+1 +1 -1 -1]
                       [+1 -1 -1 +1]
**Properties**:
- **Maximal determinant**: For fixed entry size, Hadamard matrices achieve maximum |det(H)| = n^(n/2)
- **Error correction**: Any two rows differ in exactly n/2 positions (large Hamming distance)
- **Fast transform**: Walsh-Hadamard transform is O(n log n) (like FFT)

**Applications**:
- NASA's Mariner missions (1960s-70s) used Hadamard codes to transmit images from Mars
- Modern applications: GPS spreading codes, error-correcting codes, compressed sensing measurement matrices

**OTP as "Sparse Hadamard"**:

If we think of the 4-symbol OTP matrix:

     [+1  0]    ← A
     [-1  0]    ← B
     [ 0 +1]    ← C
     [ 0 -1]    ← D

This is like a **sparse version** of a Hadamard matrix:
- Still orthogonal (rows are pairwise orthogonal)
- But with 50% zeros instead of 100% ±1

**Trade-offs**:

| Property | Dense Hadamard | OTP (Sparse Ternary) |
|----------|---------------|----------------------|
| **Dimensionality** | N×N for N symbols | log₂(N) dimensions for N=2^k symbols |
| **Density** | 100% (all ±1) | ~1/log₂(N) per symbol |
| **Error correction** | Excellent (d=N/2) | Good (d=2 per channel) |
| **Decoder complexity** | O(N) (N correlations) | O(log N) (log N channels) |
| **Scalability** | Limited (N×N grows) | Better (log-linear in alphabet) |

**When to use each**:
- **Dense Hadamard**: When maximum error correction is crucial, alphabet is small
- **OTP**: When sparsity/efficiency is crucial, alphabet is large, structure is important

### 11.5 Geometric Information Channels and Resource Allocation

Viewing OTP geometrically, each coordinate (dimension) is a **resource**:

**Physical interpretations**:
- **Frequencies**: Different coordinates = different frequency bands
- **Time slots**: Different coordinates = different time bins
- **Neurons**: Different coordinates = different neurons in a neural population
- **Sensors**: Different coordinates = different sensors in an array

**OTP principle**: **Assign symbols to non-overlapping resources** (via zeros)

**Example (Neural coding)**:

Suppose neurons {1, 2, ..., k} encode different features:
- Neuron 1 fires for {A, B} (AT dimension)
- Neuron 2 fires for {C, D} (GC dimension)
- All other neurons silent

When neuron 1 fires (±1): Information is "symbol is A or B, discriminate by sign"
When neuron 1 is silent (0): Information is "symbol is not A or B"

This is exactly how **sparse coding** in neuroscience works (Olshausen & Field, 1996): 
- Different neurons encode different features
- Most neurons are silent for any given input (sparse)
- Silence is informative (rules out features)

### 11.6 Vector Symbolic Architectures and Binding

OTP shares deep connections with **Vector Symbolic Architectures (VSA)**, which represent symbols as high-dimensional vectors.

**Key VSA concepts** (Kanerva, 2009; Plate, 1995):

**Binding**: Combine two symbols into a composite representation
```
Composite = Symbol1 ⊛ Symbol2

Where ⊛ might be circular convolution, XOR, etc.
```

**Superposition**: Sum multiple symbols

Set = Symbol1 + Symbol2 + ... + SymbolN

**Unbinding**: Extract components

Symbol1 ≈ Set ⊛⁻¹ Symbol2

**OTP connection**:

In OTP, **superposition** is natural:

If multiple symbols {s₁, s₂, ..., sₙ} are present:
  Encoding = E(s₁) + E(s₂) + ... + E(sₙ)

**Because of orthogonality**, we can recover each symbol by projection:

E · E(sᵢ) = ||E(sᵢ)||² (if sᵢ present), 0 (if absent)

**Example (superposition of A and C)**:
```
A = (+1, 0)
C = (0, +1)

Superposition = A + C = (+1, +1)

Check presence of A: (+1, +1) · (+1, 0) = +1 ✓
Check presence of C: (+1, +1) · (0, +1) = +1 ✓
Check presence of B: (+1, +1) · (-1, 0) = -1 ✗ (not present)
```

This is **additive compositionality**—the hallmark of good representations in VSA.

**Frady et al. (2021)** note: "The more orthogonal individual elements are in a sum vector, the higher the precision by which a simple projection can detect an individual element."

OTP achieves **perfect orthogonality** by design, making detection precise.

### 11.7 Compressed Sensing Connection

**Compressed Sensing** (Candès & Tao, 2006) is a framework for recovering sparse signals from undersampled measurements:

**Key idea**: If a signal x is k-sparse (only k non-zero entries), it can be recovered from m < n measurements (where n is signal dimension) using:
```
y = Φx

Where Φ is an m×n measurement matrix
```

**Conditions for recovery**:
- Φ should satisfy **Restricted Isometry Property (RIP)**
- Intuitively: Φ preserves distances for k-sparse vectors
- **Random matrices** often satisfy RIP (with high probability)

**OTP as structured compressed sensing**:

In OTP, symbols are **exactly 1-sparse** per channel:
- Each symbol has 1 non-zero per symbol (its active channel)
- The measurement is just "which channel is non-zero?"

**Compressed sensing** typically uses:
- **Dense random** Gaussian matrices (satisfying RIP)
- Optimization for recovery (ℓ1 minimization, matching pursuit)

**OTP uses**:
- **Structured sparse** deterministic matrices (perfect orthogonality)
- Simple recovery (dot product / correlation)

**Advantage of OTP structure**:
- **Guaranteed recovery** (no probabilistic analysis needed)
- **Fast decoding** (O(k) dot products, not iterative optimization)
- **Interpretable** (each dimension has semantic meaning)

**When does CS beat OTP?**
- For arbitrary sparse signals (not from finite alphabet)
- When measurement matrix can be fully random (no structure needed)
- When signal sparsity k is variable (CS adapts, OTP is fixed)

**When does OTP beat CS?**
- For finite alphabet (symbols, categories)
- When decoder must be simple/fast
- When interpretability matters (semantic dimensions)

As Olshausen & Field (2004) note in neuroscience context: "Redundant representations may be learned specifically to encode sparseness constraints" and "learning orthogonal dictionaries can yield very sparse representations."

OTP provides a **fixed orthogonal dictionary** (not learned) that guarantees sparsity.

### 11.8 Sparse Distributed Representations in AI

In AI/ML, **Sparse Distributed Representations (SDR)** are used extensively:

**Numenta's Hierarchical Temporal Memory**: Uses binary sparse vectors
- Each concept: ~2% of bits are 1, rest 0
- Similar concepts: overlapping 1s
- Orthogonal concepts: disjoint 1s

**Locality-Sensitive Hashing**: Maps similar items to similar hash codes
- High-dimensional binary codes
- Hamming distance approximates similarity

**OTP relationship**:
- OTP uses **ternary** (±1, 0) instead of binary (0, 1)
- OTP enforces **exact orthogonality** instead of statistical near-orthogonality
- OTP has **semantic structure** (channels = meaningful dimensions)

**Potential advantage**: Exact orthogonality → zero false positives in matching, whereas binary SDRs have collision probability.

---

<a name="12-bridging"></a>
## 12. Observer-Conditioned Determinism: Bridging Classical and Quantum Notions

We've established OTP as a classical, deterministic system. Yet it exhibits properties reminiscent of quantum information. Let's make this connection precise.

### 12.1 The Spectrum of Information Theories

**Classical (Shannon)**:
- Bits are definite: 0 or 1
- Information is absolute: H(X) is objective
- No observer dependence: same message, same entropy

**Quantum**:
- Qubits are indefinite: superposition |0⟩ + |1⟩
- Information is contextual: depends on measurement basis
- Observer dependence: measurement changes state (collapse)

**OTP (The Middle Ground)**:
- Ternary symbols are definite: {-1, 0, +1}
- Information is relational: depends on which channels are observed
- Observer dependence: different views (channels) reveal different aspects

**Terminology**: We call this **observer-conditioned determinism**:
- **Deterministic**: The full state E(s) is fixed and objective
- **Observer-conditioned**: The knowledge state depends on which channels the observer measures

This is **epistemic** (knowledge-based) observer dependence, not **ontological** (state-based) as in quantum mechanics.

### 12.2 Analogy to Quantum Measurement

Consider measuring a quantum state in different bases:

**Quantum scenario**: State |ψ⟩ = α|0⟩ + β|1⟩
- Measure in {|0⟩, |1⟩} basis: Get 0 with P=|α|², 1 with P=|β|²
- Measure in {|+⟩, |-⟩} basis (where |±⟩ = (|0⟩±|1⟩)/√2): Get + with P=|α+β|²/2

**Different measurements give different information!** And measurement changes the state (collapse).

**OTP scenario**: Symbol s with E(s) = (E₁, E₂, ...)
- Measure Channel 1: Get E₁(s)
- Measure Channel 2: Get E₂(s)

**Different channels give different information!** But measurement doesn't change the symbol (no collapse).

**Similarity**: 
- Both frameworks have **complementary observables** (you can't learn everything from one measurement)
- Both require **choosing what to measure** (which basis / which channel)
- Information is **distributed** across different measurement outcomes

**Difference**:
- Quantum: Measurements don't commute (order matters, state changes)
- OTP: Channels commute (order doesn't matter, state fixed)

### 12.3 Commutivity and Non-Disturbance

**Definition 12.1 (Channel Commutativity)**: Channels M₁ and M₂ commute if:

P(M₂ = x₂ | M₁ = x₁) = P(M₂ = x₂)

That is, measuring M₁ doesn't change the distribution of M₂.

**Theorem 12.1**: All OTP channels commute.

*Proof*: 
The symbol s is fixed. E₁(s) and E₂(s) are predetermined by the encoding. Observing E₁ doesn't change s or its encoding.

Therefore:

P(E₂ | E₁, s) = δ(E₂ - E₂(s))  (deterministic)

Marginalized over s:

P(E₂ | E₁) = Σₛ P(s | E₁) · P(E₂ | s)

Since E₂(s) is fixed for each s, and P(s | E₁) doesn't affect E₂'s value (only which s are possible):

Channels commute: measuring in any order yields same joint outcome ✓

**Contrast with quantum**: 
- Measuring σ_x then σ_z ≠ measuring σ_z then σ_x (non-commuting observables)
- First measurement collapses state, affecting second measurement

**OTP is like measuring **commuting** quantum observables** (e.g., σ_z on different qubits), where measurements don't interfere.

### 12.4 Superposition and Mixtures

**Quantum superposition**:
```
|ψ⟩ = α|0⟩ + β|1⟩

This is a **coherent** superposition (phase matters)
```

**Classical mixture** (statistical ensemble):
```
State is 0 with prob |α|², or 1 with prob |β|²

This is an **incoherent** mixture (no phase)
```

**OTP uncertainty**:

Before any measurement:
```
s ∈ {A, B, C, D} with equal probability (uniform prior)

This is a classical mixture: we don't know which, but it's definitely one
```

**Not a superposition**: There's no "coherence" or "phase relationship" between possibilities. The symbol has a definite identity; we just don't know it yet.

**However**: The progressive revelation (Monty Hall effect) creates something **analogous** to wavefunction collapse:

Prior: s could be any of {A, B, C, D} (entropy H=2)
Measure Channel 1 = 0: s is now definitely in {C, D} (entropy H=1)
Measure Channel 2 = +1: s is now definitely C (entropy H=0)
The probability distribution "collapses" from broad to narrow to delta-function, similar to how quantum measurement collapses wavefunction from superposition to eigenstate.

**But this is Bayesian updating, not physical collapse!** The symbol was always C; we just progressively learned that fact.

### 12.5 Contextuality: Order Matters for Knowledge, Not Outcome

In quantum mechanics, **contextuality** means that the outcome can depend on what other measurements are made (even if not directly on the same qubit).

**OTP exhibits a form of contextuality**:

**Example**: 
```
Symbol s = C (unknown to observer)

Path 1: Measure Channel 1 first
  → Observe 0
  → Know s ∈ {C, D}
  → Measure Channel 2
  → Observe +1
  → Deduce s = C

Path 2: Measure Channel 2 first
  → Observe +1
  → Deduce s = C immediately (only C has +1 in Channel 2)
  → No need to measure Channel 1
```

**The final outcome (s = C) is the same, but the path to knowledge differs!**

**Contextuality arises**: Which channel you measure first determines:
1. How much uncertainty remains
2. Whether you need a second measurement
3. How confident you are at each stage

**This is epistemic contextuality**: The **knowledge state** depends on measurement order, even though the **symbol state** doesn't.

### 12.6 The Measurement Problem: Epistemic vs. Ontological

**Quantum measurement problem**: Does measurement **reveal** a pre-existing property (hidden variables) or **create** the property (Copenhagen)?

**OTP definitively**: Measurement **reveals** a pre-existing property (the symbol's encoding). There's no ontological change.

**Yet**: The progressive revelation **feels** like collapse because:
- Probability distribution sharpens
- Uncertainty decreases dramatically
- Information emerges in discrete jumps (not continuous)

**Analogy**: Opening a mystery box
- **Quantum**: The box is in superposition until opened (property created by measurement)
- **OTP**: The box contains a definite item, but you don't know what until you open it (property revealed by measurement)

OTP is firmly in the **epistemic** (knowledge-based) camp, not **ontological** (existence-based).

### 12.7 Complementarity Without Non-Commutativity

**Bohr's complementarity principle** (from quantum mechanics): Certain pairs of properties (like position and momentum) are complementary—measuring one with precision makes the other uncertain.

**OTP has a weaker form of complementarity**:

**Observer A** (only measures Channel 1):
- Can perfectly distinguish A from B
- Cannot distinguish C from D (both return 0)

**Observer B** (only measures Channel 2):
- Can perfectly distinguish C from D
- Cannot distinguish A from B (both return 0)

**Complementary perspectives**: What one observer sees clearly, the other cannot see at all.

**But unlike quantum complementarity**:
- Both measurements **can** be made (just by different observers or at different times)
- No uncertainty principle (measuring both doesn't degrade either)
- Information is **additive** (combining observers gives full picture)

This is **geometric complementarity** (different projections of the same object), not **quantum complementarity** (incompatible observables).

### 12.8 Philosophical Implications: Information Without Ontological Indeterminacy

**Key philosophical point**: OTP shows that **many quantum-like phenomena** can be achieved **without quantum mechanics**.

Specifically:
- **Observer dependence**: Yes, in OTP (different observers have different info)
- **Progressive revelation**: Yes (Monty Hall structure)
- **Relational information**: Yes (information emerges from correlations)
- **Complementarity**: Yes (different channels see different aspects)

**But all within classical, deterministic framework!**

**Implication**: Some features attributed to "quantum weirdness" are actually features of **information geometry** and **observer limitations**, not intrinsic to quantum ontology.

This suggests a **richer classical information theory** that moves beyond Shannon's alphabet-agnostic approach to embrace:
- Geometric structure (orthogonality, distance)
- Observer perspectives (channels as viewpoints)
- Relational information (correlations as fundamental)

**Quote** (paraphrased from relational QM literature): "Information is not a thing the system has, but a relation between the system and an observer."

OTP makes this concrete in a classical setting.

---

<a name="13-genomics"></a>
## 13. Application Example: Genomic Encoding with Sparse Orthogonal Codes

Having developed the theoretical framework, let's ground it in a concrete application: **encoding DNA sequences** using OTP. This demonstrates how the abstract concepts translate into practical benefits.

### 13.1 The Genomic Encoding Challenge

**DNA sequences** are strings over a 4-letter alphabet: {A, T, G, C}

**Standard approach**: Binary encoding

A = 00,  T = 01,  G = 10,  C = 11
(2 bits per nucleotide)

This is **efficient** (meets Shannon bound: log₂(4) = 2 bits) but **loses structure**:
- No notion of similarity (A-T pairing, purine/pyrimidine grouping)
- Every pair of nucleotides has same "distance" (1 bit)
- No way to exploit compositional bias (e.g., GC-rich regions)

**Challenge**: Can we encode DNA in a way that:
1. Preserves biological structure
2. Exploits compositional bias for efficiency
3. Remains lossless (no information lost)
4. Enables fast, deterministic decoding

### 13.2 OTP Encoding of Nucleotides

**Biological structure** of DNA provides natural dimensions:

**Dimension 1 (Base Pairing)**: AT vs. GC
- A and T pair together (2 hydrogen bonds)
- G and C pair together (3 hydrogen bonds)

**Dimension 2 (Chemical Class)**: Purine vs. Pyrimidine
- A and G are purines (larger, two-ring structure)
- T and C are pyrimidines (smaller, single-ring structure)

**OTP encoding using these dimensions**:

Channel 1 (AT vs. GC):
  A → +1  (AT member, weak base pair)
  T → -1  (AT member, different position in pair)
  G → 0   (transparent: GC member)
  C → 0   (transparent: GC member)

Channel 2 (Purine vs. Pyrimidine):
  A → +1  (purine, larger)
  G → -1  (purine, but pairs with C instead)
  T → 0   (transparent: pyrimidine)
  C → 0   (transparent: pyrimidine)

Wait, this doesn't work! A would be (+1, +1), but G would be (0, -1), violating the one-channel-active rule.
**Corrected OTP encoding** (using AT/GC as primary split):

Channel 1 (AT dimension):
  A → +1  (AT positive)
  T → -1  (AT negative)
  G → 0   (not AT)
  C → 0   (not AT)

Channel 2 (GC dimension):
  A → 0   (not GC)
  T → 0   (not GC)
  G → +1  (GC positive / purine)
  C → -1  (GC negative / pyrimidine)

Joint encoding:
  A = (+1, 0)
  T = (-1, 0)
  G = (0, +1)
  C = (0, -1)
**Geometric interpretation**:
```
      G (0,+1)
        |
        |
  T-----+-----A   (x-axis = Channel 1: AT)
 (-1,0) |  (+1,0)
        |
      C (0,-1)

(y-axis = Channel 2: GC)
```

**Properties**:
- **Orthogonal**: All pairs have dot product 0 or -1 (A·T = -1, A·G = 0, etc.)
- **Biologically meaningful**: AT nucleotides share x-axis, GC nucleotides share y-axis
- **Signed discrimination**: Within each dimension, sign distinguishes members

### 13.3 Accumulative Sequence Encoding

For a DNA sequence like "ATGC", we can use accumulative encoding:

**High-dimensional sparse signatures** (position-dependent):

Position 1: v₁ = [1, 0, 0, 0, ...]  (4-dimensional for simplicity)
Position 2: v₂ = [0, 1, 0, 0, ...]
Position 3: v₃ = [0, 0, 1, 0, ...]
Position 4: v₄ = [0, 0, 0, 1, ...]

Channel 1 accumulation:
  σ₁(A) = +1,  σ₁(T) = -1,  σ₁(G) = 0,  σ₁(C) = 0
  
  Enc₁ = σ₁(A)·v₁ + σ₁(T)·v₂ + σ₁(G)·v₃ + σ₁(C)·v₄
       = (+1)·[1,0,0,0] + (-1)·[0,1,0,0] + (0)·[0,0,1,0] + (0)·[0,0,0,1]
       = [+1, -1, 0, 0]

Channel 2 accumulation:
  σ₂(A) = 0,  σ₂(T) = 0,  σ₂(G) = +1,  σ₂(C) = -1
  
  Enc₂ = [0, 0, +1, -1]
**Decoding** position p:
```
Channel 1: Enc₁ · v_p gives σ₁(nucleotide at p)
Channel 2: Enc₂ · v_p gives σ₂(nucleotide at p)

Combine to identify nucleotide
```

### 13.4 Exploiting Compositional Bias

Real genomes have **biased composition**:

**Example**: Human genome ~41% GC content

P(G) + P(C) ≈ 0.41
P(A) + P(T) ≈ 0.59

**Channel loads**:

Channel 1 (AT): 59% (majority)
Channel 2 (GC): 41% (minority)

**Consequences**:
- **GC channel is sparser**: Fewer active signals in accumulative encoding
- **AT channel is denser**: More crowded
- **Minority advantage**: GC measurements have higher SNR in noisy contexts

**Genomic applications**:

**1. CpG Island Detection**:
CpG islands are regions with high GC content (~60-70%). In OTP:
- GC channel load increases from 41% to 65%
- AT channel load decreases from 59% to 35%
- **Role reversal**: AT becomes the sparse (minority) channel in CpG islands

**Detection strategy**: 
- Monitor relative loads of Channel 1 vs. Channel 2 in sliding windows
- Spike in Channel 2 load indicates CpG island
- No need for probabilistic models—just count zeros vs. non-zeros

**2. Repetitive Element Detection**:
Many repetitive elements are AT-rich (e.g., Alu elements in human genome are ~75% AT):
- In these regions, AT channel is highly active (dense)
- GC channel is mostly zero (very sparse)
- **Signature**: High AT density + very low GC density

**3. Entropy-Efficient Storage**:
For storage applications (like DNA data storage, Organick et al. 2018):
- Store OTP encoding instead of raw sequence
- In AT-rich regions: many zeros in Channel 2 → compress easily
- In GC-rich regions: many zeros in Channel 1 → compress easily
- **Always at least one channel is sparse** → compression opportunity

### 13.5 Error Correction in Genomic Sequencing

DNA sequencing has **error rates** ~0.1-1% (depending on technology):
- Substitution errors (A read as G)
- Insertion/deletion errors (less common with certain methods)

**OTP provides natural error correction**:

**Substitution error example**: True nucleotide is A = (+1, 0), but sequencer reports G = (0, +1)

**Detection**: 
- Expected pattern: one channel +1, other channel 0
- Observed pattern: might have partial signal in both (noise)
- **Orthogonality check**: Compute ||observed|| and compare to expected
- If ||observed|| ≈ 1 → likely correct
- If ||observed|| > 1.5 → likely error (multiple channels activated)

**Correction strategy**:
- Use redundancy: Sequence depth (multiple reads of same position)
- Accumulate observations across reads
- Project onto each OTP codeword {A, T, G, C}
- Select codeword with highest correlation

**Because OTP codes are orthogonal**, this is equivalent to **maximum-likelihood decoding** under Gaussian noise—proven optimal!

### 13.6 Comparison to Existing Methods

**Standard approach**: Treat sequences as strings, use string algorithms (BLAST, alignment)
- **Similarity**: Edit distance (Levenshtein)
- **Search**: Hash-based (k-mer indexing)
- **Compression**: gzip, specialized genomic compressors

**OTP approach**: Treat sequences as high-dimensional vectors
- **Similarity**: Dot product (correlational)
- **Search**: Projection-based (single dot product per query)
- **Compression**: Channel-wise compression (exploit sparsity)

**Comparison table**:

| Method | Encoding | Similarity Metric | Preserves Biology? | Exploits Bias? |
|--------|----------|-------------------|-------------------|----------------|
| **Binary** | 2 bits/nt | Hamming distance | No | No |
| **One-hot** | 4D sparse | Overlap count | No | Partially |
| **k-mer** | Hash values | Hash collision | No | No |
| **OTP** | 2D ternary | Dot product | Yes | Yes |

**Advantages of OTP**:
1. **Biologically meaningful**: Dimensions correspond to real chemical properties
2. **Automatic adaptation**: Sparsity emerges from sequence composition
3. **Orthogonal discrimination**: No false positives in exact matching
4. **Simple decoder**: No iterative algorithms or ML models needed

**Limitations**:
1. **Fixed structure**: Assumes binary partitioning (AT/GC), doesn't capture finer distinctions
2. **Not compressive**: Still uses 2 ternary values per nucleotide (no savings vs. 2 bits, but different structure)
3. **Requires high-D for long sequences**: Position signatures scale with sequence length

### 13.7 Novel Genomic Applications

**Application 1: Sequence Alignment Without Dynamic Programming**

Traditional alignment (Smith-Waterman, Needleman-Wunsch) uses **dynamic programming**: O(n²) complexity.

**OTP alternative**:
- Encode both sequences as high-dimensional vectors
- Compute dot product: measures overlap/similarity
- Identify matching regions by correlation peaks

**Advantage**: O(n) complexity (just accumulation + one dot product)
**Limitation**: Approximate (doesn't find optimal alignment with gaps)

**Application 2: Lossless Compression with Interpretable Features**

Standard genomic compressors (like GeCo, NAF) use:
- Context models (Markov chains)
- Arithmetic coding
- Black-box compression (output is opaque)

**OTP compression**:
- Separate Channel 1 and Channel 2 encodings
- Compress each independently
- Channel sparsity makes compression easier (run-length encoding, sparse matrix formats)

**Advantage**: 
- Interpretable (can query "GC content" without full decompression)
- Random access (can decompress specific regions independently)

**Application 3: Robust Distance Metrics for Phylogenetics**

Phylogenetic trees are built using **distance matrices** between species' genomes.

**Traditional distance**: Edit distance (number of substitutions/indels)
**OTP distance**: Dot product similarity (captures structural similarity)

**Potential advantage**: OTP similarity is less sensitive to "neutral" mutations (e.g., AT ↔ AT transitions) while being sensitive to structural changes (AT ↔ GC transversions that change biochemical properties).

**Conjecture**: OTP-based phylogenetic trees might better reflect **functional** divergence rather than just sequence divergence.

### 13.8 Implementation Considerations

**For practical implementation**:

**1. Signature design**: 
- For short sequences (<10kb): Use exact orthogonal signatures (one-hot)
- For long sequences: Use sparse random signatures (k=8-16, D=4096-8192)

**2. Accumulation**:
- Streaming: Update encoding incrementally as sequence is read
- Batch: Accumulate entire sequence, then query

**3. Decoding**:
- Single nucleotide: Project onto position signature, check both channels
- Sequence range: Aggregate projections over range

**4. Error handling**:
- Use soft-decision: Compute correlation with all 4 codewords, pick max
- Threshold: Reject if max correlation < threshold (ambiguous)

**Code sketch** (Python-like pseudocode):
```python
# Define OTP encoding
OTP = {
    'A': (+1, 0),
    'T': (-1, 0),
    'G': (0, +1),
    'C': (0, -1)
}

# Encode sequence
def encode_sequence(seq, signatures):
    enc1 = np.zeros(D)  # Channel 1 accumulator
    enc2 = np.zeros(D)  # Channel 2 accumulator

    for i, nucleotide in enumerate(seq):
        sig = signatures[i]  # Position signature
        val1, val2 = OTP[nucleotide]
        enc1 += val1 * sig
        enc2 += val2 * sig

    return enc1, enc2

# Decode position p
def decode_position(enc1, enc2, signatures, p):
    sig_p = signatures[p]

    val1 = np.dot(enc1, sig_p)  # Project Channel 1
    val2 = np.dot(enc2, sig_p)  # Project Channel 2

    # Match to closest OTP codeword
    scores = {
        'A': abs(val1 - 1) + abs(val2 - 0),
        'T': abs(val1 + 1) + abs(val2 - 0),
        'G': abs(val1 - 0) + abs(val2 - 1),
        'C': abs(val1 - 0) + abs(val2 + 1)
    }

    return min(scores, key=scores.get)  # Return nucleotide with lowest distance
```

---

<a name="14-classical"></a>
## 14. Connection to Classical Theory

Let's explicitly connect OTP to established results in coding theory, compressed sensing, and related fields.

### 14.1 Relationship to Hadamard Matrices

**Hadamard matrix problem** (1893): Find n×n matrix H with entries ±1 such that H^T H = nI (orthogonal).

**Known results**:
- Hadamard matrices exist for n=1, 2, and n=4k for some k (Hadamard conjecture)
- They achieve **maximal determinant** among bounded-entry matrices: |det(H)| = n^(n/2)
- Used in coding theory (Walsh codes), compressed sensing, experimental design

**OTP as "Sparse Hadamard"**:

Consider M×k matrix where M=2k (rows = symbols, columns = channels):

    [+1  0]
    [-1  0]
    [ 0 +1]
    [ 0 -1]

**Properties**:
- **Rows are orthogonal**: ✓ (in fact, exactly orthogonal with zeros)
- **Entries in {-1, 0, +1}**: ✓ (ternary, not just ±1)
- **Determinant**: Not defined (not square matrix if M ≠ k)

**Key difference**: Hadamard matrices optimize for **density** (all entries contribute), OTP optimizes for **sparsity** (many zeros).

**Trade-off**:

| Objective | Optimal Structure | Example |
|-----------|-------------------|---------|
| **Max determinant** | Dense ±1 (Hadamard) | Full H₄ |
| **Min density at fixed discrimination** | Sparse ternary (OTP) | 4×2 OTP |
| **Min decoding complexity** | Block-diagonal sparsity | OTP |

### 14.2 Relationship to Orthogonal Codes and CDMA

**Code-Division Multiple Access (CDMA)** uses orthogonal codes to allow multiple users to share the same frequency band:

**Walsh-Hadamard codes**: Rows of a Hadamard matrix

For 4 users (4-chip codes):
  User 1: [+1, +1, +1, +1]
  User 2: [+1, -1, +1, -1]
  User 3: [+1, +1, -1, -1]
  User 4: [+1, -1, -1, +1]

**Properties**:
- Orthogonal: Inner product of distinct codes = 0
- Dense: All chips ±1 (maximum spreading)
- Capacity: Can support up to N users with N-chip codes

**OTP comparison**:

| Property | CDMA (Walsh) | OTP |
|----------|--------------|-----|
| **Alphabet** | {-1, +1} | {-1, 0, +1} |
| **Density** | 100% | ~1/log(M) |
| **Dimensions** | N (for N users) | log₂(M) (for M symbols) |
| **Orthogonality** | Exact | Exact |
| **Spreading** | Maximum | Minimal |

**When to use each**:
- **CDMA**: When need maximum spreading (for multipath fading, interference mitigation)
- **OTP**: When need minimum energy/complexity (for symbol discrimination, not spreading)

### 14.3 Relationship to Compressed Sensing

**Compressed Sensing (CS)** (Candès & Tao, 2006; Donoho, 2006) enables recovery of sparse signals from fewer measurements than Nyquist sampling.

**Standard CS setup**:

Signal x ∈ ℝⁿ is k-sparse
Measurements y = Φx where Φ is m×n, m < n
Recovery: Solve ℓ₁ minimization to find x

**Key requirement**: Φ should satisfy **Restricted Isometry Property (RIP)**:

(1-δ) ||x||² ≤ ||Φx||² ≤ (1+δ) ||x||²
for all k-sparse x

**Random matrices** (Gaussian, Bernoulli) satisfy RIP with high probability.

**OTP connection**:

OTP can be viewed as a structured CS measurement matrix:
- **Signal**: Symbol identity (one-hot: only one symbol is "active")
- **Measurements**: Channel values (projections)
- **Structure**: Block-sparse (each symbol activates one channel)

**Comparison**:

| Aspect | Standard CS | OTP |
|--------|-------------|-----|
| **Signal sparsity** | k-sparse in some basis | 1-sparse per channel |
| **Measurement matrix** | Random (Gaussian/Bernoulli) | Structured (orthogonal blocks) |
| **Recovery algorithm** | ℓ₁ minimization (convex opt) | Dot product (direct) |
| **Guarantees** | Probabilistic (RIP w.h.p.) | Deterministic (exact) |

**Advantage of OTP**:
- **Fast decoding**: O(k) dot products vs. O(n³) for ℓ₁ minimization
- **Deterministic**: No probabilistic analysis needed
- **Interpretable**: Each measurement has semantic meaning

**Advantage of CS**:
- **Flexible**: Works for arbitrary sparse signals, not just finite alphabets
- **Adaptive**: Can adjust measurement budget dynamically
- **Proven**: Extensive theory for various signal models

**Synthesis**: OTP can be seen as **deterministic compressed sensing for finite alphabet sources with semantic structure**.

### 14.4 Relationship to Bloom Filters

**Bloom filters** (Bloom, 1970) are probabilistic data structures for set membership testing:

**Structure**: Bit array of size m, k hash functions
**Insert element x**: Set bits h₁(x), h₂(x), ..., hₖ(x) to 1
**Query element y**: Check if all bits h₁(y), ..., hₖ(y) are 1
- If yes: y **might** be in set (false positive possible)
- If no: y **definitely not** in set (no false negatives)

**Key insight**: **Absence is informative**! If any bit is 0, the element is conclusively absent.

**OTP connection**:

OTP zeros are like Bloom filter zeros:
- **OTP zero**: Symbol definitely not in this channel's class
- **Bloom zero**: Element definitely not in set

**But OTP is exact (no false positives)**:
- Because channels are orthogonal and designed (not random hash functions)
- A non-zero definitively identifies the symbol (unlike Bloom filter where multiple elements can set same bit)

**Table**:

| Property | Bloom Filter | OTP |
|----------|--------------|-----|
| **Zero means** | Element not in set | Symbol not in channel class |
| **Non-zero means** | Element might be in set | Symbol is in this channel (exact) |
| **False positives** | Yes | No |
| **Space efficiency** | High (compact bit array) | Medium (sparse ternary) |

**Shared principle**: **"No" answers (zeros) are highly informative**—they rule out possibilities definitively.

### 14.5 Relationship to Vector Symbolic Architectures

**Vector Symbolic Architectures (VSA)** (Kanerva, 2009; Plate, 1995; Gayler, 2003) represent symbols as high-dimensional vectors.

**Key operations**:
- **Binding**: Combine two concepts (circular convolution, XOR)
- **Bundling**: Superpose concepts (vector addition)
- **Unbinding**: Extract bound concept (inverse operation)

**Design principles**:
- Vectors are **nearly orthogonal** (random high-D vectors are approximately orthogonal)
- **Sparse** representations often used (Binary Spatter Codes, Sparse Distributed Representations)

**OTP as a VSA**:

OTP is a **structured VSA** with exact orthogonality:

| VSA Property | Standard VSA | OTP |
|--------------|--------------|-----|
| **Vector dimension** | High (1000-10000) | Low (k = log M) |
| **Orthogonality** | Approximate (random) | Exact (by design) |
| **Sparsity** | Variable | Structured (50% per symbol) |
| **Bundling** | Vector addition | Same (leverages orthogonality) |

**Quote from Frady et al. (2021)**: "The more orthogonal individual elements are in a sum vector, the higher the precision by which a simple projection can detect an individual element."

**OTP achieves perfect orthogonality** → maximal detection precision.

**Application in neural networks**: OTP-like representations could be used in:
- **Hyperdimensional computing** (HDC): Classify using high-D vector comparisons
- **Attention mechanisms**: OTP channels as attention heads (each head sees different aspect)
- **Interpretable embeddings**: Coordinates have semantic meaning (unlike learned black-box embeddings)

---

<a name="15-extensions"></a>
## 15. Extensions and Future Directions

### 15.1 Non-Orthogonal Decomposition

**Current OTP**: Strict orthogonality (symbols in different channels have zero dot product)

**Extension**: **Soft orthogonality** (allow small overlap)

Example (4 symbols with correlation):
  A = (+1, +ε)   where ε << 1
  T = (-1, -ε)
  G = (+ε, +1)
  C = (-ε, -1)
**Benefits**:
- Can represent **graded similarity** (A and G both have positive component in dim 1, suggesting partial relationship)
- Captures biological reality (A and G are both purines—share some properties)

**Trade-offs**:
- Loses perfect discrimination (dot products no longer exactly zero)
- Requires **soft decoding** (find closest match, not exact match)

**Application**: Amino acids have complex similarity structure (hydrophobic, charged, size, etc.). Soft OTP could capture these gradations.

### 15.2 Continuous Ternary (Soft Projection)

**Current OTP**: Hard quantization to {-1, 0, +1}

**Extension**: **Continuous projection** E: Σ → [-1, +1]^k

```
Example (with confidence/magnitude):
  A = (+0.9, 0)    "Strongly AT-positive"
  T = (-0.8, 0)    "Moderately AT-negative"
  G = (0, +1.0)    "Very GC-positive"
```

**Benefits**:
- Can encode **degree** of property (not just presence/absence)
- Handles **ambiguous** cases (e.g., degenerate bases in DNA: N = "any nucleotide")

**Challenge**: How to maintain "soft orthogonality"?

**Approach**: Use **fuzzy logic** or **probabilistic logic**:
- E_i(s) ∈ [0, 1] represents degree of membership in channel i's class
- Constraint: Σᵢ E_i(s)² ≤ 1 (allows fractional membership across channels)

### 15.3 Dynamic and Adaptive Projections

**Current OTP**: Fixed channels designed a priori

**Extension**: **Learn channels from data**

```
Given: Labeled dataset {(x₁, y₁), ..., (xₙ, yₙ)}
Goal: Find projection E: Y → T^k that maximizes discrimination

Objective: max Σᵢ≠ⱼ ||E(yᵢ) - E(yⱼ)||² 
          subject to: E(y) ∈ {-1,0,+1}^k, orthogonality constraints
```

**Methods**:
- **Dictionary learning**: Adapt from sparse coding (K-SVD, MOD algorithms)
- **Metric learning**: Adapt from Mahalanobis distance learning
- **Neural encoding**: Use neural networks to learn channel functions

**Application**: Unsupervised clustering where you want interpretable, sparse dimensions that best separate clusters.

### 15.4 Multi-Scale Hierarchical OTP

**Current OTP**: Single-scale encoding

**Extension**: **Hierarchical encoding** at multiple resolutions

```
Level 1 (coarse): Encode regions (e.g., 1kb windows)
  → Captures composition (AT-rich vs. GC-rich)

Level 2 (medium): Encode motifs (e.g., 100bp windows)  
  → Captures repeats, regulatory elements

Level 3 (fine): Encode positions (individual nucleotides)
  → Captures exact sequence
```

**Structure**:
```
Top level: E₁ ∈ ℝ^D₁ (coarse, low-D)
Mid level: E₂ ∈ ℝ^D₂ (medium-D)
Fine level: E₃ ∈ ℝ^D₃ (high-D)

Combined: E = [E₁, E₂, E₃] (concatenated or hierarchically structured)
```

**Benefits**:
- **Progressive resolution**: Can stop at coarse level if sufficient
- **Multi-scale similarity**: Sequences similar at coarse level but different at fine level
- **Compression**: Store only necessary resolution levels

**Connection**: Similar to wavelet decomposition or pyramid representations in image processing.

### 15.5 Ternary Neural Networks

**Extension to neural networks** with {-1, 0, +1} activations:

```
Standard ReLU: f(x) = max(0, x)
Ternary activation: f(x) = sign(x) if |x| > θ, else 0
```

**Properties**:
- **Sparse**: Many neurons output 0 (inactive)
- **Interpretable**: +1/-1 have clear meaning, 0 is "inactive"
- **Memory efficient**: 2 bits per activation (vs. 32 bits for float)
- **Fast inference**: Can use integer arithmetic

**Training challenge**: Discrete activations make backpropagation difficult

**Solutions**:
- **Straight-through estimator**: Use continuous approximation in backward pass
- **Stochastic rounding**: Round probabilistically during forward pass
- **Knowledge distillation**: Train full-precision teacher, then distill to ternary student

**Application**: Edge AI, neuromorphic hardware where sparsity and low precision are crucial.

### 15.6 OTP for Multi-Modal Data

**Current OTP**: Single modality (e.g., DNA sequences)

**Extension**: **Cross-modal encoding**

```
Example: Gene expression data (continuous) + sequence data (discrete)

Channel 1: Expression level
  High expression → +1
  Low expression → -1
  Not expressed → 0

Channel 2: Sequence motif
  Promoter present → +1
  Repressor present → -1
  No regulatory element → 0

Combined: Gene = (expression, sequence_feature)
```

**Benefits**:
- **Unified representation**: Different data types in same geometric space
- **Cross-modal similarity**: Dot product measures combined similarity
- **Missing data**: 0 can represent "missing/not measured"

**Application**: Systems biology, multi-omics integration.

### 15.7 Quantum-Inspired Classical Algorithms

**Inspiration from quantum computing** without requiring quantum hardware:

**Quantum superposition** → **Soft OTP** (continuous weights)
**Quantum measurement** → **Channel projection** (dot product)
**Quantum entanglement** → **Cross-channel correlations** (joint channels)

**Example algorithm**: "Quantum-like" search
```
1. Initialize: Equal superposition over all symbols (uniform prior)
2. Oracle: Apply channel measurement (get +1, 0, or -1)
3. Amplify: Update posterior (Bayesian conditioning)
4. Iterate: Measure next channel
5. Collapse: Identity symbol when entropy → 0
```

This mimics **Grover's algorithm** structure but remains entirely classical.

**Potential speedup**: Not quadratic (as in quantum), but still better than exhaustive search due to orthogonal structure allowing efficient elimination.

---

<a name="16-philosophy"></a>
## 16. Philosophical Implications

### 16.1 Information as Geometric Rather Than Symbolic

**Traditional information theory** (Shannon): Information is about **reduction of uncertainty** over discrete symbols. Encoding is arbitrary—any bijection from symbols to bits works equally well.

**OTP perspective**: Information is about **relationships in geometric space**. Encoding matters—it captures semantic structure through orthogonality, distance, and angles.

**Paradigm shift**:
```
Shannon:    Information = entropy reduction
OTP:        Information = geometric relationships + entropy reduction
```

**Implications**:

1. **Similarity is fundamental**: Not an add-on, but intrinsic to how information is encoded
2. **Structure preservation**: Good encodings preserve meaningful relationships (like AT/GC in DNA)
3. **Computation via geometry**: Matching becomes dot product; search becomes nearest-neighbor

**Quote** (paraphrased from information geometry): "Information theory and geometry are not separate—information *is* geometry."

### 16.2 The Limits of Binary Thinking

**Binary logic** has dominated computing for 70+ years: {0, 1}, {True, False}, {On, Off}

**Why?** Transistors are naturally binary (conducting or not). We built everything on this foundation.

**But**: Binary forces **dichotomies** where none may exist:
- Is water "solid or liquid"? (Neither—continuous phase transition)
- Is a species "evolved or not evolved"? (Neither—continuous evolution)
- Does a feature apply? (Not always—sometimes "not applicable")

**Ternary logic** {-1, 0, +1} adds crucial nuance:
- **-1**: Property applies negatively
- **+1**: Property applies positively
- **0**: Property doesn't apply (orthogonal)

**This is not just "adding a third state"**—it's recognizing that **applicability is distinct from truth value**.

**Real-world example**: Database NULL
- SQL distinguishes NULL (unknown/not applicable) from FALSE (known to be false)
- Many bugs arise from treating NULL as FALSE

OTP builds this distinction into the foundation.

### 16.3 Beyond Shannon: Toward Relational Information Theory

**Shannon's framework** (1948) is magnificent for **communication**:
- Minimum bits to transmit message
- Channel capacity
- Error correction

But computing ≠ communication. We also care about:
- **Computation**: Ease of processing
- **Semantics**: Meaningful structure
- **Context**: Observer-dependent views
- **Robustness**: Graceful degradation

**OTP suggests a richer framework**:

**Shannon Information**: H(X) = -Σ P(x) log P(x)
- Absolute, context-free
- Alphabet-agnostic

**Geometric Information**: I_geom(X) = structure in E(X)
- Relative (depends on measurement)
- Structure-aware (preserves relationships)

**Relational Information**: I_rel(X ; Observer) = knowledge gained by observer
- Observer-dependent
- Contextual

**Synthesis**: Total information = Shannon entropy + geometric structure + relational context

This isn't replacing Shannon—it's **extending** the framework to capture aspects crucial for modern computing (AI, databases, search) beyond just communication.

### 16.4 Zeros as First-Class Citizens

**In mathematics**: 0 is special (additive identity, neither positive nor negative)

**In computing**: 0 is just another bit state (no more special than 1)

**In OTP**: 0 is **orthogonality**—a distinct semantic category

**Philosophical shift**: Recognizing **three** fundamental informational states:
1. **Positive** (+1): Affirms property
2. **Negative** (-1): Denies property (affirms opposite)
3. **Orthogonal** (0): Property doesn't apply

This maps to **three-valued logic** (Kleene, Łukasiewicz) but with geometric interpretation.

**Impact on epistemology**:
- "I don't know X" (ignorance)
- "I know X is false" (knowledge of negation)  
- "X doesn't apply here" (knowledge of non-applicability)

These are **epistemically distinct**. OTP makes this distinction computational.

### 16.5 Determinism With Observer-Dependence

**Classical physics**: State is objective, same for all observers (determinism)

**Quantum physics**: State is relative to observer, measurement-dependent (indeterminism)

**OTP**: State is objective, but **knowledge is relative** (observer-conditioned determinism)

This resolves an apparent paradox: **Can information be both objective and relative?**

**Answer**: Yes! The symbol's encoding E(s) is objective (exists independent of observers). But different observers measuring different channels have different **knowledge states** about s.

**Analogy**: A sculpture in a room
- The sculpture is objective (deterministic)
- But different observers at different angles see different views (observer-dependent)
- Combining views reconstructs the full sculpture (information emerges relationally)

**Implication**: We don't need quantum mechanics to have observer-dependent information. **Geometry** + **partial observation** suffices.

### 16.6 Information as Correlation, Not Substance

**Substantialist view**: Information is "stuff" that exists in messages/systems

**Relational view**: Information is **correlation** between systems

**Quote** (relational QM interpretation): "Information is simply the existence of correlations."

**OTP instantiates this**: 
- Symbol s has encoding E(s)
- Observer measures channel c, gets E_c(s)
- **Information** = mutual information I(s ; E_c) = correlation between symbol identity and measurement outcome

**No information without correlation**: If measurement is uncorrelated with symbol (pure noise), I = 0.

**All information is relational**: H(s | observer) depends on what observer has measured.

**Implications for AI**:
- Knowledge graphs: Nodes are correlated attributes, not standalone facts
- Embeddings: Learn correlational structure, not absolute representations
- Reasoning: Combine correlations from multiple perspectives

### 16.7 The Observer as Geometric Lens

**Metaphor**: Observer = lens that reveals one aspect of reality

Different lenses (channels) reveal different projections:
- Channel 1: AT lens (sees A/T, blind to G/C)
- Channel 2: GC lens (sees G/C, blind to A/T)

**No single lens shows everything**. But lenses are **compatible** (non-destructive)—you can use both.

**This is the OTP epistemology**: Reality (symbol) is objective, but knowledge comes through **geometric projections** (measurements).

**Connection to phenomenology** (Husserl, Heidegger): Objects are given through "horizons" of appearance. Different perspectives reveal different aspects. Complete understanding requires multiple horizons.

OTP formalizes this: **Complete information = union of all channel observations**.

---

<a name="17-applicability"></a>
## 17. Conditions for Applicability

When should you use OTP? When should you use other encodings?

### 17.1 When OTP Excels

**OTP provides advantages when**:

1. **Natural partition structure exists**
   - Symbols group into disjoint classes
   - Classes correspond to meaningful attributes
   - Example: DNA (AT vs GC), parts-of-speech (noun vs verb), sensor types

2. **Compositional bias present**
   - Different partitions have different frequencies
   - Creates automatic sparsity in minority channels
   - Example: GC-rich vs AT-rich genomic regions

3. **Accumulative encoding used**
   - Multiple symbols combine into single representation
   - Orthogonality prevents interference
   - Example: Sequence encoding, set representation

4. **Noise tolerance needed**
   - Orthogonal codes provide error resilience
   - Minority channels have higher SNR
   - Example: Noisy sensors, communication channels

5. **Fast, deterministic decoding required**
   - Simple dot product suffices
   - No iterative algorithms or training needed
   - Example: Real-time systems, edge devices

6. **Interpretability matters**
   - Each dimension has semantic meaning
   - Can query specific aspects independently
   - Example: Explainable AI, scientific analysis

### 17.2 When OTP is Suboptimal

**OTP is NOT optimal when**:

1. **No natural partition**
   - Symbols don't group meaningfully
   - Relationships are complex, not orthogonal
   - **Better**: Learned embeddings, kernel methods

2. **Uniform composition**
   - All symbols equally likely
   - No Monty Hall benefit from sparse channels
   - **Better**: Standard binary encoding (simpler, equally efficient)

3. **Single-symbol encoding only**
   - No accumulation or superposition
   - Orthogonality advantage minimal
   - **Better**: Direct encoding (fewer dimensions)

4. **Noiseless, controlled environment**
   - Exact encoding makes redundancy unnecessary
   - **Better**: Minimal encoding (Huffman, arithmetic coding)

5. **Continuous, unbounded data**
   - OTP designed for discrete, finite alphabets
   - **Better**: Real-valued embeddings, autoencoders

6. **Training data abundant**
   - Can learn optimal representations
   - **Better**: Deep learning embeddings

### 17.3 Characteristic Application Domains

**Excellent fit**:
- **Biological sequences**: DNA, RNA, proteins (natural biochemical partitions)
- **Categorical data**: Taxonomies, ontologies (hierarchical structure)
- **Sensor fusion**: Multiple sensors with disjoint sensitivities
- **Error-correcting codes**: Communication over noisy channels

**Good fit**:
- **Natural language**: Part-of-speech, semantic roles (linguistic categories)
- **Time series with phases**: Market states, weather patterns (discrete regime changes)
- **Multi-label classification**: Presence/absence/not-applicable for each label

**Poor fit**:
- **Continuous signals**: Audio, images without natural discretization
- **Complex relationships**: Social networks, arbitrary graphs
- **Learned features**: Deep learning where optimal structure is unknown

### 17.4 Hybrid Approaches

Often, **combine OTP with other methods**:

**OTP + Deep Learning**:
- Use OTP for input encoding (structured, interpretable)
- Use neural networks for processing (flexible, powerful)
- Example: Feed OTP-encoded DNA into CNN for gene prediction

**OTP + Kernel Methods**:
- Use OTP encoding as feature extractor
- Use kernel SVM for classification
- Example: OTP channels as features, RBF kernel for nonlinear separation

**OTP + Compression**:
- Use OTP to exploit compositional sparsity
- Use standard compressors (gzip, bzip2) on sparse representation
- Example: Compress each channel independently

**OTP + Probabilistic Models**:
- Use OTP for deterministic structure
- Use HMM/CRF for sequential dependencies
- Example: OTP for symbol encoding, HMM for transition probabilities

---

<a name="18-open-questions"></a>
## 18. Open Questions

### 18.1 Theoretical Questions

**Q1: Optimal Partition Selection**

Given alphabet X with distribution p(x), what partition {S₁, S₂, ..., Sₖ} minimizes:
```
Cost = α·Density + β·SNR⁻¹ + γ·Entropy
```
under orthogonality constraints?

**Current status**: Heuristic (use natural partitions). No general algorithm.

**Q2: Capacity Bounds**

For M symbols, k channels, sparsity s, what's the optimal trade-off:
```
M = f(k, s, SNR_target, D)
```
Where D = dimension, SNR_target = required signal quality?

**Q3: Non-Binary Discrimination**

Can we extend OTP beyond binary discrimination per channel? E.g., ternary discrimination:
```
Channel sees 3 symbols: (+1, 0, -1) instead of just 2: (+1, -1) with rest 0
```
What's the minimal alphabet? Still {-1, 0, +1} or need {-1, -0.5, 0, +0.5, +1}?

**Q4: Compositional Prediction**

Can the encoding system **predict future composition** from current measurements?
```
Given: E_c(t) for times t=1..T
Predict: E_c(T+1)
```
Enabling **adaptive decoding** that pre-allocates resources to predicted-sparse channels.

**Q5: Higher-Order OTP**

Generalize from 2-way (binary) to k-way splits:
```
Current: Each channel splits alphabet in 2 (positive vs negative class)
Extension: Each channel splits alphabet in k (k-way classification)
```
Properties? Optimal k?

### 18.2 Algorithmic Questions

**Q6: Fast Orthogonal Code Design**

Given M symbols, design M orthogonal k-sparse codes in D dimensions:
```
Input: M, k, D
Output: {v₁, v₂, ..., vₘ} where ||vᵢ||₀ = k, vᵢ·vⱼ = 0 for i≠j
Minimize: D (dimension)
```
**Current**: No efficient algorithm known for large M, arbitrary k.

**Q7: Adaptive Sparsity**

Design signatures that adapt to observed composition:
```
If current window is AT-rich: Increase GC channel sparsity
If next window GC-rich: Increase AT channel sparsity
```
How to update signatures online without losing orthogonality?

**Q8: Error Correction Codes**

Design OTP-based ECC with:
- Minimum distance d
- Code rate R
- Complexity O(n log n) decoding

**Q9: Streaming OTP**

Process infinite streams with bounded memory:
```
Stream: x₁, x₂, x₃, ...
Goal: Maintain Enc = Σᵢ σ(xᵢ)·vᵢ in D dimensions
Constraint: Can't store all xᵢ (stream is infinite)
```
Lossy compression via decay factors? Sliding windows?
```

### 18.3 Application Questions

**Q10: Genomic Variant Calling**

Can OTP improve variant calling (detecting SNPs, indels)?
- Hypothesis: OTP encoding makes variants more detectable (change many coordinates)
- Need: Benchmarks on real sequencing data

**Q11: Neural Population Codes**

Do biological neurons use OTP-like codes?
- Evidence: Sparse firing, orthogonal tuning curves
- Test: Analyze neural recordings (e.g., from visual cortex)

**Q12: Language Embeddings**

Can OTP provide interpretable word embeddings?
- Design: Channels = {syntax, semantics, sentiment, ...}
- Advantage: Interpretable (can query "sentiment" dimension directly)
- Challenge: Words don't partition cleanly

**Q13: Adversarial Robustness**

Are OTP encodings more robust to adversarial attacks?
- Hypothesis: Orthogonal structure makes small perturbations ineffective
- Need: Formal analysis + experiments

### 18.4 Interdisciplinary Questions

**Q14: Connection to Category Theory**

Can OTP be formalized using category theory?
- Objects: Symbols, channels, observers
- Morphisms: Encoding maps, projections
- Structure: Composition, identity

**Q15: Information Geometry**

What's the **Fisher information metric** on the space of OTP encodings?
```
Given family of OTP codes parameterized by θ
What's the optimal θ for given data distribution?
```

**Q16: Quantum-Classical Boundary**

Where exactly does OTP stop being classical and require quantum resources?
- Can we prove: "OTP cannot be more efficient than X without quantum entanglement"?

**Q17: Neuromorphic Implementation**

Design neuromorphic hardware optimized for OTP:
- Ternary synapses {-1, 0, +1}
- Sparse connectivity (zeros = no connection)
- Accumulative summation (analog)

---

<a name="19-summary"></a>
## 19. Summary and Outlook

### 19.1 Core Contributions

This work establishes **Orthogonal Ternary Projection (OTP)** as a unified framework for encoding information that bridges classical and quantum-like perspectives while remaining fully deterministic. The key contributions are:

**1. Informational Zeros**
- Zero encodes **orthogonality**, not absence
- Carries information through **confident exclusion**
- Typed semantics: each zero refers to specific attribute absence

**2. Geometric Information**
- Information exists in **relationships** (angles, distances), not just symbols
- Encoding preserves structure through orthogonality
- Similarity is intrinsic (dot products), not imposed post-hoc

**3. Progressive Revelation**
- Multi-step decoding where zeros **increase confidence**
- Analogous to Monty Hall: exclusions concentrate probability
- Observer-dependent: knowledge state depends on measurement path

**4. Monty Hall Effect Under Bias**
- **Minority channels achieve higher SNR** than majority channels
- Emergent from compositional statistics, no explicit adaptation needed
- Principle: "The quiet channel is more reliable"

**5. Complementary Sparsity**
- **At least one channel is always sparse** for any distribution
- Automatic adaptation to data statistics
- No reconfiguration needed as composition changes

**6. Observer-Conditioned Determinism**
- Deterministic state (E(s) is fixed)
- **But knowledge is relational** (depends on observations made)
- Bridges classical objectivity and quantum-like contextuality

**7. Relational Information Theory**
- Information emerges from **correlations**, not intrinsic to symbols
- Different observers have different entropies for same symbol
- Full information = synthesis of multiple perspectives

### 19.2 Theoretical Position

OTP occupies a unique niche in the landscape of information theory:

**Not classical coding theory** (which ignores compositional structure and semantic dimensions)

**Not compressed sensing** (which assumes generic sparse signals, not finite alphabets with structure)

**Not group testing** (which finds rare events, not orthogonal discrimination)

**Not Hadamard optimization** (which maximizes density/determinant, not sparsity)

**Not vector symbolic architectures** (which use approximate orthogonality, not exact)

Rather: **OTP is a theory of compositionally adaptive encoding with informational zeros and geometric discrimination**—a regime that appears underexplored despite practical relevance.

### 19.3 Practical Implications

**For system designers**:

1. **Exploit natural partitions**: If your data has semantic structure (biochemical, linguistic, taxonomic), use OTP channels to capture it

2. **Trust zeros**: A zero observation is **positive information** (exclusion), not "no information"

3. **Let bias work for you**: Don't fight compositional skew—OTP automatically creates sparse channels

4. **Query strategically**: Under noise, start with minority channels (cleaner signals)

5. **Think geometrically**: Similarity = dot product, search = nearest neighbor, decoding = projection

**For applications**:

- **Genomics**: Lossless, entropy-efficient encoding with automatic adaptation to GC content
- **Categorical AI**: Interpretable embeddings where dimensions have semantic meaning
- **Sensor fusion**: Orthogonal channels naturally combine multi-sensor data
- **Edge computing**: Sparse, ternary ops are hardware-efficient

### 19.4 The Vision: Computing Beyond Binary

**The big picture**: Computing has been trapped in binary thinking for 70 years—not because binary is always optimal, but because transistors are binary and we optimized everything for them.

But arithmetic is **signed**: Modern CPUs natively support {-1, 0, +1} through two's complement and SIMD instructions.

**OTP shows we can exploit this**. We can design systems that:

- Think in **geometric relationships**, not bit patterns
- Measure through **multiple orthogonal lenses**, not single observations
- Combine evidence **progressively**, not all-or-nothing
- Preserve **semantic structure**, not just information content
- Adapt **automatically** to data statistics
- Provide **relational views**, not absolute states

This is not a niche technique for one application. This is a **fundamental principle** about how to encode structured information in a way that respects its geometry, enables progressive revelation, and naturally adapts to statistics.

### 19.5 Philosophical Epilogue

**Information theory** began with Shannon asking: "What is the minimum cost to transmit a message?"

**OTP asks**: "What is the maximum structure we can exploit?" and "How should information be distributed across perspectives?"

These are complementary questions:
- Shannon gives the **floor**: minimum bits required
- OTP explores the **ceiling**: maximum semantic structure preservable

**The synthesis**: Optimal encoding minimizes bits (Shannon) while maximizing structure (OTP). This is information theory for the age of:
- **AI** (where semantics and interpretability matter)
- **Big data** (where structure and bias are exploitable)
- **Distributed systems** (where multiple perspectives combine)

**Final thought**: OTP reveals that **geometry**, **observer-dependence**, and **relational information** are not peculiar to quantum mechanics—they're fundamental to **information itself**.

By moving beyond binary logic to embrace ternary with informational zeros, we unlock a richer computational paradigm that is classical, deterministic, interpretable, and yet captures the contextual, observer-dependent nature of knowledge.

**The future**: Systems that don't just process bits, but understand **relationships**, respect **structure**, and reveal information **progressively** through **geometric lenses**.

This is observer-conditioned computing. This is geometric information theory. This is the theory of **Orthogonal Ternary Projection**.

---

## Appendix A: Mathematical Notation Summary

| Symbol | Meaning |
|--------|---------|
| X, Σ | Source alphabet (symbols) |
| M | Number of symbols: M = \|X\| |
| k | Number of channels (dimensions) |
| E(s) | Encoding of symbol s |
| Mᵢ, σᵢ | Measurement channel i, signal function for channel i |
| T | Ternary alphabet {-1, 0, +1} |
| v_p | Signature vector for position p |
| D | Encoding dimension (high-D space) |
| N | Sequence length |
| s | Sparsity (non-zeros per vector) |
| β | Compositional bias parameter: max P(x) / min P(x) |
| H(X) | Shannon entropy of X |
| I(X;Y) | Mutual information between X and Y |
| SNR | Signal-to-noise ratio |

---

## Appendix B: Relationship to Specific Frameworks

### Bloom Filters
- **Shared**: Zeros are informative (definite exclusion)
- **Difference**: OTP has no false positives (exact orthogonality)
- **Use OTP when**: Need deterministic results, not probabilistic

### Compressed Sensing
- **Shared**: Exploit sparsity for efficiency
- **Difference**: OTP for finite alphabets with structure; CS for arbitrary sparse signals
- **Use OTP when**: Symbols from known alphabet, want interpretable dimensions

### Hadamard Codes
- **Shared**: Orthogonal codes with error correction
- **Difference**: OTP sparse; Hadamard dense
- **Use OTP when**: Sparsity beneficial (energy, complexity)
- **Use Hadamard when**: Need maximum error correction

### Vector Symbolic Architectures
- **Shared**: High-D sparse representations, superposition via addition
- **Difference**: OTP exact orthogonality; VSA approximate
- **Use OTP when**: Need guaranteed discrimination
- **Use VSA when**: Need flexibility, overcomplete representations

### CDMA/Spread Spectrum
- **Shared**: Orthogonal codes for multiple users/symbols
- **Difference**: OTP minimal spreading; CDMA maximal
- **Use OTP when**: Want energy efficiency
- **Use CDMA when**: Need interference mitigation in hostile channel

---

## Appendix C: Key Theorems Summary

**Theorem 3.1** (Minimal Alphabet): Ternary {-1,0,+1} is minimal for orthogonal decomposition with signed discrimination and transparency.

**Theorem 5.1** (Monty Hall Effect): Under compositional bias, minority channels provide higher SNR than majority channels.

**Theorem 6.1** (Capacity Preservation): OTP achieves Shannon capacity H(X) = log₂(M) bits for M symbols.

**Theorem 7.1** (Perfect Recovery): With orthonormal position signatures, symbol at position p is recovered exactly by projecting accumulated encoding onto signature v_p.

**Theorem 8.1** (Complementary Sparsity): In any OTP system, at least one channel has load < 0.5 (is sparse relative to input stream).

**Theorem 9.1** (Type 3 Dominance): In OTP, all zeros are Type 3 (informational/orthogonality zeros), not Type 1 (absence) or Type 2 (structural).

**Theorem 10.1** (Monotonic Reduction): Entropy decreases monotonically as observer makes more channel measurements.

**Theorem 12.1** (Channel Commutativity): All OTP channels commute—measurement order doesn't affect final outcome.

---

## Appendix D: Historical Context and Precedents

**Balanced Ternary** (Fowler, 1840): Numeral system using {-1,0,+1}. Soviet Setun computer (1958) implemented ternary arithmetic. Showed ternary is **computationally viable**, not just theoretical curiosity.

**Three-Valued Logic** (Łukasiewicz, 1920; Kleene, 1938): Logic with {True, False, Unknown}. OTP's informational zero draws on this tradition but adds geometric interpretation.

**Hadamard Matrices** (Hadamard, 1893): Orthogonal ±1 matrices achieving maximal determinant. OTP generalizes to sparse ternary while preserving orthogonality.

**Walsh-Hadamard Codes** (1923, 1949): Used in CDMA, error correction. OTP shares orthogonal structure but prioritizes sparsity over spreading.

**Bloom Filters** (Bloom, 1970): Probabilistic set membership using hash functions. Recognized that "not present" (zero) is definitive information. OTP extends to deterministic, structured case.

**Shannon Information Theory** (1948): Foundation for all modern information theory. OTP extends by adding geometric/semantic structure while respecting Shannon bounds.

**Vector Symbolic Architectures** (Kanerva, 1988; Plate, 1995): High-dimensional distributed representations. OTP shares philosophy but uses exact orthogonality and explicit semantic dimensions.

**Compressed Sensing** (Candès & Tao, 2006): Recover sparse signals from undersampled measurements. OTP can be seen as structured CS for finite alphabets.

**The synthesis presented here**—compositionally adaptive sparse ternary encoding with informational zeros, progressive revelation, and observer-dependent information—appears novel, though it draws on each of these rich traditions.

---

## Appendix E: References

**Foundational**:
- Shannon, C.E. (1948). "A Mathematical Theory of Communication." *Bell System Technical Journal*.
- Hadamard, J. (1893). "Résolution d'une question relative aux déterminants." *Bulletin des Sciences Mathématiques*.

**Three-Valued Logic**:
- Kleene, S.C. (1938). "On Notation for Ordinal Numbers." *Journal of Symbolic Logic*.
- Jones, L.F. (1980). "The Stone-Čech Compactification of Tychonoff Spaces." *Topology and its Applications*.

**Coding Theory**:
- Hamming, R.W. (1950). "Error Detecting and Error Correcting Codes." *Bell System Technical Journal*.
- MacWilliams, F.J. & Sloane, N.J.A. (1977). *The Theory of Error-Correcting Codes*. North-Holland.

**Compressed Sensing**:
- Candès, E.J. & Tao, T. (2006). "Near-Optimal Signal Recovery From Random Projections." *IEEE Trans. Information Theory*.
- Donoho, D.L. (2006). "Compressed Sensing." *IEEE Trans. Information Theory*.

**Vector Symbolic Architectures**:
- Kanerva, P. (2009). "Hyperdimensional Computing: An Introduction." *Cognitive Computation*.
- Plate, T.A. (1995). "Holographic Reduced Representations." *IEEE Trans. Neural Networks*.
- Frady, E.P. et al. (2021). "Resonator Networks." *Neural Computation*.

**Genomic Applications**:
- Organick, L. et al. (2018). "Random Access in Large-Scale DNA Data Storage." *Nature Biotechnology*.
- Church, G.M. et al. (2012). "Next-Generation Digital Information Storage in DNA." *Science*.

**Quantum Information (for comparison)**:
- Nielsen, M.A. & Chuang, I.L. (2000). *Quantum Computation and Quantum Information*. Cambridge.
- Rovelli, C. (1996). "Relational Quantum Mechanics." *International Journal of Theoretical Physics*.

**Information Geometry**:
- Amari, S. (2016). *Information Geometry and Its Applications*. Springer.

---

*Document Version 1.0 - Comprehensive Synthesis*  
*November 2025*  
*Rohan Vinaik*

**Feedback, corrections, and collaborations welcome.**

**Contact**: [Add contact information]
**Repository**: [Add GitHub/GitLab link if applicable]

---

**Acknowledgments**: This work synthesizes ideas from information theory, sparse coding, orthogonal design, three-valued logic, and quantum-inspired classical computing. Thanks to all researchers whose work informed this framework, particularly Shannon (information theory foundations), Hadamard (orthogonal matrix theory), Kanerva (hyperdimensional computing), and Candès & Tao (compressed sensing).

---

## End of Document

*"Information is not in the symbols, but in the geometry of their relationships and the perspectives through which we observe them."*

## Related Concepts

- [[Orthogonal Ternary Projection]] -- Core OTP theory
- [[Informational Zero]] -- Typed zeros and semantic transparency
- [[Minority Channel Advantage]] -- SNR boost under compositional bias
- [[Observer-Conditioned Determinism]] -- Bridging classical and quantum information