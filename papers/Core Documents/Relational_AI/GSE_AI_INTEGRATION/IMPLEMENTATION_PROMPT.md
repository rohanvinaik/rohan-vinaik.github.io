---
tags: [paper, reference]
type: reference
stream: semantic-ai
concepts: [relational-ai, Geometric Semantic Encoding, Society of Mind]
---

# Relational AI Implementation Prompt

## For LLM Coding Agents

**Version**: 1.0  
**Date**: January 2026  
**Estimated Scope**: 40-60 hours of implementation work

---

## Mission Statement

You are implementing the **Relational AI** system—a four-layer architecture for genuine artificial intelligence based on mathematical dynamics rather than statistical pattern matching. This document provides everything you need to complete the implementation.

**The core insight**: GSE (Geometric Semantic Encoding) provides a domain-agnostic pattern for encoding arbitrary problem spaces into computable representations. The mathematical engines operate on these representations. The Society of Mind orchestrates meaning. The surface layer interfaces with humans.

**Your job**: Connect the existing pieces, implement the missing components, and validate the full pipeline.

---

## Project Locations

```
/Users/rohanvinaik/gse/                    # GSE implementation (Layer 0) - MOSTLY COMPLETE
/Users/rohanvinaik/relational-ai/          # Relational AI (Layers 1-2-Surface) - SCAFFOLDED
/Users/rohanvinaik/rohan-vinaik.github.io/papers/Core Documents/GSE/GSE_AI_INTEGRATION/
                                           # Architecture documentation
```

---

## Architecture Summary

```
┌─────────────────────────────────────────────────────────────────────────────────┐
│                        SURFACE LAYER                                            │
│   Human ↔ System interface (Tinker-distilled LLM)                               │
│   Status: NOT IMPLEMENTED                                                       │
└───────────────────────────────────────────────────────────────────────────────┬─┘
                                                                                │
┌───────────────────────────────────────────────────────────────────────────────▼─┐
│                        LAYER 2: Society of Mind                                 │
│   8 mutually-teaching networks, ⟨K,T,I⟩ control, Kuramoto coherence             │
│   Status: SCAFFOLDED - needs implementation                                     │
└───────────────────────────────────────────────────────────────────────────────┬─┘
                                                                                │
┌───────────────────────────────────────────────────────────────────────────────▼─┐
│                        LAYER 1: Mathematical Engines                            │
│   Precision fusion, Hopfield attractors, set-theoretic reasoning                │
│   Status: SCAFFOLDED - needs implementation                                     │
└───────────────────────────────────────────────────────────────────────────────┬─┘
                                                                                │
┌───────────────────────────────────────────────────────────────────────────────▼─┐
│                        LAYER 0: GSE (Domain Encoding)                           │
│   73 primitives, 8192-dim HDC vectors, 5 learning networks                      │
│   Status: COMPLETE - 8/8 tests pass                                             │
└─────────────────────────────────────────────────────────────────────────────────┘
```

---

## Part 1: What Already Exists

### 1.1 GSE (Layer 0) - COMPLETE

**Location**: `/Users/rohanvinaik/gse/`

**Key Files**:
```
gse/
├── gse/
│   ├── api/
│   │   ├── encoder.py          # GSEEncoder - USE THIS
│   │   ├── decoder.py          # GSEDecoder
│   │   └── trace.py            # OperationTrace, TokenTrace, OperatorTrace
│   ├── primitives_v2.py        # 73 word-scale + 24 sentence-scale primitives
│   ├── vectors_v2.py           # HadamardOTPBasis - 8192-dim vectors
│   ├── patterns/
│   │   └── networks_v2.py      # 5 Hebbian learning networks
│   └── verification/
│       └── proof_suite.py      # Run this to verify GSE works
└── lexicon.db                  # SQLite: 18,622 lexemes
```

**How to use GSE**:
```python
from gse.api import GSEEncoder

encoder = GSEEncoder(strict=False)
trace = encoder.encode("The dog is cuter than the cat")

# What you get:
trace.vector              # SparseVector (8192-dim)
trace.tokens              # List[TokenTrace] - per-word decomposition
trace.operators           # List[OperatorTrace] - detected operators like COMP_THAN
trace.final_nnz           # Number of non-zero dimensions
trace.vector_hash         # Deterministic hash for reproducibility
```

**Verification**:
```bash
cd /Users/rohanvinaik/gse
python -m gse.verification.proof_suite
# Should output: 8/8 TESTS PASSED
```

### 1.2 Relational AI Scaffolding - PARTIAL

**Location**: `/Users/rohanvinaik/relational-ai/`

**Existing scaffolds** (have structure, need implementation):
```
src/
├── encoding_bridge.py          # GSE integration point - EXISTS, needs completion
├── agents/
│   ├── hopfield.py             # Hopfield networks - SCAFFOLD
│   ├── liquid_nn.py            # Liquid NNs - SCAFFOLD
│   └── reservoir.py            # Reservoir computing - SCAFFOLD
├── consensus/
│   ├── collision.py            # Collision dynamics - EXISTS, uses LLMs currently
│   └── resonance.py            # ResonanceEngine - EXISTS
├── memory/
│   └── k_lines.py              # K-line storage - EXISTS, needs Hopfield integration
├── routing/
│   └── adaptive_router.py      # Routing logic - EXISTS
├── math_agents/                # EMPTY - needs implementation
├── society_of_mind/            # EMPTY - needs implementation
└── distillation/
    ├── corpus_classifier.py    # EXISTS
    ├── teacher_generator.py    # EXISTS
    └── model_config.py         # EXISTS - 25 model configs
```

---

## Part 2: Implementation Tasks

### Task 1: Complete the Encoding Bridge

**File**: `/Users/rohanvinaik/relational-ai/src/encoding_bridge.py`

**Current state**: Exists but incomplete.

**Required implementation**:

```python
"""
encoding_bridge.py - Complete implementation

This module bridges GSE (Layer 0) to the mathematical engines (Layer 1).
"""

import sys
sys.path.insert(0, '/Users/rohanvinaik/gse')

from dataclasses import dataclass
from typing import Dict, List, Optional, Set
import numpy as np

from gse.api import GSEEncoder
from gse.api.trace import OperationTrace, TokenTrace, OperatorTrace


@dataclass
class SparseVector:
    """
    8192-dimensional sparse ternary vector.
    
    This is the universal representation that all layers operate on.
    """
    positive_indices: np.ndarray  # Indices with +1
    negative_indices: np.ndarray  # Indices with -1
    dimension: int = 8192
    
    def to_dense(self) -> np.ndarray:
        """Convert to dense numpy array."""
        dense = np.zeros(self.dimension)
        dense[self.positive_indices] = 1
        dense[self.negative_indices] = -1
        return dense
    
    @classmethod
    def from_dense(cls, dense: np.ndarray, threshold: float = 0.5) -> 'SparseVector':
        """Create sparse vector from dense array."""
        positive = np.where(dense > threshold)[0]
        negative = np.where(dense < -threshold)[0]
        return cls(positive_indices=positive, negative_indices=negative)
    
    def cosine(self, other: 'SparseVector') -> float:
        """Compute cosine similarity."""
        d1 = self.to_dense()
        d2 = other.to_dense()
        norm1 = np.linalg.norm(d1)
        norm2 = np.linalg.norm(d2)
        if norm1 == 0 or norm2 == 0:
            return 0.0
        return np.dot(d1, d2) / (norm1 * norm2)
    
    @property
    def nnz(self) -> int:
        """Number of non-zero elements."""
        return len(self.positive_indices) + len(self.negative_indices)


@dataclass
class EncodedInput:
    """
    Complete encoded representation passed from Layer 0 to Layer 1.
    
    This is THE interface between GSE and the mathematical engines.
    """
    vector: SparseVector              # 8192-dim HDC representation
    bank_activations: Dict[str, float]  # Which semantic banks are active (0-1)
    operators: List[OperatorTrace]    # Detected compositional operators
    confidence: float                 # Parse completeness (0-1)
    trace: OperationTrace             # Full GSE trace for debugging
    entities: List[str]               # Extracted entity lemmas
    attributes: Dict[str, float]      # Extracted attribute activations


# Bank names and their dimension ranges
BANKS = {
    'SUBSTANTIVES': (0, 1024),
    'QUANTITY': (1024, 2048),
    'EVALUATORS': (2048, 3072),
    'MENTAL': (3072, 4096),
    'ACTION': (4096, 5120),
    'TEMPORAL': (5120, 6144),
    'SPATIAL': (6144, 7168),
    'LOGICAL': (7168, 8192),
}


class UnifiedEncoder:
    """
    Bridge between GSE and Relational AI.
    
    Usage:
        encoder = UnifiedEncoder()
        encoded = encoder.encode("Help me plan my day")
        
        # Route based on bank activations
        if encoded.bank_activations['TEMPORAL'] > 0.3:
            activate_temporal_network()
    """
    
    def __init__(self):
        self.gse = GSEEncoder(strict=False)
        
    def encode(self, text: str) -> EncodedInput:
        """
        Encode natural language to structured representation.
        
        Args:
            text: Natural language input
            
        Returns:
            EncodedInput with vector, bank activations, operators, etc.
        """
        # Get GSE encoding
        trace = self.gse.encode(text)
        
        # Convert GSE vector to our SparseVector format
        vector = self._convert_vector(trace)
        
        # Compute bank activations for routing
        bank_activations = self._compute_bank_activations(vector)
        
        # Extract entities (words with SOMEONE or SOMETHING primitives)
        entities = self._extract_entities(trace)
        
        # Extract attribute activations
        attributes = self._extract_attributes(trace)
        
        # Compute confidence score
        confidence = self._compute_confidence(trace, text)
        
        return EncodedInput(
            vector=vector,
            bank_activations=bank_activations,
            operators=trace.operators,
            confidence=confidence,
            trace=trace,
            entities=entities,
            attributes=attributes,
        )
    
    def _convert_vector(self, trace: OperationTrace) -> SparseVector:
        """Convert GSE's vector format to our SparseVector."""
        # GSE uses a custom sparse format - extract indices
        gse_vec = trace.vector
        
        # Handle different GSE vector formats
        if hasattr(gse_vec, 'positive_indices'):
            return SparseVector(
                positive_indices=np.array(gse_vec.positive_indices),
                negative_indices=np.array(gse_vec.negative_indices),
            )
        elif hasattr(gse_vec, 'to_dense'):
            dense = gse_vec.to_dense()
            return SparseVector.from_dense(dense)
        else:
            # Fallback: assume it's array-like
            dense = np.array(gse_vec)
            return SparseVector.from_dense(dense)
    
    def _compute_bank_activations(self, vector: SparseVector) -> Dict[str, float]:
        """
        Compute activation level for each semantic bank.
        
        This is the PRIMARY routing signal for Layer 2.
        High activation in a bank means the input involves that semantic category.
        """
        dense = vector.to_dense()
        activations = {}
        
        for bank_name, (start, end) in BANKS.items():
            bank_slice = dense[start:end]
            # Activation = fraction of non-zero elements
            activation = np.count_nonzero(bank_slice) / (end - start)
            activations[bank_name] = activation
            
        return activations
    
    def _extract_entities(self, trace: OperationTrace) -> List[str]:
        """Extract entity lemmas from trace."""
        entities = []
        for token in trace.tokens:
            word_prims = set(token.word_primitives) if hasattr(token, 'word_primitives') else set()
            if 'SOMEONE' in word_prims or 'SOMETHING' in word_prims:
                entities.append(token.lemma)
        return entities
    
    def _extract_attributes(self, trace: OperationTrace) -> Dict[str, float]:
        """Extract attribute activations (GOOD, BAD, BIG, SMALL, etc.)."""
        attributes = {}
        for token in trace.tokens:
            word_prims = set(token.word_primitives) if hasattr(token, 'word_primitives') else set()
            for attr in ['GOOD', 'BAD', 'BIG', 'SMALL', 'FAST', 'SLOW']:
                if attr in word_prims:
                    attributes[attr] = attributes.get(attr, 0) + 1.0
        return attributes
    
    def _compute_confidence(self, trace: OperationTrace, original_text: str) -> float:
        """
        Compute parse confidence score.
        
        Factors:
        - OOV ratio (fewer unknown words = higher confidence)
        - Operator detection (detected operators = higher confidence)
        - Bank activation coherence (focused activation = higher confidence)
        """
        # Factor 1: Token coverage
        total_tokens = len(trace.tokens)
        if total_tokens == 0:
            return 0.0
            
        tokens_with_primitives = sum(
            1 for t in trace.tokens 
            if hasattr(t, 'word_primitives') and len(t.word_primitives) > 0
        )
        coverage = tokens_with_primitives / total_tokens
        
        # Factor 2: Operator detection
        operator_bonus = min(0.2, len(trace.operators) * 0.1)
        
        # Factor 3: Bank coherence (entropy-based)
        bank_acts = self._compute_bank_activations(self._convert_vector(trace))
        values = list(bank_acts.values())
        total = sum(values) + 1e-6
        probs = [v / total for v in values]
        entropy = -sum(p * np.log(p + 1e-6) for p in probs if p > 0)
        max_entropy = np.log(len(BANKS))
        coherence = 1 - (entropy / max_entropy)  # Low entropy = high coherence
        
        # Combine factors
        confidence = 0.6 * coverage + 0.2 * operator_bonus + 0.2 * coherence
        return min(1.0, confidence)


# Convenience function
def encode(text: str) -> EncodedInput:
    """Encode text using the global encoder."""
    global _encoder
    if '_encoder' not in globals():
        _encoder = UnifiedEncoder()
    return _encoder.encode(text)
```

**Test this implementation**:
```python
# Test script
from encoding_bridge import UnifiedEncoder

encoder = UnifiedEncoder()

# Test 1: Basic encoding
result = encoder.encode("The dog is cuter than the cat")
print(f"Vector NNZ: {result.vector.nnz}")
print(f"Bank activations: {result.bank_activations}")
print(f"Operators: {[op.operator for op in result.operators]}")
print(f"Confidence: {result.confidence}")

# Test 2: Temporal query
result2 = encoder.encode("What time is the meeting tomorrow?")
assert result2.bank_activations['TEMPORAL'] > 0.2, "Should detect temporal content"

# Test 3: Logical query
result3 = encoder.encode("If it rains, I will stay home")
assert result3.bank_activations['LOGICAL'] > 0.1, "Should detect logical content"
```

---

### Task 2: Implement Mathematical Engines (Layer 1)

**Location**: Create `/Users/rohanvinaik/relational-ai/src/math_agents/`

**Create these files**:

#### 2.1 `precision_fusion.py`

```python
"""
Precision-Weighted Bayesian Fusion

Optimal combination of multiple signals weighted by their precision (inverse variance).

E[θ] = Σᵢ (precisionᵢ / Σⱼ precisionⱼ) × signalᵢ

This appears in:
- Kalman filtering
- Market microstructure (Kyle's λ)
- Epidemiological ensemble forecasting
"""

import numpy as np
from typing import List, Tuple
from ..encoding_bridge import SparseVector


def precision_weighted_fusion(
    signals: List[Tuple[SparseVector, float]]
) -> Tuple[SparseVector, float]:
    """
    Combine multiple HDC signals weighted by precision.
    
    Args:
        signals: List of (vector, precision) tuples
                 precision ∈ (0, ∞), higher = more reliable
    
    Returns:
        (fused_vector, combined_precision)
    """
    if not signals:
        raise ValueError("No signals to fuse")
    
    if len(signals) == 1:
        return signals[0]
    
    # Compute weights from precisions
    total_precision = sum(p for _, p in signals)
    weights = [p / total_precision for _, p in signals]
    
    # Weighted combination in dense space
    dimension = signals[0][0].dimension
    fused = np.zeros(dimension)
    
    for (vector, _), weight in zip(signals, weights):
        fused += weight * vector.to_dense()
    
    # Combined precision (inverse of combined variance)
    # Under independence: 1/σ²_combined = Σ 1/σ²_i
    combined_precision = total_precision
    
    return SparseVector.from_dense(fused), combined_precision


def compute_precision_from_history(
    agent_name: str,
    outcomes: List[bool],
    prior_precision: float = 1.0,
    learning_rate: float = 0.1
) -> float:
    """
    Compute precision for an agent based on historical success.
    
    Args:
        agent_name: Name of the agent
        outcomes: List of True (success) / False (failure)
        prior_precision: Starting precision value
        learning_rate: How fast to update
        
    Returns:
        Current precision estimate
    """
    precision = prior_precision
    
    for outcome in outcomes:
        if outcome:
            precision *= (1 + learning_rate)
        else:
            precision *= (1 - learning_rate)
            
    return max(0.01, precision)  # Floor to prevent division by zero
```

#### 2.2 `hopfield_memory.py`

```python
"""
Hopfield Network for K-Line Memory

K-lines (Minsky's concept) as attractors in an energy landscape.

E = -½ Σᵢⱼ wᵢⱼsᵢsⱼ

Properties:
- Storage capacity: ~0.14N patterns for N neurons
- Content-addressable: partial query → full pattern
- Associative: similar queries → similar attractors
"""

import numpy as np
from typing import List, Optional, Tuple
from dataclasses import dataclass
from ..encoding_bridge import SparseVector


@dataclass
class StoredPattern:
    """A pattern stored in the Hopfield network."""
    pattern: SparseVector
    metadata: dict  # Any associated data (query text, response, timestamp, etc.)
    strength: float = 1.0  # How strongly this pattern is stored


class HopfieldKLines:
    """
    K-line memory implemented as Hopfield network.
    
    Usage:
        memory = HopfieldKLines(dimension=8192)
        
        # Store successful query-response pair
        memory.store(query_vector, metadata={'response': 'The answer is...'})
        
        # Retrieve similar pattern
        result = memory.retrieve(new_query_vector)
        print(result.metadata['response'])
    """
    
    def __init__(self, dimension: int = 8192, capacity: int = 1000):
        self.dimension = dimension
        self.capacity = capacity
        self.W = np.zeros((dimension, dimension))  # Weight matrix
        self.patterns: List[StoredPattern] = []
        
    def store(self, pattern: SparseVector, metadata: dict = None, strength: float = 1.0):
        """
        Store pattern as attractor using Hebbian learning.
        
        Δw_ij = strength × s_i × s_j
        """
        if len(self.patterns) >= self.capacity:
            # Remove weakest pattern
            self._prune_weakest()
            
        p = pattern.to_dense()
        
        # Hebbian update: w_ij += s_i * s_j
        self.W += strength * np.outer(p, p)
        np.fill_diagonal(self.W, 0)  # No self-connections
        
        self.patterns.append(StoredPattern(
            pattern=pattern,
            metadata=metadata or {},
            strength=strength,
        ))
        
    def retrieve(
        self, 
        probe: SparseVector, 
        max_iterations: int = 100,
        async_update: bool = True
    ) -> Optional[StoredPattern]:
        """
        Retrieve pattern by settling into nearest attractor basin.
        
        Args:
            probe: Query vector
            max_iterations: Maximum settling steps
            async_update: If True, update neurons one at a time (more stable)
            
        Returns:
            Nearest stored pattern, or None if no convergence
        """
        state = probe.to_dense().copy()
        
        for iteration in range(max_iterations):
            if async_update:
                # Asynchronous update: one neuron at a time
                for i in np.random.permutation(self.dimension):
                    h = self.W[i] @ state
                    state[i] = 1 if h > 0 else (-1 if h < 0 else state[i])
            else:
                # Synchronous update: all neurons at once
                new_state = np.sign(self.W @ state)
                new_state[new_state == 0] = state[new_state == 0]
                state = new_state
                
            # Check for convergence
            final_vec = SparseVector.from_dense(state)
            best_match = self._find_closest_pattern(final_vec)
            
            if best_match and best_match.pattern.cosine(final_vec) > 0.95:
                return best_match
                
        # Return best match even if not fully converged
        return self._find_closest_pattern(SparseVector.from_dense(state))
    
    def _find_closest_pattern(self, vector: SparseVector) -> Optional[StoredPattern]:
        """Find the stored pattern most similar to the given vector."""
        if not self.patterns:
            return None
            
        best_pattern = None
        best_similarity = -1
        
        for stored in self.patterns:
            sim = vector.cosine(stored.pattern)
            if sim > best_similarity:
                best_similarity = sim
                best_pattern = stored
                
        return best_pattern
    
    def _prune_weakest(self):
        """Remove the weakest pattern to make room."""
        if not self.patterns:
            return
            
        # Find pattern with lowest strength
        weakest_idx = min(range(len(self.patterns)), 
                         key=lambda i: self.patterns[i].strength)
        
        # Remove its contribution from weights
        p = self.patterns[weakest_idx].pattern.to_dense()
        strength = self.patterns[weakest_idx].strength
        self.W -= strength * np.outer(p, p)
        
        del self.patterns[weakest_idx]
        
    def strengthen(self, pattern: SparseVector, factor: float = 1.1):
        """Strengthen a pattern (after successful use)."""
        best = self._find_closest_pattern(pattern)
        if best and best.pattern.cosine(pattern) > 0.8:
            best.strength *= factor
            # Reinforce in weight matrix
            p = best.pattern.to_dense()
            self.W += (factor - 1) * best.strength * np.outer(p, p)
            np.fill_diagonal(self.W, 0)
            
    def weaken(self, pattern: SparseVector, factor: float = 0.9):
        """Weaken a pattern (after failed use)."""
        best = self._find_closest_pattern(pattern)
        if best and best.pattern.cosine(pattern) > 0.8:
            old_strength = best.strength
            best.strength *= factor
            # Reduce in weight matrix
            p = best.pattern.to_dense()
            self.W -= (old_strength - best.strength) * np.outer(p, p)
```

#### 2.3 `kuramoto.py`

```python
"""
Kuramoto Synchronization for Coherence Measurement

Models components as coupled oscillators:
θ̇ᵢ = ωᵢ + (K/N) Σⱼ sin(θⱼ - θᵢ)

Order parameter r = |N⁻¹ Σⱼ exp(iθⱼ)|
- r = 0: Incoherent (destructive collision)
- r = 1: Fully synchronized (constructive collision)
- 0.2 < r < 0.7: Interference zone (creativity emerges here)
"""

import numpy as np
from typing import List, Dict, Tuple
from ..encoding_bridge import SparseVector, BANKS


def compute_phase_from_vector(vector: SparseVector) -> float:
    """
    Extract a "phase" from an HDC vector based on dominant bank.
    
    Maps the 8 semantic banks to 8 phase angles around the unit circle.
    """
    dense = vector.to_dense()
    
    # Compute bank magnitudes
    bank_mags = {}
    for bank_name, (start, end) in BANKS.items():
        bank_slice = dense[start:end]
        bank_mags[bank_name] = np.sum(np.abs(bank_slice))
    
    # Find dominant bank
    dominant = max(bank_mags, key=bank_mags.get)
    bank_idx = list(BANKS.keys()).index(dominant)
    
    # Map to phase angle [0, 2π)
    phase = (bank_idx / len(BANKS)) * 2 * np.pi
    
    # Add small offset based on second-dominant bank for finer resolution
    sorted_banks = sorted(bank_mags.items(), key=lambda x: x[1], reverse=True)
    if len(sorted_banks) > 1:
        second_idx = list(BANKS.keys()).index(sorted_banks[1][0])
        phase += (second_idx / len(BANKS)) * 0.1
        
    return phase


def compute_order_parameter(vectors: List[SparseVector]) -> float:
    """
    Compute Kuramoto order parameter r.
    
    r ∈ [0, 1]:
    - r ≈ 0: Vectors point in completely different "directions"
    - r ≈ 1: Vectors are aligned (same dominant semantics)
    
    This measures COHERENCE among competing signals.
    """
    if not vectors:
        return 0.0
    
    if len(vectors) == 1:
        return 1.0
        
    phases = [compute_phase_from_vector(v) for v in vectors]
    
    # Order parameter: r = |mean(exp(i*θ))|
    complex_phases = np.exp(1j * np.array(phases))
    r = np.abs(np.mean(complex_phases))
    
    return r


def classify_collision(r: float) -> str:
    """
    Classify collision type based on order parameter.
    
    Returns:
        'constructive': High agreement, high confidence
        'interference': Partial agreement, creative potential
        'destructive': Low agreement, low confidence
    """
    if r > 0.7:
        return 'constructive'
    elif r > 0.2:
        return 'interference'
    else:
        return 'destructive'


def simulate_synchronization(
    vectors: List[SparseVector],
    coupling_strength: float = 1.0,
    natural_frequencies: List[float] = None,
    dt: float = 0.1,
    steps: int = 100
) -> Tuple[float, List[float]]:
    """
    Simulate Kuramoto dynamics to find equilibrium coherence.
    
    θ̇ᵢ = ωᵢ + (K/N) Σⱼ sin(θⱼ - θᵢ)
    
    Args:
        vectors: HDC vectors to synchronize
        coupling_strength: K in Kuramoto model
        natural_frequencies: ωᵢ for each oscillator (default: all equal)
        dt: Time step
        steps: Number of simulation steps
        
    Returns:
        (final_order_parameter, phase_trajectory)
    """
    N = len(vectors)
    phases = np.array([compute_phase_from_vector(v) for v in vectors])
    
    if natural_frequencies is None:
        natural_frequencies = np.ones(N)
    else:
        natural_frequencies = np.array(natural_frequencies)
    
    r_trajectory = []
    
    for _ in range(steps):
        # Compute order parameter
        complex_phases = np.exp(1j * phases)
        r = np.abs(np.mean(complex_phases))
        r_trajectory.append(r)
        
        # Kuramoto update
        for i in range(N):
            coupling_sum = sum(np.sin(phases[j] - phases[i]) for j in range(N))
            phases[i] += dt * (natural_frequencies[i] + 
                               (coupling_strength / N) * coupling_sum)
            
        # Keep phases in [0, 2π)
        phases = phases % (2 * np.pi)
    
    final_r = np.abs(np.mean(np.exp(1j * phases)))
    return final_r, r_trajectory
```

#### 2.4 `set_reasoning.py`

```python
"""
Set-Theoretic Reasoning

Implements GSE operators as set-theoretic operations:
- COMP_THAN: Set difference (A > B means A has more of attribute than B)
- COMP_AS: Set equality 
- COMP_BECAUSE: Causal dependency
- COMP_IF: Conditional
"""

import numpy as np
from typing import Tuple, Optional, List
from dataclasses import dataclass
from ..encoding_bridge import SparseVector, EncodedInput, BANKS


@dataclass
class ReasoningResult:
    """Result of a reasoning operation."""
    truth_value: Optional[bool]  # None if indeterminate
    confidence: float            # 0-1
    explanation: str             # Human-readable explanation


# Attribute primitives and their bank locations
ATTRIBUTE_PRIMITIVES = {
    'BIG': 'EVALUATORS',
    'SMALL': 'EVALUATORS', 
    'GOOD': 'EVALUATORS',
    'BAD': 'EVALUATORS',
    'FAST': 'ACTION',  # Associated with movement
    'SLOW': 'ACTION',
}


class SetTheoreticReasoner:
    """
    Evaluate set-theoretic operations on HDC vectors.
    
    Usage:
        reasoner = SetTheoreticReasoner()
        
        # "Is the dog bigger than the cat?"
        result = reasoner.evaluate_than(dog_vector, cat_vector, 'BIG')
        print(result.truth_value, result.confidence)
    """
    
    def evaluate_than(
        self, 
        arg1: SparseVector, 
        arg2: SparseVector, 
        attribute: str
    ) -> ReasoningResult:
        """
        Evaluate "arg1 is more [attribute] than arg2"
        
        Implementation: Compare attribute activation in both vectors.
        """
        # Get attribute bank
        if attribute not in ATTRIBUTE_PRIMITIVES:
            return ReasoningResult(
                truth_value=None,
                confidence=0.0,
                explanation=f"Unknown attribute: {attribute}"
            )
            
        bank_name = ATTRIBUTE_PRIMITIVES[attribute]
        start, end = BANKS[bank_name]
        
        # Extract attribute region from both vectors
        d1 = arg1.to_dense()
        d2 = arg2.to_dense()
        
        a1_attr = np.sum(np.abs(d1[start:end]))
        a2_attr = np.sum(np.abs(d2[start:end]))
        
        # Compare
        if a1_attr > a2_attr:
            truth = True
            diff = a1_attr - a2_attr
        elif a2_attr > a1_attr:
            truth = False
            diff = a2_attr - a1_attr
        else:
            truth = None
            diff = 0
            
        # Confidence based on magnitude of difference
        total = a1_attr + a2_attr + 1e-6
        confidence = diff / total
        
        return ReasoningResult(
            truth_value=truth,
            confidence=confidence,
            explanation=f"arg1 {attribute}={a1_attr:.2f}, arg2 {attribute}={a2_attr:.2f}"
        )
    
    def evaluate_equality(
        self,
        arg1: SparseVector,
        arg2: SparseVector,
        attribute: str = None
    ) -> ReasoningResult:
        """
        Evaluate "arg1 is as [attribute] as arg2" or general equality.
        """
        if attribute:
            # Compare specific attribute
            result = self.evaluate_than(arg1, arg2, attribute)
            if result.truth_value is None or result.confidence < 0.1:
                return ReasoningResult(
                    truth_value=True,
                    confidence=1.0 - result.confidence,
                    explanation="Approximately equal"
                )
            return ReasoningResult(
                truth_value=False,
                confidence=result.confidence,
                explanation="Not equal: " + result.explanation
            )
        else:
            # General similarity
            sim = arg1.cosine(arg2)
            return ReasoningResult(
                truth_value=sim > 0.8,
                confidence=sim,
                explanation=f"Similarity: {sim:.3f}"
            )
    
    def evaluate_transitivity(
        self,
        relations: List[Tuple[SparseVector, SparseVector, str]]
    ) -> ReasoningResult:
        """
        Evaluate transitive chain: A > B, B > C → A > C
        
        Args:
            relations: List of (arg1, arg2, attribute) tuples
                       representing arg1 > arg2 on attribute
        """
        if len(relations) < 2:
            return ReasoningResult(None, 0.0, "Need at least 2 relations")
            
        # Check that chain is connected (arg2 of each = arg1 of next)
        # and all relations hold
        min_confidence = 1.0
        
        for i, (a1, a2, attr) in enumerate(relations):
            result = self.evaluate_than(a1, a2, attr)
            if result.truth_value is not True:
                return ReasoningResult(
                    truth_value=False,
                    confidence=1.0 - result.confidence,
                    explanation=f"Relation {i+1} does not hold"
                )
            min_confidence = min(min_confidence, result.confidence)
            
        # All relations hold → transitivity holds
        return ReasoningResult(
            truth_value=True,
            confidence=min_confidence,
            explanation="Transitive chain verified"
        )
```

#### 2.5 `__init__.py`

```python
"""
Mathematical Engines for Layer 1

These are pure mathematical operations on HDC vectors.
No LLMs, no learned weights (except Hopfield which learns patterns).
"""

from .precision_fusion import precision_weighted_fusion, compute_precision_from_history
from .hopfield_memory import HopfieldKLines, StoredPattern
from .kuramoto import (
    compute_order_parameter, 
    classify_collision,
    simulate_synchronization
)
from .set_reasoning import SetTheoreticReasoner, ReasoningResult

__all__ = [
    'precision_weighted_fusion',
    'compute_precision_from_history',
    'HopfieldKLines',
    'StoredPattern',
    'compute_order_parameter',
    'classify_collision', 
    'simulate_synchronization',
    'SetTheoreticReasoner',
    'ReasoningResult',
]
```

---

### Task 3: Implement Society of Mind (Layer 2)

**Location**: Create `/Users/rohanvinaik/relational-ai/src/society_of_mind/`

#### 3.1 `kti_control.py`

```python
"""
⟨K, T, I⟩ Control System

K = Constraints: Boundary conditions (spectral radius of interaction matrix)
T = Topology: Exploration vs exploitation (entropy of activation distribution)  
I = Intentional vectors: Precision weights per agent (signal reliability)

This is the "physics" layer that governs system dynamics.
"""

from dataclasses import dataclass, field
from typing import Dict, List, Optional
import numpy as np


@dataclass
class KTIState:
    """Current state of ⟨K, T, I⟩ control parameters."""
    
    K: float = 0.5  # Coupling strength [0, 1]
                     # Low K = independent agents
                     # High K = strongly coupled (consensus-seeking)
    
    T: float = 0.5  # Temperature [0, 1]
                     # Low T = exploitation (use known patterns)
                     # High T = exploration (try new combinations)
    
    I: Dict[str, float] = field(default_factory=dict)
    # Precision weights per agent
    # Higher = more trusted = more weight in fusion


@dataclass
class InteractionOutcome:
    """Outcome of a single interaction for learning."""
    success: bool
    coherence: float                    # Kuramoto order parameter
    contributing_agents: List[str]      # Which agents participated
    pattern: 'SparseVector'             # The input/output pattern
    user_feedback: Optional[str] = None # Explicit feedback if any


class KTIController:
    """
    Adaptive control of system dynamics.
    
    Adjusts ⟨K, T, I⟩ based on interaction outcomes to maintain
    optimal operating regime (near criticality).
    """
    
    def __init__(self):
        self.state = KTIState()
        self.history: List[InteractionOutcome] = []
        
        # Initialize default precision weights
        self.state.I = {
            'temporal': 0.5,
            'spatial': 0.5,
            'fidelity': 0.5,
            'cross_dim': 0.5,
            'censor': 0.5,
            'k_lines': 0.5,
            'sequence': 0.5,
            'narrative': 0.5,
        }
        
    def update_from_outcome(self, outcome: InteractionOutcome):
        """Update control parameters based on interaction outcome."""
        self.history.append(outcome)
        
        # Update T based on coherence
        if outcome.coherence < 0.3:
            # Low coherence → increase exploration
            self.state.T = min(1.0, self.state.T + 0.1)
        elif outcome.coherence > 0.8:
            # High coherence → can reduce exploration
            self.state.T = max(0.1, self.state.T - 0.05)
            
        # Update K based on success
        if outcome.success:
            # Success with current coupling → reinforce
            pass  # K stays the same
        else:
            # Failure → try different coupling
            if outcome.coherence > 0.7:
                # High coherence but failed → reduce coupling (more independence)
                self.state.K = max(0.1, self.state.K - 0.1)
            else:
                # Low coherence and failed → increase coupling
                self.state.K = min(1.0, self.state.K + 0.1)
                
        # Update I (precision weights) for contributing agents
        for agent in outcome.contributing_agents:
            if agent in self.state.I:
                if outcome.success:
                    self.state.I[agent] *= 1.1  # Increase precision
                else:
                    self.state.I[agent] *= 0.9  # Decrease precision
                    
                # Clamp to reasonable range
                self.state.I[agent] = max(0.1, min(2.0, self.state.I[agent]))
                
    def get_exploration_temperature(self) -> float:
        """Get current exploration temperature for sampling."""
        return self.state.T
    
    def get_coupling_strength(self) -> float:
        """Get current coupling strength for Kuramoto."""
        return self.state.K
    
    def get_precision(self, agent: str) -> float:
        """Get precision weight for an agent."""
        return self.state.I.get(agent, 0.5)
    
    def should_explore(self) -> bool:
        """Probabilistic decision: explore or exploit?"""
        return np.random.random() < self.state.T
    
    def detect_regime_shift(self, window: int = 20) -> bool:
        """
        Detect if we're approaching a phase transition.
        
        Signs of critical slowing down:
        - Rising autocorrelation
        - Increasing variance
        """
        if len(self.history) < window:
            return False
            
        recent = self.history[-window:]
        coherences = [o.coherence for o in recent]
        
        # Check for increasing variance
        first_half = coherences[:window//2]
        second_half = coherences[window//2:]
        
        var_increase = np.var(second_half) > 1.5 * np.var(first_half)
        
        # Check for AR(1) coefficient approaching 1
        if len(coherences) > 2:
            ar1 = np.corrcoef(coherences[:-1], coherences[1:])[0, 1]
            critical_slowing = ar1 > 0.8
        else:
            critical_slowing = False
            
        return var_increase or critical_slowing
```

#### 3.2 `networks.py`

```python
"""
The 8 Mutually-Teaching Networks

Each network specializes in a type of processing.
They teach each other through success/failure feedback.
"""

import numpy as np
from typing import Dict, List, Optional, Tuple
from dataclasses import dataclass
from abc import ABC, abstractmethod

from ..encoding_bridge import SparseVector, EncodedInput
from ..math_agents import (
    precision_weighted_fusion,
    HopfieldKLines,
    compute_order_parameter,
    classify_collision
)


@dataclass
class NetworkOutput:
    """Output from a single network."""
    vector: SparseVector
    confidence: float
    metadata: Dict = None


class BaseNetwork(ABC):
    """Base class for Society of Mind networks."""
    
    def __init__(self, name: str):
        self.name = name
        self.precision = 0.5  # Updated by KTI controller
        
    @abstractmethod
    def process(self, encoded: EncodedInput) -> NetworkOutput:
        """Process encoded input and return output."""
        pass
    
    def strengthen(self, pattern: SparseVector):
        """Called when this network contributed to success."""
        pass
    
    def weaken(self, pattern: SparseVector):
        """Called when this network contributed to failure."""
        pass


class TemporalNetwork(BaseNetwork):
    """
    "What happens next?" - Sequence prediction and temporal reasoning.
    
    Activated when TEMPORAL bank is high.
    """
    
    def __init__(self):
        super().__init__('temporal')
        self.patterns = HopfieldKLines(dimension=8192, capacity=500)
        
    def process(self, encoded: EncodedInput) -> NetworkOutput:
        # Try to retrieve similar temporal pattern
        retrieved = self.patterns.retrieve(encoded.vector)
        
        if retrieved and retrieved.pattern.cosine(encoded.vector) > 0.5:
            # Found relevant pattern
            return NetworkOutput(
                vector=retrieved.pattern,
                confidence=retrieved.pattern.cosine(encoded.vector),
                metadata={'source': 'temporal_memory', 'pattern': retrieved.metadata}
            )
        else:
            # No pattern found - return input with low confidence
            return NetworkOutput(
                vector=encoded.vector,
                confidence=0.3,
                metadata={'source': 'temporal_passthrough'}
            )
    
    def strengthen(self, pattern: SparseVector):
        self.patterns.strengthen(pattern)
        
    def weaken(self, pattern: SparseVector):
        self.patterns.weaken(pattern)


class SpatialNetwork(BaseNetwork):
    """
    "What fits here?" - Spatial coherence and layout reasoning.
    
    Activated when SPATIAL bank is high.
    """
    
    def __init__(self):
        super().__init__('spatial')
        self.patterns = HopfieldKLines(dimension=8192, capacity=500)
        
    def process(self, encoded: EncodedInput) -> NetworkOutput:
        retrieved = self.patterns.retrieve(encoded.vector)
        
        if retrieved and retrieved.pattern.cosine(encoded.vector) > 0.5:
            return NetworkOutput(
                vector=retrieved.pattern,
                confidence=retrieved.pattern.cosine(encoded.vector),
                metadata={'source': 'spatial_memory'}
            )
        return NetworkOutput(
            vector=encoded.vector,
            confidence=0.3,
            metadata={'source': 'spatial_passthrough'}
        )


class FidelityNetwork(BaseNetwork):
    """
    "Is this correct?" - Verification and fact-checking.
    
    Activated when LOGICAL bank is high.
    """
    
    def __init__(self):
        super().__init__('fidelity')
        self.verified_facts = HopfieldKLines(dimension=8192, capacity=1000)
        
    def process(self, encoded: EncodedInput) -> NetworkOutput:
        # Check if we have a verified pattern matching this
        retrieved = self.verified_facts.retrieve(encoded.vector)
        
        if retrieved:
            similarity = retrieved.pattern.cosine(encoded.vector)
            if similarity > 0.8:
                return NetworkOutput(
                    vector=retrieved.pattern,
                    confidence=0.9,
                    metadata={'source': 'verified_fact', 'fact': retrieved.metadata}
                )
            elif similarity > 0.5:
                return NetworkOutput(
                    vector=encoded.vector,
                    confidence=0.5,
                    metadata={'source': 'partial_match'}
                )
                
        return NetworkOutput(
            vector=encoded.vector,
            confidence=0.3,
            metadata={'source': 'unverified'}
        )


class CensorNetwork(BaseNetwork):
    """
    "Not this!" - Pattern of things to avoid.
    
    Stores negative patterns (failures, errors, harmful outputs).
    Returns HIGH confidence when input matches a censor pattern (meaning: reject this).
    """
    
    def __init__(self):
        super().__init__('censor')
        self.forbidden_patterns: List[Tuple[SparseVector, str]] = []
        
    def process(self, encoded: EncodedInput) -> NetworkOutput:
        # Check if input matches any forbidden pattern
        for pattern, reason in self.forbidden_patterns:
            if encoded.vector.cosine(pattern) > 0.7:
                # This input is similar to a known bad pattern
                return NetworkOutput(
                    vector=encoded.vector,
                    confidence=0.9,  # High confidence = should be censored
                    metadata={'censored': True, 'reason': reason}
                )
                
        # No match - this pattern is OK
        return NetworkOutput(
            vector=encoded.vector,
            confidence=0.1,  # Low confidence = no censorship needed
            metadata={'censored': False}
        )
    
    def add_forbidden(self, pattern: SparseVector, reason: str):
        """Add a pattern to the censor list."""
        self.forbidden_patterns.append((pattern, reason))
        
    def matches(self, pattern: SparseVector) -> bool:
        """Check if pattern should be censored."""
        for forbidden, _ in self.forbidden_patterns:
            if pattern.cosine(forbidden) > 0.7:
                return True
        return False


class KLineNetwork(BaseNetwork):
    """
    Memory as Hopfield attractors.
    
    This is the primary memory system - stores successful patterns.
    """
    
    def __init__(self):
        super().__init__('k_lines')
        self.memory = HopfieldKLines(dimension=8192, capacity=2000)
        
    def process(self, encoded: EncodedInput) -> NetworkOutput:
        retrieved = self.memory.retrieve(encoded.vector)
        
        if retrieved:
            return NetworkOutput(
                vector=retrieved.pattern,
                confidence=retrieved.strength * retrieved.pattern.cosine(encoded.vector),
                metadata=retrieved.metadata
            )
            
        return NetworkOutput(
            vector=encoded.vector,
            confidence=0.2,
            metadata={'source': 'no_memory_match'}
        )
    
    def store(self, pattern: SparseVector, metadata: dict):
        """Store a new pattern."""
        self.memory.store(pattern, metadata)
        
    def strengthen(self, pattern: SparseVector):
        self.memory.strengthen(pattern)
        
    def weaken(self, pattern: SparseVector):
        self.memory.weaken(pattern)


class SequenceNetwork(BaseNetwork):
    """
    Pattern detection in sequences.
    
    Looks for recurring patterns across multiple inputs.
    """
    
    def __init__(self):
        super().__init__('sequence')
        self.recent_patterns: List[SparseVector] = []
        self.max_history = 10
        
    def process(self, encoded: EncodedInput) -> NetworkOutput:
        # Add to history
        self.recent_patterns.append(encoded.vector)
        if len(self.recent_patterns) > self.max_history:
            self.recent_patterns.pop(0)
            
        # Look for patterns in recent history
        if len(self.recent_patterns) >= 3:
            # Check if current input is similar to earlier patterns
            for i, past in enumerate(self.recent_patterns[:-1]):
                if encoded.vector.cosine(past) > 0.7:
                    # Found repetition
                    return NetworkOutput(
                        vector=encoded.vector,
                        confidence=0.8,
                        metadata={'pattern': 'repetition', 'position': i}
                    )
                    
        return NetworkOutput(
            vector=encoded.vector,
            confidence=0.4,
            metadata={'pattern': 'none_detected'}
        )


class NarrativeNetwork(BaseNetwork):
    """
    Story coherence and narrative structure.
    
    Activated when MENTAL bank is high (thinking, feeling, wanting).
    """
    
    def __init__(self):
        super().__init__('narrative')
        self.story_patterns = HopfieldKLines(dimension=8192, capacity=500)
        
    def process(self, encoded: EncodedInput) -> NetworkOutput:
        # Check for narrative pattern match
        retrieved = self.story_patterns.retrieve(encoded.vector)
        
        if retrieved:
            return NetworkOutput(
                vector=retrieved.pattern,
                confidence=retrieved.pattern.cosine(encoded.vector),
                metadata={'narrative': retrieved.metadata}
            )
            
        return NetworkOutput(
            vector=encoded.vector,
            confidence=0.3,
            metadata={'narrative': 'no_match'}
        )


class CrossDimIntegrator(BaseNetwork):
    """
    Integration across all networks.
    
    This network is ALWAYS active - it votes/integrates other outputs.
    """
    
    def __init__(self):
        super().__init__('cross_dim')
        
    def process(self, encoded: EncodedInput) -> NetworkOutput:
        # This network doesn't process independently
        # It's used in the fusion step
        return NetworkOutput(
            vector=encoded.vector,
            confidence=0.5,
            metadata={'role': 'integrator'}
        )
```

#### 3.3 `society.py`

```python
"""
Society of Mind - Main Orchestration

Coordinates the 8 networks, handles routing, fusion, and learning.
"""

from typing import Dict, List, Optional
from dataclasses import dataclass

from ..encoding_bridge import SparseVector, EncodedInput, BANKS
from ..math_agents import (
    precision_weighted_fusion,
    compute_order_parameter,
    classify_collision
)
from .kti_control import KTIController, InteractionOutcome
from .networks import (
    BaseNetwork,
    TemporalNetwork,
    SpatialNetwork,
    FidelityNetwork,
    CensorNetwork,
    KLineNetwork,
    SequenceNetwork,
    NarrativeNetwork,
    CrossDimIntegrator,
    NetworkOutput
)


@dataclass
class ProcessedOutput:
    """Final output from Society of Mind processing."""
    vector: SparseVector
    coherence: float                   # Kuramoto order parameter
    collision_type: str                # 'constructive', 'interference', 'destructive'
    contributing_networks: List[str]   # Which networks participated
    confidence: float                  # Combined confidence
    censored: bool                     # Whether censor network flagged this
    metadata: Dict                     # Additional info


class SocietyOfMind:
    """
    The Society of Mind orchestrator.
    
    Usage:
        society = SocietyOfMind()
        
        # Process a query
        result = society.process(encoded_input)
        
        # After getting user feedback
        society.learn(result, success=True)
    """
    
    def __init__(self):
        self.networks: Dict[str, BaseNetwork] = {
            'temporal': TemporalNetwork(),
            'spatial': SpatialNetwork(),
            'fidelity': FidelityNetwork(),
            'censor': CensorNetwork(),
            'k_lines': KLineNetwork(),
            'sequence': SequenceNetwork(),
            'narrative': NarrativeNetwork(),
            'cross_dim': CrossDimIntegrator(),
        }
        self.kti = KTIController()
        
    def process(self, encoded: EncodedInput) -> ProcessedOutput:
        """
        Process encoded input through the society of networks.
        
        1. Route to relevant networks based on bank activations
        2. Each network produces output with confidence
        3. Check for censor patterns
        4. Measure coherence (Kuramoto)
        5. Fuse outputs (precision-weighted)
        """
        # Step 1: Route based on bank activations
        active_networks = self._route(encoded.bank_activations)
        
        # Step 2: Each active network produces output
        network_outputs: Dict[str, NetworkOutput] = {}
        for name in active_networks:
            output = self.networks[name].process(encoded)
            network_outputs[name] = output
            
        # Step 3: Check censor
        censor_output = self.networks['censor'].process(encoded)
        censored = censor_output.metadata.get('censored', False)
        
        if censored:
            # Return early with censor flag
            return ProcessedOutput(
                vector=encoded.vector,
                coherence=0.0,
                collision_type='censored',
                contributing_networks=['censor'],
                confidence=0.0,
                censored=True,
                metadata={'censor_reason': censor_output.metadata.get('reason')}
            )
            
        # Step 4: Measure coherence
        vectors = [out.vector for out in network_outputs.values()]
        coherence = compute_order_parameter(vectors)
        collision_type = classify_collision(coherence)
        
        # Step 5: Precision-weighted fusion
        signals = []
        for name, output in network_outputs.items():
            precision = self.kti.get_precision(name) * output.confidence
            signals.append((output.vector, precision))
            
        fused_vector, combined_precision = precision_weighted_fusion(signals)
        
        return ProcessedOutput(
            vector=fused_vector,
            coherence=coherence,
            collision_type=collision_type,
            contributing_networks=list(network_outputs.keys()),
            confidence=combined_precision / len(signals) if signals else 0.0,
            censored=False,
            metadata={
                'network_outputs': {
                    name: {'confidence': out.confidence, 'metadata': out.metadata}
                    for name, out in network_outputs.items()
                }
            }
        )
        
    def _route(self, bank_activations: Dict[str, float]) -> List[str]:
        """
        Determine which networks to activate based on semantic bank activations.
        
        This is where GSE's bank activations translate to network routing.
        """
        active = []
        
        # Temporal reasoning
        if bank_activations.get('TEMPORAL', 0) > 0.2:
            active.extend(['temporal', 'sequence'])
            
        # Spatial reasoning
        if bank_activations.get('SPATIAL', 0) > 0.2:
            active.append('spatial')
            
        # Logical/verification
        if bank_activations.get('LOGICAL', 0) > 0.2:
            active.extend(['fidelity', 'k_lines'])
            
        # Mental states / narrative
        if bank_activations.get('MENTAL', 0) > 0.2:
            active.append('narrative')
            
        # Always include memory and integration
        if 'k_lines' not in active:
            active.append('k_lines')
        active.append('cross_dim')
        
        # Exploration: sometimes activate random networks
        if self.kti.should_explore():
            import random
            extra = random.choice(['temporal', 'spatial', 'fidelity', 'narrative'])
            if extra not in active:
                active.append(extra)
                
        return list(set(active))
    
    def learn(self, output: ProcessedOutput, success: bool, pattern: SparseVector = None):
        """
        Learn from interaction outcome.
        
        Updates:
        - KTI control parameters
        - Network precision weights
        - Individual network patterns
        """
        outcome = InteractionOutcome(
            success=success,
            coherence=output.coherence,
            contributing_networks=output.contributing_networks,
            pattern=pattern or output.vector,
        )
        
        # Update KTI
        self.kti.update_from_outcome(outcome)
        
        # Mutual teaching: all contributing networks learn
        for name in output.contributing_networks:
            network = self.networks.get(name)
            if network:
                if success:
                    network.strengthen(output.vector)
                else:
                    network.weaken(output.vector)
                    
        # If failure, add to censor network
        if not success:
            self.networks['censor'].add_forbidden(
                output.vector, 
                f"Failed interaction at {output.collision_type}"
            )
            
    def store_successful_pattern(self, pattern: SparseVector, metadata: dict):
        """Store a successful pattern in K-line memory."""
        self.networks['k_lines'].store(pattern, metadata)
```

#### 3.4 `grounding.py`

```python
"""
Grounding Layer

Binds deictic expressions (here, now, this) to actual context.
This is the boundary between "zero time" Layer 0 and "physical" Layer 2.
"""

from dataclasses import dataclass, field
from typing import Dict, Optional, List
import numpy as np
from datetime import datetime

from ..encoding_bridge import SparseVector, EncodedInput
from ..encoding.hdc_ops import bind


@dataclass
class ContextState:
    """Current context for grounding deictics."""
    location: Optional[SparseVector] = None
    location_name: str = "unknown"
    
    time: Optional[SparseVector] = None
    time_value: datetime = None
    
    recent_referents: List[SparseVector] = field(default_factory=list)
    recent_referent_names: List[str] = field(default_factory=list)


class ContextAccumulator:
    """
    Accumulates and maintains context over time.
    
    Context decays over time - recent context is stronger.
    """
    
    def __init__(self, decay_rate: float = 0.95):
        self.state = ContextState()
        self.decay_rate = decay_rate
        
    def set_location(self, location_vector: SparseVector, name: str):
        """Set current location."""
        self.state.location = location_vector
        self.state.location_name = name
        
    def set_time(self, time_vector: SparseVector, time_value: datetime = None):
        """Set current time."""
        self.state.time = time_vector
        self.state.time_value = time_value or datetime.now()
        
    def add_referent(self, referent_vector: SparseVector, name: str):
        """Add a new referent (for resolving 'this', 'that')."""
        self.state.recent_referents.insert(0, referent_vector)
        self.state.recent_referent_names.insert(0, name)
        
        # Keep only last 10 referents
        self.state.recent_referents = self.state.recent_referents[:10]
        self.state.recent_referent_names = self.state.recent_referent_names[:10]
        
    def get_location_vector(self) -> Optional[SparseVector]:
        return self.state.location
    
    def get_time_vector(self) -> Optional[SparseVector]:
        return self.state.time
    
    def get_recent_referent(self) -> Optional[SparseVector]:
        if self.state.recent_referents:
            return self.state.recent_referents[0]
        return None


class GroundingLayer:
    """
    Grounds deictic expressions to actual context.
    
    "here" → current location vector
    "now" → current time vector  
    "this" → most recent referent
    """
    
    def __init__(self, context: ContextAccumulator):
        self.context = context
        
    def ground(self, encoded: EncodedInput) -> EncodedInput:
        """
        Replace deictic primitives with bound context values.
        
        Returns a new EncodedInput with grounded vector.
        """
        grounded = encoded.vector.to_dense().copy()
        was_grounded = False
        
        # Check each token for deictic primitives
        for token in encoded.trace.tokens:
            prims = set(token.word_primitives) if hasattr(token, 'word_primitives') else set()
            
            # Ground HERE
            if 'HERE' in prims or 'WHERE' in prims:
                location = self.context.get_location_vector()
                if location:
                    grounded = bind(grounded, location.to_dense())
                    was_grounded = True
                    
            # Ground NOW
            if 'NOW' in prims or 'WHEN' in prims:
                time = self.context.get_time_vector()
                if time:
                    grounded = bind(grounded, time.to_dense())
                    was_grounded = True
                    
            # Ground THIS
            if 'THIS' in prims:
                referent = self.context.get_recent_referent()
                if referent:
                    grounded = bind(grounded, referent.to_dense())
                    was_grounded = True
                    
        if was_grounded:
            return EncodedInput(
                vector=SparseVector.from_dense(grounded),
                bank_activations=encoded.bank_activations,
                operators=encoded.operators,
                confidence=encoded.confidence,
                trace=encoded.trace,
                entities=encoded.entities,
                attributes=encoded.attributes,
            )
        else:
            return encoded
```

#### 3.5 `__init__.py`

```python
"""
Society of Mind - Layer 2

Orchestrates meaning through 8 mutually-teaching networks
with ⟨K, T, I⟩ control dynamics.
"""

from .kti_control import KTIController, KTIState, InteractionOutcome
from .networks import (
    BaseNetwork,
    TemporalNetwork,
    SpatialNetwork,
    FidelityNetwork,
    CensorNetwork,
    KLineNetwork,
    SequenceNetwork,
    NarrativeNetwork,
    CrossDimIntegrator,
)
from .society import SocietyOfMind, ProcessedOutput
from .grounding import GroundingLayer, ContextAccumulator, ContextState

__all__ = [
    'KTIController',
    'KTIState',
    'InteractionOutcome',
    'SocietyOfMind',
    'ProcessedOutput',
    'GroundingLayer',
    'ContextAccumulator',
    'ContextState',
    # Networks
    'BaseNetwork',
    'TemporalNetwork',
    'SpatialNetwork', 
    'FidelityNetwork',
    'CensorNetwork',
    'KLineNetwork',
    'SequenceNetwork',
    'NarrativeNetwork',
    'CrossDimIntegrator',
]
```

---

### Task 4: Implement the Full Pipeline

**File**: `/Users/rohanvinaik/relational-ai/src/core/full_pipeline.py`

```python
"""
Full Relational AI Pipeline

Connects all layers: GSE → Math Engines → Society of Mind → Output
"""

from typing import Dict, Optional
from dataclasses import dataclass

from ..encoding_bridge import UnifiedEncoder, EncodedInput
from ..society_of_mind import (
    SocietyOfMind, 
    ProcessedOutput,
    GroundingLayer,
    ContextAccumulator
)


@dataclass
class PipelineResult:
    """Complete result from the Relational AI pipeline."""
    # Input
    raw_input: str
    
    # Layer 0
    encoded: EncodedInput
    
    # Layer 2
    processed: ProcessedOutput
    
    # Trace for interpretability
    trace: Dict
    
    def is_successful(self) -> bool:
        """Did processing succeed?"""
        return (
            self.processed.confidence > 0.3 and 
            not self.processed.censored and
            self.processed.collision_type != 'destructive'
        )


class RelationalAIPipeline:
    """
    The complete Relational AI pipeline.
    
    Usage:
        pipeline = RelationalAIPipeline()
        
        # Process a query
        result = pipeline.process("Help me plan my day")
        
        # Check result
        if result.is_successful():
            print(f"Coherence: {result.processed.coherence}")
            print(f"Networks used: {result.processed.contributing_networks}")
        
        # Provide feedback for learning
        pipeline.learn(result, success=True)
    """
    
    def __init__(self):
        # Layer 0
        self.encoder = UnifiedEncoder()
        
        # Layer 2
        self.context = ContextAccumulator()
        self.grounding = GroundingLayer(self.context)
        self.society = SocietyOfMind()
        
    def process(self, text: str) -> PipelineResult:
        """
        Process text through the full pipeline.
        
        Layer 0: GSE encoding
        Grounding: Bind deictics to context
        Layer 1: (Math engines used within Layer 2)
        Layer 2: Society of Mind orchestration
        """
        # Layer 0: Encode
        encoded = self.encoder.encode(text)
        
        # Grounding: Bind deictics
        grounded = self.grounding.ground(encoded)
        
        # Extract entities and add to context
        for entity in grounded.entities:
            entity_vec = self.encoder.encode(entity).vector
            self.context.add_referent(entity_vec, entity)
        
        # Layer 2: Society of Mind
        processed = self.society.process(grounded)
        
        # Build trace for interpretability
        trace = {
            'input': text,
            'gse': {
                'confidence': encoded.confidence,
                'bank_activations': encoded.bank_activations,
                'operators': [op.operator for op in encoded.operators],
                'entities': encoded.entities,
            },
            'society': {
                'coherence': processed.coherence,
                'collision_type': processed.collision_type,
                'networks': processed.contributing_networks,
                'confidence': processed.confidence,
            }
        }
        
        return PipelineResult(
            raw_input=text,
            encoded=grounded,
            processed=processed,
            trace=trace,
        )
    
    def learn(self, result: PipelineResult, success: bool):
        """
        Provide feedback for learning.
        
        Updates:
        - Society of Mind networks
        - KTI control parameters
        """
        self.society.learn(result.processed, success, result.encoded.vector)
        
        # If successful, store in K-line memory
        if success:
            self.society.store_successful_pattern(
                result.encoded.vector,
                metadata={
                    'input': result.raw_input,
                    'networks': result.processed.contributing_networks,
                }
            )
    
    def set_location(self, location_name: str):
        """Set current location for grounding."""
        # Encode location name to vector
        vec = self.encoder.encode(location_name).vector
        self.context.set_location(vec, location_name)
        
    def set_time(self, time_description: str = None):
        """Set current time for grounding."""
        from datetime import datetime
        if time_description:
            vec = self.encoder.encode(time_description).vector
        else:
            vec = self.encoder.encode("now").vector
        self.context.set_time(vec, datetime.now())
```

---

### Task 5: Testing Suite

**File**: `/Users/rohanvinaik/relational-ai/tests/test_full_pipeline.py`

```python
"""
Full Pipeline Tests

Validates end-to-end functionality.
"""

import pytest
import sys
sys.path.insert(0, '/Users/rohanvinaik/gse')

from src.encoding_bridge import UnifiedEncoder
from src.math_agents import (
    precision_weighted_fusion,
    HopfieldKLines,
    compute_order_parameter,
    SetTheoreticReasoner
)
from src.society_of_mind import SocietyOfMind, ContextAccumulator, GroundingLayer
from src.core.full_pipeline import RelationalAIPipeline


class TestEncodingBridge:
    """Test Layer 0 → Layer 1 interface."""
    
    def test_basic_encoding(self):
        encoder = UnifiedEncoder()
        result = encoder.encode("The dog is cuter than the cat")
        
        assert result.vector.nnz > 0
        assert len(result.bank_activations) == 8
        assert result.confidence > 0.5
        
    def test_temporal_detection(self):
        encoder = UnifiedEncoder()
        result = encoder.encode("What time is the meeting tomorrow?")
        
        assert result.bank_activations['TEMPORAL'] > 0.1
        
    def test_operator_detection(self):
        encoder = UnifiedEncoder()
        result = encoder.encode("The dog is bigger than the cat")
        
        operators = [op.operator for op in result.operators]
        assert 'COMP_THAN' in operators or len(operators) > 0


class TestMathEngines:
    """Test Layer 1 mathematical operations."""
    
    def test_precision_fusion(self):
        from src.encoding_bridge import SparseVector
        import numpy as np
        
        v1 = SparseVector(
            positive_indices=np.array([0, 1, 2]),
            negative_indices=np.array([100, 101])
        )
        v2 = SparseVector(
            positive_indices=np.array([0, 1, 3]),
            negative_indices=np.array([100, 102])
        )
        
        fused, precision = precision_weighted_fusion([(v1, 1.0), (v2, 1.0)])
        
        assert fused.nnz > 0
        assert precision == 2.0
        
    def test_hopfield_storage_retrieval(self):
        from src.encoding_bridge import SparseVector
        import numpy as np
        
        memory = HopfieldKLines(dimension=100, capacity=10)
        
        # Store pattern
        pattern = SparseVector(
            positive_indices=np.array([0, 10, 20, 30]),
            negative_indices=np.array([5, 15, 25]),
            dimension=100
        )
        memory.store(pattern, metadata={'test': 'value'})
        
        # Retrieve with partial probe
        probe = SparseVector(
            positive_indices=np.array([0, 10, 20]),
            negative_indices=np.array([5, 15]),
            dimension=100
        )
        retrieved = memory.retrieve(probe)
        
        assert retrieved is not None
        assert retrieved.metadata['test'] == 'value'
        
    def test_kuramoto_coherence(self):
        from src.encoding_bridge import SparseVector
        import numpy as np
        
        # Similar vectors should have high coherence
        v1 = SparseVector(positive_indices=np.array([0, 1, 2]), negative_indices=np.array([]))
        v2 = SparseVector(positive_indices=np.array([0, 1, 3]), negative_indices=np.array([]))
        
        r = compute_order_parameter([v1, v2])
        
        assert 0 <= r <= 1
        
    def test_set_reasoning(self):
        from src.encoding_bridge import SparseVector
        import numpy as np
        
        reasoner = SetTheoreticReasoner()
        
        # Create vectors with different "BIG" activation
        big_thing = SparseVector(
            positive_indices=np.array([2048, 2049, 2050, 2100, 2200]),  # EVALUATORS bank
            negative_indices=np.array([])
        )
        small_thing = SparseVector(
            positive_indices=np.array([2048]),  # Less in EVALUATORS
            negative_indices=np.array([])
        )
        
        result = reasoner.evaluate_than(big_thing, small_thing, 'BIG')
        
        assert result.truth_value == True
        assert result.confidence > 0


class TestSocietyOfMind:
    """Test Layer 2 orchestration."""
    
    def test_basic_processing(self):
        encoder = UnifiedEncoder()
        society = SocietyOfMind()
        
        encoded = encoder.encode("What is the capital of France?")
        result = society.process(encoded)
        
        assert result.vector.nnz > 0
        assert 0 <= result.coherence <= 1
        assert result.collision_type in ['constructive', 'interference', 'destructive']
        
    def test_routing(self):
        encoder = UnifiedEncoder()
        society = SocietyOfMind()
        
        # Temporal query should activate temporal network
        temporal_encoded = encoder.encode("When is the meeting?")
        result = society.process(temporal_encoded)
        
        # Should include temporal or sequence network
        assert 'temporal' in result.contributing_networks or 'sequence' in result.contributing_networks


class TestFullPipeline:
    """End-to-end pipeline tests."""
    
    def test_basic_pipeline(self):
        pipeline = RelationalAIPipeline()
        result = pipeline.process("Help me plan my day")
        
        assert result.raw_input == "Help me plan my day"
        assert result.encoded.confidence > 0
        assert result.processed.coherence >= 0
        assert 'input' in result.trace
        
    def test_learning(self):
        pipeline = RelationalAIPipeline()
        
        # Process and learn
        result = pipeline.process("What is 2 + 2?")
        pipeline.learn(result, success=True)
        
        # Should store in K-lines
        assert len(pipeline.society.networks['k_lines'].memory.patterns) > 0
        
    def test_interpretability_trace(self):
        pipeline = RelationalAIPipeline()
        result = pipeline.process("The dog is cuter than the cat")
        
        # Trace should contain all layers
        assert 'gse' in result.trace
        assert 'society' in result.trace
        assert 'bank_activations' in result.trace['gse']
        assert 'coherence' in result.trace['society']
        
    def test_grounding(self):
        pipeline = RelationalAIPipeline()
        pipeline.set_location("San Francisco")
        
        result = pipeline.process("What is the weather like here?")
        
        # Location should be grounded
        assert result.is_successful() or result.processed.confidence > 0


if __name__ == '__main__':
    pytest.main([__file__, '-v'])
```

---

## Part 3: Validation Checklist

After implementation, verify each component works:

### Layer 0 (GSE)
```bash
cd /Users/rohanvinaik/gse
python -m gse.verification.proof_suite
# Expected: 8/8 TESTS PASSED
```

### Encoding Bridge
```bash
cd /Users/rohanvinaik/relational-ai
python -c "
from src.encoding_bridge import UnifiedEncoder
e = UnifiedEncoder()
r = e.encode('The dog is cuter than the cat')
print(f'Vector NNZ: {r.vector.nnz}')
print(f'Banks: {r.bank_activations}')
print(f'Operators: {[op.operator for op in r.operators]}')
print(f'Confidence: {r.confidence}')
"
```

### Math Engines
```bash
cd /Users/rohanvinaik/relational-ai
python -c "
from src.math_agents import HopfieldKLines, compute_order_parameter
from src.encoding_bridge import SparseVector
import numpy as np

# Test Hopfield
mem = HopfieldKLines(dimension=100)
pattern = SparseVector(positive_indices=np.array([0,10,20]), negative_indices=np.array([5,15]), dimension=100)
mem.store(pattern, metadata={'test': True})
retrieved = mem.retrieve(pattern)
print(f'Hopfield retrieval: {retrieved is not None}')

# Test Kuramoto
v1 = SparseVector(positive_indices=np.array([0,1,2]), negative_indices=np.array([]), dimension=100)
v2 = SparseVector(positive_indices=np.array([0,1,3]), negative_indices=np.array([]), dimension=100)
r = compute_order_parameter([v1, v2])
print(f'Kuramoto order parameter: {r:.3f}')
"
```

### Society of Mind
```bash
cd /Users/rohanvinaik/relational-ai
python -c "
from src.encoding_bridge import UnifiedEncoder
from src.society_of_mind import SocietyOfMind

encoder = UnifiedEncoder()
society = SocietyOfMind()

encoded = encoder.encode('What is the weather like today?')
result = society.process(encoded)

print(f'Coherence: {result.coherence:.3f}')
print(f'Collision type: {result.collision_type}')
print(f'Networks used: {result.contributing_networks}')
"
```

### Full Pipeline
```bash
cd /Users/rohanvinaik/relational-ai
python -c "
from src.core.full_pipeline import RelationalAIPipeline

pipeline = RelationalAIPipeline()
result = pipeline.process('Help me plan my day. I have a meeting at 2pm.')

print('=== TRACE ===')
import json
print(json.dumps(result.trace, indent=2))

print(f'\nSuccess: {result.is_successful()}')
print(f'Coherence: {result.processed.coherence:.3f}')
"
```

### Full Test Suite
```bash
cd /Users/rohanvinaik/relational-ai
pytest tests/test_full_pipeline.py -v
```

---

## Part 4: File Summary

Create these files in order:

1. **`/relational-ai/src/encoding_bridge.py`** - Complete implementation (provided above)
2. **`/relational-ai/src/math_agents/__init__.py`**
3. **`/relational-ai/src/math_agents/precision_fusion.py`**
4. **`/relational-ai/src/math_agents/hopfield_memory.py`**
5. **`/relational-ai/src/math_agents/kuramoto.py`**
6. **`/relational-ai/src/math_agents/set_reasoning.py`**
7. **`/relational-ai/src/society_of_mind/__init__.py`**
8. **`/relational-ai/src/society_of_mind/kti_control.py`**
9. **`/relational-ai/src/society_of_mind/networks.py`**
10. **`/relational-ai/src/society_of_mind/society.py`**
11. **`/relational-ai/src/society_of_mind/grounding.py`**
12. **`/relational-ai/src/core/full_pipeline.py`**
13. **`/relational-ai/tests/test_full_pipeline.py`**

---

## Part 5: Success Criteria

The implementation is complete when:

1. ✅ All GSE tests pass (8/8)
2. ✅ Encoding bridge produces valid EncodedInput with bank activations
3. ✅ Hopfield memory stores and retrieves patterns
4. ✅ Kuramoto order parameter correctly measures coherence
5. ✅ Society of Mind routes based on bank activations
6. ✅ Full pipeline processes input end-to-end
7. ✅ Learning updates network weights
8. ✅ All pytest tests pass
9. ✅ Interpretability trace shows all layer information

---

## Notes for the Agent

1. **GSE is already working** - don't modify it, just use it
2. **Start with encoding_bridge.py** - it's the foundation
3. **Test each component individually** before integration
4. **The math is specified exactly** - implement the equations as given
5. **Bank activations are the key routing signal** - GSE tells Layer 2 what's important
6. **Coherence = Kuramoto r** - this measures agreement among networks
7. **Learning is Hebbian** - strengthen on success, weaken on failure

Good luck! This is a well-defined problem with clear specifications.

## Related Concepts

- [[relational-ai]] — Target system being implemented
- [[Geometric Semantic Encoding]] — Layer 0 encoding bridge specification
- [[Society of Mind]] — Hebbian learning and Kuramoto coherence
