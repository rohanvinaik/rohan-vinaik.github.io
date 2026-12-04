---
tags: [paper, reference]
type: reference
stream: semantic-ai
concepts: [Geometric Semantic Encoding, Multi-Scale Lens Architecture, Negative Learning]
---

# GSE Learning System Summary

## Overview

The GSE (Geometric Semantic Encoding) Learning System implements Hebbian learning networks at multiple scales of linguistic analysis, trained from a teaching corpus to develop characteristic "accents" or learned behavior profiles.

**Teaching Session Completed**: 2026-01-04
**Profile**: default
**Total Epochs**: 72
**Total Duration**: 27.4 seconds
**Words Processed**: 8,353,521
**Network Updates**: 487,298

---

## Architecture

### Scale-Specific Learning Networks

The system employs five Hebbian learning networks operating at different linguistic scales:

| Network | Dimensions | Nodes | Domain |
|---------|-----------|-------|--------|
| TextScaleNetwork | 12×12 | 144 | Genre, register, domain |
| ParagraphScaleNetwork | 15×15 | 225 | RST discourse relations |
| SentenceScaleNetwork | 10×10 | 100 | Syntactic structure |
| WordScaleNetwork | 24×24 | 576 | Semantic primitive co-occurrence |
| OrchestratorNetwork | 36×36 | 1,296 | Cross-scale coordination |

**Total parameters**: 2,341 learnable weights

### Learning Mechanism

All networks use Hebbian learning with weight decay:

```
Δw_ij = η × x_i × x_j        (Hebbian update)
w_ij ← w_ij × (1 - λ)        (Weight decay)
```

- Learning rate (η): 0.01
- Decay rate (λ): 0.001
- Activation function: tanh (bounded output)

---

## Network Primitives

### TextScaleNetwork (12 nodes)

**Genre**: NARRATIVE, EXPOSITORY, ARGUMENTATIVE, DESCRIPTIVE
**Register**: FORMAL, INFORMAL, TECHNICAL, COLLOQUIAL
**Domain**: ACADEMIC, LITERARY, JOURNALISTIC, CONVERSATIONAL

### ParagraphScaleNetwork (15 nodes)

**RST Relations**: ELABORATION, BACKGROUND, CIRCUMSTANCE, CAUSE, RESULT, PURPOSE, CONDITION, CONCESSION, CONTRAST, COMPARISON, SEQUENCE, CONJUNCTION, DISJUNCTION, RESTATEMENT, SUMMARY

### SentenceScaleNetwork (10 nodes)

**Core Structure**: SYN_SUBJ, SYN_PRED, SYN_OBJ, SYN_COMPL
**Modification**: SYN_ADJ_MOD, SYN_ADV_MOD, SYN_DET
**TAM Features**: SYN_TENSE_PAST, SYN_ASPECT_PERF, SYN_MOOD_INTER

### WordScaleNetwork (24 nodes)

**Substantives**: SOMEONE, SOMETHING, PART
**Quantity**: ONE, QUANTITY
**Evaluators**: GOOD, BIG
**Mental**: THINK, FEEL, KNOW, WANT, INFER
**Action**: DO, BE, MOVE, SAY, ALIVE
**Temporal**: BEFORE, MOMENT, START
**Spatial**: WHERE, ABOVE, TOWARD, WITH
**Logical**: NOT, BECAUSE, CAUSE, MUST, CERTAINTY
**Hierarchy**: HIER_PLUS, HIER_MINUS, INTENSITY

### OrchestratorNetwork (36 nodes)

**Scale Routing** (4): ROUTE_TEXT, ROUTE_PARA, ROUTE_SENT, ROUTE_WORD
**Task Types** (8): CLASSIFY, EXTRACT, COMPARE, GENERATE, SUMMARIZE, TRANSLATE, ANSWER, DECOMPOSE
**Confidence** (4): HIGH, MEDIUM, LOW, AMBIGUOUS
**Combination** (8): BUNDLE, BIND, PERMUTE, WEIGHT, NEGATE, PROJECT, AVERAGE, SELECT
**Error Handling** (4): RETRY, FALLBACK, ESCALATE, ACCEPT
**Context** (8): PRIOR, POSTERIOR, RESET, CACHE_HIT, CACHE_MISS, FREQUENCY, RECENCY, SIMILARITY

---

## Teaching Methodology

### Corpus Composition

| Type | Count | Size | Description |
|------|-------|------|-------------|
| Text Files | 70 | ~3 MB | Technical, philosophical, personal |
| Claude Conversations | 1 | 262 MB | Claude AI conversation export |
| GPT Conversations | 1 | 229 MB | GPT conversation export |

### Epoch Strategy

- **One document per epoch**: Each document is processed completely before moving to the next
- **Random ordering**: Documents shuffled with seed 42 for reproducibility
- **JSON placement**: Large conversation files at epochs 27 and 54 (1/3 and 2/3 through)
- **Behavior tracking**: Network state captured before/after each epoch

### Processing Pipeline

```
Document → Split Paragraphs → Split Sentences → Extract Features → Learn

For each document:
  1. Extract text-level features (genre, register, domain)
  2. Learn at text network

  For each paragraph:
    3. Extract discourse features (RST cues)
    4. Learn at paragraph network

    For each sentence:
      5. Extract syntactic features (structure patterns)
      6. Learn at sentence network

  7. Update orchestrator (scale coordination)
```

---

## Teaching Session Results

### Processing Statistics

| Metric | Value |
|--------|-------|
| Total epochs | 72 |
| Paragraphs processed | 34,206 |
| Sentences processed | 422,322 |
| Words processed | 8,353,521 |
| Network updates | 487,298 |

### Network Final State

| Network | Updates | Weight Norm | Top Associations |
|---------|---------|-------------|------------------|
| Text | 27,595 | 1.9743 | COLLOQUIAL↔CONVERSATIONAL (0.77) |
| Paragraph | 34,206 | 9.3334 | PURPOSE↔CIRCUMSTANCE (0.37) |
| Sentence | 422,322 | 1.7262 | SYN_SUBJ↔SYN_TENSE_PAST (1.18) |
| Word | 0 | 0.3168 | (untrained - requires lexicon integration) |
| Orchestrator | 3,175 | 24.6282 | (cross-scale coordination) |

### JSON File Processing

| Epoch | File | Duration | Words |
|-------|------|----------|-------|
| 27 | claude_conversations.json | 11.2s | 3,702,609 |
| 54 | gpt_conversations.json | 14.5s | 4,331,968 |

---

## Epoch-by-Epoch Behavior Tracking

### Early Epochs (1-10)

| Epoch | Document | Updates | Sentences | Δ Text |
|-------|----------|---------|-----------|--------|
| 1 | cognitive_profile.txt | 266 | 168 | -0.0001 |
| 2 | turtling.txt | 46 | 37 | +0.0001 |
| 3 | ai_philosophy_summary copy.txt | 155 | 92 | -0.0001 |
| 4 | old_telehealth.txt | 217 | 214 | +0.0002 |
| 5 | ambient_ai.txt | 366 | 336 | -0.0001 |
| 6 | fungal_filter.txt | 48 | 21 | +0.0003 |
| 7 | mycology.txt | 79 | 60 | +0.0003 |
| 8 | dudes_mind.txt | 145 | 103 | -0.0001 |
| 9 | dimension_reduction.txt | 72 | 67 | -0.0001 |
| 10 | sarah_connor.txt | 252 | 187 | -0.0001 |

### Major JSON Epochs

| Epoch | Document | Updates | Words | Duration |
|-------|----------|---------|-------|----------|
| 27 | claude_conversations.json | 26,969 | 3,702,609 | 11.2s |
| 54 | gpt_conversations.json | 35,285 | 4,331,968 | 14.5s |

### Final Epochs (68-72)

| Epoch | Document | Updates | Sentences | Δ Text |
|-------|----------|---------|-----------|--------|
| 68 | home_creative_hacks.txt | 55 | 40 | -0.0020 |
| 69 | kimaiya.txt | 277 | 165 | -0.0013 |
| 70 | life_checklist.txt | 15 | 11 | -0.0007 |
| 71 | ai_chip_design.txt | 173 | 158 | -0.0020 |
| 72 | coec_thesis.txt | 890 | 778 | -0.0020 |

---

## Learned Associations

### Text Network - Top Associations

The text network learned that:
- **COLLOQUIAL ↔ CONVERSATIONAL** (0.766): Informal language strongly associates with conversational domain
- **CONVERSATIONAL ↔ INFORMAL** (0.688): Conversational text tends to be informal
- **TECHNICAL ↔ FORMAL** (0.510): Technical writing associates with formal register

### Paragraph Network - Top Associations

The paragraph network learned discourse patterns:
- **PURPOSE ↔ CIRCUMSTANCE** (0.371): Purpose statements often co-occur with circumstantial context
- **CONJUNCTION ↔ SEQUENCE** (0.326): Additive relations associate with sequential structure
- **CAUSE ↔ RESULT** (0.253): Causal reasoning patterns

### Sentence Network - Top Associations

The sentence network learned syntactic patterns:
- **SYN_SUBJ ↔ SYN_TENSE_PAST** (1.176): Past tense strongly associates with subjects
- **SYN_PRED ↔ SYN_OBJ** (0.175): Predicates associate with objects
- **SYN_MOOD_INTER ↔ SYN_DET** (0.161): Questions often involve determiners

---

## Profile System ("Accents")

The system supports multiple independent learned behavior profiles:

### Profile Management

```python
from gse.profiles import ProfileManager

manager = ProfileManager(profiles_dir="data/profiles")

# Create new profile
manager.create_profile("technical_writing")

# Clone from existing
manager.create_profile("formal_academic", clone_from="default")

# Switch active profile
manager.switch_profile("technical_writing")

# List all profiles
profiles = manager.list_profiles()
```

### Profile Storage Structure

```
data/profiles/
├── default/
│   ├── metadata.json
│   ├── text_network.json
│   ├── paragraph_network.json
│   ├── sentence_network.json
│   ├── word_network.json
│   └── orchestrator.json
├── technical_writing/
│   └── ...
└── casual_chat/
    └── ...
```

### Teaching a New Profile

```bash
# Create and teach new profile
python scripts/teach_networks.py --corpus /path/to/corpus --profile casual_chat

# Show profile statistics
python scripts/teach_networks.py --summary --profile casual_chat

# List all profiles
python scripts/teach_networks.py --list
```

---

## Usage Examples

### Teaching Networks

```python
from gse.teaching import NetworkTeacher
from gse.profiles import ProfileManager

# Initialize
manager = ProfileManager()
teacher = NetworkTeacher(manager, profile_name="default")

# Teach from corpus
session = teacher.teach(
    corpus_dir="/path/to/corpus",
    json_files={27: "conversations.json"},
    random_seed=42,
)

# Get behavior summary
behavior = teacher.get_behavior_summary()
print(behavior["text_network"]["top_associations"])
```

### Feature Extraction

```python
from gse.teaching import FeatureExtractor

extractor = FeatureExtractor()

# Text-level features
text_features = extractor.extract_text_features(document)
# Returns: {"FORMAL": 0.7, "TECHNICAL": 0.9, "ACADEMIC": 0.6}

# Paragraph features
para_features = extractor.extract_paragraph_features(paragraph)
# Returns: {"CAUSE": 0.8, "RESULT": 0.6}

# Sentence features
sent_features = extractor.extract_sentence_features(sentence)
# Returns: {"SYN_SUBJ": 1.0, "SYN_PRED": 0.9, "SYN_TENSE_PAST": 0.7}
```

### Network Activation

```python
from gse.patterns.networks_v2 import TextScaleNetwork

text_net = TextScaleNetwork()

# Learn pattern
text_net.learn({"FORMAL": 1.0, "TECHNICAL": 0.8, "ACADEMIC": 0.9})

# Get associations
associations = text_net.get_associations("FORMAL", top_k=5)
# Returns: [("TECHNICAL", 0.52), ("ACADEMIC", 0.41), ...]

# Activate (predict)
output = text_net.activate({"FORMAL": 1.0, "TECHNICAL": 0.8})
# Returns: {"ACADEMIC": 0.67, "EXPOSITORY": 0.23, ...}
```

---

## Files Created

| File | Description |
|------|-------------|
| `gse/profiles/__init__.py` | Profile module exports |
| `gse/profiles/profile_manager.py` | Multi-profile management system |
| `gse/teaching/__init__.py` | Teaching module exports |
| `gse/teaching/feature_extractor.py` | Scale-appropriate feature extraction |
| `gse/teaching/teacher.py` | Epoch-based teaching with tracking |
| `gse/teaching/conversation_processor.py` | Large JSON file processing |
| `scripts/teach_networks.py` | CLI teaching script |
| `data/profiles/default/` | Trained default profile |
| `data/teaching_sessions/` | Session logs |

---

## Future Work

1. **Word Network Integration**: Connect lexicon primitive lookups to word network learning
2. **Encoder/Decoder Integration**: Use learned weights during encoding/decoding
3. **Profile Merging**: Combine multiple profiles with weighted averaging
4. **Cognitive Signatures**: Characterize text by network activation patterns
5. **Translationese Detection**: Compare native vs. translated activation signatures
6. **Data Curation**: Use network confidence for cognitive complexity scoring

---

## References

- Wierzbicka, A. (1996). Semantics: Primes and Universals
- Mann, W. & Thompson, S. (1988). Rhetorical Structure Theory
- Hebb, D.O. (1949). The Organization of Behavior
- Plate, T. (2003). Holographic Reduced Representations

## Related Concepts

- [[Geometric Semantic Encoding]] -- Teaching corpus for Hebbian learning
- [[Multi-Scale Lens Architecture]] -- Five scale-specific learning networks
- [[Negative Learning]] -- Hebbian association without gradient descent
