---
tags: [paper, reference]
type: reference
stream: constraint-otp
concepts: [ARC-2 Solver, Geometric Semantic Encoding, Orthogonal Ternary Projection, Multi-Scale Lens Architecture]
---

# ARC-AGI Solver: Implementation Specification

**Target Codebase**: `/Users/rohanvinaik/ARC`  
**Source Codebase**: `/Users/rohanvinaik/gse` (Geometric Semantic Encoding)  
**Version**: 1.0  
**Date**: December 2025  
**Purpose**: Complete implementation guide for coding agent to build ARC solver by adapting GSE architecture

---

## PART 0: EXECUTIVE SUMMARY FOR IMPLEMENTING AGENT

You are implementing an ARC-AGI solver based on the proven GSE (Geometric Semantic Encoding) architecture. GSE demonstrated that structured encoding with primitive decomposition, Hebbian pattern learning, and hyperdimensional computing achieves superior results on semantic tasks with minimal parameters.

**The core insight**: ARC puzzles are frozen constraint fields. Training examples don't teach rules—they eliminate impossible transformations. With appropriate encoding, 2-5 examples should reduce millions of candidate transformations to a handful.

**What you're building**:
1. Multi-lens grid encoding (5 orthogonal encoding channels)
2. 36 transformation primitives (analogous to GSE's 62 semantic primitives)
3. Constraint propagation engine (Monty Hall filtering)
4. Pattern learning network (adapted from GSE's WordScaleNetwork)
5. Collision dynamics for candidate synthesis

**What exists in GSE** (copy and adapt):
- Hadamard-OTP vector system (`gse/vectors.py`)
- Primitive basis generation and management
- Hebbian pattern network (`gse/patterns/compound_network.py`)
- K-line memory system (`gse/patterns/klines.py`)
- Constraint cascade architecture (`gse/cascade.py`)
- Merkle cache for verification (`gse/cascade.py`)
- Orchestration/collision handling (`gse/orchestration/`)

**Critical constraints** (same as GSE):
1. NO gradient descent training—learning extracts patterns from observations
2. All semantic detection via vector similarity, not string/pixel matching
3. Pattern network operates on PRIMITIVES (~36), not raw elements
4. Graceful degradation: return "ambiguous" rather than guess

**Target**: 85%+ accuracy with sub-second inference per puzzle

---

## PART 1: ARCHITECTURAL MAPPING (GSE → ARC)

### 1.1 Conceptual Correspondence

| GSE Concept | ARC Equivalent | Notes |
|-------------|----------------|-------|
| Word | Pixel / Object | Atomic meaningful unit |
| Sentence | Grid | Compositional structure |
| Paragraph | Training Pair | Input→Output relationship |
| Document | Puzzle | Complete task context |
| Word Decomposition | Delta Encoding | How meaning is structured |
| Semantic Primitives (62) | Transformation Primitives (36) | Basis vocabulary |
| Semantic Banks (8) | Transformation Families (8) | Organizational structure |
| Primitive Co-occurrence | Transformation Co-occurrence | What combines with what |
| Sentence Similarity | Grid Similarity | Structural comparison |
| Coherence Check | Constraint Satisfaction | Validity verification |

### 1.2 Vector Space Correspondence

| GSE | ARC |
|-----|-----|
| 8,192 dimensions | 8,192 dimensions (keep same) |
| 8 semantic banks × 1,024 | 8 transform families × 1,024 |
| Sparse ternary {-1, 0, +1} | Sparse ternary {-1, 0, +1} |
| Hadamard basis construction | Hadamard basis construction |

### 1.3 Processing Pipeline Correspondence

```
GSE Pipeline:                      ARC Pipeline:
─────────────────                  ─────────────────
Text → Paragraph → Sentence        Puzzle → Pair → Grid
  ↓        ↓           ↓             ↓       ↓       ↓
Genre    Discourse   Grammar       Family  Delta   Objects
prims    prims       prims         prims   prims   features
  ↓        ↓           ↓             ↓       ↓       ↓
  └────────┴───────────┘             └───────┴───────┘
           ↓                                 ↓
    Word Decomposition              Multi-Lens Encoding
           ↓                                 ↓
    HDC Composition                 Transformation Inference
           ↓                                 ↓
    Sentence Vector                 Candidate Generation
                                            ↓
                                    Monty Hall Filtering
                                            ↓
                                    Solution Selection
```

---

## PART 2: FILE STRUCTURE

### 2.1 Directory Layout

```
ARC/
├── src/
│   ├── __init__.py
│   │
│   ├── vectors.py              # COPY from GSE, minimal changes
│   ├── primitives.py           # NEW: 36 transformation primitives
│   ├── basis.py                # COPY from GSE concepts
│   │
│   ├── encoding/
│   │   ├── __init__.py
│   │   ├── pixel.py            # Layer 1: Physics-aware pixel encoding
│   │   ├── pattern.py          # Layer 2: Local pattern detection
│   │   ├── object.py           # Layer 3: Object extraction and encoding
│   │   ├── gestalt.py          # Layer 4: Global structure
│   │   ├── lenses.py           # Multi-lens encoding orchestration
│   │   └── grid.py             # Complete grid encoding
│   │
│   ├── transformation/
│   │   ├── __init__.py
│   │   ├── primitives.py       # 36 transformation primitive definitions
│   │   ├── delta.py            # Input→Output delta computation
│   │   ├── inference.py        # Primitive matching from deltas
│   │   ├── application.py      # Apply transformation to grid
│   │   └── composition.py      # Primitive composition algebra
│   │
│   ├── propagation/
│   │   ├── __init__.py
│   │   ├── monty_hall.py       # Core constraint propagation
│   │   ├── filtering.py        # Candidate elimination
│   │   └── trajectory.py       # Confidence trajectory analysis
│   │
│   ├── patterns/               # ADAPT from GSE
│   │   ├── __init__.py
│   │   ├── cooccurrence.py     # Transformation co-occurrence matrix
│   │   ├── klines.py           # K-line memory (copy from GSE)
│   │   └── transform_network.py # Adapted from compound_network.py
│   │
│   ├── agents/
│   │   ├── __init__.py
│   │   ├── math_agent.py       # Mathematical pattern detection
│   │   ├── narrative_agent.py  # Story consistency across examples
│   │   ├── physics_agent.py    # Core knowledge priors
│   │   └── collision.py        # Agent synthesis
│   │
│   ├── solver/
│   │   ├── __init__.py
│   │   ├── pipeline.py         # Main orchestration
│   │   ├── cascade.py          # Constraint cascade (adapt from GSE)
│   │   └── submission.py       # Three-attempt strategy
│   │
│   ├── cache/
│   │   ├── __init__.py
│   │   └── merkle.py           # COPY from GSE
│   │
│   └── utils/
│       ├── __init__.py
│       ├── grid_ops.py         # Grid manipulation utilities
│       ├── visualization.py    # Debug visualization
│       └── arc_loader.py       # Load ARC dataset
│
├── data/
│   ├── basis.msgpack           # Generated basis vectors
│   ├── patterns/               # Pattern library
│   ├── networks/               # Trained networks
│   │   ├── transform_network.json
│   │   └── lens_network.json
│   └── arc/                    # ARC dataset (download separately)
│       ├── training/
│       └── evaluation/
│
├── scripts/
│   ├── download_arc.py         # Download ARC dataset
│   ├── generate_basis.py       # Generate basis vectors
│   ├── train_networks.py       # Train pattern networks
│   ├── evaluate.py             # Run evaluation
│   └── analyze_coverage.py     # Test primitive coverage
│
├── tests/
│   ├── test_vectors.py
│   ├── test_encoding.py
│   ├── test_primitives.py
│   ├── test_propagation.py
│   └── test_solver.py
│
├── cli.py                      # Command-line interface
└── requirements.txt
```

### 2.2 Files to Copy Directly from GSE

| GSE File | ARC Destination | Changes Needed |
|----------|-----------------|----------------|
| `gse/vectors.py` | `src/vectors.py` | Rename imports only |
| `gse/cache/merkle.py` | `src/cache/merkle.py` | Rename imports only |
| `gse/patterns/klines.py` | `src/patterns/klines.py` | Rename imports only |
| `gse/patterns/cooccurrence.py` | `src/patterns/cooccurrence.py` | Change primitive set |

### 2.3 Files to Adapt from GSE

| GSE File | ARC Destination | Adaptation Required |
|----------|-----------------|---------------------|
| `gse/primitives.py` | `src/primitives.py` | Replace NSM with transformation prims |
| `gse/patterns/compound_network.py` | `src/patterns/transform_network.py` | Change node structure |
| `gse/cascade.py` | `src/solver/cascade.py` | Change scale definitions |
| `gse/orchestration/collision.py` | `src/agents/collision.py` | Add ARC-specific agents |
| `gse/pipeline.py` | `src/solver/pipeline.py` | Complete rewrite for ARC flow |

---

## PART 3: CORE COMPONENTS SPECIFICATION

### 3.1 Transformation Primitives (36)

Replace GSE's 62 semantic primitives with 36 transformation primitives organized into 8 families:

```python
# src/primitives.py

from enum import Enum
from typing import Dict, List, Set

class TransformFamily(Enum):
    """8 transformation families (analogous to GSE's semantic banks)."""
    MOVEMENT = "movement"       # Spatial displacement
    ROTATION = "rotation"       # Rotational transforms
    SCALING = "scaling"         # Size changes
    CREATION = "creation"       # Object creation/deletion
    COLOR = "color"             # Color operations
    STRUCTURE = "structure"     # Structural modifications
    CONDITIONAL = "conditional" # Conditional operations
    COMPOSITION = "composition" # Meta-operations


# 36 transformation primitives organized by family
TRANSFORMATION_PRIMITIVES: Dict[TransformFamily, List[str]] = {
    TransformFamily.MOVEMENT: [
        "TRANSLATE",    # Move by offset (dx, dy)
        "ALIGN",        # Align to axis/reference
        "GRAVITY",      # Move until blocked
        "CENTER",       # Move to grid center
        "CORNER",       # Move to corner
        "SCATTER",      # Spread objects apart
    ],
    TransformFamily.ROTATION: [
        "ROTATE",       # Rotate 90/180/270
        "FLIP",         # Mirror H/V/diagonal
        "MIRROR",       # Create reflection
        "SPIRAL",       # Rotate around center
    ],
    TransformFamily.SCALING: [
        "SCALE",        # Uniform scale
        "STRETCH",      # Axis-specific scale
        "FIT",          # Scale to fit region
    ],
    TransformFamily.CREATION: [
        "COPY",         # Duplicate
        "TILE",         # Repeat to fill
        "DELETE",       # Remove
        "SPAWN",        # Create conditionally
    ],
    TransformFamily.COLOR: [
        "RECOLOR",      # Change color
        "SWAP",         # Swap two colors
        "INHERIT",      # Copy color from reference
    ],
    TransformFamily.STRUCTURE: [
        "OUTLINE",      # Draw border
        "FILL",         # Fill interior
        "CONNECT",      # Draw line between
        "CROP",         # Reduce to bbox
        "EXTEND",       # Grow grid
        "MASK",         # Apply mask
    ],
    TransformFamily.CONDITIONAL: [
        "FOREACH",      # Apply to each object/color
        "IF_LARGEST",   # Select by size (max)
        "IF_SMALLEST",  # Select by size (min)
        "IF_TOUCHING",  # Select by contact
        "IF_INSIDE",    # Select by containment
        "IF_POSITION",  # Select by location
    ],
    TransformFamily.COMPOSITION: [
        "SEQUENCE",     # Do t1 then t2
        "PARALLEL",     # Do both simultaneously
        "CONDITIONAL_OP", # Do t only if condition
        "INVERSE",      # Undo t
    ],
}

# Flat list for indexing
ALL_PRIMITIVES: List[str] = []
PRIMITIVE_TO_FAMILY: Dict[str, TransformFamily] = {}
PRIMITIVE_TO_INDEX: Dict[str, int] = {}

for family, prims in TRANSFORMATION_PRIMITIVES.items():
    for prim in prims:
        PRIMITIVE_TO_FAMILY[prim] = family
        PRIMITIVE_TO_INDEX[prim] = len(ALL_PRIMITIVES)
        ALL_PRIMITIVES.append(prim)

# Should be 36
assert len(ALL_PRIMITIVES) == 36, f"Expected 36 primitives, got {len(ALL_PRIMITIVES)}"


# Hub primitives for pattern network (analogous to GSE's HUB_PRIMITIVES)
# Select 3 most important from each family = 24 hub primitives
HUB_PRIMITIVES: List[str] = [
    # Movement (3)
    "TRANSLATE", "GRAVITY", "ALIGN",
    # Rotation (3)
    "ROTATE", "FLIP", "MIRROR",
    # Scaling (3)
    "SCALE", "STRETCH", "FIT",
    # Creation (3)
    "COPY", "TILE", "DELETE",
    # Color (3)
    "RECOLOR", "SWAP", "INHERIT",
    # Structure (3)
    "FILL", "OUTLINE", "CONNECT",
    # Conditional (3)
    "FOREACH", "IF_LARGEST", "IF_INSIDE",
    # Composition (3)
    "SEQUENCE", "PARALLEL", "INVERSE",
]

assert len(HUB_PRIMITIVES) == 24


# Antonym pairs (primitives with opposite effects)
ANTONYM_PAIRS: List[tuple] = [
    ("SCALE", "FIT"),           # Grow vs constrain
    ("COPY", "DELETE"),         # Create vs remove
    ("EXTEND", "CROP"),         # Expand vs shrink
    ("SCATTER", "CENTER"),      # Disperse vs concentrate
    ("FILL", "OUTLINE"),        # Interior vs boundary
]


# Physics grounding for each primitive (for prior weighting)
PHYSICS_GROUNDING: Dict[str, str] = {
    "TRANSLATE": "inertia",
    "ALIGN": "equilibrium",
    "GRAVITY": "gravity",
    "CENTER": "equilibrium",
    "CORNER": "boundary_attraction",
    "SCATTER": "repulsion",
    "ROTATE": "angular_momentum",
    "FLIP": "mirror_symmetry",
    "MIRROR": "bilateral_symmetry",
    "SPIRAL": "orbital_motion",
    "SCALE": "growth",
    "STRETCH": "deformation",
    "FIT": "containment",
    "COPY": "replication",
    "TILE": "periodicity",
    "DELETE": "destruction",
    "SPAWN": "creation",
    "RECOLOR": "transformation",
    "SWAP": "exchange",
    "INHERIT": "contagion",
    "OUTLINE": "boundary",
    "FILL": "diffusion",
    "CONNECT": "linkage",
    "CROP": "extraction",
    "EXTEND": "expansion",
    "MASK": "filtering",
    "FOREACH": "iteration",
    "IF_LARGEST": "dominance",
    "IF_SMALLEST": "minority",
    "IF_TOUCHING": "contact_causality",
    "IF_INSIDE": "containment",
    "IF_POSITION": "spatial_filter",
    "SEQUENCE": "temporal_order",
    "PARALLEL": "superposition",
    "CONDITIONAL_OP": "gating",
    "INVERSE": "reversibility",
}
```

### 3.2 Vector Operations (Copy from GSE)

Copy `gse/vectors.py` with minimal modifications:

```python
# src/vectors.py
# 
# Copy entirely from gse/vectors.py
# Only change: update imports to use local primitives
#
# Key classes/functions to preserve:
# - SparseVector
# - PrimitiveBasis  
# - bind(a, b) -> element-wise multiply
# - bundle(vectors) -> element-wise sum with sign normalization
# - permute(v, shift) -> circular shift
# - cosine_similarity(a, b)
# - polarity_aware_similarity(a, b)
# - cross_bank_surprise(v)

# The core HDC operations are domain-agnostic and work directly for ARC
```

### 3.3 Multi-Lens Encoding Architecture

The key ARC-specific innovation: encode each grid through 5 orthogonal "lenses":

```python
# src/encoding/lenses.py

from dataclasses import dataclass
from typing import List, Dict, Optional, Tuple
from enum import Enum
import numpy as np

from src.vectors import SparseVector, bind, bundle, permute, cosine_similarity


class Lens(Enum):
    """5 orthogonal encoding channels."""
    COLOR = "color"         # Color identity, relationships
    POSITION = "position"   # Spatial location, physics
    SHAPE = "shape"         # Local patterns, motifs
    TOPOLOGY = "topology"   # Connectivity, containment
    GESTALT = "gestalt"     # Global structure, symmetry


@dataclass
class LensResult:
    """Result from encoding through a single lens."""
    lens: Lens
    encoding: SparseVector
    discrimination_score: float  # Gap between top candidates
    is_flat: bool               # True if no discrimination (informational!)
    top_candidates: List[Tuple[str, float]]  # (primitive, score) pairs


@dataclass
class MultiLensEncoding:
    """Complete encoding through all 5 lenses."""
    grid: np.ndarray
    lens_results: Dict[Lens, LensResult]
    unified: SparseVector           # Weighted combination
    flat_lenses: List[Lens]         # Lenses with no discrimination
    discriminative_lenses: List[Lens]  # Lenses that discriminate
    
    def get_best_lens(self) -> Optional[Lens]:
        """Return the most discriminative lens."""
        best = None
        best_score = 0.0
        for lens, result in self.lens_results.items():
            if result.discrimination_score > best_score:
                best_score = result.discrimination_score
                best = lens
        return best


class LensEncoder:
    """
    Multi-lens encoding system.
    
    Key insight from OTP theory: A flat distribution (no discrimination)
    is INFORMATION, not absence of information. It means the puzzle is
    "orthogonal" to that encoding dimension.
    """
    
    DISCRIMINATION_THRESHOLD = 0.15  # Gap needed to consider "peaked"
    
    def __init__(self, basis: 'PrimitiveBasis'):
        self.basis = basis
        self.color_encoder = ColorLensEncoder(basis)
        self.position_encoder = PositionLensEncoder(basis)
        self.shape_encoder = ShapeLensEncoder(basis)
        self.topology_encoder = TopologyLensEncoder(basis)
        self.gestalt_encoder = GestaltLensEncoder(basis)
    
    def encode(self, grid: np.ndarray, 
               background: int = 0) -> MultiLensEncoding:
        """Encode grid through all 5 lenses."""
        
        # Encode through each lens
        results = {}
        flat_lenses = []
        discriminative_lenses = []
        
        encoders = [
            (Lens.COLOR, self.color_encoder),
            (Lens.POSITION, self.position_encoder),
            (Lens.SHAPE, self.shape_encoder),
            (Lens.TOPOLOGY, self.topology_encoder),
            (Lens.GESTALT, self.gestalt_encoder),
        ]
        
        weighted_encodings = []
        
        for lens, encoder in encoders:
            encoding = encoder.encode(grid, background)
            candidates = self._match_to_primitives(encoding)
            
            # Compute discrimination score
            if len(candidates) >= 2:
                gap = candidates[0][1] - candidates[1][1]
            else:
                gap = 1.0 if candidates else 0.0
            
            is_flat = gap < self.DISCRIMINATION_THRESHOLD
            
            result = LensResult(
                lens=lens,
                encoding=encoding,
                discrimination_score=gap,
                is_flat=is_flat,
                top_candidates=candidates[:10]
            )
            results[lens] = result
            
            if is_flat:
                flat_lenses.append(lens)
            else:
                discriminative_lenses.append(lens)
            
            # Weight by discrimination for unified encoding
            weight = 1.0 + gap  # Higher weight for discriminative
            weighted_encodings.append((encoding, weight))
        
        # Create unified encoding
        unified = self._weighted_bundle(weighted_encodings)
        
        return MultiLensEncoding(
            grid=grid,
            lens_results=results,
            unified=unified,
            flat_lenses=flat_lenses,
            discriminative_lenses=discriminative_lenses
        )
    
    def _match_to_primitives(self, encoding: SparseVector) -> List[Tuple[str, float]]:
        """Match encoding to transformation primitives."""
        from src.primitives import ALL_PRIMITIVES
        
        scores = []
        for prim in ALL_PRIMITIVES:
            prim_vec = self.basis.get_primitive(prim)
            sim = cosine_similarity(encoding, prim_vec)
            scores.append((prim, sim))
        
        scores.sort(key=lambda x: x[1], reverse=True)
        return scores
    
    def _weighted_bundle(self, 
                         weighted: List[Tuple[SparseVector, float]]) -> SparseVector:
        """Bundle vectors with weights."""
        if not weighted:
            return SparseVector.zero(self.basis.dim)
        
        scaled = []
        for vec, weight in weighted:
            scaled.append(vec.scale(weight))
        
        return bundle(scaled)


# Individual lens encoders (implement these)

class ColorLensEncoder:
    """
    COLOR LENS: Encodes color identity and relationships.
    
    Good for: recoloring, color swaps, color-conditional transforms
    Basis vectors: 10 colors + color pair relationships
    """
    
    def __init__(self, basis: 'PrimitiveBasis'):
        self.basis = basis
    
    def encode(self, grid: np.ndarray, background: int = 0) -> SparseVector:
        """Encode grid through color lens."""
        h, w = grid.shape
        components = []
        
        # Color histogram
        unique, counts = np.unique(grid, return_counts=True)
        for color, count in zip(unique, counts):
            if color != background:
                # Bind color identity with count
                color_vec = self.basis.get_color(color)
                count_vec = self.basis.get_count_encoding(count)
                components.append(bind(color_vec, count_vec))
        
        # Color adjacency relationships
        for y in range(h):
            for x in range(w):
                color = grid[y, x]
                if color == background:
                    continue
                # Check neighbors
                for dy, dx in [(-1,0), (1,0), (0,-1), (0,1)]:
                    ny, nx = y + dy, x + dx
                    if 0 <= ny < h and 0 <= nx < w:
                        neighbor_color = grid[ny, nx]
                        if neighbor_color != background and neighbor_color != color:
                            # Encode color adjacency
                            pair_vec = bind(
                                self.basis.get_color(color),
                                self.basis.get_color(neighbor_color)
                            )
                            components.append(pair_vec)
        
        return bundle(components) if components else SparseVector.zero(self.basis.dim)


class PositionLensEncoder:
    """
    POSITION LENS: Encodes spatial location and physics constraints.
    
    Good for: translation, alignment, gravity, spatial sorting
    Basis vectors: permutation encoding + physics dimensions
    """
    
    def __init__(self, basis: 'PrimitiveBasis'):
        self.basis = basis
    
    def encode(self, grid: np.ndarray, background: int = 0) -> SparseVector:
        """Encode grid through position lens."""
        h, w = grid.shape
        components = []
        
        # Encode each foreground pixel with position
        for y in range(h):
            for x in range(w):
                if grid[y, x] != background:
                    # Position encoding (normalized)
                    pos_vec = self.basis.get_position_encoding(x, y, w, h)
                    
                    # Physics context: support, edge proximity
                    has_support = (y == h - 1) or (grid[y+1, x] != background)
                    edge_dist = min(x, y, w-1-x, h-1-y)
                    
                    physics_vec = self.basis.get_physics_encoding(
                        has_support=has_support,
                        edge_distance=edge_dist
                    )
                    
                    components.append(bind(pos_vec, physics_vec))
        
        # Centroid of all foreground
        fg_coords = np.argwhere(grid != background)
        if len(fg_coords) > 0:
            centroid = fg_coords.mean(axis=0)
            centroid_vec = self.basis.get_position_encoding(
                int(centroid[1]), int(centroid[0]), w, h
            )
            components.append(bind(centroid_vec, self.basis.get_role("CENTROID")))
        
        return bundle(components) if components else SparseVector.zero(self.basis.dim)


class ShapeLensEncoder:
    """
    SHAPE LENS: Encodes local patterns and motifs.
    
    Good for: rotation, reflection, shape completion, pattern matching
    Basis vectors: ~100 pattern templates + gestalt principles
    """
    
    # Common 3x3 patterns
    PATTERN_TEMPLATES = {
        "LINE_H": np.array([[0,0,0],[1,1,1],[0,0,0]]),
        "LINE_V": np.array([[0,1,0],[0,1,0],[0,1,0]]),
        "LINE_D1": np.array([[1,0,0],[0,1,0],[0,0,1]]),
        "LINE_D2": np.array([[0,0,1],[0,1,0],[1,0,0]]),
        "CORNER_TL": np.array([[1,1,0],[1,0,0],[0,0,0]]),
        "CORNER_TR": np.array([[0,1,1],[0,0,1],[0,0,0]]),
        "CORNER_BL": np.array([[0,0,0],[1,0,0],[1,1,0]]),
        "CORNER_BR": np.array([[0,0,0],[0,0,1],[0,1,1]]),
        "T_UP": np.array([[1,1,1],[0,1,0],[0,0,0]]),
        "T_DOWN": np.array([[0,0,0],[0,1,0],[1,1,1]]),
        "T_LEFT": np.array([[1,0,0],[1,1,0],[1,0,0]]),
        "T_RIGHT": np.array([[0,0,1],[0,1,1],[0,0,1]]),
        "CROSS": np.array([[0,1,0],[1,1,1],[0,1,0]]),
        "SQUARE": np.array([[1,1,1],[1,1,1],[1,1,1]]),
        "HOLLOW": np.array([[1,1,1],[1,0,1],[1,1,1]]),
    }
    
    def __init__(self, basis: 'PrimitiveBasis'):
        self.basis = basis
    
    def encode(self, grid: np.ndarray, background: int = 0) -> SparseVector:
        """Encode grid through shape lens."""
        h, w = grid.shape
        binary = (grid != background).astype(int)
        components = []
        
        # Detect pattern templates
        for name, template in self.PATTERN_TEMPLATES.items():
            matches = self._find_pattern(binary, template)
            if matches:
                pattern_vec = self.basis.get_pattern(name)
                count_vec = self.basis.get_count_encoding(len(matches))
                components.append(bind(pattern_vec, count_vec))
        
        # Object shape signatures (for each connected component)
        objects = self._extract_objects(grid, background)
        for obj in objects:
            shape_sig = self._compute_shape_signature(obj)
            components.append(shape_sig)
        
        return bundle(components) if components else SparseVector.zero(self.basis.dim)
    
    def _find_pattern(self, binary: np.ndarray, 
                      template: np.ndarray) -> List[Tuple[int, int]]:
        """Find all occurrences of pattern template."""
        matches = []
        th, tw = template.shape
        h, w = binary.shape
        
        for y in range(h - th + 1):
            for x in range(w - tw + 1):
                window = binary[y:y+th, x:x+tw]
                if np.array_equal(window, template):
                    matches.append((x, y))
        
        return matches
    
    def _extract_objects(self, grid: np.ndarray, 
                         background: int) -> List[np.ndarray]:
        """Extract connected components as objects."""
        from scipy import ndimage
        
        binary = (grid != background).astype(int)
        labeled, num_features = ndimage.label(binary)
        
        objects = []
        for i in range(1, num_features + 1):
            mask = (labeled == i)
            objects.append(mask)
        
        return objects
    
    def _compute_shape_signature(self, mask: np.ndarray) -> SparseVector:
        """Compute shape signature for an object."""
        # Bounding box aspect ratio
        coords = np.argwhere(mask)
        if len(coords) == 0:
            return SparseVector.zero(self.basis.dim)
        
        min_y, min_x = coords.min(axis=0)
        max_y, max_x = coords.max(axis=0)
        height = max_y - min_y + 1
        width = max_x - min_x + 1
        
        aspect = width / max(height, 1)
        area = mask.sum()
        bbox_area = height * width
        fill_ratio = area / max(bbox_area, 1)
        
        return bundle([
            self.basis.get_aspect_encoding(aspect),
            self.basis.get_size_encoding(area),
            self.basis.get_density_encoding(fill_ratio),
        ])


class TopologyLensEncoder:
    """
    TOPOLOGY LENS: Encodes connectivity, containment, boundaries.
    
    Good for: nesting, flood fill, boundary operations, containment logic
    Basis vectors: topological relationships (contains, touches, inside, etc.)
    """
    
    def __init__(self, basis: 'PrimitiveBasis'):
        self.basis = basis
    
    def encode(self, grid: np.ndarray, background: int = 0) -> SparseVector:
        """Encode grid through topology lens."""
        components = []
        
        # Extract objects
        objects = self._extract_objects(grid, background)
        
        # Containment relationships
        for i, obj_i in enumerate(objects):
            for j, obj_j in enumerate(objects):
                if i != j:
                    if self._contains(obj_i, obj_j):
                        components.append(
                            bind(
                                self.basis.get_object_id(i),
                                bind(self.basis.get_role("CONTAINS"),
                                     self.basis.get_object_id(j))
                            )
                        )
                    if self._touches(obj_i, obj_j):
                        components.append(
                            bind(
                                self.basis.get_object_id(i),
                                bind(self.basis.get_role("TOUCHES"),
                                     self.basis.get_object_id(j))
                            )
                        )
        
        # Boundary detection
        boundaries = self._detect_boundaries(grid, background)
        for boundary_type, positions in boundaries.items():
            if positions:
                components.append(
                    bind(
                        self.basis.get_boundary_type(boundary_type),
                        self.basis.get_count_encoding(len(positions))
                    )
                )
        
        return bundle(components) if components else SparseVector.zero(self.basis.dim)
    
    def _extract_objects(self, grid: np.ndarray, background: int) -> List[dict]:
        """Extract objects with metadata."""
        from scipy import ndimage
        
        binary = (grid != background).astype(int)
        labeled, num_features = ndimage.label(binary)
        
        objects = []
        for i in range(1, num_features + 1):
            mask = (labeled == i)
            coords = np.argwhere(mask)
            bbox = (coords.min(axis=0), coords.max(axis=0))
            color = grid[mask][0]  # Assume uniform color per object
            objects.append({
                'id': i,
                'mask': mask,
                'bbox': bbox,
                'color': color,
                'area': mask.sum()
            })
        
        return objects
    
    def _contains(self, obj_a: dict, obj_b: dict) -> bool:
        """Check if obj_a's bbox contains obj_b's bbox."""
        a_min, a_max = obj_a['bbox']
        b_min, b_max = obj_b['bbox']
        return (a_min[0] <= b_min[0] and a_min[1] <= b_min[1] and
                a_max[0] >= b_max[0] and a_max[1] >= b_max[1])
    
    def _touches(self, obj_a: dict, obj_b: dict) -> bool:
        """Check if objects are adjacent."""
        from scipy import ndimage
        dilated_a = ndimage.binary_dilation(obj_a['mask'])
        return np.any(dilated_a & obj_b['mask'])
    
    def _detect_boundaries(self, grid: np.ndarray, 
                           background: int) -> Dict[str, List]:
        """Detect boundary structures."""
        h, w = grid.shape
        boundaries = {
            'TOP_EDGE': [],
            'BOTTOM_EDGE': [],
            'LEFT_EDGE': [],
            'RIGHT_EDGE': [],
            'FRAME': [],
        }
        
        # Check edges
        if np.any(grid[0, :] != background):
            boundaries['TOP_EDGE'] = list(np.where(grid[0, :] != background)[0])
        if np.any(grid[-1, :] != background):
            boundaries['BOTTOM_EDGE'] = list(np.where(grid[-1, :] != background)[0])
        if np.any(grid[:, 0] != background):
            boundaries['LEFT_EDGE'] = list(np.where(grid[:, 0] != background)[0])
        if np.any(grid[:, -1] != background):
            boundaries['RIGHT_EDGE'] = list(np.where(grid[:, -1] != background)[0])
        
        # Check for frame (all 4 edges have content)
        if all(len(boundaries[k]) > 0 for k in ['TOP_EDGE', 'BOTTOM_EDGE', 
                                                  'LEFT_EDGE', 'RIGHT_EDGE']):
            boundaries['FRAME'] = [(0, 0)]  # Marker
        
        return boundaries


class GestaltLensEncoder:
    """
    GESTALT LENS: Encodes global structural properties.
    
    Good for: symmetry restoration, tiling, global transformations
    Basis vectors: symmetry types, quadrant occupancy, structural gestalts
    """
    
    def __init__(self, basis: 'PrimitiveBasis'):
        self.basis = basis
    
    def encode(self, grid: np.ndarray, background: int = 0) -> SparseVector:
        """Encode grid through gestalt lens."""
        h, w = grid.shape
        components = []
        
        # Symmetry analysis
        symmetries = self._detect_symmetries(grid, background)
        for sym_type, score in symmetries.items():
            if score > 0.8:  # Strong symmetry
                components.append(
                    bind(
                        self.basis.get_symmetry(sym_type),
                        self.basis.get_confidence_encoding(score)
                    )
                )
        
        # Quadrant occupancy
        quadrant_vec = self._encode_quadrant_occupancy(grid, background)
        components.append(quadrant_vec)
        
        # Figure/ground balance
        fg_ratio = np.sum(grid != background) / grid.size
        balance_vec = self.basis.get_balance_encoding(fg_ratio)
        components.append(balance_vec)
        
        # Negative space encoding (background as informational!)
        neg_vec = self._encode_negative_space(grid, background)
        components.append(neg_vec)
        
        # Structure type detection
        structure_type = self._detect_structure_type(grid, background)
        if structure_type:
            components.append(self.basis.get_structure_type(structure_type))
        
        return bundle(components) if components else SparseVector.zero(self.basis.dim)
    
    def _detect_symmetries(self, grid: np.ndarray, 
                           background: int) -> Dict[str, float]:
        """Detect various symmetry types."""
        h, w = grid.shape
        symmetries = {}
        
        # Horizontal symmetry
        h_flipped = np.fliplr(grid)
        h_match = np.sum(grid == h_flipped) / grid.size
        symmetries['HORIZONTAL'] = h_match
        
        # Vertical symmetry
        v_flipped = np.flipud(grid)
        v_match = np.sum(grid == v_flipped) / grid.size
        symmetries['VERTICAL'] = v_match
        
        # Rotational symmetry (180°)
        rotated = np.rot90(np.rot90(grid))
        r_match = np.sum(grid == rotated) / grid.size
        symmetries['ROTATIONAL_180'] = r_match
        
        # 90° rotational (only for square grids)
        if h == w:
            rot90 = np.rot90(grid)
            r90_match = np.sum(grid == rot90) / grid.size
            symmetries['ROTATIONAL_90'] = r90_match
        
        return symmetries
    
    def _encode_quadrant_occupancy(self, grid: np.ndarray, 
                                    background: int) -> SparseVector:
        """Encode which quadrants have content."""
        h, w = grid.shape
        mid_h, mid_w = h // 2, w // 2
        
        quadrants = {
            'TL': grid[:mid_h, :mid_w],
            'TR': grid[:mid_h, mid_w:],
            'BL': grid[mid_h:, :mid_w],
            'BR': grid[mid_h:, mid_w:],
        }
        
        occupied = []
        for name, quad in quadrants.items():
            if np.any(quad != background):
                occupied.append(self.basis.get_quadrant(name))
        
        return bundle(occupied) if occupied else SparseVector.zero(self.basis.dim)
    
    def _encode_negative_space(self, grid: np.ndarray, 
                                background: int) -> SparseVector:
        """Encode the shape of negative space."""
        # Invert: treat background as foreground
        inverted = (grid == background).astype(int)
        
        # Is negative space connected?
        from scipy import ndimage
        labeled, num_features = ndimage.label(inverted)
        
        components = []
        if num_features == 1:
            components.append(self.basis.get_negative_space("CONNECTED"))
        else:
            components.append(self.basis.get_negative_space("FRAGMENTED"))
            components.append(self.basis.get_count_encoding(num_features))
        
        return bundle(components) if components else SparseVector.zero(self.basis.dim)
    
    def _detect_structure_type(self, grid: np.ndarray, 
                               background: int) -> Optional[str]:
        """Detect high-level structure type."""
        h, w = grid.shape
        fg = grid != background
        
        # Check for grid pattern
        if self._is_grid_pattern(fg):
            return "GRID_PATTERN"
        
        # Check for center figure
        center_region = fg[h//4:3*h//4, w//4:3*w//4]
        edge_region = fg.copy()
        edge_region[h//4:3*h//4, w//4:3*w//4] = False
        if center_region.sum() > edge_region.sum():
            return "CENTER_FIGURE"
        
        # Check for scattered
        from scipy import ndimage
        labeled, num = ndimage.label(fg)
        if num > 5:
            return "SCATTERED"
        
        return None
    
    def _is_grid_pattern(self, binary: np.ndarray) -> bool:
        """Check if structure is a regular grid."""
        # Check for regular row/column spacing
        row_sums = binary.sum(axis=1)
        col_sums = binary.sum(axis=0)
        
        # Look for periodicity
        row_nonzero = np.where(row_sums > 0)[0]
        col_nonzero = np.where(col_sums > 0)[0]
        
        if len(row_nonzero) > 2 and len(col_nonzero) > 2:
            row_diffs = np.diff(row_nonzero)
            col_diffs = np.diff(col_nonzero)
            
            # Check if spacing is regular
            if (np.std(row_diffs) < 0.5 and np.std(col_diffs) < 0.5):
                return True
        
        return False
```

### 3.4 Transformation Network (Adapt from GSE)

Adapt GSE's `WordScaleNetwork` to learn transformation co-occurrence patterns:

```python
# src/patterns/transform_network.py
#
# Adapt from gse/patterns/compound_network.py
# Key changes:
# - Use HUB_PRIMITIVES (24 transformation primitives) instead of GSE's hub prims
# - Change Scale references to ARC-specific
# - Update learning to use transformation co-occurrence

from dataclasses import dataclass, field
from typing import Dict, List, Set, Tuple, Optional
from pathlib import Path
import json
import math

from src.primitives import (
    HUB_PRIMITIVES, ALL_PRIMITIVES, TransformFamily,
    PRIMITIVE_TO_FAMILY, PRIMITIVE_TO_INDEX
)


@dataclass
class TransformPattern:
    """A learned pattern of co-occurring transformations."""
    primitives: frozenset
    frequency: int = 0
    confidence: float = 0.0
    source_tasks: List[str] = field(default_factory=list)


class TransformationNetwork:
    """
    Network that learns transformation co-occurrence patterns.
    
    Analogous to GSE's WordScaleNetwork but for ARC transformations.
    Uses Hebbian learning: "transformations that work together, wire together."
    
    Architecture: 24 hub primitives (3 per transform family)
    Learning: Co-occurrence from solved ARC tasks
    """
    
    def __init__(self):
        self.nodes = HUB_PRIMITIVES.copy()  # 24 nodes
        self.n_nodes = len(self.nodes)
        self.node_to_idx = {n: i for i, n in enumerate(self.nodes)}
        
        # Hebbian weights (24x24 matrix)
        self.weights: Dict[Tuple[str, str], float] = {}
        self._init_weights()
        
        # Learned patterns
        self.patterns: List[TransformPattern] = []
        
        # Statistics
        self.observations = 0
        self.pattern_count = 0
    
    def _init_weights(self):
        """Initialize weights with family priors."""
        for i, node_i in enumerate(self.nodes):
            for j, node_j in enumerate(self.nodes):
                if i == j:
                    self.weights[(node_i, node_j)] = 1.0
                elif PRIMITIVE_TO_FAMILY[node_i] == PRIMITIVE_TO_FAMILY[node_j]:
                    # Same family: small positive prior
                    self.weights[(node_i, node_j)] = 0.1
                else:
                    # Different family: near zero
                    self.weights[(node_i, node_j)] = 0.01
    
    def observe(self, active_primitives: Set[str], task_id: str = None):
        """
        Observe a set of co-occurring primitives (Hebbian learning).
        
        Called when we successfully solve a task and know which
        primitives were involved.
        """
        # Filter to hub primitives
        active_hubs = set(p for p in active_primitives if p in self.node_to_idx)
        
        if len(active_hubs) < 2:
            return
        
        # Hebbian update: strengthen connections between co-active nodes
        for p1 in active_hubs:
            for p2 in active_hubs:
                if p1 != p2:
                    key = (p1, p2)
                    old_weight = self.weights.get(key, 0.0)
                    # Learning rate decreases with observations (stabilization)
                    lr = 0.1 / (1 + math.log1p(self.observations))
                    self.weights[key] = old_weight + lr * (1.0 - old_weight)
        
        self.observations += 1
        
        # Check if this is a new pattern
        pattern_key = frozenset(active_hubs)
        existing = [p for p in self.patterns if p.primitives == pattern_key]
        
        if existing:
            existing[0].frequency += 1
            if task_id:
                existing[0].source_tasks.append(task_id)
        elif len(active_hubs) >= 2:
            pattern = TransformPattern(
                primitives=pattern_key,
                frequency=1,
                source_tasks=[task_id] if task_id else []
            )
            self.patterns.append(pattern)
            self.pattern_count += 1
    
    def predict(self, active: Set[str], top_k: int = 5) -> List[Tuple[str, float]]:
        """
        Given active primitives, predict likely co-occurring primitives.
        
        Uses learned weights to predict what else might be relevant.
        """
        active_hubs = set(p for p in active if p in self.node_to_idx)
        
        scores = {}
        for node in self.nodes:
            if node in active_hubs:
                continue
            
            score = 0.0
            for active_node in active_hubs:
                key = (active_node, node)
                score += self.weights.get(key, 0.0)
            
            scores[node] = score
        
        ranked = sorted(scores.items(), key=lambda x: x[1], reverse=True)
        return ranked[:top_k]
    
    def get_related_patterns(self, primitives: Set[str]) -> List[TransformPattern]:
        """Find patterns that include the given primitives."""
        related = []
        for pattern in self.patterns:
            if primitives.issubset(pattern.primitives):
                related.append(pattern)
        return sorted(related, key=lambda p: p.frequency, reverse=True)
    
    def save(self, path: Path):
        """Save network to JSON."""
        data = {
            'nodes': self.nodes,
            'weights': {f"{k[0]}|{k[1]}": v for k, v in self.weights.items()},
            'patterns': [
                {
                    'primitives': list(p.primitives),
                    'frequency': p.frequency,
                    'confidence': p.confidence,
                    'source_tasks': p.source_tasks
                }
                for p in self.patterns
            ],
            'observations': self.observations,
            'pattern_count': self.pattern_count
        }
        
        path.parent.mkdir(parents=True, exist_ok=True)
        with open(path, 'w') as f:
            json.dump(data, f, indent=2)
    
    def load(self, path: Path):
        """Load network from JSON."""
        with open(path) as f:
            data = json.load(f)
        
        self.nodes = data['nodes']
        self.node_to_idx = {n: i for i, n in enumerate(self.nodes)}
        self.weights = {
            tuple(k.split('|')): v 
            for k, v in data['weights'].items()
        }
        self.patterns = [
            TransformPattern(
                primitives=frozenset(p['primitives']),
                frequency=p['frequency'],
                confidence=p.get('confidence', 0.0),
                source_tasks=p.get('source_tasks', [])
            )
            for p in data['patterns']
        ]
        self.observations = data['observations']
        self.pattern_count = data['pattern_count']


def learn_from_arc_solutions(network: TransformationNetwork,
                             solutions: List[dict]):
    """
    Train network from solved ARC tasks.
    
    solutions: List of {
        'task_id': str,
        'transformations': List[str]  # primitives used
    }
    """
    for sol in solutions:
        task_id = sol.get('task_id', '')
        transforms = set(sol.get('transformations', []))
        network.observe(transforms, task_id)
    
    # Compute pattern confidences
    total_obs = network.observations
    for pattern in network.patterns:
        pattern.confidence = pattern.frequency / max(total_obs, 1)
```

### 3.5 Monty Hall Constraint Propagation

The core inference engine:

```python
# src/propagation/monty_hall.py

from dataclasses import dataclass
from typing import List, Dict, Set, Tuple, Optional
import numpy as np

from src.vectors import SparseVector, cosine_similarity
from src.encoding.lenses import MultiLensEncoding, Lens
from src.transformation.delta import TransformationDelta


@dataclass
class TransformationCandidate:
    """A candidate transformation hypothesis."""
    primitive: str
    parameters: Dict = None
    confidence: float = 0.0
    verification_scores: List[float] = None  # Score per training example
    source_lens: Lens = None
    
    def avg_score(self) -> float:
        if not self.verification_scores:
            return self.confidence
        return np.mean(self.verification_scores)


@dataclass 
class PropagationResult:
    """Result of Monty Hall constraint propagation."""
    survivors: List[TransformationCandidate]
    eliminated_count: int
    elimination_per_example: List[int]
    confidence_trajectory: str  # RISING, STABLE_HIGH, FALLING, etc.


class MontyHallPropagator:
    """
    Constraint propagation engine implementing the Monty Hall insight.
    
    Key principle: Each training example "reveals a goat door" -
    it confidently eliminates candidates that don't explain that example.
    
    With 90% elimination per example:
    - Example 1: 1000 candidates → 100 survivors
    - Example 2: 100 candidates → 10 survivors  
    - Example 3: 10 candidates → 1-3 survivors
    """
    
    VERIFICATION_THRESHOLD = 0.6  # Minimum score to survive
    ELIMINATION_RATE_TARGET = 0.9  # Target 90% elimination per example
    
    def __init__(self, basis: 'PrimitiveBasis'):
        self.basis = basis
    
    def propagate(self,
                  candidates: List[TransformationCandidate],
                  training_pairs: List[Tuple[np.ndarray, np.ndarray]],
                  encodings: List[Tuple[MultiLensEncoding, MultiLensEncoding]]
                  ) -> PropagationResult:
        """
        Propagate constraints from training examples to filter candidates.
        
        This is the core "Monty Hall" filtering:
        Each example eliminates candidates that can't explain it.
        """
        survivors = candidates.copy()
        elimination_counts = []
        
        for i, (input_grid, output_grid) in enumerate(training_pairs):
            input_enc, output_enc = encodings[i]
            
            before_count = len(survivors)
            
            # Verify each candidate against this example
            verified = []
            for candidate in survivors:
                score = self._verify_candidate(
                    candidate, input_grid, output_grid, input_enc, output_enc
                )
                
                if candidate.verification_scores is None:
                    candidate.verification_scores = []
                candidate.verification_scores.append(score)
                
                if score >= self.VERIFICATION_THRESHOLD:
                    verified.append(candidate)
            
            survivors = verified
            eliminated = before_count - len(survivors)
            elimination_counts.append(eliminated)
            
            # Early termination if we have few survivors
            if len(survivors) <= 3:
                break
        
        # Analyze confidence trajectory
        trajectory = self._analyze_trajectory(survivors)
        
        # Sort survivors by average score
        survivors.sort(key=lambda c: c.avg_score(), reverse=True)
        
        return PropagationResult(
            survivors=survivors,
            eliminated_count=sum(elimination_counts),
            elimination_per_example=elimination_counts,
            confidence_trajectory=trajectory
        )
    
    def _verify_candidate(self,
                          candidate: TransformationCandidate,
                          input_grid: np.ndarray,
                          output_grid: np.ndarray,
                          input_enc: MultiLensEncoding,
                          output_enc: MultiLensEncoding) -> float:
        """
        Verify if candidate transformation explains input→output.
        
        Returns a score in [0, 1].
        """
        from src.transformation.application import apply_transformation
        
        # Apply candidate transformation to input
        try:
            predicted_output = apply_transformation(
                input_grid, 
                candidate.primitive,
                candidate.parameters
            )
        except Exception:
            return 0.0  # Failed to apply
        
        # Compare predicted vs actual output
        if predicted_output.shape != output_grid.shape:
            # Shape mismatch - partial credit if close
            shape_penalty = 0.5
        else:
            shape_penalty = 1.0
        
        # Pixel-level accuracy
        if predicted_output.shape == output_grid.shape:
            pixel_match = np.sum(predicted_output == output_grid) / output_grid.size
        else:
            # Can't directly compare - use encoding similarity
            pixel_match = 0.0
        
        # Encoding-level similarity (more robust to small differences)
        pred_enc = self._quick_encode(predicted_output)
        actual_enc = output_enc.unified
        encoding_sim = cosine_similarity(pred_enc, actual_enc)
        
        # Combined score
        score = (pixel_match * 0.6 + encoding_sim * 0.4) * shape_penalty
        
        return score
    
    def _quick_encode(self, grid: np.ndarray) -> SparseVector:
        """Quick encoding for verification (simpler than full multi-lens)."""
        # Simplified encoding for speed during verification
        from src.encoding.grid import quick_grid_encode
        return quick_grid_encode(grid, self.basis)
    
    def _analyze_trajectory(self, 
                           survivors: List[TransformationCandidate]) -> str:
        """
        Analyze confidence trajectory pattern.
        
        Key insight from GSE/GenomeVault: The SHAPE of confidence
        across examples reveals the nature of the match.
        """
        if not survivors:
            return "NO_SURVIVORS"
        
        for candidate in survivors:
            scores = candidate.verification_scores
            if not scores or len(scores) < 2:
                continue
            
            diffs = [scores[i+1] - scores[i] for i in range(len(scores)-1)]
            
            if all(d > 0.02 for d in diffs):
                return "RISING"  # Getting more confident
            elif all(d < -0.02 for d in diffs):
                return "FALLING"  # Initial match was coincidental
            elif all(s > 0.75 for s in scores) and max(scores) - min(scores) < 0.1:
                return "STABLE_HIGH"  # Robust match
        
        return "MIXED"


class CandidateGenerator:
    """Generate transformation candidates from delta encoding."""
    
    def __init__(self, basis: 'PrimitiveBasis', 
                 transform_network: 'TransformationNetwork' = None):
        self.basis = basis
        self.network = transform_network
    
    def generate(self, 
                 delta: TransformationDelta,
                 lens_results: Dict[Lens, 'LensResult'],
                 max_candidates: int = 1000) -> List[TransformationCandidate]:
        """
        Generate candidate transformations from delta and lens analysis.
        """
        from src.primitives import ALL_PRIMITIVES
        
        candidates = []
        
        # Use discriminative lenses first
        for lens, result in lens_results.items():
            if result.is_flat:
                continue  # Skip non-discriminative lenses
            
            for prim_name, score in result.top_candidates[:20]:
                if score > 0.3:  # Minimum relevance threshold
                    # Generate parameter variations
                    param_variations = self._generate_parameters(
                        prim_name, delta
                    )
                    
                    for params in param_variations:
                        candidate = TransformationCandidate(
                            primitive=prim_name,
                            parameters=params,
                            confidence=score,
                            source_lens=lens
                        )
                        candidates.append(candidate)
        
        # Use network predictions to add likely candidates
        if self.network:
            initial_prims = set(c.primitive for c in candidates[:10])
            predictions = self.network.predict(initial_prims, top_k=10)
            
            for prim_name, net_score in predictions:
                if prim_name not in initial_prims:
                    param_variations = self._generate_parameters(prim_name, delta)
                    for params in param_variations:
                        candidate = TransformationCandidate(
                            primitive=prim_name,
                            parameters=params,
                            confidence=net_score * 0.5,  # Lower confidence for predicted
                            source_lens=None
                        )
                        candidates.append(candidate)
        
        # Sort by confidence and limit
        candidates.sort(key=lambda c: c.confidence, reverse=True)
        return candidates[:max_candidates]
    
    def _generate_parameters(self, 
                            primitive: str,
                            delta: TransformationDelta) -> List[Dict]:
        """Generate parameter variations for a primitive."""
        # This depends on the primitive type
        # Return list of parameter dictionaries to try
        
        if primitive == "TRANSLATE":
            # Try various translation offsets based on delta
            return [
                {'dx': dx, 'dy': dy}
                for dx in range(-5, 6)
                for dy in range(-5, 6)
                if (dx, dy) != (0, 0)
            ][:20]  # Limit
        
        elif primitive == "ROTATE":
            return [
                {'angle': 90},
                {'angle': 180},
                {'angle': 270},
            ]
        
        elif primitive == "FLIP":
            return [
                {'axis': 'horizontal'},
                {'axis': 'vertical'},
                {'axis': 'diagonal'},
            ]
        
        elif primitive == "SCALE":
            return [
                {'factor': 2},
                {'factor': 3},
                {'factor': 0.5},
            ]
        
        elif primitive == "RECOLOR":
            # Infer color mapping from delta
            if delta.color_changes:
                return [{'mapping': delta.color_changes}]
            return [{}]
        
        elif primitive == "GRAVITY":
            return [
                {'direction': 'down'},
                {'direction': 'up'},
                {'direction': 'left'},
                {'direction': 'right'},
            ]
        
        # Default: no parameters
        return [{}]
```

### 3.6 Delta Computation

Compute the transformation delta between input and output:

```python
# src/transformation/delta.py

from dataclasses import dataclass, field
from typing import Dict, List, Set, Tuple, Optional
import numpy as np

from src.vectors import SparseVector, bind, bundle


@dataclass
class TransformationDelta:
    """
    Encodes the change from input grid to output grid.
    
    Analogous to GSE's word decomposition - this is "what happened"
    expressed in terms we can match against primitives.
    """
    
    # Grid-level changes
    size_changed: bool
    input_shape: Tuple[int, int]
    output_shape: Tuple[int, int]
    
    # Pixel-level changes
    pixels_added: Set[Tuple[int, int, int]]     # (x, y, color)
    pixels_removed: Set[Tuple[int, int, int]]   # (x, y, color)
    pixels_changed: Dict[Tuple[int, int], Tuple[int, int]]  # (x,y) -> (old, new)
    
    # Color changes
    color_histogram_input: Dict[int, int]
    color_histogram_output: Dict[int, int]
    color_changes: Dict[int, int]  # old_color -> new_color mapping
    
    # Object-level changes (if detectable)
    objects_moved: List[Dict]      # {'id': int, 'dx': int, 'dy': int}
    objects_resized: List[Dict]    # {'id': int, 'scale': float}
    objects_added: int
    objects_removed: int
    
    # Structural changes
    symmetry_change: Optional[str]  # gained, lost, preserved
    connectivity_change: Optional[str]
    
    # Unified vector encoding
    encoding: SparseVector = None


def compute_delta(input_grid: np.ndarray,
                  output_grid: np.ndarray,
                  basis: 'PrimitiveBasis',
                  background: int = 0) -> TransformationDelta:
    """
    Compute the transformation delta between input and output.
    
    This is the ARC equivalent of GSE's word decomposition -
    it extracts the "semantic content" of the transformation.
    """
    h_in, w_in = input_grid.shape
    h_out, w_out = output_grid.shape
    
    size_changed = (h_in != h_out) or (w_in != w_out)
    
    # Pixel-level analysis
    pixels_added = set()
    pixels_removed = set()
    pixels_changed = {}
    
    if not size_changed:
        for y in range(h_in):
            for x in range(w_in):
                in_val = input_grid[y, x]
                out_val = output_grid[y, x]
                
                if in_val != out_val:
                    if in_val == background and out_val != background:
                        pixels_added.add((x, y, out_val))
                    elif in_val != background and out_val == background:
                        pixels_removed.add((x, y, in_val))
                    else:
                        pixels_changed[(x, y)] = (in_val, out_val)
    
    # Color histograms
    color_hist_in = {}
    color_hist_out = {}
    
    for color in range(10):
        color_hist_in[color] = np.sum(input_grid == color)
        color_hist_out[color] = np.sum(output_grid == color)
    
    # Infer color mapping
    color_changes = _infer_color_mapping(input_grid, output_grid, background)
    
    # Object-level analysis
    objects_moved, objects_resized, objects_added, objects_removed = \
        _analyze_object_changes(input_grid, output_grid, background)
    
    # Symmetry change
    symmetry_change = _analyze_symmetry_change(input_grid, output_grid)
    
    # Create delta object
    delta = TransformationDelta(
        size_changed=size_changed,
        input_shape=(h_in, w_in),
        output_shape=(h_out, w_out),
        pixels_added=pixels_added,
        pixels_removed=pixels_removed,
        pixels_changed=pixels_changed,
        color_histogram_input=color_hist_in,
        color_histogram_output=color_hist_out,
        color_changes=color_changes,
        objects_moved=objects_moved,
        objects_resized=objects_resized,
        objects_added=objects_added,
        objects_removed=objects_removed,
        symmetry_change=symmetry_change,
        connectivity_change=None,  # TODO
    )
    
    # Compute unified encoding
    delta.encoding = _encode_delta(delta, basis)
    
    return delta


def _infer_color_mapping(input_grid: np.ndarray,
                         output_grid: np.ndarray,
                         background: int) -> Dict[int, int]:
    """Infer consistent color mapping from input to output."""
    mapping = {}
    
    # For same-size grids, look for consistent pixel-to-pixel mapping
    if input_grid.shape == output_grid.shape:
        for in_color in range(10):
            if in_color == background:
                continue
            
            in_mask = (input_grid == in_color)
            if not np.any(in_mask):
                continue
            
            # What colors appear in output at these positions?
            out_colors = output_grid[in_mask]
            unique, counts = np.unique(out_colors, return_counts=True)
            
            if len(unique) == 1 and unique[0] != in_color:
                mapping[in_color] = int(unique[0])
    
    return mapping


def _analyze_object_changes(input_grid: np.ndarray,
                            output_grid: np.ndarray,
                            background: int) -> Tuple:
    """Analyze how objects changed between input and output."""
    from scipy import ndimage
    
    # Extract objects from both grids
    in_binary = (input_grid != background).astype(int)
    out_binary = (output_grid != background).astype(int)
    
    in_labeled, in_num = ndimage.label(in_binary)
    out_labeled, out_num = ndimage.label(out_binary)
    
    # Track object movements (simplified)
    objects_moved = []
    objects_resized = []
    
    # Compare object centroids
    in_centroids = ndimage.center_of_mass(in_binary, in_labeled, 
                                           range(1, in_num + 1))
    out_centroids = ndimage.center_of_mass(out_binary, out_labeled,
                                            range(1, out_num + 1))
    
    # Simple matching by nearest centroid
    if in_num > 0 and out_num > 0:
        for i, in_cent in enumerate(in_centroids):
            if np.isnan(in_cent[0]):
                continue
            
            # Find closest output centroid
            min_dist = float('inf')
            best_j = -1
            for j, out_cent in enumerate(out_centroids):
                if np.isnan(out_cent[0]):
                    continue
                dist = np.sqrt((in_cent[0] - out_cent[0])**2 + 
                              (in_cent[1] - out_cent[1])**2)
                if dist < min_dist:
                    min_dist = dist
                    best_j = j
            
            if best_j >= 0 and min_dist > 0.5:  # Moved
                out_cent = out_centroids[best_j]
                objects_moved.append({
                    'id': i,
                    'dx': int(out_cent[1] - in_cent[1]),
                    'dy': int(out_cent[0] - in_cent[0])
                })
    
    objects_added = max(0, out_num - in_num)
    objects_removed = max(0, in_num - out_num)
    
    return objects_moved, objects_resized, objects_added, objects_removed


def _analyze_symmetry_change(input_grid: np.ndarray,
                             output_grid: np.ndarray) -> Optional[str]:
    """Analyze how symmetry changed."""
    def has_h_symmetry(g):
        return np.array_equal(g, np.fliplr(g))
    
    def has_v_symmetry(g):
        return np.array_equal(g, np.flipud(g))
    
    in_sym = has_h_symmetry(input_grid) or has_v_symmetry(input_grid)
    out_sym = has_h_symmetry(output_grid) or has_v_symmetry(output_grid)
    
    if not in_sym and out_sym:
        return "gained"
    elif in_sym and not out_sym:
        return "lost"
    elif in_sym and out_sym:
        return "preserved"
    
    return None


def _encode_delta(delta: TransformationDelta, 
                  basis: 'PrimitiveBasis') -> SparseVector:
    """Encode delta as HDC vector for primitive matching."""
    components = []
    
    # Size change
    if delta.size_changed:
        h_in, w_in = delta.input_shape
        h_out, w_out = delta.output_shape
        if h_out > h_in or w_out > w_in:
            components.append(basis.get_primitive("EXTEND"))
        elif h_out < h_in or w_out < w_in:
            components.append(basis.get_primitive("CROP"))
        
        # Scale factor
        scale_h = h_out / max(h_in, 1)
        scale_w = w_out / max(w_in, 1)
        if abs(scale_h - scale_w) < 0.1:  # Uniform scale
            if scale_h > 1:
                components.append(basis.get_primitive("SCALE"))
    
    # Pixel additions/removals
    if delta.pixels_added and not delta.pixels_removed:
        components.append(basis.get_primitive("SPAWN"))
    elif delta.pixels_removed and not delta.pixels_added:
        components.append(basis.get_primitive("DELETE"))
    
    # Color changes
    if delta.color_changes:
        components.append(basis.get_primitive("RECOLOR"))
    
    # Object movements
    if delta.objects_moved:
        # Check for consistent translation
        dxs = [m['dx'] for m in delta.objects_moved]
        dys = [m['dy'] for m in delta.objects_moved]
        
        if len(set(dxs)) == 1 and len(set(dys)) == 1:
            components.append(basis.get_primitive("TRANSLATE"))
        
        # Check for gravity-like movement
        if all(dy > 0 for dy in dys) and all(dx == 0 for dx in dxs):
            components.append(basis.get_primitive("GRAVITY"))
    
    # Symmetry changes
    if delta.symmetry_change == "gained":
        components.append(basis.get_primitive("MIRROR"))
    
    return bundle(components) if components else SparseVector.zero(basis.dim)
```

---

## PART 4: MAIN PIPELINE

### 4.1 Solver Pipeline

```python
# src/solver/pipeline.py

from dataclasses import dataclass
from typing import List, Dict, Tuple, Optional
from pathlib import Path
import numpy as np
import time

from src.vectors import PrimitiveBasis
from src.encoding.lenses import LensEncoder, MultiLensEncoding
from src.transformation.delta import compute_delta, TransformationDelta
from src.propagation.monty_hall import (
    MontyHallPropagator, CandidateGenerator, 
    TransformationCandidate, PropagationResult
)
from src.patterns.transform_network import TransformationNetwork
from src.agents.collision import CollisionEngine


@dataclass
class ARCTask:
    """An ARC task with training pairs and test input."""
    task_id: str
    training_pairs: List[Tuple[np.ndarray, np.ndarray]]
    test_input: np.ndarray
    test_output: Optional[np.ndarray] = None  # For evaluation


@dataclass
class SolverResult:
    """Result of solving an ARC task."""
    task_id: str
    predictions: List[np.ndarray]  # Up to 3 predictions
    confidences: List[float]
    primary_transformation: str
    processing_time: float
    trajectory: str
    debug_info: Dict = None


class ARCSolver:
    """
    Main ARC solver implementing constraint navigation architecture.
    
    Pipeline:
    1. Multi-lens encoding of all grids
    2. Delta computation for training pairs
    3. Candidate generation from discriminative lenses
    4. Monty Hall constraint propagation
    5. Collision dynamics for final selection
    6. Three-attempt submission strategy
    """
    
    def __init__(self, 
                 basis_path: Path = None,
                 network_path: Path = None):
        # Load or generate basis
        if basis_path and basis_path.exists():
            self.basis = PrimitiveBasis.load(basis_path)
        else:
            self.basis = PrimitiveBasis.generate()
            if basis_path:
                self.basis.save(basis_path)
        
        # Initialize components
        self.lens_encoder = LensEncoder(self.basis)
        self.propagator = MontyHallPropagator(self.basis)
        
        # Load transformation network if available
        if network_path and network_path.exists():
            self.network = TransformationNetwork()
            self.network.load(network_path)
        else:
            self.network = TransformationNetwork()
        
        self.candidate_generator = CandidateGenerator(self.basis, self.network)
        self.collision_engine = CollisionEngine(self.basis)
    
    def solve(self, task: ARCTask) -> SolverResult:
        """
        Solve an ARC task.
        
        Returns up to 3 predictions with confidences.
        """
        start_time = time.time()
        
        # Step 1: Multi-lens encoding
        encodings = []
        for input_grid, output_grid in task.training_pairs:
            input_enc = self.lens_encoder.encode(input_grid)
            output_enc = self.lens_encoder.encode(output_grid)
            encodings.append((input_enc, output_enc))
        
        test_enc = self.lens_encoder.encode(task.test_input)
        
        # Step 2: Compute deltas
        deltas = []
        for (input_grid, output_grid), (input_enc, output_enc) in \
                zip(task.training_pairs, encodings):
            delta = compute_delta(input_grid, output_grid, self.basis)
            deltas.append(delta)
        
        # Step 3: Generate candidates from first training pair
        # Use the most discriminative lens
        first_enc = encodings[0][0]
        candidates = self.candidate_generator.generate(
            deltas[0],
            first_enc.lens_results,
            max_candidates=1000
        )
        
        # Step 4: Monty Hall propagation
        prop_result = self.propagator.propagate(
            candidates,
            task.training_pairs,
            encodings
        )
        
        # Step 5: Collision dynamics for final selection
        if len(prop_result.survivors) > 3:
            final_candidates = self.collision_engine.select(
                prop_result.survivors,
                task.training_pairs,
                encodings,
                deltas
            )
        else:
            final_candidates = prop_result.survivors
        
        # Step 6: Apply transformations to test input
        predictions = []
        confidences = []
        
        for candidate in final_candidates[:3]:
            try:
                from src.transformation.application import apply_transformation
                pred = apply_transformation(
                    task.test_input,
                    candidate.primitive,
                    candidate.parameters
                )
                predictions.append(pred)
                confidences.append(candidate.avg_score())
            except Exception as e:
                # Failed to apply - skip
                continue
        
        # Ensure we have at least one prediction
        if not predictions:
            # Fallback: return input unchanged
            predictions = [task.test_input.copy()]
            confidences = [0.0]
        
        processing_time = time.time() - start_time
        
        return SolverResult(
            task_id=task.task_id,
            predictions=predictions,
            confidences=confidences,
            primary_transformation=final_candidates[0].primitive if final_candidates else "NONE",
            processing_time=processing_time,
            trajectory=prop_result.confidence_trajectory,
            debug_info={
                'candidates_generated': len(candidates),
                'survivors': len(prop_result.survivors),
                'elimination_per_example': prop_result.elimination_per_example,
                'discriminative_lenses': [
                    l.name for l in encodings[0][0].discriminative_lenses
                ]
            }
        )
    
    def evaluate(self, tasks: List[ARCTask]) -> Dict:
        """Evaluate solver on a set of tasks."""
        correct = 0
        total = len(tasks)
        results = []
        
        for task in tasks:
            result = self.solve(task)
            results.append(result)
            
            # Check if any prediction matches
            if task.test_output is not None:
                for pred in result.predictions:
                    if np.array_equal(pred, task.test_output):
                        correct += 1
                        break
        
        return {
            'accuracy': correct / max(total, 1),
            'correct': correct,
            'total': total,
            'results': results
        }
```

---

## PART 5: IMPLEMENTATION PHASES

### Phase 1: Core Infrastructure (Days 1-2)

**Files to create/copy:**
- [ ] `src/vectors.py` - Copy from GSE, update imports
- [ ] `src/primitives.py` - 36 transformation primitives
- [ ] `src/basis.py` - Basis vector generation
- [ ] `src/cache/merkle.py` - Copy from GSE
- [ ] `src/utils/grid_ops.py` - Basic grid operations
- [ ] `src/utils/arc_loader.py` - Load ARC dataset

**Validation:**
```bash
# Generate basis vectors
python scripts/generate_basis.py

# Run basic tests
pytest tests/test_vectors.py
pytest tests/test_primitives.py
```

### Phase 2: Encoding System (Days 3-4)

**Files to create:**
- [ ] `src/encoding/pixel.py` - Pixel-level encoding
- [ ] `src/encoding/pattern.py` - Pattern detection
- [ ] `src/encoding/object.py` - Object extraction
- [ ] `src/encoding/gestalt.py` - Global structure
- [ ] `src/encoding/lenses.py` - Multi-lens orchestration
- [ ] `src/encoding/grid.py` - Complete grid encoding

**Validation:**
```bash
# Test encoding on sample grids
pytest tests/test_encoding.py

# Verify lens discrimination
python scripts/analyze_lens_discrimination.py
```

### Phase 3: Transformation System (Days 5-6)

**Files to create:**
- [ ] `src/transformation/primitives.py` - Primitive definitions with physics grounding
- [ ] `src/transformation/delta.py` - Delta computation
- [ ] `src/transformation/inference.py` - Primitive matching
- [ ] `src/transformation/application.py` - Apply transformations
- [ ] `src/transformation/composition.py` - Composition algebra

**Validation:**
```bash
# Test primitive coverage on ARC training set
python scripts/analyze_coverage.py

pytest tests/test_primitives.py
```

### Phase 4: Propagation & Learning (Days 7-8)

**Files to create:**
- [ ] `src/propagation/monty_hall.py` - Core propagation
- [ ] `src/propagation/filtering.py` - Candidate filtering
- [ ] `src/propagation/trajectory.py` - Trajectory analysis
- [ ] `src/patterns/cooccurrence.py` - Adapt from GSE
- [ ] `src/patterns/klines.py` - Copy from GSE
- [ ] `src/patterns/transform_network.py` - Adapt from GSE

**Validation:**
```bash
# Train network on solved tasks
python scripts/train_networks.py

pytest tests/test_propagation.py
```

### Phase 5: Agent System (Days 9-10)

**Files to create:**
- [ ] `src/agents/math_agent.py` - Mathematical patterns
- [ ] `src/agents/narrative_agent.py` - Story consistency
- [ ] `src/agents/physics_agent.py` - Core knowledge priors
- [ ] `src/agents/collision.py` - Agent synthesis

**Validation:**
```bash
pytest tests/test_agents.py
```

### Phase 6: Integration (Days 11-12)

**Files to create:**
- [ ] `src/solver/pipeline.py` - Main orchestration
- [ ] `src/solver/cascade.py` - Constraint cascade
- [ ] `src/solver/submission.py` - Three-attempt strategy
- [ ] `cli.py` - Command-line interface

**Validation:**
```bash
# Full evaluation
python scripts/evaluate.py --dataset training

# Target: 70%+ on training set
```

---

## PART 6: TESTING STRATEGY

### 6.1 Unit Tests

```python
# tests/test_primitives.py

def test_primitive_count():
    """Should have exactly 36 primitives."""
    from src.primitives import ALL_PRIMITIVES
    assert len(ALL_PRIMITIVES) == 36

def test_hub_primitives():
    """Should have 24 hub primitives (3 per family)."""
    from src.primitives import HUB_PRIMITIVES
    assert len(HUB_PRIMITIVES) == 24

def test_family_coverage():
    """Each family should have primitives."""
    from src.primitives import TRANSFORMATION_PRIMITIVES, TransformFamily
    for family in TransformFamily:
        assert len(TRANSFORMATION_PRIMITIVES[family]) >= 3


# tests/test_encoding.py

def test_multi_lens_encoding():
    """Multi-lens encoding should produce 5 lens results."""
    import numpy as np
    from src.encoding.lenses import LensEncoder
    from src.basis import PrimitiveBasis
    
    basis = PrimitiveBasis.generate()
    encoder = LensEncoder(basis)
    
    grid = np.array([
        [0, 0, 0, 0, 0],
        [0, 1, 1, 1, 0],
        [0, 1, 0, 1, 0],
        [0, 1, 1, 1, 0],
        [0, 0, 0, 0, 0],
    ])
    
    result = encoder.encode(grid)
    
    assert len(result.lens_results) == 5
    assert result.unified is not None

def test_lens_discrimination():
    """At least one lens should discriminate for non-trivial grids."""
    # ...


# tests/test_propagation.py

def test_monty_hall_elimination():
    """Each example should eliminate ~90% of candidates."""
    # ...

def test_trajectory_analysis():
    """Trajectory analysis should identify patterns."""
    # ...
```

### 6.2 Integration Tests

```python
# tests/test_solver.py

def test_simple_translation():
    """Solver should handle simple translation tasks."""
    import numpy as np
    from src.solver.pipeline import ARCSolver, ARCTask
    
    # Create a simple translation task
    input1 = np.array([[0,0,0,0],[0,1,0,0],[0,0,0,0],[0,0,0,0]])
    output1 = np.array([[0,0,0,0],[0,0,1,0],[0,0,0,0],[0,0,0,0]])
    
    input2 = np.array([[0,0,0,0],[2,0,0,0],[0,0,0,0],[0,0,0,0]])
    output2 = np.array([[0,0,0,0],[0,2,0,0],[0,0,0,0],[0,0,0,0]])
    
    test_input = np.array([[0,0,0,0],[0,0,0,0],[3,0,0,0],[0,0,0,0]])
    expected = np.array([[0,0,0,0],[0,0,0,0],[0,3,0,0],[0,0,0,0]])
    
    task = ARCTask(
        task_id='test_translation',
        training_pairs=[(input1, output1), (input2, output2)],
        test_input=test_input,
        test_output=expected
    )
    
    solver = ARCSolver()
    result = solver.solve(task)
    
    assert np.array_equal(result.predictions[0], expected)
```

---

## PART 7: CLI INTERFACE

```python
# cli.py

import click
from pathlib import Path


@click.group()
def cli():
    """ARC-AGI Solver CLI"""
    pass


@cli.command()
@click.option('--task', '-t', help='Task ID or path to task JSON')
@click.option('--output', '-o', default='predictions/', help='Output directory')
def solve(task, output):
    """Solve a single ARC task."""
    from src.solver.pipeline import ARCSolver
    from src.utils.arc_loader import load_task
    
    solver = ARCSolver()
    arc_task = load_task(task)
    result = solver.solve(arc_task)
    
    click.echo(f"Task: {result.task_id}")
    click.echo(f"Primary: {result.primary_transformation}")
    click.echo(f"Confidence: {result.confidences[0]:.3f}")
    click.echo(f"Time: {result.processing_time:.3f}s")
    click.echo(f"Trajectory: {result.trajectory}")


@cli.command()
@click.option('--dataset', '-d', default='training', help='Dataset split')
@click.option('--limit', '-l', default=None, type=int, help='Limit number of tasks')
def evaluate(dataset, limit):
    """Evaluate on ARC dataset."""
    from src.solver.pipeline import ARCSolver
    from src.utils.arc_loader import load_dataset
    
    solver = ARCSolver()
    tasks = load_dataset(dataset, limit=limit)
    
    results = solver.evaluate(tasks)
    
    click.echo(f"Accuracy: {results['accuracy']*100:.1f}%")
    click.echo(f"Correct: {results['correct']}/{results['total']}")


@cli.command()
@click.option('--corpus', '-c', help='Path to solved tasks for training')
def train(corpus):
    """Train transformation network from solved tasks."""
    from src.patterns.transform_network import TransformationNetwork, learn_from_arc_solutions
    from src.utils.arc_loader import load_solutions
    
    network = TransformationNetwork()
    solutions = load_solutions(corpus)
    learn_from_arc_solutions(network, solutions)
    
    network.save(Path('data/networks/transform_network.json'))
    
    click.echo(f"Trained on {network.observations} observations")
    click.echo(f"Learned {network.pattern_count} patterns")


@cli.command()
def analyze_coverage():
    """Analyze primitive coverage on ARC training set."""
    # ...


if __name__ == '__main__':
    cli()
```

---

## PART 8: KEY DIFFERENCES FROM GSE

### 8.1 What Transfers Directly

| GSE Component | Transfers? | Notes |
|---------------|------------|-------|
| HDC operations (bind, bundle, permute) | ✅ Yes | Domain-agnostic |
| Sparse ternary vectors | ✅ Yes | Same representation |
| Hadamard basis construction | ✅ Yes | Same math |
| Merkle cache | ✅ Yes | Same verification |
| K-line memory | ✅ Yes | Same pattern storage |
| Co-occurrence matrix | ✅ Yes | Change primitives |
| Hebbian learning | ✅ Yes | Same principle |
| Collision handling | ✅ Yes | Change agents |

### 8.2 What Needs Adaptation

| GSE Component | ARC Equivalent | Changes |
|---------------|----------------|---------|
| 62 semantic primitives | 36 transformation primitives | Complete replacement |
| Word decomposition | Delta encoding | Different structure |
| Sentence composition | Grid encoding | Multi-lens architecture |
| Discourse relations | Training pair relations | Different domain |
| Text/paragraph scales | Puzzle/pair scales | Different hierarchy |

### 8.3 What's New for ARC

| Component | Purpose | No GSE Equivalent |
|-----------|---------|-------------------|
| Multi-lens encoding | Orthogonal views of grid | GSE has one encoding |
| Lens discrimination | Identify informative channels | New |
| Transformation application | Execute primitives on grids | GSE is encoding-only |
| Physics priors | Core knowledge weighting | New domain |
| Three-attempt strategy | ARC submission format | New |

---

## PART 9: CRITICAL IMPLEMENTATION NOTES

### 9.1 From GSE Lessons Learned

1. **Primitive granularity matters**: GSE's 62 primitives are well-balanced. Start with 36 for ARC and expand if coverage is insufficient.

2. **Hebbian learning is surprisingly effective**: GSE trained in <1 minute with 2,324 observations. Expect similar for ARC.

3. **Antonymy is architecturally important**: GSE's love/hate = -0.27 result shows the system captures nuance. Ensure ARC primitives have meaningful oppositions (SCALE/FIT, COPY/DELETE).

4. **The cascade architecture is key**: GSE's constraint cascade (text→paragraph→sentence→word) reduced problem space before expensive computation. Apply same principle: puzzle→pair→grid→pixel.

### 9.2 Debugging Strategy

```python
# Add verbose mode to solver
class ARCSolver:
    def __init__(self, verbose: bool = False):
        self.verbose = verbose
    
    def _log(self, msg):
        if self.verbose:
            print(f"[ARC] {msg}")
    
    def solve(self, task):
        self._log(f"Processing task {task.task_id}")
        self._log(f"Training pairs: {len(task.training_pairs)}")
        
        # After encoding
        self._log(f"Discriminative lenses: {encodings[0][0].discriminative_lenses}")
        self._log(f"Flat lenses: {encodings[0][0].flat_lenses}")
        
        # After candidate generation
        self._log(f"Generated {len(candidates)} candidates")
        
        # After propagation
        self._log(f"Survivors: {len(prop_result.survivors)}")
        self._log(f"Elimination: {prop_result.elimination_per_example}")
        self._log(f"Trajectory: {prop_result.confidence_trajectory}")
```

### 9.3 Common Failure Modes

| Failure | Symptom | Fix |
|---------|---------|-----|
| All lenses flat | No discrimination | Add more pattern templates |
| No survivors | Over-aggressive filtering | Lower VERIFICATION_THRESHOLD |
| Wrong primitive | High confidence, wrong answer | Check delta encoding |
| Parameter inference fails | Right primitive, wrong params | Improve parameter generation |
| Composition needed | Single primitive insufficient | Add composition search |

---

## SUMMARY: QUICK START

```bash
# 1. Set up project
cd /Users/rohanvinaik/ARC
python -m venv venv
source venv/bin/activate
pip install -r requirements.txt

# 2. Copy GSE foundations
cp /Users/rohanvinaik/gse/gse/vectors.py src/vectors.py
cp /Users/rohanvinaik/gse/gse/cache/merkle.py src/cache/merkle.py
cp /Users/rohanvinaik/gse/gse/patterns/klines.py src/patterns/klines.py
# (Update imports in copied files)

# 3. Download ARC dataset
python scripts/download_arc.py

# 4. Generate basis
python scripts/generate_basis.py

# 5. Run tests
pytest tests/

# 6. Evaluate
python cli.py evaluate --dataset training --limit 100
```

---

**Document Version**: 1.0  
**Based on**: GSE v3.1, ARC Architecture v3.0  
**Target**: 85%+ accuracy on ARC-AGI  

---

*"ARC puzzles are frozen constraint fields. With appropriate encoding, three examples should reduce millions of candidate transformations to a handful."*

## Related Concepts

- [[ARC-2 Solver]] — ARC benchmark solver implementation
- [[Geometric Semantic Encoding]] — Source architecture adapted for ARC
- [[Orthogonal Ternary Projection]] — Ternary encoding foundations
