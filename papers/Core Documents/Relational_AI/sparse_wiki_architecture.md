---
tags: [paper, reference]
type: reference
stream: meaning-interface
concepts: [sparse-wiki, relational-ai, Geometric Semantic Encoding]
---

# Sparse Wikipedia World Ontology System

## Architecture Design & Implementation

**Version**: 2.1 (Semantic Anchors + Dictionary Encoding)
**Last Updated**: January 7, 2026
**Author**: Relational AI Project

---

## Executive Summary

The Sparse Wikipedia World Ontology is a **navigational scaffold** that provides domain-agnostic semantic grounding for the Relational AI system. It is not a complete knowledge representation—it's a rapid lookup system for contextual grounding of unknown terms encountered during GSE (Geometric Semantic Encoding) processing.

### Core Innovation

When the GSE encoder encounters out-of-vocabulary (OOV) terms, Sparse Wiki provides:

1. **Multi-dimensional position encoding** - Where does this entity sit in SPATIAL, TEMPORAL, TAXONOMIC, SCALE, and DOMAIN hierarchies?
2. **EPA semantic values** - Evaluation (+good/-bad), Potency (+strong/-weak), Activity (+dynamic/-static)
3. **Property bag decomposition** - Key semantic anchors derived from top Wikipedia links
4. **Relational network spreading** - Cross-bank activation through entity connections

### Key Metrics

| Metric | Value |
|--------|-------|
| Total Entities | 249,933 |
| Entity Links (ConceptNet) | 103,333 |
| Semantic Anchors | 1,517,789 |
| Unique Anchor Labels | 42,047 |
| Anchor Reuse Factor | 36.1x |
| Dimension Positions | ~1,000,000 |
| Average Lookup Time | 0.05-0.1ms |
| Database Size | 539 MB |

---

## 1. Conceptual Framework

### 1.1 The Grounding Problem

Traditional NLP systems fail on unknown terms—if "quantum entanglement" isn't in the vocabulary, it contributes zero semantic signal. Sparse Wiki solves this by providing a fallback grounding mechanism:

```
Input: "The physics of quantum entanglement"

GSE Processing:
  "the"      → [DETERMINER] primitives ✓
  "physics"  → [SCIENCE] primitives ✓
  "of"       → [RELATION] primitives ✓
  "quantum"  → ??? (OOV - no primitives)
  "entanglement" → ??? (OOV - no primitives)

Without Sparse Wiki:
  → Low coverage, low confidence
  → OOV terms ignored

With Sparse Wiki:
  "quantum" → Grounded to Q_Quantum_mechanics
    → DOMAIN: Science/Physics/Quantum_mechanics
    → Related to: Physics, Energy, Particle
    → EPA: (neutral, +potent, +active)
  → High confidence, rich semantic signal
```

### 1.2 Multi-Dimensional Faceted Classification

Inspired by Ranganathan's Colon Classification, every entity has independent positions on orthogonal dimension trees:

```
ENTITY: "Paris"

SPATIAL:    +4  Earth → Europe → France → Île-de-France → Paris
TEMPORAL:    0  Present (contemporary entity)
TAXONOMIC:  +3  Thing → Place → City → Capital
SCALE:      +1  Regional → National
DOMAIN:     +2  Knowledge → Culture → Fashion
            +2  Knowledge → Culture → Art
            +3  Knowledge → History → French_Revolution

EPA: Evaluation=+1, Potency=+1, Activity=+1
```

The sign indicates direction from zero state:
- `+` = more specific than zero
- `-` = more abstract than zero
- `0` = at the zero state

### 1.3 Semantic Anchor Decomposition

Each entity has a **property bag** of semantic anchors derived from its most significant Wikipedia links:

```
ENTITY: "Paris"

Property Bag:
  TYPE:       [City], [Capital]
  CULTURE:    [French], [European]
  KNOWN_FOR:  [Fashion], [Food], [Art]
  HISTORY:    [French Revolution], [Napoleon], [Enlightenment]
  GEOGRAPHY:  [Seine], [Eiffel Tower]
```

**Key Insight**: Only links to top-tier articles (top 5% by PageRank) are retained. This filters noise and keeps semantic anchors meaningful.

### 1.4 Relational Network

Beyond hierarchical trees, entities are connected through semantic relations:

```
            ┌─────────────┐
            │   Germany   │←───────┐
            └──────┬──────┘        │
                   │ birthplace    │
┌─────────────┐    ▼               │
│   Physics   │◄──────────►┌───────┴───────┐
└──────┬──────┘  field_of  │Albert Einstein│
       │                   └───────┬───────┘
       ▼                           │ worked_at
┌─────────────┐                    ▼
│  Relativity │◄───────────►┌─────────────┐
└─────────────┘  developed  │  Princeton  │
                            └─────────────┘
```

**Spreading Activation**: When grounding "Einstein", activation spreads through the network:
- Physics → MENTAL bank boost
- Germany → SPATIAL bank boost
- Relativity → SUBSTANTIVES bank boost

---

## 2. Data Architecture

### 2.1 Tiered Entity System

| Tier | Source | Count | Description |
|------|--------|-------|-------------|
| 1 | Wikipedia Vital Articles | 17 | Most fundamental concepts |
| 2 | Wikipedia Vital Articles | 100 | Core knowledge |
| 3 | Wikipedia Vital Articles | ~900 | Essential topics |
| 4 | Wikipedia Vital Articles | ~9,000 | Important subjects |
| 5 | Wikipedia Vital Articles | ~40,000 | Comprehensive coverage |
| 6 | DBpedia | ~200,000 | Entities with types + descriptions |
| 7 | ConceptNet | (optional) | Commonsense concepts |

### 2.2 Database Schema

```sql
-- Core entity table
CREATE TABLE entities (
    id TEXT PRIMARY KEY,           -- Q_Entity_Name or T6_name
    wikipedia_title TEXT UNIQUE,   -- Canonical title
    label TEXT NOT NULL,           -- Human-readable (may be ambiguous)
    description TEXT,              -- Short description
    vital_level INTEGER,           -- 1-7 tier
    pagerank REAL                  -- Importance score
);

-- Multi-dimensional positions (MULTIPLE rows per entity)
CREATE TABLE dimension_positions (
    id INTEGER PRIMARY KEY,
    entity_id TEXT NOT NULL,
    dimension TEXT NOT NULL,       -- SPATIAL, TEMPORAL, TAXONOMIC, SCALE, DOMAIN
    path_sign INTEGER NOT NULL,    -- +1, 0, -1
    path_depth INTEGER NOT NULL,   -- Distance from zero state
    path_nodes TEXT NOT NULL,      -- JSON array of path
    zero_state TEXT NOT NULL       -- Zero state for dimension
);

-- EPA semantic differential values
CREATE TABLE epa_values (
    entity_id TEXT PRIMARY KEY,
    evaluation INTEGER DEFAULT 0,  -- -1, 0, +1
    potency INTEGER DEFAULT 0,     -- -1, 0, +1
    activity INTEGER DEFAULT 0,    -- -1, 0, +1
    confidence REAL DEFAULT 1.0
);

-- Relational network (ConceptNet + Wikipedia links)
CREATE TABLE entity_links (
    id INTEGER PRIMARY KEY,
    source_id TEXT NOT NULL,
    target_id TEXT NOT NULL,
    relation TEXT NOT NULL,        -- IsA, PartOf, AtLocation, RelatedTo, etc.
    weight REAL DEFAULT 1.0,
    source_dataset TEXT            -- "conceptnet", "wikilinks"
);

-- Property bags (semantic anchors)
CREATE TABLE properties (
    entity_id TEXT NOT NULL,
    key TEXT NOT NULL,             -- "TYPE", "KNOWN_FOR", "CULTURE", etc.
    value TEXT NOT NULL,           -- Single value or JSON array
    source TEXT,                   -- "infobox", "top_links", "category"
    PRIMARY KEY (entity_id, key, value)
);
```

### 2.3 Dimension Trees

```
SPATIAL TREE (zero: Earth)
├── Africa
├── Antarctica
├── Asia
├── Europe
│   ├── Western Europe
│   │   ├── France
│   │   │   ├── Île-de-France
│   │   │   │   └── Paris
│   │   │   └── ...
│   │   └── ...
│   └── ...
├── North America
├── Oceania
└── South America

TAXONOMIC TREE (zero: Thing)
├── Agent
│   ├── Person
│   │   ├── Artist
│   │   ├── Athlete
│   │   ├── Politician
│   │   └── Scientist
│   └── Organisation
├── Place
│   ├── Building
│   ├── City
│   └── Country
├── Event
│   ├── Battle
│   ├── Election
│   └── War
└── Work
    ├── Book
    ├── Film
    └── Album

TEMPORAL TREE (zero: Present)
├── Future (+)
└── Past (-)
    ├── 21st century
    ├── 20th century
    │   ├── 1990s
    │   ├── 1980s
    │   └── ...
    └── ...

DOMAIN TREE (zero: Knowledge)
├── Science
│   ├── Physics
│   ├── Chemistry
│   ├── Biology
│   └── Mathematics
├── Culture
│   ├── Art
│   ├── Music
│   ├── Literature
│   └── Fashion
├── Technology
├── History
└── Society
```

---

## 3. Core Algorithms

### 3.1 Entity Grounding

```python
def ground(mention: str, context: str) -> GroundingResult:
    """
    Ground a text mention to world knowledge.

    1. Find candidate entities by label match
    2. Load dimension positions for each candidate
    3. Score candidates by context overlap
    4. Return ranked candidates with best_match if confident
    """
    # Find all entities with matching label
    candidates = db.get_entities_by_label(mention)

    if not candidates:
        return GroundingResult(mention, candidates=[], best_match=None)

    # Load full profiles and score
    grounding_candidates = []
    for entity in candidates:
        positions = db.get_dimension_positions(entity.id)
        epa = db.get_epa_values(entity.id)
        score = compute_context_score(positions, context)

        grounding_candidates.append(GroundingCandidate(
            entity=entity,
            positions=positions,
            epa=epa,
            score=score
        ))

    # Rank and determine best match
    grounding_candidates.sort(key=lambda c: c.score, reverse=True)

    best = grounding_candidates[0]
    if len(grounding_candidates) > 1:
        gap = best.score - grounding_candidates[1].score
        if gap < 0.2:  # No clear winner
            best = None  # Disambiguation needed

    return GroundingResult(
        mention=mention,
        candidates=grounding_candidates,
        best_match=best
    )
```

### 3.2 Spreading Activation

```python
def spread_activation(
    start_entity: str,
    initial_activation: float = 1.0,
    decay: float = 0.5,
    max_depth: int = 3
) -> SpreadingActivation:
    """
    Spread activation through entity network.

    Returns activated entities and bank-specific activations.
    """
    activated = {start_entity: initial_activation}
    bank_activations = {}

    frontier = [(start_entity, initial_activation, 0)]
    visited = {start_entity}

    while frontier:
        current_id, current_activation, depth = frontier.pop(0)

        if depth >= max_depth:
            continue

        # Get outgoing links
        neighbors = db.get_neighbors(current_id)

        for link in neighbors:
            next_activation = current_activation * decay * link.weight

            if next_activation < 0.01:
                continue

            # Update activation
            activated[link.target_id] = max(
                activated.get(link.target_id, 0),
                next_activation
            )

            # Track bank activations based on relation type
            for bank in link.relation.affected_banks:
                bank_activations[bank] = (
                    bank_activations.get(bank, 0) + next_activation
                )

            if link.target_id not in visited:
                visited.add(link.target_id)
                frontier.append((link.target_id, next_activation, depth + 1))

    return SpreadingActivation(
        origin=start_entity,
        activated=activated,
        bank_activations=bank_activations
    )
```

### 3.3 Semantic Anchor Extraction

```python
def extract_semantic_anchors(
    entity_id: str,
    max_anchors: int = 20
) -> Dict[str, List[str]]:
    """
    Extract semantic anchors from entity's top Wikipedia links.

    Strategy:
    1. Get all outgoing links from entity
    2. Filter to only significant targets (top 5% by PageRank)
    3. Classify anchors by dimension/type
    4. Higher-tier entities get more anchors
    """
    entity = db.get_entity(entity_id)
    outgoing_links = db.get_neighbors(entity_id, direction="outgoing")

    # Filter to significant targets
    significant_links = [
        link for link in outgoing_links
        if db.get_entity(link.target_id).vital_level <= 5
    ]

    # Sort by weight (link prominence) and target importance
    significant_links.sort(
        key=lambda l: l.weight * db.get_entity(l.target_id).pagerank,
        reverse=True
    )

    # Classify into property bags
    anchors = defaultdict(list)

    for link in significant_links[:max_anchors]:
        target = db.get_entity(link.target_id)
        target_pos = db.get_dimension_positions(link.target_id)

        # Classify by target's primary dimension
        primary_dim = get_primary_dimension(target_pos)

        if primary_dim == "TAXONOMIC":
            anchors["TYPE"].append(target.label)
        elif primary_dim == "SPATIAL":
            anchors["GEOGRAPHY"].append(target.label)
        elif primary_dim == "TEMPORAL":
            anchors["HISTORY"].append(target.label)
        elif primary_dim == "DOMAIN":
            # Further classify by domain path
            domain_path = get_domain_path(target_pos)
            if "Culture" in domain_path:
                anchors["CULTURE"].append(target.label)
            elif "Science" in domain_path:
                anchors["SCIENCE"].append(target.label)
            else:
                anchors["KNOWN_FOR"].append(target.label)

    return dict(anchors)
```

### 3.4 Dimension-to-Bank Mapping

```python
# Mapping from Sparse Wiki dimensions to GSE banks
DIMENSION_TO_BANK = {
    "SPATIAL": "SPATIAL",       # Geographic → SPATIAL bank
    "TEMPORAL": "TEMPORAL",     # Time → TEMPORAL bank
    "TAXONOMIC": "SUBSTANTIVES", # Types → what things ARE
    "SCALE": "QUANTITY",        # Magnitude/scale
    "DOMAIN": "MENTAL",         # Domain knowledge → conceptual reasoning
}

# Relation types to banks
RELATION_TO_BANKS = {
    "IsA": ["SUBSTANTIVES"],
    "PartOf": ["SUBSTANTIVES", "SPATIAL"],
    "AtLocation": ["SPATIAL"],
    "LocatedIn": ["SPATIAL"],
    "UsedFor": ["MENTAL"],
    "CapableOf": ["MENTAL", "ACTIONS"],
    "FieldOf": ["MENTAL"],
    "HasProperty": ["EVALUATORS"],
    "RelatedTo": ["MENTAL"],
    "SimilarTo": ["SUBSTANTIVES"],
}

# EPA to GSE attributes
EPA_TO_ATTRIBUTES = {
    "evaluation": {+1: "GOOD", -1: "BAD"},
    "potency": {+1: "BIG", -1: "SMALL"},
    "activity": {+1: "FAST", -1: "SLOW"},
}
```

---

## 4. Integration with GSE

### 4.1 OOV Detection and Grounding Flow

```
┌──────────────────────────────────────────────────────────────────┐
│                     GSE ENCODING PIPELINE                        │
├──────────────────────────────────────────────────────────────────┤
│                                                                  │
│  Input Text                                                      │
│      │                                                           │
│      ▼                                                           │
│  ┌─────────────────┐                                             │
│  │   Tokenization  │                                             │
│  └────────┬────────┘                                             │
│           │                                                      │
│           ▼                                                      │
│  ┌─────────────────┐      ┌─────────────────────────────────┐    │
│  │   Lexicon       │──────│ OOV Terms (no primitives)       │    │
│  │   Lookup        │      │ "quantum", "entanglement"       │    │
│  └────────┬────────┘      └────────────────┬────────────────┘    │
│           │                                 │                    │
│           │                                 ▼                    │
│           │               ┌─────────────────────────────────┐    │
│           │               │      SPARSE WIKI GROUNDING      │    │
│           │               ├─────────────────────────────────┤    │
│           │               │  1. Entity lookup               │    │
│           │               │  2. Dimension positions         │    │
│           │               │  3. EPA values                  │    │
│           │               │  4. Network spreading           │    │
│           │               │  5. Property bags               │    │
│           │               └────────────────┬────────────────┘    │
│           │                                 │                    │
│           ▼                                 ▼                    │
│  ┌─────────────────────────────────────────────────────────┐     │
│  │              BANK ACTIVATION AGGREGATION                │     │
│  │                                                         │     │
│  │  SPATIAL:      lexicon + grounding spatial positions    │     │
│  │  TEMPORAL:     lexicon + grounding temporal positions   │     │
│  │  SUBSTANTIVES: lexicon + grounding taxonomic types      │     │
│  │  MENTAL:       lexicon + grounding domain knowledge     │     │
│  │  EVALUATORS:   lexicon + grounding EPA values           │     │
│  └────────────────────────────┬────────────────────────────┘     │
│                               │                                  │
│                               ▼                                  │
│                    ┌─────────────────┐                           │
│                    │  Encoded Output │                           │
│                    │  + Confidence   │                           │
│                    │  + Entities     │                           │
│                    └─────────────────┘                           │
│                                                                  │
└──────────────────────────────────────────────────────────────────┘
```

### 4.2 Code Integration

```python
# src/gse_bridge.py integration

class UnifiedGSEEncoder:
    def __init__(self, enable_grounding=True, grounding_threshold=0.7):
        self.enable_grounding = enable_grounding
        self.grounding_threshold = grounding_threshold
        self._grounder = None

    @property
    def grounder(self):
        if self._grounder is None:
            from world_grounding import WorldGrounder
            self._grounder = WorldGrounder()
        return self._grounder

    def encode(self, text: str) -> EncodedInput:
        # Standard GSE encoding
        encoded = self._base_encode(text)

        # Check if grounding needed
        if (self.enable_grounding and
            encoded.confidence < self.grounding_threshold and
            self.grounder.is_available):

            # Ground OOV terms with network enhancement
            enhancement = self.grounder.enhanced_ground_with_network(
                encoded.trace, text, use_spreading=True
            )

            if enhancement.any_grounded:
                # Apply enhancement
                enhanced_act, enhanced_attr, enhanced_conf = (
                    self.grounder.enhance_encoding(
                        encoded.bank_activations,
                        encoded.attributes,
                        encoded.confidence,
                        enhancement
                    )
                )

                encoded.bank_activations = enhanced_act
                encoded.attributes = enhanced_attr
                encoded.confidence = enhanced_conf
                encoded.grounding = enhancement
                encoded.entities.extend(enhancement.entities)

        return encoded
```

---

## 5. Data Sources

### 5.1 Primary Sources

| Source | URL | Content |
|--------|-----|---------|
| Wikipedia Vital Articles | wikipedia.org/wiki/Wikipedia:Vital_articles | Human-curated 5-level hierarchy |
| DBpedia Ontology | databus.dbpedia.org | 768 classes, tree-structured |
| DBpedia Instance Types | downloads.dbpedia.org | Entity → class mappings |
| DBpedia Short Abstracts | downloads.dbpedia.org | Entity descriptions |
| DBpedia Page Links | downloads.dbpedia.org | Internal Wikipedia links |
| ConceptNet | conceptnet.io | 34M semantic relations |

### 5.2 Data Processing Pipeline

```
┌─────────────────┐     ┌─────────────────┐     ┌─────────────────┐
│  Wikipedia      │     │    DBpedia      │     │   ConceptNet    │
│  Vital Articles │     │     Dumps       │     │   Assertions    │
└────────┬────────┘     └────────┬────────┘     └────────┬────────┘
         │                       │                       │
         ▼                       ▼                       ▼
┌─────────────────┐     ┌─────────────────┐     ┌─────────────────┐
│  Parse wikitext │     │  Parse TTL/RDF  │     │  Parse TSV      │
│  Extract titles │     │  Extract types  │     │  Extract edges  │
│  Categorize     │     │  Extract props  │     │  Filter English │
└────────┬────────┘     └────────┬────────┘     └────────┬────────┘
         │                       │                       │
         └───────────────────────┼───────────────────────┘
                                 │
                                 ▼
                    ┌─────────────────────────┐
                    │   ENTITY RESOLUTION     │
                    │   Match entities across │
                    │   sources by label      │
                    └────────────┬────────────┘
                                 │
                                 ▼
                    ┌─────────────────────────┐
                    │   DIMENSION EXTRACTION  │
                    │   Build position trees  │
                    │   Compute EPA values    │
                    └────────────┬────────────┘
                                 │
                                 ▼
                    ┌─────────────────────────┐
                    │   NETWORK BUILDING      │
                    │   Create entity links   │
                    │   Filter to significant │
                    └────────────┬────────────┘
                                 │
                                 ▼
                    ┌─────────────────────────┐
                    │   SQLite DATABASE       │
                    │   sparse_wiki.db        │
                    └─────────────────────────┘
```

---

## 6. Performance Characteristics

### 6.1 Query Performance

| Operation | Time | Notes |
|-----------|------|-------|
| Simple lookup | 0.05-0.1ms | Label → entity match |
| Context grounding | 0.1-0.5ms | With disambiguation |
| Spreading activation | 1-10ms | 2-hop, ~200 entities |
| Full OOV grounding | 5-50ms | Multiple terms + spreading |

### 6.2 Scalability

```
Current: 250K entities
  - Lookup: O(1) with hash index
  - Spreading: O(E) where E = edges traversed
  - Database size: 350MB

Projected at 1M entities:
  - Lookup: O(1) - unchanged
  - Spreading: O(E) - slightly longer paths
  - Database size: ~1.5GB

Query time scaling:
  - Index lookups: Constant
  - Spreading activation: Linear in network density
  - Memory: Proportional to entity count
```

### 6.3 Optimization Strategies

1. **Pre-computed spreading matrices** for top-tier entities
2. **Caching** of frequently accessed entities
3. **Batch processing** for multiple OOV terms
4. **Index optimization** on (label, dimension, relation)

---

## 7. Semantic Anchors System (Implemented)

### 7.1 Overview

Semantic anchors are property bag decompositions derived from Wikipedia page links. Each entity gets a set of conceptual tags representing its most important associations.

**Example - Paris:**
```
TYPE:       [City], [Capital]
CULTURE:    [French], [European]
KNOWN_FOR:  [Fashion], [Food], [Art], [Eiffel Tower]
HISTORY:    [French Revolution], [Napoleon], [Enlightenment]
GEOGRAPHY:  [Seine], [France], [Europe]
```

**Key Insight**: Wikipedia editors chose these links because they represent the most important semantic associations. By filtering to only top-tier targets (top 5% of articles by PageRank), we get clean, meaningful decompositions.

### 7.2 Dictionary-Encoded Schema

To optimize storage and query performance, anchors use **dictionary encoding**:

```sql
-- Anchor Dictionary: Store each label string ONCE
-- Saves gigabytes when anchors like "French Revolution" appear 50,000 times
CREATE TABLE anchor_dictionary (
    anchor_id INTEGER PRIMARY KEY AUTOINCREMENT,
    label TEXT UNIQUE NOT NULL,     -- Human-readable label (stored once)
    entity_id TEXT,                 -- Link to entity if it exists in our DB
    category TEXT                   -- TYPE, GEOGRAPHY, HISTORY, KNOWN_FOR, etc.
);

CREATE INDEX idx_anchor_dict_label ON anchor_dictionary(label);
CREATE INDEX idx_anchor_dict_entity ON anchor_dictionary(entity_id);
CREATE INDEX idx_anchor_dict_category ON anchor_dictionary(category);

-- Entity Anchors: Lightweight integer references
-- Each row is ~20 bytes instead of ~50+ bytes with strings
CREATE TABLE entity_anchors (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    entity_id TEXT NOT NULL,        -- Source entity
    anchor_id INTEGER NOT NULL,     -- Foreign key to dictionary
    weight REAL DEFAULT 1.0,        -- Importance weight
    source TEXT DEFAULT 'pagelinks',
    UNIQUE(entity_id, anchor_id),
    FOREIGN KEY(anchor_id) REFERENCES anchor_dictionary(anchor_id)
);

CREATE INDEX idx_entity_anchors_entity ON entity_anchors(entity_id);
CREATE INDEX idx_entity_anchors_anchor ON entity_anchors(anchor_id);

-- Compatibility View: Query as if it were denormalized
CREATE VIEW semantic_anchors AS
SELECT
    ea.id,
    ea.entity_id,
    ad.category as anchor_type,
    ad.entity_id as anchor_entity_id,
    ad.label as anchor_label,
    ea.weight,
    ea.source
FROM entity_anchors ea
JOIN anchor_dictionary ad ON ea.anchor_id = ad.anchor_id;
```

**Benefits of Dictionary Encoding:**
- **Space savings**: 4-byte integer vs 15+ byte strings per link
- **Query speed**: Integer comparisons are significantly faster
- **Reverse lookups**: Instantly find all entities tagged with "Revolution"
- **Deduplication**: String stored once regardless of usage frequency

### 7.3 Hierarchical Decomposition Density

Higher-tier entities get richer decomposition (more anchors):

```python
ANCHORS_BY_TIER = {
    1: 50,   # Top 10 entities: rich decomposition
    2: 40,   # 100 entities
    3: 30,   # 1000 entities
    4: 20,   # 10000 entities
    5: 15,   # 50000 entities
    6: 10,   # DBpedia entities
    7: 5,    # ConceptNet concepts
}
```

**Rationale**: Tier 1 entities like "Earth" or "Human" need many anchors to capture their broad semantic scope. Tier 6 entities are more specific and need fewer.

### 7.4 Anchor Type Classification

Anchors are classified by the target entity's primary dimension:

```python
ANCHOR_TYPES = {
    "TAXONOMIC": "TYPE",       # What type of thing (Person, City, Event)
    "SPATIAL": "GEOGRAPHY",    # Where (France, Europe, Pacific)
    "TEMPORAL": "HISTORY",     # When (French Revolution, 19th century)
    "DOMAIN": "KNOWN_FOR",     # What domain (Science, Fashion, Politics)
    "SCALE": "SCOPE",          # How significant (Local, National, Global)
}
```

### 7.5 Data Source: DBpedia Page Links

Anchors are extracted from DBpedia's page-links dataset:
- **Source**: `wikilinks_lang=en.ttl.bz2` (~1.7GB compressed)
- **Contains**: ~200M internal Wikipedia links
- **Processing**:
  1. Parse each link (source → target)
  2. Filter to entities in our database
  3. Keep only links to top-tier targets (Tier 1-5)
  4. Weight by target's PageRank score
  5. Store top N links per entity based on tier

### 7.6 Usage Examples

```python
# Query anchors for an entity
def get_entity_anchors(db, entity_id: str) -> Dict[str, List[str]]:
    cursor = db.execute("""
        SELECT ad.category, ad.label
        FROM entity_anchors ea
        JOIN anchor_dictionary ad ON ea.anchor_id = ad.anchor_id
        WHERE ea.entity_id = ?
        ORDER BY ea.weight DESC
    """, (entity_id,))

    anchors = defaultdict(list)
    for category, label in cursor:
        anchors[category].append(label)
    return dict(anchors)

# Find all entities with a specific anchor
def find_entities_with_anchor(db, anchor_label: str) -> List[str]:
    cursor = db.execute("""
        SELECT ea.entity_id
        FROM entity_anchors ea
        JOIN anchor_dictionary ad ON ea.anchor_id = ad.anchor_id
        WHERE ad.label = ?
    """, (anchor_label,))
    return [row[0] for row in cursor]
```

### 7.7 Bidirectional Link Weighting

Links that go both ways are stronger semantic associations:

```python
def compute_link_strength(source_id: str, target_id: str) -> float:
    """
    Einstein → Physics (strong)
    Physics → Einstein (also present = bidirectional = very strong)
    """
    forward = db.link_exists(source_id, target_id)
    backward = db.link_exists(target_id, source_id)

    if forward and backward:
        return 2.0  # Bidirectional = very strong association
    elif forward or backward:
        return 1.0  # Unidirectional
    else:
        return 0.0  # No link
```

## 8. Future Enhancements

### 8.1 First-Paragraph Link Prioritization

Weight links by position in the Wikipedia article:
- First sentence: 3x weight
- First paragraph: 2x weight
- Later paragraphs: 1x weight

### 8.2 Infobox Property Extraction

Extract structured properties from DBpedia infoboxes:
- `birthplace`, `capital_of`, `located_in`
- Map to our dimension trees automatically

### 8.3 Category-Based Anchors

Derive additional anchors from Wikipedia categories:
- `[Category:Fashion_capitals]` → KNOWN_FOR: [Fashion]
- `[Category:21st-century_establishments]` → HISTORY: [21st century]

---

## 9. File Structure

```
relational-ai/
├── src/
│   ├── sparse_wiki/
│   │   ├── __init__.py
│   │   ├── models.py          # Dimension, Entity, Position, EPA models
│   │   ├── database.py        # SQLite schema and operations
│   │   ├── lookup.py          # Entity grounding and queries
│   │   ├── network.py         # Relational network and spreading activation
│   │   ├── merkle.py          # Hash generation for verification
│   │   └── ingestion/
│   │       ├── __init__.py
│   │       ├── vital_articles.py  # Parse Wikipedia Vital Articles
│   │       ├── dbpedia.py         # Parse DBpedia dumps
│   │       ├── builder.py         # Build pipeline orchestration
│   │       └── dimensions/
│   │           ├── spatial.py     # SPATIAL tree extraction
│   │           ├── temporal.py    # TEMPORAL positions
│   │           ├── taxonomic.py   # TAXONOMIC tree from ontology
│   │           ├── scale.py       # SCALE from PageRank
│   │           ├── domain.py      # DOMAIN trees from categories
│   │           └── epa.py         # EPA value extraction
│   │
│   └── world_grounding.py     # Bridge to GSE encoder
│
├── scripts/
│   ├── expand_sparse_wiki.py      # Download Vital Articles
│   ├── expand_with_dbpedia.py     # Add Tier 6 from DBpedia
│   ├── expand_with_conceptnet.py  # Add network from ConceptNet
│   ├── build_semantic_anchors.py  # Build property bags from Wikipedia links
│   └── test_world_grounding_integration.py
│
└── data/
    └── sparse_wiki/
        ├── sparse_wiki.db         # Main database
        ├── vital_articles/        # Downloaded Vital Articles
        ├── dbpedia/               # DBpedia dumps
        └── conceptnet/            # ConceptNet assertions
```

---

## 10. Usage Examples

### 10.1 Basic Grounding

```python
from sparse_wiki.lookup import SparseWikiLookup

lookup = SparseWikiLookup("data/sparse_wiki.db")

# Ground a term
result = lookup.ground("Paris", context="the fashion capital of France")
print(f"Best match: {result.best_match.entity.label}")
print(f"Score: {result.best_match.score}")
print(f"Candidates: {len(result.candidates)}")
```

### 10.2 Spreading Activation

```python
from sparse_wiki.network import EntityNetwork

network = EntityNetwork("data/sparse_wiki.db")

# Spread from Physics
result = network.spread_activation("Q_Physics", decay=0.5, max_depth=2)

print("Top activated entities:")
for entity_id, activation in result.top_entities(10):
    print(f"  {activation:.3f}: {entity_id}")

print("\nBank activations:")
for bank, activation in result.bank_activations.items():
    print(f"  {bank}: {activation:.3f}")
```

### 10.3 GSE Integration

```python
from gse_bridge import UnifiedGSEEncoder

encoder = UnifiedGSEEncoder(enable_grounding=True)

# Encode with automatic OOV grounding
result = encoder.encode("The physics of quantum entanglement")

print(f"Confidence: {result.confidence:.3f}")
print(f"Entities: {result.entities}")
print(f"Grounding used: {result.has_grounding}")

if result.has_grounding:
    print(f"Grounded terms: {[t.entity.label for t in result.grounding.grounded_terms]}")
```

---

## 11. References

- **Ranganathan's Colon Classification** - Faceted classification theory
- **Osgood's Semantic Differential** - EPA (Evaluation/Potency/Activity)
- **Wikipedia Vital Articles** - https://en.wikipedia.org/wiki/Wikipedia:Vital_articles
- **DBpedia** - https://www.dbpedia.org/
- **ConceptNet** - https://conceptnet.io/
- **WikiLinkGraphs** - https://arxiv.org/abs/1902.04298
- **KBpedia** - https://kbpedia.org/

---

*This document describes the Sparse Wikipedia World Ontology System as implemented in the Relational AI project. For the latest code, see the repository source files.*

## Related Concepts

- [[sparse-wiki]] — Sparse Wikipedia ontology design and theory
- [[relational-ai]] — Parent system architecture using Sparse Wiki for OOV grounding
- [[Geometric Semantic Encoding]] — Semantic encoding layer that routes to Sparse Wiki
