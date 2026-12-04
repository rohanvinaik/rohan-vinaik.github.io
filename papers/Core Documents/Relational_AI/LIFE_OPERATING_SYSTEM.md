---
tags: [paper, reference]
type: reference
stream: meaning-interface
concepts: [relational-ai, Quest, Society of Mind, Geometric Semantic Encoding]
---

# Relational AI: Life Operating System

## A Personal AGI Platform for Comprehensive Life Management

**Author**: Rohan Vinaik
**Version**: 6.0 (Enhanced Life Database + Personal Intelligence)
**Date**: January 7, 2026
**Status**: **ACTIVE** — Core systems operational, Enhanced Life Database complete (49+ tables)

---

## Executive Summary

Relational AI is a comprehensive **Life Operating System (Life OS)** enhanced with features from the **ELLMO** project (Emergent Life Learning & Management Orchestrator). The system provides:

1. **Passively collects** life context (SenseOrgan apps, HealthKit, environmental sensors)
2. **Actively learns** from experience (overnight dreaming/teaching sessions)
3. **Proactively assists** (System→User notifications without being asked)
4. **Manages all life domains** (health, tasks, finances, home, relationships, career)
5. **Gamifies life tracking** (XP, levels, achievements, quests)
6. **Adapts to user state** (consciousness simulation, emotional valence)
7. **Supports neurodiversity** (ADHD/autism-friendly cassettes and modes)

This document describes the complete architecture including the ELLMO Integration: gamification engine, consciousness simulation, cassette system, adaptive interventions, NLP pipeline, delivery system, and pattern learning.

---

## Part I: System Overview

### 1.1 The Vision: Personal AGI as Life OS

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                  RELATIONAL AI: ELLMO-ENHANCED LIFE OPERATING SYSTEM         │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│  ┌─────────────────────────────────────────────────────────────────────┐   │
│  │                    PASSIVE CONTEXT LAYER                             │   │
│  │  SenseOrgan (iOS/macOS) | HealthKit | Smart Home | Environmental    │   │
│  │                                                                       │   │
│  │  ┌─────────────────────────────────────────────────────────────┐     │   │
│  │  │ CONSCIOUSNESS LAYER (ELLMO)                                  │     │   │
│  │  │  • Attention focus tracking    • Working memory (7±2 items) │     │   │
│  │  │  • Emotional valence (-1 to +1) • Cognitive load estimation │     │   │
│  │  └─────────────────────────────────────────────────────────────┘     │   │
│  └─────────────────────────────────────────────────────────────────────┘   │
│                                      │                                      │
│                         Real-time context stream                           │
│                                      ▼                                      │
│  ┌─────────────────────────────────────────────────────────────────────┐   │
│  │                    RELATIONAL AI CORE                                │   │
│  │                                                                       │   │
│  │   Layer 0: GSE Encoding (8192-D semantic vectors)                    │   │
│  │   Layer 1: Math Agents (Hopfield, Kuramoto, Set-theoretic)          │   │
│  │   Layer 2: Society of Mind (8 networks, story orchestration)        │   │
│  │                                                                       │   │
│  │   + Uncertainty Resolution (42/42 tests)                             │   │
│  │   + Dreaming System (49/49 tests)                                    │   │
│  │   + K-Line Memory (5,895+ patterns)                                  │   │
│  │   + NLP Pipeline (intent parsing, entity extraction)                 │   │
│  │   + Pattern Learning (behavioral detection, action prediction)       │   │
│  └─────────────────────────────────────────────────────────────────────┘   │
│                                      │                                      │
│  ┌─────────────────────────────────────────────────────────────────────┐   │
│  │                    PROCESSING LAYER (ELLMO)                          │   │
│  │                                                                       │   │
│  │  ┌──────────────────┐ ┌──────────────────┐ ┌──────────────────┐     │   │
│  │  │ CASSETTE SYSTEM  │ │ ADAPTIVE ENGINE  │ │ GAMIFICATION     │     │   │
│  │  │ • HyperfocusMode │ │ • User modeling  │ │ • XP & Levels    │     │   │
│  │  │ • ChaosNavigator │ │ • A/B testing    │ │ • Achievements   │     │   │
│  │  │ • PatternHunter  │ │ • Tone adaption  │ │ • Quests         │     │   │
│  │  │ • EnergyTracker  │ │ • Effectiveness  │ │ • Streaks        │     │   │
│  │  └──────────────────┘ └──────────────────┘ └──────────────────┘     │   │
│  └─────────────────────────────────────────────────────────────────────┘   │
│                                      │                                      │
│              ┌───────────────────────┼───────────────────────┐             │
│              ▼                       ▼                       ▼             │
│  ┌───────────────────┐  ┌───────────────────┐  ┌───────────────────┐      │
│  │  USER → SYSTEM    │  │  SYSTEM → USER    │  │  OVERNIGHT        │      │
│  │  (NLP + Routing)  │  │  (Adaptive+Escal) │  │  (Learning)       │      │
│  └───────────────────┘  └───────────────────┘  └───────────────────┘      │
│                                                                             │
│  ┌─────────────────────────────────────────────────────────────────────┐   │
│  │                    DELIVERY LAYER (ELLMO)                            │   │
│  │  Progressive Escalation | Multi-Channel | Gamified Dashboard         │   │
│  └─────────────────────────────────────────────────────────────────────┘   │
│                                                                             │
│  ┌─────────────────────────────────────────────────────────────────────┐   │
│  │                    LIFE DATA DOMAINS                                 │   │
│  │                                                                       │   │
│  │   Health & Wellness    │  Tasks & Projects   │  Financial           │   │
│  │   Home Management      │  Relationships      │  Professional        │   │
│  │   Learning & Growth    │  Emotional          │  Environmental       │   │
│  │                                                                       │   │
│  └─────────────────────────────────────────────────────────────────────┘   │
│                                                                             │
│  ┌─────────────────────────────────────────────────────────────────────┐   │
│  │                    SURFACE (LLM Translation)                         │   │
│  │  Claude as mouth, not mind | MCP Server (73+ tools) | Voice profiles│   │
│  └─────────────────────────────────────────────────────────────────────┘   │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

### 1.2 Three Modes of Operation

| Mode | Direction | Description | Status |
|------|-----------|-------------|--------|
| **User → System** | Query-response | User asks, system responds | Operational |
| **System → User** | Proactive notification | System initiates based on context | Operational |
| **Overnight Learning** | Background dreaming | System consolidates and learns | Operational |

### 1.3 Current System Status (January 7, 2026)

| Component | Status | Key Metrics |
|-----------|--------|-------------|
| **GSE Encoding** | Operational | 8192-D vectors, 8 banks |
| **Society of Mind** | Operational | 8 networks, 0.994 sync order |
| **K-Line Memory** | Growing | 5,895+ patterns, 51+ sessions |
| **Uncertainty System** | Complete | 42/42 tests passing |
| **Dreaming System** | Complete | 49/49 tests passing |
| **Overnight Training** | Operational | 91.1% avg confidence |
| **Proactive Interventions** | Operational | 0.80-1.00 quality scores |
| **MCP Server** | Deployed | 73+ tools available |
| **SenseOrgan (macOS)** | Ready | All sensors implemented |
| **SenseOrgan (iOS)** | Scaffolded | Needs UI completion |

#### ELLMO Integration Components

| Component | Status | Key Metrics |
|-----------|--------|-------------|
| **Gamification Engine** | Complete | XP, levels, achievements, quests |
| **Consciousness Layer** | Complete | Attention, working memory, valence |
| **Cassette System** | Complete | 4 cassettes (Hyperfocus, Chaos, Pattern, Energy) |
| **Adaptive Interventions** | Complete | User modeling, A/B testing, tone adaptation |
| **Delivery System** | Complete | Progressive escalation, multi-channel routing |
| **NLP Pipeline** | Complete | 76/76 tests passing |
| **Pattern Learning** | Complete | 41/41 tests passing |

---

## Part II: Overnight Learning System

### 2.1 Architecture

The overnight system runs extended training sessions while the user sleeps:

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                         OVERNIGHT EXPERIENCE SYSTEM                          │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│  ┌─────────────────────────────────────────────────────────────────────┐   │
│  │                    PHASE 1: User→System Training                     │   │
│  │                                                                       │   │
│  │   1. Generate contextual queries (time-aware, category-diverse)     │   │
│  │   2. Process through full pipeline (GSE → Society → Resolution)     │   │
│  │   3. Evaluate response grounding & confidence                        │   │
│  │   4. Store successful patterns as K-lines                            │   │
│  │   5. Log metrics for analysis                                        │   │
│  │                                                                       │   │
│  │   Recent Results: 91.1% confidence, 100% success rate               │   │
│  └─────────────────────────────────────────────────────────────────────┘   │
│                                      │                                      │
│                                      ▼                                      │
│  ┌─────────────────────────────────────────────────────────────────────┐   │
│  │                    PHASE 2: System→User Training                     │   │
│  │                                                                       │   │
│  │   1. Poll SenseOrgan for real-time passive context                   │   │
│  │   2. Identify proactive intervention opportunities                   │   │
│  │   3. Generate contextual notifications (using LLM)                   │   │
│  │   4. Evaluate message quality (relevance, actionability)             │   │
│  │   5. Store high-quality patterns as K-lines                          │   │
│  │                                                                       │   │
│  │   Recent Results: 0.80-1.00 quality scores                           │   │
│  └─────────────────────────────────────────────────────────────────────┘   │
│                                      │                                      │
│                                      ▼                                      │
│  ┌─────────────────────────────────────────────────────────────────────┐   │
│  │                    K-LINE SYNC TO DAEMON                             │   │
│  │                                                                       │   │
│  │   Pipeline → /api/klines/store → Daemon HopfieldKLines              │   │
│  │   Persistent memory across sessions                                  │   │
│  │   Current: 51+ synced K-lines with 0.985 avg strength               │   │
│  └─────────────────────────────────────────────────────────────────────┘   │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

### 2.2 Query Generation System

The overnight system generates diverse, contextual queries:

```python
EXPERIENCE_CATEGORIES = {
    "time_management": {
        "templates": [
            "What should I focus on {time_context}?",
            "Help me plan my {time_period}",
            "What's the most important thing to do right now?",
        ],
        "context_aware": True,
        "weight": 1.5,  # Higher priority
    },
    "task_management": {
        "templates": [
            "Break down '{task}' into actionable steps",
            "What tasks am I likely forgetting?",
            "Help me prioritize these tasks: {task_list}",
        ],
        "requires_context": ["active_tasks"],
    },
    "health_wellness": {
        "templates": [
            "Based on my recent patterns, what should I do for energy?",
            "Suggest a break activity given my current state",
        ],
        "requires_context": ["health_data", "time_of_day"],
    },
    # ... 15+ categories
}
```

### 2.3 Session Metrics

Each overnight session produces detailed metrics:

```json
{
  "session_id": "session_20260107_094958",
  "duration_hours": 4.0,
  "mode": "both",
  "phase1_metrics": {
    "total_queries": 50,
    "successful_responses": 50,
    "average_confidence": 0.911,
    "grounded_rate": 0.90,
    "average_llm_latency_ms": 64847
  },
  "phase2_metrics": {
    "proactive_attempts": 20,
    "high_quality_messages": 18,
    "average_quality_score": 0.85
  },
  "klines_stored": 51,
  "categories_covered": [
    "time_management",
    "task_management",
    "health_wellness",
    "communication",
    "metacognitive"
  ]
}
```

### 2.4 Running the Overnight System

```bash
# Run for 8 hours (overnight)
PYTHONPATH="./src:/Users/rohanvinaik/gse:$PYTHONPATH" \
    python scripts/overnight_experience.py \
    --duration 8 \
    --mode both \
    --model qwq:32b

# Monitor progress
python scripts/monitor.py
```

---

## Part III: Proactive Intervention System

### 3.1 System → User Flow

The proactive system identifies opportunities to help without being asked:

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                     PROACTIVE INTERVENTION PIPELINE                          │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│   1. PASSIVE CONTEXT POLLING                                                │
│      │                                                                      │
│      └── SenseOrgan WebSocket → real-time data stream                      │
│          • Location (home, work, transit)                                  │
│          • Activity (stationary, walking, running)                         │
│          • Time context (morning, afternoon, evening)                      │
│          • Device state (battery, network)                                 │
│          • Calendar events (upcoming, current)                             │
│                                                                             │
│   2. OPPORTUNITY DETECTION                                                  │
│      │                                                                      │
│      └── Pattern matching against K-line attractors                        │
│          • Time-based triggers (morning routine, end of day)               │
│          • Activity transitions (arriving home, leaving work)              │
│          • Calendar proximity (meeting in 15 min)                          │
│          • Health patterns (sedentary for 2 hours)                         │
│                                                                             │
│   3. MESSAGE GENERATION                                                     │
│      │                                                                      │
│      └── LLM generates contextual notification                             │
│          Input: passive context + opportunity type + user patterns         │
│          Output: actionable, relevant, appropriately-timed message         │
│                                                                             │
│   4. QUALITY EVALUATION                                                     │
│      │                                                                      │
│      └── Score on multiple dimensions:                                     │
│          • Relevance to context (0-1)                                      │
│          • Actionability (0-1)                                             │
│          • Appropriate timing (0-1)                                        │
│          • Non-intrusive (0-1)                                             │
│                                                                             │
│   5. DELIVERY (if quality > threshold)                                     │
│      │                                                                      │
│      └── Push notification via SenseOrgan app                              │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

### 3.2 Intervention Categories

| Category | Trigger | Example Message |
|----------|---------|-----------------|
| **Time-based** | Morning, end of day | "Good morning! Your first meeting is in 2 hours. Consider reviewing the Q4 report beforehand." |
| **Activity** | Sedentary > 2hr | "You've been at your desk for 2 hours. A 5-minute stretch break could help with focus." |
| **Calendar** | Event approaching | "Team sync in 15 minutes. Want me to pull up the agenda?" |
| **Task** | Deadline proximity | "The proposal draft is due tomorrow. You're 60% complete based on your outline." |
| **Health** | Pattern detection | "You typically have low energy at 3pm. Consider a walk or healthy snack." |
| **Environmental** | Context change | "You just got home. Would you like to review your evening tasks?" |

### 3.3 Quality Scoring

```python
def evaluate_proactive_message(message: str, context: PassiveContext) -> float:
    """
    Evaluate quality of proactive intervention message.

    Returns: 0.0 - 1.0 quality score
    """
    scores = {
        "relevance": score_context_relevance(message, context),
        "actionability": score_actionability(message),
        "timing": score_timing_appropriateness(context),
        "non_intrusive": score_non_intrusiveness(message)
    }

    # Weighted average
    weights = {"relevance": 0.3, "actionability": 0.3, "timing": 0.2, "non_intrusive": 0.2}
    return sum(w * scores[k] for k, w in weights.items())
```

---

## Part IV: ELLMO Integration Features

The ELLMO (Emergent Life Learning & Management Orchestrator) integration brings seven major feature sets to the Life Operating System.

### 4.1 Gamification Engine

The gamification system motivates life tracking through game mechanics:

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                         GAMIFICATION ENGINE                                   │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│  ┌─────────────────────────────────────────────────────────────────────┐   │
│  │ XP & PROGRESSION                                                     │   │
│  │                                                                       │   │
│  │   Task completion: +50 XP (+50% if ahead of deadline)                │   │
│  │   Habit completion: +25 XP (+streak bonus)                           │   │
│  │   Healthy meal logged: +10 XP                                        │   │
│  │   Exercise: +20 XP/min (+50% for zone 3+)                            │   │
│  │   Quality sleep: +30 XP/hour                                         │   │
│  │                                                                       │   │
│  │   Penalties: Overdue tasks (-2 XP/day), Missed self-care             │   │
│  └─────────────────────────────────────────────────────────────────────┘   │
│                                                                             │
│  ┌─────────────────────────────────────────────────────────────────────┐   │
│  │ ACHIEVEMENTS & BADGES                                                │   │
│  │                                                                       │   │
│  │   Streaks: 3-day, 7-day, 30-day, 100-day habit streaks              │   │
│  │   Productivity: Complete 10/50/100/500 tasks                         │   │
│  │   Health: Log meals for 7/30 days, hit step goals                    │   │
│  │   Relationships: Interact with 5/10/20 people per month              │   │
│  │   Meta: Use system for 7/30/100 consecutive days                     │   │
│  └─────────────────────────────────────────────────────────────────────┘   │
│                                                                             │
│  ┌─────────────────────────────────────────────────────────────────────┐   │
│  │ QUEST SYSTEM                                                         │   │
│  │                                                                       │   │
│  │   Daily Quests: Auto-generated based on user history                 │   │
│  │   Weekly Challenges: Larger goals with bonus rewards                 │   │
│  │   Random Events: Double XP hours, mystery boxes, boss battles        │   │
│  └─────────────────────────────────────────────────────────────────────┘   │
│                                                                             │
│  Location: src/gamification/                                                │
│  Files: xp_engine.py, levels.py, achievements.py, quests.py                │
└─────────────────────────────────────────────────────────────────────────────┘
```

### 4.2 Consciousness Simulation Layer

The consciousness layer simulates user cognitive state for better interventions:

```python
@dataclass
class ConsciousnessState:
    # Attention (max 3 focus areas)
    attention_focus: List[str]
    attention_weight: Dict[str, float]

    # Working memory (7±2 items)
    working_memory: List[str]
    memory_capacity: int = 7

    # Emotional state
    emotional_valence: float  # -1.0 (negative) to +1.0 (positive)
    emotional_arousal: float  # 0.0 (calm) to 1.0 (excited)

    # Processing
    processing_depth: str  # 'shallow', 'moderate', 'deep', 'reflective'
    cognitive_load: float  # 0.0 to 1.0
```

**Valence Signals:**
- **Positive**: Task completion, social interaction, good HRV
- **Negative**: Doom scrolling, scattered app switching, sleep deprivation, overdue tasks

**Location**: `src/consciousness/`

### 4.3 Cassette System

Hot-swappable feature modules for different user needs:

| Cassette | Purpose | Features |
|----------|---------|----------|
| **HyperfocusMode** | Single-task focus | Block distractions, Pomodoro, ambient sounds |
| **ChaosNavigator** | ADHD-friendly | Task rotation, novelty injection, chaos points |
| **PatternHunter** | Analytics | Peak hours, productivity trends, anomaly alerts |
| **EnergyTracker** | Energy management | Crash prediction, task-energy matching, breaks |

```python
class BaseCassette(ABC):
    name: str
    emoji: str
    category: str  # 'productivity', 'health', 'neurodiversity', 'analytics'
    required_level: int  # Level to unlock

    @abstractmethod
    async def activate(self, context: Dict) -> None: ...
    @abstractmethod
    async def deactivate(self) -> None: ...
    @abstractmethod
    async def process(self, context: Dict) -> Dict: ...
```

**Location**: `src/cassettes/`

### 4.4 Adaptive Intervention Engine

Personalizes interventions based on user preferences and effectiveness:

```python
@dataclass
class UserModel:
    # Preferences
    preferred_tone: str  # 'gentle', 'direct', 'humorous', 'motivational'
    preferred_length: str  # 'brief', 'moderate', 'detailed'

    # Timing
    best_intervention_hours: List[int]
    worst_intervention_hours: List[int]

    # Effectiveness history
    trigger_effectiveness: Dict[TriggerType, float]  # 0-1 scores
    template_effectiveness: Dict[str, float]

    # Neurodiversity
    adhd_mode: bool
    autism_mode: bool
    energy_sensitive: bool
```

**Multi-tone Templates:**
```python
HYDRATION_TEMPLATES = {
    'gentle': "Hey, your body might appreciate some water. No rush!",
    'direct': "Water break. You haven't hydrated in {minutes} minutes.",
    'humorous': "Your cells are throwing a hydration party and you're not invited yet!",
    'motivational': "Hydration check! Water is fuel for your amazing brain.",
    'neurodivergent': "Quick dopamine hit: drink water, feel accomplished. 3 seconds. Go!",
}
```

**Location**: `src/proactive/personalization.py`, `src/proactive/user_model.py`

### 4.5 Enhanced Delivery System

Progressive escalation and multi-channel delivery:

| Level | Name | Behavior |
|-------|------|----------|
| 1 | Subtle | Badge-only notification, no sound |
| 2 | Gentle | Standard notification, soft sound |
| 3 | Prominent | Notification + sound, stays visible |
| 4 | Insistent | Repeated notification, louder sound |
| 5 | Critical | Full-screen takeover, alarm sound |

**Escalation Logic:**
- Reduces level for deep work (processing_depth == 'deep')
- Reduces level for stressed users (valence < -0.5)
- Reduces level for recently dismissed interventions

**Location**: `src/delivery/escalation_manager.py`, `src/delivery/channel_router.py`

### 4.6 Natural Language Pipeline

Intent detection and entity extraction for natural language commands:

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                         NLP PIPELINE                                          │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│  USER INPUT: "Add task buy groceries tomorrow at 3pm #shopping"             │
│                                      │                                      │
│                                      ▼                                      │
│  ┌─────────────────────────────────────────────────────────────────────┐   │
│  │ INTENT PARSER                                                        │   │
│  │   Intent: CREATE                                                     │   │
│  │   Domain: TASKS                                                      │   │
│  │   Action: create_task                                                │   │
│  │   Confidence: 0.90                                                   │   │
│  └─────────────────────────────────────────────────────────────────────┘   │
│                                      │                                      │
│                                      ▼                                      │
│  ┌─────────────────────────────────────────────────────────────────────┐   │
│  │ ENTITY EXTRACTOR                                                     │   │
│  │   QUOTED: "buy groceries"                                            │   │
│  │   DATE: tomorrow (2026-01-08)                                        │   │
│  │   TIME: 3pm (15:00)                                                  │   │
│  │   TAG: #shopping                                                     │   │
│  └─────────────────────────────────────────────────────────────────────┘   │
│                                      │                                      │
│                                      ▼                                      │
│  ┌─────────────────────────────────────────────────────────────────────┐   │
│  │ COMMAND ROUTER                                                       │   │
│  │   Handler: TaskHandler.create_task()                                 │   │
│  │   Conversation State: Managed for multi-turn                         │   │
│  └─────────────────────────────────────────────────────────────────────┘   │
│                                                                             │
│  Intent Types: CREATE, READ, UPDATE, DELETE, SEARCH, ANALYZE, CONTROL      │
│  Domains: TASKS, HABITS, HEALTH, CALENDAR, BUDGET, PEOPLE, NOTES, etc.     │
│                                                                             │
│  Location: src/nlp/                                                         │
│  Tests: 76/76 passing                                                       │
└─────────────────────────────────────────────────────────────────────────────┘
```

### 4.7 Pattern Learning Engine

Detects behavioral patterns and predicts actions:

```python
class PatternType(Enum):
    TEMPORAL = auto()      # User does X at Y time
    SEQUENTIAL = auto()    # User does A, then B, then C
    CONTEXTUAL = auto()    # User does X when in location Y
    CONDITIONAL = auto()   # User does X when stressed
    PERIODIC = auto()      # User does X every N days

@dataclass
class DetectedPattern:
    pattern_type: PatternType
    name: str
    description: str
    confidence: float  # 0.0 to 1.0
    support: int  # Times observed
    action: str
    conditions: Dict[str, Any]
```

**Suggestion Categories:**
- `TASK_MANAGEMENT`: "You usually do task reviews on Monday mornings"
- `PRODUCTIVITY`: "Your peak hours are 9-11am—schedule deep work?"
- `HEALTH`: "You haven't moved in 2 hours"
- `SOCIAL`: "You haven't contacted Sarah in 30 days"
- `HABITS`: "Time to complete your daily habits!"

**Location**: `src/learning/pattern_detector.py`, `src/learning/action_predictor.py`
**Tests**: 41/41 passing

---

## Part V: Life Data Domains

### 5.1 Comprehensive Domain Structure

Based on personal life management needs (inspired by Notion database structure):

```
LIFE_DATA_DOMAINS = {
    # ═══════════════════════════════════════════════════════════════════════
    # HEALTH & WELLNESS
    # ═══════════════════════════════════════════════════════════════════════
    "health_tracking": {
        "description": "Vital signs, symptoms, medications",
        "data_sources": ["HealthKit", "manual_entry", "wearables"],
        "cassette": "health_wellness",
        "tables": ["health_data", "health_tracking", "medication_log"]
    },
    "habits_tracker": {
        "description": "Daily habits and streaks",
        "data_sources": ["manual_entry", "automated_detection"],
        "cassette": "executive_function",
        "tables": ["habits_tracker", "habit_completions"]
    },
    "routines": {
        "description": "Morning/evening/workout routines",
        "data_sources": ["manual_entry", "time_triggers"],
        "cassette": "daily_planning"
    },
    "therapy_journal": {
        "description": "Mental health tracking, reflections",
        "data_sources": ["manual_entry"],
        "cassette": "emotional_support",
        "privacy": "high"
    },

    # ═══════════════════════════════════════════════════════════════════════
    # TASKS & PRODUCTIVITY
    # ═══════════════════════════════════════════════════════════════════════
    "tasks_projects": {
        "description": "Tasks, projects, deadlines",
        "data_sources": ["manual_entry", "calendar_integration"],
        "cassette": "task_planning",
        "tables": ["tasks", "projects", "subtasks"]
    },
    "goals": {
        "description": "Short-term and long-term goals",
        "data_sources": ["manual_entry"],
        "cassette": "executive_function"
    },
    "home_chore_tasks": {
        "description": "Household chores and maintenance",
        "data_sources": ["manual_entry", "schedule_triggers"],
        "cassette": "home_management"
    },

    # ═══════════════════════════════════════════════════════════════════════
    # PROFESSIONAL
    # ═══════════════════════════════════════════════════════════════════════
    "professional_development": {
        "description": "Career goals, skills, certifications",
        "data_sources": ["manual_entry"],
        "cassette": "career_development"
    },
    "meeting_notes": {
        "description": "Meeting logs, action items, follow-ups",
        "data_sources": ["manual_entry", "calendar_integration"],
        "cassette": "communication_triage"
    },
    "research": {
        "description": "Research topics, papers, notes",
        "data_sources": ["manual_entry", "web_capture"],
        "cassette": "information_management"
    },

    # ═══════════════════════════════════════════════════════════════════════
    # FINANCIAL
    # ═══════════════════════════════════════════════════════════════════════
    "budget_tracker": {
        "description": "Income, expenses, budgets",
        "data_sources": ["manual_entry", "bank_integration"],
        "cassette": "financial_management",
        "privacy": "high"
    },
    "subscriptions_tracker": {
        "description": "Recurring subscriptions and renewals",
        "data_sources": ["manual_entry", "email_parsing"],
        "cassette": "financial_management"
    },
    "big_purchases_wishlist": {
        "description": "Major purchases to save for",
        "data_sources": ["manual_entry"],
        "cassette": "financial_management"
    },

    # ═══════════════════════════════════════════════════════════════════════
    # HOME MANAGEMENT
    # ═══════════════════════════════════════════════════════════════════════
    "home_inventory": {
        "description": "Items owned, locations, values",
        "data_sources": ["manual_entry", "receipt_scanning"],
        "cassette": "home_management"
    },
    "maintenance_log": {
        "description": "Home/car/device maintenance records",
        "data_sources": ["manual_entry", "schedule_triggers"],
        "cassette": "home_management"
    },
    "smart_home_devices": {
        "description": "IoT device management",
        "data_sources": ["homekit", "smart_home_apis"],
        "cassette": "home_management"
    },
    "home_environmental": {
        "description": "Temperature, humidity, air quality",
        "data_sources": ["smart_sensors", "weather_api"],
        "cassette": "home_management"
    },
    "plants": {
        "description": "Plant care schedules and tracking",
        "data_sources": ["manual_entry", "schedule_triggers"],
        "cassette": "home_management"
    },

    # ═══════════════════════════════════════════════════════════════════════
    # FOOD & NUTRITION
    # ═══════════════════════════════════════════════════════════════════════
    "food": {
        "description": "Meals, recipes, nutrition tracking",
        "data_sources": ["manual_entry", "nutrition_api", "receipt_scanning"],
        "cassette": "health_wellness"
    },
    "shopping_list": {
        "description": "Groceries and shopping needs",
        "data_sources": ["manual_entry", "inventory_depletion"],
        "cassette": "home_management"
    },

    # ═══════════════════════════════════════════════════════════════════════
    # LEARNING & MEDIA
    # ═══════════════════════════════════════════════════════════════════════
    "books": {
        "description": "Reading list, notes, progress",
        "data_sources": ["manual_entry", "goodreads_api"],
        "cassette": "information_management"
    },
    "courses": {
        "description": "Online courses, progress, certificates",
        "data_sources": ["manual_entry"],
        "cassette": "information_management"
    },
    "media_library": {
        "description": "Movies, shows, games to consume",
        "data_sources": ["manual_entry", "streaming_apis"],
        "cassette": "creative_assistance"
    },

    # ═══════════════════════════════════════════════════════════════════════
    # RELATIONSHIPS & SOCIAL
    # ═══════════════════════════════════════════════════════════════════════
    "people": {
        "description": "Contacts, relationships, interaction history",
        "data_sources": ["contacts_api", "manual_entry"],
        "cassette": "social_coordination",
        "tables": ["people", "interactions", "relationships"]
    },
    "events": {
        "description": "Social events, gatherings, occasions",
        "data_sources": ["calendar_integration", "manual_entry"],
        "cassette": "social_coordination"
    },

    # ═══════════════════════════════════════════════════════════════════════
    # TRAVEL & LOGISTICS
    # ═══════════════════════════════════════════════════════════════════════
    "packing_lists": {
        "description": "Trip-specific packing checklists",
        "data_sources": ["manual_entry", "templates"],
        "cassette": "travel_logistics"
    },

    # ═══════════════════════════════════════════════════════════════════════
    # PERSONAL BELONGINGS
    # ═══════════════════════════════════════════════════════════════════════
    "games": {
        "description": "Video game library and progress",
        "data_sources": ["manual_entry", "gaming_apis"],
        "cassette": "creative_assistance"
    },
    "watches": {
        "description": "Watch collection tracking",
        "data_sources": ["manual_entry"],
        "cassette": "home_management"
    },
    "speakers_hookups": {
        "description": "Audio equipment and connections",
        "data_sources": ["manual_entry"],
        "cassette": "home_management"
    },

    # ═══════════════════════════════════════════════════════════════════════
    # PERSONAL LIFE INTELLIGENCE (NEW - v6.0)
    # ═══════════════════════════════════════════════════════════════════════
    "vehicles": {
        "description": "Vehicle tracking (cars, bikes, motorcycles)",
        "data_sources": ["manual_entry", "obd2_integration"],
        "tables": ["vehicles"],
        "fields": ["vehicle_name", "vehicle_type", "make", "model", "year", "mileage", "fuel_type"]
    },
    "travel_history": {
        "description": "Trip and travel records",
        "data_sources": ["manual_entry", "location_services"],
        "tables": ["travel_history"],
        "fields": ["destination", "trip_type", "dates", "purpose", "companions", "notes"]
    },
    "decision_log": {
        "description": "Important life decisions with context and outcomes",
        "data_sources": ["manual_entry"],
        "tables": ["decision_log"],
        "fields": ["decision_title", "context", "options_considered", "chosen_option", "outcome"]
    },
    "experiments": {
        "description": "Personal experiments (diet, routine, productivity)",
        "data_sources": ["manual_entry"],
        "tables": ["experiments"],
        "fields": ["experiment_name", "hypothesis", "start_date", "end_date", "status", "results"]
    },
    "borrowed_lent": {
        "description": "Items borrowed from or lent to others",
        "data_sources": ["manual_entry"],
        "tables": ["borrowed_lent"],
        "fields": ["item_name", "direction", "person_id", "date", "expected_return", "returned"]
    },
    "gift_tracking": {
        "description": "Gifts given and received",
        "data_sources": ["manual_entry"],
        "tables": ["gift_tracking"],
        "fields": ["gift_name", "gift_type", "person_id", "occasion", "date", "notes"]
    },
    "experience_wishlist": {
        "description": "Experiences to have (restaurants, activities, places)",
        "data_sources": ["manual_entry"],
        "tables": ["experience_wishlist"],
        "fields": ["experience_name", "category", "location", "priority", "done", "rating"]
    },
    "providers": {
        "description": "Service providers (doctors, mechanics, contractors)",
        "data_sources": ["manual_entry"],
        "tables": ["providers"],
        "fields": ["provider_name", "provider_type", "contact_info", "rating", "notes"]
    },
    "skills_inventory": {
        "description": "Personal skills and proficiency levels",
        "data_sources": ["manual_entry"],
        "tables": ["skills_inventory"],
        "fields": ["skill_name", "category", "proficiency_level", "last_used", "wants_to_improve"]
    },
    "questions_backlog": {
        "description": "Questions to research or ask someone",
        "data_sources": ["manual_entry"],
        "tables": ["questions_backlog"],
        "fields": ["question", "category", "ask_who", "priority", "answered", "answer"]
    },
    "focus_contexts": {
        "description": "Active contexts requiring attention",
        "data_sources": ["manual_entry", "automated_detection"],
        "tables": ["focus_contexts"],
        "fields": ["context_name", "priority", "start_date", "resolution_date", "notes"]
    },
    "recurring_friction": {
        "description": "Recurring problems or annoyances to solve",
        "data_sources": ["manual_entry"],
        "tables": ["recurring_friction"],
        "fields": ["friction_description", "category", "frequency", "severity", "solution_ideas"]
    },
    "wardrobe": {
        "description": "Clothing and accessory inventory",
        "data_sources": ["manual_entry"],
        "tables": ["wardrobe"],
        "fields": ["item_name", "category", "color", "size", "brand", "condition", "location"]
    },
    "body_measurements": {
        "description": "Body measurements for clothing and fitness",
        "data_sources": ["manual_entry"],
        "tables": ["body_measurements"],
        "fields": ["measurement_type", "value", "unit", "date"]
    },
    "allergies_intolerances": {
        "description": "Food and environmental allergies/intolerances",
        "data_sources": ["manual_entry"],
        "tables": ["allergies_intolerances"],
        "fields": ["allergen_name", "allergen_type", "severity", "symptoms", "diagnosed_date"]
    },
    "idea_backlog": {
        "description": "Ideas to develop (products, projects, creative)",
        "data_sources": ["manual_entry"],
        "tables": ["idea_backlog"],
        "fields": ["idea_title", "category", "description", "status", "next_steps"]
    }
}
```

### 5.2 Domain Cassette Mapping

Each life domain maps to semantic cassettes for processing:

| Domain Category | Primary Cassette | Bank Activations |
|-----------------|------------------|------------------|
| Health & Wellness | `health_wellness` | TEMPORAL, PHYSICAL, EVALUATORS |
| Tasks & Productivity | `task_planning` | ACTION, TEMPORAL, LOGICAL |
| Professional | `career_development` | ACTION, SOCIAL, TEMPORAL |
| Financial | `financial_management` | QUANTITY, TEMPORAL, EVALUATORS |
| Home Management | `home_management` | SPATIAL, ACTION, TEMPORAL |
| Learning | `information_management` | MENTAL, SUBSTANTIVES, LOGICAL |
| Social | `social_coordination` | SOCIAL, MENTAL, EMOTIONAL |
| Travel | `travel_logistics` | SPATIAL, TEMPORAL, ACTION |

---

## Part VI: Passive Context Integration

### 6.1 SenseOrgan Architecture

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                         SENSEORGAN ECOSYSTEM                                 │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│  ┌─────────────────────────────────────────────────────────────────────┐   │
│  │                    macOS Menu Bar App (Ready)                        │   │
│  │                                                                       │   │
│  │   Sensors:                                                           │   │
│  │   • Screen time & active app                                         │   │
│  │   • Keyboard/mouse activity                                          │   │
│  │   • Calendar events                                                   │   │
│  │   • System resources                                                  │   │
│  │   • Network status                                                    │   │
│  │                                                                       │   │
│  │   Location: /Users/rohanvinaik/SenseOrgan/SenseOrgan/macOS/          │   │
│  └─────────────────────────────────────────────────────────────────────┘   │
│                                      │                                      │
│                         WebSocket: ws://192.168.50.140:8420/ws             │
│                                      │                                      │
│  ┌─────────────────────────────────────────────────────────────────────┐   │
│  │                    iOS App (Scaffolded)                              │   │
│  │                                                                       │   │
│  │   Sensors:                                                           │   │
│  │   • Location (GPS, significant changes)                              │   │
│  │   • Motion (activity, steps, device attitude)                        │   │
│  │   • HealthKit integration                                            │   │
│  │   • Notifications                                                    │   │
│  │   • Screen time                                                      │   │
│  │                                                                       │   │
│  │   Location: /Users/rohanvinaik/SenseOrgan/SenseOrgan/iOS/            │   │
│  └─────────────────────────────────────────────────────────────────────┘   │
│                                      │                                      │
│                         WebSocket: same endpoint                           │
│                                      │                                      │
│  ┌─────────────────────────────────────────────────────────────────────┐   │
│  │                    Daemon Server                                     │   │
│  │                                                                       │   │
│  │   Endpoints:                                                          │   │
│  │   • POST /api/query - Process query with context                    │   │
│  │   • POST /api/klines/store - Store K-line pattern                   │   │
│  │   • WS /ws - Real-time context stream                               │   │
│  │   • GET /api/senseorgan/recent - Recent passive context             │   │
│  │                                                                       │   │
│  │   Location: /Users/rohanvinaik/relational-ai/daemon/                 │   │
│  └─────────────────────────────────────────────────────────────────────┘   │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

### 6.2 Passive Context Data Structure

```python
@dataclass
class PassiveContext:
    """Real-time context from SenseOrgan sensors."""

    # Temporal
    timestamp: datetime
    time_of_day: str  # "morning", "afternoon", "evening", "night"
    day_of_week: str

    # Location
    location_type: str  # "home", "work", "transit", "other"
    location_coords: Optional[Tuple[float, float]]

    # Activity
    motion_activity: str  # "stationary", "walking", "running", "driving"
    device_usage: str  # "active", "idle", "locked"
    active_app: Optional[str]

    # Health (from HealthKit)
    heart_rate: Optional[int]
    step_count_today: Optional[int]
    active_energy: Optional[float]
    sleep_hours_last_night: Optional[float]

    # Calendar
    current_event: Optional[str]
    next_event: Optional[str]
    next_event_minutes: Optional[int]

    # Environmental
    weather: Optional[str]
    temperature: Optional[float]

    # Device
    battery_level: float
    network_type: str  # "wifi", "cellular", "none"
```

---

## Part VII: Health & Nutrition Integration (Roadmap)

### 7.1 HealthKit Integration

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                         HEALTHKIT INTEGRATION                                │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│  Data Types to Integrate:                                                   │
│                                                                             │
│  ┌─────────────────────────────────────────────────────────────────────┐   │
│  │ VITALS                                                               │   │
│  │ • Heart rate (resting, active, variability)                          │   │
│  │ • Blood pressure                                                     │   │
│  │ • Blood oxygen                                                       │   │
│  │ • Respiratory rate                                                   │   │
│  │ • Body temperature                                                   │   │
│  └─────────────────────────────────────────────────────────────────────┘   │
│                                                                             │
│  ┌─────────────────────────────────────────────────────────────────────┐   │
│  │ ACTIVITY                                                             │   │
│  │ • Steps                                                              │   │
│  │ • Distance walked/run                                                │   │
│  │ • Active energy burned                                               │   │
│  │ • Exercise minutes                                                   │   │
│  │ • Stand hours                                                        │   │
│  │ • Workouts (type, duration, calories)                                │   │
│  └─────────────────────────────────────────────────────────────────────┘   │
│                                                                             │
│  ┌─────────────────────────────────────────────────────────────────────┐   │
│  │ SLEEP                                                                │   │
│  │ • Sleep analysis (asleep, awake, REM, deep, light)                   │   │
│  │ • Time in bed                                                        │   │
│  │ • Sleep regularity                                                   │   │
│  └─────────────────────────────────────────────────────────────────────┘   │
│                                                                             │
│  ┌─────────────────────────────────────────────────────────────────────┐   │
│  │ NUTRITION                                                            │   │
│  │ • Dietary calories                                                   │   │
│  │ • Macronutrients (protein, carbs, fat)                               │   │
│  │ • Water intake                                                       │   │
│  │ • Caffeine                                                           │   │
│  └─────────────────────────────────────────────────────────────────────┘   │
│                                                                             │
│  ┌─────────────────────────────────────────────────────────────────────┐   │
│  │ MINDFULNESS                                                          │   │
│  │ • Mindful minutes                                                    │   │
│  │ • State of mind                                                      │   │
│  └─────────────────────────────────────────────────────────────────────┘   │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

### 7.2 Nutrition API Integration

```python
NUTRITION_APIS = {
    "usda_fooddata": {
        "description": "USDA FoodData Central - comprehensive food database",
        "endpoint": "https://api.nal.usda.gov/fdc/v1/",
        "features": ["search", "nutrients", "branded_foods"],
        "free_tier": True
    },
    "nutritionix": {
        "description": "Natural language food parsing",
        "endpoint": "https://trackapi.nutritionix.com/v2/",
        "features": ["natural_nutrients", "branded_search"],
        "free_tier": "limited"
    },
    "edamam": {
        "description": "Recipe and nutrition analysis",
        "endpoint": "https://api.edamam.com/",
        "features": ["food_database", "recipe_analysis", "meal_planner"],
        "free_tier": True
    },
    "openfoodfacts": {
        "description": "Open source food database",
        "endpoint": "https://world.openfoodfacts.org/api/v0/",
        "features": ["barcode_lookup", "product_search"],
        "free_tier": True,
        "fully_open": True
    }
}
```

### 7.3 Health Pattern Recognition

The system will learn health patterns for proactive interventions:

| Pattern | Detection | Intervention |
|---------|-----------|--------------|
| **Low energy afternoon** | HRV drop, reduced activity | Suggest walk, healthy snack |
| **Poor sleep week** | Sleep < 6hr × 3 days | Suggest earlier bedtime, sleep hygiene |
| **Sedentary streak** | No movement > 2 hours | Suggest stretch break |
| **Stress indicators** | Elevated HR, low HRV | Suggest breathing exercise |
| **Hydration reminder** | No water logged for hours | Suggest water intake |
| **Meal timing** | Irregular meal patterns | Suggest consistent eating schedule |

---

## Part VIII: Database Architecture

### 8.1 SQLite Schema for Life Data

```sql
-- Core life data tables (matching Notion structure)

-- Health tracking
CREATE TABLE health_data (
    id INTEGER PRIMARY KEY,
    timestamp DATETIME NOT NULL,
    data_type TEXT NOT NULL,  -- 'heart_rate', 'steps', 'sleep', etc.
    value REAL NOT NULL,
    unit TEXT,
    source TEXT,  -- 'healthkit', 'manual', 'wearable'
    notes TEXT,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE habits_tracker (
    id INTEGER PRIMARY KEY,
    habit_name TEXT NOT NULL,
    frequency TEXT,  -- 'daily', 'weekly', 'custom'
    streak_current INTEGER DEFAULT 0,
    streak_best INTEGER DEFAULT 0,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE habit_completions (
    id INTEGER PRIMARY KEY,
    habit_id INTEGER REFERENCES habits_tracker(id),
    completed_at DATETIME NOT NULL,
    notes TEXT
);

-- Tasks and projects
CREATE TABLE tasks (
    id INTEGER PRIMARY KEY,
    title TEXT NOT NULL,
    description TEXT,
    status TEXT DEFAULT 'pending',  -- 'pending', 'in_progress', 'completed'
    priority INTEGER DEFAULT 0,
    due_date DATETIME,
    project_id INTEGER REFERENCES projects(id),
    parent_task_id INTEGER REFERENCES tasks(id),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    completed_at DATETIME
);

CREATE TABLE projects (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    description TEXT,
    status TEXT DEFAULT 'active',
    deadline DATETIME,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- People and relationships
CREATE TABLE people (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    relationship_type TEXT,  -- 'family', 'friend', 'colleague', 'acquaintance'
    contact_info TEXT,  -- JSON
    notes TEXT,
    last_interaction DATETIME,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE interactions (
    id INTEGER PRIMARY KEY,
    person_id INTEGER REFERENCES people(id),
    interaction_type TEXT,  -- 'call', 'meeting', 'message', 'in_person'
    timestamp DATETIME NOT NULL,
    notes TEXT,
    follow_up_items TEXT  -- JSON
);

-- Financial
CREATE TABLE budget_entries (
    id INTEGER PRIMARY KEY,
    category TEXT NOT NULL,
    amount REAL NOT NULL,
    entry_type TEXT,  -- 'income', 'expense', 'transfer'
    description TEXT,
    date DATE NOT NULL,
    recurring BOOLEAN DEFAULT FALSE,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE subscriptions (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    amount REAL NOT NULL,
    frequency TEXT,  -- 'monthly', 'yearly', 'weekly'
    next_renewal DATE,
    category TEXT,
    active BOOLEAN DEFAULT TRUE,
    notes TEXT
);

-- Food and nutrition
CREATE TABLE food_log (
    id INTEGER PRIMARY KEY,
    meal_type TEXT,  -- 'breakfast', 'lunch', 'dinner', 'snack'
    food_items TEXT,  -- JSON array
    calories INTEGER,
    protein REAL,
    carbs REAL,
    fat REAL,
    timestamp DATETIME NOT NULL,
    notes TEXT
);

-- Home management
CREATE TABLE home_inventory (
    id INTEGER PRIMARY KEY,
    item_name TEXT NOT NULL,
    category TEXT,
    location TEXT,
    purchase_date DATE,
    purchase_price REAL,
    warranty_expiry DATE,
    notes TEXT
);

CREATE TABLE maintenance_log (
    id INTEGER PRIMARY KEY,
    item_type TEXT,  -- 'home', 'car', 'appliance', 'device'
    item_name TEXT,
    maintenance_type TEXT,
    date_performed DATE,
    next_due DATE,
    cost REAL,
    notes TEXT
);

-- Events
CREATE TABLE events (
    id INTEGER PRIMARY KEY,
    title TEXT NOT NULL,
    event_type TEXT,
    start_time DATETIME NOT NULL,
    end_time DATETIME,
    location TEXT,
    attendees TEXT,  -- JSON
    processed BOOLEAN DEFAULT FALSE,
    follow_up_items TEXT,  -- JSON
    notes TEXT
);
```

### 8.2 Personal Life Intelligence Tables (NEW - v6.0)

The following 16 tables support comprehensive personal life tracking:

```sql
-- ═══════════════════════════════════════════════════════════════════════
-- PERSONAL LIFE INTELLIGENCE TABLES
-- ═══════════════════════════════════════════════════════════════════════

-- Vehicle tracking (cars, bikes, motorcycles)
CREATE TABLE vehicles (
    id INTEGER PRIMARY KEY,
    vehicle_name TEXT NOT NULL,
    vehicle_type TEXT,  -- 'car', 'motorcycle', 'bicycle', 'scooter', 'other'
    make TEXT,
    model TEXT,
    year INTEGER,
    license_plate TEXT,
    vin TEXT,
    color TEXT,
    current_mileage REAL,
    fuel_type TEXT,
    purchase_date TEXT,
    purchase_price REAL,
    current_value REAL,
    insurance_provider TEXT,
    insurance_policy TEXT,
    insurance_expiry TEXT,
    registration_expiry TEXT,
    status TEXT DEFAULT 'active',
    notes TEXT,
    llm_keywords TEXT,
    created_at TEXT DEFAULT CURRENT_TIMESTAMP
);

-- Travel history and trip records
CREATE TABLE travel_history (
    id INTEGER PRIMARY KEY,
    destination TEXT NOT NULL,
    trip_type TEXT,  -- 'business', 'vacation', 'family', 'adventure'
    start_date TEXT,
    end_date TEXT,
    purpose TEXT,
    companions TEXT,  -- JSON list
    transportation TEXT,
    accommodation TEXT,
    total_cost REAL,
    highlights TEXT,
    lessons_learned TEXT,
    would_repeat BOOLEAN,
    rating INTEGER,  -- 1-5
    photos_location TEXT,
    notes TEXT,
    llm_keywords TEXT,
    created_at TEXT DEFAULT CURRENT_TIMESTAMP
);

-- Decision log for important life decisions
CREATE TABLE decision_log (
    id INTEGER PRIMARY KEY,
    decision_title TEXT NOT NULL,
    category TEXT,  -- 'career', 'financial', 'relationship', 'health', 'major_purchase'
    decision_date TEXT,
    context TEXT,
    options_considered TEXT,  -- JSON list
    chosen_option TEXT,
    reasoning TEXT,
    outcome TEXT,
    satisfaction_rating INTEGER,  -- 1-5
    lessons_learned TEXT,
    would_decide_differently BOOLEAN,
    related_decisions TEXT,  -- JSON list of decision IDs
    notes TEXT,
    llm_keywords TEXT,
    created_at TEXT DEFAULT CURRENT_TIMESTAMP
);

-- Personal experiments (diet, routine, productivity)
CREATE TABLE experiments (
    id INTEGER PRIMARY KEY,
    experiment_name TEXT NOT NULL,
    category TEXT,  -- 'diet', 'sleep', 'productivity', 'exercise', 'habit'
    hypothesis TEXT,
    methodology TEXT,
    start_date TEXT,
    end_date TEXT,
    duration_days INTEGER,
    status TEXT DEFAULT 'planning',  -- 'planning', 'active', 'completed', 'abandoned'
    metrics_tracked TEXT,  -- JSON list
    baseline_values TEXT,  -- JSON
    results TEXT,
    conclusion TEXT,
    will_continue BOOLEAN,
    notes TEXT,
    llm_keywords TEXT,
    created_at TEXT DEFAULT CURRENT_TIMESTAMP
);

-- Items borrowed from or lent to others
CREATE TABLE borrowed_lent (
    id INTEGER PRIMARY KEY,
    item_name TEXT NOT NULL,
    direction TEXT NOT NULL,  -- 'borrowed', 'lent'
    person_id INTEGER REFERENCES people(id),
    person_name TEXT,
    date_given TEXT,
    expected_return_date TEXT,
    actual_return_date TEXT,
    returned BOOLEAN DEFAULT FALSE,
    condition_given TEXT,
    condition_returned TEXT,
    notes TEXT,
    llm_keywords TEXT,
    created_at TEXT DEFAULT CURRENT_TIMESTAMP
);

-- Gift tracking (given and received)
CREATE TABLE gift_tracking (
    id INTEGER PRIMARY KEY,
    gift_name TEXT NOT NULL,
    gift_type TEXT NOT NULL,  -- 'given', 'received'
    person_id INTEGER REFERENCES people(id),
    person_name TEXT,
    occasion TEXT,  -- 'birthday', 'holiday', 'wedding', 'thank_you', 'just_because'
    date TEXT,
    cost REAL,
    where_purchased TEXT,
    gift_receipt_kept BOOLEAN,
    reaction TEXT,
    thank_you_sent BOOLEAN,
    notes TEXT,
    llm_keywords TEXT,
    created_at TEXT DEFAULT CURRENT_TIMESTAMP
);

-- Experience wishlist (restaurants, activities, places)
CREATE TABLE experience_wishlist (
    id INTEGER PRIMARY KEY,
    experience_name TEXT NOT NULL,
    category TEXT,  -- 'restaurant', 'activity', 'place', 'event', 'class'
    location TEXT,
    estimated_cost REAL,
    priority INTEGER DEFAULT 0,
    source TEXT,  -- where you heard about it
    with_whom TEXT,
    best_time TEXT,
    done BOOLEAN DEFAULT FALSE,
    done_date TEXT,
    rating INTEGER,
    review TEXT,
    would_do_again BOOLEAN,
    notes TEXT,
    llm_keywords TEXT,
    created_at TEXT DEFAULT CURRENT_TIMESTAMP
);

-- Service providers (doctors, mechanics, contractors)
CREATE TABLE providers (
    id INTEGER PRIMARY KEY,
    provider_name TEXT NOT NULL,
    provider_type TEXT,  -- 'doctor', 'dentist', 'mechanic', 'contractor', 'lawyer', etc.
    specialty TEXT,
    company TEXT,
    address TEXT,
    phone TEXT,
    email TEXT,
    website TEXT,
    hours TEXT,
    insurance_accepted TEXT,
    rating INTEGER,  -- 1-5
    last_visit TEXT,
    notes TEXT,
    recommended_by TEXT,
    would_recommend BOOLEAN,
    llm_keywords TEXT,
    created_at TEXT DEFAULT CURRENT_TIMESTAMP
);

-- Personal skills inventory
CREATE TABLE skills_inventory (
    id INTEGER PRIMARY KEY,
    skill_name TEXT NOT NULL,
    category TEXT,  -- 'technical', 'creative', 'physical', 'social', 'professional'
    proficiency_level TEXT,  -- 'beginner', 'intermediate', 'advanced', 'expert'
    years_experience REAL,
    last_used TEXT,
    how_learned TEXT,
    certifications TEXT,  -- JSON list
    wants_to_improve BOOLEAN DEFAULT FALSE,
    improvement_plan TEXT,
    notes TEXT,
    llm_keywords TEXT,
    created_at TEXT DEFAULT CURRENT_TIMESTAMP
);

-- Questions backlog
CREATE TABLE questions_backlog (
    id INTEGER PRIMARY KEY,
    question TEXT NOT NULL,
    category TEXT,
    context TEXT,
    ask_who TEXT,
    source TEXT,  -- where the question arose
    priority INTEGER DEFAULT 0,
    answered BOOLEAN DEFAULT FALSE,
    answer TEXT,
    answer_source TEXT,
    answer_date TEXT,
    follow_up_questions TEXT,  -- JSON list
    notes TEXT,
    llm_keywords TEXT,
    created_at TEXT DEFAULT CURRENT_TIMESTAMP
);

-- Focus contexts (active situations requiring attention)
CREATE TABLE focus_contexts (
    id INTEGER PRIMARY KEY,
    context_name TEXT NOT NULL,
    category TEXT,
    description TEXT,
    priority INTEGER DEFAULT 0,
    start_date TEXT,
    expected_resolution TEXT,
    resolution_date TEXT,
    status TEXT DEFAULT 'active',  -- 'active', 'monitoring', 'resolved'
    stakeholders TEXT,  -- JSON list
    related_tasks TEXT,  -- JSON list of task IDs
    notes TEXT,
    llm_keywords TEXT,
    created_at TEXT DEFAULT CURRENT_TIMESTAMP
);

-- Recurring friction points
CREATE TABLE recurring_friction (
    id INTEGER PRIMARY KEY,
    friction_description TEXT NOT NULL,
    category TEXT,
    location TEXT,
    frequency TEXT,  -- 'daily', 'weekly', 'occasional'
    severity INTEGER,  -- 1-5
    time_wasted_minutes INTEGER,
    frustration_level INTEGER,  -- 1-5
    root_cause TEXT,
    solution_ideas TEXT,  -- JSON list
    solution_implemented TEXT,
    resolved BOOLEAN DEFAULT FALSE,
    resolved_date TEXT,
    notes TEXT,
    llm_keywords TEXT,
    created_at TEXT DEFAULT CURRENT_TIMESTAMP
);

-- Wardrobe inventory
CREATE TABLE wardrobe (
    id INTEGER PRIMARY KEY,
    item_name TEXT NOT NULL,
    category TEXT,  -- 'tops', 'bottoms', 'outerwear', 'shoes', 'accessories'
    subcategory TEXT,
    color TEXT,
    size TEXT,
    brand TEXT,
    material TEXT,
    purchase_date TEXT,
    purchase_price REAL,
    store TEXT,
    condition TEXT,  -- 'excellent', 'good', 'fair', 'worn'
    location TEXT,  -- where stored
    season TEXT,  -- 'spring', 'summer', 'fall', 'winter', 'all'
    formality TEXT,  -- 'casual', 'business', 'formal', 'athletic'
    times_worn INTEGER DEFAULT 0,
    last_worn TEXT,
    needs_repair BOOLEAN DEFAULT FALSE,
    needs_cleaning BOOLEAN DEFAULT FALSE,
    favorite BOOLEAN DEFAULT FALSE,
    notes TEXT,
    llm_keywords TEXT,
    created_at TEXT DEFAULT CURRENT_TIMESTAMP
);

-- Body measurements for clothing and fitness
CREATE TABLE body_measurements (
    id INTEGER PRIMARY KEY,
    measurement_date TEXT NOT NULL,
    weight REAL,
    weight_unit TEXT DEFAULT 'lbs',
    height REAL,
    height_unit TEXT DEFAULT 'in',
    chest REAL,
    waist REAL,
    hips REAL,
    neck REAL,
    shoulders REAL,
    arm_length REAL,
    inseam REAL,
    shoe_size TEXT,
    body_fat_percent REAL,
    muscle_mass REAL,
    notes TEXT,
    llm_keywords TEXT,
    created_at TEXT DEFAULT CURRENT_TIMESTAMP
);

-- Allergies and intolerances
CREATE TABLE allergies_intolerances (
    id INTEGER PRIMARY KEY,
    allergen_name TEXT NOT NULL,
    allergen_type TEXT,  -- 'food', 'environmental', 'medication', 'other'
    severity TEXT,  -- 'mild', 'moderate', 'severe', 'life_threatening'
    symptoms TEXT,  -- JSON list
    diagnosed_by TEXT,
    diagnosed_date TEXT,
    confirmed BOOLEAN DEFAULT TRUE,
    avoidance_strategy TEXT,
    emergency_protocol TEXT,
    medications TEXT,  -- JSON list
    notes TEXT,
    llm_keywords TEXT,
    created_at TEXT DEFAULT CURRENT_TIMESTAMP
);

-- Idea backlog
CREATE TABLE idea_backlog (
    id INTEGER PRIMARY KEY,
    idea_title TEXT NOT NULL,
    category TEXT,  -- 'product', 'business', 'creative', 'project', 'improvement'
    description TEXT,
    inspiration_source TEXT,
    potential_value TEXT,
    effort_estimate TEXT,
    status TEXT DEFAULT 'captured',  -- 'captured', 'exploring', 'developing', 'parked', 'abandoned'
    next_steps TEXT,  -- JSON list
    related_ideas TEXT,  -- JSON list of idea IDs
    resources_needed TEXT,  -- JSON list
    notes TEXT,
    llm_keywords TEXT,
    created_at TEXT DEFAULT CURRENT_TIMESTAMP
);
```

### 8.3 Tiered Memory System (NEW - v6.0)

The Life OS uses a three-tier memory architecture for efficient context management:

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                         MEMORY TIER ARCHITECTURE                            │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│  ┌─────────────────────────────────────────────────────────────────────┐   │
│  │ HOT MEMORY (< 24 hours)                                             │   │
│  │                                                                       │   │
│  │   • In-memory cache + SQLite WAL mode                                │   │
│  │   • Real-time SenseOrgan context                                     │   │
│  │   • Current session state, active tasks, pending alerts             │   │
│  │   • Sub-second query latency for proactive triggers                 │   │
│  │   • Auto-expires after 24 hours                                     │   │
│  └─────────────────────────────────────────────────────────────────────┘   │
│                                      │                                      │
│                               demotion                                      │
│                                      ▼                                      │
│  ┌─────────────────────────────────────────────────────────────────────┐   │
│  │ WARM MEMORY (1-90 days)                                             │   │
│  │                                                                       │   │
│  │   • Full Life OS SQLite database (49+ tables)                       │   │
│  │   • Indexed for pattern queries and trend analysis                  │   │
│  │   • 10-100ms query latency                                          │   │
│  │   • Primary data for daily/weekly analytics                         │   │
│  └─────────────────────────────────────────────────────────────────────┘   │
│                                      │                                      │
│                           archival (90+ days)                               │
│                                      ▼                                      │
│  ┌─────────────────────────────────────────────────────────────────────┐   │
│  │ COLD MEMORY (90+ days)                                              │   │
│  │                                                                       │   │
│  │   • Compressed archive tables with aggregated summaries             │   │
│  │   • K-line patterns extracted before archival                       │   │
│  │   • Lazy loading on demand                                          │   │
│  │   • 100ms-1s query latency                                          │   │
│  └─────────────────────────────────────────────────────────────────────┘   │
│                                                                             │
│  Archive Tables:                                                            │
│  • archive_health_daily - Daily health aggregates                          │
│  • archive_activity_daily - Daily activity summaries                       │
│  • archive_task_weekly - Weekly task completion stats                      │
│                                                                             │
│  Location: src/life_os/memory_manager.py                                   │
└─────────────────────────────────────────────────────────────────────────────┘
```

```python
class MemoryManager:
    """Manages tiered memory for efficient context retrieval."""

    def store(self, domain: str, data: Dict, tier: MemoryTier = None):
        """Store data in appropriate tier based on timestamp."""

    def query(self, domain: str, query: str,
              time_range: Tuple[datetime, datetime] = None) -> List[Dict]:
        """Query across tiers, starting from hot."""

    def archive_old_data(self):
        """Move data older than 90 days to cold storage."""

    def extract_patterns_before_archive(self, data: List[Dict]) -> List[KLine]:
        """Extract K-line patterns before archiving raw data."""
```

### 8.4 Pattern Monitoring & Device Health (NEW - v6.0)

#### Pattern Divergence Detection

The system learns baseline patterns and alerts on significant deviations:

```python
class PatternMonitor:
    """Monitors for divergence from established patterns."""

    PATTERN_TYPES = {
        "sleep_schedule": {
            "metrics": ["sleep_start", "sleep_end", "sleep_duration"],
            "baseline_period_days": 30,
            "deviation_threshold_sigma": 2.0
        },
        "heart_rate": {
            "metrics": ["resting_hr", "active_hr", "hrv"],
            "baseline_period_days": 14,
            "deviation_threshold_sigma": 2.5
        },
        "activity_level": {
            "metrics": ["steps", "active_energy", "exercise_minutes"],
            "baseline_period_days": 30,
            "deviation_threshold_sigma": 2.0
        },
        "screen_time": {
            "metrics": ["total_minutes", "productive_ratio"],
            "baseline_period_days": 14,
            "deviation_threshold_sigma": 2.0
        }
    }

    def compute_baseline(self, pattern_type: str) -> PatternBaseline:
        """Compute statistical baseline from historical data."""

    def check_divergence(self, pattern_type: str, current: Any) -> Optional[Anomaly]:
        """Check if current value diverges > threshold sigma from baseline."""
```

#### Device Health Monitoring

Monitors SenseOrgan device and subsystem health:

```python
class DeviceHealthMonitor:
    """Monitors SenseOrgan device and subsystem health."""

    EXPECTED_DATA_INTERVALS = {
        "health_snapshot": timedelta(minutes=30),
        "location": timedelta(hours=2),
        "activity": timedelta(minutes=15),
        "app_usage": timedelta(minutes=5),
        "calendar": timedelta(minutes=30),
        "environment": timedelta(minutes=5),
    }

    def check_device_health(self) -> List[DeviceAlert]:
        """Check all devices and subsystems for issues."""

    def get_system_status(self) -> SystemStatus:
        """Get overall system health status."""
```

**Alert Types:**
- Device offline > threshold
- Subsystem failure (no data for expected duration)
- Repeated errors from same subsystem
- Data quality degradation

**Location:** `src/life_os/pattern_monitor.py`, `src/life_os/device_monitor.py`

### 8.5 Semantic Query Layer (NEW - v6.0)

Natural language queries on personal data:

```python
class PersonalDataQueryTool:
    """MCP tool for natural language queries about personal data."""

    QUERY_INTENTS = {
        "health_summary": {
            "patterns": ["how am i doing", "health status"],
            "domains": ["health_metrics", "daily_summaries"]
        },
        "food_recommendation": {
            "patterns": ["what should i eat", "meal suggestion"],
            "domains": ["food_log", "health_metrics", "allergies_intolerances"]
        },
        "task_priority": {
            "patterns": ["what should i do", "priorities"],
            "domains": ["tasks", "goals", "focus_contexts"]
        },
        "spending_summary": {
            "patterns": ["spending", "expenses", "budget"],
            "domains": ["budget_entries", "subscriptions"]
        },
        "reconnection_suggestions": {
            "patterns": ["who should i call", "reconnect"],
            "domains": ["people", "interactions", "borrowed_lent"]
        }
    }

    async def query(self, natural_language_query: str) -> QueryResult:
        """Process natural language query and return structured results."""
```

**Location:** `src/life_os/semantic_query.py`

### 8.6 K-Line Integration

Life data connects to K-line memory:

```python
class LifeDataKLineIntegration:
    """Integrate life data patterns into K-line memory."""

    def encode_life_pattern(self, domain: str, data: Dict) -> np.ndarray:
        """Encode life data pattern for K-line storage."""
        # Get domain cassette
        cassette = LIFE_DATA_DOMAINS[domain]["cassette"]

        # Create pattern description
        description = self.describe_pattern(domain, data)

        # Encode through GSE
        encoded = self.gse_encoder.encode(description)

        # Apply cassette-specific bank weighting
        weighted = self.apply_cassette_weights(encoded, cassette)

        return weighted

    def store_life_kline(self, domain: str, data: Dict, strength: float = 1.0):
        """Store life pattern as K-line for future recognition."""
        vector = self.encode_life_pattern(domain, data)

        self.hopfield_klines.store(
            pattern=vector,
            label=f"{domain}_{hash(str(data))}",
            strength=strength
        )

        # Sync to daemon
        self.sync_to_daemon(vector, domain, data)
```

---

## Part IX: The Robot Chef Problem

### 9.1 Problem Statement

Life management is fundamentally a **Robot Chef Problem**: parallel orchestration of multiple fuzzy tasks with resource constraints, temporal dependencies, and interruption handling.

```
Morning Routine = {
    make_coffee(),
    shower(),
    get_dressed(),
    check_calendar(),
    eat_breakfast(),
    pack_bag(),
    commute()
}

Constraints:
- shower BEFORE get_dressed
- make_coffee STARTS shower (parallel)
- eat_breakfast OVERLAPS check_calendar (can do both)
- pack_bag BEFORE commute
- Time budget: 90 minutes
- Interruption possible: urgent email notification
```

### 9.2 HTN + Story Compression

The system uses Hierarchical Task Networks with story-based compression:

```python
class LifeHTNPlanner:
    """HTN planner for life task orchestration."""

    def plan_morning(self, context: PassiveContext, constraints: Dict) -> Plan:
        """Plan morning routine given context."""

        # Load morning routine template (story attractor)
        story = self.klines.recall("morning_routine_pattern")

        # Decompose into subtasks
        tasks = self.htn.decompose(
            goal="ready_for_day",
            initial_state=context,
            methods=self.morning_methods
        )

        # Apply Allen temporal constraints
        schedule = self.allen_algebra.schedule(
            tasks,
            constraints={
                ("shower", "get_dressed"): "before",
                ("make_coffee", "shower"): "starts",
                ("eat_breakfast", "check_calendar"): "overlaps"
            },
            deadline=context.first_meeting_time - timedelta(minutes=15)
        )

        return Plan(
            tasks=schedule,
            story_frame="morning_routine",
            fallback=self.plan_minimal_morning(context)
        )
```

### 9.3 Interruption Handling

```python
def handle_interruption(self, current_plan: Plan, interruption: Event) -> Plan:
    """Replan when interrupted."""

    # Evaluate interruption priority
    priority = self.evaluate_priority(interruption, current_plan)

    if priority == "critical":
        # Suspend current plan, handle interruption
        return self.emergency_replan(interruption)

    elif priority == "high":
        # Insert interruption, adjust timeline
        return self.insert_and_replan(current_plan, interruption)

    elif priority == "low":
        # Queue for later
        self.queue_for_later(interruption)
        return current_plan
```

---

## Part X: MCP Tools for Life OS

### 10.1 Current Tool Categories (73+ tools)

| Category | Count | Tools |
|----------|-------|-------|
| **Pipeline** | 3 | encode_text, process_query, get_society_state |
| **Memory** | 2 | query_memory, store_memory |
| **Reasoning** | 2 | reason_comparison, reason_causal |
| **Uncertainty** | 9 | detect, attribute, clarify, integrate, resolve, search, history, stats, pathway |
| **Dreaming** | 7 | dream, antibody_lookup, antibody_register, epoch, stats, start_background, stop_background |
| **Teaching** | 8 | status, data_info, train, validate, export, coverage, encode, analyze |
| **Voice** | 5 | set_profile, get_similarity, list, analyze, delete |
| **System** | 8 | file ops, calendar, app launch, web search/fetch |
| **Context** | 4 | current, calendar, health, society |
| **Life OS Core** | ~10 | health, tasks, habits, food, people, budget, subscriptions, events |
| **Personal Intelligence** | 32 | vehicles, travel, decisions, experiments, borrowed/lent, gifts, experiences, providers, skills, questions, focus, friction, wardrobe, measurements, allergies, ideas (add/get for each) |

### 10.2 Life OS Tools (IMPLEMENTED - v6.0)

```python
LIFE_OS_TOOLS = {
    # ═══════════════════════════════════════════════════════════════════
    # CORE LIFE OS TOOLS (Implemented)
    # ═══════════════════════════════════════════════════════════════════

    # Health & Wellness
    "add_health_metric": "Record health measurement",
    "get_health_metrics": "Get health summary for period",
    "add_daily_summary": "Create daily summary",
    "get_daily_summaries": "Get daily summaries",

    # Tasks & Habits
    "add_task": "Add new task",
    "get_tasks": "Get tasks by status/priority",
    "add_habit": "Create habit to track",
    "get_habits": "Get habits and completion status",

    # Nutrition
    "add_food_log": "Log food consumption",
    "get_food_log": "Get food log entries",
    "lookup_nutrition": "USDA/OpenFoodFacts nutrition lookup",
    "lookup_barcode": "Barcode nutrition lookup",

    # Relationships
    "add_person": "Add person to track",
    "get_people": "Get all people",
    "add_interaction": "Record interaction",
    "get_interactions": "Get interaction history",

    # Financial
    "add_budget_entry": "Record income/expense",
    "get_budget_entries": "Get budget entries",
    "add_subscription": "Track subscription",
    "get_subscriptions": "Get subscriptions",

    # Home Management
    "add_home_chore": "Add household chore",
    "get_home_chores": "Get chores by status",
    "add_home_inventory": "Add item to inventory",
    "get_home_inventory": "Search inventory",

    # ═══════════════════════════════════════════════════════════════════
    # PERSONAL LIFE INTELLIGENCE TOOLS (NEW - v6.0)
    # ═══════════════════════════════════════════════════════════════════

    # Vehicles & Travel
    "add_vehicle": "Track vehicle (car, bike, etc.)",
    "get_vehicles": "Get all vehicles",
    "add_travel_history": "Log trip/travel",
    "get_travel_history": "Get travel history",

    # Decisions & Experiments
    "add_decision_log": "Log important decision",
    "get_decision_logs": "Get decision history",
    "add_experiment": "Track personal experiment",
    "get_experiments": "Get experiments by status",

    # Social Tracking
    "add_borrowed_lent": "Track borrowed/lent items",
    "get_borrowed_lent": "Get outstanding items",
    "add_gift_tracking": "Log gift given/received",
    "get_gift_tracking": "Get gift history",

    # Wishlist & Experiences
    "add_experience_wishlist": "Add experience to try",
    "get_experience_wishlist": "Get wishlist items",

    # Service Providers
    "add_provider": "Add service provider",
    "get_providers": "Get providers by type",

    # Personal Development
    "add_skill": "Track skill/proficiency",
    "get_skills": "Get skill inventory",
    "add_question": "Log question to research",
    "get_questions": "Get question backlog",

    # Context & Friction
    "add_focus_context": "Track active focus area",
    "get_focus_contexts": "Get focus contexts",
    "add_recurring_friction": "Log recurring problem",
    "get_recurring_friction": "Get friction points",

    # Personal Items
    "add_wardrobe_item": "Add clothing/accessory",
    "get_wardrobe": "Get wardrobe inventory",
    "add_body_measurement": "Log body measurements",
    "get_body_measurements": "Get measurement history",

    # Health & Safety
    "add_allergy": "Track allergy/intolerance",
    "get_allergies": "Get allergy information",

    # Ideas
    "add_idea": "Capture idea",
    "get_ideas": "Get idea backlog",

    # ═══════════════════════════════════════════════════════════════════
    # SYSTEM TOOLS
    # ═══════════════════════════════════════════════════════════════════

    # Semantic Queries
    "query_personal_data": "Natural language queries on life data",
    "get_life_dashboard": "Comprehensive life status dashboard",

    # Sync & Memory
    "sync_reminders": "Bidirectional Apple Reminders sync",
}
```

---

## Part XI: File Structure

```
relational-ai/
├── src/
│   ├── core/
│   │   ├── full_pipeline.py          # Main pipeline
│   │   └── pipeline_tracer.py        # Execution tracing
│   │
│   ├── society_of_mind/              # Layer 2 orchestration
│   │   ├── orchestrator.py
│   │   └── networks/
│   │
│   ├── math_agents/                  # Layer 1 blind math
│   │   ├── htn_engine.py
│   │   ├── allen_algebra.py
│   │   └── robot_chef.py
│   │
│   ├── uncertainty/                  # Uncertainty resolution
│   │   ├── detector.py
│   │   ├── attribution.py
│   │   ├── clarification.py
│   │   ├── integration.py
│   │   └── resolver.py
│   │
│   ├── learning/                     # Dreaming + Pattern Learning
│   │   ├── dream_pairs.py
│   │   ├── antibody_registry.py
│   │   ├── dreaming.py
│   │   ├── background_dreamer.py
│   │   ├── pattern_detector.py       # ELLMO: Behavioral patterns
│   │   └── action_predictor.py       # ELLMO: Action prediction
│   │
│   ├── gamification/                 # ELLMO: Gamification Engine
│   │   ├── __init__.py
│   │   ├── xp_engine.py              # XP rewards/penalties
│   │   ├── levels.py                 # Level progression
│   │   ├── multipliers.py            # XP multipliers
│   │   ├── achievements.py           # Achievement system
│   │   ├── badges.py                 # Badge system
│   │   ├── quests.py                 # Quest tracking
│   │   └── quest_generator.py        # Daily quest generation
│   │
│   ├── consciousness/                # ELLMO: Consciousness Simulation
│   │   ├── __init__.py
│   │   ├── simulation_layer.py       # Main consciousness simulation
│   │   ├── attention_tracker.py      # Attention focus tracking
│   │   └── working_memory.py         # Working memory simulation
│   │
│   ├── cassettes/                    # ELLMO: Cassette System
│   │   ├── __init__.py
│   │   ├── base_cassette.py          # Abstract cassette interface
│   │   ├── cassette_manager.py       # Hot-swap management
│   │   ├── hyperfocus_mode.py        # Single-task focus
│   │   ├── chaos_navigator.py        # ADHD multi-task support
│   │   ├── pattern_hunter.py         # Analytics cassette
│   │   └── energy_tracker.py         # Energy monitoring
│   │
│   ├── nlp/                          # ELLMO: NLP Pipeline
│   │   ├── __init__.py
│   │   ├── intent_parser.py          # Intent detection
│   │   ├── entity_extractor.py       # Entity extraction
│   │   └── command_router.py         # Command routing + multi-turn
│   │
│   ├── delivery/                     # ELLMO: Delivery System
│   │   ├── __init__.py
│   │   ├── escalation_manager.py     # Progressive escalation
│   │   └── channel_router.py         # Multi-channel delivery
│   │
│   ├── proactive/                    # Proactive interventions
│   │   ├── proactive_engine.py       # Main engine
│   │   ├── triggers.py               # 31 trigger types
│   │   ├── interventions.py          # Intervention generation
│   │   ├── personalization.py        # ELLMO: User preferences
│   │   └── user_model.py             # ELLMO: User modeling
│   │
│   └── life_os/                      # Life OS (Enhanced v6.0)
│       ├── __init__.py               # 100+ exports (models, APIs, tools)
│       ├── models.py                 # 60+ Pydantic models, 7 new enums
│       ├── database.py               # LifeDatabase (49+ tables, CRUD)
│       ├── nutrition_api.py          # USDA + Open Food Facts integration
│       ├── reminders_sync.py         # Bidirectional Apple Reminders sync
│       ├── memory_manager.py         # Tiered memory (hot/warm/cold)
│       ├── pattern_monitor.py        # Pattern divergence detection
│       ├── device_monitor.py         # SenseOrgan health monitoring
│       ├── semantic_query.py         # Natural language query tool
│       └── migrations/               # Database schema migrations
│           └── 001_initial_schema.py
│
├── daemon/
│   ├── server.py                     # FastAPI daemon (79+ routes)
│   ├── routes/
│   │   ├── life_routes.py            # Life OS REST API (79+ endpoints)
│   │   └── ...
│   └── core/
│       ├── encoder.py
│       └── klines.py
│
├── mcp_server/
│   ├── server.py                     # FastMCP server (73+ tools)
│   └── tools/
│       ├── pipeline_tools.py
│       ├── uncertainty_tools.py
│       ├── dreaming_tools.py
│       ├── life_os_tools.py          # 73+ Life OS MCP tools
│       ├── gamification_tools.py     # ELLMO
│       └── cassette_tools.py         # ELLMO
│
├── scripts/
│   ├── overnight_experience.py       # Overnight training
│   ├── monitor.py                    # Training monitor
│   ├── initial_teaching.py           # Batch teaching
│   └── run_validation_suite.py       # Validation
│
├── tests/
│   ├── test_nlp_system.py            # NLP tests (76/76)
│   ├── test_learning_system.py       # Pattern learning (41/41)
│   ├── test_delivery_system.py       # Delivery tests (45/45)
│   └── ...
│
├── data/
│   ├── teaching_output/
│   │   ├── domain_klines/            # 18 GB K-lines
│   │   └── lexicon/
│   ├── experience_output/            # Overnight session data
│   ├── life_data.db                  # Life OS database
│   └── learned_concepts.db           # Uncertainty learning
│
└── SenseOrgan/                       # Passive context apps
    ├── macOS/
    └── iOS/
```

---

## Part XII: Implementation Roadmap

### Phase 1: Core Platform (COMPLETE)
- [x] GSE Encoding (8192-D vectors)
- [x] Society of Mind (8 networks)
- [x] Math Agents (Hopfield, Kuramoto)
- [x] Uncertainty Resolution (42/42 tests)
- [x] Dreaming System (49/49 tests)
- [x] MCP Server (73+ tools)
- [x] Overnight Training System
- [x] Proactive Interventions

### Phase 2: Enhanced Life Database (COMPLETE - v6.0)
- [x] Database schema with 49+ tables
- [x] 60+ Pydantic models with validation
- [x] 7 new enums (VehicleType, BorrowDirection, GiftType, etc.)
- [x] Tiered memory system (hot/warm/cold)
- [x] Pattern monitoring and divergence detection
- [x] Device health monitoring for SenseOrgan
- [x] Natural language semantic query tool
- [x] 73+ MCP tools for Life OS
- [x] 79+ daemon REST API endpoints
- [x] Bidirectional Apple Reminders sync
- [x] Nutrition API integration (USDA + Open Food Facts)

### Phase 3: Health Integration (IN PROGRESS)
- [x] Health data tables in life_data.db
- [x] Nutrition API integration
- [x] Food logging MCP tools
- [ ] HealthKit Swift integration in SenseOrgan iOS
- [ ] Health pattern recognition alerts
- [ ] Health-based proactive interventions

### Phase 4: Personal Life Intelligence (COMPLETE - v6.0)
- [x] Vehicles & Travel tracking
- [x] Decision logging with outcomes
- [x] Personal experiments tracking
- [x] Borrowed/Lent items
- [x] Gift tracking (given/received)
- [x] Experience wishlist
- [x] Service providers directory
- [x] Skills inventory
- [x] Questions backlog
- [x] Focus contexts
- [x] Recurring friction points
- [x] Wardrobe inventory
- [x] Body measurements
- [x] Allergies/Intolerances
- [x] Idea backlog

### Phase 5: Task & Productivity (PARTIAL)
- [x] Task database and CRUD
- [x] Goal tracking
- [x] Project management
- [ ] HTN decomposition integration
- [ ] Daily/weekly planning
- [ ] Deadline tracking
- [ ] Interruption handling

### Phase 6: Financial & Home (PARTIAL)
- [x] Budget tracking
- [x] Subscription management
- [x] Home inventory
- [x] Home chores
- [x] Maintenance scheduling
- [x] Plant care
- [ ] Smart home integration

### Phase 7: Relationships & Social (PARTIAL)
- [x] People database
- [x] Interaction logging
- [x] Event management
- [ ] Reconnection suggestions (proactive)

### Phase 8: Future Enhancements
- [ ] SenseOrgan iOS app completion
- [ ] Gamification dashboard UI
- [ ] Voice command integration
- [ ] Smart home device control
- [ ] External API integrations (banking, fitness trackers)

---

## Conclusion

Relational AI is evolving from a reasoning system into a comprehensive **Life Operating System**. The core intelligence infrastructure (GSE encoding, Society of Mind, uncertainty resolution, dreaming) provides the foundation for understanding and navigating life's complexity.

The overnight learning system and proactive interventions demonstrate the system's ability to:
1. **Learn continuously** without explicit training
2. **Anticipate needs** based on context
3. **Provide timely assistance** without being asked

With version 6.0, the Enhanced Life Database extends these capabilities across all domains of personal life management:

- **49+ database tables** covering health, tasks, finances, home, relationships, and personal intelligence
- **73+ MCP tools** for comprehensive life data access
- **Tiered memory system** for efficient context management
- **Pattern monitoring** for divergence detection and proactive alerts
- **Semantic query layer** for natural language access to personal data

**The goal is not to replace human judgment but to provide a genuine AI partner that understands your life context and helps you navigate it effectively.**

---

*"Intelligence is not computation. Intelligence is navigation through constraint fields by situated agents. A Life OS should help you navigate your life's constraint fields more effectively."*

---

**Document Version 6.0 — January 7, 2026**
**Relational AI: Enhanced Life Database + Personal Intelligence**
**Status: CORE COMPLETE, ENHANCED LIFE DATABASE COMPLETE (49+ tables, 73+ tools)**

## Related Concepts

- [[relational-ai]] — Four-layer architecture powering the Life OS
- [[Quest]] — Gamified engagement layer with constrained hallucination
- [[Geometric Semantic Encoding]] — Domain cassette system for life management encoding
