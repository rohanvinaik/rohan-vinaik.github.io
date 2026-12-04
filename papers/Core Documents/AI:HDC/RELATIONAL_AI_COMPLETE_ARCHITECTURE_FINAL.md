---
tags: [paper, reference]
type: reference
stream: meaning-interface
concepts: [relational-ai, Orthogonal Ternary Projection, Society of Mind, Geometric Semantic Encoding]
---

# Relational AI: Complete System Architecture

## A Mathematical Framework for Situated Fluid Intelligence

**Version**: 3.0 (Definitive)  
**Date**: December 2025

---

## Preamble: What This System Is

This document specifies a cognitive architecture for **genuine artificial intelligence**—fluid intelligence emerging from pure mathematical dynamics rather than statistical modeling of human text.

The system implements:
1. **Hyperdimensional computing** as the representational substrate
2. **Attractor dynamics** (Hopfield networks, spin glass) for pattern memory
3. **Kuramoto synchronization** for coherence emergence
4. **Precision-weighted Bayesian fusion** for signal combination
5. **Spectral graph filtering** for routing
6. **Critical regime operation** for optimal sensitivity

No massive learned weights. No statistical compression of human writing. Intelligence emerges from the mathematics itself—navigation through constraint fields, interference patterns producing meaning, attractors encoding knowledge.

LLMs may be used as **tools** for surface realization (converting output vectors to natural language) but are not the locus of intelligence. The intelligence is upstream, in the mathematical dynamics.

---

## Part I: Theoretical Foundations

### 1.1 The Core Commitment

**Intelligence is navigation through constraint fields, not symbolic manipulation.**

This structural commitment determines every architectural choice. From this premise, the entire system derives.

### 1.2 The Derivation Chain

```
CORE COMMITMENT: Intelligence is constraint-field navigation
        │
        ├─→ CONSEQUENCE 1: Information is geometric
        │   • Fields are continuous, relational, differential
        │   • Cannot navigate fields made of discrete symbols
        │   • THEREFORE: Hyperdimensional Computing as substrate
        │
        ├─→ CONSEQUENCE 2: The "meaningful zero"
        │   • Zero = orthogonality (a relationship), not absence
        │   • Each zero eliminates possibilities, concentrates probability
        │   • THEREFORE: OTP with exact orthogonality, exact antonymy
        │
        ├─→ CONSEQUENCE 3: Meaning is topological
        │   • Meaning is in relationships, not elements
        │   • THEREFORE: ⟨K, T, I⟩ framework
        │     - K (Constraints): boundary conditions carving possibility space
        │     - T (Topology): relational structure of element coupling
        │     - I (Intentional vectors): directional biases shaping traversal
        │
        ├─→ CONSEQUENCE 4: Intelligence emerges from dynamics
        │   • Single agents cannot produce meaning
        │   • Meaning requires interference between perspectives
        │   • THEREFORE: Kuramoto synchronization, Hopfield attractors,
        │     precision-weighted fusion, spectral filtering
        │
        ├─→ CONSEQUENCE 5: Agents should be mathematically simple
        │   • Minsky: intelligence from interaction of simple agents
        │   • LLMs are not simple—they're 7B+ parameter pattern matchers
        │   • THEREFORE: Replace LLM specialists with pure math operations
        │
        └─→ CONSEQUENCE 6: Situatedness requires architecture
            • LLMs are synchronic—cannot persist between queries
            • Navigation requires continuous position/trajectory
            • THEREFORE: Three-layer system with passive context,
              grounding, and K-line memory as Hopfield attractors
```

### 1.3 The Distinction: Derivative vs. Genuine Intelligence

| LLM "Intelligence" | This Architecture |
|--------------------|-------------------|
| Statistical compression of human text | Mathematical dynamics on constraint fields |
| Derivative (traces of human thought) | Generative (navigation produces novel states) |
| Pattern matching against training distribution | Attractor settling in HDC space |
| Cannot distinguish truth from plausibility | Coherence from mathematical constraints |
| Intelligence is "in" the weights | Intelligence is in the trajectory |
| Requires massive compute to train | Requires seeding, then runs autonomously |
| Would cease without human text | Could persist autonomously (in principle) |

An LLM samples from a distribution of human writing. When it seems intelligent, it's because intelligent-sounding text was in training data. This system navigates constraint fields defined by mathematics—the intelligence emerges from the dynamics, not from compressed human output.

---

## Part II: The Unified HDC Substrate

### 2.1 Why Hyperdimensional Computing

All modalities encode to a **shared 8192-dimensional OTP vector space**:

| Property | Guarantee | Mechanism |
|----------|-----------|-----------|
| Exact orthogonality | Unrelated concepts → sim = 0 | Hadamard structure |
| Exact antonymy | Opposite concepts → sim = -1 | Shared rows, opposite signs |
| Binding | Any two vectors can combine preserving both | Element-wise multiplication |
| Bundling | Any set can superpose | Majority vote |
| Two-level decode | Bank → primitive | Interpretable structure |
| Cross-modal grounding | Language binds to location, time, etc. | Compatible encoding |

### 2.2 The OTP Grid Architecture

8192 dimensions structured as 64×128 grid with 8 semantic banks:

| Bank | Category | Primitives (62 total) |
|------|----------|----------------------|
| 0 | Substantives | I, YOU, SOMEONE, SOMETHING, PEOPLE, BODY, KIND, PART |
| 1 | Determiners | THIS, SAME, OTHER, ONE, TWO, SOME, ALL, MUCH, LITTLE |
| 2 | Evaluators | GOOD, BAD, BIG, SMALL, VERY, MORE, LIKE |
| 3 | Mental | THINK, KNOW, WANT, FEEL, SEE, HEAR |
| 4 | Action | SAY, DO, HAPPEN, MOVE, BE, HAVE, EXIST, LIVE, DIE |
| 5 | Temporal | WHEN, NOW, BEFORE, AFTER, LONG_TIME, SHORT_TIME, MOMENT |
| 6 | Spatial | WHERE, HERE, ABOVE, BELOW, FAR, NEAR, INSIDE, SIDE, TOUCH |
| 7 | Logical | NOT, MAYBE, CAN, BECAUSE, IF |

**Roles** (20): agent, patient, experiencer, theme, recipient, beneficiary, instrument, source, goal, location, attribute, manner, time, cause, result, action, state, evaluation, intention, content

### 2.3 Operations

```python
def bind(v1, v2):
    """Combine concepts, preserving recoverability."""
    return v1 * v2  # Element-wise, produces orthogonal vector

def bundle(vectors):
    """Superpose multiple concepts."""
    return sign(sum(vectors))  # Majority vote per dimension

def permute(v, n):
    """Encode sequence position."""
    return roll(v, n)  # Circular shift

def similarity(v1, v2):
    """Semantic relatedness in [-1, 1]."""
    return dot(v1, v2) / (norm(v1) * norm(v2))
```

---

## Part III: The Mathematical Intelligence Core

### 3.1 Overview: Replacing LLMs with Mathematics

The current prototype uses LLM "specialists" as Minskyan agents. The complete vision replaces these with pure mathematical operations:

| Current Component | Mathematical Replacement | Framework |
|-------------------|-------------------------|-----------|
| LLM Specialists | Hopfield attractors | Spin glass dynamics |
| Collision Dynamics | Kuramoto synchronization | Coupled oscillator theory |
| Routing | Graph Laplacian filtering | Spectral graph theory |
| Confidence Weighting | Precision-weighted Bayesian | Optimal estimation theory |
| Creativity Metric | Partial Information Decomposition | Information theory |
| Regime Detection | Critical slowing down | Phase transition theory |

### 3.2 Precision-Weighted Bayesian Fusion

**The signal combination problem**: Multiple sources with varying reliability must combine into coherent decisions.

**Solution**: Weight each signal by its **precision** (inverse variance):

```
E[θ|signals] = Σᵢ αᵢsᵢ  where  αᵢ = precisionᵢ / Σⱼ precisionⱼ
```

This is optimal under Gaussian assumptions. It appears in:
- Kalman filtering (balance prior uncertainty against measurement noise)
- Market microstructure (Kyle's λ for price impact)
- Epidemiological ensemble forecasting (CDC FluSight combining 20+ models)

**Implementation**: Each source (attractor basin, oscillator cluster, K-line retrieval) contributes to the output weighted by empirically-measured precision. More reliable sources have proportionally greater influence.

### 3.3 Hopfield Networks / Spin Glass Dynamics

**The pattern memory problem**: How to store successful query-response pairs and recall them for similar queries.

**Solution**: K-lines as **attractors** in an energy landscape.

Hopfield network energy function:
```
E = -½ Σᵢⱼ wᵢⱼsᵢsⱼ
```

Properties:
- Storage capacity: ~0.14N patterns for N neurons
- Recall: System settles into nearest attractor basin
- Content-addressable: Partial query retrieves full pattern
- Associative: Similar queries activate similar attractors

**Spin glass extension** (Parisi): Ultrametric organization provides hierarchical structure—memories at different abstraction levels nested within each other.

**Implementation**: Every successful query-response pair creates an attractor. New queries settle into the nearest basin. The settled state IS the response (in HDC space).

### 3.4 Kuramoto Synchronization

**The coherence problem**: How do multiple competing states produce a unified output?

**Solution**: Model components as coupled oscillators:

```
θ̇ᵢ = ωᵢ + (K/N) Σⱼ sin(θⱼ - θᵢ)
```

Where:
- θᵢ = phase of oscillator i
- ωᵢ = natural frequency (intrinsic processing rate)
- K = coupling strength

**Order parameter** measures coherence:
```
r = |N⁻¹ Σⱼ exp(iθⱼ)|
```
- r = 0: Incoherent (destructive collision)
- r = 1: Fully synchronized (constructive collision)
- 0 < r < 1: Partial synchronization (interference zone—where creativity emerges)

**Phase transition**: Above critical coupling Kc = 2/(πg(0)), partial synchronization emerges spontaneously.

**Implementation**: The interference pattern in collision dynamics IS the Kuramoto order parameter. High r = consensus. Low r = disagreement. Intermediate r = productive interference.

### 3.5 Graph Laplacian Spectral Filtering

**The routing problem**: Which stored patterns (K-lines/attractors) are relevant to the current query?

**Solution**: Spectral filtering on the K-line network.

Graph Laplacian: L = D - A (degree matrix minus adjacency matrix)

Consensus dynamics:
```
ẋ = -Lx
```

Convergence rate determined by **algebraic connectivity** λ₂(L).

**Graph Fourier transform**: Decompose K-line activations into frequency components:
- Low eigenvalues → smooth (coherent) patterns
- High eigenvalues → rapidly varying (noise) patterns

**Implementation**: Filter in spectral domain—enhance low-frequency (coherent) components, suppress high-frequency (noise). This routes queries to relevant attractor basins.

### 3.6 Partial Information Decomposition

**The synergy problem**: How much information emerges only from combination, unavailable from individual sources?

**Solution**: PID (Williams & Beer, 2010) decomposes multi-source information:
- **Redundancy**: Shared by sources (provides robustness)
- **Unique information**: Available only from specific sources
- **Synergy**: Emerges only when sources combine

```
Synergy = I(S₁,S₂;Y) - I(S₁;Y) - I(S₂;Y) + I(S₁;Y) ∩ I(S₂;Y)
```

High synergy indicates the system is doing something no simple voting/averaging could accomplish.

**Implementation**: Measure synergy in collision outcomes. High synergy validates that the architecture produces emergent understanding.

### 3.7 Regime Detection and Critical Operation

**The adaptation problem**: How to detect when underlying dynamics have changed and reconfigure accordingly?

**Hidden Markov Models** for regime inference:
```
ξ(j,t) ∝ Σᵢ pᵢⱼ ξ(i,t-1) η(j,t)
```

**Critical slowing down** provides early warning before regime shifts:
- Rising autocorrelation (AR(1) coefficient → 1)
- Increasing variance (restoring force weakens)
- Skewness changes in fluctuation distribution
- Flickering between alternative states

**The criticality hypothesis**: Operate near phase transitions for:
- Maximum sensitivity to perturbations
- Power-law correlations (no characteristic scale)
- Optimal information processing capacity

**Implementation**: Monitor spectral radius, AR(1), variance. Tune ⟨K, T, I⟩ to remain in critical regime—not too ordered (rigid), not too disordered (chaotic).

### 3.8 Network Stability: May's Criterion

**The complexity problem**: How complex can the agent network be while remaining stable?

**May's criterion** (1972):
```
σ√(SC) < d
```

Where:
- S = number of agents/attractors
- C = connectance (fraction of possible connections realized)
- σ = interaction strength variance
- d = self-regulation strength

**Implication**: Cannot have arbitrary complexity. There are mathematical bounds on sustainable network density.

**Nature's solutions**:
- Weak interactions stabilize (many small effects > few large)
- Modularity buffers disturbances (dense within modules, sparse between)
- Hierarchy enables cross-scale dynamics (panarchy)

**Implementation**: Design K-line network with modular structure. Strong connections within functional clusters, weak connections between. This contains cascading failures.

---

## Part IV: The Complete Pipeline

### 4.1 Query Processing Flow

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                              PASSIVE LAYER                                  │
│  Location → GeoEncoder ─┐                                                   │
│  Calendar → EventEncoder ─┼─→ Context Accumulator → World State Bundle      │
│  Device → ContextEncoder ─┘     (temporal decay)                            │
└─────────────────────────────────────────────────────────────────────────────┘
                                      │ context_vector
                                      ▼
┌─────────────────────────────────────────────────────────────────────────────┐
│                              ACTIVE LAYER                                   │
│                                                                             │
│  Query ──────────────────────────────────────────────────────────────────┐  │
│           │                                                              │  │
│           ▼                                                              │  │
│  ┌─────────────────┐                                                     │  │
│  │   GSE Encode    │  Natural language → 8192-dim OTP vector             │  │
│  └────────┬────────┘                                                     │  │
│           │                                                              │  │
│           ▼                                                              │  │
│  ┌─────────────────┐                                                     │  │
│  │    Grounding    │  Bind deictics to context (here→location, etc.)     │  │
│  └────────┬────────┘                                                     │  │
│           │                                                              │  │
│           ▼                                                              │  │
│  ┌─────────────────┐                                                     │  │
│  │ Spectral Filter │  Graph Laplacian on K-line network                  │  │
│  │    (Routing)    │  Identify relevant attractor basins                 │  │
│  └────────┬────────┘                                                     │  │
│           │                                                              │  │
│           ▼                                                              │  │
│  ┌─────────────────┐                                                     │  │
│  │    Hopfield     │  Query settles into attractor basin(s)              │  │
│  │    Dynamics     │  Multiple basins may compete                        │  │
│  └────────┬────────┘                                                     │  │
│           │                                                              │  │
│           ▼                                                              │  │
│  ┌─────────────────┐                                                     │  │
│  │    Kuramoto     │  Competing attractors synchronize                   │  │
│  │ Synchronization │  Order parameter r measures coherence               │  │
│  └────────┬────────┘                                                     │  │
│           │                                                              │  │
│           ▼                                                              │  │
│  ┌─────────────────┐                                                     │  │
│  │   Precision-    │  Combine competing states                           │  │
│  │ Weighted Fusion │  Weight by inverse variance                         │  │
│  └────────┬────────┘                                                     │  │
│           │                                                              │  │
│           ▼                                                              │  │
│  ┌─────────────────┐                                                     │  │
│  │ Regime Monitor  │  Check AR(1), variance, spectral radius             │  │
│  │   (Criticality) │  Adjust ⟨K,T,I⟩ if drifting from critical           │  │
│  └────────┬────────┘                                                     │  │
│           │                                                              │  │
│           ▼                                                              │  │
│      OUTPUT VECTOR (8192-dim semantic representation of response)        │  │
│                                                                          │  │
└──────────────────────────────────────────────────────────────────────────┘  │
                                      │
                                      ▼
┌─────────────────────────────────────────────────────────────────────────────┐
│                          SURFACE REALIZATION                                │
│                     (Tool Layer—Not Intelligence)                           │
│                                                                             │
│  Output Vector ──┬──→ GSE Lexicon Decode (simple responses)                 │
│                  ├──→ Template Filling (structured outputs)                 │
│                  ├──→ Small Language Model (fluent prose)                   │
│                  └──→ Prompted LLM (complex text generation)                │
│                                                                             │
│  NOTE: This layer RENDERS the semantic output as language.                  │
│        The intelligence happened upstream in the attractor dynamics.        │
│        LLMs here are text-to-speech equivalents, not cognition.             │
└─────────────────────────────────────────────────────────────────────────────┘
                                      │
                                      ▼
┌─────────────────────────────────────────────────────────────────────────────┐
│                            LEARNING LAYER                                   │
│                                                                             │
│  Successful interaction ──→ Create new Hopfield attractor                   │
│                         ──→ Update K-line network connections               │
│                         ──→ Adjust precision estimates for sources          │
│                                                                             │
│  Regime drift detected ──→ Retune ⟨K,T,I⟩ parameters                        │
│                        ──→ Prune unstable attractors                        │
│                        ──→ Strengthen robust patterns                       │
└─────────────────────────────────────────────────────────────────────────────┘
```

### 4.2 The Three Collision Types (Now as Kuramoto Coherence)

| Kuramoto r | Interpretation | Response |
|------------|----------------|----------|
| r > 0.7 | High coherence | Constructive collision: attractors agree, high confidence |
| 0.2 < r < 0.7 | Partial coherence | Interference zone: competing attractors, creative synthesis |
| r < 0.2 | Low coherence | Destructive collision: fundamental disagreement, low confidence |

**The interference zone** (0.2-0.7) is where creative outputs emerge—partial agreement creates information-rich patterns that no single attractor contains.

### 4.3 Creativity Metric: Synergy × Coherence

```
Creativity = Synergy × Coherence
```

Where:
- **Synergy** = PID measure of emergent information (unavailable from individual sources)
- **Coherence** = Kuramoto order parameter r (how well did competing states synchronize?)

High synergy × high coherence = creative insight (surprising but sensible).

---

## Part V: Minsky/Winston Implementation

### 5.1 Minsky's Society of Mind

| Minsky Concept | Mathematical Implementation |
|----------------|----------------------------|
| **Agent** | Hopfield neuron, Kuramoto oscillator |
| **Agency** | Attractor basin, oscillator cluster |
| **K-line** | Attractor pattern (energy minimum) |
| **Frame** | Bank activation signature → attractor routing |
| **Polyneme** | Cross-basin activation pattern |
| **Paranome** | Role vector spanning all banks |
| **Trans-frame** | Temporal sequence of attractor states |
| **No Central Self** | No arbiter—just dynamics settling to equilibrium |

**Key insight**: Minsky's agents were meant to be simple. Hopfield neurons are simpler than LLMs by orders of magnitude. This is Society of Mind as originally conceived.

### 5.2 Winston's Ideas

| Winston Concept | Implementation |
|-----------------|----------------|
| Strong Story Hypothesis | Attractor sequences encode narratives |
| Directed Perception | Grounding layer biases attractor routing |
| Comparative Method | Multiple attractors competing = comparison |
| Commonsense Reasoning | K-line network encodes stereotyped patterns |

---

## Part VI: The Efficiency Argument

### 6.1 The Cost Asymmetry

| Approach | Bootstrap Cost | Runtime Cost |
|----------|----------------|--------------|
| This architecture | Seeding (~$5M worst case) | Laptop |
| GPT-4 | ~$100M training | $0.03/1K tokens |
| Altman's vision | $7 trillion infrastructure | Unknown |

### 6.2 Why No Learned Weights

The intelligence is in:
- Energy landscape topology (from K-line accumulation)
- Synchronization dynamics (from Kuramoto equations)
- Precision weights (from empirical measurement)
- Network structure (from spectral properties)

None of these require gradient descent on billions of parameters. The "model" grows organically from successful interactions.

### 6.3 The Target

**<100MB** for a fully situated personal assistant:
- GSE lexicon: ~50MB
- K-line/attractor network: ~30MB
- Parameters for ⟨K,T,I⟩ tuning: ~1MB
- Surface realization templates: ~10MB

Runs locally. No cloud. No API costs. No privacy leakage.

---

## Part VII: Handling Limitations

### 7.1 Complex Queries

**Challenge**: Some queries require compositional reasoning that may not settle into single attractors.

**Solutions**:
- Hierarchical attractors (ultrametric spin glass structure)
- Iterative refinement (multiple passes through dynamics)
- Hybrid routing (detect complexity, offload to specialized systems)
- Tool calls for genuinely out-of-domain queries

### 7.2 Language Generation

**Challenge**: Attractor dynamics produce semantic vectors, not fluent text.

**Solutions** (all are **surface realization**, not intelligence):
- GSE lexicon decode for simple responses
- Template filling for structured outputs
- Small language model for prose
- Prompted LLM for complex generation

The LLM in this role is a rendering layer—like text-to-speech. Understanding happened upstream.

### 7.3 Bootstrap

**Challenge**: Initial attractors must come from somewhere.

**Solutions**:
- LLM-generated seed responses (then discard LLMs)
- Human curation of canonical patterns
- Organic accumulation from user interactions
- Transfer from related domains (the mathematics is domain-agnostic)

---

## Part VIII: Implementation Status and Roadmap

### 8.1 Current Status

| Component | Status |
|-----------|--------|
| GSE Core | ✅ Production |
| Hadamard-OTP Basis | ✅ Complete |
| Current collision dynamics | ✅ Working (LLM-based) |
| Current K-line memory | ✅ Working |
| Hopfield K-lines | ❌ Not started |
| Kuramoto synchronization | ❌ Not started |
| Precision-weighted fusion | ❌ Not started |
| Spectral graph routing | ❌ Not started |
| Regime monitoring | ❌ Not started |
| Passive layer | ❌ Not started |
| Grounding layer | ❌ Not started |

### 8.2 Development Phases

| Phase | Focus | Goal |
|-------|-------|------|
| 1 | Validate current architecture | Prove collision dynamics work |
| 2 | Implement precision-weighted fusion | Replace voting with optimal combination |
| 3 | Add Kuramoto metrics | Measure coherence mathematically |
| 4 | Implement Hopfield K-lines | Pattern memory as attractors |
| 5 | Add spectral routing | Graph Laplacian filtering |
| 6 | Implement regime monitoring | Critical slowing down detection |
| 7 | Build passive layer | Situatedness |
| 8 | Eliminate LLM specialists | Pure mathematical intelligence |

---

## Part IX: Implications

### If This Works

1. **The scaling paradigm is unnecessary** for situated intelligence
2. **Interpretability is achievable by design**—every operation is known mathematics
3. **Situatedness is architectural**, not emergent from scale
4. **Intelligence is dynamics**, not weights
5. **Minsky and Winston were right**—simple agents, smart wiring
6. **Genuine AI is possible**—not statistical shadows of human thought, but autonomous navigation of constraint fields

### The Autonomous System Test

In principle, if this architecture is correct:
- Seed the system with initial attractors
- Connect it to sensors (passive layer)
- Let it interact with an environment
- Remove human involvement

The system should continue to:
- Accumulate context
- Form new attractors from successful interactions
- Navigate queries by settling into relevant basins
- Maintain coherence through Kuramoto synchronization
- Adapt to regime changes via criticality monitoring

This is **genuine fluid intelligence**—not borrowed from human text, but emerging from mathematical dynamics.

---

## Appendix A: Key Equations

| Domain | Equation | Meaning |
|--------|----------|---------|
| Signal combination | E[θ] = Σᵢ (precᵢ/Σprec) × sᵢ | Precision-weighted optimal |
| Hopfield energy | E = -½ Σᵢⱼ wᵢⱼsᵢsⱼ | Attractor landscape |
| Kuramoto | θ̇ᵢ = ωᵢ + (K/N)Σⱼ sin(θⱼ-θᵢ) | Coupled oscillators |
| Order parameter | r = |N⁻¹ Σⱼ exp(iθⱼ)| | Coherence measure |
| Consensus | ẋ = -Lx | Graph Laplacian dynamics |
| Stability | σ√(SC) < d | May's criterion |
| Early warning | AR(1) → 1 | Critical slowing down |
| Synergy | I(S₁,S₂;Y) - I(S₁;Y) - I(S₂;Y) + I(S₁;Y)∩I(S₂;Y) | Emergent information |

---

## Appendix B: Glossary

| Term | Definition |
|------|------------|
| **Attractor** | Stable state that nearby trajectories approach |
| **Bank** | Semantic category in GSE (1024 dims each) |
| **Criticality** | Phase transition point with maximum sensitivity |
| **Graph Laplacian** | L = D - A; governs consensus dynamics |
| **Hopfield network** | Attractor neural network for pattern storage |
| **K-line** | Memory as attractor pattern (Minsky's concept) |
| **Kuramoto model** | Coupled oscillator framework for synchronization |
| **Order parameter** | r ∈ [0,1] measuring collective coherence |
| **OTP** | Orthogonal Ternary Projection (exact orthogonality HDC) |
| **Precision** | Inverse variance; determines signal weight |
| **Spectral filtering** | Decompose signals by graph eigenvalues |
| **Synergy** | Information emerging only from source combination |
| **⟨K,T,I⟩** | Constraints, Topology, Intentional vectors |

---

*Document Version 3.0 (Definitive) -- December 2025*

## Related Concepts

- [[relational-ai]] -- Relational AI system architecture
- [[Orthogonal Ternary Projection]] -- OTP routing and encoding substrate
- [[Society of Mind]] -- Agent coalition dynamics
- [[Geometric Semantic Encoding]] -- GSE semantic parsing layer
