---
tags: [paper, reference]
type: reference
stream: constraint-otp
concepts: [ARC-2 Solver, GenomeVault, Orthogonal Ternary Projection, Informational Zero]
---

# HDC Genome Encoding → ARC-AGI: Cross-Pollination Ideas

**Purpose**: Extract architectural innovations from GenomeVault's HDC genomic encoder that could enhance the ARC-AGI system. These projects share the same theoretical foundation (OTP, hyperdimensional computing) but apply it to very different domains.

---

## Executive Summary

GenomeVault encodes DNA sequences (4 nucleotides) into high-dimensional vectors for compressed storage and fast similarity queries. ARC-AGI encodes visual grids for transformation detection. Despite the domain difference, several architectural patterns transfer directly:

| GenomeVault Concept | ARC-AGI Application |
|---------------------|---------------------|
| Two orthogonal biochemical lenses | Multi-lens encoding (we have 5) |
| Adaptive k based on difficulty | Adaptive encoding depth per puzzle |
| Low-margin flip with statistical bias | Prior-weighted tie-breaking |
| Cross-bank consistency | Cross-lens verification |
| Margin as confidence | Similarity gap as confidence |
| Family classification | Puzzle type classification |
| Trajectory consensus | Multi-attempt verification |
| Column-major compression | Batch encoding patterns |

---

## 1. Recoverable Information at Decode Time

### GenomeVault Insight

The ternary encoding appears lossy (magnitudes discarded), but magnitude information is **recovered during decode** through similarity calculation:

```
ENCODING: accumulator = [+3, -7, 0, +12] → quantized = [+1, -1, 0, +1]
DECODING: similarity = Σ(encoded[d] × sign[d]) = MAGNITUDE RECOVERED!
```

The sparsity pattern creates **implicit error correction**—information not explicitly stored becomes available through the decode process.

### ARC-AGI Application

**Transformation inference should recover information through matching, not just storage.**

When we encode a transformation delta, we can quantize aggressively (direction only) because the **matching process** against primitives will recover magnitude through similarity scores:

```python
# Aggressive encoding (direction only)
delta_encoding = sign(output_encoding - input_encoding)

# Magnitude recovered through matching
for primitive in PRIMITIVES:
    similarity = dot(delta_encoding, primitive)  # Magnitude emerges!
    # High similarity = strong match = high confidence
```

**Implication**: We can use sparser encodings than naively expected because the decode/matching process has its own error-correction properties.

---

## 2. Adaptive Difficulty System

### GenomeVault Insight

Not all DNA chunks are equally hard to encode. They use a **two-pass strategy**:

1. **Scout pass**: Encode at medium k, compute difficulty scores
2. **Final pass**: Re-encode hard chunks at higher k, reuse easy chunks

Difficulty predictors combine:
- **Pre-encoding** (sequence features): GC content, homopolymers
- **Post-encoding** (scout results): Low-margin fraction, bank imbalance

Post-encoding predictors are weighted higher (0.7 vs 0.3) because they capture *actual encoding behavior*.

### ARC-AGI Application

**Adaptive encoding depth per puzzle based on difficulty prediction.**

```python
def compute_puzzle_difficulty(puzzle):
    # Pre-encoding predictors (cheap)
    pre_score = combine([
        color_diversity(puzzle),      # More colors = harder
        object_count(puzzle),         # More objects = harder
        grid_size(puzzle),            # Larger = harder
        training_example_variance(puzzle),  # Different examples = harder
    ])
    
    # Post-encoding predictors (after initial encoding)
    scout_encoding = encode_at_medium_depth(puzzle)
    post_score = combine([
        lens_discrimination(scout_encoding),  # Flat lenses = harder
        candidate_spread(scout_encoding),     # Many candidates = harder
        consistency_across_examples(scout_encoding),  # Inconsistent = harder
    ])
    
    return 0.3 * pre_score + 0.7 * post_score

def select_encoding_depth(difficulty):
    if difficulty < 0.3:
        return 'LOW'    # Fast path, simple puzzles
    elif difficulty < 0.6:
        return 'MEDIUM' # Standard path
    else:
        return 'HIGH'   # Full multi-lens, deeper composition search
```

**Key insight**: Use the scout pass results to decide if the full expensive encoding is needed. Most puzzles may be solvable with shallow encoding.

---

## 3. Margin as Confidence (No Separate Calculation)

### GenomeVault Insight

The margin between competing similarities IS the confidence:

```
margin = |sim_bank1| - |sim_bank2|

margin = 0  →  coin flip (50% error rate)
margin = 1  →  low confidence (2-10% error)
margin = 3+ →  high confidence (<0.1% error)
```

No separate confidence calculation needed—it falls out naturally from the encoding.

### ARC-AGI Application

**Use similarity gap between top candidates as confidence.**

```python
def compute_transformation_confidence(candidates):
    if len(candidates) < 2:
        return 1.0 if candidates else 0.0
    
    gap = candidates[0].score - candidates[1].score
    
    # Gap IS confidence
    return gap  # or normalize: gap / candidates[0].score
```

**Decision thresholds** (calibrate empirically):

| Gap | Confidence | Action |
|-----|------------|--------|
| 0 | Coin flip | Use prior-weighted selection |
| 0.05-0.15 | Low | Use all 3 attempts with diversity |
| 0.15-0.30 | Moderate | Primary + backup |
| 0.30+ | High | Single answer, high confidence |

---

## 4. Low-Margin Flip with Statistical Bias

### GenomeVault Insight

When margin = 0 (tie between banks), they exploit the statistical bias of the data:

```python
# Human genome is ~60% AT
if margin == 0:
    return 'A' if sim_hydro > 0 else 'T'  # AT-biased flip
```

This simple fix adds **+0.67% accuracy** on the hardest cases.

### ARC-AGI Application

**When transformation candidates are tied, break ties using physics priors.**

```python
def break_tie_with_prior(candidates):
    """When top candidates have similar scores, use priors."""
    
    # Physics-based priors (from developmental psychology)
    PRIORS = {
        'translate': 0.15,      # Movement is common
        'recolor': 0.12,        # Color changes are common
        'copy': 0.10,           # Duplication is common
        'rotate': 0.08,         # Rotation less common
        'scale': 0.08,          # Scaling less common
        'gravity': 0.10,        # Gravity is intuitive
        # ... etc
    }
    
    # Re-rank by score + prior
    for c in candidates:
        c.adjusted_score = c.score + PRIORS.get(c.name, 0.05)
    
    return sorted(candidates, key=lambda c: c.adjusted_score, reverse=True)
```

**Empirical calibration**: Analyze ARC training set to determine actual transformation frequencies. Use those as priors for tie-breaking.

---

## 5. Cross-Bank Consistency

### GenomeVault Insight

When margins are low, check overall "bank health" across all positions:

```python
def resolve_tie(encoded):
    hydro_magnitude = abs(encoded[0]).sum()  # Overall hydro strength
    groove_magnitude = abs(encoded[1]).sum()  # Overall groove strength
    
    if hydro_magnitude > groove_magnitude * 1.1:
        trust_hydro_bank()
    elif groove_magnitude > hydro_magnitude * 1.1:
        trust_groove_bank()
    else:
        use_default_bias()
```

### ARC-AGI Application

**Cross-lens consistency check for transformation verification.**

When a candidate transformation is selected, verify it's consistent with the "global health" of each lens:

```python
def verify_with_cross_lens_consistency(candidate, encodings):
    """Check if candidate makes sense across all lenses."""
    
    lens_votes = {}
    for lens in ['color', 'position', 'shape', 'topology', 'gestalt']:
        # How well does this candidate match this lens's encoding?
        lens_encoding = getattr(encodings, f'{lens}_lens')
        match_score = similarity(candidate.encoding, lens_encoding.unified)
        lens_votes[lens] = match_score
    
    # Check consistency
    supporting = sum(1 for s in lens_votes.values() if s > 0.3)
    opposing = sum(1 for s in lens_votes.values() if s < -0.1)
    
    if opposing > 2:
        return False, "Candidate conflicts with multiple lenses"
    
    if supporting < 2:
        return False, "Candidate not supported by enough lenses"
    
    return True, lens_votes
```

---

## 6. Family Classification → Puzzle Type Classification

### GenomeVault Insight

Different genomic regions (gene-rich, AT-rich, GC-rich, repetitive) need different decode strategies. They classify first, then apply family-specific logic:

| Family | Decode Strategy |
|--------|-----------------|
| Gene-rich | Standard + strict margins |
| LINE/SINE | AT-biased flip (they're AT-rich) |
| GC-rich | GC-biased flip (reverse bias) |
| Satellite | Template matching (repetitive) |

### ARC-AGI Application

**Classify puzzle type first, then apply type-specific strategies.**

```python
PUZZLE_TYPES = {
    'spatial': {
        'description': "Movement, translation, gravity",
        'primary_lens': 'position',
        'common_transforms': ['translate', 'gravity', 'align', 'center'],
        'strategy': 'position_first'
    },
    'color_logic': {
        'description': "Recoloring, swapping, conditional color",
        'primary_lens': 'color', 
        'common_transforms': ['recolor', 'swap', 'inherit'],
        'strategy': 'color_first'
    },
    'geometric': {
        'description': "Rotation, reflection, scaling",
        'primary_lens': 'shape',
        'common_transforms': ['rotate', 'flip', 'scale', 'mirror'],
        'strategy': 'shape_first'
    },
    'topological': {
        'description': "Containment, connectivity, boundaries",
        'primary_lens': 'topology',
        'common_transforms': ['fill', 'connect', 'if_inside', 'if_touching'],
        'strategy': 'topology_first'
    },
    'compositional': {
        'description': "Multiple operations, complex",
        'primary_lens': None,
        'common_transforms': ['sequence', 'foreach'],
        'strategy': 'multi_lens'
    }
}

def classify_puzzle_type(encodings):
    """Classify puzzle type based on encoding characteristics."""
    
    # Which lens is most discriminative?
    lens_discrimination = {
        lens: encodings.get_lens(lens).discrimination_score
        for lens in ['color', 'position', 'shape', 'topology', 'gestalt']
    }
    
    primary_lens = max(lens_discrimination, key=lens_discrimination.get)
    discrimination = lens_discrimination[primary_lens]
    
    if discrimination < DISCRIMINATION_THRESHOLD:
        return 'compositional'  # No single lens dominates
    
    return LENS_TO_TYPE[primary_lens]
```

**Benefit**: Puzzle type classification can guide transformation search order, reducing candidates to explore.

---

## 7. Trajectory Consensus

### GenomeVault Insight

When encoding at multiple k values (2, 4, 6, 8), a **PEAK_THEN_DROP** pattern indicates a real biological variant:

```
k=2 → k=4 → k=6 → k=8
 ↑      ↑      ↑      ↓
Confidence increases, then DROPS
```

This position genuinely differs from reference—higher k averages it out.

### ARC-AGI Application

**Multi-depth encoding trajectory can identify robust transformations.**

```python
def check_transformation_trajectory(puzzle, candidate):
    """Encode at multiple depths, check for consistent support."""
    
    depths = ['LOW', 'MEDIUM', 'HIGH']
    support_trajectory = []
    
    for depth in depths:
        encoding = encode_at_depth(puzzle, depth)
        support = verify_candidate(candidate, encoding)
        support_trajectory.append(support)
    
    # Pattern analysis
    if all(s > 0.5 for s in support_trajectory):
        return 'ROBUST', max(support_trajectory)  # Consistent support
    
    if support_trajectory[0] > 0.7 and support_trajectory[2] < 0.3:
        return 'FRAGILE', support_trajectory[0]  # Overfitting to shallow?
    
    if support_trajectory[0] < 0.3 and support_trajectory[2] > 0.7:
        return 'SUBTLE', support_trajectory[2]  # Needs depth to detect
    
    return 'UNCERTAIN', np.mean(support_trajectory)
```

**Use case**: Identify when a candidate transformation is brittle vs. robust.

---

## 8. Two Orthogonal Lenses vs. Five Lenses

### GenomeVault Insight

They use exactly **2 lenses** (hydrophobic, major groove) to classify 4 nucleotides. The key is that:
- Each lens is **blind to half the space** (zeros = "cannot see")
- The two lenses together provide full coverage
- A third lens (hinge) was **eliminated as redundant**

### ARC-AGI Question

We currently propose **5 lenses** (color, position, shape, topology, gestalt). Are some redundant?

**Analysis approach**:

```python
def analyze_lens_redundancy(training_set):
    """Check if any lens is redundant given the others."""
    
    results = {}
    for target_lens in LENSES:
        other_lenses = [l for l in LENSES if l != target_lens]
        
        # Can other lenses predict target lens's top candidates?
        prediction_accuracy = []
        for puzzle in training_set:
            target_candidates = get_lens_candidates(puzzle, target_lens)
            other_candidates = merge_lens_candidates(puzzle, other_lenses)
            
            overlap = len(set(target_candidates[:5]) & set(other_candidates[:5]))
            prediction_accuracy.append(overlap / 5)
        
        results[target_lens] = {
            'redundancy': np.mean(prediction_accuracy),
            'unique_contribution': 1 - np.mean(prediction_accuracy)
        }
    
    return results
```

**Hypothesis**: Some lenses may be highly correlated (e.g., position ↔ topology). If so, we could reduce to 3-4 lenses with minimal accuracy loss.

---

## 9. Column-Major Compression

### GenomeVault Insight

When encoding millions of chunks, storing them **column-major** (dimension-by-dimension) instead of **row-major** (chunk-by-chunk) exposes long runs of identical values, enabling 65% compression beyond theoretical entropy.

```
Row-major:   Chunk0[d0, d1, d2...], Chunk1[d0, d1, d2...]  ← random-looking
Column-major: Dim0[c0, c1, c2...], Dim1[c0, c1, c2...]    ← long runs!
```

### ARC-AGI Application

**For batch encoding of many puzzles (e.g., full training set), column-major storage enables compression.**

Not immediately relevant for single-puzzle inference, but useful for:
- Caching encoded training set for analysis
- Storing pre-computed primitive encodings
- Building similarity indices

```python
def batch_encode_column_major(puzzles):
    """Encode many puzzles, store column-major for compression."""
    
    # First, encode all puzzles
    encodings = [encode_puzzle(p) for p in puzzles]
    
    # Stack into matrix (puzzles × dimensions)
    matrix = np.stack([e.unified for e in encodings])
    
    # Transpose to column-major (dimensions × puzzles)
    column_major = matrix.T
    
    # Adjacent puzzles often have similar patterns
    # Column-major exposes this correlation
    compressed = zstd.compress(column_major.tobytes())
    
    return compressed
```

---

## 10. The Two-Pass Strategy

### GenomeVault Insight

Expensive encoding only for chunks that need it:

```
Pass 1 (Scout): Encode all at k=4, compute difficulty
Pass 2 (Final): Re-encode only hard chunks at k=6/8 (63% of genome)
                Reuse k=4 for easy chunks (37% savings)
```

### ARC-AGI Application

**Scout pass determines if full encoding is needed.**

```python
def solve_puzzle_two_pass(puzzle):
    # SCOUT PASS: Quick, shallow encoding
    scout_encoding = encode_shallow(puzzle)
    scout_candidates = generate_candidates(scout_encoding)
    
    # Check if scout pass is sufficient
    if len(scout_candidates) == 1 and scout_candidates[0].confidence > 0.8:
        return scout_candidates[0]  # Done! Skip expensive pass
    
    if len(scout_candidates) <= 3 and all(c.confidence > 0.5 for c in scout_candidates[:3]):
        # Verify with examples, skip deep encoding
        verified = [c for c in scout_candidates if verify_on_examples(c, puzzle)]
        if len(verified) == 1:
            return verified[0]
    
    # FULL PASS: Deep multi-lens encoding (only ~40% of puzzles need this)
    full_encoding = encode_deep(puzzle)
    full_candidates = generate_candidates(full_encoding)
    
    # ... continue with full propagation
```

**Expected outcome**: 40-60% of puzzles solvable in scout pass alone, saving significant compute.

---

## Summary: Top 5 Actionable Ideas

1. **Adaptive Encoding Depth**: Use scout pass to classify puzzle difficulty; only run expensive deep encoding for hard puzzles.

2. **Margin as Confidence**: The gap between top candidates IS the confidence—no separate calculation. Use gap thresholds to decide three-attempt strategy.

3. **Prior-Weighted Tie Breaking**: When candidates tie, break ties using physics priors derived from training set transformation frequencies.

4. **Puzzle Type Classification**: Classify puzzle type (spatial, color, geometric, topological, compositional) before encoding; use type-specific search strategies.

5. **Cross-Lens Verification**: When low confidence, check if candidate is consistent across all lenses. Conflicts signal wrong candidate.

---

## Implementation Priority

| Idea | Effort | Impact | Priority |
|------|--------|--------|----------|
| Margin as confidence | Low | Medium | 1 |
| Prior-weighted tie breaking | Low | Medium | 2 |
| Two-pass scout strategy | Medium | High | 3 |
| Puzzle type classification | Medium | Medium | 4 |
| Cross-lens verification | Medium | Medium | 5 |
| Lens redundancy analysis | High | Unknown | 6 |

---

*"The best compression comes from understanding the structure of your data."*

*"Expensive operations should be reserved for hard problems."*

## Related Concepts

- [[ARC-2 Solver]] — ARC benchmark solver
- [[GenomeVault]] — HDC genome encoding system
- [[Orthogonal Ternary Projection]] — Ternary encoding foundations
- [[Informational Zero]] — Active absence as information
