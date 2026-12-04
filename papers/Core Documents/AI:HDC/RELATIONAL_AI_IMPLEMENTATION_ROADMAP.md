---
tags: [paper, reference]
type: reference
stream: meaning-interface
concepts: [relational-ai, Geometric Semantic Encoding, Society of Mind, Orthogonal Ternary Projection]
---

# Relational AI: Implementation Roadmap

## System Architecture & Navigation Guide

**Version**: 3.0  
**Date**: December 2025  
**Status**: Distillation Pipeline Operational, Tinker Integration Ready

---

## Architecture Overview

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                              DATA STREAMS                                   │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│  TRAINING STREAM (Offline)                                                  │
│  ─────────────────────────                                                  │
│  Corpus Files ──► Classifier ──► Teacher Models ──► Collision ──► Tinker   │
│  (training_text/)  (specialist   (25 models,        Dynamics     Export    │
│                     + cognitive   collision)         + Synthesis  (JSONL)   │
│                     operations)                                             │
│                                                                             │
│  PRODUCTION STREAM (Online)                                                 │
│  ─────────────────────────                                                  │
│  Query ──► Encode ──► Route ──► Specialists ──► Collide ──► Resolve ──► Out │
│            (GSE)      (K-line    (Minskyan       (⟨K,T,I⟩)   (Resonance)    │
│                       adaptive)  Agents)                                    │
│                           ▲                                       │         │
│                           └───────── K-Line Learning ◄────────────┘         │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────────────────────────┐
│                         UNIFIED ENCODING LAYER                              │
│                      (src/encoding_bridge.py)                               │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│   Natural Language ───► GSE Pipeline ─────────────────┐                     │
│   "The dog runs"        • NSM primitive decomposition │                     │
│                         • 8 semantic banks            ├──► 8192-dim         │
│                         • Coherence checking          │    SparseVector     │
│                                                       │                     │
│   Structured Data ────► Direct HDC ───────────────────┤                     │
│   Coordinates, times    • Spatial/temporal hashing    │                     │
│   Numbers, categories   • Permutation encoding        │                     │
│                                                       │                     │
│   Composite Data ─────► Recursive Binding ────────────┘                     │
│   {"key": value, ...}   • Keys via GSE, values typed                        │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────────────────────────┐
│                        SOCIETY OF MINDS                                     │
│                    (Minskyan Agent Architecture)                            │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│   ┌─────────────┐  ┌─────────────┐  ┌─────────────┐  ┌─────────────┐       │
│   │ arithmetic  │  │   logic     │  │  narrative  │  │    code     │       │
│   │ qwen2.5:7b  │  │deepseek-r1  │  │ mistral:7b  │  │deepseek-cdr │       │
│   └──────┬──────┘  └──────┬──────┘  └──────┬──────┘  └──────┬──────┘       │
│          │                │                │                │               │
│          └────────────────┴────────────────┴────────────────┘               │
│                                    │                                        │
│                                    ▼                                        │
│                        ┌─────────────────────┐                              │
│                        │  COLLISION DYNAMICS │                              │
│                        │   ⟨K, T, I⟩ Space   │                              │
│                        └──────────┬──────────┘                              │
│                                   │                                         │
│                                   ▼                                         │
│                        ┌─────────────────────┐                              │
│                        │  RESONANCE ENGINE   │                              │
│                        │  (True Resolution)  │                              │
│                        └─────────────────────┘                              │
│                                                                             │
│   17 Specialists → Multiple responses → Collision classification →         │
│   Synthesis (not voting) → Coherent output                                  │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────────────────────────┐
│                         DISTILLATION PIPELINE                               │
│                        (Training Data → Tinker)                             │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│   Phase 1: CLASSIFY                                                         │
│   corpus_classifier.py → classified_chunks.jsonl                            │
│   • Maps files to specialist types (math, narrative, verifier, etc.)        │
│   • Labels cognitive operations (transform, verify, sequence, etc.)         │
│                                                                             │
│   Phase 2: GENERATE                                                         │
│   teacher_generator.py → teacher_outputs.jsonl                              │
│   • Queries 2-4 teachers per chunk (collision dynamics)                     │
│   • GSE-based similarity analysis                                           │
│   • Collision classification + synthesis                                    │
│                                                                             │
│   Phase 3: VALIDATE & MERGE                                                 │
│   semantic_validator.py + data_merger.py → tinker/*.jsonl                   │
│   • Coherence filtering                                                     │
│   • Semantic bank alignment                                                 │
│   • Export per-specialist training files                                    │
│                                                                             │
│   Phase 4: TINKER DISTILLATION                                              │
│   Upload to Tinker → Train specialists → Download compressed models         │
│   • Reward function: physics_principles.py + rewards.py                     │
│   • Constraints: constraints.py                                             │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

---

## Project Structure

```
relational-ai/
├── src/
│   ├── core/                          # Main pipeline orchestration
│   │   ├── relational_pipeline.py     # V2 pipeline with K-line learning
│   │   ├── coordinator.py             # Unified component integration
│   │   └── router.py                  # Core routing logic
│   │
│   ├── agents/                        # Society of Minds
│   │   ├── minskyan.py                # 17 specialist agent definitions
│   │   ├── minskyan_agent.py          # Agent registry and orchestration
│   │   ├── cognitive_operations.py    # Operation taxonomy
│   │   ├── hopfield.py                # Modern Hopfield networks (future)
│   │   ├── liquid_nn.py               # Liquid NNs (future)
│   │   ├── reservoir.py               # Reservoir computing (future)
│   │   └── specialists/               # Specialist implementations
│   │
│   ├── consensus/                     # Collision & Resolution
│   │   ├── collision.py               # ⟨K,T,I⟩ collision dynamics
│   │   ├── resonance.py               # ResonanceEngine (true resolution)
│   │   ├── resolver.py                # Synthesis algorithms
│   │   ├── physics_aware.py           # Physics-inspired consensus
│   │   └── voting.py                  # Baseline voting (deprecated)
│   │
│   ├── encoding/                      # HDC operations
│   │   ├── hdc_ops.py                 # Bind, bundle, permute
│   │   ├── hdc_codebook.py            # Codebook management
│   │   └── behavioral_encoder.py      # Behavioral pattern encoding
│   │
│   ├── encoding_bridge.py             # ★ Unified GSE + Direct HDC
│   │
│   ├── distillation/                  # Training data pipeline
│   │   ├── corpus_classifier.py       # Phase 1: classify corpus
│   │   ├── teacher_generator.py       # Phase 2: multi-teacher generation
│   │   ├── semantic_validator.py      # GSE-based validation
│   │   ├── data_merger.py             # Phase 3: merge and export
│   │   ├── tinker_integration.py      # Tinker API integration
│   │   ├── model_config.py            # 25 model configurations
│   │   ├── rewards.py                 # Reward functions
│   │   └── constraints.py             # Hard constraints
│   │
│   ├── evaluation/                    # Quality metrics
│   │   ├── physics_principles.py      # Conservation, symmetry, etc.
│   │   └── ablation.py                # Ablation studies
│   │
│   ├── memory/                        # K-Line learning
│   │   ├── k_lines.py                 # K-line storage and retrieval
│   │   └── reinforcement.py           # Strength updates
│   │
│   ├── routing/                       # Specialist selection
│   │   ├── adaptive_router.py         # K-line-aware routing
│   │   ├── hybrid_router.py           # Multi-strategy routing
│   │   └── som_router.py              # Self-organizing maps
│   │
│   ├── topology/                      # Topological encoding
│   │   ├── gse_adapter.py             # GSE integration
│   │   ├── simple_encoder.py          # Fallback encoder
│   │   └── persistence.py             # TDA persistence
│   │
│   ├── reasoning/                     # Minsky/Winston concepts
│   │   ├── frames.py                  # Frame representations
│   │   ├── trans_frames.py            # Temporal sequences
│   │   ├── klines.py                  # K-line reasoning
│   │   ├── narrative_pipeline.py      # Story processing
│   │   └── neurosymbolic.py           # Hybrid reasoning
│   │
│   ├── constraints/                   # Symbolic verification
│   │   ├── scallop_verifier.py        # Scallop integration
│   │   └── asp_solver.py              # Clingo ASP
│   │
│   ├── probes/                        # Evaluation probes
│   │   ├── single_turn.py             # Single query evaluation
│   │   ├── multi_turn.py              # Conversation evaluation
│   │   └── runner.py                  # Probe orchestration
│   │
│   ├── interpretability/              # Model introspection
│   │   ├── circuit_bridge.py          # Circuit analysis
│   │   └── sae_bridge.py              # Sparse autoencoder
│   │
│   └── analysis/                      # Visualization
│       ├── sparsity_monitor.py
│       └── visualize_clusters.py
│
├── scripts/
│   ├── run_pipeline.py                # ★ Main automation script
│   ├── verify_system.py               # Pre-flight checks
│   ├── finetune_specialist.py         # Local fine-tuning
│   └── generate_synthetic_data.py     # Synthetic data generation
│
├── data/
│   ├── training_text/                 # Source corpus (687 chunks)
│   ├── distillation/
│   │   ├── phase1/                    # Teacher outputs
│   │   ├── phase2/                    # Classified chunks
│   │   ├── merged/                    # Combined + validated
│   │   │   └── tinker/                # ★ Tinker-ready JSONL
│   │   └── config/                    # Reward/constraint configs
│   ├── klines/                        # Stored K-lines
│   └── evaluation/                    # Evaluation results
│
└── tests/
    └── test_encoding_integration.py
```

---

## Society of Minds: Agent Architecture

### The 17 Specialists

Each specialist maps to one or more LLM models, selected based on empirical performance:

| Specialist | Primary Model | Cognitive Focus | Semantic Banks |
|------------|---------------|-----------------|----------------|
| arithmetic | qwen2.5:7b | Basic math | DETERMINERS |
| math_advanced | qwen2.5-math:7b | Complex math | DETERMINERS, LOGICAL |
| logic | deepseek-r1:7b | Logical inference | LOGICAL |
| boolean | llama3.2:3b | Boolean operations | LOGICAL |
| verification | deepseek-r1:7b | Claim verification | LOGICAL, EVALUATORS |
| decompose | deepseek-r1:7b | Break into parts | ACTION, LOGICAL |
| retrieval | llama3.2:3b | Fact lookup | SUBSTANTIVES |
| comparison | phi3:3.8b | Compare/contrast | EVALUATORS |
| sequence | qwen2.5:7b | Ordering | TEMPORAL, ACTION |
| compose | qwen2.5:7b | Synthesis | ACTION, TEMPORAL |
| code | deepseek-coder:6.7b | Programming | ACTION, LOGICAL |
| code_explain | codellama:7b | Code explanation | ACTION |
| narrative | mistral:7b | Storytelling | SUBSTANTIVES, TEMPORAL |
| creative | mistral:7b | Creative writing | SUBSTANTIVES, EVALUATORS |
| long_form | llama3.1:8b | Extended text | SUBSTANTIVES, TEMPORAL |
| abstract | deepseek-r1:7b | Generalization | MENTAL, LOGICAL |
| bind | deepseek-r1:7b | Concept binding | LOGICAL |

### Collision Dynamics: ⟨K, T, I⟩ Framework

When multiple specialists respond to a query, their outputs **collide**:

- **K (Constraints)**: Query type, specialist domain, cognitive operation
- **T (Topology)**: Pairwise similarity structure, cluster formation, dominant semantic bank
- **I (Intentional Vectors)**: Per-model confidence, bank distributions

**Collision Classification:**
| Type | Similarity | Meaning |
|------|------------|---------|
| UNANIMOUS | > 0.85 | All agree → high confidence |
| CONSTRUCTIVE | 0.60-0.85 | Aligned with diversity → synthesis |
| INTERFERENCE | 0.40-0.60 | Partial agreement → weighted resolution |
| DESTRUCTIVE | < 0.40 | Genuine conflict → flag or reject |

### Resonance Engine: True Resolution

The `ResonanceEngine` (src/consensus/resonance.py) doesn't just pick a winner—it **synthesizes**:

1. Classifies collision type via topology analysis
2. Identifies the structure explaining disagreement
3. Synthesizes an answer integrating valid perspectives
4. Returns confidence calibrated to collision type

---

## Data Streams

### Training Stream (Offline → Tinker)

```
training_text/*.txt
        │
        ▼
┌───────────────────┐
│ corpus_classifier │  Maps files to specialists + cognitive ops
└─────────┬─────────┘
          │ classified_chunks.jsonl
          ▼
┌───────────────────┐
│ teacher_generator │  2-4 models per chunk, collision dynamics
└─────────┬─────────┘
          │ teacher_outputs.jsonl
          ▼
┌───────────────────┐
│semantic_validator │  GSE coherence, bank alignment
└─────────┬─────────┘
          │
          ▼
┌───────────────────┐
│   data_merger     │  Export per-specialist JSONL
└─────────┬─────────┘
          │ tinker/math_training.jsonl
          │ tinker/verifier_training.jsonl
          │ tinker/narrative_training.jsonl
          ▼
    ┌───────────┐
    │  TINKER   │  Distillation platform
    └───────────┘
```

**Run the pipeline:**
```bash
cd /Users/rohanvinaik/relational-ai
python scripts/run_pipeline.py --full --max-samples 500
```

### Production Stream (Online)

```
Query
  │
  ▼
┌─────────────────┐
│ UnifiedEncoder  │  GSE for NL, Direct HDC for structured
└────────┬────────┘
         │ query_vector (8192-dim)
         ▼
┌─────────────────┐
│ AdaptiveRouter  │  K-line recommendations + exploration
└────────┬────────┘
         │ selected_specialists
         ▼
┌─────────────────┐
│ Specialist Pool │  Query 2-5 models in parallel
└────────┬────────┘
         │ List[ExpertOutput]
         ▼
┌─────────────────┐
│CollisionDynamics│  Analyze ⟨K,T,I⟩ topology
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│ResonanceEngine  │  Synthesize (not vote)
└────────┬────────┘
         │ final_answer + creativity_score
         ▼
┌─────────────────┐
│ KLineRecorder   │  Store successful pattern
└────────┬────────┘
         │
         ▼
     Response
```

---

## K-Line Memory System

K-lines record successful query→specialist→answer patterns:

```python
# Storage (src/memory/k_lines.py)
kline = KLine(
    query_vector=...,           # HDC encoding of query
    specialists_activated=[...], # Which specialists worked
    specialist_weights={...},    # Confidence distribution
    collision_type="constructive",
    creativity_score=0.73,
    verification_passed=True
)

# Retrieval (influences future routing)
recommendations = kline_recorder.recommend_specialists(
    query_vector,
    available_specialists,
    top_k=5
)

# Learning (reinforcement)
kline_recorder.reinforce(kline_id, success=True)
```

K-lines strengthen on success, weaken on failure. This creates adaptive routing without explicit training.

---

## Encoding Layer

### Unified Encoder (src/encoding_bridge.py)

All data → compatible 8192-dim SparseVectors:

| Data Type | Encoder | Method |
|-----------|---------|--------|
| Natural language | GSE Pipeline | NSM primitives → 8 semantic banks |
| Coordinates | Direct HDC | Spatial hashing + permutation |
| Timestamps | Direct HDC | Multi-scale temporal encoding |
| Numbers | Direct HDC | Magnitude via permutation |
| Code | Hybrid | Structure + NL names |
| Composite/dict | Recursive | Keys (GSE) bound to values |

### Semantic Banks (8 × 1024 dims)

| Bank | Category | Example Primitives |
|------|----------|-------------------|
| 0 | Substantives | I, YOU, SOMEONE, SOMETHING |
| 1 | Determiners | THIS, SAME, ONE, ALL, SOME |
| 2 | Evaluators | GOOD, BAD, BIG, MORE |
| 3 | Mental | THINK, KNOW, WANT, FEEL |
| 4 | Action | SAY, DO, MOVE, HAPPEN |
| 5 | Temporal | NOW, BEFORE, AFTER |
| 6 | Spatial | WHERE, ABOVE, NEAR |
| 7 | Logical | NOT, MAYBE, IF, BECAUSE |

Bank alignment between query and specialist provides automatic quality signal.

---

## Implementation Status

### ✅ Complete

| Component | Location |
|-----------|----------|
| GSE Codebase | `/Users/rohanvinaik/gse/` |
| Unified Encoding Bridge | `src/encoding_bridge.py` |
| Corpus Classifier | `src/distillation/corpus_classifier.py` |
| Teacher Generator | `src/distillation/teacher_generator.py` |
| Semantic Validator | `src/distillation/semantic_validator.py` |
| Data Merger | `src/distillation/data_merger.py` |
| Collision Dynamics | `src/consensus/collision.py` |
| Resonance Engine | `src/consensus/resonance.py` |
| Minskyan Agents (17) | `src/agents/minskyan.py` |
| Model Config (25 models) | `src/distillation/model_config.py` |
| K-Line Memory | `src/memory/k_lines.py` |
| Adaptive Router | `src/routing/adaptive_router.py` |
| Physics Evaluation | `src/evaluation/physics_principles.py` |
| Pipeline Script | `scripts/run_pipeline.py` |

### 🔄 Ready for Use (Needs Tinker Upload)

| Component | Status |
|-----------|--------|
| Training data generation | Generates JSONL |
| Reward/constraint configs | Exported to data/distillation/config/ |
| Per-specialist training files | In data/distillation/merged/tinker/ |

### ⏳ Post-Distillation

| Component | Blocked By |
|-----------|------------|
| Distilled specialists | Tinker training |
| Circuit pruning | Trained models |
| Sparsity analysis | Trained models |

---

## Model Inventory

### Ollama (16 models, ~55GB)

Primary workhorses for teacher generation and production inference.

| Model | Size | Primary Use |
|-------|------|-------------|
| qwen2.5:7b | 4.7GB | Math, sequence, compose |
| deepseek-r1:7b | 4.7GB | Logic, verification, abstract |
| mistral:7b | 4.1GB | Narrative, creative |
| deepseek-coder:6.7b | 3.8GB | Code |
| llama3.2:3b | 2.0GB | Boolean, retrieval |
| phi3:3.8b | 2.2GB | Comparison |

### HuggingFace (3 models)

Specialists with unique capabilities:

| Model | Purpose |
|-------|---------|
| Cerebrum-1.0-7b | Chain-of-thought, zero-shot |
| MPT-7B-StoryWriter | 65k+ context, fiction |
| Qwen3-8B-Drama | `<think>` tags, screenwriting |

### Special Purpose

| Model | Purpose |
|-------|---------|
| nomos-1 (31B) | Mathematical proof-writing |
| polymathic/walrus | Physics dynamics |
| polymathic/aion | Multimodal |

---

## Running the System

### Full Training Pipeline

```bash
cd /Users/rohanvinaik/relational-ai

# 1. Verify models
python scripts/run_pipeline.py --verify-models

# 2. Run full pipeline
python scripts/run_pipeline.py --full --max-samples 500

# 3. With HuggingFace models (slower)
python scripts/run_pipeline.py --full --include-hf --max-samples 200

# 4. Check outputs
ls data/distillation/merged/tinker/
```

### Individual Phases

```bash
python scripts/run_pipeline.py --classify      # Phase 1 only
python scripts/run_pipeline.py --generate      # Phase 2 only
python scripts/run_pipeline.py --merge         # Phase 3 only
python scripts/run_pipeline.py --test          # Test reward/constraints
python scripts/run_pipeline.py --test-agents   # Test agent routing
```

### Tinker Upload

After generation, upload:
- `data/distillation/merged/tinker/*.jsonl` — Training data
- `data/distillation/config/reward_config.json` — Reward function
- `data/distillation/config/constraint_config.json` — Hard constraints

---

## Future Evolution: Mathematical Primitives

The current system uses LLMs as Minskyan agents. The architecture supports replacing these with pure mathematical operations:

| Current (LLM) | Future (Math) | Framework |
|---------------|---------------|-----------|
| LLM specialists | Hopfield attractors | `src/agents/hopfield.py` (exists) |
| Collision dynamics | Kuramoto synchronization | Order parameter r |
| K-line retrieval | Spectral graph filtering | Graph Laplacian |
| Confidence weighting | Precision-weighted Bayesian | Inverse variance |
| Creativity metric | Partial Information Decomposition | Synergy |

The `src/agents/` directory already contains scaffolding:
- `hopfield.py` — Modern Hopfield networks
- `liquid_nn.py` — Liquid neural networks
- `reservoir.py` — Reservoir computing
- `deq_agent.py` — Deep equilibrium models

These can be incrementally integrated as specialists become more constrained post-distillation.

---

## Key Configuration Values

### Collision Thresholds
```python
COLLISION_CONFIG = {
    'unanimous_threshold': 0.85,
    'constructive_threshold': 0.60,
    'interference_threshold': 0.40,
    'confidence_by_collision': {
        'unanimous': 0.95,
        'constructive': 0.80,
        'interference': 0.60,
        'destructive': 0.30
    }
}
```

### Physics Weights (Evaluation)
```python
PHYSICS_WEIGHTS = {
    'conservation': 1.0,   # Information preservation
    'symmetry': 0.73,      # Structural correspondence
    'boundary': 0.75,      # Scope adherence
    'dynamics': 0.77       # Reasoning process
}
```

---

## Theoretical Foundation

| Concept | Source | Implementation |
|---------|--------|----------------|
| Society of Mind | Minsky | 17 specialist agents |
| K-lines | Minsky | `src/memory/k_lines.py` |
| Frames | Minsky/Winston | `src/reasoning/frames.py` |
| Trans-frames | Minsky | `src/reasoning/trans_frames.py` |
| Strong Story Hypothesis | Winston | Narrative specialists |
| NSM Primitives | Wierzbicka | GSE semantic primes |
| ⟨K, T, I⟩ Framework | Project-specific | Collision dynamics |

---

*Document Version 3.0 — December 2025*
*Reflects actual codebase structure and operational status*

## Related Concepts

- [[relational-ai]] -- Relational AI implementation guide
- [[Geometric Semantic Encoding]] -- GSE pipeline integration
- [[Society of Mind]] -- Minskyan agent architecture
- [[Orthogonal Ternary Projection]] -- OTP encoding layer
