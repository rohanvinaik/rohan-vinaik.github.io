---
tags: [paper, reference]
type: reference
stream: meaning-interface
concepts: [sparse-wiki, relational-ai, Geometric Semantic Encoding]
---

# Sparse Wikipedia World Ontology System

## Executive Summary

Build a **sparse navigational scaffold** that provides domain-agnostic semantic grounding for Relational AI. This is NOT a complete knowledge representation—it's a rapid lookup system for contextual grounding of unknown terms.

### What This Is

A **simple database** with:
1. **Signed hierarchical graph traversal** - Navigate a unidirectional tree with +/- direction from zero states
2. **Property bags** - Key-value decompositions at each node (e.g., Paris → [City], [French], [Food], [Fashion])
3. **Merkle audit trails** - For path verification and recovery

### What This Is NOT

- NOT a hyperdimensional vector encoding system
- NOT a complete ontology or knowledge graph
- NOT a fuzzy semantic similarity system

### Core Concept: Signed Hierarchical Paths from Zero States

Every entity is encoded relative to a **computationally-derived zero state** with signed path depth:
- `[+4]<Earth→Europe→France→Île-de-France→Paris>` = 4 levels MORE SPECIFIC than Earth
- `[-3]<Earth→Sol→Local_Bubble→Milky_Way>` = 3 levels MORE ABSTRACT than Earth

The sign indicates direction from the zero state:
- `+` = drilling down (more specific)
- `-` = climbing up (more abstract)
- `0` = the zero state itself

### Data Sources (Copy Existing Work)
1. **Wikipedia Vital Articles** - Human-curated 5-level hierarchy (10→100→1K→10K→50K articles)
2. **DBpedia Ontology** - 768 classes, tree-structured (this IS the domain bank structure)
3. **DBpedia Infoboxes** - Pre-extracted property bags for millions of entities
4. **PageRank** - For hub identification and link filtering
5. **Wikipedia Categories** - For property derivation ([Category:Fashion_capitals] → [Fashion])

---

## Architecture

```
┌─────────────────────────────────────────────────────────────────────────────────┐
│                    MULTI-TREE SPARSE WIKI                                       │
├─────────────────────────────────────────────────────────────────────────────────┤
│                                                                                  │
│  CORE INSIGHT: Faceted Classification                                           │
│  ────────────────────────────────────                                           │
│  Every entity has independent positions on MULTIPLE orthogonal hierarchies.     │
│  Instead of one tree with properties, we have N trees (each = semantic axis).   │
│                                                                                  │
│  NO CANONICAL PATHS: Keep ALL valid paths for ambiguous terms.                  │
│  Disambiguation happens at query time based on context.                         │
│                                                                                  │
│  "Paris" → [                                                                    │
│      {SPATIAL: +4, path: Earth/Europe/France/IdF/Paris},                       │
│      {SPATIAL: +2, path: Earth/NorthAmerica/USA/Texas/Paris},                  │
│      {TAXONOMIC: +3, path: Thing/Person/Mythological/Paris_of_Troy}            │
│  ]                                                                              │
│                                                                                  │
└─────────────────────────────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────────────────────────────┐
│                    DIMENSION TREES (8 Orthogonal Axes)                          │
├─────────────────────────────────────────────────────────────────────────────────┤
│                                                                                  │
│  From Ranganathan's Facet Analysis + Osgood's Semantic Differential:            │
│                                                                                  │
│  HIERARCHICAL DIMENSIONS (have tree structure):                                 │
│  ─────────────────────────────────────────────                                  │
│  Dimension    │ Zero State   │ + Direction       │ - Direction                 │
│  ─────────────┼──────────────┼───────────────────┼─────────────────            │
│  SPATIAL      │ Earth        │ More specific     │ Larger container            │
│  TEMPORAL     │ Present      │ Future            │ Past                        │
│  TAXONOMIC    │ Thing        │ More specific type│ More abstract type          │
│  SCALE        │ Regional     │ Global            │ Local                       │
│  DOMAIN       │ Knowledge    │ More specific     │ Broader field               │
│               │              │ (can have MULTIPLE entries per entity)          │
│                                                                                  │
│  FLAT DIMENSIONS (no tree, just -1/0/+1):                                       │
│  ─────────────────────────────────────────                                      │
│  EVALUATION   │ Neutral      │ Positive          │ Negative                    │
│  POTENCY      │ Medium       │ Powerful/large    │ Weak/small                  │
│  ACTIVITY     │ Neutral      │ Dynamic           │ Static                      │
│                                                                                  │
│  Source: EPA (Evaluation/Potency/Activity) from psychology research -           │
│  these three dimensions appear cross-culturally in concept categorization.      │
│                                                                                  │
└─────────────────────────────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────────────────────────────┐
│                    TREE STRUCTURES                                              │
├─────────────────────────────────────────────────────────────────────────────────┤
│                                                                                  │
│  SPATIAL TREE          TEMPORAL TREE       TAXONOMIC TREE                       │
│  zero: Earth           zero: Present       zero: Thing                          │
│       │                     │                   │                               │
│    [continents]         [centuries]         [top types]                         │
│       │                     │                   │                               │
│    [countries]          [decades]           [subtypes]                          │
│       │                     │                   │                               │
│    [regions]            [years]             [instances]                         │
│       │                                                                         │
│    [cities]                                                                     │
│                                                                                  │
│  DOMAIN TREE (multiple entries allowed per entity):                             │
│  zero: Knowledge                                                                │
│       │                                                                         │
│    [fields: Science, Culture, Politics, Technology, ...]                       │
│       │                                                                         │
│    [subfields: Physics, Fashion, Democracy, ...]                               │
│       │                                                                         │
│    [topics: Quantum mechanics, Haute couture, ...]                             │
│                                                                                  │
│  DATA SOURCES FOR EACH TREE:                                                    │
│  ───────────────────────────                                                    │
│  SPATIAL:    DBpedia geographic containment (dbo:country, dbo:isPartOf)        │
│  TEMPORAL:   Infobox dates, categories ("21st-century establishments")          │
│  TAXONOMIC:  DBpedia ontology class hierarchy (768 classes)                     │
│  SCALE:      PageRank + Wikipedia "significance" categories                     │
│  DOMAIN:     DBpedia subject categories + article categories                    │
│  EPA:        Sentiment analysis of first paragraph, category hints              │
│                                                                                  │
└─────────────────────────────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────────────────────────────┐
│                    NOTATION                                                     │
├─────────────────────────────────────────────────────────────────────────────────┤
│                                                                                  │
│  Full notation:   [SIGN][DEPTH]<DIMENSION:PATH>                                 │
│  Compact form:    SIGN DEPTH:DIMENSION/path                                     │
│                                                                                  │
│  EXAMPLE - Paris, France:                                                       │
│  ─────────────────────────                                                      │
│  +4:SPATIAL/Earth/Europe/France/IdF/Paris                                      │
│   0:TEMPORAL/Present                                                            │
│  +3:TAXONOMIC/Thing/Place/City/Capital                                         │
│  +1:SCALE/National                                                              │
│  +2:DOMAIN/Culture/Fashion                                                      │
│  +3:DOMAIN/Culture/Art/Impressionism                                           │
│  +2:DOMAIN/Politics/Revolution/French_Revolution                               │
│  +1:EVALUATION                                                                  │
│  +1:POTENCY                                                                     │
│  +1:ACTIVITY                                                                    │
│                                                                                  │
│  Note: Multiple DOMAIN entries are normal (Paris belongs to Fashion AND         │
│  Art AND Politics simultaneously)                                               │
│                                                                                  │
└─────────────────────────────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────────────────────────────┐
│                    QUERY ALGEBRA                                                │
├─────────────────────────────────────────────────────────────────────────────────┤
│                                                                                  │
│  Queries = set intersection across dimension constraints                        │
│                                                                                  │
│  EXAMPLE: "Find historically significant European military figures"             │
│  query = {                                                                      │
│      SPATIAL:  {sign: "+", contains: "Europe"},                                │
│      TEMPORAL: {sign: "-"},  # past                                            │
│      DOMAIN:   {contains: "Military"},                                         │
│      SCALE:    {sign: "+", min_depth: 1}  # national+                          │
│  }                                                                              │
│  → Returns: Napoleon, Wellington, Bismarck, etc.                               │
│                                                                                  │
│  EXAMPLE: "Current tech companies"                                              │
│  query = {                                                                      │
│      TEMPORAL:  {sign: "0"},  # present                                        │
│      TAXONOMIC: {contains: "Company"},                                         │
│      DOMAIN:    {contains: "Technology"}                                       │
│  }                                                                              │
│  → Returns: Apple, Google, Microsoft, etc.                                     │
│                                                                                  │
│  DISAMBIGUATION: When grounding "Paris", if context mentions "fashion" or       │
│  "France", score Paris-France higher. If context mentions "Troy" or "Helen",   │
│  score Paris-of-Troy higher. Runtime operation on small candidate set.          │
│                                                                                  │
└─────────────────────────────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────────────────────────────┐
│                    EFFICIENCY                                                   │
├─────────────────────────────────────────────────────────────────────────────────┤
│                                                                                  │
│  With ~50K entities and 8 dimensions:                                           │
│  • Each dimension tree is shallow (5-10 levels)                                │
│  • Tree traversal is O(log n) per dimension                                    │
│  • SQLite indexes on (dimension, path_prefix) enable fast prefix queries       │
│  • Cross-dimension intersection on small result sets is trivial                │
│                                                                                  │
│  Even "slow" queries touching all dimensions: < 100ms                          │
│  Human-perceptible threshold: ~1000ms                                          │
│  → 10x headroom, plenty efficient                                              │
│                                                                                  │
└─────────────────────────────────────────────────────────────────────────────────┘
```

---

## Data Structures

### SQLite Schema

```sql
-- Core entity table (supports ambiguous names via label lookup)
CREATE TABLE entities (
    id TEXT PRIMARY KEY,           -- Wikidata Q-number (e.g., "Q90")
    wikipedia_title TEXT UNIQUE,   -- Canonical Wikipedia title
    label TEXT NOT NULL,           -- Human-readable name (NOT unique - "Paris" maps to multiple)
    description TEXT,              -- Short description for disambiguation
    vital_level INTEGER,           -- 1-5 from Wikipedia Vital Articles
    pagerank REAL,                 -- Importance score
    created_at TEXT DEFAULT CURRENT_TIMESTAMP
);
CREATE INDEX idx_entities_label ON entities(label);
CREATE INDEX idx_entities_vital ON entities(vital_level);

-- Multi-dimensional positions (MULTIPLE rows per entity)
-- Supports faceted classification across orthogonal dimension trees
CREATE TABLE dimension_positions (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    entity_id TEXT NOT NULL REFERENCES entities(id),
    dimension TEXT NOT NULL,       -- SPATIAL, TEMPORAL, TAXONOMIC, SCALE, DOMAIN
    path_sign INTEGER NOT NULL,    -- +1 (more specific) or -1 (more abstract) or 0 (at zero)
    path_depth INTEGER NOT NULL,   -- Distance from zero state
    path_nodes TEXT NOT NULL,      -- JSON array: ["Earth", "Europe", "France", "Paris"]
    zero_state TEXT NOT NULL,      -- Zero state for this dimension (e.g., "Earth", "Present")
    merkle_hash TEXT,              -- For audit/verification
    UNIQUE(entity_id, dimension, path_nodes)  -- Allow multiple DOMAIN entries, prevent exact dupes
);
CREATE INDEX idx_dim_pos_entity ON dimension_positions(entity_id);
CREATE INDEX idx_dim_pos_dimension ON dimension_positions(dimension);
CREATE INDEX idx_dim_pos_path ON dimension_positions(dimension, path_nodes);

-- EPA dimensions (flat ternary, no tree structure)
-- Evaluation/Potency/Activity from Osgood's Semantic Differential
CREATE TABLE epa_values (
    entity_id TEXT PRIMARY KEY REFERENCES entities(id),
    evaluation INTEGER NOT NULL DEFAULT 0,  -- -1 (negative), 0 (neutral), +1 (positive)
    potency INTEGER NOT NULL DEFAULT 0,     -- -1 (weak/small), 0 (medium), +1 (powerful/large)
    activity INTEGER NOT NULL DEFAULT 0,    -- -1 (static), 0 (neutral), +1 (dynamic)
    confidence REAL DEFAULT 1.0
);

-- Plain key-value properties (for non-ternary attributes)
CREATE TABLE properties (
    entity_id TEXT NOT NULL REFERENCES entities(id),
    key TEXT NOT NULL,             -- e.g., "capital_of", "language", "known_for"
    value TEXT NOT NULL,           -- Single value or JSON array
    source TEXT,                   -- "infobox", "category", "link"
    PRIMARY KEY (entity_id, key)
);
CREATE INDEX idx_props_key ON properties(key);

-- Dimension tree structure (parent-child within each dimension)
CREATE TABLE dimension_hierarchy (
    dimension TEXT NOT NULL,       -- Which tree this edge belongs to
    parent_node TEXT NOT NULL,     -- e.g., "Europe"
    child_node TEXT NOT NULL,      -- e.g., "France"
    PRIMARY KEY (dimension, parent_node, child_node)
);
CREATE INDEX idx_dim_hier_parent ON dimension_hierarchy(dimension, parent_node);
CREATE INDEX idx_dim_hier_child ON dimension_hierarchy(dimension, child_node);

-- Zero states per dimension (computed via centrality)
CREATE TABLE zero_states (
    dimension TEXT PRIMARY KEY,
    zero_node TEXT NOT NULL,       -- e.g., "Earth" for SPATIAL, "Thing" for TAXONOMIC
    score REAL,                    -- Centrality score
    computed_at TEXT
);

-- Merkle audit trail (per entity, aggregates all dimension positions)
CREATE TABLE merkle_proofs (
    entity_id TEXT PRIMARY KEY REFERENCES entities(id),
    combined_hash TEXT NOT NULL,   -- Hash of all dimension positions
    sibling_hashes TEXT,           -- JSON array for verification
    root_hash TEXT NOT NULL
);
```

### Python Models (Simple Pydantic)

```python
from pydantic import BaseModel
from typing import List, Dict, Optional
from enum import Enum

class Dimension(str, Enum):
    """The 5 hierarchical dimension trees."""
    SPATIAL = "SPATIAL"       # Earth → continents → countries → regions → cities
    TEMPORAL = "TEMPORAL"     # Present → centuries → decades → years
    TAXONOMIC = "TAXONOMIC"   # Thing → Person/Place/Event/... → subtypes
    SCALE = "SCALE"           # Regional → Local/National/Global
    DOMAIN = "DOMAIN"         # Knowledge → fields → subfields → topics

class TernaryValue(int, Enum):
    """Balanced ternary for EPA dimensions."""
    NEGATIVE = -1
    NEUTRAL = 0
    POSITIVE = 1

class Entity(BaseModel):
    """Core entity from sparse wiki."""
    id: str                        # Wikidata Q-number
    wikipedia_title: str
    label: str                     # May be ambiguous (multiple entities share "Paris")
    description: Optional[str]     # For disambiguation
    vital_level: Optional[int]     # 1-5
    pagerank: Optional[float]

class DimensionPosition(BaseModel):
    """Position in one dimension tree (signed path from zero state)."""
    dimension: Dimension
    path_sign: int                 # +1 (specific), -1 (abstract), 0 (at zero)
    path_depth: int
    path_nodes: List[str]          # ["Earth", "Europe", "France", "Paris"]
    zero_state: str                # "Earth" for SPATIAL
    merkle_hash: Optional[str]

class EPAValues(BaseModel):
    """Osgood's Semantic Differential: Evaluation/Potency/Activity."""
    evaluation: TernaryValue = TernaryValue.NEUTRAL
    potency: TernaryValue = TernaryValue.NEUTRAL
    activity: TernaryValue = TernaryValue.NEUTRAL
    confidence: float = 1.0

class EntityProfile(BaseModel):
    """Complete profile: entity + all dimension positions + EPA + properties."""
    entity: Entity
    positions: List[DimensionPosition]  # Multiple per entity (esp. multiple DOMAIN entries)
    epa: EPAValues
    properties: Dict[str, str | List[str]]  # Plain key-value bag

class GroundingCandidate(BaseModel):
    """One possible grounding for an ambiguous mention."""
    entity: Entity
    positions: List[DimensionPosition]
    epa: EPAValues
    score: float                   # Ranking score based on context match

class GroundingResult(BaseModel):
    """Result of grounding a text mention - may have multiple candidates."""
    mention: str
    candidates: List[GroundingCandidate]  # Ranked by relevance to context
    best_match: Optional[GroundingCandidate]  # Top candidate if confidence high
```

---

## Core Operations

### Lookup Flow (with Disambiguation)

```
1. Term → Candidate Entities
   - Query by label (NOT unique): "Paris" → [Q90 (France), Q830149 (Texas), Q167646 (Troy)]
   - Each candidate is a full entity with all its dimension positions

2. For each candidate → Load all dimension positions
   - SPATIAL: Earth/Europe/France/IdF/Paris (+4)
   - TEMPORAL: Present (0)
   - TAXONOMIC: Thing/Place/City/Capital (+3)
   - SCALE: National (+1)
   - DOMAIN: [Culture/Fashion (+2), Culture/Art (+2), Politics/Revolution (+2)]

3. For each candidate → Load EPA values
   - evaluation: +1 (positive)
   - potency: +1 (powerful)
   - activity: +1 (dynamic)

4. Context-based disambiguation (runtime)
   - If context contains "France", "Europe", "fashion" → boost Paris-France score
   - If context contains "Troy", "Helen", "mythology" → boost Paris-of-Troy score
   - Simple keyword overlap scoring on dimension paths

5. Return GroundingResult
   - All candidates ranked by context score
   - best_match if top candidate has high confidence gap
```

### Query Flow (Multi-Dimension Intersection)

```
Query: "European historical military figures"

1. Parse constraints:
   SPATIAL:  {contains: "Europe"}
   TEMPORAL: {sign: "-"}           # past
   DOMAIN:   {contains: "Military"}
   SCALE:    {min_depth: 1}        # national+

2. Execute dimension queries (parallel):
   SELECT entity_id FROM dimension_positions
   WHERE dimension = 'SPATIAL' AND path_nodes LIKE '%Europe%'

   SELECT entity_id FROM dimension_positions
   WHERE dimension = 'TEMPORAL' AND path_sign = -1

   SELECT entity_id FROM dimension_positions
   WHERE dimension = 'DOMAIN' AND path_nodes LIKE '%Military%'

3. Intersect results:
   entities_spatial ∩ entities_temporal ∩ entities_domain

4. Return matched entities with full profiles
```

### API Functions

```python
# src/sparse_wiki/lookup.py

class SparseWikiLookup:
    """Multi-dimensional lookup for world grounding."""

    def __init__(self, db_path: str):
        self.conn = sqlite3.connect(db_path)

    def ground(
        self,
        mention: str,
        context: Optional[str] = None
    ) -> GroundingResult:
        """
        Ground a text mention to entity candidates.

        Returns ALL candidates for ambiguous terms.
        Context used for ranking but not filtering.
        """
        # 1. Find all candidate entities by label
        candidates = self._find_entities_by_label(mention)
        if not candidates:
            return GroundingResult(mention=mention, candidates=[], best_match=None)

        # 2. Load full profile for each candidate
        grounding_candidates = []
        for entity in candidates:
            positions = self._get_dimension_positions(entity.id)
            epa = self._get_epa_values(entity.id)
            score = self._compute_context_score(positions, context) if context else entity.pagerank or 0.5

            grounding_candidates.append(GroundingCandidate(
                entity=entity,
                positions=positions,
                epa=epa,
                score=score
            ))

        # 3. Rank by score
        grounding_candidates.sort(key=lambda c: c.score, reverse=True)

        # 4. Determine best match (if clear winner)
        best = grounding_candidates[0] if grounding_candidates else None
        if len(grounding_candidates) > 1:
            gap = grounding_candidates[0].score - grounding_candidates[1].score
            if gap < 0.2:  # No clear winner
                best = None

        return GroundingResult(
            mention=mention,
            candidates=grounding_candidates,
            best_match=best
        )

    def query(
        self,
        constraints: Dict[Dimension, Dict]
    ) -> List[EntityProfile]:
        """
        Query entities by multi-dimension constraints.

        Example:
            query({
                Dimension.SPATIAL: {"contains": "Europe"},
                Dimension.TEMPORAL: {"sign": -1},
                Dimension.DOMAIN: {"contains": "Military"}
            })
        """
        entity_sets = []

        for dimension, constraint in constraints.items():
            entity_ids = self._query_dimension(dimension, constraint)
            entity_sets.append(set(entity_ids))

        # Intersect all dimension results
        if not entity_sets:
            return []
        matched_ids = entity_sets[0].intersection(*entity_sets[1:])

        # Load full profiles
        return [self._get_entity_profile(eid) for eid in matched_ids]

    def navigate(
        self,
        entity_id: str,
        dimension: Dimension,
        direction: int,
        steps: int = 1
    ) -> List[Entity]:
        """
        Navigate within a specific dimension tree.

        direction: +1 = more specific, -1 = more abstract
        """
        pass

    def find_common_ancestor(
        self,
        entity1_id: str,
        entity2_id: str,
        dimension: Dimension
    ) -> Optional[str]:
        """Find lowest common ancestor within a dimension tree."""
        pass

    def _compute_context_score(
        self,
        positions: List[DimensionPosition],
        context: str
    ) -> float:
        """Score candidate based on context keyword overlap with paths."""
        context_lower = context.lower()
        score = 0.0
        for pos in positions:
            for node in pos.path_nodes:
                if node.lower() in context_lower:
                    score += 1.0
        return score
```

### MCP Tool Integration

```python
# mcp_server/tools/sparse_wiki_tools.py

@mcp.tool()
async def ground_entity(
    ctx: Context,
    mention: str,
    context: Optional[str] = None
) -> dict:
    """
    Ground a text mention to world knowledge.

    Returns ranked candidates for ambiguous terms.
    Provide context (surrounding text) for better disambiguation.
    """
    lookup = SparseWikiLookup(ctx.sparse_wiki_db)
    result = lookup.ground(mention, context)
    return result.model_dump()

@mcp.tool()
async def query_entities(
    ctx: Context,
    spatial: Optional[str] = None,      # Path contains (e.g., "Europe")
    temporal_sign: Optional[int] = None, # -1 (past), 0 (present), +1 (future)
    taxonomic: Optional[str] = None,    # Type contains (e.g., "Person")
    domain: Optional[str] = None,       # Domain contains (e.g., "Military")
    epa: Optional[Dict[str, int]] = None # {"evaluation": 1, "potency": -1}
) -> dict:
    """
    Query entities by multi-dimension constraints.

    All constraints are AND-ed together.
    Returns entities matching ALL specified criteria.
    """
    lookup = SparseWikiLookup(ctx.sparse_wiki_db)

    constraints = {}
    if spatial:
        constraints[Dimension.SPATIAL] = {"contains": spatial}
    if temporal_sign is not None:
        constraints[Dimension.TEMPORAL] = {"sign": temporal_sign}
    if taxonomic:
        constraints[Dimension.TAXONOMIC] = {"contains": taxonomic}
    if domain:
        constraints[Dimension.DOMAIN] = {"contains": domain}

    results = lookup.query(constraints)

    # Filter by EPA if specified
    if epa:
        results = [r for r in results if _matches_epa(r.epa, epa)]

    return {"entities": [r.model_dump() for r in results]}

@mcp.tool()
async def navigate_dimension(
    ctx: Context,
    entity_id: str,
    dimension: str,           # SPATIAL, TEMPORAL, TAXONOMIC, SCALE, DOMAIN
    direction: str,           # "up" (abstract) or "down" (specific)
    steps: int = 1
) -> dict:
    """Navigate within a specific dimension tree."""
    lookup = SparseWikiLookup(ctx.sparse_wiki_db)
    dim = Dimension(dimension)
    dir_int = -1 if direction == "up" else 1
    entities = lookup.navigate(entity_id, dim, dir_int, steps)
    return {"entities": [e.model_dump() for e in entities]}

@mcp.tool()
async def get_entity_profile(
    ctx: Context,
    entity_id: str
) -> dict:
    """Get complete profile for an entity (all dimensions + EPA + properties)."""
    lookup = SparseWikiLookup(ctx.sparse_wiki_db)
    profile = lookup._get_entity_profile(entity_id)
    return profile.model_dump() if profile else {"error": "not_found"}
```

---

## File Structure

```
src/sparse_wiki/
├── __init__.py
├── models.py              # Dimension, Entity, DimensionPosition, EPAValues, etc.
├── database.py            # SQLite schema + connection (multi-dimensional)
├── lookup.py              # SparseWikiLookup: ground(), query(), navigate()
├── merkle.py              # Hash generation for dimension positions
└── ingestion/
    ├── __init__.py
    ├── vital_articles.py  # Parse Wikipedia Vital Articles (5-level hierarchy)
    ├── dbpedia.py         # Parse DBpedia ontology + infoboxes
    ├── dimensions/
    │   ├── __init__.py
    │   ├── spatial.py     # Build SPATIAL tree from DBpedia geographic containment
    │   ├── temporal.py    # Build TEMPORAL positions from infobox dates/categories
    │   ├── taxonomic.py   # Build TAXONOMIC tree from DBpedia ontology (768 classes)
    │   ├── scale.py       # Build SCALE positions from PageRank + categories
    │   ├── domain.py      # Build DOMAIN trees from article categories
    │   └── epa.py         # Extract EPA values from sentiment/categories
    ├── zero_states.py     # Compute zero states per dimension via centrality
    └── builder.py         # Full pipeline orchestration

mcp_server/tools/
└── sparse_wiki_tools.py   # MCP tools: ground_entity, query_entities, navigate_dimension

scripts/
├── download_data.py       # Download Vital Articles + DBpedia files
├── build_sparse_wiki.py   # Run full build pipeline
└── verify_db.py           # Database integrity verification

tests/
└── test_sparse_wiki/
    ├── test_models.py
    ├── test_lookup.py
    ├── test_query.py
    └── test_disambiguation.py
```

---

## Implementation Order

### Phase 1: Core Foundation
1. Create `src/sparse_wiki/models.py`
   - Dimension enum (SPATIAL, TEMPORAL, TAXONOMIC, SCALE, DOMAIN)
   - TernaryValue enum (-1, 0, +1)
   - Entity, DimensionPosition, EPAValues, EntityProfile
   - GroundingCandidate, GroundingResult

2. Create `src/sparse_wiki/database.py`
   - SQLite schema with multi-dimensional tables
   - Connection management
   - Basic CRUD operations

3. Unit tests for models and database schema

### Phase 2: Data Download
1. Create `scripts/download_data.py`
   - Fetch Wikipedia Vital Articles lists (Level 1-5)
   - Download DBpedia files:
     - ontology--DEV.ttl (class hierarchy)
     - instance-types_lang=en.ttl.bz2 (entity→class mapping)
     - infobox-properties_lang=en.ttl.bz2 (property extraction)
     - geo-coordinates_lang=en.ttl.bz2 (spatial data)

### Phase 3: Dimension Ingestion (per-dimension modules)
1. `src/sparse_wiki/ingestion/dbpedia.py` - Common DBpedia parsing utilities
2. `src/sparse_wiki/ingestion/vital_articles.py` - Parse Vital Articles hierarchy
3. Dimension-specific extractors:
   - `dimensions/spatial.py` - Geographic containment → SPATIAL tree
   - `dimensions/temporal.py` - Dates/categories → TEMPORAL positions
   - `dimensions/taxonomic.py` - DBpedia ontology → TAXONOMIC tree
   - `dimensions/scale.py` - PageRank + categories → SCALE positions
   - `dimensions/domain.py` - Article categories → DOMAIN trees (multiple per entity)
   - `dimensions/epa.py` - Sentiment/categories → EPA ternary values
4. `src/sparse_wiki/ingestion/zero_states.py` - Centrality computation per dimension

### Phase 4: Core Operations
1. Create `src/sparse_wiki/lookup.py`
   - `ground(mention, context)` - Returns ranked candidates with disambiguation
   - `query(constraints)` - Multi-dimension intersection query
   - `navigate(entity_id, dimension, direction)` - Tree navigation
   - Context scoring for disambiguation

2. Create `src/sparse_wiki/merkle.py`
   - Hash generation for dimension positions
   - Combined entity hash from all positions

### Phase 5: Build Pipeline
1. Create `src/sparse_wiki/ingestion/builder.py`
   - Orchestrate full ingestion pipeline
   - Entity creation → dimension position extraction → EPA extraction
   - Progress reporting and error handling

2. Create `scripts/build_sparse_wiki.py`
   - CLI for running full build
   - Options for partial rebuilds

### Phase 6: MCP Integration
1. Create `mcp_server/tools/sparse_wiki_tools.py`
   - `ground_entity(mention, context)` - Entity grounding with disambiguation
   - `query_entities(spatial, temporal, taxonomic, domain, epa)` - Multi-dimension query
   - `navigate_dimension(entity_id, dimension, direction)` - Tree navigation
   - `get_entity_profile(entity_id)` - Full entity profile

2. Integration tests with sample queries

### Phase 7: Verification & Optimization
1. Create `scripts/verify_db.py` - Database integrity checks
2. Performance benchmarks (target: <10ms for grounding, <100ms for complex queries)
3. Index tuning if needed

---

## Critical Files to Create

```
src/sparse_wiki/
├── __init__.py            # NEW: Package exports
├── models.py              # NEW: Dimension, Entity, DimensionPosition, EPAValues, etc.
├── database.py            # NEW: Multi-dimensional SQLite schema
├── lookup.py              # NEW: ground(), query(), navigate() operations
├── merkle.py              # NEW: Dimension position hashing
└── ingestion/
    ├── __init__.py
    ├── vital_articles.py  # NEW: Parse Wikipedia Vital Articles
    ├── dbpedia.py         # NEW: Common DBpedia parsing utilities
    ├── dimensions/
    │   ├── __init__.py
    │   ├── spatial.py     # NEW: SPATIAL tree from geographic containment
    │   ├── temporal.py    # NEW: TEMPORAL positions from dates
    │   ├── taxonomic.py   # NEW: TAXONOMIC tree from ontology
    │   ├── scale.py       # NEW: SCALE from PageRank
    │   ├── domain.py      # NEW: DOMAIN trees from categories
    │   └── epa.py         # NEW: EPA ternary values
    ├── zero_states.py     # NEW: Per-dimension zero state computation
    └── builder.py         # NEW: Full pipeline orchestration

mcp_server/tools/
└── sparse_wiki_tools.py   # NEW: MCP tools for grounding/query/navigation

scripts/
├── download_data.py       # NEW: Download Vital Articles + DBpedia
└── build_sparse_wiki.py   # NEW: Run full build pipeline
```

---

## Data Sources

1. **Wikipedia Vital Articles**
   - URL: https://en.wikipedia.org/wiki/Wikipedia:Vital_articles
   - Format: Hierarchical wiki pages (Level 1-5)
   - Size: ~50,000 articles with importance ranking

2. **DBpedia Ontology**
   - URL: https://databus.dbpedia.org/dbpedia/ontology/
   - Files: ontology--DEV.ttl (class hierarchy)
   - Size: 768 classes

3. **DBpedia Infoboxes**
   - URL: https://databus.dbpedia.org/dbpedia/mappings/
   - Files: infobox-properties_lang=en.ttl.bz2
   - Size: Millions of property triples

4. **DBpedia Instance Types**
   - Files: instance-types_lang=en.ttl.bz2
   - Maps entities to ontology classes

---

## Success Criteria

1. **Database**: SQLite with multi-dimensional schema (6 tables) created and indexed
2. **Entity Count**: ~50K entities from Wikipedia Vital Articles (Level 1-5)
3. **Dimension Coverage**: Each entity has positions in at least 3 of 5 hierarchical dimensions
4. **Multi-Path Support**: Ambiguous entities (e.g., "Paris") have all valid paths stored
5. **EPA Coverage**: EPA ternary values populated for entities with sufficient data
6. **Disambiguation**: `ground("Paris", "fashion capital of France")` returns Paris-France as top candidate
7. **Multi-Dimension Query**: `query({SPATIAL: "Europe", TEMPORAL: -1, DOMAIN: "Military"})` returns correct results
8. **Performance**:
   - Grounding: < 10ms for unambiguous, < 50ms for ambiguous terms
   - Query: < 100ms for intersection across 3+ dimensions
9. **MCP Tools**: All 4 tools (`ground_entity`, `query_entities`, `navigate_dimension`, `get_entity_profile`) functional
10. **Merkle Integrity**: Entity hashes computed from all dimension positions

## Related Concepts

- [[sparse-wiki]] — Sparse navigational scaffold for domain-agnostic grounding
- [[relational-ai]] — Parent architecture using Sparse Wiki for world grounding
- [[Geometric Semantic Encoding]] — Semantic encoding system that Sparse Wiki augments
