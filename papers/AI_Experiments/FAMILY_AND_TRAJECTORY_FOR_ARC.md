---
tags: [paper, reference]
type: reference
stream: constraint-otp
concepts: [ARC-2 Solver, GenomeVault, Orthogonal Ternary Projection]
---

# Family Classification & Trajectory Analysis for ARC-AGI

**Purpose**: Extract the concepts of Family Classification and Trajectory Analysis from GenomeVault and show how they can enhance the ARC-AGI architecture.

---

## Part 1: Family Classification

### The GenomeVault Concept

In GenomeVault, DNA sequences are classified into 5 "families" based on structural characteristics detected from encoding patterns:

| Family | Characteristics | Encoding Signal | Strategy |
|--------|-----------------|-----------------|----------|
| **F1** | Gene-rich, low complexity | High AT/GC ratio, low Bank2 variance | Standard decode, strict margins |
| **F2** | Transitional | Balanced | Default behavior |
| **F3** | Repetitive elements (LINE/SINE) | High variance, AT-rich | AT-biased flip |
| **F4** | GC-rich (CpG islands) | Low AT/GC ratio, low variance | GC-biased flip |
| **F5** | Satellite/centromeric | Very high variance | Template matching |

**Key insight**: Family classification is done at runtime from encoding signals, not from raw data analysis. The **shape of the encoding** reveals the family.

**The Classification Logic**:
```python
def classify_family_runtime(encoded):
    at_magnitude = abs(encoded[0]).sum()    # AT pathway total
    gc_magnitude = abs(encoded[1]).sum()    # GC pathway total
    hinge_variance = np.var(encoded[2])     # Complexity signal
    
    at_gc_ratio = at_magnitude / (gc_magnitude + 1e-6)
    
    if hinge_variance < 1.0:        # Low complexity
        if at_gc_ratio > 1.5:
            return 'F1_GENE_RICH'
        elif at_gc_ratio < 0.67:
            return 'F4_GC_RICH'
        else:
            return 'F2_TRANSITIONAL'
    elif hinge_variance > 3.0:      # High complexity
        return 'F5_SATELLITE'
    else:
        return 'F3_REPETITIVE'
```

**Why It Works**: Different genomic regions evolved under different selective pressures. These pressures created characteristic statistical signatures that are captured in the encoding. By detecting the signature, we can apply the optimal decode strategy.

---

### ARC-AGI Application: Puzzle Type Classification from Encoding Signals

**The Insight**: ARC puzzles also have characteristic "signatures" in their encodings. The ratio of activity across different lenses reveals the puzzle type, enabling type-specific solving strategies.

#### Proposed Puzzle Families for ARC

| Family | Characteristics | Encoding Signal | Strategy |
|--------|-----------------|-----------------|----------|
| **P1: Spatial** | Movement, translation, gravity | Position lens dominates, high spatial variance | Position-first search |
| **P2: Color Logic** | Recoloring, swaps, conditionals | Color lens dominates, low spatial variance | Color-first search |
| **P3: Geometric** | Rotation, reflection, scaling | Shape lens dominates, high symmetry | Shape-first search |
| **P4: Topological** | Containment, connectivity, flood | Topology lens dominates | Topology-first search |
| **P5: Compositional** | Multiple operations, complex | No lens dominates (flat distributions) | Multi-pass, composition search |

#### Classification from Encoding Signals

```python
def classify_puzzle_family(encoding: GridEncoding) -> str:
    """
    Classify puzzle type from encoding lens magnitudes.
    
    Key insight: The RATIO of lens activations reveals puzzle type,
    just as AT/GC ratio revealed genomic family.
    """
    # Compute lens magnitudes (like AT/GC magnitudes)
    color_mag = encoding.color_lens.magnitude
    position_mag = encoding.position_lens.magnitude
    shape_mag = encoding.shape_lens.magnitude
    topology_mag = encoding.topology_lens.magnitude
    gestalt_mag = encoding.gestalt_lens.magnitude
    
    total = color_mag + position_mag + shape_mag + topology_mag + gestalt_mag + 1e-6
    
    # Compute ratios (like AT/GC ratio)
    color_ratio = color_mag / total
    position_ratio = position_mag / total
    shape_ratio = shape_mag / total
    topology_ratio = topology_mag / total
    gestalt_ratio = gestalt_mag / total
    
    # Compute "variance" across lenses (like Bank2 variance)
    lens_variance = np.var([color_ratio, position_ratio, shape_ratio, 
                           topology_ratio, gestalt_ratio])
    
    # Classification logic (analogous to genomic family)
    if lens_variance < 0.01:
        # No lens dominates → compositional/complex
        return 'P5_COMPOSITIONAL'
    
    # Find dominant lens
    dominant = max([
        ('color', color_ratio),
        ('position', position_ratio),
        ('shape', shape_ratio),
        ('topology', topology_ratio),
        ('gestalt', gestalt_ratio)
    ], key=lambda x: x[1])
    
    if dominant[1] > 0.35:  # Strong dominance threshold
        return {
            'color': 'P2_COLOR_LOGIC',
            'position': 'P1_SPATIAL',
            'shape': 'P3_GEOMETRIC',
            'topology': 'P4_TOPOLOGICAL',
            'gestalt': 'P3_GEOMETRIC'  # Gestalt often implies geometric
        }[dominant[0]]
    
    # Moderate signal → check secondary patterns
    if position_ratio > 0.25 and topology_ratio > 0.20:
        return 'P4_TOPOLOGICAL'  # Often co-occur
    
    if color_ratio > 0.25 and shape_ratio > 0.20:
        return 'P2_COLOR_LOGIC'  # Color with shape context
    
    return 'P5_COMPOSITIONAL'  # Default to complex
```

#### Family-Specific Solving Strategies

```python
FAMILY_STRATEGIES = {
    'P1_SPATIAL': {
        'primary_lens': 'position',
        'search_order': ['translate', 'gravity', 'align', 'center', 'corner'],
        'composition_depth': 1,  # Usually single operation
        'tie_breaker': 'gravity_prior',  # Physical intuition
    },
    'P2_COLOR_LOGIC': {
        'primary_lens': 'color',
        'search_order': ['recolor', 'swap', 'inherit', 'if_color'],
        'composition_depth': 2,  # Often conditional + operation
        'tie_breaker': 'color_frequency_prior',
    },
    'P3_GEOMETRIC': {
        'primary_lens': 'shape',
        'search_order': ['rotate', 'flip', 'scale', 'mirror'],
        'composition_depth': 1,
        'tie_breaker': 'symmetry_prior',
    },
    'P4_TOPOLOGICAL': {
        'primary_lens': 'topology',
        'search_order': ['fill', 'connect', 'if_inside', 'if_touching'],
        'composition_depth': 2,
        'tie_breaker': 'containment_prior',
    },
    'P5_COMPOSITIONAL': {
        'primary_lens': None,  # Use all lenses
        'search_order': ['foreach', 'sequence', 'conditional'],
        'composition_depth': 3,  # Deeper search required
        'tie_breaker': 'simplicity_prior',
    }
}

def solve_with_family_strategy(puzzle, family: str):
    """Apply family-specific solving strategy."""
    strategy = FAMILY_STRATEGIES[family]
    
    # 1. Encode with primary lens emphasis
    if strategy['primary_lens']:
        encoding = encode_with_lens_emphasis(
            puzzle, 
            primary_lens=strategy['primary_lens']
        )
    else:
        encoding = encode_full_multilens(puzzle)
    
    # 2. Search in prioritized order
    candidates = []
    for transform in strategy['search_order']:
        matches = find_matches(encoding, transform)
        candidates.extend(matches)
        
        # Early termination if strong match
        if matches and matches[0].confidence > 0.8:
            break
    
    # 3. Explore compositions at appropriate depth
    if strategy['composition_depth'] > 1:
        compositions = generate_compositions(
            candidates[:20], 
            max_depth=strategy['composition_depth']
        )
        candidates.extend(compositions)
    
    # 4. Apply family-specific tie breaker
    return rank_with_tie_breaker(candidates, strategy['tie_breaker'])
```

#### Benefits of Family Classification

1. **Faster search**: Focus on likely transformations first
2. **Better tie-breaking**: Family-appropriate priors
3. **Adaptive depth**: Simple families need shallow search, complex need deep
4. **Error prediction**: Some families are inherently harder (can predict confidence)

---

## Part 2: Trajectory Analysis

### The GenomeVault Concept

The λ parameter controls how much to trust a "lens" (template/motif) during decoding. Sweeping λ from 0 (ignore lens) to 1 (trust lens completely) reveals the **nature** of each position through its confidence trajectory:

#### Four Trajectory Patterns

| Pattern | Shape | Interpretation | Action |
|---------|-------|----------------|--------|
| **MONOTONIC_INCREASE** | ↗↗↗ | Matches canonical motif | Trust lens fully (λ = max) |
| **PEAK_THEN_DROP** | ↗↗↘↘ | Real variation from motif | Use λ at peak (preserve variant) |
| **MONOTONIC_DECREASE** | ↘↘↘ | Wrong lens applied | Ignore lens (λ = min) |
| **AMBIGUOUS** | ~↔~ | Unclear signal | Conservative default |

**The Key Insight**: The trajectory reveals whether the signal is:
- Aligning with the template (increasing) → trust template
- Diverging from template (decreasing) → wrong template
- Has genuine variation (peak-then-drop) → partial trust preserves variation

```python
def analyze_trajectory(position, encoded, lens, lambda_range=[0, 0.2, 0.4, 0.6, 0.8, 1.0]):
    """Sweep λ and analyze confidence trajectory."""
    confidences = []
    
    for λ in lambda_range:
        confidence = decode_with_lens_weight(position, encoded, lens, λ)
        confidences.append(confidence)
    
    # Detect pattern
    if is_monotonic_increasing(confidences):
        return 'MONOTONIC_INCREASE', 1.0, "Trust lens fully"
    
    elif is_peak_then_drop(confidences):
        peak_idx = np.argmax(confidences)
        optimal_lambda = lambda_range[peak_idx]
        return 'PEAK_THEN_DROP', optimal_lambda, "Preserve variation"
    
    elif is_monotonic_decreasing(confidences):
        return 'MONOTONIC_DECREASE', 0.0, "Wrong lens, ignore"
    
    else:
        return 'AMBIGUOUS', 0.5, "Conservative default"
```

---

### ARC-AGI Application: Transformation Confidence Trajectory

**The Insight**: When testing a candidate transformation against training examples, the trajectory of match confidence across examples reveals the nature of the match.

#### Trajectory Patterns for ARC

| Pattern | Shape | Interpretation | Action |
|---------|-------|----------------|--------|
| **MONOTONIC_INCREASE** | Ex1 < Ex2 < Ex3 | Transformation becomes clearer | High confidence, select |
| **CONSISTENT_HIGH** | Ex1 ≈ Ex2 ≈ Ex3 (high) | Robust transformation | Very high confidence |
| **PEAK_THEN_DROP** | Ex1 < Ex2 > Ex3 | Overfitting or partial match | Moderate confidence, verify |
| **MONOTONIC_DECREASE** | Ex1 > Ex2 > Ex3 | Wrong transformation | Low confidence, eliminate |
| **OSCILLATING** | Up, down, up | Unstable match | Very low confidence |

```python
def analyze_transformation_trajectory(candidate, examples):
    """
    Analyze how confidence changes across training examples.
    
    Key insight: A good transformation should have CONSISTENT or INCREASING
    confidence across examples. Decreasing or oscillating = bad sign.
    """
    confidences = []
    
    for i, (input_grid, output_grid) in enumerate(examples):
        # Apply transformation and measure match
        predicted = apply_transformation(candidate, input_grid)
        confidence = grid_similarity(predicted, output_grid)
        confidences.append(confidence)
    
    # Analyze trajectory
    pattern = detect_trajectory_pattern(confidences)
    
    return TrajectoryAnalysis(
        pattern=pattern,
        confidences=confidences,
        recommendation=get_recommendation(pattern),
        adjusted_confidence=compute_adjusted_confidence(confidences, pattern)
    )

def detect_trajectory_pattern(confidences):
    """Detect pattern in confidence sequence."""
    if len(confidences) < 2:
        return 'INSUFFICIENT_DATA'
    
    diffs = [confidences[i+1] - confidences[i] for i in range(len(confidences)-1)]
    
    # All increasing
    if all(d > 0.02 for d in diffs):
        return 'MONOTONIC_INCREASE'
    
    # All high and stable
    if all(c > 0.8 for c in confidences) and max(diffs) - min(diffs) < 0.1:
        return 'CONSISTENT_HIGH'
    
    # All decreasing
    if all(d < -0.02 for d in diffs):
        return 'MONOTONIC_DECREASE'
    
    # Peak in middle
    if len(confidences) >= 3:
        peak_idx = np.argmax(confidences)
        if 0 < peak_idx < len(confidences) - 1:
            if confidences[peak_idx] > confidences[0] and confidences[peak_idx] > confidences[-1]:
                return 'PEAK_THEN_DROP'
    
    # Oscillating
    if len([d for d in diffs if d > 0.05]) >= 1 and len([d for d in diffs if d < -0.05]) >= 1:
        return 'OSCILLATING'
    
    return 'AMBIGUOUS'

def compute_adjusted_confidence(confidences, pattern):
    """Adjust confidence based on trajectory pattern."""
    base_confidence = np.mean(confidences)
    
    adjustments = {
        'MONOTONIC_INCREASE': +0.1,    # Getting better = good sign
        'CONSISTENT_HIGH': +0.15,       # Stable high = very good
        'PEAK_THEN_DROP': -0.1,         # Unstable = concerning
        'MONOTONIC_DECREASE': -0.2,     # Getting worse = bad sign
        'OSCILLATING': -0.25,           # Unstable = bad sign
        'AMBIGUOUS': 0.0,
        'INSUFFICIENT_DATA': 0.0,
    }
    
    return min(1.0, max(0.0, base_confidence + adjustments[pattern]))
```

#### Using Trajectory for Candidate Selection

```python
def select_best_candidate_with_trajectory(candidates, examples):
    """
    Select best candidate using trajectory analysis.
    
    Key insight: Raw mean confidence ignores trajectory information.
    A candidate with [0.6, 0.7, 0.8] is better than [0.8, 0.7, 0.6]
    even though both have mean 0.7.
    """
    analyzed_candidates = []
    
    for candidate in candidates:
        trajectory = analyze_transformation_trajectory(candidate, examples)
        
        analyzed_candidates.append({
            'candidate': candidate,
            'raw_confidence': np.mean(trajectory.confidences),
            'trajectory_pattern': trajectory.pattern,
            'adjusted_confidence': trajectory.adjusted_confidence,
            'recommendation': trajectory.recommendation
        })
    
    # Sort by adjusted confidence (incorporates trajectory)
    analyzed_candidates.sort(key=lambda x: x['adjusted_confidence'], reverse=True)
    
    # Flag suspicious patterns
    for ac in analyzed_candidates[:5]:
        if ac['trajectory_pattern'] in ['PEAK_THEN_DROP', 'OSCILLATING']:
            ac['warning'] = f"Unstable trajectory: {ac['trajectory_pattern']}"
    
    return analyzed_candidates
```

#### Multi-Depth Trajectory (Advanced)

Just as GenomeVault sweeps λ, we can sweep **encoding depth** and analyze trajectory:

```python
def analyze_depth_trajectory(candidate, puzzle, depths=['LOW', 'MEDIUM', 'HIGH']):
    """
    Analyze how candidate confidence changes with encoding depth.
    
    Key insight: A robust transformation should maintain confidence
    across encoding depths. If it only works at one depth, it might
    be overfitting to encoding artifacts.
    """
    confidences = []
    
    for depth in depths:
        encoding = encode_at_depth(puzzle, depth)
        confidence = verify_candidate(candidate, encoding)
        confidences.append(confidence)
    
    pattern = detect_trajectory_pattern(confidences)
    
    if pattern == 'CONSISTENT_HIGH':
        return 'ROBUST', max(confidences)
    elif pattern == 'MONOTONIC_INCREASE':
        return 'NEEDS_DEPTH', confidences[-1]  # Trust deep encoding
    elif pattern == 'MONOTONIC_DECREASE':
        return 'SHALLOW_ARTIFACT', confidences[0]  # Maybe overfitting
    elif pattern == 'PEAK_THEN_DROP':
        peak_idx = np.argmax(confidences)
        return 'FRAGILE', confidences[peak_idx]  # Use optimal depth
    else:
        return 'UNCERTAIN', np.mean(confidences)
```

---

## Part 3: Combining Family + Trajectory

### The Full Pipeline

```python
def solve_puzzle_with_family_and_trajectory(puzzle):
    """
    Full solving pipeline using both family classification and trajectory analysis.
    """
    # PHASE 1: Scout encoding
    scout_encoding = encode_shallow(puzzle)
    
    # PHASE 2: Family classification (from encoding signals)
    family = classify_puzzle_family(scout_encoding)
    strategy = FAMILY_STRATEGIES[family]
    print(f"Classified as: {family}")
    
    # PHASE 3: Family-guided candidate generation
    candidates = generate_candidates_for_family(
        puzzle, 
        scout_encoding, 
        strategy
    )
    print(f"Generated {len(candidates)} candidates")
    
    # PHASE 4: Trajectory analysis across examples
    analyzed = []
    for candidate in candidates[:50]:  # Limit for efficiency
        trajectory = analyze_transformation_trajectory(candidate, puzzle.training)
        
        # Also check depth trajectory for top candidates
        if trajectory.adjusted_confidence > 0.5:
            depth_result = analyze_depth_trajectory(candidate, puzzle)
            trajectory.depth_pattern = depth_result[0]
            trajectory.depth_confidence = depth_result[1]
        
        analyzed.append((candidate, trajectory))
    
    # PHASE 5: Select based on trajectory-adjusted confidence
    analyzed.sort(key=lambda x: x[1].adjusted_confidence, reverse=True)
    
    # PHASE 6: Final selection with warnings
    best = analyzed[0]
    
    result = {
        'candidate': best[0],
        'confidence': best[1].adjusted_confidence,
        'family': family,
        'trajectory': best[1].pattern,
        'warnings': []
    }
    
    if best[1].pattern in ['PEAK_THEN_DROP', 'OSCILLATING']:
        result['warnings'].append(f"Unstable trajectory: {best[1].pattern}")
    
    if hasattr(best[1], 'depth_pattern') and best[1].depth_pattern == 'SHALLOW_ARTIFACT':
        result['warnings'].append("May be overfitting to shallow encoding")
    
    return result
```

---

## Summary: Key Transferable Concepts

### Family Classification
| GenomeVault | ARC-AGI |
|-------------|---------|
| AT/GC ratio → genomic family | Lens ratio → puzzle type |
| Bank variance → complexity | Lens variance → compositional complexity |
| 5 genomic families | 5 puzzle families (P1-P5) |
| Family-specific decode strategy | Family-specific search strategy |
| 100% runtime classification accuracy | Enables prioritized search |

### Trajectory Analysis
| GenomeVault | ARC-AGI |
|-------------|---------|
| λ sweep reveals position nature | Example sweep reveals match nature |
| PEAK_THEN_DROP = real variant | PEAK_THEN_DROP = unstable match |
| Trajectory-adjusted λ | Trajectory-adjusted confidence |
| Preserves biological variation | Flags overfitting |
| Multi-k trajectory | Multi-depth trajectory |

### Implementation Priority

| Concept | Effort | Impact | Priority |
|---------|--------|--------|----------|
| Puzzle family classification | Medium | High | 1 |
| Example trajectory analysis | Low | Medium | 2 |
| Family-specific search order | Low | Medium | 3 |
| Depth trajectory analysis | Medium | Medium | 4 |
| Combined pipeline | Medium | High | 5 |

---

*"The shape of the encoding reveals the nature of the data."*

*"A rising tide lifts all boats; a rising trajectory confirms the match."*

## Related Concepts

- [[ARC-2 Solver]] — ARC benchmark solver
- [[GenomeVault]] — DNA encoding system with family classification
- [[Orthogonal Ternary Projection]] — Ternary encoding foundations
