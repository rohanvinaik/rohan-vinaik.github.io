---
tags: [paper, reference]
type: reference
stream: classical-ai
concepts: [Society of Mind, Negative Learning, Geometric Semantic Encoding, relational-ai]
---

# Experimental Plan: Modular Brain-Like AI via Semantic Specialists

## Vision

A brain-like AI architecture using **six codebases** to create:
1. **Hyper-efficient specialists** trained on specific semantic dimensions via Tinker
2. **Explainable functional networks** extracted through semantic probing
3. **Semantic routing** that orchestrates inputs to the right specialist
4. **Hierarchical composition** - not a homunculus, but emergent coordination
5. **Self-correction** via negative learning and proof caching

**Core Insight**: Not every node needs to connect to every node. Train small specialists, probe them to extract functional circuits, and orchestrate via semantic signatures.

## Codebases & Capabilities

| Codebase | Core Capability | Key APIs |
|----------|-----------------|----------|
| `semantic_probing` | 62 NSM primitives, 8 dimensions, sparse ternary vectors | `HadamardBasis`, `PrimitiveProbe`, `SemanticProbe` |
| `tinker-cookbook` | LoRA fine-tuning (SFT + RL), distillation, specialists | `train.Config`, `RLDatasetBuilder`, `DistillationConfig` |
| `sparse-wiki-grounding` | Entity grounding, spreading activation, claim verification | `EntityStore`, `ClaimVerifier`, `SpreadingActivation` |
| `negative-learning-censor` | Learn what NOT to do, O(1) censor lookup | `CensorRegistry`, `CensorContext`, `DreamGenerator` |
| `orthogonal-validators` | Multi-perspective validation, confidence margins | `ValidatorCommittee`, `TieredVerifier`, `SemanticValidator` |
| `experience-memory` | O(1) error→fix cache, temporal decay | `FixRegistry`, `ErrorSignature`, `DreamGenerator` |

---

## Architecture: Brain-Like Hierarchical System

```
                           ┌─────────────────────────────────────┐
                           │           INPUT QUERY               │
                           └──────────────────┬──────────────────┘
                                              │
                                              ▼
                           ┌─────────────────────────────────────┐
                           │     SEMANTIC SIGNATURE ROUTER      │
                           │  (Compute dimension profile)        │
                           │  LOGICAL=0.8, SPATIAL=0.1, ...      │
                           └──────────────────┬──────────────────┘
                                              │
              ┌───────────────────────────────┼───────────────────────────────┐
              ▼                               ▼                               ▼
  ┌───────────────────────┐   ┌───────────────────────┐   ┌───────────────────────┐
  │   LOGICAL SPECIALIST  │   │  QUANTITY SPECIALIST  │   │  GROUNDING SPECIALIST │
  │   (Qwen3-0.5B LoRA)   │   │   (Qwen3-0.5B LoRA)   │   │   (wiki-grounding)    │
  │                       │   │                       │   │                       │
  │ Trained on:           │   │ Trained on:           │   │ Lookup:               │
  │ - Logic puzzles       │   │ - GSM8K               │   │ - Entity grounding    │
  │ - FOLIO               │   │ - MATH                │   │ - Claim verification  │
  │ - Deduction           │   │ - Arithmetic          │   │ - EPA similarity      │
  └───────────┬───────────┘   └───────────┬───────────┘   └───────────┬───────────┘
              │                           │                           │
              └───────────────────────────┼───────────────────────────┘
                                          ▼
                           ┌─────────────────────────────────────┐
                           │    ORTHOGONAL VALIDATOR COMMITTEE   │
                           │  (Structural + Semantic + Behavioral)│
                           └──────────────────┬──────────────────┘
                                              │
              ┌───────────────────────────────┼───────────────────────────────┐
              ▼                                                               ▼
  ┌───────────────────────┐                                   ┌───────────────────────┐
  │ SUCCESS → CACHE       │                                   │ FAILURE → LEARN       │
  │                       │                                   │                       │
  │ experience-memory:    │                                   │ negative-learning:    │
  │ O(1) proof lookup     │                                   │ Censor failed pattern │
  │ next time             │                                   │ Generalize rule       │
  └───────────────────────┘                                   └───────────────────────┘
```

**Key Principles**:
1. **No homunculus**: Router uses fuzzy semantic signatures, not explicit rules
2. **Specialists are tiny**: 0.5B-3B models trained on dimension-specific data
3. **Functional extraction**: Probe specialists to understand what circuits they've learned
4. **Emergent coordination**: Validators detect when specialists disagree

---

## Phase 0: Tinker Specialist Training (The Foundation)

The brain-like architecture requires small, efficient specialists. We train these via Tinker.

### 0.1 Data Curation by Semantic Dimension

**Location**: `/Users/rohanvinaik/semantic_probing/data_curation/dimension_datasets.py`

**Goal**: Create training datasets filtered by dominant semantic dimension.

**Approach**:
```python
from semantic_probing import HadamardBasis, PrimitiveProbe

def filter_by_dimension(dataset: List[Dict], target_dim: str, threshold: float = 0.5) -> List[Dict]:
    """Filter dataset to examples dominated by a semantic dimension."""
    basis = HadamardBasis().generate()
    probe = PrimitiveProbe(basis)

    filtered = []
    for item in dataset:
        # Encode problem + solution
        text = f"{item['problem']} {item['solution']}"
        sig = encode_and_probe(text, basis, probe)

        # Check if target dimension dominates
        dim_profile = sig.dimension_profile
        if dim_profile.get(target_dim, 0) >= threshold:
            filtered.append(item)

    return filtered
```

**Datasets to Create** (in `/Users/rohanvinaik/semantic_probing/data/specialists/`):

| Dimension | Source Datasets | Target Size | Filename |
|-----------|-----------------|-------------|----------|
| LOGICAL | FOLIO, LogiQA, bAbI | 10K | `logical_specialist.jsonl` |
| QUANTITY | GSM8K, MATH, arithmetic | 10K | `quantity_specialist.jsonl` |
| TEMPORAL | TimeQA, TempEval | 5K | `temporal_specialist.jsonl` |
| SPATIAL | SpartQA, spatial reasoning | 5K | `spatial_specialist.jsonl` |
| MENTAL | Theory of Mind, ToMi | 5K | `mental_specialist.jsonl` |

---

### 0.2 Train Semantic Dimension Specialists

**Location**: `/Users/rohanvinaik/tinker-cookbook/tinker_cookbook/recipes/semantic_specialists/train.py`

**Goal**: Train tiny specialists (0.5B-3B) on dimension-specific data.

**Training Configuration**:
```python
@chz.chz
class SemanticSpecialistConfig:
    # Model (start small for efficiency)
    model_name: str = "Qwen/Qwen3-0.5B"  # or 1.7B, 4B
    lora_rank: int = 32

    # Dimension-specific dataset
    dimension: str = "LOGICAL"  # LOGICAL, QUANTITY, TEMPORAL, SPATIAL, MENTAL
    dataset_path: str = None  # Auto-resolved from dimension

    # Training
    learning_rate: float = 5e-4
    num_epochs: int = 3
    batch_size: int = 8

    # Semantic reward (optional RL phase)
    use_semantic_reward: bool = False
    semantic_reward_weight: float = 0.1
```

**Training Command**:
```bash
# Train LOGICAL specialist
python -m tinker_cookbook.recipes.semantic_specialists.train \
    dimension=LOGICAL \
    model_name=Qwen/Qwen3-0.5B \
    learning_rate=5e-4 \
    lora_rank=32 \
    wandb_project=semantic_specialists

# Train QUANTITY specialist
python -m tinker_cookbook.recipes.semantic_specialists.train \
    dimension=QUANTITY \
    model_name=Qwen/Qwen3-0.5B \
    learning_rate=5e-4 \
    lora_rank=32 \
    wandb_project=semantic_specialists
```

**Deliverables** (in `/Users/rohanvinaik/tinker-cookbook/experiments/semantic_specialists/`):
- `logical_specialist/` - LoRA checkpoint
- `quantity_specialist/` - LoRA checkpoint
- `temporal_specialist/` - LoRA checkpoint
- `spatial_specialist/` - LoRA checkpoint
- `mental_specialist/` - LoRA checkpoint

---

### 0.3 Probe Specialists to Extract Functional Networks

**Location**: `/Users/rohanvinaik/semantic_probing/experiments/functional_extraction.py`

**Goal**: Probe each trained specialist to understand what circuits it has learned.

**Method**:
```python
class FunctionalNetworkExtractor:
    """Probe a specialist to extract interpretable circuits."""

    def extract_activation_patterns(self, specialist, probe_set: List[str]) -> Dict:
        """Run probes and collect activation patterns."""
        patterns = []
        for probe in probe_set:
            response = specialist.generate(probe)
            sig = self.analyzer.compute_signature(self.encode(response))
            patterns.append({
                "probe": probe,
                "dimension_profile": sig.dimension_profile,
                "active_primitives": sig.active_primitives,
                "entropy": sig.entropy,
            })
        return patterns

    def compare_to_generalist(self, specialist_patterns, generalist_patterns) -> Dict:
        """What did the specialist learn that the generalist didn't?"""
        # Identify primitives that are MORE active in specialist
        # These are the "functional circuits" the specialist developed
        ...

    def visualize_functional_network(self, patterns) -> str:
        """Generate interpretable network diagram."""
        # Show which primitives connect to which outputs
        ...
```

**Probe Set** (dimension-specific probes):
- LOGICAL: "If A then B. A is true. What can we conclude?"
- QUANTITY: "What is 15 multiplied by 7?"
- TEMPORAL: "If event A happened before B, and B before C, what is the order?"
- SPATIAL: "If X is north of Y, and Y is north of Z, where is X relative to Z?"

**Deliverables**:
- `semantic_probing/reports/functional_networks/logical_specialist.json`
- `semantic_probing/reports/functional_networks/quantity_specialist.json`
- Visualization: network diagrams showing primitive→output mappings

---

### 0.4 Semantic Reward RL (Optional Enhancement)

**Location**: `/Users/rohanvinaik/tinker-cookbook/tinker_cookbook/recipes/semantic_specialists/rl_train.py`

**Goal**: Fine-tune specialists with semantic coherence as part of the reward.

**Reward Function**:
```python
def semantic_rl_reward(problem: str, response: str, ground_truth: str) -> float:
    # Correctness reward (0 or 1)
    correct = normalize(extract_answer(response)) == normalize(ground_truth)
    r_correct = 1.0 if correct else 0.0

    # Semantic coherence reward (0 to 1)
    sig = analyzer.compute_signature(encode(response))
    r_coherence = 1.0 - min(1.0, sig.entropy / 4.0)  # Lower entropy = more focused

    # Dimension alignment reward (0 to 1)
    target_dim = get_expected_dimension(problem)  # e.g., "LOGICAL"
    r_alignment = sig.dimension_profile.get(target_dim, 0)

    # Combined
    return 0.7 * r_correct + 0.2 * r_coherence + 0.1 * r_alignment
```

**Deliverables**:
- RL-enhanced specialist checkpoints
- Comparison: SFT-only vs SFT+RL specialists

---

## Phase 1: Standalone Experiments (Clean Benchmarks Per Repo)

Each codebase gets independent experiments that establish baselines and create reusable test fixtures.

### 1.1 semantic_probing: Semantic Coherence Benchmark

**Location**: `/Users/rohanvinaik/semantic_probing/experiments/coherence_benchmark.py`

**Goal**: Establish that semantic coherence metrics predict reasoning quality.

**Benchmark Suite**:
- 200 correct reasoning traces (from GSM8K solutions)
- 200 incorrect reasoning traces (model failures)
- 200 hallucinated traces (fabricated facts)

**Metrics**:
- Primitive stability (consistent activations across steps)
- Dimension drift (change in profile from start to end)
- Entropy variance (stability of focus)

**Deliverables**:
- `semantic_probing/data/benchmarks/coherence_traces.jsonl`
- `semantic_probing/reports/coherence_baseline.json`
- `semantic_probing/tests/test_coherence_benchmark.py`

---

### 1.2 sparse-wiki-grounding: Hallucination Detection Benchmark

**Location**: `/Users/rohanvinaik/sparse-wiki-grounding/experiments/hallucination_benchmark.py`

**Goal**: Establish claim verification accuracy on structured benchmark.

**Benchmark Suite** (extend existing):
- 100 geographic claims (TRUE/FALSE)
- 100 attribution claims (TRUE/FALSE)
- 100 temporal claims (TRUE/FALSE)
- 100 property claims (TRUE/FALSE)

**Metrics**:
- Precision/Recall/F1 per claim type
- Coverage (% verifiable)
- Latency (spreading activation time)

**Deliverables**:
- `sparse-wiki-grounding/data/benchmarks/claim_verification.jsonl`
- `sparse-wiki-grounding/reports/verification_baseline.json`
- `sparse-wiki-grounding/tests/test_claim_benchmark.py`

---

### 1.3 negative-learning-censor: Reasoning Failure Taxonomy

**Location**: `/Users/rohanvinaik/negative-learning-censor/experiments/reasoning_censors.py`

**Goal**: Define censor taxonomy for LLM reasoning failures.

**Failure Types** (mapped to ErrorType):
- `LOGICAL_LEAP` → REMOVAL (missing reasoning step)
- `FACT_CONFUSION` → SUBSTITUTION (wrong entity)
- `MAGNITUDE_ERROR` → INTENSITY_SHIFT (off by orders of magnitude)
- `CATEGORY_ERROR` → STRUCTURAL_SWAP (type confusion)
- `NEGATION_FLIP` → RELATIONSHIP_INVERSION (opposite conclusion)

**Benchmark**:
- 100 classified reasoning failures
- Measure: generalization accuracy, lookup latency

**Deliverables**:
- `negative-learning-censor/data/benchmarks/reasoning_failures.jsonl`
- `negative-learning-censor/reports/censor_taxonomy.json`
- `negative-learning-censor/tests/test_reasoning_censors.py`

---

### 1.4 orthogonal-validators: Semantic Probing Validator

**Location**: `/Users/rohanvinaik/orthogonal-validators/orthogonal_validators/validators/probing.py`

**Goal**: Implement semantic probing as a new validator type.

**Design**:
```python
class SemanticProbingValidator(Validator):
    @property
    def decomposition_type(self) -> str:
        return "behavioral_probing"  # Orthogonal to semantic/entity/syntactic

    def validate(self, claim: str) -> ValidationResult:
        # 1. Extract semantic signature
        # 2. Check coherence metrics
        # 3. Return verdict with confidence margin
```

**Benchmark**:
- 50 claims where semantic/entity/syntactic agree but probing disagrees
- Measure: orthogonality (independent failure modes)

**Deliverables**:
- `orthogonal-validators/orthogonal_validators/validators/probing.py`
- `orthogonal-validators/tests/test_probing_validator.py`

---

### 1.5 experience-memory: Semantic Proof Cache

**Location**: `/Users/rohanvinaik/experience-memory/experiments/semantic_cache.py`

**Goal**: Cache semantic probe results for O(1) retrieval.

**Design**:
```python
# ErrorSignature for semantic probing
sig = ErrorSignature(
    severity=classify_severity(coherence_score),
    error_type=ErrorType.STRUCTURAL_SWAP,  # e.g., dimension drift
    context="semantic_probe",
    affected_categories=["LOGICAL", "MENTAL"],
    delta=1.0 - coherence_score
)

# Fix = cached proof/explanation
fix = Fix(
    fix_type=FixType.RESTORE_CATEGORY,
    definition_supplement="Coherence restored by...",
)
```

**Benchmark**:
- 1000 semantic probe queries
- Measure: cache hit rate, lookup latency, memory bounds

**Deliverables**:
- `experience-memory/experience_memory/semantic_cache.py`
- `experience-memory/tests/test_semantic_cache.py`
- `experience-memory/reports/cache_benchmark.json`

---

## Phase 2: Pairwise Integrations (Clean Interfaces)

Each integration creates a **bridge module** that lives in one codebase and imports from the other.

### 2.1 Grounded Semantic Fingerprinting

**Bridge**: `semantic_probing/integration/wiki_grounding.py`

**Imports from**: `sparse-wiki-grounding`

**Concept**: Combine semantic primitives with entity grounding for richer fingerprints.

**Implementation**:
```python
from wiki_grounding import EntityStore, SpreadingActivation
from semantic_probing import HadamardBasis, PrimitiveProbe

class GroundedFingerprint:
    def fingerprint(self, text: str) -> Dict:
        # 1. Extract semantic signature (primitives)
        semantic_sig = self.probe.probe_vector(self.encode(text))

        # 2. Ground entities via wiki
        entities = self.store.search(self.extract_entities(text))

        # 3. Combine: semantic profile + entity positions + EPA
        return {
            "semantic": semantic_sig,
            "entities": [e.positions for e in entities],
            "epa": [e.epa for e in entities],
        }
```

**Experiment**: Compare grounded vs ungrounded fingerprints for hallucination detection.

**Deliverables**:
- `semantic_probing/integration/wiki_grounding.py`
- `semantic_probing/tests/test_wiki_integration.py`

---

### 2.2 Semantic Drift → Censor Learning

**Bridge**: `negative-learning-censor/integration/semantic_probing.py`

**Imports from**: `semantic_probing`

**Concept**: When semantic coherence drops, learn a censor.

**Implementation**:
```python
from semantic_probing import PrimitiveProbe, SignatureAnalyzer
from negative_learning import CensorRegistry, CensorContext

class SemanticCensorLearner:
    def learn_from_drift(self, reasoning_steps: List[str]) -> None:
        signatures = [self.analyzer.compute_signature(step) for step in reasoning_steps]

        # Detect drift
        drift = self.compute_drift(signatures)
        if drift > THRESHOLD:
            # Create censor context from semantic profile
            context = CensorContext(
                perceptual={"primary_dimension": signatures[-1].primary_dimension},
                sequential={"drift_direction": self.drift_direction(signatures)},
            )
            # Learn: "After this pattern, avoid this action"
            self.registry.learn(context, action=self.infer_action(reasoning_steps[-1]), success=False)
```

**Experiment**: Does semantic-informed censoring reduce repeated failures?

**Deliverables**:
- `negative-learning-censor/integration/semantic_probing.py`
- `negative-learning-censor/tests/test_semantic_censor.py`

---

### 2.3 Semantic Probing as Orthogonal Validator

**Bridge**: `orthogonal-validators/orthogonal_validators/validators/probing.py` (from 1.4)

**Imports from**: `semantic_probing`

**Concept**: Add semantic probing to the validator committee.

**Key Insight**: Semantic probing fails independently from rule-based validators:
- SemanticValidator: Coherence of claim text
- EntityValidator: Grounding to knowledge base
- SyntacticValidator: Grammatical structure
- **SemanticProbingValidator**: Behavioral consistency across LLM instances

**Experiment**: Measure orthogonality (correlation of failures) across validators.

**Deliverables**:
- `orthogonal-validators/orthogonal_validators/validators/probing.py`
- `orthogonal-validators/tests/test_orthogonality.py`

---

### 2.4 O(1) Proof Cache for Semantic Probing

**Bridge**: `semantic_probing/integration/experience_memory.py`

**Imports from**: `experience-memory`

**Concept**: Cache expensive semantic analysis for instant retrieval.

**Implementation**:
```python
from experience_memory import FixRegistry, ErrorSignature, Fix
from semantic_probing import PrimitiveProbe

class SemanticProofCache:
    def cache_probe_result(self, query: str, result: Dict) -> None:
        sig = self._query_to_signature(query)
        fix = Fix(
            fix_type=FixType.COMPLETE_DEFINITION,
            definition_supplement=json.dumps(result),
        )
        self.registry.register(sig, fix)

    def lookup_probe_result(self, query: str) -> Optional[Dict]:
        sig = self._query_to_signature(query)
        fix = self.registry.lookup(sig)
        return json.loads(fix.definition_supplement) if fix else None
```

**Experiment**: Cache hit rate and speedup over repeated probing.

**Deliverables**:
- `semantic_probing/integration/experience_memory.py`
- `semantic_probing/tests/test_proof_cache.py`

---

## Phase 3: Full Pipeline Integration

A coordinator that orchestrates all five components, living in `semantic_probing` as the primary research codebase.

### 3.1 Unified Verification Pipeline

**Location**: `/Users/rohanvinaik/semantic_probing/pipeline/unified_verifier.py`

**Architecture**:
```python
class UnifiedVerifier:
    def __init__(self):
        # Core components
        self.semantic_probe = SemanticProbe()
        self.wiki_store = EntityStore()
        self.censor_registry = CensorRegistry()
        self.proof_cache = FixRegistry()

        # Validator committee (4 orthogonal validators)
        self.committee = ValidatorCommittee([
            SemanticValidator(),
            EntityValidator(),
            SyntacticValidator(),
            SemanticProbingValidator(self.semantic_probe),
        ])

    def verify(self, claim: str) -> VerificationResult:
        # 1. Check proof cache (O(1))
        cached = self.proof_cache.lookup(self._claim_to_sig(claim))
        if cached:
            return cached

        # 2. Check censors (should we even try?)
        context = self._claim_to_context(claim)
        suppression = self.censor_registry.query(context, "verify")
        if suppression > 0.9:
            return VerificationResult(status="SUPPRESSED", reason="Known failure pattern")

        # 3. Run validator committee
        result = self.committee.validate(claim)

        # 4. Handle outcome
        if result.auto_accept:
            self.proof_cache.register(self._claim_to_sig(claim), result)
        elif result.all_zero_margin:
            # Escalate to human review
            return VerificationResult(status="REVIEW", details=result)
        else:
            # Learn from failure
            self.censor_registry.learn(context, "verify", success=False)

        return result
```

### 3.2 Full Pipeline Benchmark

**Location**: `/Users/rohanvinaik/semantic_probing/experiments/full_pipeline_benchmark.py`

**Dataset**:
- 500 claims (mixed TRUE/FALSE/AMBIGUOUS)
- Ground truth labels
- Difficulty ratings

**Baselines**:
1. **Single LLM**: Just ask GPT-4 if claim is true
2. **Voting**: 5 LLM instances, majority vote
3. **Semantic only**: Just semantic coherence
4. **Wiki only**: Just claim verification

**Our System**:
- Full pipeline with all 5 components

**Metrics**:
| Metric | Description |
|--------|-------------|
| Accuracy | Overall correctness |
| Auto-accept rate | % handled without human review |
| Error-in-auto-accept | Errors in auto-accepted (target: 0%) |
| Latency | Time per claim |
| Cache hit rate | % served from cache |

**Hypothesis**: Our system achieves near-zero errors in auto-accepted claims while maintaining high throughput via caching.

---

## File Structure Summary

```
semantic_probing/
├── data_curation/
│   └── dimension_datasets.py        # Phase 0.1: Filter by semantic dimension
├── data/specialists/
│   ├── logical_specialist.jsonl     # LOGICAL-dominant training data
│   ├── quantity_specialist.jsonl    # QUANTITY-dominant training data
│   ├── temporal_specialist.jsonl    # TEMPORAL-dominant training data
│   ├── spatial_specialist.jsonl     # SPATIAL-dominant training data
│   └── mental_specialist.jsonl      # MENTAL-dominant training data
├── experiments/
│   ├── coherence_benchmark.py       # Phase 1.1
│   ├── functional_extraction.py     # Phase 0.3: Probe specialists
│   └── full_pipeline_benchmark.py   # Phase 3.2
├── integration/
│   ├── wiki_grounding.py            # Phase 2.1
│   └── experience_memory.py         # Phase 2.4
├── pipeline/
│   ├── semantic_router.py           # Fuzzy routing based on dimension profile
│   └── unified_verifier.py          # Phase 3.1
├── reports/
│   ├── functional_networks/         # Extracted specialist circuits
│   └── coherence_baseline.json
└── tests/
    └── ...

tinker-cookbook/
├── tinker_cookbook/recipes/semantic_specialists/
│   ├── train.py                     # Phase 0.2: SFT training
│   ├── rl_train.py                  # Phase 0.4: RL with semantic reward
│   └── datasets.py                  # Load dimension-filtered data
├── experiments/semantic_specialists/
│   ├── logical_specialist/          # LoRA checkpoint
│   ├── quantity_specialist/         # LoRA checkpoint
│   ├── temporal_specialist/         # LoRA checkpoint
│   ├── spatial_specialist/          # LoRA checkpoint
│   └── mental_specialist/           # LoRA checkpoint
└── reports/
    └── specialist_comparison.json   # Compare specialists to generalist

sparse-wiki-grounding/
├── experiments/
│   └── hallucination_benchmark.py   # Phase 1.2
├── data/benchmarks/
│   └── claim_verification.jsonl
└── tests/
    └── test_claim_benchmark.py

negative-learning-censor/
├── experiments/
│   └── reasoning_censors.py         # Phase 1.3
├── integration/
│   └── semantic_probing.py          # Phase 2.2
└── tests/
    └── test_semantic_censor.py

orthogonal-validators/
├── orthogonal_validators/validators/
│   └── probing.py                   # Phase 1.4, 2.3
└── tests/
    └── test_orthogonality.py

experience-memory/
├── experience_memory/
│   └── semantic_cache.py            # Phase 1.5
└── tests/
    └── test_semantic_cache.py
```

---

## Research Contributions

### Paper 1: "Semantic Dimension Specialists: Training Efficient LLMs via Primitive-Guided Data Curation"
- Venue: ICML/NeurIPS
- Focus: Phase 0 (Tinker training with semantic dimension filtering)
- Contributions:
  - Semantic primitive signatures for dataset curation
  - Dimension-specific specialists outperform generalists on in-domain tasks
  - 0.5B specialist ≈ 8B generalist on dimension-matched problems
  - Efficiency: 16× fewer parameters for equivalent performance

### Paper 2: "Functional Network Extraction from Fine-Tuned LLMs via Semantic Probing"
- Venue: ICLR
- Focus: Phase 0.3 (Probe specialists to extract interpretable circuits)
- Contributions:
  - Method to extract "what the model learned" as primitive activation patterns
  - Compare specialist vs generalist activation patterns
  - Interpretable visualization of learned functional networks
  - Connection to mechanistic interpretability

### Paper 3: "Brain-Like AI: Hierarchical Specialist Orchestration via Semantic Routing"
- Venue: Nature Machine Intelligence / Science Advances
- Focus: Full pipeline (Phases 0-3)
- Contributions:
  - Fuzzy semantic routing (no homunculus, just signatures)
  - Multi-specialist coordination via orthogonal validation
  - Self-correction via negative learning censors
  - O(1) proof caching for repeated queries
  - Near-zero errors in auto-accepted outputs

### Paper 4: "Grounded Verification: Combining Semantic Primitives with Entity Knowledge"
- Venue: ACL/EMNLP
- Focus: Phase 2.1 (semantic_probing + sparse-wiki-grounding)
- Contributions:
  - EPA-enhanced semantic fingerprints
  - Entity grounding improves hallucination detection
  - Spreading activation for claim verification

---

## Verification Checklist

### Phase 0 Verification (Tinker Specialists)
```bash
# 0.1 Data curation
cd /Users/rohanvinaik/semantic_probing
python data_curation/dimension_datasets.py --dimension LOGICAL --output data/specialists/
ls data/specialists/logical_specialist.jsonl

# 0.2 Train specialists (requires Tinker API)
cd /Users/rohanvinaik/tinker-cookbook
python -m tinker_cookbook.recipes.semantic_specialists.train \
    dimension=LOGICAL model_name=Qwen/Qwen3-0.5B

# 0.3 Extract functional networks
cd /Users/rohanvinaik/semantic_probing
python experiments/functional_extraction.py \
    --specialist_path ../tinker-cookbook/experiments/semantic_specialists/logical_specialist/ \
    --output reports/functional_networks/

# 0.4 Optional RL enhancement
cd /Users/rohanvinaik/tinker-cookbook
python -m tinker_cookbook.recipes.semantic_specialists.rl_train \
    dimension=LOGICAL use_semantic_reward=true
```

### Phase 1 Verification
```bash
# semantic_probing
cd /Users/rohanvinaik/semantic_probing
pytest tests/test_coherence_benchmark.py -v
python experiments/coherence_benchmark.py --output reports/

# sparse-wiki-grounding
cd /Users/rohanvinaik/sparse-wiki-grounding
pytest tests/test_claim_benchmark.py -v
python experiments/hallucination_benchmark.py --output reports/

# negative-learning-censor
cd /Users/rohanvinaik/negative-learning-censor
pytest tests/test_reasoning_censors.py -v

# orthogonal-validators
cd /Users/rohanvinaik/orthogonal-validators
pytest tests/test_probing_validator.py -v

# experience-memory
cd /Users/rohanvinaik/experience-memory
pytest tests/test_semantic_cache.py -v
```

### Phase 2 Verification
```bash
# Integration tests
cd /Users/rohanvinaik/semantic_probing
pytest tests/test_wiki_integration.py -v
pytest tests/test_proof_cache.py -v

cd /Users/rohanvinaik/negative-learning-censor
pytest tests/test_semantic_censor.py -v

cd /Users/rohanvinaik/orthogonal-validators
pytest tests/test_orthogonality.py -v
```

### Phase 3 Verification
```bash
# Full pipeline
cd /Users/rohanvinaik/semantic_probing
python experiments/full_pipeline_benchmark.py --output reports/
# Check: reports/full_pipeline_results.json
```

---

## Final Deliverable

**File**: `/Users/rohanvinaik/semantic_probing/MODULAR_BRAIN_AI_EXPERIMENTS.md`

A single comprehensive markdown document containing:
1. **Phase 0**: Complete Tinker training recipe for semantic dimension specialists
2. **Phase 1**: Standalone benchmarks for each codebase
3. **Phase 2**: Integration modules with clean interfaces
4. **Phase 3**: Full pipeline orchestration
5. Shell commands for all experiments
6. Data format specifications
7. Evaluation metrics with formulas
8. Paper outlines for publication

## Key Hypotheses to Test

| Hypothesis | Experiment | Success Metric |
|------------|------------|----------------|
| H1: Dimension specialists > generalists | Train 0.5B specialists, compare to 8B generalist | Accuracy on dimension-matched problems |
| H2: Semantic routing reduces errors | Route via dimension profile vs random | Specialist utilization, accuracy |
| H3: Functional networks are extractable | Probe specialists, compare to generalist | Interpretable primitive patterns |
| H4: Negative learning prevents repeat failures | Learn censors from failures | Reduction in repeated error types |
| H5: O(1) caching provides speedup | Cache proofs, measure hit rate | Latency reduction, memory bounds |
| H6: Orthogonal validation catches errors | Multi-validator committee | Zero errors in auto-accepted |

## Why This Matters

This research program addresses fundamental questions:
1. **Efficiency**: Can we get GPT-4-level reasoning from ensembles of 0.5B specialists?
2. **Interpretability**: Can we extract "what the model knows" as semantic primitive patterns?
3. **Safety**: Can orthogonal validation + negative learning guarantee zero errors?
4. **Architecture**: Is brain-like specialization + routing a viable alternative to monolithic models?

The answer to all four could reshape how we build AI systems.

## Related Concepts

- [[Society of Mind]] — Multi-agent cognitive architecture
- [[Negative Learning]] — Learning from failures
- [[Geometric Semantic Encoding]] — Semantic encoding system
- [[relational-ai]] — Relational AI system architecture
