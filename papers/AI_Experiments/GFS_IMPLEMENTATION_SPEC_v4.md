---
tags: [paper, reference]
type: reference
stream: semantic-ai
concepts: [Geometric Semantic Encoding, Society of Mind, Orthogonal Ternary Projection]
---

# Geometric Frame Semantics (GFS) Implementation Specification

**Target Codebase**: `/Users/rohanvinaik/gse`  
**Version**: 4.0 (Refined Architecture)  
**Date**: December 2025  
**Purpose**: Complete implementation guide for transforming GSE into GFS

---

## PART 0: EXECUTIVE SUMMARY

### For the Implementing Agent

You are implementing a semantic encoding system based on Winston/Minsky's Society of Mind architecture. The system encodes meaning using ~62 primitive concepts organized into 8 semantic banks, with a pattern-recognition network that learns compound primitive relationships.

**What GFS IS**: An encoding layer that transforms natural language into structured HDC vectors. It operates on language—a human-constructed symbolic system with discrete structure. Algorithmic/symbolic methods are appropriate here.

**What GFS is NOT**: A general intelligence system. The philosophical commitments about "no homunculus" and "collision dynamics" apply at the Relational AI level, where GFS outputs feed into specialists that must resolve genuine ambiguity about the world. GFS is one "kami" among many.

### Critical Constraints

1. **NO string matching for semantic detection** — all semantics via vector similarity
2. **NO gradient descent training** — learning extracts patterns from existing decomposition corpus
3. **The pattern network operates on PRIMITIVES (~62 nodes), not words (~16K)**
4. **Hierarchical density**: banks are isolated, primitives have emergent cross-bank connections, words are densely connected
5. **The Coordinator is valid constraint enforcement** in a bounded domain, not a homunculus claim

### What Exists (in `/Users/rohanvinaik/gse`)

```
gse/
├── vectors.py           # SparseVector, HDC operations (bind, bundle, permute)
├── primitives.py        # Primitive definitions, semantic banks
├── lexicon.py           # Lexicon class, word lookup
├── lexicon_generator.py # Generates decompositions, encodes to vectors
├── parser.py            # spaCy-based parsing
├── composer.py          # Sentence composition
├── basis.py             # PrimitiveBasis class
└── data/
    └── lexicon.db       # SQLite with ~16K word decompositions
```

### What You're Adding

```
gse/
├── primitives.py        # MODIFY: Add Polarity enum, canonicalization
├── vectors.py           # MODIFY: Add polarity_aware_similarity, cross_bank_surprise
├── lexicon_generator.py # MODIFY: Update encode_decomposition for polarity
├── patterns/            # NEW: Primitive pattern network
│   ├── __init__.py
│   ├── cooccurrence.py  # Co-occurrence matrix (62×62)
│   ├── klines.py        # K-line pattern storage
│   └── pattern_network.py
├── graph/               # NEW: Semantic graph with hierarchical traversal
│   ├── __init__.py
│   ├── semantic_graph.py
│   ├── builder.py
│   └── traversal.py     # Duan-inspired hierarchical traversal
├── scales/              # NEW: Multi-scale encoding
│   ├── __init__.py
│   ├── lexical.py
│   ├── syntactic.py
│   ├── discourse.py
│   └── textual.py
├── orchestration/       # NEW: Mechanism coordination
│   ├── __init__.py
│   ├── coordinator.py
│   ├── collision.py     # Mechanism disagreement handling
│   └── ambiguity_handler.py
└── cache/               # NEW: Hierarchical navigation cache
    ├── __init__.py
    └── merkle_navigator.py
```

---

## PART 1: CRITICAL DESIGN PRINCIPLES

### Principle 1: No String Matching for Semantics

ALL semantic detection happens via vector similarity. The lexicon (`data/lexicon.db`) is the source of truth.

```python
# WRONG - Never do this
if "however" in sentence:
    discourse_relation = "contrast"

# CORRECT - Always do this
sentence_vec = encode(sentence)
contrast_vec = get_primitive_vector("D_CONTRAST")
if sentence_vec.cosine(contrast_vec) > threshold:
    discourse_relation = "contrast"
```

**Enforcement Test** (add to `tests/test_no_string_matching.py`):
```python
import ast
import glob
from pathlib import Path

def test_no_semantic_string_matching():
    """Scan codebase for semantic string matching violations."""
    violations = []
    
    # Patterns that suggest semantic string matching
    suspicious_patterns = [
        'if "however"',
        'if "but"',
        'if "therefore"',
        '== "contrast"',
        '== "result"',
        'in ["however"',
        'in ["but"',
    ]
    
    for filepath in glob.glob("gse/**/*.py", recursive=True):
        content = Path(filepath).read_text()
        for pattern in suspicious_patterns:
            if pattern in content.lower():
                violations.append((filepath, pattern))
    
    assert len(violations) == 0, f"String matching violations: {violations}"
```

### Principle 2: Learning vs Training

This system uses **learning** (extracting patterns from observed data), NOT **training** (gradient descent on labeled pairs).

| Training (WRONG) | Learning (CORRECT) |
|------------------|-------------------|
| `loss = criterion(output, label)` | `patterns = extract_cooccurrence(decompositions)` |
| `loss.backward()` | No backpropagation |
| `optimizer.step()` | Direct pattern storage |
| Requires labeled pairs | Uses existing lexicon as corpus |
| Weights are opaque | Patterns are interpretable |

**The learning process**:
1. Load all ~16K decompositions from lexicon
2. For each decomposition, note which primitives co-occur
3. Build co-occurrence matrix over primitives (62×62)
4. Extract frequent compound patterns as K-lines
5. Store patterns for pattern completion during disambiguation

### Principle 3: Hierarchical Density Gradient

The semantic space has increasing interconnection density as you descend:

```
LEVEL 0: BANKS (8 nodes)
════════════════════════════════════════════════════════════════════════════
Highly isolated by Hadamard construction. EVALUATORS and SPATIAL are 
orthogonal. Connections here are ~0. This is BY DESIGN.

    [SUBSTANTIVES]  [DETERMINERS]  [EVALUATORS]  [MENTAL]
           │              │              │           │
           │              │              │           │
    [ACTION]        [TEMPORAL]      [SPATIAL]    [LOGICAL]

    (No edges between banks at this level - orthogonal by construction)

LEVEL 1: PRIMITIVES (62 nodes)  ← THE "INFLUENTIAL NODES" / BOTTLENECK
════════════════════════════════════════════════════════════════════════════
Compound patterns emerge from decomposition corpus. Cross-bank bridges form.
ALL paths between words MUST transit through this layer.

    GOOD ──────── FEEL         (frequently co-occur: emotions involve evaluation)
      │             │
      │             │
    WANT ──────── SOMEONE      (desires have agents)
      │
      │
    BECAUSE                    (evaluations have reasons)

    But: GOOD ╌╌╌╌╌ WHERE      (rarely co-occur: near-zero connection)

LEVEL 2: WORDS (~16K nodes)
════════════════════════════════════════════════════════════════════════════
Dense, complex combinations. Each word = unique primitive activation pattern.

    "ecstatic" = {GOOD+++, FEEL++, VERY, SOMEONE}
    "furious"  = {BAD+++, FEEL++, VERY, SOMEONE}  
    "curious"  = {WANT, KNOW, SOMEONE, SOMETHING}
```

**Key Insight**: This structure means the primitive layer is a natural bottleneck—the "influential nodes" that the Duan algorithm would discover. We exploit this pre-known structure for efficient traversal.

### Principle 4: Complementary Mechanisms

Three mechanisms solve DIFFERENT problems:

| Mechanism | Purpose | Implementation | When Used |
|-----------|---------|----------------|-----------|
| **Graph traversal** | Relational paths | Hierarchical Duan-inspired | "How is X related to Y?" |
| **Vector similarity** | Activation overlap | Cosine on HDC vectors | "How similar are these meanings?" |
| **Pattern network** | Compound recognition | K-line matching on primitive activations | "What primitives are likely given this partial activation?" |

The **Coordinator** routes between mechanisms based on query type. This is **valid constraint enforcement** in a bounded domain—not a homunculus claim. The problem space is closed (3 mechanisms, known query types, structured input).

### Principle 5: Multi-Scale Separation

Each scale has its OWN primitive vocabulary. They COMPOSE, not conflate.

| Scale | Scope | Primitives | Count |
|-------|-------|------------|-------|
| **Lexical** | Word meaning | NSM semantic primes | ~62 |
| **Syntactic** | Sentence structure | Grammatical roles | ~20 |
| **Discourse** | Paragraph coherence | Rhetorical moves | ~15 |
| **Textual** | Document frame | Genre/register (derived from vectors) | N/A |

```python
# WRONG - Conflating scales
ALL_PRIMITIVES = LEXICAL_PRIMITIVES + DISCOURSE_PRIMITIVES

# CORRECT - Each scale is separate
class MultiScaleEncoding:
    lexical: SparseVector      # 8192-dim, lexical primitives
    syntactic: SparseVector    # Separate space, syntactic primitives  
    discourse: SparseVector    # Separate space, discourse primitives
    textual: TextualConstraints  # Derived from vector structure, not string heuristics
```

### Principle 6: Graceful Degradation

The system may return "ambiguous" rather than guessing. This is CORRECT behavior.

```python
class DisambiguationResult:
    interpretation: Optional[SenseSelection]
    confidence: float
    is_ambiguous: bool
    alternatives: List[SenseSelection]  # If ambiguous, what are the options?
```

### Principle 7: Collision Handling When Mechanisms Disagree

When pattern network, graph, and vector similarity give different answers, we need resolution logic:

| Collision Type | Condition | Action |
|----------------|-----------|--------|
| **UNANIMOUS** | All mechanisms agree (similarity > 0.85) | High confidence, return result |
| **CONSTRUCTIVE** | Partial agreement (0.60-0.85) | Weighted synthesis |
| **INTERFERENCE** | Weak agreement (0.40-0.60) | Flag uncertainty, return best guess |
| **DESTRUCTIVE** | Disagreement (< 0.40) | Return ambiguous with alternatives |

---

## PART 2: TERNARY POLARITY SYSTEM

### 2.1 The Problem

Standard approach: "happy" and "sad" are different words → different vectors → cosine ≈ 0 (unrelated).

But they're NOT unrelated—they're OPPOSITES. They share the same semantic dimension with opposite values.

### 2.2 Implementation

**File to MODIFY**: `gse/primitives.py`

Add these definitions:

```python
from enum import IntEnum
from typing import List, Tuple, NamedTuple, Optional

class Polarity(IntEnum):
    """Ternary polarity for semantic encoding."""
    POSITIVE = 1    # Primitive applies with positive valence
    NEGATIVE = -1   # Primitive applies with opposite valence
    # Zero (orthogonal) = primitive ABSENT from decomposition


class PrimitiveActivation(NamedTuple):
    """A single primitive activation with role and polarity."""
    primitive: str
    role: str
    polarity: Polarity = Polarity.POSITIVE


# Canonical forms: always use positive primitive with polarity marker
# This ensures antonyms SHARE vectors (with opposite signs)
ANTONYM_CANONICAL = {
    # Negative form → (Canonical positive form, polarity)
    "BAD": ("GOOD", Polarity.NEGATIVE),
    "SMALL": ("BIG", Polarity.NEGATIVE),
    "LITTLE": ("MUCH", Polarity.NEGATIVE),
    "SHORT_TIME": ("LONG_TIME", Polarity.NEGATIVE),
    "NEAR": ("FAR", Polarity.NEGATIVE),
    "BELOW": ("ABOVE", Polarity.NEGATIVE),
    "AFTER": ("BEFORE", Polarity.NEGATIVE),
    "DIE": ("LIVE", Polarity.NEGATIVE),
}


def canonicalize_decomposition(decomp: List[Tuple]) -> List[PrimitiveActivation]:
    """
    Convert decomposition to canonical polarity form.
    
    Ensures antonyms share the same primitive with opposite polarity:
    - "happy" → [(GOOD, evaluation, +1), (FEEL, experiencer, +1), ...]
    - "sad"   → [(GOOD, evaluation, -1), (FEEL, experiencer, +1), ...]
    
    Now cosine(happy, sad) ≈ -0.7 (opposites) instead of ≈ 0 (unrelated)
    """
    result = []
    for item in decomp:
        if len(item) == 2:
            prim, role = item
            polarity = Polarity.POSITIVE
        elif len(item) == 3:
            prim, role, pol = item
            polarity = Polarity(pol) if isinstance(pol, int) else pol
        else:
            continue  # Skip malformed entries
        
        # Canonicalize: convert BAD → GOOD with negative polarity
        if prim in ANTONYM_CANONICAL:
            canonical_prim, canonical_pol = ANTONYM_CANONICAL[prim]
            # Multiply polarities: neg * neg = pos, pos * neg = neg
            final_pol = Polarity(int(polarity) * int(canonical_pol))
            result.append(PrimitiveActivation(canonical_prim, role, final_pol))
        else:
            result.append(PrimitiveActivation(prim, role, polarity))
    
    return result
```

### 2.3 Polarity-Aware Vector Encoding

**File to MODIFY**: `gse/lexicon_generator.py`

Update the `encode_decomposition` method:

```python
def encode_decomposition(self, decomposition: List) -> SparseVector:
    """
    Convert decomposition to GSE vector with polarity support.
    
    Negative polarity FLIPS the Hadamard pattern:
    - GOOD+1 and GOOD-1 occupy SAME dimensions with OPPOSITE signs
    - This makes happy/sad have cosine ≈ -1.0 (clear antonyms)
    """
    from gse.primitives import canonicalize_decomposition, Polarity
    
    # Canonicalize to ensure antonyms share primitives
    canonical = canonicalize_decomposition(decomposition)
    
    components = []
    raw_primitives = []
    
    for activation in canonical:
        prim = activation.primitive
        role = activation.role
        polarity = activation.polarity
        
        if prim not in self.basis.primitives:
            continue
        
        prim_vec = self.basis.primitives[prim]
        
        # Apply polarity: negative flips the vector
        if polarity == Polarity.NEGATIVE:
            prim_vec = SparseVector(
                dimension=prim_vec.dimension,
                positive_indices=prim_vec.negative_indices.copy(),
                negative_indices=prim_vec.positive_indices.copy(),
                bank=prim_vec.bank
            )
        
        raw_primitives.append(prim_vec)
        
        if role in self.basis.roles:
            role_vec = self.basis.roles[role]
            bound = bind(prim_vec, role_vec)
            components.append(bound)
    
    if not components and not raw_primitives:
        return SparseVector.zeros(self.basis.dimension)
    
    all_components = components.copy()
    if raw_primitives:
        all_components.append(bundle(raw_primitives))
    
    return bundle(all_components)
```

### 2.4 Polarity-Aware Similarity Analysis

**File to MODIFY**: `gse/vectors.py`

Add these functions:

```python
import numpy as np

def polarity_aware_similarity(v1: 'SparseVector', v2: 'SparseVector') -> dict:
    """
    Compute similarity with polarity breakdown.
    
    Returns:
        cosine: Standard cosine similarity [-1, 1]
        alignment: Fraction of shared dims with SAME sign (synonymy signal)
        opposition: Fraction of shared dims with OPPOSITE sign (antonymy signal)
        orthogonality: Fraction of non-overlapping dims (unrelatedness signal)
    
    Interpretation:
        - High alignment + low opposition → synonyms
        - Low alignment + high opposition → antonyms  
        - High orthogonality → unrelated concepts
    """
    support1 = v1.support
    support2 = v2.support
    
    shared = np.intersect1d(support1, support2)
    union = np.union1d(support1, support2)
    
    if len(union) == 0:
        return {"cosine": 0.0, "alignment": 0.0, "opposition": 0.0, "orthogonality": 1.0}
    
    dense1 = v1.to_dense()
    dense2 = v2.to_dense()
    
    same_sign = sum(1 for idx in shared if dense1[idx] * dense2[idx] > 0)
    opposite_sign = len(shared) - same_sign
    
    return {
        "cosine": v1.cosine(v2),
        "alignment": same_sign / len(union) if len(union) > 0 else 0.0,
        "opposition": opposite_sign / len(union) if len(union) > 0 else 0.0,
        "orthogonality": 1.0 - len(shared) / len(union) if len(union) > 0 else 1.0,
    }


def cross_bank_surprise(v: 'SparseVector', n_banks: int = 8, dims_per_bank: int = 1024) -> dict:
    """
    Measure how surprising the cross-bank activation pattern is.
    
    Most words activate 1-2 banks. A word activating distant banks
    (e.g., EVALUATORS and SPATIAL) is informationally dense.
    
    Returns:
        active_banks: List of bank indices with signal
        bank_entropy: Entropy of activation across banks (higher = more spread)
        surprise_score: How unusual is this activation pattern? (0-1)
    """
    dense = v.to_dense()
    
    bank_activations = []
    for bank in range(n_banks):
        start, end = bank * dims_per_bank, (bank + 1) * dims_per_bank
        activation = np.sum(np.abs(dense[start:end]))
        bank_activations.append(activation)
    
    total = sum(bank_activations) + 1e-10
    probs = [a / total for a in bank_activations]
    
    # Entropy (higher = more spread across banks)
    entropy = -sum(p * np.log(p + 1e-10) for p in probs if p > 0)
    max_entropy = np.log(n_banks)
    
    # Active banks (threshold for "active")
    threshold = total / (n_banks * 2)  # Active if > half of uniform
    active = [i for i, a in enumerate(bank_activations) if a > threshold]
    
    # Surprise: words typically activate 1-2 adjacent banks
    expected_active = 1.5
    surprise = min(1.0, max(0.0, (len(active) - expected_active) / 3.0))
    
    # Bonus surprise for distant bank pairs
    if len(active) >= 2:
        max_distance = max(abs(active[i] - active[j]) 
                          for i in range(len(active)) 
                          for j in range(i+1, len(active)))
        if max_distance >= 4:  # Banks on opposite ends
            surprise = min(1.0, surprise + 0.3)
    
    return {
        "active_banks": active,
        "bank_entropy": entropy / max_entropy if max_entropy > 0 else 0.0,
        "surprise_score": surprise,
    }
```

---

## PART 3: PRIMITIVE PATTERN NETWORK

This is the core component that learns compound primitive activation patterns from the decomposition corpus.

### 3.1 Architecture Overview

```
┌─────────────────────────────────────────────────────────────────────────┐
│                    PRIMITIVE PATTERN NETWORK                            │
│                         (~62 nodes)                                     │
├─────────────────────────────────────────────────────────────────────────┤
│                                                                         │
│   INPUT: Partial primitive activation (from word/phrase encoding)       │
│                                                                         │
│   ┌─────────────────────────────────────────────────────────────────┐   │
│   │  Co-occurrence Matrix (62 × 62)                                 │   │
│   │  ═══════════════════════════════════════════════════════════    │   │
│   │  Learned from ~16K decompositions in lexicon.db                 │   │
│   │                                                                 │   │
│   │  M[i,j] = P(primitive_j active | primitive_i active)            │   │
│   │                                                                 │   │
│   │  Example: M[GOOD, FEEL] = 0.7 (often co-occur)                  │   │
│   │           M[GOOD, WHERE] = 0.02 (rarely co-occur)               │   │
│   └─────────────────────────────────────────────────────────────────┘   │
│                              │                                          │
│                              ▼                                          │
│   ┌─────────────────────────────────────────────────────────────────┐   │
│   │  K-Line Pattern Templates                                       │   │
│   │  ═══════════════════════════════════════════════════════════    │   │
│   │  Frequent multi-primitive patterns stored for fast matching     │   │
│   │                                                                 │   │
│   │  K1: {SOMEONE, DO, SOMETHING} → agent-action-patient template   │   │
│   │  K2: {GOOD, FEEL, SOMEONE} → positive-emotion template          │   │
│   │  K3: {KNOW, THINK, TRUE} → epistemic template                   │   │
│   └─────────────────────────────────────────────────────────────────┘   │
│                              │                                          │
│                              ▼                                          │
│   OUTPUT: Predicted primitive activations + confidence                  │
│                                                                         │
└─────────────────────────────────────────────────────────────────────────┘
```

### 3.2 File Structure

**Create directory**: `gse/patterns/`

**File**: `gse/patterns/__init__.py`
```python
from .cooccurrence import CooccurrenceMatrix
from .klines import KLineStore, KLine
from .pattern_network import PrimitivePatternNetwork

__all__ = ['CooccurrenceMatrix', 'KLineStore', 'KLine', 'PrimitivePatternNetwork']
```

### 3.3 Co-occurrence Matrix

**File**: `gse/patterns/cooccurrence.py`

```python
"""
Primitive Co-occurrence Matrix

Learned from the decomposition corpus (lexicon.db).
NOT trained with gradient descent — just counting and normalizing.

This captures: "When primitive X is active, how likely is primitive Y?"
"""

import numpy as np
from typing import Dict, List, Set, Tuple
from collections import defaultdict
import sqlite3
import json


class CooccurrenceMatrix:
    """
    62×62 matrix of primitive co-occurrence probabilities.
    
    Learning process:
    1. Load all decompositions from lexicon
    2. For each decomposition, count co-occurring primitive pairs
    3. Normalize to get P(prim_j | prim_i)
    
    This is NOT gradient descent. It's frequency counting.
    """
    
    def __init__(self, primitives: List[str]):
        self.primitives = primitives
        self.n = len(primitives)
        self.prim_to_idx = {p: i for i, p in enumerate(primitives)}
        self.idx_to_prim = {i: p for i, p in enumerate(primitives)}
        
        # Co-occurrence counts
        self.counts = np.zeros((self.n, self.n), dtype=np.float32)
        # Marginal counts (how often each primitive appears)
        self.marginals = np.zeros(self.n, dtype=np.float32)
        # Conditional probability matrix
        self.probs = np.zeros((self.n, self.n), dtype=np.float32)
        # Learning statistics
        self.n_words_learned = 0
    
    def learn_from_lexicon(self, lexicon_path: str) -> 'CooccurrenceMatrix':
        """
        Learn co-occurrence from lexicon decompositions.
        
        This is the "learning" — counting, not gradient descent.
        """
        conn = sqlite3.connect(lexicon_path)
        cursor = conn.cursor()
        
        cursor.execute("SELECT decomposition FROM lexicon WHERE decomposition IS NOT NULL")
        
        for (decomp_json,) in cursor.fetchall():
            if not decomp_json:
                continue
            
            try:
                decomp = json.loads(decomp_json)
            except json.JSONDecodeError:
                continue
            
            # Extract primitives from this decomposition
            prims_in_word = set()
            for item in decomp:
                if isinstance(item, (list, tuple)) and len(item) >= 2:
                    prim = item[0]
                    if prim in self.prim_to_idx:
                        prims_in_word.add(prim)
            
            if not prims_in_word:
                continue
            
            # Count co-occurrences
            prim_list = list(prims_in_word)
            for i, p1 in enumerate(prim_list):
                idx1 = self.prim_to_idx[p1]
                self.marginals[idx1] += 1
                
                for p2 in prim_list[i+1:]:
                    idx2 = self.prim_to_idx[p2]
                    self.counts[idx1, idx2] += 1
                    self.counts[idx2, idx1] += 1  # Symmetric
            
            self.n_words_learned += 1
        
        conn.close()
        
        # Compute conditional probabilities: P(j | i) = count(i,j) / count(i)
        for i in range(self.n):
            if self.marginals[i] > 0:
                self.probs[i, :] = self.counts[i, :] / self.marginals[i]
        
        print(f"Learned co-occurrence from {self.n_words_learned} decompositions")
        return self
    
    def get_probability(self, prim_given: str, prim_query: str) -> float:
        """P(prim_query | prim_given)"""
        if prim_given not in self.prim_to_idx or prim_query not in self.prim_to_idx:
            return 0.0
        i = self.prim_to_idx[prim_given]
        j = self.prim_to_idx[prim_query]
        return float(self.probs[i, j])
    
    def get_likely_companions(self, active_prims: Set[str], top_k: int = 5) -> List[Tuple[str, float]]:
        """
        Given a set of active primitives, predict likely additional primitives.
        
        Uses product of conditional probabilities (naive Bayes assumption).
        """
        if not active_prims:
            return []
        
        # Score each primitive by product of P(prim | active_i)
        scores = np.ones(self.n)
        
        for prim in active_prims:
            if prim in self.prim_to_idx:
                idx = self.prim_to_idx[prim]
                # Multiply by P(other | this) for each active primitive
                scores *= (self.probs[idx, :] + 0.01)  # Smoothing
        
        # Zero out already-active primitives
        for prim in active_prims:
            if prim in self.prim_to_idx:
                scores[self.prim_to_idx[prim]] = 0.0
        
        # Get top k
        top_indices = np.argsort(scores)[-top_k:][::-1]
        return [(self.idx_to_prim[i], float(scores[i])) for i in top_indices if scores[i] > 0.01]
    
    def get_cross_bank_connections(
        self, 
        bank_assignments: Dict[str, int], 
        threshold: float = 0.1
    ) -> List[Tuple[str, str, float]]:
        """
        Find significant cross-bank primitive connections.
        
        These are informationally dense: primitives that often co-occur
        despite being in different (supposedly orthogonal) banks.
        """
        connections = []
        
        for i in range(self.n):
            for j in range(i+1, self.n):
                p1, p2 = self.idx_to_prim[i], self.idx_to_prim[j]
                
                # Check if different banks
                bank1 = bank_assignments.get(p1, -1)
                bank2 = bank_assignments.get(p2, -1)
                
                if bank1 != bank2 and bank1 >= 0 and bank2 >= 0:
                    prob = (self.probs[i, j] + self.probs[j, i]) / 2
                    if prob > threshold:
                        connections.append((p1, p2, prob))
        
        connections.sort(key=lambda x: -x[2])
        return connections
    
    def save(self, path: str):
        """Save matrix to file."""
        np.savez(path, 
                 counts=self.counts, 
                 marginals=self.marginals, 
                 probs=self.probs,
                 primitives=np.array(self.primitives),
                 n_words_learned=self.n_words_learned)
    
    @classmethod
    def load(cls, path: str) -> 'CooccurrenceMatrix':
        """Load matrix from file."""
        data = np.load(path, allow_pickle=True)
        matrix = cls(list(data['primitives']))
        matrix.counts = data['counts']
        matrix.marginals = data['marginals']
        matrix.probs = data['probs']
        matrix.n_words_learned = int(data['n_words_learned'])
        return matrix
```

### 3.4 K-Line Pattern Storage

**File**: `gse/patterns/klines.py`

```python
"""
K-Line Storage System (Minsky-inspired)

K-lines are stored activation patterns that record successful interpretations.
They enable pattern completion: given partial input, find matching K-line
and use its stored pattern to complete the interpretation.

For GFS, K-lines are implemented as indexed pattern tables.
This is appropriate for an encoding layer operating on structured language.
"""

from dataclasses import dataclass, field
from typing import Dict, List, Optional, Set, Tuple, FrozenSet
import numpy as np
import json
import time
from collections import defaultdict


@dataclass
class KLine:
    """
    A K-line records a primitive activation pattern.
    
    Attributes:
        id: Unique identifier
        pattern: Frozenset of (primitive, polarity) tuples
        frequency: How often this pattern appears in corpus
        strength: Reinforcement strength (increases on successful use)
    """
    id: str
    pattern: FrozenSet[Tuple[str, int]]  # {(primitive, polarity), ...}
    frequency: int = 1
    strength: float = 1.0
    created_at: float = field(default_factory=time.time)
    last_used: float = field(default_factory=time.time)
    
    def matches(self, query_pattern: Set[Tuple[str, int]], min_overlap: float = 0.5) -> float:
        """
        How well does this K-line match the query pattern?
        Returns overlap score in [0, 1].
        """
        if not self.pattern or not query_pattern:
            return 0.0
        
        intersection = len(self.pattern & query_pattern)
        union = len(self.pattern | query_pattern)
        
        return intersection / union if union > 0 else 0.0
    
    def get_missing(self, query_pattern: Set[Tuple[str, int]]) -> Set[Tuple[str, int]]:
        """What primitives does this K-line have that the query is missing?"""
        return self.pattern - query_pattern
    
    def reinforce(self, success: bool, amount: float = 0.1):
        """Reinforce or weaken based on usage outcome."""
        if success:
            self.strength = min(10.0, self.strength + amount)
        else:
            self.strength = max(0.01, self.strength - amount * 2)
        self.last_used = time.time()


class KLineStore:
    """
    Storage and retrieval system for K-lines.
    
    K-lines are indexed by their primitive signatures for fast lookup.
    """
    
    def __init__(self, min_pattern_size: int = 2, max_patterns: int = 10000):
        self.min_pattern_size = min_pattern_size
        self.max_patterns = max_patterns
        
        # Primary storage
        self._klines: Dict[str, KLine] = {}
        
        # Index: primitive → K-line IDs containing that primitive
        self._primitive_index: Dict[str, Set[str]] = defaultdict(set)
        
        # Index: pattern hash → K-line ID (for exact match)
        self._pattern_hash_index: Dict[int, str] = {}
    
    def _pattern_hash(self, pattern: FrozenSet[Tuple[str, int]]) -> int:
        """Hash a pattern for indexing."""
        return hash(pattern)
    
    def add_or_reinforce(self, pattern: Set[Tuple[str, int]]) -> KLine:
        """Add a new K-line or reinforce existing one with same pattern."""
        if len(pattern) < self.min_pattern_size:
            return None
            
        frozen_pattern = frozenset(pattern)
        pattern_hash = self._pattern_hash(frozen_pattern)
        
        # Check if pattern already exists
        if pattern_hash in self._pattern_hash_index:
            kline_id = self._pattern_hash_index[pattern_hash]
            kline = self._klines[kline_id]
            kline.frequency += 1
            kline.reinforce(success=True, amount=0.05)
            return kline
        
        # Create new K-line
        kline_id = f"kl_{len(self._klines)}_{int(time.time() * 1000) % 100000}"
        kline = KLine(id=kline_id, pattern=frozen_pattern)
        
        # Store
        self._klines[kline_id] = kline
        self._pattern_hash_index[pattern_hash] = kline_id
        
        # Index by primitives
        for prim, _ in pattern:
            self._primitive_index[prim].add(kline_id)
        
        # Evict old patterns if needed
        if len(self._klines) > self.max_patterns:
            self._evict_weakest()
        
        return kline
    
    def _evict_weakest(self):
        """Remove the K-line with lowest strength × frequency."""
        if not self._klines:
            return
        
        weakest_id = min(
            self._klines.keys(),
            key=lambda k: self._klines[k].strength * np.log1p(self._klines[k].frequency)
        )
        
        kline = self._klines[weakest_id]
        
        # Remove from indices
        del self._pattern_hash_index[self._pattern_hash(kline.pattern)]
        for prim, _ in kline.pattern:
            self._primitive_index[prim].discard(weakest_id)
        del self._klines[weakest_id]
    
    def find_matching(
        self, 
        query_pattern: Set[Tuple[str, int]], 
        top_k: int = 5,
        min_overlap: float = 0.3
    ) -> List[Tuple[KLine, float]]:
        """
        Find K-lines that match the query pattern.
        Uses primitive index for efficient candidate generation.
        """
        if not query_pattern:
            return []
        
        # Get candidate K-lines (those sharing at least one primitive)
        candidates = set()
        for prim, _ in query_pattern:
            candidates.update(self._primitive_index.get(prim, set()))
        
        # Score candidates
        scored = []
        for kline_id in candidates:
            kline = self._klines[kline_id]
            overlap = kline.matches(query_pattern, min_overlap)
            
            if overlap >= min_overlap:
                # Weight by strength and frequency
                score = overlap * kline.strength * np.log1p(kline.frequency)
                scored.append((kline, score))
        
        # Sort and return top k
        scored.sort(key=lambda x: -x[1])
        return scored[:top_k]
    
    def complete_pattern(
        self, 
        partial_pattern: Set[Tuple[str, int]], 
        min_confidence: float = 0.5
    ) -> List[Tuple[str, int, float]]:
        """
        Given a partial primitive pattern, predict missing primitives.
        """
        matches = self.find_matching(partial_pattern, top_k=10, min_overlap=0.3)
        
        if not matches:
            return []
        
        # Aggregate missing primitives across matching K-lines
        missing_scores: Dict[Tuple[str, int], float] = defaultdict(float)
        
        for kline, score in matches:
            for prim_pol in kline.get_missing(partial_pattern):
                missing_scores[prim_pol] += score * kline.strength
        
        if not missing_scores:
            return []
        
        max_score = max(missing_scores.values())
        results = [
            (prim, pol, score / max_score)
            for (prim, pol), score in missing_scores.items()
            if score / max_score >= min_confidence
        ]
        
        results.sort(key=lambda x: -x[2])
        return results
    
    def learn_from_lexicon(self, lexicon_path: str, primitives: List[str]) -> 'KLineStore':
        """
        Extract K-line patterns from lexicon decompositions.
        """
        from gse.primitives import canonicalize_decomposition, Polarity
        
        import sqlite3
        conn = sqlite3.connect(lexicon_path)
        cursor = conn.cursor()
        
        cursor.execute("SELECT decomposition FROM lexicon WHERE decomposition IS NOT NULL")
        
        n_patterns = 0
        for (decomp_json,) in cursor.fetchall():
            if not decomp_json:
                continue
            
            try:
                decomp = json.loads(decomp_json)
            except json.JSONDecodeError:
                continue
            
            # Convert to canonical form with polarity
            try:
                canonical = canonicalize_decomposition(decomp)
            except Exception:
                continue
            
            # Extract pattern
            pattern = set()
            for activation in canonical:
                if activation.primitive in primitives:
                    pattern.add((activation.primitive, int(activation.polarity)))
            
            if len(pattern) >= self.min_pattern_size:
                self.add_or_reinforce(pattern)
                n_patterns += 1
        
        conn.close()
        print(f"Learned {len(self._klines)} unique K-line patterns from {n_patterns} decompositions")
        return self
    
    def save(self, path: str):
        """Save K-lines to file."""
        data = {
            'klines': [
                {
                    'id': kl.id,
                    'pattern': list(kl.pattern),
                    'frequency': kl.frequency,
                    'strength': kl.strength,
                }
                for kl in self._klines.values()
            ]
        }
        with open(path, 'w') as f:
            json.dump(data, f)
    
    @classmethod
    def load(cls, path: str) -> 'KLineStore':
        """Load K-lines from file."""
        store = cls()
        
        with open(path) as f:
            data = json.load(f)
        
        for item in data['klines']:
            pattern = frozenset(tuple(p) for p in item['pattern'])
            kline = KLine(
                id=item['id'],
                pattern=pattern,
                frequency=item['frequency'],
                strength=item['strength'],
            )
            store._klines[kline.id] = kline
            store._pattern_hash_index[store._pattern_hash(pattern)] = kline.id
            for prim, _ in pattern:
                store._primitive_index[prim].add(kline.id)
        
        return store
    
    def __len__(self):
        return len(self._klines)
```

### 3.5 Integrated Pattern Network

**File**: `gse/patterns/pattern_network.py`

```python
"""
Primitive Pattern Network

Integrates:
1. Co-occurrence matrix (pairwise primitive relationships)
2. K-line store (compound pattern templates)

Used for:
- Pattern completion during disambiguation
- Predicting likely primitives given partial activation
- Scoring interpretation candidates by pattern coherence
"""

from typing import Dict, List, Set, Tuple, Optional
import numpy as np
import os

from gse.patterns.cooccurrence import CooccurrenceMatrix
from gse.patterns.klines import KLineStore, KLine


class PrimitivePatternNetwork:
    """
    The ~62 node pattern network that learns compound primitive relationships.
    
    This is the Winston/Minsky-inspired component:
    - Nodes are primitives (NOT words)
    - Connections are learned from decomposition corpus (NOT manually specified)
    - Patterns emerge from observation (NOT gradient descent)
    """
    
    def __init__(self, primitives: List[str], bank_assignments: Dict[str, int] = None):
        self.primitives = primitives
        self.bank_assignments = bank_assignments or {}
        self.cooccurrence: Optional[CooccurrenceMatrix] = None
        self.klines: Optional[KLineStore] = None
    
    def learn(self, lexicon_path: str) -> 'PrimitivePatternNetwork':
        """
        Learn patterns from lexicon decompositions.
        """
        print("Learning co-occurrence matrix...")
        self.cooccurrence = CooccurrenceMatrix(self.primitives)
        self.cooccurrence.learn_from_lexicon(lexicon_path)
        
        print("Extracting K-line patterns...")
        self.klines = KLineStore(min_pattern_size=2, max_patterns=5000)
        self.klines.learn_from_lexicon(lexicon_path, self.primitives)
        
        print(f"Pattern network ready: {len(self.primitives)} primitives, "
              f"{len(self.klines)} K-lines")
        
        return self
    
    def predict_primitives(
        self, 
        active: Set[Tuple[str, int]], 
        top_k: int = 5
    ) -> List[Tuple[str, int, float, str]]:
        """
        Given active primitives, predict likely additional primitives.
        
        Combines:
        1. Co-occurrence probabilities (pairwise)
        2. K-line pattern completion (compound)
        
        Returns: [(primitive, polarity, confidence, source), ...]
        """
        predictions = {}
        
        # Method 1: Co-occurrence based prediction
        if self.cooccurrence:
            active_prims = {prim for prim, _ in active}
            companions = self.cooccurrence.get_likely_companions(active_prims, top_k=top_k)
            
            for prim, prob in companions:
                key = (prim, 1)  # Default positive polarity
                if key not in predictions or predictions[key][0] < prob:
                    predictions[key] = (prob, "cooccurrence")
        
        # Method 2: K-line pattern completion
        if self.klines:
            completions = self.klines.complete_pattern(active, min_confidence=0.3)
            
            for prim, pol, conf in completions:
                key = (prim, pol)
                # K-line patterns are weighted higher (compound evidence)
                boosted_conf = conf * 1.5
                if key not in predictions or predictions[key][0] < boosted_conf:
                    predictions[key] = (boosted_conf, "kline")
        
        # Format and sort results
        results = [
            (prim, pol, conf, source)
            for (prim, pol), (conf, source) in predictions.items()
        ]
        results.sort(key=lambda x: -x[2])
        
        return results[:top_k]
    
    def score_pattern_coherence(self, pattern: Set[Tuple[str, int]]) -> float:
        """
        Score how coherent a primitive pattern is.
        
        High score = primitives that frequently co-occur
        Low score = unusual combination
        """
        if len(pattern) < 2 or not self.cooccurrence:
            return 1.0
        
        prims = [p for p, _ in pattern]
        
        # Average pairwise co-occurrence probability
        total_prob = 0.0
        n_pairs = 0
        
        for i, p1 in enumerate(prims):
            for p2 in prims[i+1:]:
                prob = self.cooccurrence.get_probability(p1, p2)
                prob += self.cooccurrence.get_probability(p2, p1)
                total_prob += prob / 2
                n_pairs += 1
        
        return total_prob / n_pairs if n_pairs > 0 else 0.0
    
    def get_cross_bank_bridges(self, threshold: float = 0.15) -> List[Tuple[str, str, float]]:
        """
        Find primitive pairs that frequently co-occur despite being in different banks.
        These are the "surprising" connections — informationally dense.
        """
        if not self.cooccurrence:
            return []
        
        return self.cooccurrence.get_cross_bank_connections(self.bank_assignments, threshold)
    
    def save(self, directory: str):
        """Save pattern network to directory."""
        os.makedirs(directory, exist_ok=True)
        
        if self.cooccurrence:
            self.cooccurrence.save(os.path.join(directory, "cooccurrence.npz"))
        if self.klines:
            self.klines.save(os.path.join(directory, "klines.json"))
    
    @classmethod
    def load(cls, directory: str, primitives: List[str], 
             bank_assignments: Dict[str, int] = None) -> 'PrimitivePatternNetwork':
        """Load pattern network from directory."""
        network = cls(primitives, bank_assignments)
        
        cooc_path = os.path.join(directory, "cooccurrence.npz")
        if os.path.exists(cooc_path):
            network.cooccurrence = CooccurrenceMatrix.load(cooc_path)
        
        kline_path = os.path.join(directory, "klines.json")
        if os.path.exists(kline_path):
            network.klines = KLineStore.load(kline_path)
        
        return network
```

---

## PART 4: SEMANTIC GRAPH WITH HIERARCHICAL TRAVERSAL

The graph provides RELATIONAL structure using a Duan-inspired algorithm that exploits the natural bottleneck at the primitive layer.

### 4.1 Key Insight: Primitives as Influential Nodes

The Duan algorithm achieves speedup by identifying "influential nodes" that many shortest paths pass through. In GFS, **primitives ARE the influential nodes by construction**:

```
LEXEME_A ──→ PRIMITIVE_1 ──→ LEXEME_B
         └─→ PRIMITIVE_2 ──┘

ALL paths between lexemes MUST transit through primitives.
```

This means:
1. Never search the lexeme layer directly
2. Find which primitives both lexemes share (O(1) via decomposition lookup)
3. Only compute paths within the primitive layer (~62 nodes)

### 4.2 File Structure

**Create directory**: `gse/graph/`

**File**: `gse/graph/__init__.py`
```python
from .semantic_graph import SemanticGraph, NodeType, EdgeType
from .builder import GraphBuilder
from .traversal import HierarchicalTraversal

__all__ = ['SemanticGraph', 'NodeType', 'EdgeType', 'GraphBuilder', 'HierarchicalTraversal']
```

### 4.3 Graph Structure

**File**: `gse/graph/semantic_graph.py`

```python
"""
Semantic Graph Structure

Three-layer hierarchy matching the density gradient:
1. BANK nodes (8) — abstract categories, highly isolated
2. PRIMITIVE nodes (62) — semantic primes, cross-bank connections emerge
3. LEXEME nodes (~16K) — words, densely interconnected via primitives
"""

from dataclasses import dataclass, field
from typing import Dict, List, Set, Tuple, Optional
from enum import Enum


class NodeType(Enum):
    BANK = "bank"
    PRIMITIVE = "primitive"
    LEXEME = "lexeme"


class EdgeType(Enum):
    # Structural edges (from lexicon)
    BELONGS_TO = "belongs_to"       # primitive → bank
    DECOMPOSES_TO = "decomposes_to" # lexeme → primitive
    
    # Relational edges (from polarity/co-occurrence)
    CO_OCCURS = "co_occurs"         # primitive ↔ primitive (from pattern network)
    
    # Derived edges (computed)
    SYNONYM = "synonym"             # lexeme ↔ lexeme (high positive similarity)
    ANTONYM = "antonym"             # lexeme ↔ lexeme (high negative similarity)


@dataclass
class Edge:
    """An edge in the semantic graph."""
    target: str
    edge_type: EdgeType
    weight: float = 1.0
    polarity: int = 1  # +1 for same-sense, -1 for opposite-sense


@dataclass
class Node:
    """A node in the semantic graph."""
    id: str
    node_type: NodeType
    bank: Optional[int] = None
    edges: List[Edge] = field(default_factory=list)
    metadata: Dict = field(default_factory=dict)


class SemanticGraph:
    """
    Hierarchical semantic graph.
    
    BUILT from lexicon structure — not trained.
    Used for relational queries: paths, distances, clusters.
    """
    
    def __init__(self):
        self.nodes: Dict[str, Node] = {}
        
        # Indices for fast lookup
        self._lexeme_to_primitives: Dict[str, Set[str]] = {}
        self._primitive_to_lexemes: Dict[str, Set[str]] = {}
    
    def add_node(self, node_id: str, node_type: NodeType, 
                 bank: Optional[int] = None, metadata: Dict = None):
        """Add a node to the graph."""
        if node_id not in self.nodes:
            self.nodes[node_id] = Node(
                id=node_id, 
                node_type=node_type, 
                bank=bank,
                metadata=metadata or {}
            )
    
    def add_edge(self, source: str, target: str, edge_type: EdgeType,
                 weight: float = 1.0, polarity: int = 1, bidirectional: bool = False):
        """Add an edge between nodes."""
        if source not in self.nodes or target not in self.nodes:
            return False
        
        self.nodes[source].edges.append(Edge(target, edge_type, weight, polarity))
        
        if bidirectional:
            self.nodes[target].edges.append(Edge(source, edge_type, weight, polarity))
        
        return True
    
    def index_lexeme_primitives(self, lexeme_id: str, primitive_ids: Set[str]):
        """Index the primitive decomposition of a lexeme for fast lookup."""
        self._lexeme_to_primitives[lexeme_id] = primitive_ids
        for prim_id in primitive_ids:
            if prim_id not in self._primitive_to_lexemes:
                self._primitive_to_lexemes[prim_id] = set()
            self._primitive_to_lexemes[prim_id].add(lexeme_id)
    
    def get_lexeme_primitives(self, lexeme_id: str) -> Set[str]:
        """Get primitives for a lexeme (O(1) lookup)."""
        return self._lexeme_to_primitives.get(lexeme_id, set())
    
    def get_neighbors(self, node_id: str, 
                      edge_types: Optional[List[EdgeType]] = None) -> List[Tuple[str, Edge]]:
        """Get neighboring nodes with their edges."""
        if node_id not in self.nodes:
            return []
        
        result = []
        for edge in self.nodes[node_id].edges:
            if edge_types is None or edge.edge_type in edge_types:
                result.append((edge.target, edge))
        return result
    
    def get_nodes_by_type(self, node_type: NodeType) -> List[Node]:
        """Get all nodes of a given type."""
        return [n for n in self.nodes.values() if n.node_type == node_type]
    
    def get_primitive_subgraph(self) -> Dict[str, List[Tuple[str, float]]]:
        """
        Extract just the primitive layer as an adjacency list.
        Used for efficient traversal within the bottleneck layer.
        """
        subgraph = {}
        for node in self.get_nodes_by_type(NodeType.PRIMITIVE):
            neighbors = []
            for target, edge in self.get_neighbors(node.id, [EdgeType.CO_OCCURS]):
                if self.nodes[target].node_type == NodeType.PRIMITIVE:
                    neighbors.append((target, edge.weight, edge.polarity))
            subgraph[node.id] = neighbors
        return subgraph
```

### 4.4 Graph Builder

**File**: `gse/graph/builder.py`

```python
"""
Graph Builder

Constructs the semantic graph from:
1. Lexicon decompositions (structural edges)
2. Pattern network co-occurrence (primitive connections)
"""

import sqlite3
import json
from typing import List, Dict, Optional

from gse.graph.semantic_graph import SemanticGraph, NodeType, EdgeType


class GraphBuilder:
    """
    Builds the semantic graph from existing data sources.
    NOT training — just structural construction.
    """
    
    def __init__(
        self, 
        lexicon_path: str, 
        primitives: List[str],
        bank_assignments: Dict[str, int],
        pattern_network = None
    ):
        self.lexicon_path = lexicon_path
        self.primitives = primitives
        self.bank_assignments = bank_assignments
        self.pattern_network = pattern_network
    
    def build(self) -> SemanticGraph:
        """Build the complete semantic graph."""
        graph = SemanticGraph()
        
        # Layer 0: Bank nodes
        self._add_bank_nodes(graph)
        
        # Layer 1: Primitive nodes + belongs_to edges
        self._add_primitive_nodes(graph)
        
        # Layer 1.5: Cross-bank primitive connections (from pattern network)
        if self.pattern_network:
            self._add_primitive_connections(graph)
        
        # Layer 2: Lexeme nodes + decomposes_to edges
        self._add_lexeme_nodes(graph)
        
        return graph
    
    def _add_bank_nodes(self, graph: SemanticGraph):
        """Add the 8 semantic bank nodes."""
        bank_names = [
            "SUBSTANTIVES", "DETERMINERS", "EVALUATORS", "MENTAL",
            "ACTION", "TEMPORAL", "SPATIAL", "LOGICAL"
        ]
        for i, name in enumerate(bank_names):
            graph.add_node(
                f"bank:{name}",
                NodeType.BANK,
                bank=i,
                metadata={"name": name}
            )
    
    def _add_primitive_nodes(self, graph: SemanticGraph):
        """Add primitive nodes and link to banks."""
        for prim in self.primitives:
            bank_val = self.bank_assignments.get(prim)
            
            graph.add_node(
                f"prim:{prim}",
                NodeType.PRIMITIVE,
                bank=bank_val,
                metadata={"name": prim}
            )
            
            # Link to bank
            if bank_val is not None:
                bank_names = [
                    "SUBSTANTIVES", "DETERMINERS", "EVALUATORS", "MENTAL",
                    "ACTION", "TEMPORAL", "SPATIAL", "LOGICAL"
                ]
                if bank_val < len(bank_names):
                    graph.add_edge(
                        f"prim:{prim}",
                        f"bank:{bank_names[bank_val]}",
                        EdgeType.BELONGS_TO
                    )
    
    def _add_primitive_connections(self, graph: SemanticGraph):
        """Add cross-bank primitive connections from pattern network."""
        bridges = self.pattern_network.get_cross_bank_bridges(threshold=0.1)
        
        for prim1, prim2, weight in bridges:
            graph.add_edge(
                f"prim:{prim1}",
                f"prim:{prim2}",
                EdgeType.CO_OCCURS,
                weight=weight,
                bidirectional=True
            )
        
        print(f"Added {len(bridges)} cross-bank primitive connections")
    
    def _add_lexeme_nodes(self, graph: SemanticGraph):
        """Add lexeme nodes from lexicon."""
        conn = sqlite3.connect(self.lexicon_path)
        cursor = conn.cursor()
        
        cursor.execute("SELECT lemma, pos, decomposition FROM lexicon WHERE decomposition IS NOT NULL")
        
        n_lexemes = 0
        for lemma, pos, decomp_json in cursor.fetchall():
            if not decomp_json:
                continue
            
            try:
                decomp = json.loads(decomp_json)
            except json.JSONDecodeError:
                continue
            
            node_id = f"lex:{lemma}:{pos}" if pos else f"lex:{lemma}"
            
            # Extract primitives and determine dominant bank
            primitive_ids = set()
            bank_counts = {}
            
            for item in decomp:
                if isinstance(item, (list, tuple)) and len(item) >= 2:
                    prim = item[0]
                    if prim in self.primitives or prim in [v[0] for v in getattr(self, '_antonym_map', {}).values()]:
                        # Handle antonym canonicalization
                        from gse.primitives import ANTONYM_CANONICAL
                        if prim in ANTONYM_CANONICAL:
                            prim = ANTONYM_CANONICAL[prim][0]
                        
                        prim_id = f"prim:{prim}"
                        primitive_ids.add(prim_id)
                        
                        bank = self.bank_assignments.get(prim)
                        if bank is not None:
                            bank_counts[bank] = bank_counts.get(bank, 0) + 1
            
            dominant_bank = max(bank_counts, key=bank_counts.get) if bank_counts else None
            
            graph.add_node(
                node_id,
                NodeType.LEXEME,
                bank=dominant_bank,
                metadata={"lemma": lemma, "pos": pos}
            )
            
            # Link to primitives and index for fast lookup
            for prim_id in primitive_ids:
                if prim_id in graph.nodes:
                    graph.add_edge(node_id, prim_id, EdgeType.DECOMPOSES_TO)
            
            graph.index_lexeme_primitives(node_id, primitive_ids)
            n_lexemes += 1
        
        conn.close()
        print(f"Added {n_lexemes} lexeme nodes")
```

### 4.5 Hierarchical Traversal (Duan-Inspired)

**File**: `gse/graph/traversal.py`

```python
"""
Hierarchical Traversal (Duan-Inspired)

Exploits the natural bottleneck at the primitive layer:
- ALL paths between lexemes transit through primitives
- The expensive search happens in ~62 node space, not ~16K
- Uses co-occurrence matrix as precomputed edge weights

Based on insight from: "New Method Is the Fastest Way To Find the Best Routes"
(Quanta Magazine, August 2025) — slicing graph into layers and identifying 
influential nodes that many paths pass through.
"""

from typing import Dict, List, Set, Tuple, Optional
import numpy as np
from collections import defaultdict
import heapq

from gse.graph.semantic_graph import SemanticGraph, NodeType, EdgeType


class HierarchicalTraversal:
    """
    Semantic distance via hierarchical traversal.
    
    Key insight: Primitives are the "influential nodes" by construction.
    We never search the lexeme layer directly.
    """
    
    def __init__(self, graph: SemanticGraph, cooccurrence_matrix = None):
        self.graph = graph
        self.cooccurrence = cooccurrence_matrix
        
        # Extract primitive subgraph for efficient traversal
        self._primitive_subgraph = graph.get_primitive_subgraph()
        
        # Precompute primitive distances (Floyd-Warshall on ~62 nodes is fast)
        self._primitive_distances: Optional[Dict] = None
        self._primitive_polarities: Optional[Dict] = None
    
    def precompute_primitive_distances(self):
        """
        Precompute all-pairs shortest paths on primitive layer.
        Floyd-Warshall on 62 nodes: O(62³) ≈ 238,328 operations — instant.
        """
        primitives = [n.id for n in self.graph.get_nodes_by_type(NodeType.PRIMITIVE)]
        n = len(primitives)
        prim_to_idx = {p: i for i, p in enumerate(primitives)}
        
        # Initialize distance matrix
        dist = np.full((n, n), np.inf)
        polarity = np.ones((n, n), dtype=int)
        np.fill_diagonal(dist, 0)
        
        # Fill in direct edges
        for prim in primitives:
            i = prim_to_idx[prim]
            for neighbor, weight, pol in self._primitive_subgraph.get(prim, []):
                if neighbor in prim_to_idx:
                    j = prim_to_idx[neighbor]
                    # Convert co-occurrence probability to distance
                    # High probability = low distance
                    edge_dist = 1.0 - weight if weight < 1.0 else 0.1
                    dist[i, j] = edge_dist
                    polarity[i, j] = pol
        
        # Floyd-Warshall
        for k in range(n):
            for i in range(n):
                for j in range(n):
                    if dist[i, k] + dist[k, j] < dist[i, j]:
                        dist[i, j] = dist[i, k] + dist[k, j]
                        # Polarity multiplies along path
                        polarity[i, j] = polarity[i, k] * polarity[k, j]
        
        # Store results
        self._primitive_distances = {}
        self._primitive_polarities = {}
        for i, p1 in enumerate(primitives):
            for j, p2 in enumerate(primitives):
                key = (p1, p2)
                self._primitive_distances[key] = dist[i, j]
                self._primitive_polarities[key] = polarity[i, j]
    
    def semantic_distance(
        self, 
        word_a: str, 
        pos_a: Optional[str],
        word_b: str, 
        pos_b: Optional[str]
    ) -> Tuple[float, int, List[str]]:
        """
        Compute semantic distance between two words.
        
        Returns: (distance, polarity, path)
            - distance: Semantic distance (0 = identical, inf = unrelated)
            - polarity: +1 for synonymy chain, -1 for antonymy chain
            - path: List of primitive nodes in the path
        """
        # Phase 1: Lift to primitive layer (O(1) via index lookup)
        lex_a = f"lex:{word_a}:{pos_a}" if pos_a else f"lex:{word_a}"
        lex_b = f"lex:{word_b}:{pos_b}" if pos_b else f"lex:{word_b}"
        
        prims_a = self.graph.get_lexeme_primitives(lex_a)
        prims_b = self.graph.get_lexeme_primitives(lex_b)
        
        if not prims_a or not prims_b:
            return float('inf'), 0, []
        
        # Phase 2: Check direct overlap (same primitives = very related)
        shared = prims_a & prims_b
        if shared:
            # Words share primitives → compute overlap-based distance
            jaccard = len(shared) / len(prims_a | prims_b)
            return 1.0 - jaccard, 1, list(shared)
        
        # Phase 3: Find shortest path through primitive layer
        if self._primitive_distances is None:
            self.precompute_primitive_distances()
        
        best_distance = float('inf')
        best_polarity = 1
        best_path = []
        
        # Try all pairs of primitives
        for p_a in prims_a:
            for p_b in prims_b:
                key = (p_a, p_b)
                if key in self._primitive_distances:
                    dist = self._primitive_distances[key]
                    if dist < best_distance:
                        best_distance = dist
                        best_polarity = self._primitive_polarities.get(key, 1)
                        best_path = [p_a, p_b]  # Simplified path
        
        # Add base distance for having to transit through primitives
        if best_distance < float('inf'):
            best_distance += 0.5  # Penalty for not sharing primitives directly
        
        return best_distance, best_polarity, best_path
    
    def find_related_words(
        self, 
        word: str, 
        pos: Optional[str],
        relation: str = "synonym",  # "synonym" or "antonym"
        max_results: int = 10
    ) -> List[Tuple[str, str, float]]:
        """
        Find words related to the given word.
        
        Uses primitive layer to efficiently find candidates:
        1. Get primitives for input word
        2. Find lexemes sharing those primitives
        3. Score by overlap
        """
        lex_id = f"lex:{word}:{pos}" if pos else f"lex:{word}"
        prims = self.graph.get_lexeme_primitives(lex_id)
        
        if not prims:
            return []
        
        # Find lexemes sharing primitives
        candidates = set()
        for prim in prims:
            # Get all lexemes that have this primitive
            for node_id, node_prims in self.graph._lexeme_to_primitives.items():
                if prim in node_prims and node_id != lex_id:
                    candidates.add(node_id)
        
        # Score candidates
        scored = []
        for cand_id in candidates:
            cand_prims = self.graph.get_lexeme_primitives(cand_id)
            
            # Jaccard similarity
            shared = prims & cand_prims
            union = prims | cand_prims
            similarity = len(shared) / len(union) if union else 0
            
            # Extract lemma and pos
            parts = cand_id.split(":")
            cand_lemma = parts[1] if len(parts) > 1 else cand_id
            cand_pos = parts[2] if len(parts) > 2 else None
            
            scored.append((cand_lemma, cand_pos, similarity))
        
        # Sort by similarity
        scored.sort(key=lambda x: -x[2])
        
        return scored[:max_results]
    
    def find_bridge_primitives(
        self, 
        prims_a: Set[str], 
        prims_b: Set[str]
    ) -> Set[str]:
        """
        Find primitives that bridge two primitive sets.
        These are the "influential nodes" for paths between them.
        """
        bridges = set()
        
        if self.cooccurrence:
            for p_a in prims_a:
                prim_name_a = p_a.replace("prim:", "")
                for p_b in prims_b:
                    prim_name_b = p_b.replace("prim:", "")
                    # High co-occurrence = good bridge
                    prob = self.cooccurrence.get_probability(prim_name_a, prim_name_b)
                    if prob > 0.1:
                        bridges.add(p_a)
                        bridges.add(p_b)
        
        return bridges
```

---

## PART 5: MULTI-SCALE ENCODING

Each scale has its own primitive vocabulary. They compose, not conflate.

### 5.1 File Structure

**Create directory**: `gse/scales/`

**File**: `gse/scales/__init__.py`
```python
from .lexical import LexicalScale
from .syntactic import SyntacticScale, SyntacticPattern, SYNTACTIC_PRIMITIVES
from .discourse import DiscourseScale, DiscourseRelation, DISCOURSE_PRIMITIVES
from .textual import TextualScale, TextualConstraints

__all__ = [
    'LexicalScale', 
    'SyntacticScale', 'SyntacticPattern', 'SYNTACTIC_PRIMITIVES',
    'DiscourseScale', 'DiscourseRelation', 'DISCOURSE_PRIMITIVES',
    'TextualScale', 'TextualConstraints'
]
```

### 5.2 Lexical Scale

**File**: `gse/scales/lexical.py`

```python
"""
Lexical Scale: Word-Level Semantic Encoding

This is the primary scale — wraps existing GSE functionality.
Uses NSM semantic primes (~62 primitives).
"""

from typing import Optional, List
from gse.vectors import SparseVector

# Re-export from existing GSE
D = 8192  # Dimension


class LexicalScale:
    """
    Word-level semantic encoding.
    
    Wraps existing GSE lexicon and composition systems.
    """
    
    def __init__(self, lexicon, basis, composer):
        self.lexicon = lexicon
        self.basis = basis
        self.composer = composer
        self.dimension = D
    
    def encode_word(self, word: str, pos: Optional[str] = None) -> SparseVector:
        """Encode a single word."""
        entry = self.lexicon.lookup(word, pos)
        if entry:
            return entry.vector
        return SparseVector.zeros(self.dimension)
    
    def encode_phrase(self, parsed_sentence) -> SparseVector:
        """Encode a parsed phrase."""
        result = self.composer.compose(parsed_sentence)
        return result.sentence_vector
    
    def get_primitives_for_word(self, word: str, pos: Optional[str] = None) -> List[str]:
        """Get the primitive decomposition for a word."""
        entry = self.lexicon.lookup(word, pos)
        if entry and entry.decomposition:
            return [item[0] for item in entry.decomposition if isinstance(item, (list, tuple))]
        return []
```

### 5.3 Syntactic Scale

**File**: `gse/scales/syntactic.py`

```python
"""
Syntactic Scale: Sentence-Level Grammatical Structure

Primitives are grammatical roles, NOT semantic concepts.
Encodes HOW something is said, not WHAT is said.
"""

from dataclasses import dataclass
from typing import Dict, List, Optional

# Grammatical primitives — DIFFERENT from semantic primitives
SYNTACTIC_PRIMITIVES = [
    # Core structure
    "SYN_SUBJ", "SYN_PRED", "SYN_OBJ", "SYN_COMPL",
    # Modification
    "SYN_ADJ_MOD", "SYN_ADV_MOD", "SYN_DET", "SYN_QUANT",
    # Subordination
    "SYN_REL_CL", "SYN_SUB_CL", "SYN_INF_CL",
    # Coordination
    "SYN_COORD", "SYN_DISJ",
    # TAM (Tense-Aspect-Mood)
    "SYN_TENSE_PAST", "SYN_TENSE_PRES", "SYN_TENSE_FUT",
    "SYN_ASPECT_PERF", "SYN_ASPECT_PROG",
    "SYN_MOOD_DECL", "SYN_MOOD_INTER", "SYN_MOOD_IMP",
]


@dataclass
class SyntacticPattern:
    """A recognized syntactic pattern."""
    pattern_type: str  # "SVO", "SV", "PASSIVE", etc.
    structure: Dict[str, List[int]]  # role → token indices
    tam_features: Dict[str, str]  # Tense-Aspect-Mood features


class SyntacticScale:
    """
    Sentence-level syntactic encoding.
    
    Uses spaCy for PARSING (interface to external tool — acceptable).
    """
    
    def __init__(self, parser):
        self.parser = parser
    
    def analyze(self, text: str) -> SyntacticPattern:
        """Analyze syntactic structure."""
        parsed = self.parser.parse_single(text)
        
        structure = {
            'subject': [],
            'predicate': [],
            'object': [],
            'modifiers': [],
        }
        
        tam_features = {}
        
        for i, token in enumerate(parsed.tokens):
            dep = str(token.dep).lower() if hasattr(token, 'dep') else ""
            
            if dep in ['nsubj', 'nsubjpass']:
                structure['subject'].append(i)
            elif dep == 'root':
                structure['predicate'].append(i)
            elif dep in ['dobj', 'obj', 'iobj']:
                structure['object'].append(i)
            elif dep in ['amod', 'advmod', 'prep']:
                structure['modifiers'].append(i)
        
        # Determine pattern type
        if structure['subject'] and structure['predicate'] and structure['object']:
            pattern_type = "SVO"
        elif structure['subject'] and structure['predicate']:
            pattern_type = "SV"
        else:
            pattern_type = "FRAGMENT"
        
        return SyntacticPattern(
            pattern_type=pattern_type,
            structure=structure,
            tam_features=tam_features
        )
```

### 5.4 Discourse Scale

**File**: `gse/scales/discourse.py`

```python
"""
Discourse Scale: Paragraph-Level Coherence

Primitives are rhetorical moves, NOT semantic or grammatical.
Encodes how sentences RELATE to each other.

CRITICAL: Detection via VECTOR SIMILARITY, not string matching.
Discourse markers in lexicon have decompositions with discourse primitives.
"""

from dataclasses import dataclass
from typing import Dict, List

from gse.vectors import SparseVector

# Discourse primitives — DIFFERENT from lexical primitives
DISCOURSE_PRIMITIVES = [
    # Coherence relations
    "D_CONTINUATION",   # Continues previous topic
    "D_CONTRAST",       # Contrasts with previous
    "D_ELABORATION",    # Elaborates on previous
    "D_RESULT",         # Result of previous
    "D_EXPLANATION",    # Explains previous
    
    # Progression
    "D_ESCALATION",     # Increases intensity
    "D_RESOLUTION",     # Resolves tension
    "D_COMPLICATION",   # Introduces complication
    
    # Information status
    "D_TOPIC_MAINTAIN", # Same topic
    "D_TOPIC_SHIFT",    # New topic
]


@dataclass
class DiscourseRelation:
    """A detected discourse relation."""
    relation_type: str
    source_idx: int
    target_idx: int
    confidence: float


class DiscourseScale:
    """
    Paragraph-level discourse encoding.
    
    Detection via VECTOR SIMILARITY:
    1. Discourse markers should have lexicon entries with D_* primitives
    2. Sentence vectors inherit D_* activations via composition
    3. Detection = cosine to D_* primitive vectors
    
    NO STRING MATCHING.
    """
    
    def __init__(self, basis, lexicon):
        self.basis = basis
        self.lexicon = lexicon
        
        # Build discourse primitive vectors (if they exist in basis)
        self.discourse_vectors = {}
        for prim in DISCOURSE_PRIMITIVES:
            if hasattr(basis, 'primitives') and prim in basis.primitives:
                self.discourse_vectors[prim] = basis.primitives[prim]
    
    def detect_relations(self, sentence_vec: SparseVector) -> Dict[str, float]:
        """
        Detect discourse signals in a sentence vector.
        Returns similarity to each discourse primitive.
        """
        if not self.discourse_vectors:
            return {}
        
        return {
            prim: sentence_vec.cosine(vec)
            for prim, vec in self.discourse_vectors.items()
        }
    
    def analyze_paragraph(
        self, 
        sentence_vecs: List[SparseVector]
    ) -> List[DiscourseRelation]:
        """Analyze discourse structure of a paragraph."""
        if len(sentence_vecs) < 2:
            return []
        
        relations = []
        
        for i, vec in enumerate(sentence_vecs[1:], start=1):
            signals = self.detect_relations(vec)
            
            if signals:
                dominant = max(signals.items(), key=lambda x: x[1])
                if dominant[1] > 0.1:
                    relations.append(DiscourseRelation(
                        relation_type=dominant[0],
                        source_idx=i - 1,
                        target_idx=i,
                        confidence=dominant[1]
                    ))
        
        return relations
```

### 5.5 Textual Scale

**File**: `gse/scales/textual.py`

```python
"""
Textual Scale: Document-Level Constraint Envelope

NOT a vector encoding — constraints DERIVED from vector structure.
Shapes how other scales operate by providing priors.

NO STRING HEURISTICS — infer from vector characteristics.
"""

from dataclasses import dataclass, field
from typing import Dict, Optional
from enum import Enum

from gse.vectors import SparseVector, cross_bank_surprise


class Genre(Enum):
    ACADEMIC = "academic"
    CASUAL = "casual"
    NARRATIVE = "narrative"
    TECHNICAL = "technical"
    GENERAL = "general"


class Register(Enum):
    FORMAL = "formal"
    INFORMAL = "informal"
    NEUTRAL = "neutral"


@dataclass
class TextualConstraints:
    """Document-level constraints that shape interpretation."""
    genre: Genre = Genre.GENERAL
    register: Register = Register.NEUTRAL
    confidence: float = 0.5
    
    # Derived from vector analysis
    complexity_score: float = 0.5
    bank_diversity: float = 0.5
    
    # Priors on disambiguation
    sense_priors: Dict[str, float] = field(default_factory=dict)


class TextualScale:
    """
    Document-level constraint detection.
    
    DERIVES constraints from vector structure, not string heuristics.
    """
    
    def __init__(self, basis=None):
        self.basis = basis
    
    def detect_constraints(self, doc_vector: SparseVector) -> TextualConstraints:
        """
        Infer document constraints from vector structure.
        
        NO STRING HEURISTICS — all from vector characteristics.
        """
        # Analyze cross-bank activation pattern
        surprise = cross_bank_surprise(doc_vector)
        
        # High bank entropy = complex thought = likely formal
        # Low bank entropy = simple = likely informal
        bank_entropy = surprise['bank_entropy']
        
        if bank_entropy > 0.7:
            register = Register.FORMAL
        elif bank_entropy < 0.3:
            register = Register.INFORMAL
        else:
            register = Register.NEUTRAL
        
        # Surprise score indicates complexity
        complexity = surprise['surprise_score']
        
        # Genre detection would require K-line patterns for genre profiles
        # For now, default to GENERAL
        genre = Genre.GENERAL
        
        return TextualConstraints(
            genre=genre,
            register=register,
            confidence=0.6,
            complexity_score=complexity,
            bank_diversity=bank_entropy,
        )
```

---

## PART 6: ORCHESTRATION LAYER

The orchestration layer coordinates all components, routing between mechanisms based on query type.

### 6.1 File Structure

**Create directory**: `gse/orchestration/`

**File**: `gse/orchestration/__init__.py`
```python
from .coordinator import Coordinator, ProcessingResult
from .collision import CollisionClassifier, CollisionType
from .ambiguity_handler import AmbiguityHandler, AmbiguityReport

__all__ = [
    'Coordinator', 'ProcessingResult',
    'CollisionClassifier', 'CollisionType',
    'AmbiguityHandler', 'AmbiguityReport'
]
```

### 6.2 Collision Classifier

**File**: `gse/orchestration/collision.py`

```python
"""
Collision Classifier

When multiple mechanisms give different answers, classify the collision type
and determine appropriate resolution.
"""

from dataclasses import dataclass
from typing import List, Optional
from enum import Enum
import numpy as np

from gse.vectors import SparseVector


class CollisionType(Enum):
    UNANIMOUS = "unanimous"         # All mechanisms agree
    CONSTRUCTIVE = "constructive"   # Partial agreement, can synthesize
    INTERFERENCE = "interference"   # Weak agreement, flag uncertainty
    DESTRUCTIVE = "destructive"     # Strong disagreement, return ambiguous


@dataclass
class MechanismOutput:
    """Output from a single mechanism."""
    mechanism: str  # "pattern", "graph", "vector"
    result: any
    confidence: float
    vector_signature: Optional[SparseVector] = None


class CollisionClassifier:
    """
    Classify collision type when mechanisms disagree.
    """
    
    def __init__(
        self,
        unanimous_threshold: float = 0.85,
        constructive_threshold: float = 0.60,
        interference_threshold: float = 0.40
    ):
        self.unanimous_threshold = unanimous_threshold
        self.constructive_threshold = constructive_threshold
        self.interference_threshold = interference_threshold
    
    def classify(self, outputs: List[MechanismOutput]) -> CollisionType:
        """Classify collision type from mechanism outputs."""
        if len(outputs) < 2:
            return CollisionType.UNANIMOUS
        
        # Compute pairwise similarities
        similarities = []
        for i, o1 in enumerate(outputs):
            for o2 in outputs[i+1:]:
                if o1.vector_signature and o2.vector_signature:
                    sim = o1.vector_signature.cosine(o2.vector_signature)
                    similarities.append(sim)
                else:
                    # Fall back to confidence comparison
                    conf_sim = 1.0 - abs(o1.confidence - o2.confidence)
                    similarities.append(conf_sim)
        
        if not similarities:
            return CollisionType.UNANIMOUS
        
        mean_sim = np.mean(similarities)
        
        if mean_sim >= self.unanimous_threshold:
            return CollisionType.UNANIMOUS
        elif mean_sim >= self.constructive_threshold:
            return CollisionType.CONSTRUCTIVE
        elif mean_sim >= self.interference_threshold:
            return CollisionType.INTERFERENCE
        else:
            return CollisionType.DESTRUCTIVE
    
    def get_confidence_for_collision(self, collision_type: CollisionType) -> float:
        """Return appropriate confidence level for collision type."""
        confidence_map = {
            CollisionType.UNANIMOUS: 0.95,
            CollisionType.CONSTRUCTIVE: 0.75,
            CollisionType.INTERFERENCE: 0.50,
            CollisionType.DESTRUCTIVE: 0.25,
        }
        return confidence_map.get(collision_type, 0.5)
```

### 6.3 Ambiguity Handler

**File**: `gse/orchestration/ambiguity_handler.py`

```python
"""
Ambiguity Handler

Handles cases where disambiguation fails or confidence is too low.
Philosophy: "I don't know" is better than guessing wrong.
"""

from dataclasses import dataclass
from typing import List, Dict, Optional


@dataclass
class AmbiguityReport:
    """Report of unresolved ambiguity."""
    text: str
    ambiguous_tokens: List[str]
    possible_interpretations: List[Dict]
    recommended_action: str  # "accept", "return_multiple", "flag_uncertainty"
    confidence: float


class AmbiguityHandler:
    """
    Handle unresolved ambiguities gracefully.
    DOES NOT GUESS. Returns "ambiguous" when uncertain.
    """
    
    def __init__(self, confidence_threshold: float = 0.6):
        self.confidence_threshold = confidence_threshold
    
    def assess(
        self,
        text: str,
        ambiguous_tokens: List[str],
        candidates: List[Dict],
        confidence: float
    ) -> AmbiguityReport:
        """Assess ambiguity and recommend action."""
        
        if confidence >= self.confidence_threshold and not ambiguous_tokens:
            return AmbiguityReport(
                text=text,
                ambiguous_tokens=[],
                possible_interpretations=candidates[:1] if candidates else [],
                recommended_action="accept",
                confidence=confidence
            )
        
        if len(candidates) >= 2:
            return AmbiguityReport(
                text=text,
                ambiguous_tokens=ambiguous_tokens,
                possible_interpretations=candidates[:3],
                recommended_action="return_multiple",
                confidence=confidence
            )
        
        return AmbiguityReport(
            text=text,
            ambiguous_tokens=ambiguous_tokens,
            possible_interpretations=candidates,
            recommended_action="flag_uncertainty",
            confidence=confidence
        )
```

### 6.4 Main Coordinator

**File**: `gse/orchestration/coordinator.py`

```python
"""
Main Orchestration Coordinator

Routes between mechanisms based on query type:
- Graph traversal for relational queries
- Vector similarity for coherence/similarity queries
- Pattern network for disambiguation/completion
- Multi-scale encoding for full analysis

This is VALID CONSTRAINT ENFORCEMENT in a bounded domain:
- 3 mechanisms
- Known query types
- Structured input

NOT a homunculus claim.
"""

from dataclasses import dataclass, field
from typing import Dict, List, Optional, Set, Tuple
import hashlib

from gse.vectors import SparseVector
from gse.patterns.pattern_network import PrimitivePatternNetwork
from gse.graph.traversal import HierarchicalTraversal
from gse.scales.lexical import LexicalScale
from gse.scales.syntactic import SyntacticScale, SyntacticPattern
from gse.scales.discourse import DiscourseScale, DiscourseRelation
from gse.scales.textual import TextualScale, TextualConstraints
from gse.orchestration.collision import CollisionClassifier, CollisionType, MechanismOutput
from gse.orchestration.ambiguity_handler import AmbiguityHandler, AmbiguityReport


@dataclass
class ProcessingResult:
    """Complete result from the orchestration pipeline."""
    text: str
    
    # Multi-scale encodings
    lexical_vector: SparseVector
    syntactic_pattern: Optional[SyntacticPattern]
    discourse_relations: List[DiscourseRelation]
    textual_constraints: TextualConstraints
    
    # Confidence and ambiguity
    confidence: float
    is_ambiguous: bool
    ambiguous_tokens: List[str] = field(default_factory=list)
    
    # Collision information
    collision_type: Optional[CollisionType] = None
    
    # Primitive pattern analysis
    active_primitives: Set[Tuple[str, int]] = field(default_factory=set)
    predicted_primitives: List[Tuple[str, int, float]] = field(default_factory=list)


class Coordinator:
    """
    Main orchestration coordinator.
    
    Routes between:
    - Pattern network (primitive pattern recognition)
    - Graph traversal (relational queries)  
    - Vector similarity (coherence scoring)
    - Multi-scale encoding (hierarchical processing)
    """
    
    def __init__(
        self,
        lexical_scale: LexicalScale,
        syntactic_scale: Optional[SyntacticScale] = None,
        discourse_scale: Optional[DiscourseScale] = None,
        textual_scale: Optional[TextualScale] = None,
        pattern_network: Optional[PrimitivePatternNetwork] = None,
        graph_traversal: Optional[HierarchicalTraversal] = None,
        collision_classifier: Optional[CollisionClassifier] = None,
        ambiguity_handler: Optional[AmbiguityHandler] = None,
    ):
        self.lexical = lexical_scale
        self.syntactic = syntactic_scale
        self.discourse = discourse_scale
        self.textual = textual_scale
        self.pattern_network = pattern_network
        self.traversal = graph_traversal
        
        self.collision_classifier = collision_classifier or CollisionClassifier()
        self.ambiguity_handler = ambiguity_handler or AmbiguityHandler()
    
    def process(self, text: str, parsed=None) -> ProcessingResult:
        """
        Process text through multi-scale pipeline.
        """
        # Lexical encoding (always)
        if parsed:
            lexical_vec = self.lexical.encode_phrase(parsed)
        else:
            # Simple word-by-word if no parse provided
            words = text.split()
            vecs = [self.lexical.encode_word(w) for w in words]
            from gse.vectors import bundle
            lexical_vec = bundle(vecs) if vecs else SparseVector.zeros(self.lexical.dimension)
        
        # Syntactic analysis (if available)
        syntactic_pattern = None
        if self.syntactic:
            syntactic_pattern = self.syntactic.analyze(text)
        
        # Discourse analysis (if paragraph-level)
        discourse_relations = []
        # Would require sentence segmentation for real use
        
        # Textual constraints (from vector structure)
        textual_constraints = TextualConstraints()
        if self.textual:
            textual_constraints = self.textual.detect_constraints(lexical_vec)
        
        # Pattern network analysis
        active_primitives = set()
        predicted_primitives = []
        if self.pattern_network:
            # Extract active primitives from vector
            # (This would need to be implemented based on lexicon lookup)
            pass
        
        # Confidence estimation
        confidence = 0.7  # Base confidence
        
        # Check for ambiguity
        ambiguous_tokens = []
        is_ambiguous = False
        
        # Adjust confidence based on textual complexity
        confidence *= (1.0 - textual_constraints.complexity_score * 0.3)
        
        return ProcessingResult(
            text=text,
            lexical_vector=lexical_vec,
            syntactic_pattern=syntactic_pattern,
            discourse_relations=discourse_relations,
            textual_constraints=textual_constraints,
            confidence=confidence,
            is_ambiguous=is_ambiguous,
            ambiguous_tokens=ambiguous_tokens,
            active_primitives=active_primitives,
            predicted_primitives=predicted_primitives,
        )
    
    def query_relationship(
        self, 
        word_a: str, pos_a: Optional[str],
        word_b: str, pos_b: Optional[str]
    ) -> Dict:
        """
        Query relationship between two words.
        Uses GRAPH TRAVERSAL mechanism.
        """
        if not self.traversal:
            return {'error': 'Graph traversal not configured'}
        
        distance, polarity, path = self.traversal.semantic_distance(
            word_a, pos_a, word_b, pos_b
        )
        
        if distance == float('inf'):
            return {
                'related': False,
                'distance': None,
                'relationship': 'unknown',
                'path': []
            }
        
        return {
            'related': True,
            'distance': distance,
            'relationship': 'synonym' if polarity == 1 else 'antonym',
            'polarity': polarity,
            'path': path
        }
    
    def compute_similarity(self, text_a: str, text_b: str, parsed_a=None, parsed_b=None) -> float:
        """
        Compute semantic similarity between texts.
        Uses VECTOR SIMILARITY mechanism.
        """
        result_a = self.process(text_a, parsed_a)
        result_b = self.process(text_b, parsed_b)
        
        return result_a.lexical_vector.cosine(result_b.lexical_vector)
    
    def find_related(
        self,
        word: str,
        pos: Optional[str] = None,
        relation: str = "synonym",
        max_results: int = 10
    ) -> List[Tuple[str, str, float]]:
        """
        Find words related to the given word.
        Uses GRAPH TRAVERSAL mechanism.
        """
        if not self.traversal:
            return []
        
        return self.traversal.find_related_words(word, pos, relation, max_results)
```

---

## PART 7: MIGRATION SCRIPT

This script migrates the existing GSE codebase to GFS.

**File**: `scripts/migrate_to_gfs.py`

```python
#!/usr/bin/env python3
"""
Migration Script: GSE → GFS

Performs the following:
1. Verifies existing GSE installation
2. Creates new directory structure
3. Learns pattern network from lexicon
4. Builds semantic graph
5. Runs validation tests
"""

import os
import sys
from pathlib import Path

# Add GSE to path
GSE_PATH = Path("/Users/rohanvinaik/gse")
sys.path.insert(0, str(GSE_PATH))


def verify_gse_installation():
    """Verify existing GSE components."""
    print("Verifying GSE installation...")
    
    required_files = [
        "gse/vectors.py",
        "gse/primitives.py", 
        "gse/lexicon.py",
        "gse/lexicon_generator.py",
        "gse/parser.py",
        "gse/composer.py",
        "data/lexicon.db",
    ]
    
    missing = []
    for f in required_files:
        if not (GSE_PATH / f).exists():
            missing.append(f)
    
    if missing:
        print(f"ERROR: Missing files: {missing}")
        return False
    
    print("✓ GSE installation verified")
    return True


def create_directory_structure():
    """Create new GFS directories."""
    print("Creating directory structure...")
    
    new_dirs = [
        "gse/patterns",
        "gse/graph", 
        "gse/scales",
        "gse/orchestration",
        "gse/cache",
        "data/patterns",
    ]
    
    for d in new_dirs:
        path = GSE_PATH / d
        path.mkdir(parents=True, exist_ok=True)
        
        # Create __init__.py if needed
        init_file = path / "__init__.py"
        if not init_file.exists() and "data" not in d:
            init_file.touch()
    
    print("✓ Directory structure created")


def learn_pattern_network():
    """Learn pattern network from lexicon."""
    print("Learning pattern network...")
    
    from gse.primitives import PRIMITIVES, PRIMITIVE_BANKS
    from gse.patterns.pattern_network import PrimitivePatternNetwork
    
    lexicon_path = str(GSE_PATH / "data/lexicon.db")
    
    # Convert PRIMITIVE_BANKS to dict if needed
    bank_dict = {}
    if hasattr(PRIMITIVE_BANKS, 'items'):
        bank_dict = dict(PRIMITIVE_BANKS)
    else:
        # Assume it's already a mapping
        for prim in PRIMITIVES:
            if prim in PRIMITIVE_BANKS:
                bank_dict[prim] = PRIMITIVE_BANKS[prim]
    
    network = PrimitivePatternNetwork(PRIMITIVES, bank_dict)
    network.learn(lexicon_path)
    
    # Save
    network.save(str(GSE_PATH / "data/patterns"))
    
    print(f"✓ Pattern network learned: {len(network.klines)} K-lines")
    return network


def build_semantic_graph(pattern_network):
    """Build semantic graph from lexicon."""
    print("Building semantic graph...")
    
    from gse.primitives import PRIMITIVES, PRIMITIVE_BANKS
    from gse.graph.builder import GraphBuilder
    
    lexicon_path = str(GSE_PATH / "data/lexicon.db")
    
    # Convert bank assignments
    bank_dict = {}
    for prim in PRIMITIVES:
        if prim in PRIMITIVE_BANKS:
            bank = PRIMITIVE_BANKS[prim]
            bank_dict[prim] = bank.value if hasattr(bank, 'value') else bank
    
    builder = GraphBuilder(
        lexicon_path=lexicon_path,
        primitives=PRIMITIVES,
        bank_assignments=bank_dict,
        pattern_network=pattern_network
    )
    
    graph = builder.build()
    
    print(f"✓ Semantic graph built: {len(graph.nodes)} nodes")
    return graph


def run_validation_tests():
    """Run basic validation tests."""
    print("Running validation tests...")
    
    tests_passed = 0
    tests_failed = 0
    
    # Test 1: Polarity canonicalization
    try:
        from gse.primitives import canonicalize_decomposition, Polarity
        
        decomp = [("BAD", "evaluation"), ("FEEL", "experiencer")]
        canonical = canonicalize_decomposition(decomp)
        
        assert any(a.primitive == "GOOD" and a.polarity == Polarity.NEGATIVE for a in canonical)
        print("  ✓ Polarity canonicalization")
        tests_passed += 1
    except Exception as e:
        print(f"  ✗ Polarity canonicalization: {e}")
        tests_failed += 1
    
    # Test 2: Co-occurrence matrix
    try:
        from gse.patterns.cooccurrence import CooccurrenceMatrix
        
        matrix = CooccurrenceMatrix.load(str(GSE_PATH / "data/patterns/cooccurrence.npz"))
        assert matrix.n_words_learned > 0
        print(f"  ✓ Co-occurrence matrix ({matrix.n_words_learned} words)")
        tests_passed += 1
    except Exception as e:
        print(f"  ✗ Co-occurrence matrix: {e}")
        tests_failed += 1
    
    # Test 3: K-line storage
    try:
        from gse.patterns.klines import KLineStore
        
        store = KLineStore.load(str(GSE_PATH / "data/patterns/klines.json"))
        assert len(store) > 0
        print(f"  ✓ K-line storage ({len(store)} patterns)")
        tests_passed += 1
    except Exception as e:
        print(f"  ✗ K-line storage: {e}")
        tests_failed += 1
    
    # Test 4: Cross-bank surprise
    try:
        from gse.vectors import cross_bank_surprise, SparseVector
        
        # Create a test vector
        vec = SparseVector.zeros(8192)
        vec.positive_indices = list(range(100, 200))  # Some activity in bank 0
        
        surprise = cross_bank_surprise(vec)
        assert 'active_banks' in surprise
        print("  ✓ Cross-bank surprise")
        tests_passed += 1
    except Exception as e:
        print(f"  ✗ Cross-bank surprise: {e}")
        tests_failed += 1
    
    print(f"\nValidation: {tests_passed} passed, {tests_failed} failed")
    return tests_failed == 0


def main():
    """Main migration entry point."""
    print("=" * 60)
    print("GFS Migration Script")
    print("=" * 60)
    print()
    
    # Step 1: Verify
    if not verify_gse_installation():
        print("\nMigration aborted: GSE verification failed")
        return 1
    
    # Step 2: Create structure
    create_directory_structure()
    
    # Step 3: Learn patterns
    pattern_network = learn_pattern_network()
    
    # Step 4: Build graph
    graph = build_semantic_graph(pattern_network)
    
    # Step 5: Validate
    print()
    if run_validation_tests():
        print("\n" + "=" * 60)
        print("Migration complete!")
        print("=" * 60)
        return 0
    else:
        print("\n" + "=" * 60)
        print("Migration complete with warnings")
        print("=" * 60)
        return 1


if __name__ == "__main__":
    sys.exit(main())
```

---

## PART 8: IMPLEMENTATION PHASES

### Phase 1: Ternary Polarity (Day 1)
**Files to MODIFY**:
- `gse/primitives.py` — Add `Polarity` enum, `PrimitiveActivation`, `canonicalize_decomposition`
- `gse/vectors.py` — Add `polarity_aware_similarity`, `cross_bank_surprise`
- `gse/lexicon_generator.py` — Update `encode_decomposition` for polarity

### Phase 2: Primitive Pattern Network (Days 2-3)
**Files to CREATE**:
- `gse/patterns/__init__.py`
- `gse/patterns/cooccurrence.py`
- `gse/patterns/klines.py`
- `gse/patterns/pattern_network.py`

### Phase 3: Semantic Graph (Day 4)
**Files to CREATE**:
- `gse/graph/__init__.py`
- `gse/graph/semantic_graph.py`
- `gse/graph/builder.py`
- `gse/graph/traversal.py`

### Phase 4: Multi-Scale Architecture (Day 5)
**Files to CREATE**:
- `gse/scales/__init__.py`
- `gse/scales/lexical.py`
- `gse/scales/syntactic.py`
- `gse/scales/discourse.py`
- `gse/scales/textual.py`

### Phase 5: Orchestration (Day 6)
**Files to CREATE**:
- `gse/orchestration/__init__.py`
- `gse/orchestration/collision.py`
- `gse/orchestration/ambiguity_handler.py`
- `gse/orchestration/coordinator.py`

### Phase 6: Migration & Testing (Day 7)
- Create `scripts/migrate_to_gfs.py`
- Run migration
- Run validation tests
- Verify cross-bank primitive connections

---

## PART 9: VERIFICATION TESTS

**File**: `tests/test_gfs_integration.py`

```python
"""
GFS Integration Tests

Verify the complete system works correctly.
"""

import pytest
from pathlib import Path
import sys

GSE_PATH = Path("/Users/rohanvinaik/gse")
sys.path.insert(0, str(GSE_PATH))


class TestTernaryPolarity:
    """Test ternary polarity encoding."""
    
    def test_antonym_canonicalization(self):
        """Antonyms should share primitive with opposite polarity."""
        from gse.primitives import canonicalize_decomposition, Polarity
        
        happy = [("GOOD", "evaluation"), ("FEEL", "experiencer")]
        sad = [("BAD", "evaluation"), ("FEEL", "experiencer")]
        
        happy_canon = canonicalize_decomposition(happy)
        sad_canon = canonicalize_decomposition(sad)
        
        # Both should have GOOD primitive
        happy_prims = {a.primitive for a in happy_canon}
        sad_prims = {a.primitive for a in sad_canon}
        
        assert "GOOD" in happy_prims
        assert "GOOD" in sad_prims  # BAD → GOOD with negative polarity
        
        # But with opposite polarity
        happy_pol = [a.polarity for a in happy_canon if a.primitive == "GOOD"][0]
        sad_pol = [a.polarity for a in sad_canon if a.primitive == "GOOD"][0]
        
        assert happy_pol == Polarity.POSITIVE
        assert sad_pol == Polarity.NEGATIVE
    
    def test_polarity_aware_similarity(self):
        """Test polarity-aware similarity analysis."""
        from gse.vectors import polarity_aware_similarity, SparseVector
        
        # Create test vectors
        v1 = SparseVector(dimension=8192)
        v1.positive_indices = [100, 200, 300]
        v1.negative_indices = []
        
        v2 = SparseVector(dimension=8192)
        v2.positive_indices = [100, 200]  # Overlap with same sign
        v2.negative_indices = [300]  # Overlap with opposite sign
        
        result = polarity_aware_similarity(v1, v2)
        
        assert 'alignment' in result
        assert 'opposition' in result
        assert result['alignment'] > 0  # Some same-sign overlap
        assert result['opposition'] > 0  # Some opposite-sign overlap


class TestPatternNetwork:
    """Test the primitive pattern network."""
    
    def test_cooccurrence_learning(self):
        """Test co-occurrence matrix learning."""
        from gse.patterns.cooccurrence import CooccurrenceMatrix
        from gse.primitives import PRIMITIVES
        
        matrix = CooccurrenceMatrix(PRIMITIVES)
        
        assert matrix.n == len(PRIMITIVES)
        assert matrix.counts.shape == (len(PRIMITIVES), len(PRIMITIVES))
    
    def test_kline_storage(self):
        """Test K-line storage and retrieval."""
        from gse.patterns.klines import KLineStore
        
        store = KLineStore()
        
        # Add pattern
        pattern = {("GOOD", 1), ("FEEL", 1), ("SOMEONE", 1)}
        kline = store.add_or_reinforce(pattern)
        
        assert kline is not None
        assert kline.frequency == 1
        
        # Reinforce
        store.add_or_reinforce(pattern)
        assert store._klines[kline.id].frequency == 2
        
        # Find matching
        query = {("GOOD", 1), ("FEEL", 1)}
        matches = store.find_matching(query, min_overlap=0.3)
        
        assert len(matches) > 0


class TestHierarchicalTraversal:
    """Test the Duan-inspired hierarchical traversal."""
    
    def test_primitive_bottleneck(self):
        """Verify primitives serve as bottleneck layer."""
        from gse.graph.semantic_graph import SemanticGraph, NodeType
        
        graph = SemanticGraph()
        
        # Add primitives
        graph.add_node("prim:GOOD", NodeType.PRIMITIVE, bank=2)
        graph.add_node("prim:FEEL", NodeType.PRIMITIVE, bank=3)
        
        # Add lexemes
        graph.add_node("lex:happy", NodeType.LEXEME)
        graph.add_node("lex:sad", NodeType.LEXEME)
        
        # Index lexeme primitives
        graph.index_lexeme_primitives("lex:happy", {"prim:GOOD", "prim:FEEL"})
        graph.index_lexeme_primitives("lex:sad", {"prim:GOOD", "prim:FEEL"})
        
        # Both lexemes should share primitives
        happy_prims = graph.get_lexeme_primitives("lex:happy")
        sad_prims = graph.get_lexeme_primitives("lex:sad")
        
        shared = happy_prims & sad_prims
        assert len(shared) > 0


class TestNoStringMatching:
    """Verify no string matching for semantic detection."""
    
    def test_discourse_detection_via_vectors(self):
        """Discourse detection should use vectors, not strings."""
        from gse.scales.discourse import DiscourseScale
        from gse.vectors import SparseVector
        
        # Create mock basis with discourse primitives
        class MockBasis:
            primitives = {
                "D_CONTRAST": SparseVector.zeros(8192),
                "D_RESULT": SparseVector.zeros(8192),
            }
        
        scale = DiscourseScale(MockBasis(), None)
        
        # Detection should use cosine similarity
        test_vec = SparseVector.zeros(8192)
        relations = scale.detect_relations(test_vec)
        
        # Should return similarity scores, not string matches
        assert isinstance(relations, dict)
        for key, value in relations.items():
            assert isinstance(value, float)


class TestCollisionHandling:
    """Test mechanism collision handling."""
    
    def test_collision_classification(self):
        """Test collision type classification."""
        from gse.orchestration.collision import (
            CollisionClassifier, CollisionType, MechanismOutput
        )
        from gse.vectors import SparseVector
        
        classifier = CollisionClassifier()
        
        # Create similar outputs (should be UNANIMOUS)
        v1 = SparseVector(dimension=8192)
        v1.positive_indices = [100, 200, 300]
        
        v2 = SparseVector(dimension=8192)
        v2.positive_indices = [100, 200, 300]  # Same
        
        outputs = [
            MechanismOutput("pattern", None, 0.9, v1),
            MechanismOutput("graph", None, 0.85, v2),
        ]
        
        collision_type = classifier.classify(outputs)
        assert collision_type == CollisionType.UNANIMOUS


class TestGracefulDegradation:
    """Test graceful degradation on ambiguity."""
    
    def test_ambiguous_returns_multiple(self):
        """Ambiguous input should return multiple options."""
        from gse.orchestration.ambiguity_handler import AmbiguityHandler
        
        handler = AmbiguityHandler(confidence_threshold=0.6)
        
        report = handler.assess(
            text="I went to the bank.",
            ambiguous_tokens=["bank"],
            candidates=[
                {"sense": "financial"},
                {"sense": "river"}
            ],
            confidence=0.4
        )
        
        assert report.recommended_action == "return_multiple"
        assert len(report.possible_interpretations) >= 2
```

---

## SUMMARY: KEY ARCHITECTURAL POINTS

1. **Pattern network nodes are PRIMITIVES (~62), not words (~16K)**
   - Learns compound activation patterns from decomposition corpus
   - NOT gradient descent — frequency counting and pattern extraction

2. **Density gradient in hierarchy**
   - Banks: isolated (by Hadamard construction)
   - Primitives: emergent cross-bank connections (the bottleneck layer)
   - Words: dense combinations

3. **Hierarchical traversal exploits primitive bottleneck**
   - All paths between lexemes transit through primitives
   - Search happens in ~62 node space, not ~16K
   - Inspired by Duan algorithm's "influential nodes"

4. **Three complementary mechanisms with collision handling**
   - Graph traversal: relational paths
   - Vector similarity: activation overlap
   - Pattern network: compound recognition
   - Collision classifier resolves disagreements

5. **Multi-scale separation**
   - Each scale has own primitives
   - Lexical ≠ Syntactic ≠ Discourse ≠ Textual

6. **No string matching for semantics**
   - All detection via vector similarity
   - Lexicon is source of truth

7. **Graceful degradation**
   - Return "ambiguous" when uncertain
   - Don't guess

8. **Coordinator is valid constraint enforcement**
   - Bounded domain (3 mechanisms, known query types)
   - Not a homunculus claim

---

*End of GFS Implementation Specification v4.0*

## Related Concepts

- [[Geometric Semantic Encoding]] — Base encoding system transformed into GFS
- [[Society of Mind]] — Cognitive architecture inspiration
- [[Orthogonal Ternary Projection]] — Ternary encoding foundations
