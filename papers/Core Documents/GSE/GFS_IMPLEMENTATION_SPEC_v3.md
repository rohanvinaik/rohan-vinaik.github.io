---
tags: [paper, reference]
type: reference
stream: semantic-ai
concepts: [Geometric Semantic Encoding, Society of Mind, Orthogonal Ternary Projection]
---

# Geometric Frame Semantics (GFS) Implementation Specification

**Target Codebase**: `/Users/rohanvinaik/gse`  
**Version**: 3.0 (Winston/Minsky Aligned)  
**Date**: December 2025  
**Purpose**: Complete implementation guide for coding agent to transform GSE into GFS

---

## PART 0: EXECUTIVE SUMMARY FOR IMPLEMENTING AGENT

You are implementing a semantic encoding system based on Winston/Minsky's Society of Mind architecture. The system encodes meaning using ~62 primitive concepts organized into 8 semantic banks, with a small pattern-recognition network that learns compound primitive relationships.

**Critical constraints**:
1. NO string matching for semantic detection — all semantics via vector similarity
2. NO gradient descent training — learning extracts patterns from existing decomposition corpus
3. The pattern network operates on PRIMITIVES (~62 nodes), not words (~16K)
4. Hierarchical density: banks are isolated, primitives have emergent cross-bank connections, words are densely connected

**What exists** (in `/Users/rohanvinaik/gse`):
- Hadamard-OTP vector system (8192 dims, 8 banks)
- Lexicon with ~16K word decompositions (THIS IS YOUR TRAINING DATA)
- spaCy-based parser
- Sentence composition system

**What you're adding**:
- Primitive Pattern Network (learns compound activation patterns)
- K-line attractor system (stores successful interpretation patterns)
- Semantic graph layer (for relational traversal)
- Multi-scale architecture (separate primitive vocabularies per scale)
- Orchestration coordinator (routes between mechanisms)
- Hierarchical Merkle navigator (density-gradient cache structure)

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

**Test to enforce this**:
```python
def test_no_string_matching():
    """Scan codebase for semantic string matching violations."""
    import ast
    import glob
    
    violations = []
    for filepath in glob.glob("gse/**/*.py", recursive=True):
        with open(filepath) as f:
            source = f.read()
        
        # Check for common violations
        patterns = [
            'if "' in source and 'in ' in source,  # if "word" in text
            "if '" in source and "in " in source,
            '.startswith("' in source,
            '.endswith("' in source,
        ]
        
        if any(patterns):
            # Manual review needed - might be false positive
            violations.append(filepath)
    
    # These should be reviewed manually
    return violations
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
4. Extract frequent compound patterns (e.g., "when {GOOD, FEEL, SOMEONE} → often {WANT, BECAUSE}")
5. Store patterns as K-lines for pattern completion

**What the network learns**: "When primitives {A, B, C} activate together, primitives {D, E, F} tend to also be relevant." This is meta-structure emerging from observing thousands of decompositions.

**What the network does NOT learn**: "happy relates to sad" — that's handled by polarity in the decomposition itself.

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

LEVEL 1: PRIMITIVES (62 nodes)  ← PATTERN NETWORK LIVES HERE
════════════════════════════════════════════════════════════════════════════
Compound patterns emerge from decomposition corpus. Cross-bank bridges form.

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

    Similarity computed via vector math on these activation patterns.
```

**The informational zero insight**: A non-zero connection between highly orthogonal banks (e.g., EVALUATORS↔SPATIAL) is SURPRISING and therefore HIGH-INFORMATION. Most words don't mix evaluation with location — but "paradise" does (GOOD + WHERE). The pattern network learns which cross-bank connections are meaningful vs noise.

### Principle 4: Complementary Mechanisms

Three mechanisms solve DIFFERENT problems:

| Mechanism | Purpose | Implementation | When Used |
|-----------|---------|----------------|-----------|
| **Graph traversal** | Relational paths | Dijkstra/Bellman-Ford on primitive graph | "How is X related to Y?" |
| **Vector similarity** | Activation overlap | Cosine on HDC vectors | "How similar are these meanings?" |
| **Pattern network** | Compound recognition | K-line matching on primitive activations | "What primitives are likely given this partial activation?" |

The **orchestration layer** decides which mechanism to invoke based on the query type.

### Principle 5: Multi-Scale Separation

Each scale has its OWN primitive vocabulary. They COMPOSE, not conflate.

| Scale | Scope | Primitives | Count |
|-------|-------|------------|-------|
| **Lexical** | Word meaning | NSM semantic primes | ~62 |
| **Syntactic** | Sentence structure | Grammatical roles | ~20 |
| **Discourse** | Paragraph coherence | Rhetorical moves | ~15 |
| **Textual** | Document frame | Genre/register constraints | ~10 |

**WRONG**: Putting discourse primitives in the same vector space as lexical primitives.
```python
# WRONG
ALL_PRIMITIVES = LEXICAL_PRIMITIVES + DISCOURSE_PRIMITIVES  # Conflation!
```

**CORRECT**: Each scale has separate encoding, composed hierarchically.
```python
# CORRECT
class MultiScaleEncoding:
    lexical: SparseVector      # 8192-dim, lexical primitives
    syntactic: SparseVector    # Separate space, syntactic primitives  
    discourse: SparseVector    # Separate space, discourse primitives
    textual: ConstraintSet     # Not a vector - constraint envelope
```

### Principle 6: Graceful Degradation

The system may return "ambiguous" rather than guessing. This is ACCEPTABLE.

```python
class DisambiguationResult:
    interpretation: Optional[SenseSelection]
    confidence: float
    is_ambiguous: bool
    alternatives: List[SenseSelection]  # If ambiguous, what are the options?

def disambiguate(word: str, context: List[SparseVector]) -> DisambiguationResult:
    candidates = get_sense_candidates(word)
    energies = [compute_energy(c, context) for c in candidates]
    
    best_idx = argmin(energies)
    second_idx = argsecondmin(energies)
    
    energy_gap = energies[second_idx] - energies[best_idx]
    
    if energy_gap < AMBIGUITY_THRESHOLD:
        # Genuinely ambiguous - don't guess
        return DisambiguationResult(
            interpretation=None,
            confidence=0.0,
            is_ambiguous=True,
            alternatives=candidates[:3]
        )
    
    return DisambiguationResult(
        interpretation=candidates[best_idx],
        confidence=1.0 - energies[best_idx],
        is_ambiguous=False,
        alternatives=[]
    )
```

---

## PART 2: TERNARY POLARITY SYSTEM

### 2.1 The Problem with Binary Encoding

Standard approach: "happy" and "sad" are different words → different vectors → cosine ≈ 0 (unrelated).

But they're NOT unrelated — they're OPPOSITES. They share the same semantic dimension (emotional valence) with opposite values.

### 2.2 Ternary Polarity Solution

**File to modify**: `gse/primitives.py`

```python
from enum import IntEnum
from typing import List, Tuple, NamedTuple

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
        else:
            prim, role, pol = item
            polarity = Polarity(pol) if isinstance(pol, int) else pol
        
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

**File to modify**: `gse/lexicon_generator.py` — update `encode_decomposition`

```python
def encode_decomposition(self, decomposition: List) -> SparseVector:
    """
    Convert decomposition to GSE vector with polarity support.
    
    Negative polarity FLIPS the Hadamard pattern:
    - GOOD+1 and GOOD-1 occupy SAME dimensions with OPPOSITE signs
    - This makes happy/sad have cosine ≈ -1.0 (clear antonyms)
    - Rather than cosine ≈ 0.0 (unrelated, which is WRONG)
    """
    from gse.primitives import canonicalize_decomposition, Polarity
    
    # Canonicalize to ensure antonyms share primitives
    decomposition = canonicalize_decomposition(decomposition)
    
    components = []
    raw_primitives = []
    
    for activation in decomposition:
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

**File to modify**: `gse/vectors.py` — add function

```python
def polarity_aware_similarity(v1: SparseVector, v2: SparseVector) -> dict:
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
        "alignment": same_sign / len(union),
        "opposition": opposite_sign / len(union),
        "orthogonality": 1.0 - len(shared) / len(union),
    }
```

### 2.5 Informational Zero: Cross-Bank Surprise

**File to add**: `gse/vectors.py` — add function

```python
def cross_bank_surprise(v: SparseVector, n_banks: int = 8, dims_per_bank: int = 1024) -> dict:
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
    
    # Active banks
    active = [i for i, a in enumerate(bank_activations) if a > 10]
    
    # Surprise: words typically activate 1-2 adjacent banks
    # Activating 3+ banks or distant banks is surprising
    expected_active = 1.5
    surprise = min(1.0, (len(active) - expected_active) / 3.0) if active else 0.0
    
    # Bonus surprise for distant bank pairs
    if len(active) >= 2:
        max_distance = max(abs(active[i] - active[j]) 
                          for i in range(len(active)) 
                          for j in range(i+1, len(active)))
        if max_distance >= 4:  # Banks on opposite ends
            surprise = min(1.0, surprise + 0.3)
    
    return {
        "active_banks": active,
        "bank_entropy": entropy / max_entropy,  # Normalized 0-1
        "surprise_score": max(0.0, surprise),
    }
```

---

## PART 3: PRIMITIVE PATTERN NETWORK

This is the core Winston/Minsky-inspired component. A small network (~62 nodes) that learns compound primitive activation patterns from the decomposition corpus.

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
│   │  Compound Pattern Templates (K-lines)                           │   │
│   │  ═══════════════════════════════════════════════════════════    │   │
│   │  Frequent multi-primitive patterns stored for fast matching     │   │
│   │                                                                 │   │
│   │  K1: {SOMEONE, DO, SOMETHING} → agent-action-patient template   │   │
│   │  K2: {GOOD, FEEL, SOMEONE} → positive-emotion template          │   │
│   │  K3: {KNOW, THINK, TRUE} → epistemic template                   │   │
│   │  ...                                                            │   │
│   └─────────────────────────────────────────────────────────────────┘   │
│                              │                                          │
│                              ▼                                          │
│   OUTPUT: Predicted primitive activations + confidence                  │
│                                                                         │
└─────────────────────────────────────────────────────────────────────────┘
```

### 3.2 Learning the Co-occurrence Matrix

**File to create**: `gse/patterns/__init__.py`

```python
from .cooccurrence import CooccurrenceMatrix
from .klines import KLineStore, KLine
from .pattern_network import PrimitivePatternNetwork

__all__ = ['CooccurrenceMatrix', 'KLineStore', 'KLine', 'PrimitivePatternNetwork']
```

**File to create**: `gse/patterns/cooccurrence.py`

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
    
    def learn_from_lexicon(self, lexicon_path: str):
        """
        Learn co-occurrence from lexicon decompositions.
        
        This is the "training" — but it's just counting, not gradient descent.
        """
        conn = sqlite3.connect(lexicon_path)
        cursor = conn.cursor()
        
        cursor.execute("SELECT decomposition FROM lexicon WHERE decomposition IS NOT NULL")
        
        n_words = 0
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
            
            # Count co-occurrences
            prim_list = list(prims_in_word)
            for i, p1 in enumerate(prim_list):
                idx1 = self.prim_to_idx[p1]
                self.marginals[idx1] += 1
                
                for p2 in prim_list[i+1:]:
                    idx2 = self.prim_to_idx[p2]
                    self.counts[idx1, idx2] += 1
                    self.counts[idx2, idx1] += 1  # Symmetric
            
            n_words += 1
        
        conn.close()
        
        # Compute conditional probabilities: P(j | i) = count(i,j) / count(i)
        for i in range(self.n):
            if self.marginals[i] > 0:
                self.probs[i, :] = self.counts[i, :] / self.marginals[i]
        
        print(f"Learned co-occurrence from {n_words} decompositions")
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
    
    def get_cross_bank_connections(self, bank_assignments: Dict[str, int], threshold: float = 0.1) -> List[Tuple[str, str, float]]:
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
                 primitives=self.primitives)
    
    @classmethod
    def load(cls, path: str) -> 'CooccurrenceMatrix':
        """Load matrix from file."""
        data = np.load(path, allow_pickle=True)
        matrix = cls(list(data['primitives']))
        matrix.counts = data['counts']
        matrix.marginals = data['marginals']
        matrix.probs = data['probs']
        return matrix
```

### 3.3 K-Line Pattern Storage

**File to create**: `gse/patterns/klines.py`

```python
"""
K-Line Storage System (Minsky-inspired)

K-lines are stored activation patterns that record successful interpretations.
They enable pattern completion: given partial input, find matching K-line
and use its stored pattern to complete the interpretation.

Key insight: K-lines store PRIMITIVE activation patterns, not word patterns.
A K-line might encode: {SOMEONE, DO, SOMETHING, WANT} — the "intentional action" pattern.
This pattern applies across many different words.
"""

from dataclasses import dataclass, field
from typing import Dict, List, Optional, Set, Tuple, FrozenSet
import numpy as np
import sqlite3
import json
import time
from collections import defaultdict


@dataclass
class KLine:
    """
    A K-line records a successful primitive activation pattern.
    
    Attributes:
        id: Unique identifier
        pattern: Frozenset of (primitive, polarity) tuples
        frequency: How often this pattern appears in corpus
        strength: Reinforcement strength (increases on successful use)
        context_signature: What contexts this pattern appears in
    """
    id: str
    pattern: FrozenSet[Tuple[str, int]]  # {(primitive, polarity), ...}
    frequency: int = 1
    strength: float = 1.0
    context_signature: Optional[str] = None
    created_at: float = field(default_factory=time.time)
    last_used: float = field(default_factory=time.time)
    use_count: int = 0
    
    def matches(self, query_pattern: Set[Tuple[str, int]], min_overlap: float = 0.5) -> float:
        """
        How well does this K-line match the query pattern?
        
        Returns overlap score in [0, 1].
        """
        if not self.pattern or not query_pattern:
            return 0.0
        
        # Jaccard-like overlap
        intersection = len(self.pattern & query_pattern)
        union = len(self.pattern | query_pattern)
        
        return intersection / union if union > 0 else 0.0
    
    def get_missing(self, query_pattern: Set[Tuple[str, int]]) -> Set[Tuple[str, int]]:
        """
        What primitives does this K-line have that the query is missing?
        
        Used for pattern completion.
        """
        return self.pattern - query_pattern
    
    def reinforce(self, success: bool, amount: float = 0.1):
        """Reinforce or weaken based on usage outcome."""
        if success:
            self.strength = min(10.0, self.strength + amount)
            self.use_count += 1
        else:
            self.strength = max(0.01, self.strength - amount * 2)
        self.last_used = time.time()


class KLineStore:
    """
    Storage and retrieval system for K-lines.
    
    K-lines are indexed by their primitive signatures for fast lookup.
    Uses locality-sensitive hashing: K-lines with similar primitive sets
    are stored in nearby buckets.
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
    
    def add_or_reinforce(self, pattern: Set[Tuple[str, int]], context: Optional[str] = None) -> KLine:
        """
        Add a new K-line or reinforce existing one with same pattern.
        """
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
        kline_id = f"kl_{len(self._klines)}_{int(time.time())}"
        kline = KLine(
            id=kline_id,
            pattern=frozen_pattern,
            context_signature=context
        )
        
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
        
        Uses K-line matching to find stored patterns that contain
        the partial pattern, then returns primitives from those
        patterns that aren't in the partial.
        """
        matches = self.find_matching(partial_pattern, top_k=10, min_overlap=0.3)
        
        if not matches:
            return []
        
        # Aggregate missing primitives across matching K-lines
        missing_scores: Dict[Tuple[str, int], float] = defaultdict(float)
        
        for kline, score in matches:
            for prim_pol in kline.get_missing(partial_pattern):
                missing_scores[prim_pol] += score * kline.strength
        
        # Normalize and filter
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
    
    def learn_from_lexicon(self, lexicon_path: str, primitives: List[str]):
        """
        Extract K-line patterns from lexicon decompositions.
        
        This is the learning phase — NOT gradient descent.
        Just extracting frequent primitive co-occurrence patterns.
        """
        from gse.primitives import canonicalize_decomposition, Polarity
        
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
                    'context_signature': kl.context_signature,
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
                context_signature=item.get('context_signature')
            )
            store._klines[kline.id] = kline
            store._pattern_hash_index[store._pattern_hash(pattern)] = kline.id
            for prim, _ in pattern:
                store._primitive_index[prim].add(kline.id)
        
        return store
```

### 3.4 Integrated Pattern Network

**File to create**: `gse/patterns/pattern_network.py`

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

from gse.patterns.cooccurrence import CooccurrenceMatrix
from gse.patterns.klines import KLineStore, KLine
from gse.primitives import PRIMITIVES, PRIMITIVE_BANKS


class PrimitivePatternNetwork:
    """
    The ~62 node pattern network that learns compound primitive relationships.
    
    This is the Winston/Minsky-inspired component:
    - Nodes are primitives (NOT words)
    - Connections are learned from decomposition corpus (NOT manually specified)
    - Patterns emerge from observation (NOT gradient descent)
    """
    
    def __init__(self, primitives: List[str] = None):
        self.primitives = primitives or PRIMITIVES
        self.cooccurrence: Optional[CooccurrenceMatrix] = None
        self.klines: Optional[KLineStore] = None
        self.bank_assignments = PRIMITIVE_BANKS
    
    def learn(self, lexicon_path: str):
        """
        Learn patterns from lexicon decompositions.
        
        This is the "training" — but it's observation/counting, not gradient descent.
        """
        print("Learning co-occurrence matrix...")
        self.cooccurrence = CooccurrenceMatrix(self.primitives)
        self.cooccurrence.learn_from_lexicon(lexicon_path)
        
        print("Extracting K-line patterns...")
        self.klines = KLineStore(min_pattern_size=2, max_patterns=5000)
        self.klines.learn_from_lexicon(lexicon_path, self.primitives)
        
        print(f"Pattern network ready: {len(self.primitives)} primitives, "
              f"{len(self.klines._klines)} K-lines")
        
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
        Low score = unusual combination (may be invalid, or informationally dense)
        """
        if len(pattern) < 2:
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
    
    def find_matching_klines(
        self, 
        active: Set[Tuple[str, int]], 
        top_k: int = 5
    ) -> List[Tuple[KLine, float]]:
        """Find K-lines that match the active primitive pattern."""
        if not self.klines:
            return []
        return self.klines.find_matching(active, top_k=top_k)
    
    def save(self, directory: str):
        """Save pattern network to directory."""
        import os
        os.makedirs(directory, exist_ok=True)
        
        if self.cooccurrence:
            self.cooccurrence.save(os.path.join(directory, "cooccurrence.npz"))
        if self.klines:
            self.klines.save(os.path.join(directory, "klines.json"))
    
    @classmethod
    def load(cls, directory: str, primitives: List[str] = None) -> 'PrimitivePatternNetwork':
        """Load pattern network from directory."""
        import os
        
        network = cls(primitives)
        
        cooc_path = os.path.join(directory, "cooccurrence.npz")
        if os.path.exists(cooc_path):
            network.cooccurrence = CooccurrenceMatrix.load(cooc_path)
        
        kline_path = os.path.join(directory, "klines.json")
        if os.path.exists(kline_path):
            network.klines = KLineStore.load(kline_path)
        
        return network
```

---

## PART 4: SEMANTIC GRAPH LAYER

The graph provides RELATIONAL structure — paths between concepts, not just similarity scores.

### 4.1 Graph Structure

**File to create**: `gse/graph/__init__.py`

```python
from .semantic_graph import SemanticGraph, NodeType, EdgeType
from .builder import GraphBuilder
from .traversal import GraphTraversal

__all__ = ['SemanticGraph', 'NodeType', 'EdgeType', 'GraphBuilder', 'GraphTraversal']
```

**File to create**: `gse/graph/semantic_graph.py`

```python
"""
Semantic Graph Structure

Three-layer hierarchy matching the density gradient:
1. BANK nodes (8) — abstract categories, highly isolated
2. PRIMITIVE nodes (62) — semantic primes, cross-bank connections emerge
3. LEXEME nodes (~16K) — words, densely interconnected

Edges encode structural relationships, NOT learned weights.
The graph is BUILT from lexicon structure, not trained.
"""

from dataclasses import dataclass, field
from typing import Dict, List, Set, Tuple, Optional
from enum import Enum
import numpy as np


class NodeType(Enum):
    BANK = "bank"
    PRIMITIVE = "primitive"
    LEXEME = "lexeme"


class EdgeType(Enum):
    # Structural edges (from lexicon)
    BELONGS_TO = "belongs_to"       # primitive → bank
    DECOMPOSES_TO = "decomposes_to" # lexeme → primitive
    
    # Relational edges (from polarity/co-occurrence)
    SYNONYM = "synonym"             # lexeme ↔ lexeme (high positive similarity)
    ANTONYM = "antonym"             # lexeme ↔ lexeme (high negative similarity)
    CO_OCCURS = "co_occurs"         # primitive ↔ primitive (learned from corpus)


@dataclass
class Edge:
    target: str
    edge_type: EdgeType
    weight: float = 1.0
    polarity: int = 1  # +1 aligned, -1 opposed


@dataclass
class Node:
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
    
    def get_path(self, source: str, target: str, 
                 max_depth: int = 5) -> Optional[List[str]]:
        """BFS to find shortest path."""
        if source not in self.nodes or target not in self.nodes:
            return None
        
        visited = {source}
        queue = [(source, [source])]
        
        while queue:
            current, path = queue.pop(0)
            
            if current == target:
                return path
            
            if len(path) >= max_depth:
                continue
            
            for neighbor, _ in self.get_neighbors(current):
                if neighbor not in visited:
                    visited.add(neighbor)
                    queue.append((neighbor, path + [neighbor]))
        
        return None
```

### 4.2 Graph Builder

**File to create**: `gse/graph/builder.py`

```python
"""
Graph Builder

Constructs the semantic graph from:
1. Lexicon decompositions (structural edges)
2. Pattern network co-occurrence (primitive connections)
3. Vector similarity (synonym/antonym edges)
"""

import sqlite3
import json
from typing import List, Dict, Optional

from gse.graph.semantic_graph import SemanticGraph, NodeType, EdgeType
from gse.primitives import PRIMITIVES, PRIMITIVE_BANKS, SemanticBank
from gse.patterns.pattern_network import PrimitivePatternNetwork
from gse.vectors import SparseVector


class GraphBuilder:
    """
    Builds the semantic graph from existing data sources.
    
    NOT training — just structural construction.
    """
    
    def __init__(self, lexicon_path: str, pattern_network: Optional[PrimitivePatternNetwork] = None):
        self.lexicon_path = lexicon_path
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
        for bank in SemanticBank:
            graph.add_node(
                f"bank:{bank.name}",
                NodeType.BANK,
                bank=bank.value,
                metadata={"name": bank.name}
            )
    
    def _add_primitive_nodes(self, graph: SemanticGraph):
        """Add primitive nodes and link to banks."""
        for prim in PRIMITIVES:
            bank = PRIMITIVE_BANKS.get(prim)
            bank_val = bank.value if bank else None
            
            graph.add_node(
                f"prim:{prim}",
                NodeType.PRIMITIVE,
                bank=bank_val,
                metadata={"name": prim}
            )
            
            # Link to bank
            if bank:
                graph.add_edge(
                    f"prim:{prim}",
                    f"bank:{bank.name}",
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
            
            node_id = f"lex:{lemma}:{pos}"
            
            # Determine dominant bank from decomposition
            bank_counts = {}
            for item in decomp:
                if isinstance(item, (list, tuple)) and len(item) >= 2:
                    prim = item[0]
                    bank = PRIMITIVE_BANKS.get(prim)
                    if bank:
                        bank_counts[bank.value] = bank_counts.get(bank.value, 0) + 1
            
            dominant_bank = max(bank_counts, key=bank_counts.get) if bank_counts else None
            
            graph.add_node(
                node_id,
                NodeType.LEXEME,
                bank=dominant_bank,
                metadata={"lemma": lemma, "pos": pos}
            )
            
            # Link to primitives
            for item in decomp:
                if isinstance(item, (list, tuple)) and len(item) >= 2:
                    prim = item[0]
                    prim_node = f"prim:{prim}"
                    if prim_node in graph.nodes:
                        graph.add_edge(node_id, prim_node, EdgeType.DECOMPOSES_TO)
            
            n_lexemes += 1
        
        conn.close()
        print(f"Added {n_lexemes} lexeme nodes")
```

### 4.3 Graph Traversal

**File to create**: `gse/graph/traversal.py`

```python
"""
Graph Traversal Algorithms

Provides path-finding and distance computation:
- Dijkstra for shortest path
- Bellman-Ford for paths with polarity (antonym chains)
- Semantic distance between words
"""

from typing import Dict, List, Optional, Tuple
import heapq
from collections import defaultdict

from gse.graph.semantic_graph import SemanticGraph, EdgeType, NodeType


class GraphTraversal:
    """
    Path-finding and distance algorithms on the semantic graph.
    """
    
    def __init__(self, graph: SemanticGraph):
        self.graph = graph
        self._distance_cache: Dict[Tuple[str, str], Tuple[float, int]] = {}
    
    def dijkstra(
        self, 
        source: str, 
        target: Optional[str] = None,
        max_distance: float = 10.0,
        allowed_edge_types: Optional[List[EdgeType]] = None
    ) -> Dict[str, Tuple[float, List[str]]]:
        """
        Dijkstra's algorithm for shortest paths.
        
        Returns: {node_id: (distance, path)}
        """
        if source not in self.graph.nodes:
            return {}
        
        distances = {source: 0.0}
        paths = {source: [source]}
        visited = set()
        pq = [(0.0, source)]
        
        while pq:
            dist, node = heapq.heappop(pq)
            
            if node in visited:
                continue
            visited.add(node)
            
            if target and node == target:
                return {target: (dist, paths[target])}
            
            if dist > max_distance:
                continue
            
            for neighbor, edge in self.graph.get_neighbors(node, allowed_edge_types):
                if neighbor in visited:
                    continue
                
                # Convert weight to distance (higher weight = shorter distance)
                edge_dist = 1.0 / (edge.weight + 0.1)
                new_dist = dist + edge_dist
                
                if new_dist < distances.get(neighbor, float('inf')):
                    distances[neighbor] = new_dist
                    paths[neighbor] = paths[node] + [neighbor]
                    heapq.heappush(pq, (new_dist, neighbor))
        
        return {n: (d, paths[n]) for n, d in distances.items()}
    
    def semantic_distance(self, word_a: str, pos_a: str, 
                         word_b: str, pos_b: str) -> Tuple[float, int, List[str]]:
        """
        Compute semantic distance between two words.
        
        Returns: (distance, polarity, path)
        - distance: Graph distance (lower = more related)
        - polarity: +1 if synonymous path, -1 if antonymous path
        - path: Node sequence
        """
        node_a = f"lex:{word_a}:{pos_a}"
        node_b = f"lex:{word_b}:{pos_b}"
        
        # Check cache
        cache_key = (node_a, node_b)
        if cache_key in self._distance_cache:
            cached = self._distance_cache[cache_key]
            return cached[0], cached[1], []
        
        # Find path
        result = self.dijkstra(node_a, target=node_b, max_distance=10.0)
        
        if node_b not in result:
            return float('inf'), 0, []
        
        distance, path = result[node_b]
        
        # Compute polarity along path
        polarity = 1
        for i in range(len(path) - 1):
            node = self.graph.nodes.get(path[i])
            if node:
                for edge in node.edges:
                    if edge.target == path[i + 1]:
                        polarity *= edge.polarity
                        break
        
        self._distance_cache[cache_key] = (distance, polarity)
        return distance, polarity, path
    
    def find_related(
        self, 
        word: str, 
        pos: str, 
        relation_type: str = "synonym",
        max_results: int = 10,
        max_distance: float = 3.0
    ) -> List[Tuple[str, str, float]]:
        """
        Find words related to the given word.
        
        relation_type: "synonym" (polarity +1) or "antonym" (polarity -1)
        
        Returns: [(lemma, pos, distance), ...]
        """
        node = f"lex:{word}:{pos}"
        target_polarity = 1 if relation_type == "synonym" else -1
        
        results = self.dijkstra(node, max_distance=max_distance)
        
        related = []
        for node_id, (dist, path) in results.items():
            if not node_id.startswith("lex:") or node_id == node:
                continue
            
            # Compute polarity
            polarity = 1
            for i in range(len(path) - 1):
                n = self.graph.nodes.get(path[i])
                if n:
                    for edge in n.edges:
                        if edge.target == path[i + 1]:
                            polarity *= edge.polarity
                            break
            
            if polarity == target_polarity:
                parts = node_id.split(":")
                if len(parts) >= 3:
                    lemma, word_pos = parts[1], parts[2]
                    related.append((lemma, word_pos, dist))
        
        related.sort(key=lambda x: x[2])
        return related[:max_results]
```

---

## PART 5: MULTI-SCALE ARCHITECTURE

Each scale has its own primitive vocabulary. They compose hierarchically.

### 5.1 Scale Definitions

**File to create**: `gse/scales/__init__.py`

```python
from .lexical import LexicalScale, LEXICAL_PRIMITIVES
from .syntactic import SyntacticScale, SYNTACTIC_PRIMITIVES
from .discourse import DiscourseScale, DISCOURSE_PRIMITIVES
from .textual import TextualScale

__all__ = [
    'LexicalScale', 'LEXICAL_PRIMITIVES',
    'SyntacticScale', 'SYNTACTIC_PRIMITIVES', 
    'DiscourseScale', 'DISCOURSE_PRIMITIVES',
    'TextualScale'
]
```

**File to create**: `gse/scales/lexical.py`

```python
"""
Lexical Scale: Word-Level Semantic Encoding

Uses the existing GSE system with ~62 NSM primitives.
This is the base scale — what we already have.
"""

from typing import Optional
from gse.primitives import PRIMITIVES, ROLES
from gse.vectors import SparseVector, PrimitiveBasis, D

LEXICAL_PRIMITIVES = PRIMITIVES
LEXICAL_ROLES = ROLES


class LexicalScale:
    """
    Word-level semantic encoding using NSM primitives.
    
    Wraps the existing GSE lexicon and composition system.
    """
    
    def __init__(self, lexicon, basis: PrimitiveBasis, composer):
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
```

**File to create**: `gse/scales/syntactic.py`

```python
"""
Syntactic Scale: Sentence-Level Grammatical Structure

Primitives are grammatical roles, NOT semantic concepts.
Encodes HOW something is said, not WHAT is said.

SEPARATE from lexical primitives — different vector space.
"""

from dataclasses import dataclass
from typing import Dict, List, Optional
from enum import IntEnum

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
    # Voice
    "SYN_VOICE_ACT", "SYN_VOICE_PASS",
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
    Encodes grammatical structure, not meaning.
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
        
        for token in parsed.tokens:
            dep = token.dep.lower() if hasattr(token.dep, 'lower') else str(token.dep).lower()
            
            if dep in ['nsubj', 'nsubjpass']:
                structure['subject'].append(token.idx)
            elif dep == 'root':
                structure['predicate'].append(token.idx)
            elif dep in ['dobj', 'obj', 'iobj']:
                structure['object'].append(token.idx)
            elif dep in ['amod', 'advmod', 'prep']:
                structure['modifiers'].append(token.idx)
        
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

**File to create**: `gse/scales/discourse.py`

```python
"""
Discourse Scale: Paragraph-Level Coherence

Primitives are rhetorical moves, NOT semantic or grammatical.
Encodes how sentences RELATE to each other.

CRITICAL: Detection via VECTOR SIMILARITY.
Discourse markers in lexicon have decompositions with discourse primitives.
Detection = cosine similarity to marker vectors.
"""

from dataclasses import dataclass
from typing import Dict, List, Optional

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
    "D_TURNING_POINT",  # Marks narrative shift
    
    # Information status
    "D_TOPIC_MAINTAIN", # Same topic
    "D_TOPIC_SHIFT",    # New topic
    "D_TOPIC_RETURN",   # Returns to previous topic
]

# Discourse markers with their primitive decompositions
# These should be in the lexicon with these decompositions
DISCOURSE_MARKERS = {
    "however": [("D_CONTRAST", "discourse", 1)],
    "but": [("D_CONTRAST", "discourse", 1)],
    "therefore": [("D_RESULT", "discourse", 1)],
    "consequently": [("D_RESULT", "discourse", 1)],
    "moreover": [("D_CONTINUATION", "discourse", 1)],
    "furthermore": [("D_CONTINUATION", "discourse", 1)],
    "finally": [("D_RESOLUTION", "discourse", 1)],
    "meanwhile": [("D_CONTINUATION", "discourse", 1)],
    "nevertheless": [("D_CONTRAST", "discourse", 1)],
}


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
    1. Discourse markers have lexicon entries with D_* primitives
    2. Sentence vectors inherit D_* activations via composition
    3. Detection = cosine to D_* primitive vectors
    
    NO STRING MATCHING.
    """
    
    def __init__(self, basis, lexicon):
        self.basis = basis
        self.lexicon = lexicon
        
        # Build discourse primitive vectors
        self.discourse_vectors = {}
        for prim in DISCOURSE_PRIMITIVES:
            if prim in basis.primitives:
                self.discourse_vectors[prim] = basis.primitives[prim]
    
    def detect_relations(self, sentence_vec: SparseVector) -> Dict[str, float]:
        """
        Detect discourse signals in a sentence vector.
        
        Returns similarity to each discourse primitive.
        """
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

**File to create**: `gse/scales/textual.py`

```python
"""
Textual Scale: Document-Level Constraint Envelope

NOT a vector encoding — a constraint SET.
Shapes how other scales operate by providing priors.

Constraints include:
- Genre (academic, casual, narrative, technical)
- Register (formal, informal)
- Domain (medical, legal, general)
"""

from dataclasses import dataclass, field
from typing import Dict, List, Optional
from enum import Enum


class Genre(Enum):
    ACADEMIC = "academic"
    CASUAL = "casual"
    NARRATIVE = "narrative"
    TECHNICAL = "technical"
    LEGAL = "legal"
    MEDICAL = "medical"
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
    domain: Optional[str] = None
    confidence: float = 0.5
    
    # Priors on disambiguation
    sense_priors: Dict[str, float] = field(default_factory=dict)
    
    # Expected discourse patterns
    discourse_priors: Dict[str, float] = field(default_factory=dict)


class TextualScale:
    """
    Document-level constraint detection.
    
    Provides priors that influence disambiguation at other scales.
    """
    
    def detect_constraints(self, text: str) -> TextualConstraints:
        """Detect document-level constraints."""
        sentences = text.split('.')
        
        # Average sentence length → formality
        avg_len = sum(len(s.split()) for s in sentences) / max(len(sentences), 1)
        
        if avg_len > 20:
            register = Register.FORMAL
        elif avg_len < 10:
            register = Register.INFORMAL
        else:
            register = Register.NEUTRAL
        
        return TextualConstraints(
            genre=Genre.GENERAL,
            register=register,
            confidence=0.6
        )
```

---

## PART 6: ORCHESTRATION LAYER

The orchestration layer coordinates all components, deciding which mechanism to invoke.

**File to create**: `gse/orchestration/__init__.py`

```python
from .coordinator import Coordinator
from .ambiguity_handler import AmbiguityHandler

__all__ = ['Coordinator', 'AmbiguityHandler']
```

**File to create**: `gse/orchestration/coordinator.py`

```python
"""
Main Orchestration Coordinator

Routes between mechanisms based on query type:
- Graph traversal for relational queries
- Vector similarity for coherence/similarity queries
- Pattern network for disambiguation/completion
- Multi-scale encoding for full analysis

Does NOT make semantic decisions — coordinates components that do.
"""

from dataclasses import dataclass
from typing import Dict, List, Optional, Tuple, Set
import hashlib

from gse.vectors import SparseVector
from gse.patterns.pattern_network import PrimitivePatternNetwork
from gse.graph.semantic_graph import SemanticGraph
from gse.graph.traversal import GraphTraversal
from gse.scales.lexical import LexicalScale
from gse.scales.syntactic import SyntacticScale
from gse.scales.discourse import DiscourseScale
from gse.scales.textual import TextualScale, TextualConstraints


@dataclass
class ProcessingResult:
    """Complete result from the orchestration pipeline."""
    text: str
    
    # Multi-scale encodings
    lexical_vector: SparseVector
    syntactic_pattern: dict
    discourse_relations: List[dict]
    textual_constraints: dict
    
    # Confidence and ambiguity
    confidence: float
    is_ambiguous: bool
    ambiguous_tokens: List[str]
    
    # Primitive pattern analysis
    active_primitives: Set[Tuple[str, int]]
    predicted_primitives: List[Tuple[str, int, float]]
    
    # Metadata
    context_hash: str
    sense_selections: Dict[str, str]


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
        syntactic_scale: SyntacticScale,
        discourse_scale: DiscourseScale,
        textual_scale: TextualScale,
        pattern_network: PrimitivePatternNetwork,
        graph: SemanticGraph,
        parser
    ):
        self.lexical = lexical_scale
        self.syntactic = syntactic_scale
        self.discourse = discourse_scale
        self.textual = textual_scale
        self.patterns = pattern_network
        self.graph = graph
        self.traversal = GraphTraversal(graph)
        self.parser = parser
    
    def process(
        self, 
        text: str,
        context: Optional[List[SparseVector]] = None
    ) -> ProcessingResult:
        """
        Process text through the full pipeline.
        
        1. Textual constraints (document-level frame)
        2. Syntactic analysis (structure)
        3. Lexical encoding (meaning)
        4. Pattern network (primitive prediction)
        5. Discourse detection (if multi-sentence)
        """
        context_hash = hashlib.md5(text.encode()).hexdigest()[:16]
        
        # Step 1: Textual constraints
        constraints = self.textual.detect_constraints(text)
        
        # Step 2: Syntactic analysis
        syntactic = self.syntactic.analyze(text)
        
        # Step 3: Lexical encoding
        parsed = self.parser.parse_single(text)
        composition = self.lexical.composer.compose(parsed)
        lexical_vec = composition.sentence_vector
        
        # Step 4: Extract active primitives and predict
        active_prims = self._extract_active_primitives(composition)
        predictions = self.patterns.predict_primitives(active_prims, top_k=5)
        
        # Step 5: Discourse analysis
        if context:
            discourse_relations = self.discourse.analyze_paragraph(
                context + [lexical_vec]
            )
        else:
            discourse_relations = []
        
        # Determine confidence and ambiguity
        ambiguous_tokens = self._find_ambiguous_tokens(parsed, composition)
        is_ambiguous = len(ambiguous_tokens) > 0
        confidence = composition.confidence * (0.7 if is_ambiguous else 1.0)
        
        return ProcessingResult(
            text=text,
            lexical_vector=lexical_vec,
            syntactic_pattern=syntactic.__dict__,
            discourse_relations=[r.__dict__ for r in discourse_relations],
            textual_constraints=constraints.__dict__,
            confidence=confidence,
            is_ambiguous=is_ambiguous,
            ambiguous_tokens=ambiguous_tokens,
            active_primitives=active_prims,
            predicted_primitives=[(p, pol, c) for p, pol, c, _ in predictions],
            context_hash=context_hash,
            sense_selections={
                str(k): v.sense_id 
                for k, v in composition.sense_selections.items()
            }
        )
    
    def _extract_active_primitives(self, composition) -> Set[Tuple[str, int]]:
        """Extract active primitives from composition."""
        active = set()
        
        for sense_info in composition.sense_selections.values():
            if sense_info.decomposition:
                for item in sense_info.decomposition:
                    if len(item) >= 2:
                        prim, role = item[0], item[1]
                        polarity = item[2] if len(item) > 2 else 1
                        active.add((prim, polarity))
        
        return active
    
    def _find_ambiguous_tokens(self, parsed, composition) -> List[str]:
        """Find tokens that couldn't be confidently disambiguated."""
        ambiguous = []
        
        for token in parsed.tokens:
            senses = self.lexical.lexicon.get_all_senses(token.lemma.lower())
            if len(senses) > 1:
                # Check if disambiguation was confident
                if composition.confidence < 0.6:
                    ambiguous.append(token.lemma)
        
        return ambiguous
    
    def query_relationship(self, word_a: str, pos_a: str, 
                          word_b: str, pos_b: str) -> Dict:
        """
        Query relationship between two words.
        
        Uses GRAPH TRAVERSAL (not vector similarity).
        """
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
    
    def find_related_words(
        self, 
        word: str, 
        pos: str, 
        relation: str = "synonym",
        max_results: int = 10
    ) -> List[Tuple[str, str, float]]:
        """
        Find words related to the given word.
        
        Uses GRAPH TRAVERSAL.
        """
        return self.traversal.find_related(word, pos, relation, max_results)
    
    def compute_similarity(self, text_a: str, text_b: str) -> float:
        """
        Compute semantic similarity between texts.
        
        Uses VECTOR SIMILARITY (not graph traversal).
        """
        result_a = self.process(text_a)
        result_b = self.process(text_b)
        
        return result_a.lexical_vector.cosine(result_b.lexical_vector)
```

**File to create**: `gse/orchestration/ambiguity_handler.py`

```python
"""
Ambiguity Handler

Handles cases where disambiguation fails or confidence is too low.

Philosophy: "I don't know" is better than guessing wrong.
The system can be "autistic" about ambiguity — that's acceptable.
"""

from dataclasses import dataclass
from typing import List, Dict, Optional


@dataclass
class AmbiguityReport:
    """Report of unresolved ambiguity."""
    text: str
    ambiguous_tokens: List[str]
    possible_interpretations: List[Dict]
    recommended_action: str  # "accept", "return_multiple", "use_fallback"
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
        """
        Assess ambiguity and recommend action.
        """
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
            recommended_action="use_fallback",
            confidence=confidence
        )
```

---

## PART 7: HIERARCHICAL MERKLE NAVIGATOR

The Merkle structure provides navigational hierarchy with density gradient.

**File to create**: `gse/cache/__init__.py`

```python
from .merkle_navigator import MerkleNavigator, MerkleNode

__all__ = ['MerkleNavigator', 'MerkleNode']
```

**File to create**: `gse/cache/merkle_navigator.py`

```python
"""
Hierarchical Merkle Navigator

NOT just a cache — a navigational structure reflecting semantic hierarchy.

The key insight: Density increases as you descend.
- Document level: Sparse connections (genre, domain)
- Paragraph level: Moderate connections (discourse relations)
- Sentence level: Denser connections (syntactic patterns)
- Word level: Dense connections (primitive combinations)

Cached traversals enable rapid descent to relevant subgraphs.
"""

from dataclasses import dataclass, field
from typing import Dict, List, Optional, Tuple, Set
from collections import OrderedDict
import hashlib
import time

from gse.vectors import SparseVector


@dataclass
class MerkleNode:
    """A node in the Merkle tree."""
    hash: str
    level: str  # "document", "paragraph", "sentence", "word"
    content_hash: str
    children: List[str] = field(default_factory=list)
    vector: Optional[SparseVector] = None
    metadata: Dict = field(default_factory=dict)
    
    # Density metric: how many connections at this level?
    connection_density: float = 0.0


@dataclass
class CachedPath:
    """A cached traversal path through semantic space."""
    source: str
    target: str
    path: List[str]
    distance: float
    polarity: int
    timestamp: float = field(default_factory=time.time)


class MerkleNavigator:
    """
    Hierarchical Merkle structure for semantic navigation.
    
    Key properties:
    1. Density gradient: increasing interconnection as you descend
    2. Cached paths: rapid lookup for repeated traversals
    3. Verification: Merkle hashes ensure consistency
    4. Hierarchical descent: find relevant subgraphs quickly
    """
    
    def __init__(self, max_nodes: int = 10000, max_paths: int = 5000):
        self.max_nodes = max_nodes
        self.max_paths = max_paths
        
        self.nodes: OrderedDict[str, MerkleNode] = OrderedDict()
        self.paths: OrderedDict[str, CachedPath] = OrderedDict()
        
        # Index: content_hash → node_hash
        self._content_index: Dict[str, str] = {}
        
        # Index: level → node_hashes
        self._level_index: Dict[str, Set[str]] = {
            "document": set(),
            "paragraph": set(),
            "sentence": set(),
            "word": set()
        }
        
        # Density statistics per level
        self._level_density: Dict[str, float] = {
            "document": 0.1,
            "paragraph": 0.3,
            "sentence": 0.5,
            "word": 0.8
        }
    
    def add_node(
        self,
        content: str,
        level: str,
        vector: Optional[SparseVector] = None,
        children: List[str] = None,
        metadata: Dict = None
    ) -> str:
        """Add a node to the Merkle tree."""
        content_hash = hashlib.sha256(content.encode()).hexdigest()[:16]
        
        if content_hash in self._content_index:
            return self._content_index[content_hash]
        
        child_hashes = "".join(sorted(children or []))
        node_hash = hashlib.sha256(
            f"{content_hash}:{child_hashes}".encode()
        ).hexdigest()[:16]
        
        node = MerkleNode(
            hash=node_hash,
            level=level,
            content_hash=content_hash,
            children=children or [],
            vector=vector,
            metadata=metadata or {},
            connection_density=self._level_density.get(level, 0.5)
        )
        
        # Evict if needed
        while len(self.nodes) >= self.max_nodes:
            oldest = next(iter(self.nodes))
            self._remove_node(oldest)
        
        self.nodes[node_hash] = node
        self._content_index[content_hash] = node_hash
        self._level_index[level].add(node_hash)
        
        return node_hash
    
    def _remove_node(self, node_hash: str):
        """Remove a node."""
        if node_hash in self.nodes:
            node = self.nodes[node_hash]
            self._level_index[node.level].discard(node_hash)
            if node.content_hash in self._content_index:
                del self._content_index[node.content_hash]
            del self.nodes[node_hash]
    
    def get_node(self, node_hash: str) -> Optional[MerkleNode]:
        """Get a node by hash."""
        if node_hash in self.nodes:
            self.nodes.move_to_end(node_hash)
            return self.nodes[node_hash]
        return None
    
    def cache_path(self, source: str, target: str, path: List[str],
                   distance: float, polarity: int):
        """Cache a computed traversal path."""
        path_key = f"{source}:{target}"
        
        while len(self.paths) >= self.max_paths:
            oldest = next(iter(self.paths))
            del self.paths[oldest]
        
        self.paths[path_key] = CachedPath(
            source=source,
            target=target,
            path=path,
            distance=distance,
            polarity=polarity
        )
    
    def get_cached_path(self, source: str, target: str) -> Optional[CachedPath]:
        """Get a cached path if available."""
        path_key = f"{source}:{target}"
        if path_key in self.paths:
            self.paths.move_to_end(path_key)
            return self.paths[path_key]
        return None
    
    def descend_to_level(self, root_hash: str, target_level: str) -> List[MerkleNode]:
        """Descend from root to all nodes at target level."""
        result = []
        
        def traverse(node_hash: str):
            node = self.get_node(node_hash)
            if not node:
                return
            
            if node.level == target_level:
                result.append(node)
            else:
                for child_hash in node.children:
                    traverse(child_hash)
        
        traverse(root_hash)
        return result
    
    def find_relevant_nodes(
        self,
        query_vector: SparseVector,
        level: str,
        top_k: int = 5,
        min_similarity: float = 0.3
    ) -> List[Tuple[MerkleNode, float]]:
        """Find nodes at a level most similar to query."""
        candidates = []
        
        for node_hash in self._level_index.get(level, set()):
            node = self.get_node(node_hash)
            if node and node.vector:
                similarity = query_vector.cosine(node.vector)
                if similarity >= min_similarity:
                    candidates.append((node, similarity))
        
        candidates.sort(key=lambda x: -x[1])
        return candidates[:top_k]
    
    def get_density_at_level(self, level: str) -> float:
        """Get the connection density at a level."""
        return self._level_density.get(level, 0.5)
    
    def verify_subtree(self, root_hash: str) -> bool:
        """Verify Merkle tree consistency."""
        def verify_node(node_hash: str) -> bool:
            node = self.get_node(node_hash)
            if not node:
                return False
            
            for child_hash in node.children:
                if not verify_node(child_hash):
                    return False
            
            child_hashes = "".join(sorted(node.children))
            expected_hash = hashlib.sha256(
                f"{node.content_hash}:{child_hashes}".encode()
            ).hexdigest()[:16]
            
            return expected_hash == node.hash
        
        return verify_node(root_hash)
```

---

## PART 8: MIGRATION AND SETUP

### 8.1 Directory Structure to Create

```
gse/
├── primitives.py           # Scale enum, HUB_PRIMITIVES (24), ORCHESTRATOR_NODES (36)
├── cascade.py              # ConstraintCascade, MerkleCache, ScaleFrame
├── pipeline.py             # CascadePipeline (unified interface)
├── patterns/
│   ├── __init__.py
│   ├── cooccurrence.py
│   ├── klines.py
│   ├── pattern_network.py
│   └── compound_network.py # WordScaleNetwork (24 nodes), OrchestratorNetwork (36 nodes)
├── graph/
│   ├── __init__.py
│   ├── semantic_graph.py
│   ├── builder.py
│   └── traversal.py
├── scales/
│   ├── __init__.py
│   ├── lexical.py
│   ├── syntactic.py
│   ├── discourse.py
│   └── textual.py
├── orchestration/
│   ├── __init__.py
│   ├── coordinator.py
│   └── ambiguity_handler.py
├── cache/
│   ├── __init__.py
│   └── merkle_navigator.py
├── cli.py                  # CLI with --cascade flag
└── data/
    ├── networks/           # Trained cascade networks
    │   ├── word_network.json
    │   └── orchestrator_network.json
    └── patterns/           # Learned patterns saved here
        ├── cooccurrence.npz
        └── klines.json
```

### 8.2 Files to Modify

| File | Changes |
|------|---------|
| `gse/primitives.py` | Add `Polarity`, `PrimitiveActivation`, `canonicalize_decomposition` |
| `gse/vectors.py` | Add `polarity_aware_similarity`, `cross_bank_surprise` |
| `gse/lexicon_generator.py` | Modify `encode_decomposition` for polarity support |

### 8.3 Migration Script

**File to create**: `scripts/migrate_to_gfs.py`

```python
#!/usr/bin/env python3
"""
Migrate GSE to GFS.

Steps:
1. Backup existing data
2. Update lexicon decompositions to canonical polarity form
3. Learn primitive patterns from lexicon
4. Build semantic graph
5. Initialize Merkle navigator
"""

import os
import sys
import shutil
import time
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent.parent))


def main():
    from gse.primitives import PRIMITIVES, PRIMITIVE_BANKS
    from gse.patterns.pattern_network import PrimitivePatternNetwork
    from gse.graph.builder import GraphBuilder
    
    data_dir = "data"
    lexicon_path = f"{data_dir}/lexicon.db"
    patterns_dir = f"{data_dir}/patterns"
    
    # Step 1: Backup
    print("\n=== Step 1: Backup ===")
    backup_dir = f"{data_dir}_backup_{int(time.time())}"
    shutil.copytree(data_dir, backup_dir)
    print(f"Backed up to {backup_dir}")
    
    # Step 2: Learn primitive patterns
    print("\n=== Step 2: Learn Primitive Patterns ===")
    os.makedirs(patterns_dir, exist_ok=True)
    
    network = PrimitivePatternNetwork(PRIMITIVES)
    network.learn(lexicon_path)
    network.save(patterns_dir)
    
    print(f"Learned patterns saved to {patterns_dir}")
    
    # Show cross-bank bridges
    bridges = network.get_cross_bank_bridges(threshold=0.1)
    print(f"\nTop cross-bank connections (informationally dense):")
    for p1, p2, weight in bridges[:10]:
        b1 = PRIMITIVE_BANKS.get(p1, "?")
        b2 = PRIMITIVE_BANKS.get(p2, "?")
        print(f"  {p1} ({b1}) ↔ {p2} ({b2}): {weight:.3f}")
    
    # Step 3: Build semantic graph
    print("\n=== Step 3: Build Semantic Graph ===")
    builder = GraphBuilder(lexicon_path, network)
    graph = builder.build()
    
    print(f"Graph: {len(graph.nodes)} nodes")
    
    # Count by type
    from gse.graph.semantic_graph import NodeType
    for node_type in NodeType:
        count = len([n for n in graph.nodes.values() if n.node_type == node_type])
        print(f"  {node_type.value}: {count}")
    
    print("\n=== Migration Complete ===")
    print(f"\nTo use the new system:")
    print(f"  from gse.patterns import PrimitivePatternNetwork")
    print(f"  network = PrimitivePatternNetwork.load('{patterns_dir}')")


if __name__ == "__main__":
    main()
```

---

## PART 9: TEST SUITE

**File to create**: `tests/test_gfs_architecture.py`

```python
"""
Test suite for GFS architecture.

Tests core architectural requirements.
"""

import pytest
import numpy as np
from pathlib import Path


class TestNoStringMatching:
    """Verify no semantic detection uses string matching."""
    
    def test_codebase_scan(self):
        """Scan for potential string matching violations."""
        import glob
        
        suspicious = []
        for filepath in glob.glob("gse/**/*.py", recursive=True):
            if "test" in filepath:
                continue
            
            with open(filepath) as f:
                source = f.read()
            
            # Check for patterns that might be string matching for semantics
            # Note: Some string operations are legitimate (e.g., parsing)
            lines = source.split('\n')
            for i, line in enumerate(lines):
                if 'if "' in line and 'in ' in line:
                    if 'discourse' in line.lower() or 'relation' in line.lower():
                        suspicious.append((filepath, i+1, line.strip()))
        
        # Manual review required
        for f, line, code in suspicious:
            print(f"Review: {f}:{line} - {code}")


class TestLearningNotTraining:
    """Verify learning is pattern extraction, not gradient descent."""
    
    def test_no_gradient_descent_in_patterns(self):
        """Pattern module should not use gradient descent."""
        import gse.patterns.cooccurrence as cooc
        import gse.patterns.klines as klines
        
        for module in [cooc, klines]:
            source = Path(module.__file__).read_text()
            
            assert "backward" not in source.lower()
            assert "optimizer" not in source.lower()
            assert "loss.backward" not in source
            assert "gradient" not in source.lower()


class TestPrimitivePatternNetwork:
    """Test the primitive pattern network."""
    
    def test_cooccurrence_learning(self, tmp_path):
        """Test co-occurrence matrix learning."""
        from gse.patterns.cooccurrence import CooccurrenceMatrix
        from gse.primitives import PRIMITIVES
        
        # Would need actual lexicon for full test
        matrix = CooccurrenceMatrix(PRIMITIVES)
        
        # Verify structure
        assert matrix.n == len(PRIMITIVES)
        assert matrix.counts.shape == (len(PRIMITIVES), len(PRIMITIVES))
    
    def test_kline_storage(self):
        """Test K-line storage and retrieval."""
        from gse.patterns.klines import KLineStore
        
        store = KLineStore()
        
        # Add pattern
        pattern = {("GOOD", 1), ("FEEL", 1), ("SOMEONE", 1)}
        kline = store.add_or_reinforce(pattern)
        
        assert kline.frequency == 1
        assert kline.pattern == frozenset(pattern)
        
        # Reinforce
        store.add_or_reinforce(pattern)
        assert store._klines[kline.id].frequency == 2
        
        # Find matching
        query = {("GOOD", 1), ("FEEL", 1)}
        matches = store.find_matching(query, min_overlap=0.3)
        
        assert len(matches) > 0
        assert matches[0][0].id == kline.id


class TestPolaritySystem:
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
        happy_pol = {a.polarity for a in happy_canon if a.primitive == "GOOD"}
        sad_pol = {a.polarity for a in sad_canon if a.primitive == "GOOD"}
        
        assert Polarity.POSITIVE in happy_pol
        assert Polarity.NEGATIVE in sad_pol


class TestMultiScaleSeparation:
    """Test that scales use separate primitive vocabularies."""
    
    def test_vocabularies_distinct(self):
        """Each scale should have distinct primitives."""
        from gse.scales.lexical import LEXICAL_PRIMITIVES
        from gse.scales.syntactic import SYNTACTIC_PRIMITIVES
        from gse.scales.discourse import DISCOURSE_PRIMITIVES
        
        # No overlap between lexical and syntactic
        lex_set = set(LEXICAL_PRIMITIVES)
        syn_set = set(SYNTACTIC_PRIMITIVES)
        
        overlap = lex_set & syn_set
        assert len(overlap) == 0, f"Overlap: {overlap}"
        
        # No overlap between lexical and discourse
        disc_set = set(DISCOURSE_PRIMITIVES)
        overlap = lex_set & disc_set
        assert len(overlap) == 0, f"Overlap: {overlap}"


class TestGracefulDegradation:
    """Test ambiguity handling."""
    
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

## PART 10: IMPLEMENTATION PHASES

### Phase 1: Ternary Polarity ✅ COMPLETE
**Files**: `gse/primitives.py`, `gse/vectors.py`, `gse/lexicon_generator.py`
- Add `Polarity` enum and `canonicalize_decomposition`
- Add `polarity_aware_similarity` function
- Modify `encode_decomposition` for polarity

### Phase 2: Primitive Pattern Network ✅ COMPLETE
**Files**: `gse/patterns/*.py`
- Implement `CooccurrenceMatrix` with lexicon learning
- Implement `KLineStore` for pattern storage
- Implement `PrimitivePatternNetwork` integration

### Phase 3: Semantic Graph ✅ COMPLETE
**Files**: `gse/graph/*.py`
- Implement `SemanticGraph` structure
- Implement `GraphBuilder` from lexicon
- Implement `GraphTraversal` with Dijkstra/Bellman-Ford

### Phase 4: Multi-Scale Architecture ✅ COMPLETE
**Files**: `gse/scales/*.py`
- Formalize `LexicalScale` wrapper
- Implement `SyntacticScale`
- Implement `DiscourseScale` with marker vectors
- Implement `TextualScale` constraints

### Phase 5: Orchestration ✅ COMPLETE
**Files**: `gse/orchestration/*.py`
- Implement `Coordinator` routing logic
- Implement `AmbiguityHandler`

### Phase 6: Merkle Navigator ✅ COMPLETE
**Files**: `gse/cache/*.py`
- Implement `MerkleNavigator` with density gradient
- Implement path caching

### Phase 7: Migration & Testing ✅ COMPLETE
- Run `migrate_to_gfs.py`
- Run test suite
- Verify cross-bank primitive connections

### Phase 8: Constraint Cascade Architecture ✅ COMPLETE (December 2025)
**Files**: `gse/cascade.py`, `gse/patterns/compound_network.py`, `gse/pipeline.py`, `gse/cli.py`

The Constraint Cascade unifies multi-scale processing into a single pipeline:

**Architecture**: Text → Paragraph → Sentence → Word → HDC Composition

**Learning Networks** (Winston/Minsky-inspired, NOT gradient descent):
- **WordScaleNetwork (24 nodes)**: Learns compound primitive patterns from lexicon decompositions
  - Nodes are hub primitives (3 per semantic bank)
  - Hebbian-like weight updates on observation
  - Trained on 6,863 decompositions → 733 patterns
- **OrchestratorNetwork (36 nodes)**: Learns routing patterns from text corpus
  - 8 scale routing nodes, 4 combination nodes, 3 confidence nodes
  - 12 semantic bank bridges, 6 priority nodes, 3 timing nodes
  - Learns which scales to prioritize for different text types

**Scale-Specific Primitives**:
| Scale | Count | Purpose |
|-------|-------|---------|
| TEXT | 12 | Genre/register detection (FORMAL, NARRATIVE, etc.) |
| PARAGRAPH | 15 | Coherence patterns (CONTINUATION, CONTRAST, etc.) |
| SENTENCE | 20 | Grammatical structure (spaCy handles this) |
| WORD | 62 | Semantic primitives (NSM primes) |

**Key Implementation**:
```python
# gse/cascade.py
class ConstraintCascade:
    def process(self, text: str) -> CascadeResult:
        # Layer 1: Text constraints (pattern matching, no network)
        text_frame = self._text_constraints(text)
        # Layer 2: Paragraph constraints
        para_frame = self._paragraph_constraints(paragraphs, text_frame)
        # Layer 3: Sentence constraints (spaCy, no network)
        sent_frame = self._sentence_constraints(sentences, para_frame)
        # Layer 4: Word decomposition (network-guided)
        word_vectors = self._word_decomposition(sentences, sent_frame)
        # Layer 5: HDC composition
        final_vector = self._compose_hdc(word_vectors)
        return CascadeResult(vector=final_vector, frames={...})

# gse/patterns/compound_network.py
class WordScaleNetwork(CompoundPatternNetwork):
    """24-node network learning primitive compound patterns."""
    def __init__(self):
        super().__init__(HUB_PRIMITIVES, Scale.WORD)  # 24 hub primitives
        self._init_bank_structure()  # Same-bank priors

    def learn_from_lexicon(self, lexicon_path: str) -> int:
        # Extract primitives from each decomposition
        # Update Hebbian weights for co-occurring primitives
        # Store compound patterns (3+ primitives)
```

**CLI Integration**:
```bash
# Encode with cascade
python -m gse.cli encode --cascade --text "Your text here"

# Show scale activations
python -m gse.cli frames --cascade --text "Your text here"

# Train networks
python -m gse.cli train --cascade --corpus /path/to/corpus
```

**Test Results**: All 125 tests pass, including 44 cascade-specific tests

---

## SUMMARY: KEY ARCHITECTURAL POINTS

1. **Pattern network nodes are PRIMITIVES (~62), not words (~16K)**
   - Learns compound activation patterns from decomposition corpus
   - NOT gradient descent — frequency counting and pattern extraction

2. **Density gradient in Merkle hierarchy**
   - Banks: isolated (by Hadamard construction)
   - Primitives: emergent cross-bank connections
   - Words: dense combinations

3. **Three complementary mechanisms**
   - Graph traversal: relational paths
   - Vector similarity: activation overlap
   - Pattern network: compound recognition

4. **Multi-scale separation**
   - Each scale has own primitives
   - Lexical ≠ Syntactic ≠ Discourse ≠ Textual

5. **No string matching for semantics**
   - All detection via vector similarity
   - Lexicon is source of truth

6. **Graceful degradation**
   - Return "ambiguous" when uncertain
   - Don't guess

7. **Constraint Cascade Architecture** ✅ NEW
   - Unified pipeline: Text → Paragraph → Sentence → Word → HDC
   - 24-node WordScaleNetwork for primitive compound patterns
   - 36-node OrchestratorNetwork for scale routing
   - ~10-15ms processing time per sentence
   - MerkleCache for verification and efficiency

---

*End of GFS Implementation Specification v3.1*
*Updated December 2025 with Constraint Cascade implementation*

## Related Concepts

- [[Geometric Semantic Encoding]] -- 8-bank Hadamard-OTP encoding system
- [[Society of Mind]] -- Winston/Minsky architecture driving K-line and pattern network
- [[Orthogonal Ternary Projection]] -- Ternary vector foundations
