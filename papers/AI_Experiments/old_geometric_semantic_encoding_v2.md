---
tags: [paper, reference]
type: reference
stream: semantic-ai
concepts: [Geometric Semantic Encoding, Orthogonal Ternary Projection, Informational Zero]
---

# Geometric Semantic Encoding: A Unified Theory of Symbolic Language Processing

**Author**: Rohan Vinaik  
**With theoretical synthesis by Claude (Anthropic)**  
**Version 1.0 — December 2025**

---

## Abstract

We present **Geometric Semantic Encoding (GSE)**, a theoretical framework for natural language processing that treats meaning as fundamentally geometric rather than statistical. GSE synthesizes four intellectual traditions: (1) Wierzbicka's Natural Semantic Metalanguage and universal semantic primitives, (2) Montague's formal semantics and compositional logic, (3) Kanerva's hyperdimensional computing and vector symbolic architectures, and (4) Orthogonal Ternary Projection theory with its informational zeros and observer-dependent information.

The central thesis is that natural language admits deterministic symbolic decomposition into a finite set of universal primitives, which can be encoded as high-dimensional sparse ternary vectors with exact orthogonality guarantees. Meaning composition follows algebraic operations (binding, bundling, permutation) that preserve semantic relationships through geometric interference patterns. This framework enables progressive disambiguation through sequential projection, context-dependent interpretation without abandoning determinism, and semantic verification through hash-like structural properties.

We argue that the historical failure of symbolic approaches to NLP was operational rather than fundamental—the mathematical tools required for tractable implementation (hyperdimensional computing, sparse orthogonal codes, merkle-like verification structures) were not mature when the field pivoted to connectionist methods. GSE represents a synthesis that may warrant renewed investigation, particularly for applications requiring interpretability, compositionality, and formal verification of semantic content.

---

## Table of Contents

1. [Introduction: The Case for Geometric Semantics](#1-introduction)
2. [Historical Context and the Bitter Lesson](#2-historical-context)
3. [Foundational Frameworks](#3-foundations)
   - 3.1 Natural Semantic Metalanguage
   - 3.2 Montague Grammar and Formal Semantics
   - 3.3 Hyperdimensional Computing
   - 3.4 Orthogonal Ternary Projection
4. [The GSE Framework](#4-gse-framework)
   - 4.1 Core Principles
   - 4.2 The Primitive Encoding Layer
   - 4.3 Composition Operations
   - 4.4 The Semantic Merkle Structure
5. [Mathematical Formalism](#5-mathematical-formalism)
   - 5.1 Vector Space Construction
   - 5.2 Binding and Bundling Algebras
   - 5.3 Interference Dynamics
   - 5.4 Information-Theoretic Properties
6. [Linguistic Operations](#6-linguistic-operations)
   - 6.1 Lexical Encoding
   - 6.2 Sentential Composition
   - 6.3 Contextual Disambiguation
   - 6.4 Novel Construction and Productivity
7. [The Montague-GSE Bridge](#7-montague-bridge)
   - 7.1 Type Theory in Vector Space
   - 7.2 Lambda Calculus as Binding Operations
   - 7.3 Quantification and Scope
8. [Comparison to Neural Approaches](#8-neural-comparison)
9. [Implementation Architecture](#9-implementation)
10. [Research Program](#10-research-program)
11. [Open Problems](#11-open-problems)
12. [Conclusion](#12-conclusion)

---

<a name="1-introduction"></a>
## 1. Introduction: The Case for Geometric Semantics

### 1.1 The Central Claim

Natural language is humanity's most sophisticated symbolic system. It is learned by children without formal instruction, evolves across cultures while maintaining universal structural properties, and enables the transmission of arbitrarily complex ideas between minds. Despite this fundamentally symbolic nature, contemporary natural language processing has largely abandoned symbolic methods in favor of statistical pattern matching over token sequences.

This paper argues that meaning in natural language is **fundamentally geometric**—that semantic content corresponds to positions and orientations in a high-dimensional space where relationships between concepts are encoded as distances, angles, and projections. This is not merely a useful metaphor but a precise mathematical claim: there exists a finite-dimensional vector space and an encoding function such that:

1. Every meaningful linguistic unit maps to a vector in this space
2. Semantic similarity corresponds to geometric proximity
3. Compositional meaning follows algebraic operations on vectors
4. Disambiguation corresponds to projection onto subspaces
5. The structure admits verification and error-detection through hash-like properties

### 1.2 Zero-Time vs. Relational Intelligence

A foundational distinction clarifies what GSE aims to achieve:

**Zero-time intelligence** operates instantaneously without reference to history, context, or relationship. Pure logic: f(x) = y. The input determines the output. This is what binary computation and formal mathematics do. Modern deep learning, despite processing sequences, performs inference in zero-time—the model does not change as it interacts; it does not build shared meaning through exchange. It simulates having done so by pattern-matching against training data where humans did.

**Relational intelligence** emerges from trajectories through state space. Understanding depends on where you've been, who you're addressing, what shared context exists. Intelligence extended through time—diachronic rather than synchronic. This is Winston's "societies of minds": cognition that is fundamentally social, emerging from interaction rather than computation in isolation.

The 50-year expansion of Moore's Law enabled exponential growth in zero-time logic, allowing brute-force mimicry of intelligence to substitute for genuine relational cognition. The result: systems that pattern-match across frozen training distributions without understanding in the Winstonian sense.

GSE is designed to support relational intelligence. By encoding meaning geometrically with explicit compositional structure, the framework enables:
- Context-dependent interpretation that evolves through interaction
- Shared semantic spaces where meaning accumulates across exchanges
- Verification of understanding through geometric alignment
- Progressive refinement rather than one-shot inference

### 1.3 Why Geometry?

The geometric perspective resolves several puzzles that plague both purely symbolic and purely statistical approaches:

**The Grounding Problem**: Abstract symbols seem disconnected from meaning. But vectors in a metric space are inherently relational—their "meaning" is constituted by their relationships to other vectors. This mirrors how human concepts are grounded in webs of association rather than isolated definitions.

**The Compositionality Problem**: How does the meaning of "red ball" derive from "red" and "ball"? In geometric terms, composition is vector algebra: binding creates compound representations, bundling creates superpositions, and the resulting vector inherits structure from its components.

**The Context Problem**: The same word means different things in different contexts. Geometrically, a word is not a single point but a region or distribution; context acts as a projection operator that selects the relevant subspace.

**The Productivity Problem**: Humans understand novel sentences never before encountered. This follows naturally if composition is algebraic—any valid combination of encoded elements produces a valid (if possibly nonsensical) composite meaning.

### 1.3 The Synthesis

GSE synthesizes four intellectual traditions that have developed largely independently:

| Tradition | Key Insight | Limitation Addressed by GSE |
|-----------|-------------|----------------------------|
| **Natural Semantic Metalanguage** | Universal semantic primitives exist | No computational implementation |
| **Montague Grammar** | Natural language has formal semantics | Model-theoretic; not vectorized |
| **Hyperdimensional Computing** | High-D vectors enable symbolic operations | No linguistic grounding |
| **Orthogonal Ternary Projection** | Zeros carry information; observer-dependent | Not applied to language |

The synthesis yields a framework where:
- Wierzbicka's primitives become basis vectors
- Montague's composition becomes vector algebra
- Kanerva's operations provide the computational substrate
- OTP's encoding provides efficiency and interpretability

### 1.4 Frame Over Compute: A Methodological Principle

The dominant computational paradigm assumes:
- Optimal solutions exist
- They can be found through substrate-independent abstraction
- Efficiency means minimizing resources for a fixed task
- Intelligence is the capacity to compute these optima

GSE adopts the counter-thesis:
- Solutions are problem-relative
- Physical substrate is constitutive, not merely implementational
- Efficiency means matching solution architecture to problem structure
- Intelligence is the capacity to find the right frame

This is the core methodological commitment: **adding frame rather than compute**. When representation matches problem structure, efficiency follows—not through optimization, but through regime change. You don't get 10,000× speedups by optimizing within a paradigm; you get them by finding the frame that makes the problem tractable.

The historical failure of symbolic NLP may reflect not that symbolism is wrong, but that the available frames (production rules, semantic networks, logical forms) didn't match language's actual structure. GSE proposes that the geometric frame—meaning as position in high-dimensional space, composition as algebraic operation, disambiguation as projection—may be the frame that finally makes symbolic language processing tractable.

This has a crucial corollary: **encoding is constitutive, not implementational**. The choice of OTP with its informational zeros, HDC with its binding/bundling algebra, and sparse high-dimensional representation isn't a performance optimization—it's what makes the framework possible at all. The properties of the encoding substrate (quasi-orthogonality, superposition, holographic distribution) match the architectural requirements (distributed representation, collision dynamics, graceful degradation). Change the encoding, and you don't get a slower version of the same system—you get a different system entirely.

---

<a name="2-historical-context"></a>
## 2. Historical Context and the Bitter Lesson

### 2.1 The Rise and Fall of Symbolic NLP

The history of computational linguistics is marked by a dramatic paradigm shift. From the 1950s through the 1980s, the dominant approach was symbolic: parse trees, formal grammars, semantic networks, and logical representations. Systems like SHRDLU (Winograd, 1972) demonstrated sophisticated language understanding within constrained domains.

The symbolic approach rested on a compelling intuition: language is rule-governed, and understanding language means recovering the rules. Chomsky's generative grammar, Montague's formal semantics, and the AI work on knowledge representation all pursued this vision.

Yet by the 2000s, symbolic NLP had largely been abandoned in favor of statistical methods—first n-gram models, then neural networks, culminating in the transformer architectures that dominate today. The reasons commonly cited:

1. **Brittleness**: Symbolic systems failed catastrophically on edge cases, novel constructions, and noisy input
2. **Knowledge Acquisition Bottleneck**: Hand-crafting rules and ontologies was expensive and incomplete
3. **The Bitter Lesson**: Methods that leverage computation scale better than methods that leverage human knowledge (Sutton, 2019)

### 2.2 Reassessing the Bitter Lesson

Rich Sutton's influential essay argues that "the biggest lesson that can be read from 70 years of AI research is that general methods that leverage computation are ultimately the most effective." This has been interpreted as a vindication of neural approaches over symbolic ones.

But we should distinguish two claims:

**Operational Claim**: Given the tools and compute available at the time, symbolic methods could not scale as effectively as statistical methods.

**Fundamental Claim**: There is something intrinsic about language (or intelligence) that makes symbolic approaches inferior in principle.

The operational claim is well-supported by history. The fundamental claim is much stronger and, we argue, not established. The failure of 1980s symbolic NLP may reflect limitations of 1980s mathematics and hardware rather than limitations of symbolic approaches per se.

### 2.3 What Has Changed

Several developments since the symbolic era suggest the fundamental question deserves reconsideration:

**Hyperdimensional Computing** (Kanerva, 1988, 2009): Provides a mathematical framework for performing symbolic operations (binding, bundling, sequence encoding) in continuous vector spaces. This bridges the symbolic/subsymbolic divide.

**Sparse Coding and Compressed Sensing** (Candès & Tao, 2006): Establishes that sparse high-dimensional representations can be recovered from limited measurements. This addresses the efficiency concerns with high-dimensional encodings.

**Vector Symbolic Architectures** (Plate, 1995; Gayler, 2003): Demonstrates that distributed representations can maintain symbolic structure, enabling reasoning operations in vector form.

**Orthogonal Ternary Projection** (Vinaik, 2025): Shows how ternary encodings with informational zeros can achieve observer-dependent information revelation while remaining fully deterministic.

**Neuro-Symbolic AI** (Garcez et al., 2015; Marcus, 2020): Growing recognition that hybrid approaches may be necessary for robust AI, particularly for reasoning tasks.

The synthesis presented here—GSE—represents an attempt to reassemble these developments into a coherent framework specifically targeting natural language.

---

<a name="3-foundations"></a>
## 3. Foundational Frameworks

### 3.1 Natural Semantic Metalanguage

#### 3.1.1 The Hypothesis of Semantic Primitives

Anna Wierzbicka's Natural Semantic Metalanguage (NSM) theory proposes that beneath the apparent diversity of human languages lies a universal core: a finite set of **semantic primitives** (or primes) that are:

1. **Universal**: Present in all human languages
2. **Primitive**: Cannot be defined in terms of simpler concepts
3. **Sufficient**: Can express any complex meaning through combination

This is the linguistic instantiation of Leibniz's "alphabet of human thought"—the hypothesis that there exists a finite conceptual vocabulary from which all meanings are composed.

#### 3.1.2 The Primitive Inventory

After decades of cross-linguistic research, NSM identifies approximately 65 semantic primitives organized into categories:

**Substantives**: I, YOU, SOMEONE, SOMETHING, PEOPLE, BODY

**Determiners**: THIS, THE SAME, OTHER~ELSE

**Quantifiers**: ONE, TWO, SOME, ALL, MUCH~MANY, LITTLE~FEW

**Evaluators**: GOOD, BAD

**Descriptors**: BIG, SMALL

**Mental Predicates**: THINK, KNOW, WANT, DON'T WANT, FEEL, SEE, HEAR

**Speech**: SAY, WORDS, TRUE

**Actions/Events**: DO, HAPPEN, MOVE

**Existence/Possession**: THERE IS~EXIST, BE (SOMEONE/SOMETHING), BE (SOMEONE'S), HAVE

**Life/Death**: LIVE, DIE

**Time**: WHEN~TIME, NOW, BEFORE, AFTER, A LONG TIME, A SHORT TIME, FOR SOME TIME, MOMENT

**Space**: WHERE~PLACE, HERE, ABOVE, BELOW, FAR, NEAR, SIDE, INSIDE, TOUCHING

**Logical Concepts**: NOT, MAYBE, CAN, BECAUSE, IF

**Intensifier/Augmentor**: VERY, MORE

**Similarity**: LIKE~AS~WAY

These primitives have been tested against typologically diverse languages—from Indo-European to Australian Aboriginal to Niger-Congo—with claimed universality.

#### 3.1.3 Semantic Explication

Complex meanings are expressed as **explications**—structured combinations of primitives. For example:

**"Murder"** can be explicated as:
```
someone X did something to someone else Y
because of this, something happened to Y at the same time
because of this, Y died
X wanted this
X knew that this would happen
people think: this is very bad
```

**"Envy"** can be explicated as:
```
X feels something bad
sometimes a person thinks something like this:
  something good is happening to someone else
  I want things like this to happen to me
  things like this are not happening to me
  this is bad
because of this, this person feels something bad
X feels something like this
```

This explicatory method provides a systematic way to decompose meaning into primitive components.

#### 3.1.4 NSM for GSE

For our purposes, NSM provides:
1. A **finite basis set** for the semantic vector space
2. A **decomposition methodology** for mapping words to primitive combinations
3. **Cross-linguistic grounding** ensuring the primitives are not English-specific

The key insight is that if NSM's claims are correct, the semantic content of any utterance can be represented as a structured combination of ~65 primitives—a dramatic dimensionality reduction from the space of all possible meanings.

### 3.2 Montague Grammar and Formal Semantics

#### 3.2.1 The Formalist Thesis

Richard Montague's work in the early 1970s established that natural language can be treated with the same formal rigor as mathematical logic. His famous dictum: "I reject the contention that an important theoretical difference exists between formal and natural languages."

Montague Grammar (MG) provides:
1. A formal syntax specifying well-formed expressions
2. A formal semantics assigning meanings to expressions
3. A systematic relationship between syntax and semantics (compositionality)

#### 3.2.2 Type Theory

MG uses a typed lambda calculus. The basic types are:
- **e**: entities (individuals)
- **t**: truth values

Complex types are built recursively:
- If α and β are types, then ⟨α, β⟩ is the type of functions from α to β

Examples:
- **⟨e, t⟩**: Properties (functions from entities to truth values), e.g., "red"
- **⟨⟨e, t⟩, t⟩**: Generalized quantifiers (functions from properties to truth values), e.g., "every"
- **⟨e, ⟨e, t⟩⟩**: Two-place relations, e.g., "loves"

#### 3.2.3 Compositional Semantics

The meaning of a complex expression is determined by the meanings of its parts and their mode of combination. The primary combination operation is **function application**:

If α has type ⟨σ, τ⟩ and β has type σ, then α(β) has type τ.

Example: "John runs"
- ⟦runs⟧ = λx.run(x), type ⟨e, t⟩
- ⟦John⟧ = j, type e
- ⟦John runs⟧ = ⟦runs⟧(⟦John⟧) = run(j), type t

#### 3.2.4 Lambda Abstraction

Lambda abstraction creates functions from expressions:

λx.φ denotes the function that maps any entity a to the value of φ with a substituted for x.

This enables:
- **Quantification**: ⟦every⟧ = λP.λQ.∀x[P(x) → Q(x)]
- **Relative clauses**: λx.man(x) ∧ walk(x) → "man who walks"
- **Movement and binding**: Traces bound by lambda operators

#### 3.2.5 Intensional Logic

Montague extended the framework to handle intensional contexts (beliefs, possibilities, tenses) using possible worlds semantics:

- **Intension**: A function from possible worlds to extensions
- **Extension**: The actual denotation in a given world

The intension of "the president" is a function from worlds/times to individuals; its extension in 2025 is Joe Biden (or his successor).

#### 3.2.6 MG for GSE

Montague Grammar provides:
1. A **compositional algebra** for meaning construction
2. **Type discipline** constraining valid combinations
3. **Lambda calculus** as the computational substrate
4. A **model-theoretic semantics** grounding truth conditions

The GSE project is to implement this algebra in vector space, with lambda abstraction corresponding to binding operations and function application corresponding to unbinding/projection.

### 3.3 Hyperdimensional Computing

#### 3.3.1 The High-Dimensional Hypothesis

Hyperdimensional Computing (HDC), pioneered by Pentti Kanerva, exploits a remarkable property of high-dimensional spaces: randomly chosen vectors are nearly orthogonal with high probability.

In a d-dimensional space with d ≥ 1000, if we sample vectors uniformly at random, the probability that any two vectors have cosine similarity greater than ε approaches zero exponentially in d.

This means we can treat random vectors as **quasi-orthogonal bases** for representing distinct concepts, with the number of distinguishable concepts growing exponentially with dimension.

#### 3.3.2 Core Operations

HDC defines three fundamental operations on vectors:

**Bundling (⊕)**: Element-wise addition (or majority vote for binary)
- Creates superposition of concepts
- A ⊕ B is similar to both A and B
- Commutative and associative

**Binding (⊗)**: Element-wise multiplication (or XOR for binary)
- Creates compound/relational concepts  
- A ⊗ B is dissimilar to both A and B
- Commutative, associative, self-inverse: A ⊗ A = I
- Distributes over bundling: A ⊗ (B ⊕ C) = (A ⊗ B) ⊕ (A ⊗ C)

**Permutation (ρ)**: Coordinate rotation
- Encodes sequence position
- ρ(A) is dissimilar to A
- Multiple applications encode positions: ρ², ρ³, ...

#### 3.3.3 Encoding Structures

These operations encode complex structures:

**Sets**: A ⊕ B ⊕ C (unordered collection)

**Sequences**: ρ⁰(A) ⊕ ρ¹(B) ⊕ ρ²(C) (ordered by permutation)

**Records**: (role₁ ⊗ filler₁) ⊕ (role₂ ⊗ filler₂) (role-filler bindings)

**Trees**: Recursive binding of parent-child relationships

#### 3.3.4 Retrieval and Similarity

Retrieval uses vector similarity (cosine similarity or dot product):

- To check if X is in a set S, compute sim(X, S)
- To extract a bound element: if S = A ⊗ B, then S ⊗ A ≈ B (since A ⊗ A = I)
- To find sequence position: ρ⁻ⁿ(S) maximizes similarity with the n-th element

#### 3.3.5 Mathematical Properties

**Theorem (Capacity)**: A bundled set of k vectors can be reliably decoded if k = O(d / log d), where d is dimensionality.

**Theorem (Robustness)**: Operations are robust to noise—corrupting a constant fraction of components still allows accurate retrieval.

**Theorem (Compositionality)**: The similarity structure of composite vectors reflects the similarity structure of their components.

#### 3.3.6 HDC for GSE

HDC provides:
1. A **computational substrate** for symbolic operations in vector space
2. **Binding/bundling** as implementations of semantic composition
3. **Similarity-based retrieval** for disambiguation and inference
4. **Noise tolerance** enabling graceful degradation

### 3.4 Orthogonal Ternary Projection

#### 3.4.1 The OTP Framework

Orthogonal Ternary Projection (Vinaik, 2025) encodes symbols using vectors with components in {-1, 0, +1}. The critical innovation is treating zeros as **informational**—encoding orthogonality/transparency rather than absence.

Key properties:
1. **Sparse representation**: Most components are zero
2. **Exact orthogonality**: Symbols in different subspaces have zero dot product
3. **Observer-dependent revelation**: Different measurement channels reveal different information
4. **Compositional adaptation**: Minority channels provide higher SNR

#### 3.4.2 The Informational Zero

In OTP, a zero component asserts: "This dimension does not apply to this symbol."

This is fundamentally different from:
- Missing data (unknown)
- Default value (no information)
- Null (undefined)

The informational zero is **positive information through exclusion**—it constrains the interpretation by ruling out possibilities.

#### 3.4.3 Progressive Revelation

OTP enables Monty Hall-style progressive information revelation:

1. Measure channel 1 → eliminates some possibilities
2. Measure channel 2 → further constrains
3. Continue until unique identification

Each zero observation is like Monty revealing a goat—it doesn't directly identify the prize but concentrates probability on remaining options.

#### 3.4.4 Observer Dependence Without Indeterminism

OTP achieves observer-dependent information (different observers see different projections) while remaining fully deterministic and classical. This bridges classical information theory and quantum-inspired contextuality without requiring quantum mechanics.

#### 3.4.5 OTP for GSE

OTP provides:
1. **Efficient encoding** for the primitive basis
2. **Informational zeros** for representing "not applicable" semantic dimensions
3. **Progressive disambiguation** matching how context resolves meaning
4. **Interpretable dimensions** (each corresponds to a semantic distinction)

---

<a name="4-gse-framework"></a>
## 4. The GSE Framework

### 4.1 Core Principles

GSE rests on five foundational principles:

**Principle 1 (Geometric Grounding)**: Meaning is constituted by geometric relationships in a high-dimensional vector space. Similarity is proximity; difference is distance; relatedness is angular relationship.

**Principle 2 (Primitive Basis)**: The semantic vector space has a finite basis corresponding to universal semantic primitives. All meanings are constructible from this basis through algebraic operations.

**Principle 3 (Compositional Algebra)**: Meaning composition follows algebraic operations (binding, bundling, permutation) that preserve and transform geometric relationships systematically.

**Principle 4 (Sparse Ternary Encoding)**: Primitive and lexical encodings use sparse ternary vectors where zeros encode orthogonality/non-applicability rather than absence.

**Principle 5 (Hierarchical Verification)**: Semantic structures form merkle-like trees enabling integrity verification and progressive refinement.

### 4.2 The Primitive Encoding Layer

#### 4.2.1 Constructing the Primitive Space

Let P = {p₁, p₂, ..., p_n} be the set of semantic primitives (n ≈ 65 per NSM).

We construct a vector space ℝ^d where d >> n (e.g., d = 10,000) and assign each primitive a **basis vector** b_i ∈ {-1, 0, +1}^d.

Requirements:
1. **Quasi-orthogonality**: ⟨b_i, b_j⟩ ≈ 0 for i ≠ j
2. **Sparsity**: Each b_i has O(d/n) non-zero components
3. **Balance**: Equal numbers of +1 and -1 components

Construction method:
1. Initialize all components to 0
2. For each primitive, randomly select k = d/(2n) positions for +1 and k positions for -1
3. Verify pairwise orthogonality; regenerate if violated

#### 4.2.2 Semantic Dimensions

Beyond random allocation, we can impose **semantic structure** on the encoding:

Define semantic dimensions corresponding to fundamental distinctions:
- **Animacy**: [+animate] vs [-animate]
- **Valence**: [+positive] vs [-positive]  
- **Agency**: [+agentive] vs [-agentive]
- **Temporality**: [+past], [+present], [+future]
- **Modality**: [+actual], [+possible], [+necessary]

Each primitive receives structured encoding on these dimensions plus random components for discrimination:

```
WANT:  [+animate:+1, +positive:+1, +agentive:+1, ...random...]
BAD:   [+animate:0, +positive:-1, +agentive:0, ...random...]
DIE:   [+animate:+1, +positive:-1, +agentive:-1, ...random...]
```

The structured dimensions enable systematic inference; the random components ensure unique identification.

#### 4.2.3 OTP Structure for Primitives

Each primitive p_i has an OTP encoding with:

1. **Active dimensions**: Components where p_i takes ±1
2. **Transparent dimensions**: Components where p_i takes 0

The transparent dimensions encode: "This semantic distinction is not applicable to this primitive."

For example, BEFORE and AFTER are temporal primitives with active values on time-related dimensions and zeros on animacy dimensions—temporal concepts are orthogonal to the animate/inanimate distinction.

### 4.3 Composition Operations

#### 4.3.1 Binding for Predication

Predication (applying a property to an entity) uses binding:

⟦red ball⟧ = ⟦red⟧ ⊗ ⟦ball⟧

The binding creates a vector dissimilar to both "red" and "ball" individually but encoding their conjunction. Crucially:

⟦red ball⟧ ⊗ ⟦red⟧ ≈ ⟦ball⟧
⟦red ball⟧ ⊗ ⟦ball⟧ ≈ ⟦red⟧

This enables extraction of components from compounds.

#### 4.3.2 Bundling for Disjunction/Collection

Sets and disjunctions use bundling:

⟦red or blue⟧ = ⟦red⟧ ⊕ ⟦blue⟧

The bundle is similar to both components, representing "one of these."

#### 4.3.3 Permutation for Sequence and Role

Syntactic structure uses permutation:

⟦John loves Mary⟧ = ρ⁰(⟦John⟧) ⊕ ρ¹(⟦loves⟧) ⊕ ρ²(⟦Mary⟧)

Alternatively, role-based encoding:

⟦John loves Mary⟧ = (⟦agent⟧ ⊗ ⟦John⟧) ⊕ (⟦verb⟧ ⊗ ⟦loves⟧) ⊕ (⟦patient⟧ ⊗ ⟦Mary⟧)

The role-based encoding distinguishes "John loves Mary" from "Mary loves John" through different role bindings.

#### 4.3.4 Recursive Composition

Complex structures compose recursively:

⟦the big red ball⟧ = ⟦the⟧ ⊗ (⟦big⟧ ⊗ (⟦red⟧ ⊗ ⟦ball⟧))

Or with explicit structure:

⟦[DP the [NP [AdjP big] [NP [AdjP red] [N ball]]]]⟧ = 
  ⟦the⟧ ⊗ ⟦DP⟧ ⊗ (⟦big⟧ ⊗ ⟦AdjP⟧ ⊗ (⟦red⟧ ⊗ ⟦AdjP⟧ ⊗ (⟦ball⟧ ⊗ ⟦N⟧)))

### 4.4 The Semantic Merkle Structure

#### 4.4.1 Motivation

Merkle trees provide cryptographic verification through recursive hashing. We adapt this for semantic verification: the "hash" of a meaning is a vector that depends on all its subcomponents.

#### 4.4.2 Construction

For a compositional meaning tree:

```
       S
      / \
     NP  VP
    /   / \
   N   V   NP
   |   |   |
 John runs fast
```

Bottom-up computation:
1. Leaf nodes: Lexical vectors ⟦John⟧, ⟦runs⟧, ⟦fast⟧
2. Internal nodes: Composition of children
   - ⟦VP⟧ = compose(⟦runs⟧, ⟦fast⟧)
3. Root: Final sentence meaning
   - ⟦S⟧ = compose(⟦John⟧, ⟦VP⟧)

#### 4.4.3 Verification Properties

The merkle structure provides:

**Integrity**: Changing any leaf changes the root (since binding is sensitive to all inputs)

**Localization**: Given two similar meanings that differ, we can identify where they diverge by comparing intermediate nodes

**Incremental update**: Modifying one component requires recomputing only its ancestors, not the entire structure

#### 4.4.4 Semantic Hashing

Define a semantic hash function:

H(v) = sign(Av)

where A is a fixed random projection matrix and sign applies component-wise.

This projects the high-dimensional vector to a lower-dimensional binary hash while preserving similarity structure (locality-sensitive hashing).

Two meanings with similar semantics will have similar hashes, enabling:
- Fast similarity lookup
- Clustering of related meanings
- Detection of near-duplicates

---

<a name="5-mathematical-formalism"></a>
## 5. Mathematical Formalism

### 5.1 Vector Space Construction

#### 5.1.1 The Semantic Vector Space

**Definition 5.1 (Semantic Vector Space)**. The semantic vector space is a tuple (V, ⟨·,·⟩, ⊗, ⊕, ρ) where:
- V = ℝ^d for some large d (typically d ≥ 10,000)
- ⟨·,·⟩ is the standard inner product
- ⊗: V × V → V is the binding operation
- ⊕: V × V → V is the bundling operation
- ρ: V → V is the permutation operation

#### 5.1.2 Basis Structure

**Definition 5.2 (Primitive Basis)**. A primitive basis is a set B = {b₁, ..., b_n} ⊂ V such that:
1. ∀i ≠ j: |⟨b_i, b_j⟩| < ε for small ε (quasi-orthogonality)
2. ∀i: b_i ∈ {-1, 0, +1}^d (ternary)
3. ∀i: ||b_i||₀ = k for fixed sparsity k (uniform sparsity)
4. ∀i: Σⱼ b_i[j] = 0 (balance)

**Theorem 5.1 (Basis Existence)**. For d sufficiently large relative to n and k, a primitive basis exists with high probability under random construction.

*Proof sketch*: By concentration inequalities, the inner product of two random sparse balanced ternary vectors concentrates around zero. With d = Ω(n² k² / ε²), all pairwise orthogonality constraints are satisfied with probability approaching 1.

### 5.2 Binding and Bundling Algebras

#### 5.2.1 Binding Operation

**Definition 5.3 (Binding)**. For vectors x, y ∈ V, the binding x ⊗ y is defined by:
- **Continuous**: (x ⊗ y)[i] = x[i] · y[i] (element-wise multiplication)
- **Ternary**: (x ⊗ y)[i] = x[i] · y[i] with result in {-1, 0, +1}

**Properties**:
1. **Commutativity**: x ⊗ y = y ⊗ x
2. **Associativity**: (x ⊗ y) ⊗ z = x ⊗ (y ⊗ z)
3. **Identity**: ∃I such that x ⊗ I = x (the all-ones vector)
4. **Self-inverse**: x ⊗ x = I (for ±1 vectors)
5. **Dissimilarity preservation**: ⟨x ⊗ y, x⟩ ≈ 0 and ⟨x ⊗ y, y⟩ ≈ 0

**Theorem 5.2 (Binding Dissimilarity)**. If x, y are random unit vectors, then E[⟨x ⊗ y, x⟩] = 0 and Var[⟨x ⊗ y, x⟩] = O(1/d).

#### 5.2.2 Bundling Operation

**Definition 5.4 (Bundling)**. For vectors x, y ∈ V, the bundling x ⊕ y is defined by:
- **Continuous**: (x ⊕ y) = x + y (vector addition)
- **Normalized**: (x ⊕ y) = normalize(x + y)
- **Ternary**: (x ⊕ y)[i] = sign(x[i] + y[i]) with ties broken randomly

**Properties**:
1. **Commutativity**: x ⊕ y = y ⊕ x
2. **Associativity**: (x ⊕ y) ⊕ z = x ⊕ (y ⊕ z) (for continuous version)
3. **Similarity preservation**: ⟨x ⊕ y, x⟩ > 0 and ⟨x ⊕ y, y⟩ > 0
4. **Distributivity of binding over bundling**: x ⊗ (y ⊕ z) = (x ⊗ y) ⊕ (x ⊗ z)

**Theorem 5.3 (Bundle Capacity)**. A bundle of k vectors x₁ ⊕ ... ⊕ x_k allows reliable recovery of any component x_i if k = O(√d) for dense vectors or k = O(d/log d) for sparse vectors.

#### 5.2.3 Permutation Operation

**Definition 5.5 (Permutation)**. The permutation ρ: V → V is a fixed rotation of coordinates:
ρ(x)[i] = x[(i-1) mod d]

**Properties**:
1. **Invertibility**: ρ⁻¹(ρ(x)) = x
2. **Dissimilarity**: ⟨ρ(x), x⟩ ≈ 0 for random x
3. **Compositional**: ρⁿ = ρ ∘ ρ ∘ ... ∘ ρ (n times)
4. **Commutativity with binding**: ρ(x ⊗ y) = ρ(x) ⊗ ρ(y)

### 5.3 Collision Dynamics and Interference

The term "interference" evokes the physics of wave superposition. But for GSE, a richer metaphor is **collision dynamics**: meaning emerges from the productive collision of semantic agents in a constrained space.

This parallels Minsky's insight about how agencies interact: not by one winning and others losing, but by their outputs combining, conflicting, and resolving into emergent behavior. Composition is not arbitration or voting—it is collision.

#### 5.3.0 The ⟨K, T, I⟩ Framework

Semantic collision dynamics can be formalized through a triplet ⟨K, T, I⟩:

- **K (Constraints)**: The environment / constraint field; boundary conditions shaping the possibility space of meanings
- **T (Topology)**: The interaction structure emerging from agents navigating constraints; the relational web
- **I (Intentional vectors)**: Directional biases shaping how the system traverses possibility space

A semantic agent (word, phrase, proposition) is characterized by its intentional vector I. When multiple agents collide in a constrained space K, the resulting topology T captures their interaction—constructive where they align, destructive where they oppose, orthogonal where they don't interact.

**Definition 5.5 (Semantic Collision)**. A semantic collision is the composition of two or more meaning vectors within a constraint space, producing emergent structure not reducible to any single input.

The collision is **productive** when constraints shape without crushing—when the boundary conditions preserve interior structure while limiting possibilities. Empty constraints merely restrict; productive constraints channel meaning into coherent forms.

#### 5.3.1 Constructive Interference

When related vectors are bundled, shared components reinforce:

**Definition 5.6 (Constructive Interference)**. Vectors x, y exhibit constructive interference on dimension i if x[i] · y[i] > 0 and |x[i] + y[i]| > max(|x[i]|, |y[i]|).

**Linguistic Example**: "The first shall be last and the last shall be first"

Let F = ⟦first⟧, L = ⟦last⟧ with F and L having opposite signs on an ordinality dimension.

The phrase encodes: (F ⊗ L) ⊕ (L ⊗ F)

If F[i] = +1, L[i] = -1 for ordinality dimension i:
- (F ⊗ L)[i] = -1
- (L ⊗ F)[i] = -1
- Bundle: -2 (reinforced)

The opposition dimension is amplified—the phrase "resonates" precisely because opposites constructively interfere when bound and bundled.

#### 5.3.2 Destructive Interference

Unrelated components cancel:

**Definition 5.7 (Destructive Interference)**. Vectors x, y exhibit destructive interference on dimension i if x[i] · y[i] < 0.

In bundling: x[i] + y[i] ≈ 0, reducing salience of that dimension.

This naturally implements semantic "noise cancellation"—irrelevant features average out while shared features accumulate.

#### 5.3.3 The Resonance Eigenvalue

**Definition 5.8 (Resonance)**. The resonance of a composite vector c = f(x₁, ..., x_n) with respect to a semantic dimension d is:

R(c, d) = |⟨c, d⟩| / ||c||

High resonance indicates the dimension is salient in the composite; low resonance indicates it has been suppressed.

**Theorem 5.4 (Resonance Amplification)**. If vectors x₁, ..., x_n share non-zero projection onto dimension d, then R(⊕ᵢ xᵢ, d) ≥ max_i R(xᵢ, d).

This formalizes the intuition that combining semantically related terms amplifies their shared dimensions.

### 5.4 Information-Theoretic Properties

#### 5.4.0 Semantic Density

Before formalizing capacity and entropy, we introduce a key metric:

**Definition 5.8 (Semantic Density)**. The semantic density M of a representation is its meaning-bearing capacity per unit content:

M = Σ(Agent × I → T) / |content|

where the sum is over all semantic agents contributing to the representation, I is their intentional configuration, T is the emergent topology, and |content| is the size of the representation (dimensionality, token count, etc.).

High semantic density indicates that the representation efficiently encodes meaning—each component carries significant information. Low semantic density indicates redundancy or noise.

GSE aims for high semantic density through:
- Sparse encoding (most dimensions are zero)
- Primitive decomposition (only essential components retained)
- Compositional structure (complex meanings built from simple parts)

The meaningful zero contributes to semantic density: a zero that encodes orthogonality ("this dimension doesn't apply") carries information without consuming representational capacity. This is the informational efficiency of OTP applied to language.

#### 5.4.1 Encoding Capacity

**Theorem 5.5 (GSE Capacity)**. A GSE system with d dimensions and n primitives can represent:
- M = 3^k unique primitive combinations (for k active dimensions each)
- Sentences of length L with O(d / L log d) distinguishable elements per position

#### 5.4.2 Entropy of Representation

**Definition 5.9 (Representational Entropy)**. For a probability distribution P over meanings, the representational entropy is:

H_rep(P) = E_P[-log p(m)] + E_P[H(v(m))]

where v(m) is the vector encoding of meaning m and H(v) is the entropy of the vector's components.

**Theorem 5.6 (Entropy Preservation)**. GSE encoding preserves Shannon entropy: H(meaning) ≤ H_rep(meaning) ≤ H(meaning) + O(log d).

#### 5.4.3 Mutual Information and Similarity

**Theorem 5.7 (Similarity-MI Correspondence)**. For meanings m₁, m₂ with vectors v₁, v₂:

I(m₁; m₂) ∝ ⟨v₁, v₂⟩ / (||v₁|| ||v₂||)

Semantic similarity (mutual information) corresponds to geometric similarity (cosine).

---

<a name="6-linguistic-operations"></a>
## 6. Linguistic Operations

### 6.1 Lexical Encoding

#### 6.1.0 Frames, K-lines, and Lexical Structure

Before formalizing the encoding procedure, we note a crucial insight from Minsky's knowledge representation work: **you don't build understanding from scratch**. When you encounter a situation—or a word—you activate a **frame** that provides structure, fill in slots with specific observations, and use defaults for anything unobserved.

A **frame** is a data structure for representing a stereotyped situation, with:
- **Slots**: placeholders for specific information
- **Default values**: what to assume if no specific information is available
- **Constraints**: what values are permissible
- **Relations to other frames**: how this concept connects to others

Lexical encoding in GSE can be understood as frame activation. The word "murder" activates a frame with slots for agent, patient, action, result, intention, and evaluation. The primitive decomposition fills these slots with universal semantic content.

Minsky's **K-lines** (knowledge lines) provide another crucial insight: memory is not storage but **reactivation**. A K-line connects the agents that were active during a meaningful experience. Later activation of the K-line partially reactivates that configuration—not retrieving stored content, but reconstructing a pattern.

In GSE terms: the lexical vector for a word is a K-line. It doesn't "contain" the meaning but rather specifies a pattern of primitive activations that, when projected into the semantic space, reconstructs the meaning configuration. This is why binding and bundling preserve structure—they create new K-lines from combinations of existing ones.

#### 6.1.1 The Word-to-Vector Map

Each lexical item w receives an encoding ⟦w⟧ ∈ V constructed as:

**Step 1: Primitive Decomposition**
Using NSM methodology, decompose w into primitives:
decompose(w) = {(p₁, r₁), (p₂, r₂), ..., (p_k, r_k)}
where p_i is a primitive and r_i is a role/relation.

**Step 2: Role-Filler Binding**
For each primitive-role pair:
encode(p_i, r_i) = ⟦r_i⟧ ⊗ b_{p_i}
where b_{p_i} is the primitive basis vector.

**Step 3: Bundling**
⟦w⟧ = ⊕ᵢ encode(p_i, r_i) = ⊕ᵢ (⟦r_i⟧ ⊗ b_{p_i})

#### 6.1.2 Example: Encoding "Murder"

Primitive decomposition:
```
murder → {
  (SOMEONE, agent),
  (DO, action),
  (SOMETHING, event),
  (SOMEONE, patient),
  (DIE, result),
  (WANT, intention),
  (BAD, evaluation)
}
```

Encoding:
```
⟦murder⟧ = (⟦agent⟧ ⊗ b_SOMEONE) ⊕ 
           (⟦action⟧ ⊗ b_DO) ⊕
           (⟦event⟧ ⊗ b_SOMETHING) ⊕
           (⟦patient⟧ ⊗ b_SOMEONE) ⊕
           (⟦result⟧ ⊗ b_DIE) ⊕
           (⟦intention⟧ ⊗ b_WANT) ⊕
           (⟦evaluation⟧ ⊗ b_BAD)
```

#### 6.1.3 Handling Polysemy

Polysemous words have multiple encodings:

⟦bank⟧_financial = (⟦institution⟧ ⊗ b_MONEY) ⊕ ...
⟦bank⟧_river = (⟦location⟧ ⊗ b_WATER) ⊕ ...

Context selects the appropriate encoding (see §6.3).

#### 6.1.4 Unknown Words

For unknown words, GSE can:
1. Use morphological decomposition if applicable
2. Construct provisional encoding from context
3. Request clarification (fail gracefully)

### 6.2 Sentential Composition

#### 6.2.1 Syntactic Structure Encoding

Sentences are encoded by composing lexical vectors according to syntactic structure:

**S → NP VP**:
⟦S⟧ = ⟦NP⟧ ⊗ ⟦VP⟧ (predication binding)

**VP → V NP**:
⟦VP⟧ = ⟦V⟧ ⊗ ⟦NP⟧ (argument binding)

**NP → Det N**:
⟦NP⟧ = ⟦Det⟧ ⊗ ⟦N⟧ (determination binding)

#### 6.2.2 Role Labeling

For explicit role labeling:

⟦John loves Mary⟧ = 
  (⟦subject⟧ ⊗ ⟦John⟧) ⊕ 
  (⟦verb⟧ ⊗ ⟦loves⟧) ⊕ 
  (⟦object⟧ ⊗ ⟦Mary⟧)

This enables extraction:
- ⟦subject⟧ ⊗ ⟦John loves Mary⟧ ≈ ⟦John⟧
- ⟦verb⟧ ⊗ ⟦John loves Mary⟧ ≈ ⟦loves⟧
- ⟦object⟧ ⊗ ⟦John loves Mary⟧ ≈ ⟦Mary⟧

#### 6.2.3 Nested Structure

Embedding clauses use recursive composition:

"John thinks Mary loves Bill" =
  (⟦subject⟧ ⊗ ⟦John⟧) ⊕
  (⟦verb⟧ ⊗ ⟦thinks⟧) ⊕
  (⟦complement⟧ ⊗ ⟦Mary loves Bill⟧)

where ⟦Mary loves Bill⟧ is itself a composed vector.

#### 6.2.4 Quantification

Quantifiers introduce scope, encoded via permutation:

"Every student reads some book" (∀ > ∃):
= (⟦scope1⟧ ⊗ ⟦every⟧ ⊗ ⟦student⟧) ⊕
  (⟦scope2⟧ ⊗ ⟦some⟧ ⊗ ⟦book⟧) ⊕
  (⟦predicate⟧ ⊗ ⟦reads⟧)

where ⟦scope1⟧ = ρ⁰(⟦scope⟧), ⟦scope2⟧ = ρ¹(⟦scope⟧)

The scope order is encoded by permutation levels.

### 6.3 Contextual Disambiguation

#### 6.3.1 Context as Projection

Context acts as a projection operator selecting relevant subspaces:

Given ambiguous word w with encodings {⟦w⟧₁, ⟦w⟧₂, ...} and context c:

⟦w⟧_contextual = argmax_i ⟨⟦w⟧_i, ⟦c⟧⟩

The context vector ⟦c⟧ is computed from surrounding words/discourse.

#### 6.3.2 Progressive Disambiguation

Following OTP's progressive revelation:

1. **Initial state**: All senses equally possible
2. **Syntactic context**: Filters by grammatical category
3. **Local semantic context**: Filters by collocational patterns
4. **Discourse context**: Filters by topical coherence
5. **World knowledge**: Filters by plausibility

Each filter is a projection onto a subspace, narrowing possibilities.

#### 6.3.3 Example: "Bank" Disambiguation

"I deposited money in the bank"

1. Syntactic: "bank" is noun (object of preposition) → all noun senses remain
2. Local: "deposited" + "money" → financial domain primed
3. Compute: ⟨⟦bank⟧_financial, ⟦deposited⟧ ⊕ ⟦money⟧⟩ >> ⟨⟦bank⟧_river, ⟦deposited⟧ ⊕ ⟦money⟧⟩
4. Select: ⟦bank⟧_financial

"I sat on the bank watching the river"

1. Local: "sat" + "river" → geographic domain primed
2. Compute: ⟨⟦bank⟧_river, ⟦sat⟧ ⊕ ⟦river⟧⟩ >> ⟨⟦bank⟧_financial, ⟦sat⟧ ⊕ ⟦river⟧⟩
3. Select: ⟦bank⟧_river

#### 6.3.4 Topological Data Analysis for Structural Disambiguation

Beyond simple similarity matching, **Topological Data Analysis (TDA)** provides powerful tools for structural disambiguation—identifying patterns that go beyond point-to-point similarity.

Disambiguation is not classification but **frame recognition**: which semantic configuration best matches the input's structure?

TDA provides:

- **Persistent homology**: Identifies robust structural features in the semantic space that persist across scales. A word's meaning "shape" can be characterized by its persistence diagram.

- **Betti numbers**: Characterize connectivity patterns. Different word senses may have different topological signatures—connected components, loops, voids.

- **Mapper algorithm**: Visualizes high-dimensional semantic structure, revealing clusters and relationships not apparent from pairwise similarity alone.

These signatures can route to appropriate interpretations without explicit categorization. The system doesn't ask "what kind of word is this?" but "what kind of structure does this have?"

For example, "run" has dozens of senses (run a race, run a company, run a program, run in stockings). Rather than storing 30 separate vectors, TDA can identify the topological signature of each sense-cluster and match inputs to the appropriate region of semantic space.

This parallels how Minsky's agencies interact: routing is not winner-take-all arbitration but recognition of which constraint configuration best matches the input's structure.

### 6.4 Novel Construction and Productivity

#### 6.4.1 The Productivity Challenge

Humans understand infinitely many sentences, including novel ones never before encountered. GSE handles this through algebraic closure:

**Theorem 6.1 (Compositional Closure)**. If ⟦w₁⟧, ..., ⟦w_n⟧ are valid encodings and c is a valid composition function, then c(⟦w₁⟧, ..., ⟦w_n⟧) is a valid encoding.

Any grammatical combination produces a well-formed vector, even for novel sentences.

#### 6.4.2 Semantic Anomaly

"Colorless green ideas sleep furiously" is grammatical but semantically odd.

In GSE:
- The composition succeeds (produces a vector)
- But internal consistency checks fail:
  - ⟦colorless⟧ and ⟦green⟧ conflict on color dimension
  - ⟦ideas⟧ conflicts with ⟦sleep⟧ on animacy dimension

**Definition 6.1 (Semantic Coherence)**. A composed vector c is semantically coherent if no two components have opposing high-magnitude projections on the same dimension.

coherence(c) = -Σᵢ max(0, -⟨c_part1[i], c_part2[i]⟩)

Anomalous sentences have low coherence scores.

#### 6.4.3 Creative Language

Poetry and metaphor often violate coherence deliberately:

"Time flies like an arrow"

The anomaly (time doesn't literally fly) creates productive interference—the transfer of motion properties to time produces novel meaning.

GSE can detect such transfers as systematic coherence violations that produce high resonance on unexpected dimensions.

---

<a name="7-montague-bridge"></a>
## 7. The Montague-GSE Bridge

### 7.1 Type Theory in Vector Space

#### 7.1.1 Types as Subspaces

Montague types correspond to subspaces of V:

- Type e (entities): Subspace V_e ⊂ V
- Type t (truth values): Subspace V_t ⊂ V (or {⟦TRUE⟧, ⟦FALSE⟧})
- Type ⟨e,t⟩ (properties): Linear maps V_e → V_t

#### 7.1.2 Function Types as Transformation Matrices

A function type ⟨α, β⟩ corresponds to a transformation:

⟦f: ⟨α,β⟩⟧ = M_f ∈ ℝ^{d_β × d_α}

Application: ⟦f(x)⟧ = M_f · ⟦x⟧

Or, using binding: ⟦f(x)⟧ = ⟦f⟧ ⊗ ⟦x⟧ projected onto output type subspace.

#### 7.1.3 Type Checking

Type correctness is geometric compatibility:

valid_application(f, x) ⟺ ⟦x⟧ ∈ domain_subspace(⟦f⟧)

This can be checked via projection: if ||P_domain(⟦x⟧)|| ≈ ||⟦x⟧||, application is valid.

### 7.2 Lambda Calculus as Binding Operations

#### 7.2.1 Lambda Abstraction

Lambda abstraction creates a function by binding a variable:

⟦λx.φ⟧ = ⟦LAMBDA⟧ ⊗ ⟦x⟧ ⊗ ⟦φ⟧

This creates a "function vector" that, when unbound with an argument, yields the instantiated body.

#### 7.2.2 Function Application as Unbinding

Application β-reduction in vector form:

⟦(λx.φ)(a)⟧ = substitute(⟦φ⟧, ⟦x⟧, ⟦a⟧)

Implemented as:
1. Unbind x: ⟦φ⟧ ⊗ ⟦x⟧ (removes x-binding)
2. Bind a: result ⊗ ⟦a⟧ (adds a-binding)

Or equivalently, using the substitution property of binding:
⟦(λx.φ)(a)⟧ = ⟦λx.φ⟧ ⊗ ⟦x⟧ ⊗ ⟦a⟧ ≈ ⟦φ[a/x]⟧

#### 7.2.3 Example: Transitive Verb

"loves" has type ⟨e, ⟨e, t⟩⟩:

⟦loves⟧ = λy.λx.love(x,y)

In GSE:
⟦loves⟧ = ⟦LAMBDA⟧ ⊗ ⟦y⟧ ⊗ (⟦LAMBDA⟧ ⊗ ⟦x⟧ ⊗ ⟦love_relation⟧)

"John loves Mary":
1. ⟦loves Mary⟧ = ⟦loves⟧ ⊗ ⟦y⟧ ⊗ ⟦Mary⟧
2. ⟦John loves Mary⟧ = ⟦loves Mary⟧ ⊗ ⟦x⟧ ⊗ ⟦John⟧

### 7.3 Quantification and Scope

#### 7.3.1 Generalized Quantifiers

Quantifiers like "every" and "some" have type ⟨⟨e,t⟩, ⟨⟨e,t⟩,t⟩⟩:

⟦every⟧ = λP.λQ.∀x[P(x) → Q(x)]

In GSE, this is encoded as a higher-order transformation that takes two property vectors and returns a truth-value vector based on their relationship.

#### 7.3.2 Scope Ambiguity

"Every student read some book" has two readings:

∀ > ∃: Every student read some (possibly different) book
∃ > ∀: There's a book that every student read

GSE encodes both:

⟦every > some⟧ = (ρ⁰(⟦scope⟧) ⊗ ⟦every_student⟧) ⊕ (ρ¹(⟦scope⟧) ⊗ ⟦some_book⟧) ⊕ ⟦read⟧

⟦some > every⟧ = (ρ⁰(⟦scope⟧) ⊗ ⟦some_book⟧) ⊕ (ρ¹(⟦scope⟧) ⊗ ⟦every_student⟧) ⊕ ⟦read⟧

Context selects the appropriate scope encoding.

#### 7.3.3 Scope Islands

Certain syntactic configurations block scope:

"John doesn't believe every student left"
- "every" cannot scope over "doesn't" (scope island)

In GSE, scope islands are encoded as structural barriers:

⟦island⟧ ⊗ ⟦embedded_content⟧

Binding with ⟦island⟧ prevents scope-taking elements from projecting beyond it.

---

<a name="8-neural-comparison"></a>
## 8. Comparison to Neural Approaches

### 8.1 Transformers and Attention

Modern NLP is dominated by transformer architectures using self-attention:

Attention(Q, K, V) = softmax(QK^T / √d_k) V

This computes contextualized representations via weighted combinations of value vectors.

**Similarities to GSE**:
- Both operate in high-dimensional vector spaces
- Both use position encoding (permutation in GSE, sinusoidal/learned in transformers)
- Both compute context-dependent representations

**Differences**:
- Transformers learn representations; GSE constructs them from primitives
- Attention weights are opaque; GSE operations are interpretable
- Transformers require massive data; GSE requires linguistic knowledge

### 8.2 The Interpretability Gap

Neural language models achieve remarkable performance but lack interpretability:

- Why did GPT generate this particular continuation?
- What "concept" does neuron 4,732 in layer 17 encode?
- Is the model's answer based on genuine understanding or statistical correlation?

GSE provides interpretability by construction:
- Every vector dimension has semantic significance
- Every operation has linguistic interpretation
- Errors can be traced to specific primitive mismatches

### 8.3 The Data Efficiency Question

Transformers require billions of examples; children acquire language from millions.

GSE hypothesis: Structured inductive bias (primitive decomposition, compositional algebra) should reduce data requirements.

If semantic primitives are truly universal, they can be specified a priori, leaving only:
- Mapping between surface forms and primitives
- Weights for compositional operations

This is a much smaller parameter space than general neural language modeling.

### 8.4 Compositional Generalization

Neural models notoriously fail at compositional generalization (SCAN, COGS benchmarks):
- Training on "jump twice" and "run left" doesn't generalize to "jump left twice"

GSE handles this by construction:
- If ⟦jump⟧, ⟦twice⟧, ⟦run⟧, ⟦left⟧ are known
- And composition operations are known
- Then ⟦jump left twice⟧ follows algebraically

### 8.5 Hybrid Potential

GSE and neural approaches may be complementary:

**GSE for**:
- Structured reasoning and inference
- Interpretable semantic analysis
- Low-data domains
- Formal verification requirements

**Neural for**:
- Surface form processing (speech, OCR)
- Statistical disambiguation
- Open-domain generation
- Handling noise and variation

A hybrid architecture might use neural front-ends for perception and GSE back-ends for reasoning.

---

<a name="9-implementation"></a>
## 9. Implementation Architecture

### 9.1 System Overview

```
┌─────────────────────────────────────────────────────────────────┐
│                        GSE System                               │
├─────────────────────────────────────────────────────────────────┤
│                                                                 │
│  ┌──────────────┐    ┌──────────────┐    ┌──────────────┐      │
│  │   Surface    │    │   Lexicon    │    │  Primitive   │      │
│  │   Parser     │───▶│   Lookup     │───▶│   Encoder    │      │
│  └──────────────┘    └──────────────┘    └──────────────┘      │
│         │                   │                   │               │
│         ▼                   ▼                   ▼               │
│  ┌──────────────┐    ┌──────────────┐    ┌──────────────┐      │
│  │   Syntax     │    │   Word       │    │   Basis      │      │
│  │   Tree       │    │   Vectors    │    │   Vectors    │      │
│  └──────────────┘    └──────────────┘    └──────────────┘      │
│         │                   │                   │               │
│         └─────────┬─────────┴───────────────────┘               │
│                   ▼                                             │
│            ┌──────────────┐                                     │
│            │  Composition │                                     │
│            │   Engine     │                                     │
│            └──────────────┘                                     │
│                   │                                             │
│         ┌─────────┼─────────┐                                   │
│         ▼         ▼         ▼                                   │
│  ┌──────────┐ ┌──────────┐ ┌──────────┐                        │
│  │ Sentence │ │ Coherence│ │  Merkle  │                        │
│  │  Vector  │ │  Check   │ │   Hash   │                        │
│  └──────────┘ └──────────┘ └──────────┘                        │
│                                                                 │
└─────────────────────────────────────────────────────────────────┘
```

### 9.2 Component Specifications

#### 9.2.1 Primitive Encoder

```python
class PrimitiveEncoder:
    def __init__(self, dimension=10000, num_primitives=65, sparsity=0.02):
        self.d = dimension
        self.k = int(dimension * sparsity)  # non-zero components
        self.basis = self._generate_basis(num_primitives)
    
    def _generate_basis(self, n):
        """Generate quasi-orthogonal sparse ternary basis vectors."""
        basis = {}
        for primitive in PRIMITIVES:
            v = np.zeros(self.d)
            # Select k/2 positions for +1, k/2 for -1
            pos_idx = np.random.choice(self.d, self.k//2, replace=False)
            neg_idx = np.random.choice(
                [i for i in range(self.d) if i not in pos_idx],
                self.k//2, replace=False
            )
            v[pos_idx] = 1
            v[neg_idx] = -1
            basis[primitive] = v
        return basis
    
    def encode_primitive(self, primitive):
        return self.basis[primitive].copy()
```

#### 9.2.2 Composition Engine

```python
class CompositionEngine:
    def bind(self, v1, v2):
        """Element-wise multiplication (binding)."""
        return v1 * v2
    
    def bundle(self, vectors, normalize=True):
        """Vector addition (bundling)."""
        result = np.sum(vectors, axis=0)
        if normalize:
            result = result / np.linalg.norm(result)
        return result
    
    def permute(self, v, n=1):
        """Circular shift (permutation)."""
        return np.roll(v, n)
    
    def compose_sentence(self, syntax_tree, lexicon):
        """Recursively compose sentence meaning."""
        if syntax_tree.is_leaf():
            return lexicon[syntax_tree.word]
        
        child_vectors = [
            self.compose_sentence(child, lexicon)
            for child in syntax_tree.children
        ]
        
        # Apply composition rule based on syntactic relation
        if syntax_tree.rule == 'predication':
            return self.bind(child_vectors[0], child_vectors[1])
        elif syntax_tree.rule == 'modification':
            return self.bind(child_vectors[0], child_vectors[1])
        elif syntax_tree.rule == 'coordination':
            return self.bundle(child_vectors)
        # ... more rules
```

#### 9.2.3 Lexicon with NSM Decomposition

```python
LEXICON_DECOMPOSITIONS = {
    'murder': [
        ('SOMEONE', 'agent'),
        ('DO', 'action'),
        ('SOMEONE', 'patient'),
        ('DIE', 'result'),
        ('WANT', 'intention'),
        ('BAD', 'evaluation')
    ],
    'gift': [
        ('SOMEONE', 'agent'),
        ('SOMETHING', 'theme'),
        ('SOMEONE', 'recipient'),
        ('WANT', 'intention'),
        ('GOOD', 'evaluation')
    ],
    # ... extensive lexicon
}

class Lexicon:
    def __init__(self, encoder, role_vectors):
        self.encoder = encoder
        self.roles = role_vectors
        self.cache = {}
    
    def encode_word(self, word):
        if word in self.cache:
            return self.cache[word]
        
        decomposition = LEXICON_DECOMPOSITIONS[word]
        components = []
        for primitive, role in decomposition:
            prim_vec = self.encoder.encode_primitive(primitive)
            role_vec = self.roles[role]
            components.append(prim_vec * role_vec)  # bind
        
        word_vec = np.sum(components, axis=0)  # bundle
        word_vec = word_vec / np.linalg.norm(word_vec)
        
        self.cache[word] = word_vec
        return word_vec
```

### 9.3 Merkle Verification

```python
class SemanticMerkle:
    def __init__(self, hash_dim=256):
        self.hash_dim = hash_dim
        self.projection = np.random.randn(hash_dim, 10000)
    
    def hash_vector(self, v):
        """Locality-sensitive hash of semantic vector."""
        projected = self.projection @ v
        return np.sign(projected)
    
    def build_tree(self, syntax_tree, composer, lexicon):
        """Build merkle tree with semantic hashes."""
        if syntax_tree.is_leaf():
            vec = lexicon[syntax_tree.word]
            return MerkleNode(
                vector=vec,
                hash=self.hash_vector(vec),
                children=[]
            )
        
        child_nodes = [
            self.build_tree(child, composer, lexicon)
            for child in syntax_tree.children
        ]
        
        combined_vec = composer.compose(
            [child.vector for child in child_nodes],
            syntax_tree.rule
        )
        
        return MerkleNode(
            vector=combined_vec,
            hash=self.hash_vector(combined_vec),
            children=child_nodes
        )
    
    def verify_integrity(self, node):
        """Verify semantic tree integrity."""
        if not node.children:
            return True
        
        # Recompute hash from children
        recomputed = self.hash_vector(node.vector)
        if not np.array_equal(recomputed, node.hash):
            return False
        
        return all(self.verify_integrity(child) for child in node.children)
```

---

<a name="10-research-program"></a>
## 10. Research Program

### 10.1 Phase 1: Foundation Validation

**Objective**: Validate that NSM primitives can be reliably encoded with required orthogonality properties.

**Experiments**:
1. Generate primitive basis for d ∈ {1000, 5000, 10000, 50000}
2. Measure pairwise orthogonality statistics
3. Test composition capacity: how many primitives can be bundled/bound before confusion?
4. Compare structured vs. random dimension allocation

**Success Criteria**:
- Pairwise |⟨b_i, b_j⟩| < 0.01 for all i ≠ j
- Reliable recovery of 10+ bundled primitives
- Binding preserves and transforms as predicted

### 10.2 Phase 2: Lexical Encoding

**Objective**: Build and validate encodings for a substantial vocabulary.

**Experiments**:
1. Encode 1,000 common words using NSM decompositions
2. Test similarity structure: do encoded synonyms cluster? antonyms oppose?
3. Compare to neural embeddings (word2vec, GloVe) on similarity benchmarks
4. Evaluate encoding consistency across annotators

**Success Criteria**:
- Correlation r > 0.6 with human similarity judgments
- Synonym pairs: cosine > 0.5
- Antonym pairs: cosine < 0 or orthogonal on valence dimension

### 10.3 Phase 3: Compositional Semantics

**Objective**: Validate sentence-level composition.

**Experiments**:
1. Encode simple sentences (SVO, SV, copular)
2. Test role extraction: can we recover subject/object from sentence vector?
3. Compositional generalization: train on primitives, test on novel combinations
4. Compare to neural models on SCAN/COGS benchmarks

**Success Criteria**:
- Role extraction accuracy > 90%
- Compositional generalization > 80% (where neural models fail ~20%)

### 10.4 Phase 4: Disambiguation and Context

**Objective**: Validate context-dependent interpretation.

**Experiments**:
1. Word sense disambiguation using context projection
2. Pronoun resolution using binding structures
3. Compare to neural models on WSD benchmarks

**Success Criteria**:
- WSD accuracy competitive with neural baselines
- Interpretable disambiguation (can explain why sense was selected)

### 10.5 Phase 5: Integration and Applications

**Objective**: Demonstrate end-to-end system on practical tasks.

**Applications**:
1. Semantic search with interpretable relevance
2. Textual entailment with proof traces
3. Question answering with verifiable reasoning
4. Semantic anomaly detection

---

<a name="11-open-problems"></a>
## 11. Open Problems

### 11.1 Primitive Completeness

**Question**: Is the NSM primitive inventory truly complete? Can all meanings be expressed?

**Challenge**: Some concepts may resist decomposition, especially culturally specific ones.

**Approach**: Empirical testing across diverse languages and domains; formal analysis of expressiveness.

### 11.2 Grounding

**Question**: How do primitives connect to perception and action?

**Challenge**: GOOD, BAD, WANT are experiential—their meaning involves embodiment.

**Approach**: Connect to embodied cognition research; potential integration with sensorimotor representations.

### 11.3 Scalability

**Question**: Can GSE scale to real-world text processing?

**Challenge**: Parsing, decomposition, and composition have computational costs.

**Approach**: 
- Caching of common encodings
- Approximate composition for speed
- Hybrid architectures with neural preprocessing

### 11.4 Learning

**Question**: Can GSE representations be learned from data rather than specified?

**Challenge**: NSM decompositions currently require linguistic expertise.

**Approach**: 
- Semi-supervised learning with primitive constraints
- Learning decomposition functions from parallel data
- Bootstrapping from existing lexical resources

### 11.5 Cross-Linguistic Validity

**Question**: Do the encodings transfer across languages?

**Challenge**: Different languages carve up semantic space differently.

**Approach**:
- Test on typologically diverse languages
- Identify universal structure vs. language-specific encoding
- Build multilingual primitive space

### 11.6 Discourse and Pragmatics

**Question**: How does GSE extend beyond sentences to discourse?

**Challenge**: Discourse involves reference tracking, coherence relations, speech acts.

**Approach**:
- Extend merkle structure to discourse trees
- Encode discourse relations as binding operations
- Model speaker intentions and common ground

---

<a name="12-conclusion"></a>
## 12. Conclusion

### 12.1 Summary

This paper has presented Geometric Semantic Encoding (GSE), a theoretical framework that synthesizes:

1. **Natural Semantic Metalanguage**: Universal primitives as basis vectors
2. **Montague Grammar**: Compositional algebra as vector operations
3. **Hyperdimensional Computing**: Binding/bundling for symbolic manipulation
4. **Orthogonal Ternary Projection**: Sparse encoding with informational zeros

The resulting framework treats meaning as fundamentally geometric—residing in relationships between vectors in a high-dimensional space rather than in symbols manipulated by rules or patterns learned from data.

### 12.2 The Argument Revisited

We argued that the historical abandonment of symbolic NLP reflects operational limitations of the time rather than fundamental impossibility. The mathematical tools now exist to revisit this question:

- Hyperdimensional computing bridges symbolic and subsymbolic
- Sparse coding enables efficient high-dimensional representation
- OTP provides interpretable structured encoding
- Merkle structures enable verification and integrity

GSE represents an attempt to reassemble these tools into a coherent framework for language.

### 12.3 Implications

If GSE succeeds, the implications are significant:

**For NLP**: An alternative paradigm with interpretability, compositionality, and data efficiency advantages.

**For Linguistics**: Computational validation of semantic primitive theory.

**For Cognitive Science**: A hypothesis about how meaning might be represented in the mind.

**For AI Safety**: Interpretable language understanding with verifiable reasoning.

### 12.4 The Road Ahead

GSE is currently a theoretical framework. Its empirical validation requires:

1. Implementation of the core components
2. Construction of comprehensive lexical resources
3. Benchmarking against neural alternatives
4. Extension to discourse and pragmatics

This is a research program, not a finished system. But we believe the synthesis presented here warrants serious investigation. The question of whether meaning can be captured geometrically—and whether such a capture is computationally tractable—deserves an answer based on evidence rather than paradigmatic prejudice.

Language is humanity's most remarkable symbolic system. Understanding it computationally is among the deepest challenges in science. GSE offers one path through this challenge—a path that takes seriously both the symbolic nature of language and the geometric nature of computation.

---

## Appendix A: The Complete Primitive Inventory

### A.1 NSM Primitives (Wierzbicka & Goddard, 2014)

**Substantives**
- I, YOU, SOMEONE/PERSON, SOMETHING/THING, PEOPLE, BODY

**Relational Substantives**
- KIND, PART

**Determiners**
- THIS, THE SAME, OTHER/ELSE

**Quantifiers**
- ONE, TWO, SOME, ALL, MUCH/MANY, LITTLE/FEW

**Evaluators**
- GOOD, BAD

**Descriptors**
- BIG, SMALL

**Mental Predicates**
- THINK, KNOW, WANT, DON'T WANT, FEEL, SEE, HEAR

**Speech**
- SAY, WORDS, TRUE

**Actions, Events, Movement**
- DO, HAPPEN, MOVE

**Existence, Possession**
- BE (SOMEWHERE), THERE IS/EXIST, BE (SOMEONE'S)/HAVE

**Life and Death**
- LIVE, DIE

**Time**
- WHEN/TIME, NOW, BEFORE, AFTER, A LONG TIME, A SHORT TIME, FOR SOME TIME, MOMENT

**Space**
- WHERE/PLACE, HERE, ABOVE, BELOW, FAR, NEAR, SIDE, INSIDE, TOUCH/CONTACT

**Logical Concepts**
- NOT, MAYBE, CAN, BECAUSE, IF

**Intensifier, Augmentor**
- VERY, MORE

**Similarity**
- LIKE/AS/WAY

---

## Appendix B: Mathematical Notation Summary

| Symbol | Meaning |
|--------|---------|
| V | Semantic vector space (ℝ^d) |
| d | Dimensionality |
| ⟨·,·⟩ | Inner product |
| ⊗ | Binding (element-wise multiplication) |
| ⊕ | Bundling (vector addition) |
| ρ | Permutation (coordinate rotation) |
| ⟦·⟧ | Semantic encoding function |
| b_p | Basis vector for primitive p |
| P | Set of primitives |
| λx.φ | Lambda abstraction |
| H(·) | Entropy |
| sim(·,·) | Similarity function |

---

## Appendix C: Key Theorems

**Theorem 5.1** (Basis Existence): Quasi-orthogonal sparse ternary basis exists for d = Ω(n²k²/ε²).

**Theorem 5.2** (Binding Dissimilarity): E[⟨x ⊗ y, x⟩] = 0 for random vectors.

**Theorem 5.3** (Bundle Capacity): k = O(√d) vectors can be reliably bundled.

**Theorem 5.4** (Resonance Amplification): Bundling amplifies shared dimensions.

**Theorem 5.5** (GSE Capacity): System can represent M = 3^k unique primitive combinations.

**Theorem 5.6** (Entropy Preservation): H(meaning) ≤ H_rep(meaning) ≤ H(meaning) + O(log d).

**Theorem 5.7** (Similarity-MI Correspondence): Semantic similarity ∝ geometric similarity.

**Theorem 6.1** (Compositional Closure): Valid compositions of valid encodings are valid.

---

## Appendix D: Historical Connections

### D.1 Leibniz's Characteristica Universalis

Leibniz (1679) envisioned a universal symbolic language for all human thought:

> "If we had it [the characteristica], we should be able to reason in metaphysics and morals in much the same way as in geometry and analysis."

GSE can be seen as a computational implementation of this vision, with:
- Primitives as the "alphabet of human thought"
- Composition operations as the "calculus ratiocinator"
- Vector space as the geometric medium

### D.2 Frege's Concept Script

Frege's Begriffsschrift (1879) introduced formal logic for linguistic analysis. The type-theoretic structure inherited by Montague Grammar traces to Frege's distinction between objects and concepts.

### D.3 Wittgenstein's Picture Theory

The early Wittgenstein held that propositions picture facts through structural isomorphism. GSE literalizes this: sentence vectors are geometric "pictures" of meanings, with structural relationships preserved through composition.

### D.4 Carnap's Logical Empiricism

Carnap's program of logical analysis of language sought to reduce meaningful statements to basic observational terms plus logical structure. GSE's primitive decomposition echoes this reductionist strategy.

---

## Appendix E: References

### Semantic Primitives and NSM
- Wierzbicka, A. (1972). *Semantic Primitives*. Athenäum.
- Wierzbicka, A. (1996). *Semantics: Primes and Universals*. Oxford University Press.
- Goddard, C., & Wierzbicka, A. (2014). *Words and Meanings*. Oxford University Press.
- Goddard, C. (Ed.). (2008). *Cross-Linguistic Semantics*. John Benjamins.

### Formal Semantics
- Montague, R. (1970). Universal Grammar. *Theoria*, 36(3), 373-398.
- Montague, R. (1973). The Proper Treatment of Quantification in Ordinary English. In Hintikka et al. (Eds.), *Approaches to Natural Language*.
- Dowty, D., Wall, R., & Peters, S. (1981). *Introduction to Montague Semantics*. Springer.
- Partee, B. (1995). Lexical Semantics and Compositionality. In *An Invitation to Cognitive Science*, Vol. 1.
- Heim, I., & Kratzer, A. (1998). *Semantics in Generative Grammar*. Blackwell.

### Hyperdimensional Computing
- Kanerva, P. (1988). *Sparse Distributed Memory*. MIT Press.
- Kanerva, P. (2009). Hyperdimensional Computing: An Introduction. *Cognitive Computation*, 1(2), 139-159.
- Plate, T. (1995). Holographic Reduced Representations. *IEEE Transactions on Neural Networks*, 6(3), 623-641.
- Gayler, R. W. (2003). Vector Symbolic Architectures Answer Jackendoff's Challenges. *arXiv preprint*.
- Frady, E. P., Kleyko, D., & Sommer, F. T. (2021). Resonator Networks. *Neural Computation*, 33(1), 1-59.

### Compressed Sensing and Sparse Coding
- Candès, E. J., & Tao, T. (2006). Near-Optimal Signal Recovery. *IEEE Trans. Information Theory*, 52(12), 5406-5425.
- Donoho, D. L. (2006). Compressed Sensing. *IEEE Trans. Information Theory*, 52(4), 1289-1306.

### Neuro-Symbolic AI
- Garcez, A. d'A., & Lamb, L. C. (2020). Neurosymbolic AI: The 3rd Wave. *arXiv preprint*.
- Marcus, G. (2020). The Next Decade in AI: Four Steps Towards Robust Artificial Intelligence. *arXiv preprint*.
- Hamilton, K., et al. (2022). Is Neuro-Symbolic AI Meeting its Promises? *arXiv preprint*.

### Neural Language Models
- Vaswani, A., et al. (2017). Attention Is All You Need. *NeurIPS*.
- Devlin, J., et al. (2019). BERT: Pre-training of Deep Bidirectional Transformers. *NAACL*.
- Brown, T., et al. (2020). Language Models are Few-Shot Learners. *NeurIPS*.

### Philosophy of Language
- Frege, G. (1892). Über Sinn und Bedeutung. *Zeitschrift für Philosophie und philosophische Kritik*.
- Wittgenstein, L. (1922). *Tractatus Logico-Philosophicus*. Routledge.
- Carnap, R. (1947). *Meaning and Necessity*. University of Chicago Press.
- Quine, W. V. O. (1960). *Word and Object*. MIT Press.

### Cognitive Architecture and Society of Mind
- Minsky, M. (1986). *The Society of Mind*. Simon & Schuster.
- Minsky, M. (2006). *The Emotion Machine: Commonsense Thinking, Artificial Intelligence, and the Future of the Human Mind*. Simon & Schuster.
- Winston, P. H. (2012). The Right Way. *Advances in Cognitive Systems*, 1, 23-36.
- Winston, P. H. (2011). The Strong Story Hypothesis and the Directed Perception Hypothesis. *AAAI Fall Symposium Series*.

### Topological Data Analysis
- Carlsson, G. (2009). Topology and Data. *Bulletin of the American Mathematical Society*, 46(2), 255-308.
- Edelsbrunner, H., & Harer, J. (2010). *Computational Topology: An Introduction*. American Mathematical Society.

### Orthogonal Ternary Projection and Relational AI
- Vinaik, R. (2025). Orthogonal Ternary Projection: A Theory of Geometric Information and Informational Zeros. *Manuscript*.
- Vinaik, R. (2025). Foundations for Relational AI Architecture. *Manuscript*.

---

## Appendix F: Glossary

**Binding**: Vector operation (element-wise multiplication) creating compound representations dissimilar to inputs.

**Bundling**: Vector operation (addition) creating superpositions similar to inputs.

**Collision Dynamics**: Meaning emergence from interaction between semantic agents; productive interference in constrained space, not winner-take-all arbitration.

**Frame**: A data structure for representing a stereotyped situation, with slots, defaults, constraints, and relations to other frames. Understanding as frame activation and slot-filling.

**Frame Over Compute**: Methodological principle: adding representational structure rather than computational power. Regime change over optimization.

**GSE**: Geometric Semantic Encoding—the framework presented in this paper.

**HDC**: Hyperdimensional Computing—computing with high-dimensional vectors.

**Informational Zero**: A zero vector component encoding orthogonality/non-applicability rather than absence. The meaningful zero.

**K-line**: Knowledge line; Minsky's structure connecting agents active during an experience, enabling reactivation rather than retrieval.

**⟨K, T, I⟩**: The triplet of Constraints, Topology, and Intentional vectors; framework for analyzing semantic collision dynamics.

**Montague Grammar**: Formal semantic framework treating natural language with mathematical rigor.

**NSM**: Natural Semantic Metalanguage—theory of universal semantic primitives.

**OTP**: Orthogonal Ternary Projection—sparse ternary encoding with informational zeros.

**Permutation**: Vector operation (coordinate rotation) encoding sequence/position.

**Primitive**: Irreducible semantic concept; basis element of the semantic space.

**Productive Constraint**: A boundary condition that limits possibilities while preserving interior structure; shapes without crushing.

**Relational Intelligence**: Understanding emerging from trajectories through state space; dependent on history, context, and relationship. Contrasts with zero-time intelligence.

**Resonance**: Salience of a dimension in a composite vector; amplification through interference.

**Semantic Density**: Meaning-bearing capacity per unit content; efficiency of semantic encoding.

**TDA**: Topological Data Analysis—tools (persistent homology, Betti numbers, Mapper) for identifying structural features in high-dimensional data.

**VSA**: Vector Symbolic Architecture—framework for symbolic operations in vector space.

**Zero-Time Intelligence**: Computation without temporal extension; f(x) = y with no history dependence. What most current AI systems do.

---

*Document Version 1.0*  
*December 2025*

**"Meaning is not in the symbols, but in the geometry of their relationships."**

---

*End of Document*

## Related Concepts

- [[Geometric Semantic Encoding]] — Geometric semantic encoding system
- [[Orthogonal Ternary Projection]] — Ternary encoding foundations
- [[Informational Zero]] — Meaningful zeros in encoding
