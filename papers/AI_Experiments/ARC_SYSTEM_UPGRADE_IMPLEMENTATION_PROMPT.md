---
tags: [paper, reference]
type: reference
stream: constraint-otp
concepts: [ARC-2 Solver, Society of Mind, Negative Learning, Multi-Scale Lens Architecture]
---

# ARC System Architecture Upgrade Implementation Prompt

## Overview

You are implementing a major architectural upgrade to an ARC (Abstraction and Reasoning Corpus) solver system. This upgrade restructures the learning networks from a flat architecture to a hierarchical, cognitively-inspired system based on Minsky's Society of Mind and Winston's narrative intelligence.

**Codebase Location**: `/Users/rohanvinaik/ARC`

**Reference Documentation**:
- `/Users/rohanvinaik/rohan-vinaik.github.io/papers/AI_Experiments/VIP/ARC_SYSTEM_WALKTHROUGH_v2.0.md`

---

## Theoretical Foundation

### Core Principles

1. **Hierarchical Processing**: ARC tasks have inherent hierarchy (pixel → motif → figure → grid). The learning architecture must mirror this.

2. **Negative Learning**: Intelligence requires knowing what NOT to do. The system must learn from failures, not just successes.

3. **Narrative Coherence**: Problem-solving follows story patterns. Perception leads to interpretation leads to action leads to verification.

4. **Multi-Scale Scope**: Different transformations operate at different scales. The system must learn cross-scale traversal patterns.

5. **Core Physics**: Objects have cohesion, persistence, and interact through contact. These are soft constraints on valid transformations.

---

## Implementation Tasks

### Phase 1: Foundation - Tiered Primitive System

#### 1.1 Create Perception Primitives (Tier 0)

**File**: `src/transformation/perception_primitives.py` (NEW)

Create read-only primitives that analyze but don't transform:

```python
"""
Tier 0: Perception Primitives

These analyze the grid and produce structured interpretations.
They are read-only - they don't modify the grid.
"""

from dataclasses import dataclass, field
from typing import List, Dict, Set, Tuple, Optional
from enum import Enum
import numpy as np

class SymmetryType(Enum):
    HORIZONTAL = "horizontal"
    VERTICAL = "vertical"
    DIAGONAL_MAIN = "diagonal_main"
    DIAGONAL_ANTI = "diagonal_anti"
    POINT = "point"
    NONE = "none"

@dataclass
class DetectedObject:
    """A detected object/figure in the grid."""
    id: str
    pixels: Set[Tuple[int, int]]
    color: int  # Dominant color
    bounding_box: Tuple[int, int, int, int]  # (r_min, c_min, r_max, c_max)
    centroid: Tuple[float, float]
    area: int
    perimeter: int
    is_noise: bool = False

@dataclass
class ContainmentRelation:
    """Describes containment between objects."""
    container: str  # Object ID
    contained: List[str]  # Object IDs contained within
    depth: int  # Nesting depth

@dataclass
class PerceptualInterpretationRecord:
    """Complete perceptual analysis of a grid."""
    # Object-level
    objects: List[DetectedObject] = field(default_factory=list)
    containment: List[ContainmentRelation] = field(default_factory=list)

    # Symmetry
    symmetry_type: SymmetryType = SymmetryType.NONE
    symmetry_axis: Optional[float] = None
    symmetry_confidence: float = 0.0

    # Noise
    noise_mask: Optional[np.ndarray] = None
    noise_ratio: float = 0.0

    # Gestalt
    figure_ground_ratio: float = 0.0
    quadrant_distribution: Dict[str, float] = field(default_factory=dict)
    dominant_axis: Optional[str] = None

    # Meta
    confidence: float = 0.0

# Implement these perception primitives:
def detect_objects(grid: np.ndarray, connectivity: int = 4) -> List[DetectedObject]:
    """Segment grid into distinct objects using connected components."""
    pass

def detect_containment(objects: List[DetectedObject]) -> List[ContainmentRelation]:
    """Identify which objects contain other objects."""
    pass

def detect_symmetry(grid: np.ndarray) -> Tuple[SymmetryType, float, float]:
    """Detect symmetry type, axis, and confidence."""
    pass

def detect_noise(grid: np.ndarray, objects: List[DetectedObject]) -> Tuple[np.ndarray, float]:
    """Identify noise pixels (isolated, non-structural)."""
    pass

def detect_periodicity(grid: np.ndarray) -> Tuple[Optional[Tuple[int, int]], float]:
    """Detect repeating tile pattern and its period."""
    pass

def detect_correspondence(grid1: np.ndarray, grid2: np.ndarray,
                          objects1: List[DetectedObject],
                          objects2: List[DetectedObject]) -> Dict[str, str]:
    """Match objects between two grids (for cross-pair analysis)."""
    pass

def build_pir(grid: np.ndarray) -> PerceptualInterpretationRecord:
    """Build complete Perceptual Interpretation Record."""
    objects = detect_objects(grid)
    containment = detect_containment(objects)
    symmetry_type, symmetry_axis, symmetry_conf = detect_symmetry(grid)
    noise_mask, noise_ratio = detect_noise(grid, objects)

    return PerceptualInterpretationRecord(
        objects=objects,
        containment=containment,
        symmetry_type=symmetry_type,
        symmetry_axis=symmetry_axis,
        symmetry_confidence=symmetry_conf,
        noise_mask=noise_mask,
        noise_ratio=noise_ratio,
        # ... compute remaining fields
    )
```

#### 1.2 Create Primitive Tier Registry

**File**: `src/transformation/primitive_tiers.py` (NEW)

```python
"""
Multi-Tier Primitive System

Tier 0: Perception (read-only analysis)
Tier 1: Atomic (single discrete transformation)
Tier 2: Compound (frequently-occurring sequences)
Tier 3: Narrative (story-level patterns)
"""

from enum import Enum
from typing import List, Dict, Callable, Any
from dataclasses import dataclass

class PrimitiveTier(Enum):
    PERCEPTION = 0   # Read-only, produces PIR
    ATOMIC = 1       # Single transformation
    COMPOUND = 2     # Multi-step sequence
    NARRATIVE = 3    # Story pattern

@dataclass
class TieredPrimitive:
    name: str
    tier: PrimitiveTier
    function: Callable
    expands_to: List[str] = None  # For Tier 2/3, the atomic sequence
    requires_pir: bool = False    # Does this need perceptual context?
    physics_constraints: List[str] = None  # Which physics rules apply

class PrimitiveTierRegistry:
    """Registry organizing primitives by tier."""

    def __init__(self):
        self.primitives: Dict[str, TieredPrimitive] = {}
        self.by_tier: Dict[PrimitiveTier, List[str]] = {
            tier: [] for tier in PrimitiveTier
        }

    def register(self, primitive: TieredPrimitive):
        self.primitives[primitive.name] = primitive
        self.by_tier[primitive.tier].append(primitive.name)

    def expand_to_atomic(self, name: str, pir: 'PerceptualInterpretationRecord' = None) -> List[str]:
        """Expand a higher-tier primitive to atomic sequence."""
        prim = self.primitives.get(name)
        if not prim:
            return [name]  # Unknown, treat as atomic

        if prim.tier == PrimitiveTier.ATOMIC:
            return [name]

        if prim.expands_to:
            # Recursively expand
            result = []
            for sub_prim in prim.expands_to:
                result.extend(self.expand_to_atomic(sub_prim, pir))
            return result

        return [name]

    def get_tier(self, name: str) -> PrimitiveTier:
        prim = self.primitives.get(name)
        return prim.tier if prim else PrimitiveTier.ATOMIC

# Initialize with standard primitives
def build_tier_registry() -> PrimitiveTierRegistry:
    registry = PrimitiveTierRegistry()

    # Tier 0: Perception
    registry.register(TieredPrimitive(
        name="DETECT_OBJECTS",
        tier=PrimitiveTier.PERCEPTION,
        function=detect_objects
    ))
    # ... register all perception primitives

    # Tier 1: Atomic (from existing DSL)
    # Import and register all existing primitives as ATOMIC

    # Tier 2: Compound
    registry.register(TieredPrimitive(
        name="FILL_INTERIOR",
        tier=PrimitiveTier.COMPOUND,
        function=None,
        expands_to=["DETECT_CONTAINMENT", "IDENTIFY_INNER", "FILL"],
        requires_pir=True
    ))

    registry.register(TieredPrimitive(
        name="COMPLETE_SYMMETRY",
        tier=PrimitiveTier.COMPOUND,
        function=None,
        expands_to=["DETECT_SYMMETRY", "IDENTIFY_MISSING", "MIRROR", "OVERLAY"],
        requires_pir=True
    ))

    registry.register(TieredPrimitive(
        name="DENOISE",
        tier=PrimitiveTier.COMPOUND,
        function=None,
        expands_to=["DETECT_NOISE", "DELETE_NOISE", "FILL_BACKGROUND"],
        requires_pir=True
    ))

    return registry
```

---

### Phase 2: Tiered Network Architecture

#### 2.1 Create Network Tier Structure

**File**: `src/learning/network_tiers.py` (NEW)

```python
"""
Tiered Network Architecture

Tier A: Reactive Networks (fast, pattern-matching)
Tier B: Sequential Networks (temporal, within-decomposition)
Tier C: Structural Networks (memory, cross-decomposition)
Tier D: Orchestration Networks (meta, multi-decomposition)
"""

from abc import ABC, abstractmethod
from enum import Enum
from typing import Dict, List, Any, Optional
from dataclasses import dataclass

class NetworkTier(Enum):
    REACTIVE = "A"      # O(1) responses
    SEQUENTIAL = "B"    # Temporal patterns
    STRUCTURAL = "C"    # Cross-task memory
    ORCHESTRATION = "D" # Meta-coordination

class LearningNetwork(ABC):
    """Base class for all learning networks."""

    tier: NetworkTier

    @abstractmethod
    def query(self, context: Dict[str, Any]) -> Any:
        """Query the network for guidance."""
        pass

    @abstractmethod
    def learn(self, experience: Dict[str, Any], success: bool):
        """Update the network from experience."""
        pass

    @abstractmethod
    def save(self, path: str):
        """Persist network state."""
        pass

    @abstractmethod
    def load(self, path: str):
        """Load network state."""
        pass

class NetworkOrchestrator:
    """Coordinates all learning networks by tier."""

    def __init__(self):
        self.networks: Dict[str, LearningNetwork] = {}
        self.by_tier: Dict[NetworkTier, List[str]] = {
            tier: [] for tier in NetworkTier
        }

    def register(self, name: str, network: LearningNetwork):
        self.networks[name] = network
        self.by_tier[network.tier].append(name)

    def query_tier(self, tier: NetworkTier, context: Dict[str, Any]) -> Dict[str, Any]:
        """Query all networks in a tier, aggregate results."""
        results = {}
        for name in self.by_tier[tier]:
            results[name] = self.networks[name].query(context)
        return results

    def learn_all(self, experience: Dict[str, Any], success: bool):
        """Propagate learning to all relevant networks."""
        for network in self.networks.values():
            network.learn(experience, success)
```

#### 2.2 Implement Censor Network (Tier A - Reactive)

**File**: `src/learning/censor_network.py` (NEW)

```python
"""
Censor Network - Negative Learning

Learns what NOT to do based on failures.
Implements Minsky's censors and suppressors.

Types of censors:
1. Perceptual: "If perception X, don't try primitive Y"
2. Sequential: "After primitive X, don't try primitive Y"
3. Outcome: "For archetype X, primitive Y never works"
"""

import json
import logging
from typing import Dict, List, Tuple, Optional, Set
from dataclasses import dataclass, field
from pathlib import Path
import numpy as np

from src.learning.network_tiers import LearningNetwork, NetworkTier
from src.encoding.scale_context import Scale, Lens, ScaleContext

logger = logging.getLogger(__name__)

@dataclass
class CensorEntry:
    """A learned suppression rule."""
    key: Tuple[str, ...]  # Context key
    primitive: str        # Primitive to suppress
    strength: float       # Suppression strength [0, 1]
    evidence: int         # Number of failures supporting this
    last_updated: int     # Training step when last updated

class CensorNetwork(LearningNetwork):
    """
    Learns negative associations - what NOT to try.

    Provides O(1) lookup for suppression weights.
    Implements three censor types: perceptual, sequential, outcome.
    """

    tier = NetworkTier.REACTIVE

    # Thresholds
    ACTIVATION_THRESHOLD = 3      # Failures before censor activates
    MAX_STRENGTH = 0.95           # Maximum suppression (never 100%)
    DECAY_RATE = 0.99             # Strength decay per epoch
    GENERALIZATION_THRESHOLD = 5  # Failures before generalizing

    def __init__(self, data_path: str = "data/censor_network.json"):
        self.data_path = data_path
        self.training_step = 0

        # Censor stores by type
        self.perceptual_censors: Dict[Tuple[str, str], CensorEntry] = {}
        self.sequential_censors: Dict[Tuple[str, str], CensorEntry] = {}
        self.outcome_censors: Dict[Tuple[str, str], CensorEntry] = {}

        # Generalized censors (abstract patterns)
        self.abstract_censors: Dict[Tuple[str, str], CensorEntry] = {}

        self.load(data_path)

    def query(self, context: Dict[str, Any]) -> Dict[str, float]:
        """
        Get suppression weights for candidate primitives.

        Args:
            context: {
                'candidates': List[str],           # Primitives to score
                'pir': PerceptualInterpretationRecord,  # Current perception
                'last_primitive': Optional[str],   # Previous primitive
                'archetype': Optional[str],        # Task archetype
                'scale': Scale,
                'lens': Lens
            }

        Returns:
            Dict mapping primitive → suppression weight [0, 1]
        """
        candidates = context.get('candidates', [])
        suppressions = {c: 0.0 for c in candidates}

        pir = context.get('pir')
        last_prim = context.get('last_primitive')
        archetype = context.get('archetype')

        for candidate in candidates:
            total_suppression = 0.0

            # Apply perceptual censors
            if pir:
                perceptual_key = self._pir_to_key(pir)
                censor_key = (perceptual_key, candidate)
                if censor_key in self.perceptual_censors:
                    entry = self.perceptual_censors[censor_key]
                    if entry.evidence >= self.ACTIVATION_THRESHOLD:
                        total_suppression = max(total_suppression, entry.strength)

            # Apply sequential censors
            if last_prim:
                censor_key = (last_prim, candidate)
                if censor_key in self.sequential_censors:
                    entry = self.sequential_censors[censor_key]
                    if entry.evidence >= self.ACTIVATION_THRESHOLD:
                        total_suppression = max(total_suppression, entry.strength)

            # Apply outcome censors
            if archetype:
                censor_key = (archetype, candidate)
                if censor_key in self.outcome_censors:
                    entry = self.outcome_censors[censor_key]
                    if entry.evidence >= self.ACTIVATION_THRESHOLD:
                        total_suppression = max(total_suppression, entry.strength)

            # Apply abstract censors (generalized patterns)
            abstract_key = self._get_abstract_key(pir, candidate)
            if abstract_key in self.abstract_censors:
                entry = self.abstract_censors[abstract_key]
                if entry.evidence >= self.ACTIVATION_THRESHOLD:
                    total_suppression = max(total_suppression, entry.strength * 0.5)

            suppressions[candidate] = min(self.MAX_STRENGTH, total_suppression)

        return suppressions

    def learn(self, experience: Dict[str, Any], success: bool):
        """
        Learn from success or failure.

        On failure: Strengthen censors
        On success: Weaken censors (self-correction)
        """
        self.training_step += 1

        primitive = experience.get('primitive')
        pir = experience.get('pir')
        last_prim = experience.get('last_primitive')
        archetype = experience.get('archetype')

        if not primitive:
            return

        if not success:
            # Strengthen censors
            self._record_failure(primitive, pir, last_prim, archetype)
        else:
            # Weaken censors (what we thought wouldn't work, did)
            self._record_success(primitive, pir, last_prim, archetype)

    def _record_failure(self, primitive: str, pir, last_prim: str, archetype: str):
        """Record a failure, potentially creating/strengthening censors."""
        strength_increment = 0.1

        # Perceptual censor
        if pir:
            perceptual_key = self._pir_to_key(pir)
            censor_key = (perceptual_key, primitive)
            self._update_censor(self.perceptual_censors, censor_key,
                               primitive, strength_increment)

        # Sequential censor
        if last_prim:
            censor_key = (last_prim, primitive)
            self._update_censor(self.sequential_censors, censor_key,
                               primitive, strength_increment)

        # Outcome censor
        if archetype:
            censor_key = (archetype, primitive)
            self._update_censor(self.outcome_censors, censor_key,
                               primitive, strength_increment)

        # Check for generalization
        self._maybe_generalize(primitive, pir)

    def _record_success(self, primitive: str, pir, last_prim: str, archetype: str):
        """Record a success, weakening relevant censors."""
        decay_factor = 0.9  # Reduce strength by 10%

        if pir:
            perceptual_key = self._pir_to_key(pir)
            censor_key = (perceptual_key, primitive)
            if censor_key in self.perceptual_censors:
                self.perceptual_censors[censor_key].strength *= decay_factor

        if last_prim:
            censor_key = (last_prim, primitive)
            if censor_key in self.sequential_censors:
                self.sequential_censors[censor_key].strength *= decay_factor

        if archetype:
            censor_key = (archetype, primitive)
            if censor_key in self.outcome_censors:
                self.outcome_censors[censor_key].strength *= decay_factor

    def _update_censor(self, store: Dict, key: Tuple, primitive: str, increment: float):
        """Update or create a censor entry."""
        if key not in store:
            store[key] = CensorEntry(
                key=key,
                primitive=primitive,
                strength=increment,
                evidence=1,
                last_updated=self.training_step
            )
        else:
            entry = store[key]
            entry.strength = min(self.MAX_STRENGTH, entry.strength + increment)
            entry.evidence += 1
            entry.last_updated = self.training_step

    def _pir_to_key(self, pir) -> str:
        """Convert PIR to a hashable key for censor lookup."""
        # Create a signature based on key perceptual features
        features = []

        if hasattr(pir, 'symmetry_type') and pir.symmetry_type:
            features.append(f"sym:{pir.symmetry_type.value}")

        if hasattr(pir, 'containment') and pir.containment:
            features.append(f"contain:{len(pir.containment)}")

        if hasattr(pir, 'noise_ratio') and pir.noise_ratio > 0.1:
            features.append("noisy")

        if hasattr(pir, 'objects'):
            features.append(f"obj:{len(pir.objects)}")

        return "|".join(sorted(features)) if features else "generic"

    def _get_abstract_key(self, pir, primitive: str) -> Tuple[str, str]:
        """Get abstract/generalized key for a primitive."""
        # Abstract the primitive to its category
        categories = {
            'FILL': 'fill_ops', 'RECOLOR': 'color_ops', 'SWAP': 'color_ops',
            'HMIRROR': 'mirror_ops', 'VMIRROR': 'mirror_ops', 'DMIRROR': 'mirror_ops',
            'ROT90': 'rotate_ops', 'ROT180': 'rotate_ops', 'ROT270': 'rotate_ops',
            'UPSCALE': 'scale_ops', 'DOWNSCALE': 'scale_ops',
            'MOVE': 'move_ops', 'TRANSLATE': 'move_ops',
        }

        prim_upper = primitive.upper()
        category = 'other'
        for key, cat in categories.items():
            if key in prim_upper:
                category = cat
                break

        pir_abstract = "no_perception"
        if pir:
            if hasattr(pir, 'containment') and pir.containment:
                pir_abstract = "has_containment"
            elif hasattr(pir, 'symmetry_type') and pir.symmetry_type.value != "none":
                pir_abstract = "has_symmetry"
            elif hasattr(pir, 'objects') and len(pir.objects) > 3:
                pir_abstract = "multi_object"

        return (pir_abstract, category)

    def _maybe_generalize(self, primitive: str, pir):
        """Check if we should generalize specific censors to abstract ones."""
        # Count failures for this primitive across different PIRs
        primitive_failures = sum(
            1 for entry in self.perceptual_censors.values()
            if entry.primitive == primitive and entry.evidence >= 2
        )

        if primitive_failures >= self.GENERALIZATION_THRESHOLD:
            # Generalize to abstract censor
            abstract_key = self._get_abstract_key(pir, primitive)
            self._update_censor(self.abstract_censors, abstract_key, primitive, 0.05)
            logger.info(f"Generalized censor: {abstract_key} -> {primitive}")

    def apply_suppression(self, candidates: List[Tuple[str, float]],
                          context: Dict[str, Any]) -> List[Tuple[str, float]]:
        """
        Apply suppression to candidate scores.

        Args:
            candidates: List of (primitive, score) tuples
            context: Query context

        Returns:
            Re-scored candidates with suppression applied
        """
        suppressions = self.query(context)

        result = []
        for primitive, score in candidates:
            suppression = suppressions.get(primitive, 0.0)
            adjusted_score = score * (1.0 - suppression)
            result.append((primitive, adjusted_score))

        # Filter out heavily suppressed candidates
        threshold = 0.01
        result = [(p, s) for p, s in result if s > threshold]

        return sorted(result, key=lambda x: -x[1])

    def get_statistics(self) -> Dict[str, Any]:
        """Get censor network statistics."""
        return {
            "perceptual_censors": len(self.perceptual_censors),
            "sequential_censors": len(self.sequential_censors),
            "outcome_censors": len(self.outcome_censors),
            "abstract_censors": len(self.abstract_censors),
            "training_step": self.training_step,
            "active_perceptual": sum(
                1 for e in self.perceptual_censors.values()
                if e.evidence >= self.ACTIVATION_THRESHOLD
            ),
            "active_sequential": sum(
                1 for e in self.sequential_censors.values()
                if e.evidence >= self.ACTIVATION_THRESHOLD
            ),
        }

    def save(self, path: str = None):
        """Persist censor network to disk."""
        path = path or self.data_path
        Path(path).parent.mkdir(parents=True, exist_ok=True)

        data = {
            "training_step": self.training_step,
            "perceptual": {
                f"{k[0]}|{k[1]}": {
                    "strength": e.strength,
                    "evidence": e.evidence,
                    "last_updated": e.last_updated
                }
                for k, e in self.perceptual_censors.items()
            },
            "sequential": {
                f"{k[0]}|{k[1]}": {
                    "strength": e.strength,
                    "evidence": e.evidence,
                    "last_updated": e.last_updated
                }
                for k, e in self.sequential_censors.items()
            },
            "outcome": {
                f"{k[0]}|{k[1]}": {
                    "strength": e.strength,
                    "evidence": e.evidence,
                    "last_updated": e.last_updated
                }
                for k, e in self.outcome_censors.items()
            },
            "abstract": {
                f"{k[0]}|{k[1]}": {
                    "strength": e.strength,
                    "evidence": e.evidence,
                    "last_updated": e.last_updated
                }
                for k, e in self.abstract_censors.items()
            }
        }

        with open(path, 'w') as f:
            json.dump(data, f, indent=2)

    def load(self, path: str = None):
        """Load censor network from disk."""
        path = path or self.data_path
        if not Path(path).exists():
            return

        with open(path, 'r') as f:
            data = json.load(f)

        self.training_step = data.get("training_step", 0)

        # Load each censor type
        for key_str, entry_data in data.get("perceptual", {}).items():
            parts = key_str.split("|")
            if len(parts) == 2:
                key = (parts[0], parts[1])
                self.perceptual_censors[key] = CensorEntry(
                    key=key,
                    primitive=parts[1],
                    strength=entry_data["strength"],
                    evidence=entry_data["evidence"],
                    last_updated=entry_data.get("last_updated", 0)
                )

        # Similarly for sequential, outcome, abstract...
        logger.info(f"Loaded censor network: {self.get_statistics()}")
```

#### 2.3 Implement Story Network (Tier D - Orchestration)

**File**: `src/learning/story_network.py` (NEW)

```python
"""
Story Network - Narrative Intelligence

Implements Winston's insight that intelligence requires narrative coherence.
Maps perceptual signatures to transformation narratives ("stories").

A story is:
1. A trigger condition (perceptual pattern)
2. A plot (sequence of abstract actions)
3. Variations (alternative implementations)
4. Anti-patterns (what to avoid)
"""

import json
import logging
from typing import Dict, List, Tuple, Optional, Any
from dataclasses import dataclass, field
from pathlib import Path
from enum import Enum
import numpy as np

from src.learning.network_tiers import LearningNetwork, NetworkTier
from src.vectors import SparseVector, cosine_similarity, bundle

logger = logging.getLogger(__name__)

class StoryPhase(Enum):
    PERCEIVE = "perceive"
    IDENTIFY = "identify"
    TRANSFORM = "transform"
    VERIFY = "verify"

@dataclass
class StoryStep:
    """A single step in a story plot."""
    phase: StoryPhase
    action: str  # Abstract action name
    bindings: Dict[str, str] = field(default_factory=dict)  # Parameter bindings

@dataclass
class StoryTemplate:
    """A reusable story pattern."""
    name: str
    description: str

    # Trigger conditions (when does this story apply?)
    trigger_features: Dict[str, Any]  # Perceptual features that activate this story
    trigger_vector: Optional[SparseVector] = None  # HDC encoding of trigger

    # The plot
    plot: List[StoryStep] = field(default_factory=list)

    # Variations
    variations: List[str] = field(default_factory=list)

    # Anti-patterns (feed into Censor Network)
    anti_patterns: List[str] = field(default_factory=list)

    # Statistics
    success_count: int = 0
    failure_count: int = 0

    @property
    def success_rate(self) -> float:
        total = self.success_count + self.failure_count
        return self.success_count / total if total > 0 else 0.5

@dataclass
class StoryInstance:
    """A story template bound to a specific task."""
    template: StoryTemplate
    bindings: Dict[str, Any]  # Concrete values for abstract references
    confidence: float

    def get_decomposition_hint(self) -> List[str]:
        """Convert story to primitive hints."""
        hints = []
        for step in self.template.plot:
            if step.phase == StoryPhase.TRANSFORM:
                # Map abstract action to concrete primitive
                concrete = self.bindings.get(step.action, step.action)
                hints.append(concrete)
        return hints

class StoryNetwork(LearningNetwork):
    """
    Maps perceptual patterns to transformation narratives.

    Provides top-down guidance for search based on recognized patterns.
    """

    tier = NetworkTier.ORCHESTRATION

    def __init__(self, basis=None, data_path: str = "data/story_network.json"):
        self.basis = basis
        self.data_path = data_path

        self.stories: Dict[str, StoryTemplate] = {}
        self.story_vectors: Dict[str, SparseVector] = {}

        # Initialize with built-in story templates
        self._init_builtin_stories()

        # Load learned stories
        self.load(data_path)

    def _init_builtin_stories(self):
        """Initialize built-in story templates."""

        # Story 1: Containment Fill
        self.stories["containment_fill"] = StoryTemplate(
            name="containment_fill",
            description="Fill interior of contained regions",
            trigger_features={
                "has_containment": True,
                "containment_depth": ">0"
            },
            plot=[
                StoryStep(StoryPhase.PERCEIVE, "DETECT_CONTAINMENT"),
                StoryStep(StoryPhase.IDENTIFY, "inner_region"),
                StoryStep(StoryPhase.TRANSFORM, "FILL_INTERIOR"),
                StoryStep(StoryPhase.VERIFY, "containment_preserved")
            ],
            variations=["fill_dominant_color", "fill_new_color", "fill_boundary_color"],
            anti_patterns=["FILL_EXTERIOR", "DELETE_BOUNDARY"]
        )

        # Story 2: Symmetry Completion
        self.stories["symmetry_completion"] = StoryTemplate(
            name="symmetry_completion",
            description="Complete partial symmetry",
            trigger_features={
                "has_partial_symmetry": True,
                "symmetry_confidence": ">0.6"
            },
            plot=[
                StoryStep(StoryPhase.PERCEIVE, "DETECT_SYMMETRY"),
                StoryStep(StoryPhase.IDENTIFY, "missing_region"),
                StoryStep(StoryPhase.TRANSFORM, "MIRROR_AND_OVERLAY"),
                StoryStep(StoryPhase.VERIFY, "symmetry_complete")
            ],
            variations=["horizontal", "vertical", "diagonal", "point"],
            anti_patterns=["BREAK_SYMMETRY", "ASYMMETRIC_FILL"]
        )

        # Story 3: Noise Removal
        self.stories["noise_removal"] = StoryTemplate(
            name="noise_removal",
            description="Remove noise to reveal underlying pattern",
            trigger_features={
                "noise_ratio": ">0.1",
                "has_structure": True
            },
            plot=[
                StoryStep(StoryPhase.PERCEIVE, "DETECT_NOISE"),
                StoryStep(StoryPhase.IDENTIFY, "noise_pixels"),
                StoryStep(StoryPhase.TRANSFORM, "REMOVE_NOISE"),
                StoryStep(StoryPhase.VERIFY, "structure_preserved")
            ],
            variations=["delete_noise", "recolor_to_background", "smooth"],
            anti_patterns=["AMPLIFY_NOISE", "TRANSFORM_NOISE_AS_SIGNAL"]
        )

        # Story 4: Pattern Propagation
        self.stories["pattern_propagation"] = StoryTemplate(
            name="pattern_propagation",
            description="Propagate a pattern across the grid",
            trigger_features={
                "has_periodicity": True,
                "incomplete_tiling": True
            },
            plot=[
                StoryStep(StoryPhase.PERCEIVE, "DETECT_PERIODICITY"),
                StoryStep(StoryPhase.IDENTIFY, "base_tile"),
                StoryStep(StoryPhase.TRANSFORM, "TILE_GRID"),
                StoryStep(StoryPhase.VERIFY, "complete_tiling")
            ],
            variations=["horizontal_tile", "vertical_tile", "both"],
            anti_patterns=["BREAK_PERIODICITY", "PARTIAL_TILE"]
        )

        # Story 5: Object Transformation
        self.stories["object_transform"] = StoryTemplate(
            name="object_transform",
            description="Apply transformation to detected objects",
            trigger_features={
                "object_count": ">1",
                "objects_similar": True
            },
            plot=[
                StoryStep(StoryPhase.PERCEIVE, "DETECT_OBJECTS"),
                StoryStep(StoryPhase.IDENTIFY, "transformation_pattern"),
                StoryStep(StoryPhase.TRANSFORM, "APPLY_TO_OBJECTS"),
                StoryStep(StoryPhase.VERIFY, "objects_transformed")
            ],
            variations=["recolor_all", "move_all", "resize_all", "rotate_all"],
            anti_patterns=["MERGE_OBJECTS", "DELETE_OBJECTS"]
        )

        # Story 6: Boundary Tracing
        self.stories["boundary_trace"] = StoryTemplate(
            name="boundary_trace",
            description="Trace or modify object boundaries",
            trigger_features={
                "has_objects": True,
                "boundary_focus": True
            },
            plot=[
                StoryStep(StoryPhase.PERCEIVE, "DETECT_BOUNDARIES"),
                StoryStep(StoryPhase.IDENTIFY, "boundary_pixels"),
                StoryStep(StoryPhase.TRANSFORM, "MODIFY_BOUNDARY"),
                StoryStep(StoryPhase.VERIFY, "boundary_modified")
            ],
            variations=["thicken", "thin", "recolor_boundary", "extract_boundary"],
            anti_patterns=["FILL_OVER_BOUNDARY", "BREAK_BOUNDARY"]
        )

    def query(self, context: Dict[str, Any]) -> List[StoryInstance]:
        """
        Find stories that match the current perceptual context.

        Args:
            context: {
                'pir': PerceptualInterpretationRecord,
                'delta': DeltaEncoding,
                'task_id': str
            }

        Returns:
            List of StoryInstance, sorted by confidence
        """
        pir = context.get('pir')
        delta = context.get('delta')

        if not pir:
            return []

        candidates = []

        for name, story in self.stories.items():
            # Check trigger match
            trigger_score = self._evaluate_trigger(story, pir)

            if trigger_score < 0.3:
                continue

            # Check delta alignment (if available)
            delta_score = 0.5
            if delta and story.trigger_vector:
                delta_score = cosine_similarity(
                    delta.unified_delta,
                    story.trigger_vector
                )

            # Combine scores
            confidence = trigger_score * 0.6 + delta_score * 0.4

            # Boost by historical success
            confidence *= (0.5 + 0.5 * story.success_rate)

            # Create instance with bindings
            bindings = self._create_bindings(story, pir)

            candidates.append(StoryInstance(
                template=story,
                bindings=bindings,
                confidence=confidence
            ))

        # Sort by confidence
        candidates.sort(key=lambda x: -x.confidence)

        return candidates[:3]  # Return top 3 stories

    def _evaluate_trigger(self, story: StoryTemplate, pir) -> float:
        """Evaluate how well PIR matches story trigger."""
        score = 0.0
        checks = 0

        features = story.trigger_features

        if "has_containment" in features:
            checks += 1
            if hasattr(pir, 'containment') and pir.containment:
                score += 1.0

        if "has_partial_symmetry" in features:
            checks += 1
            if hasattr(pir, 'symmetry_confidence'):
                if 0.3 < pir.symmetry_confidence < 0.9:
                    score += 1.0

        if "noise_ratio" in features:
            checks += 1
            threshold_str = features["noise_ratio"]
            if threshold_str.startswith(">"):
                threshold = float(threshold_str[1:])
                if hasattr(pir, 'noise_ratio') and pir.noise_ratio > threshold:
                    score += 1.0

        if "object_count" in features:
            checks += 1
            threshold_str = features["object_count"]
            if threshold_str.startswith(">"):
                threshold = int(threshold_str[1:])
                if hasattr(pir, 'objects') and len(pir.objects) > threshold:
                    score += 1.0

        if "has_periodicity" in features:
            checks += 1
            # Check for periodicity in PIR
            if hasattr(pir, 'periodicity') and pir.periodicity:
                score += 1.0

        return score / max(1, checks)

    def _create_bindings(self, story: StoryTemplate, pir) -> Dict[str, Any]:
        """Create concrete bindings for story parameters."""
        bindings = {}

        # Bind based on PIR content
        if hasattr(pir, 'objects') and pir.objects:
            bindings['target_objects'] = pir.objects

        if hasattr(pir, 'symmetry_type'):
            bindings['symmetry_type'] = pir.symmetry_type.value

        if hasattr(pir, 'containment') and pir.containment:
            bindings['inner_regions'] = [c.contained for c in pir.containment]

        # Map abstract actions to concrete primitives based on variation
        for variation in story.variations:
            # Try to determine which variation applies
            pass  # Task-specific logic

        return bindings

    def learn(self, experience: Dict[str, Any], success: bool):
        """Learn from story application success/failure."""
        story_name = experience.get('story_name')
        if not story_name or story_name not in self.stories:
            return

        story = self.stories[story_name]

        if success:
            story.success_count += 1
            logger.debug(f"Story '{story_name}' succeeded (rate: {story.success_rate:.2f})")
        else:
            story.failure_count += 1
            logger.debug(f"Story '{story_name}' failed (rate: {story.success_rate:.2f})")

    def register_story(self, story: StoryTemplate):
        """Register a new story template (learned or user-defined)."""
        self.stories[story.name] = story
        logger.info(f"Registered story: {story.name}")

    def get_anti_patterns(self, story_name: str) -> List[str]:
        """Get anti-patterns for a story (feed to Censor Network)."""
        if story_name in self.stories:
            return self.stories[story_name].anti_patterns
        return []

    def save(self, path: str = None):
        """Save story network to disk."""
        path = path or self.data_path
        Path(path).parent.mkdir(parents=True, exist_ok=True)

        data = {
            "stories": {
                name: {
                    "name": s.name,
                    "description": s.description,
                    "trigger_features": s.trigger_features,
                    "plot": [
                        {"phase": step.phase.value, "action": step.action}
                        for step in s.plot
                    ],
                    "variations": s.variations,
                    "anti_patterns": s.anti_patterns,
                    "success_count": s.success_count,
                    "failure_count": s.failure_count
                }
                for name, s in self.stories.items()
            }
        }

        with open(path, 'w') as f:
            json.dump(data, f, indent=2)

    def load(self, path: str = None):
        """Load story network from disk."""
        path = path or self.data_path
        if not Path(path).exists():
            return

        with open(path, 'r') as f:
            data = json.load(f)

        for name, s_data in data.get("stories", {}).items():
            if name in self.stories:
                # Update statistics for existing stories
                self.stories[name].success_count = s_data.get("success_count", 0)
                self.stories[name].failure_count = s_data.get("failure_count", 0)
            else:
                # Load new story
                plot = [
                    StoryStep(
                        phase=StoryPhase(step["phase"]),
                        action=step["action"]
                    )
                    for step in s_data.get("plot", [])
                ]

                self.stories[name] = StoryTemplate(
                    name=s_data["name"],
                    description=s_data.get("description", ""),
                    trigger_features=s_data.get("trigger_features", {}),
                    plot=plot,
                    variations=s_data.get("variations", []),
                    anti_patterns=s_data.get("anti_patterns", []),
                    success_count=s_data.get("success_count", 0),
                    failure_count=s_data.get("failure_count", 0)
                )
```

#### 2.4 Implement Cross-Scale Sequence Network (Tier B - Sequential)

**File**: `src/learning/cross_scale_sequence.py` (NEW)

```python
"""
Cross-Scale Sequence Network

Learns Scale×Lens traversal patterns across decomposition steps.
Answers: "After operating at (Scale_A, Lens_A), which (Scale_B, Lens_B) comes next?"

This extends the existing scale_aware_sequence.py with explicit cross-scale learning.
"""

import numpy as np
import json
from typing import Dict, List, Tuple, Optional
from pathlib import Path
from dataclasses import dataclass

from src.learning.network_tiers import LearningNetwork, NetworkTier
from src.encoding.scale_context import Scale, Lens, ScaleContext

@dataclass
class CrossScaleTransition:
    """A learned transition between scale contexts."""
    from_scale: Scale
    from_lens: Lens
    to_scale: Scale
    to_lens: Lens
    count: int = 0

    @property
    def key(self) -> Tuple[str, str, str, str]:
        return (self.from_scale.value, self.from_lens.value,
                self.to_scale.value, self.to_lens.value)

class CrossScaleSequenceNetwork(LearningNetwork):
    """
    Learns cross-scale traversal patterns.

    Key insight: Different problem types have characteristic scale traversal patterns.
    - Containment problems: GLOBAL → REGIONAL → LOCAL → REGIONAL
    - Symmetry problems: GLOBAL → GLOBAL (stay at gestalt level)
    - Detail problems: LOCAL → LOCAL → LOCAL (stay granular)
    """

    tier = NetworkTier.SEQUENTIAL

    MIN_OBSERVATIONS = 3

    def __init__(self, data_path: str = "data/cross_scale_sequence.json"):
        self.data_path = data_path

        # Transition counts: (from_scale, from_lens, to_scale, to_lens) -> count
        self.transitions: Dict[Tuple[str, str, str, str], int] = {}

        # Primitive-conditioned transitions
        # (primitive, from_scale, from_lens) -> {(to_scale, to_lens): count}
        self.primitive_transitions: Dict[Tuple[str, str, str], Dict[Tuple[str, str], int]] = {}

        self.load(data_path)

    def query(self, context: Dict[str, Any]) -> List[Tuple[Scale, Lens, float]]:
        """
        Predict next Scale×Lens context.

        Args:
            context: {
                'current_scale': Scale,
                'current_lens': Lens,
                'last_primitive': Optional[str]
            }

        Returns:
            List of (Scale, Lens, probability) sorted by probability
        """
        current_scale = context.get('current_scale', Scale.GLOBAL)
        current_lens = context.get('current_lens', Lens.GESTALT)
        last_prim = context.get('last_primitive')

        # Try primitive-conditioned prediction first
        if last_prim:
            prim_key = (last_prim.lower(), current_scale.value, current_lens.value)
            if prim_key in self.primitive_transitions:
                trans = self.primitive_transitions[prim_key]
                total = sum(trans.values())
                if total >= self.MIN_OBSERVATIONS:
                    return self._normalize_transitions(trans, total)

        # Fall back to unconditional scale transitions
        predictions = {}
        for (fs, fl, ts, tl), count in self.transitions.items():
            if fs == current_scale.value and fl == current_lens.value:
                key = (ts, tl)
                predictions[key] = predictions.get(key, 0) + count

        total = sum(predictions.values())
        if total >= self.MIN_OBSERVATIONS:
            return self._normalize_transitions(predictions, total)

        # Fall back to uniform prior (stay at current scale)
        return [(current_scale, current_lens, 0.5)]

    def _normalize_transitions(self, trans: Dict, total: int) -> List[Tuple[Scale, Lens, float]]:
        """Normalize transition counts to probabilities."""
        results = []
        for (ts, tl), count in trans.items():
            prob = count / total
            results.append((Scale(ts), Lens(tl), prob))
        results.sort(key=lambda x: -x[2])
        return results

    def learn(self, experience: Dict[str, Any], success: bool):
        """Learn from a scale traversal."""
        if not success:
            return  # Only learn from successful traversals

        decomposition = experience.get('decomposition', [])
        scale_sequence = experience.get('scale_sequence', [])  # List of (Scale, Lens) per step

        if len(decomposition) != len(scale_sequence):
            return

        # Learn transitions
        for i in range(len(scale_sequence) - 1):
            from_scale, from_lens = scale_sequence[i]
            to_scale, to_lens = scale_sequence[i + 1]
            primitive = decomposition[i]

            # Unconditional transition
            trans_key = (from_scale.value, from_lens.value,
                        to_scale.value, to_lens.value)
            self.transitions[trans_key] = self.transitions.get(trans_key, 0) + 1

            # Primitive-conditioned transition
            prim_key = (primitive.lower(), from_scale.value, from_lens.value)
            if prim_key not in self.primitive_transitions:
                self.primitive_transitions[prim_key] = {}

            target_key = (to_scale.value, to_lens.value)
            self.primitive_transitions[prim_key][target_key] = \
                self.primitive_transitions[prim_key].get(target_key, 0) + 1

    def get_traversal_pattern(self, scale_sequence: List[Tuple[Scale, Lens]]) -> str:
        """Classify a scale traversal pattern."""
        if not scale_sequence:
            return "empty"

        scales = [s.value for s, _ in scale_sequence]

        # Check for common patterns
        if all(s == scales[0] for s in scales):
            return f"stable_{scales[0]}"

        if scales == sorted(scales, reverse=True):  # global → local
            return "top_down"

        if scales == sorted(scales):  # local → global
            return "bottom_up"

        if len(set(scales)) == 2:
            return "oscillating"

        return "mixed"

    def suggest_scale_for_archetype(self, archetype: str) -> Tuple[Scale, Lens]:
        """Suggest starting scale based on task archetype."""
        archetype_scales = {
            "symmetry": (Scale.GLOBAL, Lens.GESTALT),
            "containment": (Scale.REGIONAL, Lens.TOPOLOGY),
            "color_mapping": (Scale.GLOBAL, Lens.COLOR),
            "pattern_completion": (Scale.LOCAL, Lens.SHAPE),
            "object_manipulation": (Scale.REGIONAL, Lens.SHAPE),
            "scaling": (Scale.GLOBAL, Lens.GESTALT),
            "rotation": (Scale.GLOBAL, Lens.SHAPE),
        }

        return archetype_scales.get(archetype, (Scale.GLOBAL, Lens.GESTALT))

    def save(self, path: str = None):
        path = path or self.data_path
        Path(path).parent.mkdir(parents=True, exist_ok=True)

        data = {
            "transitions": {
                "|".join(k): v for k, v in self.transitions.items()
            },
            "primitive_transitions": {
                "|".join(k): {
                    "|".join(tk): tv for tk, tv in v.items()
                }
                for k, v in self.primitive_transitions.items()
            }
        }

        with open(path, 'w') as f:
            json.dump(data, f, indent=2)

    def load(self, path: str = None):
        path = path or self.data_path
        if not Path(path).exists():
            return

        with open(path, 'r') as f:
            data = json.load(f)

        for key_str, count in data.get("transitions", {}).items():
            parts = key_str.split("|")
            if len(parts) == 4:
                self.transitions[tuple(parts)] = count

        for key_str, trans in data.get("primitive_transitions", {}).items():
            parts = key_str.split("|")
            if len(parts) == 3:
                prim_key = tuple(parts)
                self.primitive_transitions[prim_key] = {}
                for target_str, count in trans.items():
                    target_parts = target_str.split("|")
                    if len(target_parts) == 2:
                        self.primitive_transitions[prim_key][tuple(target_parts)] = count
```

---

### Phase 3: Agency Architecture

#### 3.1 Implement Agency Structure

**File**: `src/learning/agencies.py` (NEW)

```python
"""
Agency Architecture

Implements Minsky's agency structure:
- Agencies are hierarchical groupings of related agents
- Each agency votes internally, then agencies negotiate
- Cross-agency communication through structured messages

Agencies:
1. Perceptual Agency (SEGMENT, DETECT, IDENTIFY)
2. Transformation Agency (Scale×Lens specialized)
3. Repair Agency (Fix, Color, Adjustment)
4. Meta Agency (Compass, Confidence, Backtrack)
"""

from abc import ABC, abstractmethod
from typing import Dict, List, Any, Optional, Tuple
from dataclasses import dataclass, field
from enum import Enum
import numpy as np

class AgencyType(Enum):
    PERCEPTUAL = "perceptual"
    TRANSFORMATION = "transformation"
    REPAIR = "repair"
    META = "meta"

@dataclass
class AgentVote:
    """A vote from an individual agent."""
    agent_name: str
    primitive: str
    confidence: float
    reasoning: str = ""

@dataclass
class AgencyMessage:
    """Cross-agency communication message."""
    sender: AgencyType
    message_type: str  # "interpretation", "request", "constraint"
    content: Dict[str, Any]
    priority: float = 0.5

@dataclass
class AgencyDecision:
    """Decision from an agency."""
    agency: AgencyType
    recommendations: List[Tuple[str, float]]  # (primitive, score)
    constraints: List[str]  # What NOT to do
    messages: List[AgencyMessage]  # Messages for other agencies

class Agent(ABC):
    """Base class for individual agents."""

    name: str
    agency: AgencyType

    @abstractmethod
    def vote(self, context: Dict[str, Any]) -> List[AgentVote]:
        """Cast votes for primitives."""
        pass

    @abstractmethod
    def receive_message(self, message: AgencyMessage):
        """Process a message from another agency."""
        pass

class Agency(ABC):
    """Base class for agencies."""

    agency_type: AgencyType

    def __init__(self):
        self.agents: Dict[str, Agent] = {}
        self.message_queue: List[AgencyMessage] = []

    def register_agent(self, agent: Agent):
        self.agents[agent.name] = agent

    def receive_message(self, message: AgencyMessage):
        self.message_queue.append(message)
        # Distribute to relevant agents
        for agent in self.agents.values():
            agent.receive_message(message)

    @abstractmethod
    def deliberate(self, context: Dict[str, Any]) -> AgencyDecision:
        """Internal deliberation among agents."""
        pass

# ==========================================
# PERCEPTUAL AGENCY
# ==========================================

class SegmentationAgent(Agent):
    """Agent for object segmentation."""
    name = "segmentation"
    agency = AgencyType.PERCEPTUAL

    def vote(self, context: Dict[str, Any]) -> List[AgentVote]:
        pir = context.get('pir')
        votes = []

        if pir and hasattr(pir, 'objects'):
            if len(pir.objects) > 1:
                votes.append(AgentVote(
                    agent_name=self.name,
                    primitive="SEGMENT_OBJECTS",
                    confidence=0.8,
                    reasoning=f"Found {len(pir.objects)} objects"
                ))

        return votes

    def receive_message(self, message: AgencyMessage):
        pass

class ContainmentAgent(Agent):
    """Agent for containment detection."""
    name = "containment"
    agency = AgencyType.PERCEPTUAL

    def vote(self, context: Dict[str, Any]) -> List[AgentVote]:
        pir = context.get('pir')
        votes = []

        if pir and hasattr(pir, 'containment') and pir.containment:
            depth = max(c.depth for c in pir.containment)
            votes.append(AgentVote(
                agent_name=self.name,
                primitive="DETECT_CONTAINMENT",
                confidence=0.9,
                reasoning=f"Containment depth {depth}"
            ))
            votes.append(AgentVote(
                agent_name=self.name,
                primitive="FILL_INTERIOR",
                confidence=0.7,
                reasoning="Containment suggests fill"
            ))

        return votes

    def receive_message(self, message: AgencyMessage):
        pass

class SymmetryAgent(Agent):
    """Agent for symmetry detection."""
    name = "symmetry"
    agency = AgencyType.PERCEPTUAL

    def vote(self, context: Dict[str, Any]) -> List[AgentVote]:
        pir = context.get('pir')
        votes = []

        if pir and hasattr(pir, 'symmetry_type'):
            if pir.symmetry_type.value != "none":
                votes.append(AgentVote(
                    agent_name=self.name,
                    primitive=f"{pir.symmetry_type.value.upper()}_MIRROR",
                    confidence=pir.symmetry_confidence,
                    reasoning=f"Detected {pir.symmetry_type.value} symmetry"
                ))

        return votes

    def receive_message(self, message: AgencyMessage):
        pass

class NoiseAgent(Agent):
    """Agent for noise detection."""
    name = "noise"
    agency = AgencyType.PERCEPTUAL

    def vote(self, context: Dict[str, Any]) -> List[AgentVote]:
        pir = context.get('pir')
        votes = []

        if pir and hasattr(pir, 'noise_ratio'):
            if pir.noise_ratio > 0.1:
                votes.append(AgentVote(
                    agent_name=self.name,
                    primitive="DENOISE",
                    confidence=min(0.9, pir.noise_ratio * 3),
                    reasoning=f"Noise ratio {pir.noise_ratio:.2f}"
                ))

        return votes

    def receive_message(self, message: AgencyMessage):
        pass

class PerceptualAgency(Agency):
    """Agency for perceptual interpretation."""

    agency_type = AgencyType.PERCEPTUAL

    def __init__(self):
        super().__init__()
        self.register_agent(SegmentationAgent())
        self.register_agent(ContainmentAgent())
        self.register_agent(SymmetryAgent())
        self.register_agent(NoiseAgent())

    def deliberate(self, context: Dict[str, Any]) -> AgencyDecision:
        """Aggregate votes from perceptual agents."""
        all_votes = []
        for agent in self.agents.values():
            all_votes.extend(agent.vote(context))

        # Aggregate by primitive
        primitive_scores: Dict[str, float] = {}
        for vote in all_votes:
            if vote.primitive not in primitive_scores:
                primitive_scores[vote.primitive] = 0.0
            primitive_scores[vote.primitive] += vote.confidence

        # Normalize
        total = sum(primitive_scores.values())
        if total > 0:
            primitive_scores = {k: v/total for k, v in primitive_scores.items()}

        recommendations = sorted(primitive_scores.items(), key=lambda x: -x[1])

        # Generate messages for other agencies
        messages = []
        pir = context.get('pir')
        if pir:
            messages.append(AgencyMessage(
                sender=AgencyType.PERCEPTUAL,
                message_type="interpretation",
                content={
                    "objects": len(pir.objects) if hasattr(pir, 'objects') else 0,
                    "containment": bool(pir.containment) if hasattr(pir, 'containment') else False,
                    "symmetry": pir.symmetry_type.value if hasattr(pir, 'symmetry_type') else "none",
                    "noise": pir.noise_ratio if hasattr(pir, 'noise_ratio') else 0
                },
                priority=0.8
            ))

        return AgencyDecision(
            agency=AgencyType.PERCEPTUAL,
            recommendations=recommendations,
            constraints=[],
            messages=messages
        )

# ==========================================
# TRANSFORMATION AGENCY
# ==========================================

class GeometricSubAgency(Agency):
    """Sub-agency for geometric transformations."""
    agency_type = AgencyType.TRANSFORMATION

    def deliberate(self, context: Dict[str, Any]) -> AgencyDecision:
        # Check messages from perceptual agency
        symmetry_type = None
        for msg in self.message_queue:
            if msg.sender == AgencyType.PERCEPTUAL:
                symmetry_type = msg.content.get('symmetry')

        recommendations = []
        if symmetry_type and symmetry_type != "none":
            if symmetry_type == "horizontal":
                recommendations.append(("HMIRROR", 0.8))
            elif symmetry_type == "vertical":
                recommendations.append(("VMIRROR", 0.8))
            elif symmetry_type == "point":
                recommendations.append(("ROT180", 0.7))

        return AgencyDecision(
            agency=AgencyType.TRANSFORMATION,
            recommendations=recommendations,
            constraints=[],
            messages=[]
        )

class TransformationAgency(Agency):
    """Agency for transformations, containing sub-agencies."""

    agency_type = AgencyType.TRANSFORMATION

    def __init__(self):
        super().__init__()
        self.geometric = GeometricSubAgency()
        # Add more sub-agencies: color, scaling, composition

    def receive_message(self, message: AgencyMessage):
        super().receive_message(message)
        # Forward to sub-agencies
        self.geometric.receive_message(message)

    def deliberate(self, context: Dict[str, Any]) -> AgencyDecision:
        # Collect from sub-agencies
        geo_decision = self.geometric.deliberate(context)

        # Aggregate recommendations
        all_recs = list(geo_decision.recommendations)

        return AgencyDecision(
            agency=AgencyType.TRANSFORMATION,
            recommendations=all_recs,
            constraints=[],
            messages=[]
        )

# ==========================================
# META AGENCY
# ==========================================

class MetaAgency(Agency):
    """Agency for meta-coordination."""

    agency_type = AgencyType.META

    def __init__(self, compass=None, story_network=None, censor_network=None):
        super().__init__()
        self.compass = compass
        self.story_network = story_network
        self.censor_network = censor_network

    def deliberate(self, context: Dict[str, Any]) -> AgencyDecision:
        recommendations = []
        constraints = []

        # Query story network for narrative guidance
        if self.story_network:
            stories = self.story_network.query(context)
            for story in stories[:1]:  # Top story
                hints = story.get_decomposition_hint()
                for i, hint in enumerate(hints):
                    recommendations.append((hint, 0.5 - i * 0.1))

                # Add anti-patterns to constraints
                constraints.extend(story.template.anti_patterns)

        # Query censor network for suppressions
        if self.censor_network:
            candidates = [r[0] for r in recommendations]
            context['candidates'] = candidates
            suppressions = self.censor_network.query(context)

            # Adjust recommendations
            adjusted = []
            for prim, score in recommendations:
                suppression = suppressions.get(prim, 0.0)
                adjusted.append((prim, score * (1 - suppression)))
            recommendations = adjusted

        return AgencyDecision(
            agency=AgencyType.META,
            recommendations=recommendations,
            constraints=constraints,
            messages=[]
        )

# ==========================================
# SOCIETY OF MIND COORDINATOR
# ==========================================

class SocietyOfMind:
    """
    Coordinates all agencies using structured communication.

    This replaces the flat voting system with hierarchical deliberation.
    """

    def __init__(self):
        self.perceptual = PerceptualAgency()
        self.transformation = TransformationAgency()
        self.meta = MetaAgency()

        self.agencies = {
            AgencyType.PERCEPTUAL: self.perceptual,
            AgencyType.TRANSFORMATION: self.transformation,
            AgencyType.META: self.meta
        }

    def set_networks(self, story_network=None, censor_network=None, compass=None):
        """Set external networks for meta agency."""
        self.meta.story_network = story_network
        self.meta.censor_network = censor_network
        self.meta.compass = compass

    def deliberate(self, context: Dict[str, Any]) -> List[Tuple[str, float]]:
        """
        Full society deliberation.

        Flow:
        1. Perceptual Agency analyzes and broadcasts interpretation
        2. Transformation Agency receives interpretation, votes
        3. Meta Agency coordinates, applies censors, applies story guidance
        4. Final aggregation
        """
        # Phase 1: Perceptual interpretation
        perceptual_decision = self.perceptual.deliberate(context)

        # Broadcast perceptual messages
        for msg in perceptual_decision.messages:
            for agency in self.agencies.values():
                agency.receive_message(msg)

        # Phase 2: Transformation voting
        transform_decision = self.transformation.deliberate(context)

        # Phase 3: Meta coordination
        meta_decision = self.meta.deliberate(context)

        # Phase 4: Aggregate all recommendations
        all_scores: Dict[str, float] = {}

        # Weight by agency type
        weights = {
            AgencyType.PERCEPTUAL: 0.3,
            AgencyType.TRANSFORMATION: 0.4,
            AgencyType.META: 0.3
        }

        for decision, weight in [
            (perceptual_decision, weights[AgencyType.PERCEPTUAL]),
            (transform_decision, weights[AgencyType.TRANSFORMATION]),
            (meta_decision, weights[AgencyType.META])
        ]:
            for prim, score in decision.recommendations:
                if prim not in all_scores:
                    all_scores[prim] = 0.0
                all_scores[prim] += score * weight

        # Apply constraints (meta agency can veto)
        all_constraints = set()
        all_constraints.update(perceptual_decision.constraints)
        all_constraints.update(transform_decision.constraints)
        all_constraints.update(meta_decision.constraints)

        for constraint in all_constraints:
            if constraint in all_scores:
                all_scores[constraint] *= 0.1  # Heavy penalty

        # Sort and return
        results = sorted(all_scores.items(), key=lambda x: -x[1])
        return results
```

---

### Phase 4: Core Physics Constraints

#### 4.1 Implement Physics Constraint System

**File**: `src/constraints/physics.py` (NEW)

```python
"""
Core Physics Constraints

Implements soft constraints based on core physics principles:
1. Object Cohesion: Connected pixels tend to stay connected
2. Object Persistence: Objects don't appear/disappear arbitrarily
3. Contact Mechanics: Objects interact through adjacency
4. Containment: Regions can contain other regions
5. Occlusion: Objects can hide other objects

These are SOFT constraints - they can be violated but at a cost.
"""

from typing import Dict, List, Tuple, Callable, Any, Optional
from dataclasses import dataclass
from enum import Enum
import numpy as np
from scipy import ndimage

class PhysicsConstraint(Enum):
    OBJECT_COHESION = "object_cohesion"
    OBJECT_PERSISTENCE = "object_persistence"
    CONTACT_MECHANICS = "contact_mechanics"
    CONTAINMENT_PRESERVATION = "containment_preservation"
    OCCLUSION_ORDERING = "occlusion_ordering"

@dataclass
class ConstraintViolation:
    """Record of a physics constraint violation."""
    constraint: PhysicsConstraint
    severity: float  # 0.0 - 1.0
    description: str
    location: Optional[Tuple[int, int]] = None

class PhysicsValidator:
    """
    Validates decompositions against physics constraints.

    Returns violation scores that can be used to:
    1. Penalize unlikely decompositions
    2. Guide search toward more "physical" solutions
    3. Learn which physics principles are task-relevant
    """

    # Default violation costs (can be learned/adjusted)
    DEFAULT_COSTS = {
        PhysicsConstraint.OBJECT_COHESION: 0.8,
        PhysicsConstraint.OBJECT_PERSISTENCE: 0.9,
        PhysicsConstraint.CONTACT_MECHANICS: 0.6,
        PhysicsConstraint.CONTAINMENT_PRESERVATION: 0.7,
        PhysicsConstraint.OCCLUSION_ORDERING: 0.5,
    }

    def __init__(self, costs: Dict[PhysicsConstraint, float] = None):
        self.costs = costs or self.DEFAULT_COSTS

        # Track which constraints are violated for which primitives
        self.violation_history: Dict[str, Dict[PhysicsConstraint, int]] = {}

    def validate_transition(self,
                            before: np.ndarray,
                            after: np.ndarray,
                            primitive: str) -> List[ConstraintViolation]:
        """
        Check physics constraints for a single transformation step.

        Returns list of violations with severity scores.
        """
        violations = []

        # 1. Object Cohesion
        cohesion_violation = self._check_cohesion(before, after)
        if cohesion_violation:
            violations.append(cohesion_violation)

        # 2. Object Persistence
        persistence_violation = self._check_persistence(before, after)
        if persistence_violation:
            violations.append(persistence_violation)

        # 3. Contact Mechanics (for MOVE primitives)
        if 'move' in primitive.lower() or 'translate' in primitive.lower():
            contact_violation = self._check_contact(before, after)
            if contact_violation:
                violations.append(contact_violation)

        # 4. Containment Preservation
        containment_violation = self._check_containment(before, after)
        if containment_violation:
            violations.append(containment_violation)

        # Record violations for learning
        if primitive not in self.violation_history:
            self.violation_history[primitive] = {c: 0 for c in PhysicsConstraint}
        for v in violations:
            self.violation_history[primitive][v.constraint] += 1

        return violations

    def _check_cohesion(self, before: np.ndarray, after: np.ndarray) -> Optional[ConstraintViolation]:
        """Check if connected objects were split."""
        # Find connected components before and after
        before_labels, before_count = ndimage.label(before > 0)
        after_labels, after_count = ndimage.label(after > 0)

        # If object count increased significantly, cohesion may be violated
        if after_count > before_count + 1:
            return ConstraintViolation(
                constraint=PhysicsConstraint.OBJECT_COHESION,
                severity=min(1.0, (after_count - before_count) * 0.3),
                description=f"Objects split: {before_count} -> {after_count}"
            )

        return None

    def _check_persistence(self, before: np.ndarray, after: np.ndarray) -> Optional[ConstraintViolation]:
        """Check if objects appeared or disappeared unexpectedly."""
        before_colors = set(before.flatten()) - {0}  # Exclude background
        after_colors = set(after.flatten()) - {0}

        # New colors appearing
        new_colors = after_colors - before_colors
        # Colors disappearing
        lost_colors = before_colors - after_colors

        if new_colors or lost_colors:
            severity = len(new_colors | lost_colors) * 0.2
            return ConstraintViolation(
                constraint=PhysicsConstraint.OBJECT_PERSISTENCE,
                severity=min(1.0, severity),
                description=f"Colors changed: new={new_colors}, lost={lost_colors}"
            )

        return None

    def _check_contact(self, before: np.ndarray, after: np.ndarray) -> Optional[ConstraintViolation]:
        """Check if objects moved without contact."""
        # This is a simplified check - full implementation would track object positions
        before_labels, _ = ndimage.label(before > 0)
        after_labels, _ = ndimage.label(after > 0)

        # Check if any object moved more than 1 pixel without adjacency
        # (Simplified: just check center of mass shifts)
        before_com = ndimage.center_of_mass(before > 0)
        after_com = ndimage.center_of_mass(after > 0)

        if before_com and after_com:
            distance = np.sqrt((before_com[0] - after_com[0])**2 +
                              (before_com[1] - after_com[1])**2)
            if distance > 3:  # Significant movement
                return ConstraintViolation(
                    constraint=PhysicsConstraint.CONTACT_MECHANICS,
                    severity=min(1.0, distance * 0.1),
                    description=f"Large movement without contact: {distance:.1f} pixels"
                )

        return None

    def _check_containment(self, before: np.ndarray, after: np.ndarray) -> Optional[ConstraintViolation]:
        """Check if containment relationships changed unexpectedly."""
        # Simplified: check if enclosed regions changed
        def count_holes(grid):
            filled = ndimage.binary_fill_holes(grid > 0)
            holes = filled.astype(int) - (grid > 0).astype(int)
            return np.sum(holes)

        before_holes = count_holes(before)
        after_holes = count_holes(after)

        if abs(after_holes - before_holes) > before_holes * 0.5:
            return ConstraintViolation(
                constraint=PhysicsConstraint.CONTAINMENT_PRESERVATION,
                severity=0.6,
                description=f"Containment changed: {before_holes} -> {after_holes} holes"
            )

        return None

    def compute_physics_score(self, violations: List[ConstraintViolation]) -> float:
        """Compute overall physics score from violations."""
        if not violations:
            return 1.0  # Perfect physics

        total_penalty = 0.0
        for v in violations:
            cost = self.costs.get(v.constraint, 0.5)
            total_penalty += cost * v.severity

        return max(0.0, 1.0 - total_penalty)

    def validate_decomposition(self,
                               input_grid: np.ndarray,
                               decomposition: List[str],
                               executor) -> Tuple[float, List[List[ConstraintViolation]]]:
        """
        Validate an entire decomposition sequence.

        Returns:
            (overall_score, violations_per_step)
        """
        all_violations = []
        current = input_grid.copy()

        for primitive in decomposition:
            # Execute step
            try:
                result, _ = executor.execute(current, [primitive])
                if result is None:
                    continue

                # Check physics
                violations = self.validate_transition(current, result, primitive)
                all_violations.append(violations)

                current = result
            except Exception:
                all_violations.append([])

        # Aggregate score
        total_score = 1.0
        for violations in all_violations:
            step_score = self.compute_physics_score(violations)
            total_score *= step_score

        return total_score, all_violations

    def get_primitive_physics_profile(self, primitive: str) -> Dict[PhysicsConstraint, float]:
        """Get historical violation rate for a primitive."""
        if primitive not in self.violation_history:
            return {c: 0.0 for c in PhysicsConstraint}

        history = self.violation_history[primitive]
        total = sum(history.values())
        if total == 0:
            return {c: 0.0 for c in PhysicsConstraint}

        return {c: count / total for c, count in history.items()}
```

---

### Phase 5: Pipeline Integration

#### 5.1 Update V6 Pipeline

**File**: `src/orchestration/v6_integration.py` (MODIFY)

Add integration points for the new systems. Update the `solve()` method to:

1. Build Perceptual Interpretation Record (PIR) at start
2. Query Story Network for narrative guidance
3. Use Agency deliberation instead of flat voting
4. Apply Censor Network suppressions
5. Validate with Physics Constraints
6. Learn to all networks on success/failure

```python
# Add to V6Pipeline class:

def __init__(self, ...):
    # ... existing init ...

    # NEW: Tiered networks
    from src.learning.censor_network import CensorNetwork
    from src.learning.story_network import StoryNetwork
    from src.learning.cross_scale_sequence import CrossScaleSequenceNetwork
    from src.learning.agencies import SocietyOfMind
    from src.constraints.physics import PhysicsValidator
    from src.transformation.perception_primitives import build_pir

    self.censor_network = CensorNetwork()
    self.story_network = StoryNetwork(self.basis)
    self.cross_scale_network = CrossScaleSequenceNetwork()
    self.society = SocietyOfMind()
    self.physics_validator = PhysicsValidator()

    # Connect networks
    self.society.set_networks(
        story_network=self.story_network,
        censor_network=self.censor_network,
        compass=self.compass
    )

def solve(self, task, ...):
    # ... existing fast paths ...

    # NEW: Build Perceptual Interpretation Record
    pir = build_pir(task.test_input)

    # NEW: Query Story Network for narrative guidance
    story_context = {
        'pir': pir,
        'delta': delta,
        'task_id': task.task_id
    }
    stories = self.story_network.query(story_context)

    # If strong story match, try story-guided search first
    if stories and stories[0].confidence > 0.7:
        story_result = self._solve_with_story(task, stories[0], pir)
        if story_result and story_result.success:
            self._learn_all_networks(task, story_result, pir, stories[0])
            return story_result

    # NEW: Use Society of Mind for candidate generation
    society_context = {'pir': pir, 'delta': delta, 'task': task}
    candidates = self.society.deliberate(society_context)

    # ... continue with existing search, but use candidates ...

    # NEW: Apply physics validation to results
    if result.success:
        physics_score, violations = self.physics_validator.validate_decomposition(
            task.test_input, result.program, self.executor
        )
        result.physics_score = physics_score

        # Learn from result
        self._learn_all_networks(task, result, pir,
                                stories[0] if stories else None)
    else:
        # Learn from failure
        self._learn_from_failure(task, pir)

def _learn_all_networks(self, task, result, pir, story):
    """Propagate learning to all networks."""
    experience = {
        'task_id': task.task_id,
        'decomposition': result.program,
        'pir': pir,
        'success': result.success,
        'story_name': story.template.name if story else None
    }

    # Learn success to all networks
    self.story_network.learn(experience, True)
    self.censor_network.learn(experience, True)
    self.cross_scale_network.learn(experience, True)

    # Existing learning
    self._learn_from_success(task, result, context)

def _learn_from_failure(self, task, pir):
    """Learn from failure (especially for Censor Network)."""
    experience = {
        'task_id': task.task_id,
        'pir': pir,
        'primitive': None,  # Will be filled per failed primitive
        'success': False
    }

    # Record failures in censor network
    self.censor_network.learn(experience, False)
```

---

### Phase 6: Testing and Validation

#### 6.1 Create Test Suite

**File**: `tests/test_tiered_architecture.py` (NEW)

```python
"""
Tests for the tiered architecture upgrade.
"""

import pytest
import numpy as np

class TestCensorNetwork:
    def test_perceptual_censor_learning(self):
        from src.learning.censor_network import CensorNetwork

        censor = CensorNetwork()

        # Simulate failures
        for _ in range(5):
            censor.learn({
                'primitive': 'FILL_INTERIOR',
                'pir': MockPIR(containment=False),
                'last_primitive': None,
                'archetype': None
            }, success=False)

        # Query should now suppress FILL_INTERIOR without containment
        suppressions = censor.query({
            'candidates': ['FILL_INTERIOR', 'HMIRROR'],
            'pir': MockPIR(containment=False)
        })

        assert suppressions['FILL_INTERIOR'] > 0.3
        assert suppressions['HMIRROR'] < 0.1

    def test_sequential_censor_learning(self):
        from src.learning.censor_network import CensorNetwork

        censor = CensorNetwork()

        # Simulate UPSCALE -> DOWNSCALE failures
        for _ in range(5):
            censor.learn({
                'primitive': 'DOWNSCALE',
                'last_primitive': 'UPSCALE'
            }, success=False)

        suppressions = censor.query({
            'candidates': ['DOWNSCALE', 'FILL'],
            'last_primitive': 'UPSCALE'
        })

        assert suppressions['DOWNSCALE'] > 0.3

class TestStoryNetwork:
    def test_story_matching(self):
        from src.learning.story_network import StoryNetwork

        stories = StoryNetwork()

        # Create PIR with containment
        pir = MockPIR(containment=True, containment_depth=1)

        matches = stories.query({
            'pir': pir,
            'delta': None
        })

        assert len(matches) > 0
        assert any(s.template.name == "containment_fill" for s in matches)

    def test_story_learning(self):
        from src.learning.story_network import StoryNetwork

        stories = StoryNetwork()
        initial_rate = stories.stories["containment_fill"].success_rate

        # Record success
        stories.learn({'story_name': 'containment_fill'}, success=True)

        assert stories.stories["containment_fill"].success_rate >= initial_rate

class TestAgencies:
    def test_perceptual_agency_deliberation(self):
        from src.learning.agencies import PerceptualAgency

        agency = PerceptualAgency()

        pir = MockPIR(objects=[1, 2, 3], containment=True)
        decision = agency.deliberate({'pir': pir})

        assert len(decision.recommendations) > 0
        assert len(decision.messages) > 0

    def test_society_deliberation(self):
        from src.learning.agencies import SocietyOfMind

        society = SocietyOfMind()

        pir = MockPIR(objects=[1, 2], symmetry_type="horizontal")
        recommendations = society.deliberate({'pir': pir})

        assert len(recommendations) > 0

class TestPhysicsConstraints:
    def test_cohesion_violation(self):
        from src.constraints.physics import PhysicsValidator

        validator = PhysicsValidator()

        # Create before/after where object splits
        before = np.array([[1, 1, 1], [1, 1, 1], [1, 1, 1]])
        after = np.array([[1, 0, 1], [1, 0, 1], [1, 0, 1]])

        violations = validator.validate_transition(before, after, "SPLIT")

        assert any(v.constraint.value == "object_cohesion" for v in violations)

    def test_no_violation(self):
        from src.constraints.physics import PhysicsValidator

        validator = PhysicsValidator()

        # Simple recolor - no physics violation
        before = np.array([[1, 1], [1, 1]])
        after = np.array([[2, 2], [2, 2]])

        violations = validator.validate_transition(before, after, "RECOLOR")

        assert len(violations) == 0 or all(v.severity < 0.3 for v in violations)

class MockPIR:
    """Mock Perceptual Interpretation Record for testing."""
    def __init__(self, **kwargs):
        self.objects = kwargs.get('objects', [])
        self.containment = kwargs.get('containment', []) if kwargs.get('containment') else []
        self.containment_depth = kwargs.get('containment_depth', 0)
        self.symmetry_type = type('SymType', (), {'value': kwargs.get('symmetry_type', 'none')})()
        self.symmetry_confidence = kwargs.get('symmetry_confidence', 0.0)
        self.noise_ratio = kwargs.get('noise_ratio', 0.0)
```

---

## Implementation Order

Execute these phases in order:

1. **Phase 1**: Foundation (Perception Primitives, Tier Registry)
2. **Phase 2**: Tiered Networks (Censor, Story, Cross-Scale)
3. **Phase 3**: Agency Architecture
4. **Phase 4**: Physics Constraints
5. **Phase 5**: Pipeline Integration
6. **Phase 6**: Testing

---

## Verification Checklist

After implementation, verify:

- [ ] All new files created and import correctly
- [ ] Censor Network learns from failures and suppresses appropriately
- [ ] Story Network matches perceptual patterns to narratives
- [ ] Cross-Scale Network learns scale traversal patterns
- [ ] Agency deliberation produces ranked recommendations
- [ ] Physics validator catches constraint violations
- [ ] V6 Pipeline integrates all new components
- [ ] All tests pass
- [ ] Performance is not degraded (caching still works)
- [ ] Audit logging captures new events

---

## Key Design Decisions

1. **Soft Constraints**: Physics are soft, not hard. Some tasks intentionally violate physics.

2. **Narrative Guidance**: Stories provide top-down hypotheses, not mandates. Search can override.

3. **Negative Learning**: Censors decay on success. What we thought wouldn't work might work later.

4. **Agency Autonomy**: Agencies vote independently, then negotiate. No single agency dominates.

5. **Tier Separation**: Reactive networks respond in O(1). Orchestration networks can be O(n).

---

## Files to Create

```
src/transformation/perception_primitives.py    # NEW
src/transformation/primitive_tiers.py          # NEW
src/learning/network_tiers.py                  # NEW
src/learning/censor_network.py                 # NEW
src/learning/story_network.py                  # NEW
src/learning/cross_scale_sequence.py           # NEW
src/learning/agencies.py                       # NEW
src/constraints/physics.py                     # NEW
tests/test_tiered_architecture.py              # NEW
```

## Files to Modify

```
src/orchestration/v6_integration.py            # MODIFY - integrate new systems
src/reporting/audit.py                         # MODIFY - add new event types
```

---

## Success Criteria

The implementation is complete when:

1. The system can identify and suppress primitives that historically fail in specific contexts
2. The system can match perceptual patterns to story templates and use them to guide search
3. The system learns cross-scale traversal patterns from successful decompositions
4. Agency deliberation produces coherent, contextually-appropriate recommendations
5. Physics constraints influence decomposition scoring without blocking valid solutions
6. All components integrate smoothly with the existing V6 pipeline
7. Performance remains acceptable (cache hit rates maintained)
8. Comprehensive tests pass

## Related Concepts

- [[ARC-2 Solver]] — ARC benchmark solver
- [[Society of Mind]] — Minsky's cognitive architecture
- [[Negative Learning]] — Learning from failures
