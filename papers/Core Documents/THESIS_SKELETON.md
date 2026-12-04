---
tags: [paper, reference]
type: reference
stream: semantic-ai
concepts: [Orthogonal Ternary Projection, Geometric Semantic Encoding, relational-ai, Society of Mind]
---

# Geometric Semantic Computing: Orthogonal Ternary Projection and the Architecture of Situated Intelligence

## A Thesis on the Intersection of Vector Symbolic Architectures, Data Geometry, and Cognitive Architecture

**Author**: Rohan Vinaik  
**Status**: Thesis Skeleton (January 2026)

---

## Thesis Statement

This work establishes a novel paradigm at the intersection of **Vector Symbolic Architectures (VSAs)**, **data geometry**, and **cognitive architecture theory**, demonstrating that:

1. **Orthogonal Ternary Projection (OTP)** provides a mathematically rigorous foundation for encoding information in geometric relationships rather than symbolic identities, with "informational zeros" carrying positive semantic content through structural absence
2. **Geometric Semantic Encoding (GSE)** operationalizes this theory as a semantic compiler that transforms natural language into computable representations grounded in cognitive primitives
3. **The four-layer Relational AI architecture** implements a genuine (if modest) artificial intelligence through constraint-navigating agents organized as a Society of Mind
4. These components together constitute a novel approach to situated, domain-specific computing that leverages symbolic/rule-based encoding without brittleness

---

# PART I: THEORETICAL FOUNDATIONS

## Chapter 1: Introduction and Positioning

### 1.1 The Problem Space
- The tension between symbolic AI (brittle, interpretable) and connectionist AI (flexible, opaque)
- The "fuzzy constraint" desideratum: need symbolic precision without symbolic brittleness
- Why distributional semantics (Word2Vec, transformers) cannot provide compositional, truth-evaluable representations

### 1.2 The Claim
- Information is fundamentally **relational**, encoded in geometric relationships rather than symbolic identities
- A ternary alphabet {-1, 0, +1} with **typed zeros** is minimal and sufficient for orthogonal semantic decomposition
- Intelligence is not computation but **navigation through constraint fields by situated agents**

### 1.3 Taxonomic Positioning
- **Primary field**: Vector Symbolic Architectures / Hyperdimensional Computing
- **Secondary fields**: Information theory, cognitive architecture, computational semantics
- **Tertiary connections**: Three-valued logic, compressed sensing, Hadamard matrix theory, Kuramoto dynamics

### 1.4 Relationship to Existing VSA Taxonomy

| Architecture | Vector Space | Binding | Self-Inverse | Sparsity | Key Property |
|-------------|--------------|---------|--------------|----------|--------------|
| HRR | Real ℝ^D | Circular convolution | No | Dense | Capacity preservation |
| BSC | Binary {0,1}^D | XOR | Yes | Dense | Hardware efficiency |
| MAP | Bipolar {-1,+1}^D | Hadamard | Yes | Dense | Self-inverse binding |
| BSDC | Sparse binary | CDT | No | ~2% sparse | Biological plausibility |
| **OTP/GSE** | **Ternary {-1,0,+1}^D** | **Hadamard** | **Yes** | **Structured sparse** | **Exact orthogonality, typed zeros** |

---

## Chapter 2: Orthogonal Ternary Projection Theory

### 2.1 The Informational Zero
- **Core innovation**: Zeros as typed semantic placeholders, not absence
- Theorem: Observing E₁(s) = 0 provides exactly 1 bit of information through definitive exclusion
- Three views of zero: arithmetic (orthogonality marker), logic (inapplicable), information (confident exclusion)
- Connection to three-valued logic (Kleene, Łukasiewicz) but with **geometric interpretation**

### 2.2 Minimal Alphabet Theorem
- **Theorem 3.1**: Ternary {-1, 0, +1} is minimal for:
  - Orthogonal decomposition (multiple independent measurements)
  - Signed discrimination (positive vs. negative response)
  - Transparency (non-applicability marker)
- Proof: Binary cannot distinguish "negative response" from "transparent"; quaternary+ is redundant

### 2.3 The Monty Hall Effect Under Compositional Bias
- **Theorem 5.1**: In OTP systems with compositional bias, minority channels provide higher SNR than majority channels
- Computational strategy: Query channels in order of increasing expected load
- Progressive revelation through elimination is more powerful than direct selection
- **Novel contribution**: No prior literature on exploiting channel load ordering in ternary projection systems

### 2.4 Capacity Preservation
- **Theorem 6.1**: OTP achieves Shannon capacity H(X) = log₂(M) bits for M symbols
- Structured sparsity does not waste capacity—it enables orthogonality
- Information efficiency: 1 bit per dimension optimal utilization

### 2.5 Connection to Established Theory
- **Hadamard matrices** (1893): OTP uses sparse Hadamard for exact orthogonality, not approximate
- **Walsh-Hadamard codes**: Shared orthogonal structure, OTP prioritizes sparsity over spreading
- **Bloom filters**: Shared "zeros are informative" insight; OTP has no false positives
- **Compressed sensing**: Shared sparsity exploitation; OTP for finite alphabets with structure

### 2.6 Divergence from Standard VSA Paradigm
- Standard VSAs work because random high-D vectors are **approximately** orthogonal
- OTP enforces **exact** orthogonality through Hadamard structure
- Trade-off accepted: reduced superposition capacity for guaranteed discrimination
- Positions OTP as complementary to (not replacing) standard VSAs

---

## Chapter 3: Information-Theoretic Foundations

### 3.1 Observer-Conditioned Determinism
- Classical but observer-dependent, deterministic yet contextual
- Different measurement channels (lenses) observe different projections of same underlying state
- Bridge between classical determinism and quantum-like observer dependence without quantum mechanics

### 3.2 Relational Information Theory
- Information emerges from correlations between observers and systems
- Not intrinsic property of symbols but relational property of measurement
- Connects to Rovelli's relational quantum mechanics (1996) as conceptual parallel

### 3.3 Progressive Revelation and Entropy
- **Theorem 10.1**: Entropy decreases monotonically as observer makes more channel measurements
- **Theorem 12.1**: All OTP channels commute—measurement order doesn't affect final outcome
- Sequential measurements compound filtering effect

### 3.4 Complementary Sparsity
- **Theorem 8.1**: In any OTP system, at least one channel has load < 0.5
- System automatically adapts to data statistics without explicit conditioning
- Creates natural advantage for rare categories (minority channel SNR advantage)

---

# PART II: GROUNDED SEMANTIC ENCODING (GSE)

## Chapter 4: GSE as Semantic Compiler

### 4.1 Architecture Overview
- **Vector dimension**: 8,192
- **Semantic banks**: 8 (1,024 dimensions each)
- **Primitives**: 73 word-scale + 24 sentence-scale (NSM-derived)
- **Compositional operators**: 10
- **Learnable parameters**: 0

### 4.2 Grounding in Natural Semantic Metalanguage (NSM)
- Wierzbicka/Goddard NSM primes as cognitive primitives
- 73 primes organized into 8 banks: SUBSTANTIVES, QUANTITY, EVALUATORS, MENTAL, ACTION, TEMPORAL, SPATIAL, LOGICAL
- Primitives have existence proof: translatable across all known human languages

### 4.3 Two-Layer Output Architecture
- **Layer 1**: HDC vector (8192-dim sparse ternary)
- **Layer 2**: OperationTrace (operators, arguments, relations)
- Separation of semantic content from logical structure
- High HDC cosine does NOT imply logical equivalence (argument swap detection)

### 4.4 Compositional Operators
- COMP_THAN (set difference), COMP_AS (bind equality), COMP_HOW (degree query)
- COMP_WHAT (type query), COMP_JUST (cardinality lower), COMP_ONLY (set restrict)
- COMP_EVEN (scalar extreme), COMP_BUT (contrast), COMP_SO (consequence), COMP_BECAUSE (causal source)
- 100% detection rate in validation

### 4.5 Validation Results
- **Truth evaluation**: 100% accuracy on evaluated sentences
- **Structural inference**: 100% accuracy on basic entailment patterns
- **Operator detection**: 10/10 compositional operators working
- **Antonym negative rate**: 50% (vs 0% for all distributional baselines)
- **Emergent antonymy**: Mean cosine -0.093 for antonyms (distributional: ~+0.3)

### 4.6 Positioning Against Distributional Models
- GSE is NOT competing on SimLex-999 / WordSim-353 correlation
- Different properties measured: primitive decomposition vs. co-occurrence
- GSE unique capability: exact orthogonality, truth-conditional evaluation, interpretable representations

---

## Chapter 5: The 8-Bank Semantic Architecture

### 5.1 Bank Organization

| Bank | Index | Dimensions | Semantic Domain |
|------|-------|------------|-----------------|
| SUBSTANTIVES | 0 | 0-1023 | Entities, existence, types |
| QUANTITY | 1 | 1024-2047 | Numbers, amounts, cardinality |
| EVALUATORS | 2 | 2048-3071 | Good/bad, big/small, qualities |
| MENTAL | 3 | 3072-4095 | Think, know, feel, want |
| ACTION | 4 | 4096-5119 | Do, happen, move, change |
| TEMPORAL | 5 | 5120-6143 | Before, after, duration |
| SPATIAL | 6 | 6144-7167 | Where, above, inside, near |
| LOGICAL | 7 | 7168-8191 | If, because, can, maybe |

### 5.2 Novel Contribution: Semantic Bank Organization
- Literature review finding: "no direct literature precedent" for multi-bank VSA memory with categorical knowledge
- Hierarchical semantic memory (Collins & Quillian) exists; parallel banks with VSA representations is novel
- Banks enable routing: MENTAL > 0.3 triggers narrative network, TEMPORAL > 0.3 triggers temporal network

### 5.3 Hadamard Orthogonality Within and Across Banks
- All non-bipolar primitive pairs: cos = 0.0 exactly
- All cross-bank pairs: cos = 0.0 exactly
- Bipolar (antonym) pairs: cos = -1.0 exactly
- This exact orthogonality enables clean OTP semantics

---

## Chapter 6: Sparse Wikipedia World Ontology

### 6.1 The Grounding Problem
- GSE's lexicon has finite coverage; OOV terms degrade confidence
- Solution: Multi-dimensional position encoding for unknown entities

### 6.2 Ranganathan-Inspired Faceted Classification
- 5 orthogonal dimension trees: SPATIAL, TEMPORAL, TAXONOMIC, SCALE, DOMAIN
- Each entity has independent positions on each tree
- EPA (Evaluation/Potency/Activity) semantic differential values

### 6.3 System Specifications
- **Total entities**: 249,933
- **Semantic anchors**: 1,517,789
- **Unique anchor labels**: 42,047
- **Anchor reuse factor**: 36.1x
- **Lookup time**: 0.05-0.1ms

### 6.4 Spreading Activation Through Relational Network
- Entity links from ConceptNet and Wikipedia
- Activation spreads to boost relevant semantic banks
- "Einstein" → Physics → MENTAL bank boost; Germany → SPATIAL bank boost

---

# PART III: RELATIONAL AI ARCHITECTURE

## Chapter 7: Four-Layer Cognitive Architecture

### 7.1 Architecture Overview

| Layer | Function | Implementation |
|-------|----------|----------------|
| Surface | Human↔System translation | Claude as translator (mouth, not mind) |
| Layer 2 | Society of Mind orchestration | 8 mutually-teaching Hebbian networks |
| Layer 1 | Mathematical operations | Hopfield, Kuramoto, precision fusion, set-theoretic |
| Layer 0 | Grounded encoding | GSE v2.1 (Hadamard-OTP) |

### 7.2 The ⟨K, T, I⟩ Framework
- **K** (Constraints): What rules govern the domain?
- **T** (Topology): What's the structure of the problem space?
- **I** (Intention): What does the agent want to achieve?
- Intelligence as navigation through constraint fields by situated agents

### 7.3 Layer 1: Math Agents
- **Precision-Weighted Bayesian Fusion**: E[θ] = Σαᵢsᵢ
- **Hopfield Attractors**: E = -½Σwᵢⱼsᵢsⱼ (K-line memory)
- **Kuramoto Synchronization**: θ̇ᵢ = ωᵢ + (K/N)Σⱼsin(θⱼ-θᵢ)
- **Set-theoretic reasoning**: THAN, HOW, BECAUSE operators

### 7.4 Layer 2: Society of Mind Implementation
- 8 networks: Temporal, Spatial, Fidelity, CrossDim, Censor, KLine, Sequence, Narrative
- Kuramoto synchronization for coherence emergence
- Mutual teaching between networks (Hebbian learning)
- Novel contribution: First computational SoM with VSA communication

### 7.5 Connection to Minsky's Society of Mind
- Literature finding: "essentially nonexistent" computational SoM implementations despite 40 years of philosophical influence
- Relational AI implements: heterogeneous agents, K-line memory traces, multi-level coordination
- K-lines as Hopfield attractors: energy minima are memory states

---

## Chapter 8: The Kuramoto-Hopfield-VSA Integration

### 8.1 Emerging Research Frontier
- AKOrN (ICLR 2025): neurons as rotating vectors with Kuramoto dynamics
- Higher-order Kuramoto-Hopfield hybrids (Nagerl & Berloff, July 2025): superlinear memory capacity
- von der Malsburg temporal correlation hypothesis: binding through synchronized firing

### 8.2 Relational AI's Contribution
- GSE provides structured input to Kuramoto-Hopfield dynamics
- Semantic banks provide natural oscillator groupings
- sync_order metric (Kuramoto order parameter) indicates cognitive coherence
- First system combining: GSE encoding → Hopfield attractors → Kuramoto synchronization → SoM orchestration

### 8.3 Validation: First Query
- Query: "Is a rock more alive than a Roomba?"
- Result: MENTAL bank dominant (0.79), sync_order 0.994, all 8 networks active
- Epistemic humility: Returned "unknown attribute: alive" rather than confabulating
- Genuine constraint navigation, not simulation

---

# PART IV: APPLICATIONS AND EXTENSIONS

## Chapter 9: Holographic Answer Space for Visual Reasoning

### 9.1 Application to ARC Tasks
- Abstraction and Reasoning Corpus: visual reasoning requiring genuine abstraction
- Problem: 485 primitives × up to 130 transformations = intractable search
- Solution: Holographic Answer Space transforms O(n^k) search to O(k log n) descent

### 9.2 Elimination Over Selection
- Core insight: Easier to confidently eliminate impossibilities than directly identify solutions
- Zero in Bank 4 (COLOR) → eliminate ~60 color primitives
- Progressive revelation through OTP's informational zeros

### 9.3 Multi-Scale Encoding
- 4 hierarchical levels: CELL, OBJECT, REGION, GRID
- 5 lenses: GEOMETRY, COLOR, TOPOLOGY, RELATIONSHIP, TRANSFORMATION
- Transformation signal IS the encoding, not grid appearance

### 9.4 Learning Networks Integration
- Dreaming system with synthetic corruption pairs
- Antibody registry for failed approaches
- Two-tiered decay: performance-based exponential + time-based linear

---

## Chapter 10: Computational Semantics for Philosophical Analysis

### 10.1 Extension Beyond Language
- Claim: Same geometric/algebraic formalism applies to traditionally "soft" domains
- Political philosophy, ethics, rhetoric, institutional analysis

### 10.2 Form vs. Spirit Distinction
- Institutions have formal properties (convenes, votes) and functional properties (constrains behavior, legitimizes)
- "Zombie institutions": form persists while spirit dies
- Measurable: Does institution exert friction on actor behavior?

### 10.3 Semantically Pregnant Silence
- Pure silence carries high information when speech is expected
- Empty formalism carries zero/negative information (orthogonal to event)
- Information-theoretic formulation: I(response | event) = log P(response) - log P(response | event)

### 10.4 Self-Performing Rhetoric
- Phrase P is self-performing if: (1) P makes claim about rhetoric/meaning, (2) P's formal properties exemplify claim, (3) Recognition reinforces conviction
- "Propaganda of the deed," "The medium is the message," "God is dead"
- Amenable to formal characterization

### 10.5 Domain-Agnostic Layer 1
- Hypothesis: Same mathematical operations work across domain-specific Layer 0 encodings
- Proteins, music theory, chemistry, institutional analysis as candidate domains
- If true: massive efficiency through separation of operations from content

---

# PART V: NOVELTY ANALYSIS AND CONTRIBUTION

## Chapter 11: Novel Contributions vs. Established Work

### 11.1 Genuinely Novel Theoretical Contributions

| Contribution | Evidence of Novelty |
|--------------|---------------------|
| **Informational Zero** as first-class semantic primitive | No prior systematic treatment of typed zeros with positive semantic content |
| **Monty Hall Effect** under compositional bias | No prior work on channel load ordering in ternary projection |
| **Multi-bank semantic encoding** with VSAs | Literature review: "no direct literature precedent" |
| **Society of Mind computational implementation** | Literature review: "essentially nonexistent" despite 40 years |
| **K-lines as Hopfield attractors** in cognitive architecture | No prior implementation of Minsky's K-lines with VSA memory |
| **Kuramoto-Hopfield-VSA integration** | Very recent frontier (2024-2025), this is among first implementations |

### 11.2 Valuable Integrations of Existing Work
- Hadamard matrices for orthogonal encoding (Hadamard 1893)
- NSM primes as cognitive primitives (Wierzbicka, Goddard)
- High-dimensional blessing of near-orthogonality (Kanerva 2009)
- Kuramoto synchronization (well-established dynamical systems theory)
- Hopfield networks (1982) and modern extensions (Krotov & Hopfield 2016)

### 11.3 Key Differentiators from Existing VSA Work

| Property | Standard VSAs | This Work |
|----------|--------------|-----------|
| Orthogonality | Approximate (probabilistic) | Exact (Hadamard) |
| Zeros | Absence/noise | Typed semantic placeholders |
| Architecture | Single-layer encoding | Four-layer cognitive architecture |
| Memory | Associative retrieval | Society of Mind orchestration |
| Output | Similarity scores | Truth-evaluable structures |

---

## Chapter 12: Limitations and Future Work

### 12.1 Current Limitations
- GSE lexicon coverage: 18,622 lexemes; requires Sparse Wiki for OOV
- Semantic canonicalization: 33% equivalence rate for structural paraphrases
- Presupposition detection: 75% (not 100%)
- Comparison attributes: Must be pre-defined; cannot reason about novel attributes

### 12.2 Open Theoretical Questions
- Capacity bounds under exact orthogonality vs. approximate orthogonality
- Noise robustness characterization compared to probabilistic systems
- Learning optimal semantic partitions from data (currently hand-designed banks)
- Connection to attention mechanisms (Ramsauer et al. 2020 Hopfield-attention equivalence)

### 12.3 Future Directions
- Aggressive distillation of Layer 1 operations
- Cross-domain transfer validation (language → proteins)
- Full passive layer (SenseOrgan integration for situated context)
- Multi-step inference chains

---

## Chapter 13: Conclusion

### 13.1 Summary of Claims
1. OTP provides mathematically rigorous foundation where zeros carry positive semantic content
2. GSE operationalizes OTP as semantic compiler with 0 learnable parameters
3. Four-layer architecture implements genuine (modest) constraint-navigating intelligence
4. System achieves 100% truth evaluation, 100% structural inference on controlled tests
5. Multiple novel contributions to VSA, cognitive architecture, and computational semantics fields

### 13.2 Philosophical Implications
- Intelligence is relational, not computational: navigation through constraint fields
- Information is geometric, not symbolic: encoded in relationships between concepts
- The "two cultures" divide between hard and soft domains is methodological limitation, not ontological fact
- Modest genuine intelligence is achievable without scaling; "the world's least impressive AGI" is still AGI

### 13.3 Final Statement

> "Information is not in the symbols, but in the geometry of their relationships and the perspectives through which we observe them."

This work demonstrates that a principled approach to geometric semantic encoding, combined with cognitive architecture theory and dynamical systems mathematics, can produce systems that genuinely navigate constraint fields—even if only modestly. The path to artificial general intelligence may lie not in scaling statistical pattern matchers, but in building systems that, like rocks participating in thermodynamics and Roombas navigating space, genuinely participate in the semantic constraint fields they encode.

---

# APPENDICES

## Appendix A: Key Equations

| Concept | Equation | Source |
|---------|----------|--------|
| Hadamard orthogonality | H·H^T = n·I | Matrix theory |
| Bipolar encoding | cos(v₁, v₂) = -1.0 | OTP construction |
| Kuramoto sync | θ̇ᵢ = ωᵢ + (K/N)Σⱼsin(θⱼ-θᵢ) | Dynamical systems |
| Hopfield energy | E = -½Σwᵢⱼsᵢsⱼ | Hopfield 1982 |
| Precision fusion | E[θ] = Σ(precᵢ/Σprec)×sᵢ | Bayesian inference |
| Order parameter | r = \|N⁻¹Σⱼexp(iθⱼ)\| | Kuramoto theory |
| Zero information | I(s\|E₁=0) = log₂(M/(M-k)) | Information theory |
| Minority SNR | SNR ∝ 1/√(sparsity) | OTP theory |

## Appendix B: System Specifications

| Component | Specification |
|-----------|--------------|
| GSE dimensions | 8,192 |
| Semantic banks | 8 × 1,024 |
| NSM primitives | 73 word-scale + 24 sentence-scale |
| Compositional operators | 10 |
| Learnable parameters | 0 |
| Sparse Wiki entities | 249,933 |
| Sparse Wiki anchors | 1,517,789 |
| Society networks | 8 |

## Appendix C: Key Literature References

### Foundational VSA
- Plate (1995): Holographic Reduced Representations
- Kanerva (1996): Binary Spatter Codes
- Gayler (1998): Multiply-Add-Permute
- Kleyko et al. (2023): Comprehensive VSA surveys

### Cognitive Architecture
- Minsky (1986): Society of Mind
- Minsky (1980): K-lines
- Winston: Narrative comprehension thesis

### Mathematical Foundations
- Hadamard (1893): Orthogonal matrices
- Hopfield (1982): Associative memory
- Kuramoto: Synchronization theory
- Shannon (1948): Information theory

### Recent Advances
- Frady et al. (2020): Resonator networks
- Hersche et al. (2023): NVSA
- Ramsauer et al. (2020): Hopfield-attention equivalence
- Shaw et al. (2025): Category-theoretic VSA foundations
- Nagerl & Berloff (2025): Higher-order Kuramoto-Hopfield

### Linguistic Foundations
- Wierzbicka/Goddard: Natural Semantic Metalanguage
- Kleene (1938): Three-valued logic

---

*Thesis Skeleton v1.0 — January 2026*
*For expansion into complete thesis document*

## Related Concepts

- [[Orthogonal Ternary Projection]] — Ternary encoding theory
- [[Geometric Semantic Encoding]] — Geometric semantic encoding
- [[relational-ai]] — Relational AI system architecture
- [[Society of Mind]] — Multi-agent cognitive architecture
