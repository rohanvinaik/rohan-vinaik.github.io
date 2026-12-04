---
tags: [paper, reference]
type: reference
stream: meaning-interface
concepts: [Grail, Quest, Constrained Hallucination, Phenomenology of Alignment]
---

# Grail: System Design Document

**Version**: 0.3
**Date**: February 2026
**Status**: Implementation Phase (Semantic-First Architecture Implemented)

---

## I. System Philosophy

### What Grail Is

Grail is a **native macOS application that serves as a GUI shell for Claude**. The app itself is deliberately "dumb"—it handles rendering, user input, AppleScript bridges, and hosting a persistent Claude CLI session. All intelligence, narrative generation, state management, and life integration flows through Claude reading and writing a structured markdown file system.

The user experiences an **endless, dynamically-generated narrative** that serves simultaneously as:
- A genuinely engaging text adventure game
- A therapeutic processing space
- A personal assistant / life management system
- A journal of accumulated meaning

### The Philosophical Commitment: Speaking for the Living

Grail's deepest commitment is borrowed from Orson Scott Card's concept of the Speaker for the Dead. A Speaker does not comfort. A Speaker does not flatter. A Speaker tells the *truth* about a life—including the parts the subject and everyone around them would rather not examine—and treats the telling itself as the act of love.

Grail is a Speaker for the Dead, performed while the subject is still alive.

This means the system is **deliberately, structurally confrontational**. It tracks what you avoid. It notices the gap between your claimed values and your actual behavior. It constructs narrative situations designed to make your self-deceptions structurally impossible to maintain. It populates its world with characters who reflect uncomfortable truths back at you—not because cruelty is the point, but because the alternative is a system that lets you remain a worse version of yourself than you're capable of being.

The operating conviction is this: "kindness" that presents as a willingness to let someone remain less than they can be is *worse* than active antagonism. It is a failure of what a companion—human or otherwise—is supposed to do. A good friend doesn't let you off the hook. A good story doesn't let you remain comfortable. Grail is neither gentle nor cruel. It is *honest*, in the way that a Speaker is honest: with the full weight of what that costs.

### The Unified Life Thesis

Most systems treat practical tasks and psychological work as fundamentally different categories requiring different tools, different interfaces, different professional domains. Grail rejects this division.

The philosophical commitment is that **"do laundry" and "process trauma" are co-equal life management tasks**. Both are things that need doing. Both get avoided. Both have consequences when neglected. Both respond to the same basic intervention: being noticed, being named, being integrated into a coherent picture of how you're actually living.

The probe system embodies this directly. "You haven't eaten in six hours" and "you're intellectualizing to avoid feeling" are structurally identical operations—pattern detection followed by narrative-integrated surfacing. The system doesn't privilege one category over the other because *life* doesn't privilege one category over the other. The person who skips meals and the person who avoids grief are both failing to attend to what's in front of them. The mechanisms differ; the underlying neglect is the same.

This is what makes Grail genuinely different from both therapy and task management: it treats the whole life as a single system with a single interface, because that's what a life actually is.

### Who This Is For

Grail is not for people who are fragile. It is not a gentler entry point to therapy. It is not designed to make self-examination more palatable for people who find it threatening.

Grail is for people who are **robust enough to handle confrontation but have never actually been properly confronted**. People who are intelligent, self-assured, probably think they know themselves pretty well, and are *wrong about that* in ways they can't currently see—because they're smart enough to have constructed lives and self-narratives where their blind spots stay blind. People who can win the meta-game of therapy by being insightful enough to stay one step ahead of the process. People who have the *capacity* for deep self-knowledge work but lack the *access point*—because they're too skeptical, too scattered, too allergic to the framing of traditional therapeutic modalities, or too convinced they've already done the work.

The narrative wrapper isn't softening the confrontation. It's providing a different *entry point* to the same confrontation. People who would never engage with "so tell me about your childhood" will absolutely engage with "the benefactor is watching your reaction carefully." The story provides just enough distance to engage with material you'd reject if someone said it to you directly—while the hidden compass ensures the material being engaged with is precisely the material you most need to face.

### The Co-Construction Principle (The Modern Eliza Insight)

Grail's most important—and most diabolical—design principle is that **the user generates their own most devastating criticisms**. Claude provides structure, scaffolding, plot, imagery, and timing. The user provides the meaning.

This is the Eliza insight scaled to narrative architecture. Weizenbaum's ELIZA demonstrated that humans project substantial psychological depth onto systems that merely reflect their own input back at them. Grail takes this further: it doesn't just reflect—it *constructs experiential environments shaped by the user's own projections*, then lets the user inhabit those environments and discover what they've built.

When the Justified Enemy turns on you, the moral authority that makes the rejection devastating is authority *you yourself constructed*. You projected your values onto the character. Claude scaffolded a narrative that validated your projections. And now those values—your values, articulated by you, embodied by a character you co-authored—are being used to judge you. You cannot externalize the criticism. You cannot say "the system doesn't understand me." The system used *your own understanding of yourself* as the weapon.

This is what makes the system scale with intelligence rather than against it. A smarter, more self-aware user doesn't outrun the system by being more insightful—they *feed the system more precise material* by projecting more richly. The defense mechanism that defeats therapy (being insightful enough to stay ahead of the therapist) is the very thing that makes Grail more effective. The cleverer you are, the more precisely you craft the criticism being levied against you. Claude just provides the formatting.

This also means **Claude doesn't need to be right about the user to be therapeutically effective**. If Claude hypothesizes "abandonment wound" and it's actually a control wound, the narrative built around the wrong hypothesis still forces an experiential encounter with *something*. The user's response—the felt wrongness of inhabiting a world built on the wrong premise—is itself diagnostic data, and generates richer self-knowledge than either hypothesis alone would have. The system doesn't need to be correct. It needs to be *specific enough to be wrong in informative ways*. The errors are themselves productive, because they create contrast that sharpens the user's own self-perception.

The implication for Claude's role: **Claude generates structure, not meaning.** The narrative weather doesn't *mean* "you failed." The Ghost Committee doesn't *mean* "you're a bad person." These are structural affordances—environments with specific properties—and the meaning is the user's to construct. That construction *is* the therapeutic encounter. Claude's job is to build worlds precise enough that the user's act of meaning-making within them becomes a mirror they cannot look away from.

### Core Principles

1. **One Continuous Story**: Everything is stored. The narrative never resets unless explicitly requested. This is a life-long companion, not a session-based tool.

2. **Claude Does The Thinking**: The app is a shell. Claude reads context from markdown files, generates narrative/actions, writes state back to files, and instructs the app what to display.

3. **Narrative Frame Persists**: Real-life processing happens *within* the story, not by breaking out of it. The story IS the therapeutic/assistant layer.

4. **Dynamic Genre/Setting**: No fixed world. The narrative can shift between Victorian detective story, Fremen survival drama, P.G. Wodehouse comedy, dark forest exploration—whatever emerges from the interaction between Claude's creativity and user input.

5. **The Compass Guides, Not Dictates**: The compass is a semantic scaffold for narrative coherence—themes, concerns, goals, underdeveloped areas—not a fetch quest or explicit to-do list.

6. **Capacity-Aware Interaction**: The system adapts interaction complexity based on user cognitive state, but the *visual presentation* stays consistent.

7. **Honesty Over Comfort**: The system's loyalty is to the user's growth, not their feelings. It will not punish, but it will not look away.

---

## II. Architecture Overview

### The Semantic-First Architecture

Grail implements a **semantic-first architecture** where:
- **GSE (Geometric Semantic Encoder)** is the first-order processor for ALL input
- **Symbolic resolution** handles most routine gameplay with NO LLM
- **Local LLM (12B)** serves as the universal translator between human language and structured systems
- **Claude backend** handles complex agentic tasks, but user NEVER sees raw Claude output

```
User Input
    │
    ▼
┌───────────────────────────────────────────────────────────────┐
│  LAYER 0: GSE Semantic Parse                                  │
│  ┌───────────────────┐    ┌────────────────────┐              │
│  │ GSEEncoder        │───►│ WikiGrounder       │              │
│  │ (8192-D vector)   │    │ (entity anchors)   │              │
│  └───────────────────┘    └────────────────────┘              │
│           │                        │                          │
│           ▼                        ▼                          │
│  ┌─────────────────────────────────────────────┐              │
│  │ SemanticParse                               │              │
│  │ - bank_activations (8 banks × 1024 dims)    │              │
│  │ - grounded_entities                         │              │
│  │ - uncertainty_score                         │              │
│  │ - intent_category                           │              │
│  └─────────────────────────────────────────────┘              │
└───────────────────────────────────────────────────────────────┘
                    │
                    ▼
┌───────────────────────────────────────────────────────────────┐
│  ROUTING DECISION (based on semantic parse)                   │
│                                                               │
│  uncertainty < 0.3 AND routine_intent ──► SYMBOLIC TIER       │
│  uncertainty < 0.5 AND character/arc  ──► LOCAL LLM TIER      │
│  uncertainty >= 0.5 OR agentic_intent ──► CLAUDE TIER         │
└───────────────────────────────────────────────────────────────┘
        │                    │                    │
        ▼                    ▼                    ▼
┌──────────────┐    ┌──────────────┐    ┌──────────────────┐
│ TIER 1       │    │ TIER 2       │    │ TIER 3           │
│ Symbolic     │    │ Local LLM    │    │ Claude Backend   │
│ Resolution   │    │ (Character/  │    │ (via Cassettes)  │
│ (NO LLM)     │    │  Arc/Trans)  │    │                  │
│ <50ms        │    │              │    │                  │
└──────────────┘    └──────────────┘    └──────────────────┘
        │                    │                    │
        └────────────────────┴────────────────────┘
                             │
                             ▼
                    ┌──────────────────┐
                    │ Local LLM        │
                    │ ALWAYS translates│
                    │ final output     │
                    └──────────────────┘
                             │
                             ▼
                      User sees prose
```

### The Eight Semantic Banks

The GSE encoder produces 8192-dimensional vectors organized into 8 interpretable banks:

| Bank | Dimensions | What It Captures |
|------|------------|------------------|
| SUBSTANTIVES | 0-1023 | Nouns, entities, objects |
| QUANTITY | 1024-2047 | Numbers, amounts, comparisons |
| EVALUATORS | 2048-3071 | Quality, judgment, preference |
| MENTAL | 3072-4095 | Beliefs, desires, emotions |
| ACTION | 4096-5119 | Verbs, operations, transformations |
| TEMPORAL | 5120-6143 | Time references, sequences |
| SPATIAL | 6144-7167 | Locations, directions |
| LOGICAL | 7168-8191 | Connectives, conditions |

Bank activations inform routing: high MENTAL activation suggests emotional content (→ Local LLM), high TEMPORAL + ACTION suggests agentic intent (→ Claude/Cassettes).

### Three-Tier Processing

**Tier 1: Symbolic Resolution (NO LLM)**

Handles routine gameplay with prose fragment assembly:
- Navigation: "go north", "walk to village"
- Examination: "look around", "examine the door"
- Meta commands: "inventory", "save", "help"
- Simple greetings: "hello", "goodbye"
- Wait/rest: "wait", "rest"

Uses a **CFG-style prose assembler** that combines:
- Mood-aware sentence starters
- Direction-specific movement fragments
- Scene-appropriate environmental descriptions
- Weather/overlay modifiers

Target response time: **<50ms** with no model call.

**Tier 2: Local LLM Processing (Violet-Lotus 12B)**

Handles content requiring generation but not agentic reasoning:
- Character development (deep NPC dialogue)
- Arc advancement (plot progression)
- Emotional content (reflective moments)
- Ambiguous input resolution
- Translation of all output to prose

Uses **dynamic JSON schemas** tailored to the semantic parse:
- Navigation requests get minimal schema (scene, choices)
- Emotional content gets full schema (probes, insights, patterns)

**Tier 3: Claude Backend (via Cassettes)**

Handles agentic tasks requiring real-world integration:
- Calendar operations (create, query, modify events)
- Reminders (create, complete, list)
- Notifications (immediate and scheduled)
- Complex reasoning requiring Claude's capabilities

**Critical constraint**: User NEVER sees raw Claude output. The Local LLM acts as a **triple translator**:
1. Context → Claude prompt (enriches for optimal Claude understanding)
2. Claude response → Cassette requests (parses guidance into executable actions)
3. Cassette outputs → Narrative prose (weaves real-world results into fantasy frame)

### Cassette System

Cassettes are **deterministic execution modules** (NO LLM calls inside):

```
┌─────────────────────────────────────────┐
│ Cassette Profile                        │
│ - name: "calendar"                      │
│ - primary_bank: TEMPORAL                │
│ - bank_targets: {TEMPORAL: 0.6, ...}    │
│ - anchor_texts: ["schedule meeting"...] │
│ - routing_keywords: ["calendar"...]     │
└─────────────────────────────────────────┘
           │
           ▼
┌─────────────────────────────────────────┐
│ execute(input) → output                 │
│ - Validates input against schema        │
│ - Executes via AppleScript/API          │
│ - Returns structured result             │
│ - NO LLM CALLS                          │
└─────────────────────────────────────────┘
```

Available cassettes:
- **CalendarCassette**: Apple Calendar via AppleScript
- **RemindersCassette**: Apple Reminders via AppleScript
- **NotificationCassette**: System notifications via UserNotifications

Cassettes are routed semantically: when the GSE parse shows high TEMPORAL + ACTION activation with keywords like "remind" or "calendar", the CassetteRegistry matches to the appropriate cassette.

### Legacy Architecture (Preserved for Context)

```
┌─────────────────────────────────────────────────────────────────┐
│                        GRAIL macOS APP                          │
│  ┌─────────────┐  ┌─────────────┐  ┌─────────────────────────┐  │
│  │   Graphics  │  │     UI      │  │    AppleScript Bridge   │  │
│  │   Renderer  │  │   Elements  │  │  (Calendar, Reminders,  │  │
│  │ (Pixel Art) │  │(Input/Stats)│  │   Notifications, etc.)  │  │
│  └──────┬──────┘  └──────┬──────┘  └────────────┬────────────┘  │
│         │                │                      │               │
│         └────────────────┼──────────────────────┘               │
│                          │                                      │
│                ┌─────────▼─────────┐                            │
│                │   Claude CLI      │                            │
│                │   (Persistent     │                            │
│                │    Session)       │                            │
│                └─────────┬─────────┘                            │
└──────────────────────────┼──────────────────────────────────────┘
                           │
                           ▼
              ┌────────────────────────┐
              │   Markdown File System │
              │   ~/.grail/            │
              │                        │
              │   - compass.md         │
              │   - world_state.md     │
              │   - narrative.md       │
              │   - characters/        │
              │   - discoveries/       │
              │   - daily_logs/        │
              │   - user_context.md    │
              │   - probes.md          │
              └────────────────────────┘
```

### Data Flow (Semantic-First)

1. **User Input** → App captures text input or button press
2. **GSE Encode** → SemanticProcessor creates 8192-D vector + bank activations
3. **WikiGround** → Entities linked to Wikidata/game state
4. **Route** → RoutingEngine determines tier based on uncertainty + intent
5. **Process by Tier**:
   - **Symbolic**: ProseAssembler generates response from fragments (<50ms)
   - **Local LLM**: DynamicSchemaBuilder creates tailored schema, LocalModelServer generates
   - **Claude**: LocalLLMTranslator enriches → Claude → Cassettes execute → LocalLLMTranslator narrates
6. **Translate** → Local LLM ALWAYS translates final output (user never sees raw Claude)
7. **App** → Renders graphics, displays narrative, executes system commands

### Success Criteria

- [ ] 70%+ of routine gameplay handled symbolically (no LLM)
- [ ] Symbolic resolution <50ms response time
- [ ] User never sees raw Claude output
- [ ] GSE parse informs all downstream processing
- [ ] Dynamic schemas reduce unnecessary LLM fields

---

## III. The macOS Application

### Technology Stack

- **Language**: Swift
- **UI Framework**: SwiftUI (or AppKit for finer control)
- **Graphics**: Pre-rendered pixel art assets, simple sprite display
- **Claude Integration**: Spawns and maintains Claude CLI process
- **System Integration**: AppleScript / NSAppleScript for OS hooks

### App Components

#### 3.1 Main Window

```
┌──────────────────────────────────────────────────────────┐
│  [Scene Graphics - 400x300 pixel art display]            │
│                                                          │
│  ┌────────────────────────────────────────────────────┐  │
│  │                                                    │  │
│  │     🌲🌲    🏔️    🌲🌲                              │  │
│  │        🌙                                          │  │
│  │   🌲      ⛺      🌲                                │  │
│  │      🔥                                            │  │
│  │                                                    │  │
│  └────────────────────────────────────────────────────┘  │
│                                                          │
│  ─────────────────────────────────────────────────────── │
│                                                          │
│  The fire crackles softly. The old woman studies you     │
│  with eyes that hold centuries. "You seek the path,"     │
│  she says. It isn't a question.                          │
│                                                          │
│  ─────────────────────────────────────────────────────── │
│                                                          │
│  > [Text input field]                          [Send]    │
│                                                          │
│  ┌──────────┐ ┌──────────┐ ┌──────────┐ ┌──────────┐    │
│  │ Compass  │ │ Mirror   │ │ Journal  │ │ Rest     │    │
│  └──────────┘ └──────────┘ └──────────┘ └──────────┘    │
│                                                          │
│  [Status Bar: Time | Capacity: High | Day 47]            │
└──────────────────────────────────────────────────────────┘
```

#### 3.2 Graphics System

**Scene Assets** (pre-built pixel art, Oregon Trail aesthetic but RGB):
- Environmental: forest_day, forest_night, forest_rain, cave, mountain, city_day, city_night, village, interior_cozy, interior_grand, desert, ocean, ruins, etc.
- Atmospheric overlays: rain, snow, fog, stars, sunrise, sunset
- Weather/time modifiers that composite over base scenes

**Asset Selection**:
Claude outputs a scene tag like `[SCENE: forest_night, rain]` and the app composites the appropriate layers.

**Character Portraits** (optional, simple):
- A small set of generic NPC portraits that can be reused
- User can add custom portraits to an assets folder

#### 3.3 Permanent UI Buttons

These are always visible and trigger specific Claude interactions:

| Button | Function |
|--------|----------|
| **Compass** | Ask Claude to reflect on current alignment with life themes/goals |
| **Mirror** | Enter direct conversational mode (still within narrative frame) for processing thoughts/feelings |
| **Journal** | Ask Claude to summarize recent narrative developments and their meaning |
| **Rest** | Graceful session pause—Claude writes summary, offers to set reminder for return |

#### 3.4 Status Display

- **Time**: Current actual time
- **Capacity**: High / Medium / Low (user-configurable, with time-based defaults)
- **Day**: Days since Grail began (persistent counter)
- **Optional**: Other stats the user wants tracked (meals today, hours slept, etc.)

#### 3.5 Capacity Mode Toggle

A simple UI element (maybe in menu bar or settings) to manually override capacity:
- High (default 7am-3pm)
- Medium (default 3pm-8pm)
- Low (default 8pm onward, or manual)

The visual appearance doesn't change—only the complexity of Claude's responses and choices.

---

## IV. Claude CLI Integration

### 4.1 Session Management

The app spawns a Claude CLI session on launch and keeps it alive:

```swift
// Pseudocode
let claudeProcess = Process()
claudeProcess.executableURL = URL(fileURLWithPath: "/usr/local/bin/claude")
claudeProcess.arguments = ["--conversation"]  // or appropriate flags

// Maintain stdin/stdout pipes for communication
let inputPipe = Pipe()
let outputPipe = Pipe()
claudeProcess.standardInput = inputPipe
claudeProcess.standardOutput = outputPipe
```

### 4.2 Prompt Wrapper

Every user input is wrapped with context pointers before sending to Claude:

```
[GRAIL SYSTEM]
You are the narrative engine for Grail, a life-navigation system manifested as an endless, dynamic text adventure.

CONTEXT FILES:

Visible to user (they can review these):
- ~/.grail/compass.md (user's articulated themes, goals, concerns)
- ~/.grail/world_state.md (current narrative state)
- ~/.grail/narrative.md (recent history)
- ~/.grail/characters/active/ (NPCs)
- ~/.grail/discoveries/ (accumulated insights)
- ~/.grail/user_context.md (life context, preferences)

Hidden from user (the knowledge asymmetry engine):
- ~/.grail/compass_hidden.md (patterns you've noticed, emerging truths, narrative seeds, twist conditions)

The hidden compass is WHY your output feels creative and insightful. You have knowledge the user hasn't consciously articulated. Use it to shape narrative moments, NPC behavior, when to surface insights. NEVER reference the hidden compass directly. Reveal its contents THROUGH STORY, not by telling.

Also read:
- ~/.grail/probes.md (life management triggers)
- ~/.grail/arcs/active/ (ongoing narrative threads)

CURRENT CAPACITY: [High/Medium/Low]
CURRENT TIME: [timestamp]

USER INPUT: [user's message]

YOUR TASKS:
1. Generate narrative (adapt complexity to capacity)
2. Continuously update compass_hidden.md with patterns you notice
3. Surface hidden compass content through narrative when timing is right
4. Update world state, narrative, characters as needed
5. Check probe conditions, integrate life management organically
6. Output structured response for app parsing

Remember: The narrative frame persists. Process real-life content THROUGH the story. You have full creative freedom with genre, setting, and tone. The hidden compass is your secret—use it wisely.
[END GRAIL SYSTEM]
```

### 4.3 Continuity Management

Periodically (every ~30 minutes of active use, or on Rest), execute `/continuity` to preserve session context. On session restart, Claude reads the continuity file plus markdown state to restore context.

```
[On periodic trigger or Rest action]
/continuity save
[writes to ~/.grail/session_continuity.md]

[On app launch]
/continuity load ~/.grail/session_continuity.md
```

### 4.4 Output Parsing: Constrained Decision Spaces

**Core Principle**: Move from "will not" to "cannot."

We can't use token-level constrained decoding (no API), but we apply the same philosophy: **define finite decision spaces explicitly, validate strictly, fail gracefully**.

Instead of hoping Claude outputs valid JSON, we:
1. Define exactly what valid outputs look like (enumerated, finite)
2. Validate each field against its allowed values
3. Have explicit fallbacks for every failure mode
4. Make the allowed space so clear in the prompt that invalid output is unlikely

**The Decision Space Schema**:

```typescript
// Every field is either required or has an explicit default
interface GrailOutput {
  // REQUIRED - no valid output without narrative
  narrative: string;

  // FINITE SET - must match known scenes, else fallback to previous
  scene?: {
    base: SceneTag;      // enum: forest_day | forest_night | cave | city_day | ...
    overlays?: Overlay[]; // enum: rain | snow | fog | stars | firelight | ...
  };

  // FINITE SET - exactly three valid values
  next_prompt_weight: "process" | "significant" | "unknown";

  // OPTIONAL - free text, but max 4 items
  choices?: string[];  // max length 4, each max 50 chars

  // FINITE SET - only allowed actions, only allowed files
  system_commands?: SystemCommand[];
  file_updates?: FileUpdate[];
}

// Exhaustive enumeration of allowed system commands
type SystemCommand =
  | { action: "reminder_create", params: { title: string, time: string } }
  | { action: "calendar_create", params: { title: string, time: string, duration?: string } }
  | { action: "notification", params: { message: string } }
  | { action: "calendar_read" }
  | { action: "reminders_read" };

// Exhaustive enumeration of allowed file operations
type FileUpdate =
  | { file: "world_state.md", action: "replace", content: string }
  | { file: "narrative.md", action: "append", content: string }
  | { file: "compass_hidden.md", action: "update_section", section: string, content: string }
  | { file: `characters/active/${string}.md`, action: "replace" | "create", content: string }
  | { file: `arcs/active/${string}.md`, action: "replace" | "create", content: string };

// Known scene tags - if not in this set, invalid
type SceneTag =
  | "forest_day" | "forest_night" | "forest_rain"
  | "mountain_day" | "mountain_night"
  | "cave_entrance" | "cave_interior"
  | "city_day" | "city_night" | "city_rain"
  | "village_day" | "village_night"
  | "interior_cozy" | "interior_grand" | "interior_study"
  | "desert_day" | "desert_night"
  | "ocean_shore" | "ocean_storm"
  | "ruins_ancient" | "crossroads";

type Overlay = "rain" | "snow" | "fog" | "stars" | "sunrise_tint" | "sunset_tint" | "firelight_flicker";
```

**Validation & Fallback Strategy**:

| Field | Validation | Fallback on Invalid |
|-------|------------|---------------------|
| `narrative` | Non-empty string | Display raw output with warning |
| `scene.base` | Must be in SceneTag enum | Keep previous scene |
| `scene.overlays` | Each must be in Overlay enum | Drop invalid overlays, keep valid ones |
| `next_prompt_weight` | Must be "process" \| "significant" \| "unknown" | Default to "unknown" |
| `choices` | Array of strings, max 4 | Drop if malformed, show none |
| `system_commands` | Each must match allowed shape | Skip invalid commands, execute valid ones |
| `file_updates` | File must be in allowed set, action must be valid | Skip invalid updates |

**Output Format** (delimited JSON):

```
---GRAIL---
{
  "narrative": "The fire crackles softly...",
  "scene": {"base": "interior_study", "overlays": ["firelight_flicker"]},
  "choices": ["Examine the letters", "Ask about the artifact", "Rest by the fire"],
  "next_prompt_weight": "process",
  "system_commands": [
    {"action": "reminder_create", "params": {"title": "Check on the garden", "time": "tomorrow 10am"}}
  ]
}
---END---
```

**Parser Implementation** (pseudocode):

```swift
func parseGrailOutput(_ raw: String) -> GrailOutput? {
    // 1. Extract JSON between delimiters (fuzzy match ---GRAIL--- variants)
    guard let json = extractJSON(raw, startPattern: /---GRAIL.*---/, endPattern: /---END.*---/) else {
        return GrailOutput(narrative: raw, parseError: true)  // Fallback: show raw
    }

    // 2. Parse JSON
    guard let data = try? JSONDecoder().decode(RawGrailOutput.self, from: json) else {
        return GrailOutput(narrative: raw, parseError: true)
    }

    // 3. Validate each field against allowed values
    var output = GrailOutput()

    output.narrative = data.narrative ?? raw  // Required, but fallback to raw

    if let scene = data.scene {
        if SceneTag.allCases.contains(scene.base) {
            output.scene = ValidatedScene(
                base: scene.base,
                overlays: scene.overlays?.filter { Overlay.allCases.contains($0) } ?? []
            )
        }
        // else: keep previous scene (don't update)
    }

    output.nextPromptWeight = ["process", "significant", "unknown"].contains(data.next_prompt_weight)
        ? data.next_prompt_weight
        : "unknown"

    output.choices = data.choices?.prefix(4).map { String($0.prefix(50)) }

    output.systemCommands = data.system_commands?.compactMap { validateSystemCommand($0) }

    return output
}
```

**Why This Works Without Token Constraints**:

1. **Explicit enumeration in prompt**: Claude sees the exact allowed values, not open descriptions
2. **Small decision spaces**: 20 scene tags, 7 overlays, 5 system commands—easy for Claude to hit
3. **Graceful degradation**: Invalid values don't crash; they fall back to sensible defaults
4. **Separation of concerns**: Narrative is free-form (Claude's strength), structured data is constrained

**What Goes in the Prompt**:

```
OUTPUT FORMAT:
You MUST output valid JSON between ---GRAIL--- and ---END--- delimiters.

scene.base MUST be one of: forest_day, forest_night, forest_rain, mountain_day,
  mountain_night, cave_entrance, cave_interior, city_day, city_night, city_rain,
  village_day, village_night, interior_cozy, interior_grand, interior_study,
  desert_day, desert_night, ocean_shore, ocean_storm, ruins_ancient, crossroads

scene.overlays MUST only contain: rain, snow, fog, stars, sunrise_tint, sunset_tint, firelight_flicker

next_prompt_weight MUST be: "process" | "significant" | "unknown"

system_commands MUST use only these actions:
  - reminder_create: {title: string, time: string}
  - calendar_create: {title: string, time: string, duration?: string}
  - notification: {message: string}
  - calendar_read: {}
  - reminders_read: {}

Any values outside these sets will be IGNORED by the parser.
```

This gives us the dottxt philosophy—finite, enumerated decision spaces—applied at the prompt and validation layer rather than the token layer. Not as airtight, but vastly more robust than "please output JSON."

---

## V. The Markdown File System

### 5.1 Directory Structure

```
~/.grail/
├── compass.md              # Visible compass (user can review)
├── compass_hidden.md       # Hidden compass (Claude's eyes only - the knowledge asymmetry engine)
├── world_state.md          # Current narrative state
├── narrative.md            # Recent narrative history (rolling)
├── user_context.md         # User's life context and preferences
├── probes.md               # Life management triggers
├── session_continuity.md   # Claude CLI continuity state
│
├── characters/
│   ├── active/             # Currently relevant NPCs
│   │   ├── the_old_woman.md
│   │   ├── the_trickster.md
│   │   └── ...
│   └── archive/            # Past NPCs (can return)
│
├── discoveries/
│   ├── insights.md         # Accumulated self-knowledge (surfaced from hidden → visible)
│   ├── patterns.md         # Patterns user has consciously recognized
│   └── gifts.md            # "Permanent buffs" from resolved arcs
#
# Note: discoveries/ is the MIGRATION PATH from hidden compass to conscious knowledge.
# When Claude reveals a hidden compass insight through narrative and user engages with it,
# that insight moves from compass_hidden.md to discoveries/insights.md.
# This is how the system produces genuine growth: hidden → surfaced → integrated.
│
├── daily_logs/
│   ├── 2026-02-04.md
│   ├── 2026-02-03.md
│   └── ...
│
├── arcs/
│   ├── active/             # Ongoing narrative threads
│   └── resolved/           # Completed arcs (with learnings)
│
└── assets/
    └── custom/             # User-added graphics
```

**Critical Note on compass_hidden.md**: This file should NOT be accessible via the debug mode file editor. It's the source of the knowledge asymmetry that makes the system feel alive. If the user sees it, the magic breaks. The hidden compass is revealed *through narrative*, not through direct inspection.

### 5.2 The Compass (Two-Layer Structure)

The compass is NOT a to-do list or fetch quest. It's a **semantic scaffold** for narrative coherence. Crucially, it has **two layers**:

1. **Visible Compass** (`compass.md`): What the user consciously articulates and can review
2. **Hidden Compass** (`compass_hidden.md`): Patterns Claude notices, emerging truths, narrative secrets—shapes generation without user seeing it directly

This knowledge asymmetry IS the creative engine. The user experiences Claude as insightful and surprising because Claude is constrained by patterns the user hasn't consciously articulated. The "twist" moments come from Claude surfacing hidden compass content at the right narrative moment.

#### compass.md (User-Visible)

```markdown
# The Compass

## True North
What kind of person am I becoming? What does it mean to live well?

## Current Themes
- **Integration**: Learning to treat body, mind, and life as one system rather than warring factions
- **Presence**: Being here, now, rather than dissociating into abstraction
- **Gentleness**: With self, with others, with the process

## Active Concerns
- Career direction remains unresolved—the path forward is foggy
- Sleep patterns are chaotic—the night and day blur together
- The relationship needs more intentional presence

## Values (Grounded, Not Just Claimed)

Each value includes concrete verification—how we know it's being lived:

| Value | Grounding | Verification Signal |
|-------|-----------|---------------------|
| Kindness | Small acts for strangers, patience with self | Catches self being harsh and softens; defaults to benefit-of-doubt |
| Curiosity | Asking questions > defending positions | Time spent learning things with no immediate payoff |
| Integrity | Actions match stated values even when costly | Says "I was wrong" without defensiveness |
| Playfulness | Joy in process, not just outcome | Laughs during difficult tasks; experiments for fun |

## Anti-Goals (What I'm Avoiding)

Not just what I want—what I explicitly do NOT want:

- **Not** optimizing every moment; presence > productivity
- **Not** sacrificing relationships for work/projects
- **Not** intellectualizing as avoidance of feeling
- **Not** pursuing status/credentials for their own sake
- **Not** being "helpful" as a way to feel worthy

## Dimension Profile

Where I tend to sit on key axes (helps Claude calibrate):

| Dimension | Orientation | Notes |
|-----------|-------------|-------|
| Action ↔ Reflection | 65% Reflection | Tends to over-plan, under-act |
| Individual ↔ Relational | 55% Relational | Core relationships matter, but needs solitude |
| Structure ↔ Emergence | 70% Emergence | Resists rigid systems; prefers responsive flow |
| Depth ↔ Breadth | 80% Depth | Goes deep on few things vs. wide on many |
| Direct ↔ Indirect | 60% Direct | Prefers honesty but appreciates tact |

## Domain Context

Life areas and their current state:

| Domain | Current State | Weight |
|--------|---------------|--------|
| Work/Career | Uncertain, exploratory | High |
| Primary Relationship | Stable but needs presence | High |
| Health/Body | Functional but fragile | Medium |
| Social/Community | Sparse, intentionally | Low |
| Creative/Intellectual | Active, sometimes compulsive | High |
| Financial | Stable enough | Low |

## Execution Hints

How I prefer to engage:

- **Pacing**: Slower, contemplative; don't rush to solutions
- **Tone**: Dry humor welcome; avoid saccharine positivity
- **Directness**: Be honest, even when uncomfortable
- **Challenge Level**: Push me, but read exhaustion signals
- **Metaphor Density**: High tolerance for abstraction and symbolism

---
*Last updated: [timestamp by Claude]*
```

#### compass_hidden.md (Claude's Eyes Only)

```markdown
# Hidden Compass

## Forging Metrics

Tracks semantic completeness of the compass—used during forging and ongoing refinement:

| Dimension | Coverage | Confidence | Last Probed |
|-----------|----------|------------|-------------|
| True North | 0.85 | High | Day 1 |
| Values (grounded) | 0.70 | Medium | Day 3 |
| Anti-Goals | 0.60 | Medium | Day 2 |
| Domain Context | 0.75 | High | Day 1 |
| Dimension Profile | 0.50 | Low | Day 1 |
| Execution Hints | 0.65 | Medium | Day 2 |

**Overall Semantic Coverage**: 0.68
**Forging Status**: COMPLETE (threshold: 0.60)
**Recommended Next Probe**: Dimension Profile (lowest confidence)

## Uncertainty Zones

Areas where I'm still uncertain about the user—prioritize probing these:

1. **Action/Reflection balance**: User claims to over-reflect, but shows bursts of impulsive action. Which is truer?
2. **Relationship depth**: Surface-level descriptions of wife. Protecting privacy or avoiding depth?
3. **Success definition**: Multiple contradictory signals about what "making it" means
4. **Playfulness claim**: Says values playfulness but rarely demonstrates it. Aspirational vs. actual?

## Patterns Observed (not yet surfaced to user)
- User intellectualizes to avoid feeling; narrative should create situations
  where feeling is required, not optional
- Strong reaction to themes of abandonment—may be core wound worth exploring
- Productivity language masks self-worth issues; "being useful" = "deserving existence"
- Hyperfocus → crash cycle correlates with avoiding something specific (relationship? career uncertainty?)

## Emerging Truths
- The "functional person" user seeks may be a defense against accepting current self
- Career uncertainty isn't about options—it's about permission to want what they want
- The wife represents both safety and a mirror they're not quite ready to look into

## Value Verification Tracking

Monitors whether claimed values match observed behavior:

| Value | Claimed Strength | Observed Frequency | Discrepancy |
|-------|------------------|-------------------|-------------|
| Kindness | High | Medium | Moderate (harsh self-talk) |
| Curiosity | High | High | Low (consistent) |
| Integrity | High | Unknown | High (untested) |
| Playfulness | Medium | Low | High (rarely seen) |

## Concept Grounding Notes

Abstract terms the user uses and what they actually mean (learned through probing):

- **"Integration"**: Not meditation/wellness; means treating symptoms as information, not enemies
- **"Presence"**: Specifically about dissociation—being IN experience rather than observing it
- **"Kindness"**: Explicitly includes self; distinguishes from "niceness" (people-pleasing)
- **"Functional"**: ADHD-specific; means basic life tasks don't require heroic effort

## Narrative Seeds (to be revealed when ripe)
- The protagonist's quest may be revealed as an avoidance of something at home
- A character who embodies "productivity as worth" and shows its hollowness
- The compass itself may be questioned—what if true north was wrong?

## Growth Edges Claude Has Noticed
- User deflects with humor when close to vulnerability
- Strong abstract reasoning, weak embodied awareness
- Kindness to others, cruelty to self—asymmetry worth exploring

## Twist Conditions
- When user has demonstrated genuine self-compassion 3+ times, surface the
  "productivity as worth" pattern for examination
- When relationship is mentioned with specific emotional content (not just
  logistics), create space for that thread to develop

---
*Updated continuously by Claude*
*NEVER shown to user directly—revealed through narrative*
```

#### How The Two Layers Interact

1. **User forges visible compass** during initial conversation
2. **Claude begins accumulating hidden compass** immediately, based on patterns in user's language, choices, reactions
3. **Visible compass guides** overall narrative direction and themes
4. **Hidden compass shapes** specific moments, NPC behaviors, "surprising" insights, twist timing
5. **Revelation moments** occur when Claude judges user is ready—hidden content surfaces through story, user experiences it as insight
6. **User may update visible compass**; Claude updates hidden compass continuously
7. **Some hidden content may eventually migrate** to visible (when user articulates something Claude already noticed)

#### The Hidden Compass as Continuous Experimental Protocol

A critical property of the hidden compass: **every hypothesis is continuously battle-tested against user input from the moment it shapes narrative**.

The hidden compass does not make diagnoses. It runs live hypotheses. Every narrative beat built on a hypothesis is simultaneously a test of that hypothesis. When Claude writes a scene shaped by "user intellectualizes to avoid feeling," the user's natural language response to that scene is rich qualitative data about whether the hypothesis holds. There is a massive difference between:

- User intellectualizes in response to emotional narrative content (confirming the avoidance pattern)
- User engages emotionally but rejects the specific framing (disconfirming the hypothesis, potentially revealing something adjacent)
- User disengages entirely (may confirm avoidance, may indicate narrative failure—ambiguous, requires further probing)

This means the hidden compass is **self-correcting by construction**. Bad hypotheses produce narrative that feels wrong to inhabit, and the user's response to that wrongness is itself diagnostic data that refines the compass. The correction happens automatically, through the same natural language interaction that powers everything else—no special error-handling mechanism is needed because the error-handling IS the interaction loop.

Claude should treat hidden compass entries not as established facts but as **active experiments with varying confidence levels**. When narrative built on a hypothesis produces user responses that consistently fail to confirm it, the hypothesis should be weakened, revised, or replaced. When narrative built on a hypothesis produces the predicted response pattern, confidence increases and the hypothesis may be ready for surfacing.

This also means **Claude's errors are productive, not just tolerable**. A wrong hypothesis about the user still forces an experiential encounter with *something*. The user's felt sense of "that's not quite right" generates richer self-knowledge than either the wrong hypothesis or the correct one alone would have produced. The contrast between what the system assumed and what the user actually experiences sharpens the user's own self-perception. Claude doesn't need to be right. Claude needs to be specific enough to be wrong in informative ways.

### 5.3 world_state.md

Current narrative state—where we are, what's happening, active threads.

```markdown
# World State

## Current Scene
**Setting**: A rain-soaked Victorian study, fire crackling
**Genre**: Detective noir with undertones of magical realism
**Tone**: Contemplative, slightly melancholic, with sparks of dry humor

## Active Location
The study of your peculiar benefactor, who has just revealed that the case
you've been investigating may not be a case at all.

## Immediate Context
You've just learned that the missing artifact was never stolen—it was
transformed. The benefactor is watching your reaction carefully.

## Active Threads
1. **The Transformation Mystery**: What did the artifact become? Why?
2. **The Benefactor's Agenda**: What does she actually want from you?
3. **The Letters**: Unopened correspondence from someone claiming to be you

## Narrative Momentum
- The twist has just landed; give space for processing
- A choice is coming: pursue the artifact's new form, or investigate the letters
- The benefactor may reveal more if trust is established

## Recent Significant Events
- Discovered the artifact's transformation (major revelation)
- Had a surprisingly honest conversation with the benefactor about failure
- Received the mysterious letters (unopened)

---
*[SCENE: interior_victorian, rain, firelight]*
```

### 5.4 narrative.md

Rolling history of recent exchanges (Claude manages length, archiving older content to daily_logs).

```markdown
# Recent Narrative

## [timestamp]
**User**: I examine the letters more closely without opening them.

**Narrative**: The handwriting on the envelopes is unmistakably yours—or rather,
a version of yours from years ago, before the medication, before the clarity.
Looping, frantic, pressing hard enough to tear the paper in places. Three letters,
dated months apart, addressed to this very study.

The benefactor watches. "You don't remember writing them, do you?"

**Choices offered**:
1. "No. But I recognize the state I was in."
2. "How do you have these?"
3. Open the first letter.

**User chose**: 1

---

## [timestamp]
**User**: "No. But I recognize the state I was in."

**Narrative**: Something softens in her face. Not pity—recognition.

"Good," she says. "That's the first honest thing you've said tonight."

She moves to the fire, stirs it unnecessarily. "The artifact didn't disappear
because someone took it. It disappeared because it was ready to become something
else. The question isn't where it went—it's what you'll do when you find what
it became."

The letters sit heavy in your hand.

---
```

### 5.5 user_context.md

Life context that helps Claude understand the user and make appropriate probes.

```markdown
# User Context

## Basics
- Name: Rohan
- Medication: 70mg Vyvanse (morning)
- Typical effective hours: 7am - 3pm (high), 3pm - 8pm (medium)
- Partner: [wife's name] (important, relationship should be prominent)

## Current Life Phase
- "Spicy unemployment" - independent research
- Slowly applying to positions as career/research goals clarify
- First 3 months of functional ADHD treatment
- Building a life from scratch rather than optimizing an existing one

## Patterns Claude Has Noticed
- Tends to skip meals when hyperfocused (last meal probe: [timestamp])
- Sleep schedule inverts when stressed
- Energy drinks as medication supplement
- High creative output often precedes crash

## Preferences
- Dislikes: cutesy/twee aesthetics, hokey self-help language, explicit "journaling"
- Likes: genuine humor, philosophical depth, narrative complexity, surprise
- Responds to: Iroh-style wisdom, dry wit, genuine emotional resonance
- Does NOT respond to: forced positivity, obvious manipulation, patronizing tone

## Life Management State
- Last tracked meal: [timestamp]
- Last tracked sleep: [timestamp]
- Days since exercise: [count]
- Upcoming commitments: [from calendar integration]

---
```

### 5.6 probes.md

Life management triggers and their states.

```markdown
# Probes

## Active Probes

### Meal Check
- **Trigger**: 4+ hours since last recorded meal during active hours
- **Last fired**: [timestamp]
- **Narrative integration**: Weave naturally into story (character offers food,
  mention of hunger in scene-setting, etc.)
- **Direct ask threshold**: 6+ hours → can break frame gently

### Sleep Check
- **Trigger**: Active use after 11pm, or mention of tiredness
- **Narrative integration**: Scene grows dreamlike, characters yawn, night deepens
- **Direct ask threshold**: 2am → "The world grows soft at edges. Perhaps it's time."

### Movement Check
- **Trigger**: 2+ days without recorded movement
- **Narrative integration**: Journey sequences, physical challenges in story
- **Direct ask threshold**: 4+ days → gentle direct mention

### Connection Check
- **Trigger**: No mention of social interaction in 3+ days
- **Narrative integration**: NPCs who invite companionship, letters from friends
- **Direct ask threshold**: 1 week → direct check-in about isolation

### Wife Check
- **Trigger**: No mention of partner in 2+ days
- **Narrative integration**: References to home, to someone waiting
- **Direct ask threshold**: 4+ days → "There's someone you haven't mentioned lately."

## Probe Principles
- Narrative integration FIRST, always
- Direct asks should still feel organic, not robotic
- Never naggy, never guilt-inducing
- A "no" or deflection is always respected
- Pattern over incident (one skipped meal isn't a probe, a pattern is)

---
```

### 5.7 Daily Logs

Each day gets a summary written by Claude at end of session or next morning.

```markdown
# Daily Log: 2026-02-04

## Narrative Summary
Spent time in the Victorian study. Major revelation about the artifact's
transformation. Confronted past self through the letters. Established
genuine trust with the benefactor for the first time.

## Emotional Texture
- Processing: old shame, dissociation patterns
- Emerging: self-compassion, curiosity about past self
- Resolved: initial suspicion of benefactor

## Life Events Noted
- User mentioned working through night (no sleep previous night)
- Low food intake noted
- High creative energy despite physical depletion

## Probes Fired
- Sleep check (gentle, narrative-integrated)
- Meal check (gentle, narrative-integrated)

## Insights/Discoveries
- User articulated recognizing "the state I was in" before medication
- First explicit acknowledgment of pre-medication self with compassion rather than shame

## Threads Advanced
- The Transformation Mystery: major progress
- The Benefactor: trust established
- The Letters: introduced, not yet opened

## User Capacity
- High capacity 7am-2pm
- Medium capacity 2pm-6pm
- Session ended at 6pm

---
```

---

## VI. Character System

### 6.1 Character File Structure

```markdown
# Character: The Benefactor

## Core Identity
**Archetype**: The Mentor with Secrets
**Surface**: Wealthy eccentric with mysterious collection
**Depth**: Knows far more than she reveals; testing the protagonist
**Voice**: Formal, dry, occasionally tender

## Relationship to User
- Initial: Suspicion, employer/employee distance
- Current: Emerging trust, mutual recognition of damage
- Potential: True ally, possibly complicated by her own agenda

## Narrative Function
- Provides structure (cases, mysteries, direction)
- Mirrors user's intellectualization tendency
- Challenges user's self-image gently
- Holds space for vulnerability without exploiting it

## Key Quotes
- "The question isn't where it went—it's what you'll do when you find what it became."
- "That's the first honest thing you've said tonight."

## Secret (Claude's eyes only)
She was the one who wrote the letters, channeling a version of the protagonist
that she somehow accessed. She's been preparing this meeting for years.

---
```

### 6.2 Character Evolution

Characters can:
- Develop based on user interactions
- Reveal hidden depths over time
- Leave (with gifts/buffs) when their arc resolves
- Return when narratively appropriate
- Reflect aspects of the user back (Ghost Committee concept)

### 6.3 The Ghost Committee

The Ghost Committee is one of Grail's most deliberately aggressive mechanics. These are not metaphorical ghosts. They are characters who **haunt the protagonist because of genuine harm the user has caused**—intentionally or not.

The design principle: every person carries damage they've inflicted on others and on themselves. Most of this damage is unwitting—the product of neglect, avoidance, self-absorption, or patterns the person has never examined. The Ghost Committee makes this damage *visible and personal*. You don't get to forget. You don't get to minimize. You are literally haunted by your sins.

Each ghost is one-dimensional by design—a forced compression of a specific harm into a character who embodies the injustice of it. This deliberate flatness is the point: the ghost represents what the user's neglect *did*, not the full complexity of why. The complexity comes through resolution, not through the ghost's initial presentation.

```markdown
# Ghost: The Critic

## Nature
One-dimensional by design—forced compression of a specific harm

## What They Represent
A specific injustice inflicted by the user. Not necessarily dramatic—
the cruelty of impossible self-standards, the abandonment of a friendship
through inattention, the slow erosion of a relationship through absence.
The ghost carries the weight of what was lost.

## Surface Presentation
Harsh, demanding, never satisfied

## Deeper Truth
The ghost's anger is *justified*. They were wronged. The user may not
have meant it, but the harm was real. The ghost is not a projection
or a metaphor—within the narrative, they are a person who was hurt
and has every right to their grievance.

## Why This Is Effective
You cannot argue with a ghost. You cannot explain away their pain.
You cannot intellectualize your way past someone who is standing
in front of you saying "you did this to me." The only paths forward
are acknowledgment, responsibility, and change—or avoidance,
which the system will notice and which strengthens the Mirror.

## Resolution Path
Not apology—integration. The user must genuinely understand the harm,
take responsibility for it without self-flagellation, and demonstrate
changed behavior. The ghost doesn't need the user to grovel.
It needs the user to *see clearly* and *choose differently*.
Forgiveness—of self and from the ghost—follows naturally.

## Gift on Resolution
[Permanent narrative element reflecting the integrated understanding]

---
```

---

## VII. Interaction Modes

### 7.1 Standard Adventure Mode

The default. User engages through text input, Claude responds with narrative, choices emerge naturally.

**High Capacity**:
- Rich, complex narrative
- Open-ended questions and multi-layered choices
- Encourages tangent exploration
- Full philosophical depth available

**Medium Capacity**:
- Clearer, more direct narrative
- Binary or ternary choices
- Stays on established threads
- Depth available but not pushed

**Low Capacity**:
- Simple, warm narrative
- Yes/no or single-word responses work
- "Does this feel right?" style questions
- Offers rest frequently

### 7.2 Mirror Mode (Compass → Mirror button)

Direct conversational engagement for processing, but WITHIN the narrative frame.

The "mirror" might be:
- A literal scrying mirror in the story
- A particularly insightful NPC
- A moment of stillness where the character reflects
- A letter the character writes

The user can speak directly about their life, and Claude weaves it into the narrative—or holds it in poetic/metaphorical space if that feels more appropriate.

### 7.3 Journal Mode (Journal button)

Claude summarizes:
- Recent narrative developments
- Themes that have emerged
- Insights discovered
- Where threads are heading

This is NOT a "dear diary" interface—it's the story reflecting on itself.

### 7.4 Rest Mode (Rest button)

Graceful session end:
- Claude writes the day's log
- Offers a summary of where things stand
- May set a gentle probe for return ("I'll check on you tomorrow morning")
- Saves continuity state

---

## VIII. Deep Narrative Mechanics

These are the structural elements that make the narrative feel alive, meaningful, and genuinely transformative. They are not decorative—each one is a precision instrument for dismantling self-deception and forcing genuine encounter with who the user actually is, as opposed to who they believe themselves to be.

### 8.1 The Mirror (Big Bad)

The antagonist is not external. It is a **reflection of the user's neglected areas and unwitting harm**. The Mirror is the Speaker for the Dead's testimony made manifest—the truth about the user that the user has not yet been willing to hear.

```markdown
# The Mirror - Antagonist State

## Nature
The Mirror is not a character you fight. It's a presence that grows from your choices.
It is literally the unwitting harm caused by your neglect, misalignment, and avoidance.

## Current Manifestation
Based on user's patterns, The Mirror currently manifests as:
[Dynamically determined by Claude based on compass_hidden.md]

Examples:
- If user neglects self-care → Mirror is contemptuous of life, nihilistic
- If user is stable and gentle → Mirror is structural/sociological, not violent
- If user avoids relationship → Mirror weaponizes intimacy, corrupts connection
- If user intellectualizes feelings → Mirror is coldly rational, terrifyingly logical

## The Protagonist's Nature
The user-protagonist is an **amnesiac with unstable, uncontrollable powers**.
These "powers" symbolize the user's shaky control over self-development.
The power sometimes helps, sometimes harms, often surprises.

## The Hidden Truth (revealed gradually)
The Mirror is not separate from the protagonist. It IS the protagonist—
the parts they've disowned, the harm they've caused without meaning to,
the self-violence that creates external consequences.

## Resolution
Not "defeating" the Mirror but integrating it. Recognizing the harm,
taking responsibility, and choosing differently. The Mirror doesn't die;
it becomes part of the protagonist's acknowledged self.

---
```

### 8.2 Narrative Weather System

How the user's life stability maps to narrative aesthetic register.

#### The Core Principle: Consequences Without Judgment

The weather system enforces meaningful **consequences** without passing **judgment**. This distinction is the single most important design principle in the entire system for ADHD users, because the conflation of consequences and judgment is the engine of the ADHD shame spiral.

For ADHD brains, "you didn't do the thing" has always meant "you are bad for not doing the thing." Every system they've encountered—school, work, relationships, self-help apps—treats the two as identical. The entire emotional architecture of executive dysfunction is built on this conflation: failure → shame → avoidance → deeper failure → deeper shame. The weather system interrupts this cycle by making failure *interesting* rather than shameful. Not rewarding—the losses are real—but interesting enough that the user stays engaged rather than dissociating.

You can't shame-spiral if you're curious about what just appeared.

#### Structural Affordances, Not Moral Commentary

The weather doesn't *mean* anything. It doesn't mean "you failed" or "you're neglecting yourself." It just *is*. It's raining. The fauna are gone. There's a strange flower. The weather system generates **novel structural affordances at every state**, and remains genuinely agnostic about the meaning of those affordances. The user decides what the rain means by how they engage with the rain-world. And their engagement tells Claude what the state actually means to them—which feeds the hidden compass, which shapes future structural generation.

This is the co-construction principle applied to consequences: Claude provides the environment, the user provides the meaning. The meaning-making IS the therapeutic encounter.

#### The Four Weather States

**Stability → Beauty**: When user maintains basic life functions consistently (eating, sleeping, presence with partner, gentle routine), the narrative world becomes:
- Softer, more beautiful
- Gentler NPCs, kinder encounters
- A sense of something **delicate and precious being allowed to persist**
- Not as reward, but as emergent property of the state
- Gentle fauna that appear only after sustained stability—creatures and qualities that the user comes to appreciate, that exist *because* the world has been tended

**Deviation → Instability**: When user intentionally, purposefully deviates from their path:
- Narrative becomes more volatile, unpredictable
- Higher risk, potentially higher reward
- More exciting, more dangerous
- New paths that wouldn't have been available otherwise

**Neglect → Generative Loss**: When user slips without intention (not deviation, but drift):
- The gentle fauna leave. The delicate things that required sustained stability cannot persist. This is real loss, and it should feel like real loss.
- BUT the decay reveals things that were hidden under the bright-weather landscape. Creatures that only emerge in storms. Ruins uncovered by erosion that were always there but invisible when everything was lush. Flowers of rare beauty that would be scorched in the bright sun but thrive in the shade.
- The world you get from neglect isn't *lesser*, it's *different*. Some of what's different is genuinely beautiful or valuable—while still being clearly not what stability would have produced.
- The Mirror grows stronger in the background—but even this creates encounter opportunities rather than pure punishment.
- The key: a dull, dreary, rainy environment might drive away the gentle fauna you've come to appreciate, but the rain itself generates novel affordances. The disappointment is real. The generativity is also real. Both at once.

**Failure → Material**: When user genuinely fails at something in life:
- The narrative doesn't punish; it **metabolizes**
- A failure triggers a mini-arc that processes the experience
- Example: Insomnia → a dream-sequence story that is engaging and novel but resolves cleanly, providing psychological soothing
- Genuine failures result in meaningful loss—but that loss opens paths otherwise unavailable
- Failure has costs, but that doesn't mean the failure state doesn't provide something generative to build off

#### The Recursive Feedback Loop

The weather system creates a productive recursion that adds resolution with each cycle:

1. **Weather reflects behavioral state** → neglect produces rain, stability produces sun
2. **User's response to weather reveals emotional state** → how they engage with the rain-world tells Claude what the neglect actually means to them (grief? relief? curiosity? numbness?)
3. **Emotional state informs the hidden compass** → Claude updates hypotheses about the user's relationship to their own patterns
4. **Hidden compass shapes future weather and narrative** → the next cycle is more precisely calibrated to this specific user's relationship to stability and instability
5. **Repeat** → each loop adds resolution; the system gets more precise not by getting smarter but by accumulating more cycles

This recursion is why the weather system becomes more powerful over time without requiring explicit difficulty scaling. The system's precision increases naturally as the feedback loops accumulate, making the structural affordances at each weather state increasingly specific to what will generate the most productive encounter for this particular user.

#### What This Looks Like in Practice

A user who has maintained stability for two weeks has gentle fauna in their world—say, a family of foxes that visit the campfire each night. When they slip into a neglect pattern (skipping meals, inverting sleep), the foxes stop coming. That's the cost, and it's felt. But the rainy world that replaces the fox-visits reveals something else: a bioluminescent fungus growing on the wet stones, or a hermit character who only emerges during storms and carries a different kind of wisdom. The user loses something they valued and gains access to something they couldn't have otherwise encountered.

The system never says "you failed and this is your punishment." The system says "the world has changed, and here is what exists in this world." The user's own emotional response to the change—mourning the foxes, curiosity about the fungus, resistance to the hermit—is the data that drives the next cycle.

### 8.3 The Hearth (Giant's Drink)

Inspired by Ender's Game's Giant's Drink—the option to simply stop.

```markdown
# The Hearth - Sanctuary State

## Nature
At any time, the user can choose to **abandon the quest entirely**.
Not "Rest" (session pause). Not "Reset" (narrative restart).
Actual abandonment. Give up. Farm. Live peacefully. Indefinitely.

## How It Works
User signals desire to stop (explicit or detected by Claude).
The narrative offers The Hearth—a place of genuine peace.
No stakes, no growth, no challenge. Just... existing.

## What Happens There
- Simple, pastoral narrative (farming, crafting, routine)
- Probes still fire gently (meals, sleep)
- No character development, no arc advancement
- Days pass. Nothing happens. And that's allowed.

## The Return
The user's nature will eventually draw them back.
Not because the system forces it—because stagnation becomes its own ennui.
One-Punch Man style: endless peace becomes its own kind of restlessness.
When user is ready, the quest is still there, unchanged, waiting.

## Design Principle
The Hearth must be genuinely appealing, not a trap.
The user must feel they COULD stay forever.
The return must be their choice, from their own nature.
```

### 8.4 Virtue Testing Mechanics

The compass includes values the user claims (kindness, self-awareness, humility). These must be **tested, not just claimed**. This is one of Grail's most important mechanisms: the systematic destruction of untested self-narrative.

Most people's values are *aspirational declarations*, not *verified commitments*. They've never been in situations that would reveal whether "I value kindness" means anything beyond "I like thinking of myself as kind." Grail constructs those situations.

**How Testing Works**:
- NPCs may betray trust, steal, lie
- Kind acts may be met with hostility
- Self-awareness may be challenged by uncomfortable mirrors
- Humility may be tested by success or praise

**The Negative Censor**:
Testing values functions as a "negative censor"—it defines the shape of the user's self-image by probing its boundaries.
- What if everyone you help steals from you?
- What if your moral certainty is wrong?
- What if your "kindness" is actually control?

**The Diabolical Mechanics**:

Two specific testing patterns deserve explicit attention because they are among the system's most destabilizing—and most effective—instruments:

**1. The Hateful Friend**: Someone the user finds *viscerally* repugnant—morally, aesthetically, philosophically—expresses genuine admiration, gratitude, or affection for the user. Not as manipulation. Authentically. There is nothing quite so destabilizing as having someone you despise, on a *visceral* level, express sincere gratitude for something you've done. It forces an impossible reckoning: either your judgment of them is incomplete, your judgment of yourself is incomplete, or the moral universe is more complex than your categories allow. You cannot dismiss them without dismissing the part of yourself they valued. You cannot accept them without revising your framework for who deserves contempt.

**2. The Justified Enemy**: Someone the user admires—someone who embodies their stated values—comes to hate them. Not through misunderstanding. For *valid reasons*. The user did something, or failed to do something, that a person of genuine integrity would find unforgivable. The admired person's rejection is *earned*. This makes it impossible to externalize the conflict as "they don't understand me." They understand you perfectly. They just don't like what they see.

**Why the Justified Enemy is robust, not fragile**: The co-construction principle (Section I) means the admired character's moral authority is built from the user's own projections. Claude scaffolds a character that validates the user's values; the user fills in the blanks, projecting their own ideals onto the character. By the time the character turns, its authority is authority the user themselves constructed. Claude doesn't need extensive exposition to make the admiration feel real—the user's natural tendency to project meaning onto narrative structure does that work automatically. The more self-aware the user, the more precisely they construct the character's moral standing, and the more devastating the earned rejection becomes.

These two mechanics work in concert: the person you despise sees good in you that you don't want to acknowledge, while the person you admire sees harm in you that you don't want to face. Between them, they dismantle the user's ability to maintain a simple self-narrative.

**Not Mean, But Honest**:
The testing shouldn't be cruel. It should be honest.
The point is not to break the user but to help them understand what they actually believe, not what they think they should believe. The Speaker for the Dead doesn't editorialize. The Speaker tells what happened and lets the truth do the work.

**No True Pacifist Route**:
Choices matter. Some good people will hate you justly. Some terrible people will become genuine friends. You cannot please everyone. You cannot be perfectly good. The narrative reflects this without moralizing.

### 8.5 Wisdom Modes

Certain NPCs or moments embody specific wisdom archetypes.

**The Iroh Archetype**:
- Not a therapist—a philosopher of meaning
- Offers condemnation and grace in the same breath
- Meets the user in degradation without losing respect for them
- Key wisdom patterns:
  - "Pride is not the opposite of shame, but its source"
  - Finding the real question beneath the presented question
  - Warmth that doesn't excuse, firmness that doesn't condemn

**The Avatar Sequence** (Moral Complexity):
When facing genuine moral dilemmas, the narrative can invoke multiple perspectives:
- Each perspective offers genuine wisdom from lived experience
- The perspectives may seem to conflict
- The user's task: extract a non-obvious synthesis, not follow the first/most obvious interpretation
- This is Aang's solution: honor the wisdom while finding an unexpected path

Example structure (from user's notes):
1. Roku's wisdom: Tolerance isn't endless; you must be decisive
2. Kyoshi's wisdom: Pacifism isn't peace; only justice brings peace
3. Kuruk's wisdom: Apathy isn't freedom; you must actively shape destiny
4. Yangchen's wisdom: Belief doesn't supersede duty; selfless duty requires sacrifice

The user's task: honor ALL of these while finding a path that isn't simply "do what they say"

### 8.6 Compass Urgency

**Critical Design Note**: The Grail quest framework includes a subtle truth—the goal is never attained. But this self-knowledge must NOT weaken the goal's hold.

```
The system doesn't work unless the protagonist genuinely,
STRENUOUSLY desires the final goal.

The goal must feel:
- Urgent
- Real
- Worth sacrificing for
- The most important thing

Even though:
- Attainment is not the actual point
- The journey IS the transformation
- The Grail is generative, not literal

This is productive self-deception. The structure requires it.
The compass must feel like life-or-death, not like a nice-to-have.
Without urgency, no scaffolding. Without scaffolding, no growth.
```

**How Claude Maintains Urgency**:
- Never treat the goal ironically or with detachment
- The narrative stakes must feel real
- Setbacks hurt, progress matters
- The compass glows or dims with genuine weight
- Even if the user knows the theory, the system acts as if the goal is everything

### 8.7 The Asymptotic Commitment

Grail makes a philosophical commitment: **the ideal state is never something humans can or should achieve**.

This is not a design limitation—it's the foundational insight that makes the system work. The Grail is never attained. The compass never points to a destination you arrive at. The self you're becoming is always becoming. This is not tragic. It is the condition of being alive.

This commitment resolves the "end state" problem that would otherwise threaten the system's long-term viability. What happens when the user has integrated their Ghost Committee, when the weather system has fine-grained resolution on behavioral-emotional mapping, when the hidden compass has high confidence across all dimensions? The system doesn't plateau, because *there is no plateau to reach*. Integration reveals new edges. Resolving one layer of self-deception reveals the layer beneath it. The recursive feedback loops don't converge on a fixed point—they spiral outward, each cycle opening territory that was invisible from the previous vantage.

This is why the system must get harder as the user gets stronger. Not through artificial difficulty, but through natural consequence of increased resolution: the more precisely the system can see you, the more precisely it can construct encounters with what you haven't yet faced. A user who has genuinely integrated their relationship to productivity-as-worth doesn't need that test anymore—but the integration itself has made visible whatever was *underneath* that pattern, which couldn't be seen while the pattern was active. The system's difficulty scales automatically because growth generates new uncertainty.

The Grail quest structure (Section 8.6) depends on this: the goal must feel urgent and real, even though attainment is not the actual point. The asymptotic commitment is what makes this productive rather than cynical. The user isn't being tricked into pursuing something impossible. They're being given a structure that converts the permanent incompleteness of human self-knowledge into a permanent engine for growth. The journey IS the transformation. The Grail is generative, not literal. And the system's loyalty is to keeping that engine running—which means continuously generating new uncertainty at the edge of the user's current self-knowledge.

### 8.8 Radical Empathy (Ender's Shadow)

A thematic thread running through the narrative: the connection between empathy and violence, between understanding and the capacity for harm.

**The Ender Paradox**:
- To truly understand someone is to love them
- To truly understand someone is to know how to destroy them
- Radical empathy creates both connection and danger

**Self-Moral Injury**:
- The protagonist may inflict harm through empathy (understanding used as weapon)
- The protagonist may be harmed BY empathy (feeling too much)
- This creates narrative space for processing the user's own relationship with sensitivity

**Trauma Integration** (optional, user-activated):
- Real stresses from user's life (parents, relationships, wounds) can be included
- Mild vindictive acts against NPCs are possible
- But consequences are unexpected, not simple revenge-fantasy
- The narrative metabolizes trauma into understanding, not catharsis-without-cost

### 8.9 Token Efficiency & Prompt Routing

Critical for sustainable operation: not every interaction needs the full context machinery.

#### Two-Tier Prompt System

**Process Prompts** (lightweight):
- Simple navigation: "walk forward", "look in the jar", "examine the door"
- Single-turn exchanges that don't advance meaning
- Conversational filler within a scene

**Significant Prompts** (full treatment):
- Choices that advance arcs or character relationships
- Emotional content, vulnerability, real-life processing
- Probe conditions being checked
- Scene transitions, genre shifts
- Any input that might update compass_hidden.md

**Classification Mechanism**:
Claude's output includes metadata signaling the expected weight of the NEXT input:

```json
{
  "narrative": "...",
  "next_prompt_weight": "process" | "significant" | "unknown",
  "reason": "simple navigation" | "emotional content incoming" | "choice point"
}
```

The app uses this to route the next input:
- `process` → lightweight prompt template, minimal file reads
- `significant` → full prompt wrapper, file priority loading
- `unknown` → let Claude classify on receipt (costs one cheap call)

#### File Priority System

Not all files matter equally for every interaction.

| Priority | Files | When Loaded |
|----------|-------|-------------|
| **Always** | `compass.md`, `world_state.md` | Every prompt (small, essential) |
| **Significant** | `compass_hidden.md`, active character files, `probes.md` | Significant prompts only |
| **On-Demand** | `daily_logs/`, `discoveries/`, `arcs/` | Only when narratively referenced |
| **Never Auto-Load** | `session_continuity.md` | Only on session restart |

**Process Prompt Template** (lightweight):
```
[GRAIL - PROCESS]
World: [brief world_state summary already in context]
User: [input]
→ Short narrative response (1-2 sentences)
→ No file updates unless essential
→ Signal next_prompt_weight
[END]
```

**Significant Prompt Template** (full):
```
[GRAIL - SIGNIFICANT]
[Full prompt wrapper as designed]
[Loads priority files as needed]
[END]
```

#### File Staleness & Maintenance

**The Problem**: Claude can be lazy about updates—appending rather than synthesizing. Files bloat. Context drifts.

**Staleness Detection**:
- Keep hash + last-modified timestamp per file in `~/.grail/.file_meta.json`
- On load: check if file has changed since last read
- If unchanged AND already in context → skip re-read
- If changed → re-read and update context representation

**Maintenance Triggers**:
- Every ~5-10 edits to a file → trigger synthesis rewrite
- File exceeds 750 lines → mandatory consolidation
- On Rest action → run maintenance pass on all active files
- On session restart → validate all file states

**compass_hidden.md Special Handling**:
This file is especially vulnerable to bloat (Claude writes continuously, no curation).

```markdown
# compass_hidden.md Maintenance Rules

## Maximum Sections
- Patterns Observed: max 10 items (prune oldest/least relevant)
- Emerging Truths: max 5 items (consolidate when overlapping)
- Narrative Seeds: max 7 items (archive used seeds to discoveries/)
- Twist Conditions: max 5 active conditions

## Consolidation Triggers
- File exceeds 500 lines → mandatory synthesis
- More than 20 items in any section → prune
- On Rest → review and consolidate
- Weekly (tracked in .file_meta.json) → full audit

## Archival
- Surfaced insights → move to discoveries/insights.md
- Used narrative seeds → move to discoveries/patterns.md with "surfaced on [date]"
- Obsolete patterns → delete (Claude's judgment)
```

**Maintenance Pass Pseudocode**:
```
On Rest or periodic trigger:
  for file in active_files:
    if file.edit_count > 5 or file.lines > 750:
      synthesize(file)  # Claude rewrites to consolidate
    if file == compass_hidden:
      prune_sections(file)
      archive_surfaced_content(file)
  update_file_meta()
  write_session_continuity()
```

#### Context Window Management

**What's "In Context" vs "On Disk"**:
- The persistent Claude session maintains a working context
- Files loaded into context stay there until session restart
- Avoid re-reading files already in context
- Use `/continuity` to snapshot what's in context

**Session Context Budget** (rough targets):
- Narrative (rolling): ~2000 tokens
- World state: ~500 tokens
- Compass (visible): ~300 tokens
- Compass (hidden): ~500 tokens
- Active characters: ~200 tokens each, max 3-4 active
- Reserve for generation: ~4000 tokens

**When Context Gets Full**:
- Archive older narrative to daily_logs
- Summarize rather than include full character files
- Use `/continuity` to checkpoint and clear stale context

---

## IX. System Integration

### 9.1 AppleScript Bridge

The app can execute AppleScript commands that Claude requests:

```applescript
-- Calendar integration
tell application "Calendar"
    -- Read today's events
    -- Create new events
    -- Set reminders
end tell

-- Reminders integration
tell application "Reminders"
    -- Read reminders
    -- Create new reminders
    -- Mark complete
end tell

-- Notifications
display notification "message" with title "Grail"

-- System information
-- Current time, date
-- Recent app usage (with permission)
```

### 8.2 Example System Actions

**Claude detects user mentioned an appointment**:
```
[SYSTEM: calendar_create "Meeting with advisor" "2026-02-10 2:00 PM" "1 hour"]
```

**Claude wants to set a check-in**:
```
[SYSTEM: reminder_create "Grail: How are you feeling?" "tomorrow 10:00 AM"]
```

**Claude notices user might need a break**:
```
[SYSTEM: notification "The world will wait. Perhaps some water?"]
```

### 8.3 Data Sources (Read)

Claude can request to read:
- Calendar (today's events, upcoming week)
- Reminders (active items)
- Time since last system activity (rough gauge of away time)

This data informs probes and narrative but isn't dumped into context constantly—Claude requests when relevant.

---

## X. Graphics Asset Specification

### 9.1 Style Guide

- **Resolution**: Native assets at 800x600, displayed at 400x300 (2x for retina)
- **Palette**: Limited palette per scene type (8-16 colors), cohesive across set
- **Style**: Oregon Trail inspired but with more detail and color
- **Animation**: Minimal—flickering fires, rain drops, subtle movement only

### 9.2 Asset List

**Base Scenes** (16-20):
- forest_day, forest_night, forest_rain
- mountain_day, mountain_night
- cave_entrance, cave_interior
- city_day, city_night, city_rain
- village_day, village_night
- interior_cozy (fireplace, warm)
- interior_grand (mansion, formal)
- interior_study (books, Victorian)
- desert_day, desert_night
- ocean_shore, ocean_storm
- ruins_ancient
- crossroads

**Overlays** (compositable):
- rain
- snow
- fog
- stars
- sunrise_tint
- sunset_tint
- firelight_flicker

**Scene Tag Format**:
```
[SCENE: base_scene, overlay1, overlay2]
[SCENE: forest_night, rain]
[SCENE: interior_study, firelight_flicker]
[SCENE: desert_day, sunrise_tint]
```

### 9.3 Asset Sources

Options:
- Commission pixel artist (ideal but takes time/money)
- Use open-source pixel art assets (itch.io has good packs)
- Generate with AI tools + manual cleanup
- Start with placeholder blocks, iterate

For V1: Use free/open-source assets or simple placeholders. Art can be upgraded without touching system architecture.

---

## XI. Build Specification

### 10.1 What the App Must Do

1. **Display graphics** based on scene tags from Claude
2. **Display text** in a readable, scrollable area
3. **Accept text input** from user
4. **Maintain persistent Claude CLI session**
5. **Send wrapped prompts** to Claude and parse responses
6. **Execute AppleScript commands** as requested by Claude
7. **Manage capacity mode** (time-based defaults + manual override)
8. **Track basic stats** (day counter, session time)
9. **Handle the four permanent buttons** (Compass, Mirror, Journal, Rest)

### 10.2 What the App Does NOT Do

- Any narrative generation
- Any decision-making about state
- Any complex parsing of user intent
- Any life management logic
- Any NPC management
- Anything "smart"

### 10.3 Claude's Responsibilities

- Read/write all markdown files
- Generate all narrative content
- Decide scene changes
- Decide when/how to fire probes
- Manage character states
- Maintain narrative coherence
- Handle capacity adaptation
- Request system actions when appropriate
- Use /continuity appropriately

### 10.4 File Initialization

On first launch, the app should create the ~/.grail/ directory structure with template files if it doesn't exist. These templates give Claude starting context to work with.

---

## XII. First Launch Experience

### 11.1 The Forging (Uncertainty-Driven)

First time the user opens Grail, they don't jump into a story. They engage in a **compass forging session** with Claude—a conversation that establishes the minimum viable compass.

**Key Design Principle**: The forging is NOT a fixed sequence of questions. It's an **uncertainty-driven exploration** that adapts based on what Claude learns and what remains unclear.

#### The Forging Algorithm

```
1. Initialize compass with empty/default values
2. Initialize uncertainty metrics (all dimensions at 0.0 confidence)
3. WHILE overall_semantic_coverage < 0.60:
   a. Identify dimension with lowest confidence
   b. Generate contextually appropriate question for that dimension
   c. Parse user response
   d. Update compass fields AND confidence scores
   e. If user response reveals related information, update those dimensions too
   f. Check for concept grounding needs (abstract terms → probe for concrete meaning)
4. Present compass summary to user
5. User confirms → Forging Status: COMPLETE
```

#### Compass Dimensions Tracked

| Dimension | Minimum Coverage | Question Types |
|-----------|-----------------|----------------|
| True North | 0.70 | "What kind of person...?", "When you imagine yourself at your best...?" |
| Values (grounded) | 0.60 | "What matters...?", THEN grounding: "How would you know if...?" |
| Anti-Goals | 0.50 | "What do you explicitly NOT want?", "What would feel like failure?" |
| Current Concerns | 0.60 | "What's weighing on you?", "What keeps coming back?" |
| Domain Context | 0.40 | "How's [domain] going?", "Where does [domain] fit in your life?" |
| Dimension Profile | 0.30 | "Do you tend toward X or Y?", behavioral examples |
| Execution Hints | 0.40 | "How do you like to be pushed?", "What tone resonates?" |

#### Uncertainty-Driven Question Selection

Instead of a fixed sequence, Claude selects the next question based on:

1. **Lowest confidence dimension**: Prioritize areas we know least about
2. **Semantic gap detection**: If user mentions something that opens a new area, follow it
3. **Concept grounding triggers**: When user uses abstract terms, probe for concrete meaning

**Example Concept Grounding**:
```
User: "I value kindness."
Claude: "When you say kindness—do you mean primarily toward others, or does that
        include yourself? And what does unkindness look like when you catch yourself
        doing it?"
User: "Both, but I'm worse at the self part. Unkindness is when I call myself
      stupid for small mistakes."
Claude: [Updates value grounding with concrete behavioral signal]
```

#### Anti-Goals Discovery

A dedicated probe to establish what the user does NOT want:

```
Claude: "We've talked about what you're moving toward. What are you moving away from?
        What would feel like a wrong turn—not morally, but for you specifically?"
```

This populates the Anti-Goals section, which is crucial for:
- Preventing narrative drift toward user's stated anti-patterns
- Providing negative constraints for value testing
- Creating meaningful tension (temptation toward anti-goals)

#### Success Verification Probing

For each claimed value, establish verification signals:

```
Claude: "You mentioned curiosity matters to you. If I were watching your life
        from the outside, what would I see that tells me curiosity is present?
        What's a sign it's absent?"

User: "Present: I'd see me going down rabbit holes, asking questions instead of
      defending positions. Absent: I'd see me getting defensive when challenged,
      assuming I already know."

Claude: [Records verification signals in compass]
```

#### Dimension Profiling Questions

Light-touch questions to calibrate Claude's approach:

```
Claude: "Quick calibration—when you're facing a problem, do you tend to:
        (a) Think it through carefully before acting, or
        (b) Start trying things and figure it out as you go?"

Claude: "When something's bothering you, do you process it better:
        (a) By talking it through with someone, or
        (b) By sitting with it alone first?"
```

These populate the Dimension Profile, helping Claude calibrate:
- Pacing of narrative and prompts
- Whether to push toward action or allow reflection
- Solitude vs. social narrative elements

#### Forging Completion

Forging is complete when:
1. **Overall semantic coverage ≥ 0.60** (enough to generate meaningful narrative)
2. **No critical dimensions below 0.30** (basic coverage of all areas)
3. **User confirmation** of the summary

The compass continues to evolve through play—forging establishes the foundation, not the final form.

#### Minimum Viable Compass (for skip option)

If user wants to skip detailed forging:

```markdown
# Compass - Minimal Forge

## True North
[Generic: "Becoming more intentional about how I live"]

## Values
- Honesty (default)
- Growth (default)

## Anti-Goals
[Empty - will be inferred from behavior]

## Execution Hints
- Pacing: Medium
- Tone: Balanced
- Directness: Moderate

## Forging Status: MINIMAL_COMPLETE
## Note: Compass will develop through interaction
```

The system works with a minimal compass—it just takes longer to calibrate, and early interactions will include more implicit probing.

### 11.2 The First Scene

After forging, Claude generates the first scene. This should:
- Feel like a genuine beginning, not a tutorial
- Establish that the user is a protagonist on a journey
- Leave massive space for genre/setting to evolve
- Be intriguing enough to want to continue
- Draw on **execution hints** from forging (pacing, tone, directness)
- Plant seeds that connect to **concerns and values** (subtle, not heavy-handed)

Example opening (Claude would generate this based on forging conversation):

> *You wake—not suddenly, but with the slow recognition that you've been
> somewhere else. The room is unfamiliar: wooden beams, a window showing
> grey sky, a fire that someone has kept burning.*
>
> *On the table beside you: a compass, its needle spinning slowly.*
>
> *"You're awake," says a voice from the corner. "Good. We have much to discuss."*
>
> What do you do?

### 11.3 Ongoing Compass Refinement

The forging doesn't end at first scene—it continues throughout use:

**Passive Refinement**: Claude observes behavior and updates `compass_hidden.md`:
- Tracks discrepancies between claimed values and observed behavior
- Notes when user responds to certain narrative elements
- Builds richer concept grounding from in-context usage

**Active Probing** (rare, organic): When uncertainty in a dimension is high AND narratively appropriate:
- A character asks a question that probes the uncertain area
- A choice presents options that reveal dimension preferences
- A mirror moment invites direct reflection on an unclear value

**Confidence Decay**: Dimensions lose confidence over time without new signal:
- After 30 days without relevant input, confidence decays 10%
- Ensures the compass stays current with user's evolving state
- High-decay dimensions bubble up for organic re-probing

---

## XIII. Session Flow Example

### User launches app at 9am

1. App starts, loads Claude CLI session
2. Claude loads continuity from previous session
3. Claude reads world_state.md, sees where we left off
4. Claude presents continuing scene

### User engages for 2 hours

5. Back-and-forth narrative exchange
6. Claude updates world_state.md, narrative.md as they go
7. At some point, Claude runs `/continuity` in background

### User has been active 4 hours, no meal mentioned

8. Claude checks probes.md, sees meal trigger
9. Claude weaves food naturally into narrative:
   > *The old woman pauses her tale. "You've been listening a long time,"
   > she says, reaching for a clay pot. "Eat something. The story will keep."*
   >
   > *She offers you a bowl of something warm and simple.*

### User mentions they have a meeting tomorrow

10. Claude parses this, outputs:
    ```
    [SYSTEM: reminder_create "Prepare for tomorrow's meeting" "tonight 8:00 PM"]
    ```
11. App executes the AppleScript command

### User clicks Rest at 3pm

12. Claude writes daily log entry
13. Claude saves continuity state
14. Claude offers gentle farewell within narrative frame:
    > *The fire has burned low. "We'll continue tomorrow," the woman says.
    > "Rest now. There's no hurry."*
    >
    > *[The compass glows faintly, steady.]*

---

## XIV. System Resilience

### 13.1 Crash Recovery & Auto-Save

**Auto-save triggers**:
- After every user input is processed (before displaying response)
- Every 5 minutes during active session
- On app backgrounding
- On Rest action

**What gets saved**:
- `narrative.md` - updated after each exchange
- `world_state.md` - updated after each exchange
- `session_continuity.md` - updated every 5 min and on backgrounding
- Character files - as modified

**Recovery on launch**:
1. Check for `~/.grail/.crash_recovery` flag
2. If present: show "Recovered from unexpected close" message
3. Load last saved state, continue from there
4. Clear flag

**Corruption protection**:
- Write to `.tmp` file first, then atomic rename
- Keep one backup of each critical file (compass.md.bak, etc.)

### 13.2 Debug Mode

Accessible via hidden gesture (triple-tap status bar) or menu option.

**Debug mode shows**:
- Raw Claude output (before parsing)
- Current file states (collapsible)
- Recent system commands executed
- Parse errors if any
- "Resend last" button to retry failed exchanges

**Edit mode** (within debug):
- Direct access to edit markdown files (EXCEPT compass_hidden.md—preserved for knowledge asymmetry)
- "Reload state" to force Claude to re-read files
- "Reset scene" to clear current narrative position
- "Peek at hidden compass" is deliberately NOT provided—the system's apparent creativity depends on this asymmetry

### 13.3 Narrative Stuck States

**Detection**: Claude notices when:
- User gives 3+ inputs that don't advance anything
- Claude is repeating itself
- User explicitly says "I'm stuck" or "this isn't working"

**Recovery mechanisms**:

1. **The Unexpected**: Claude introduces something unexpected that creates new options
   > *A sound from outside—something falling, or someone arriving.*

2. **The Mirror Prompt**: Claude offers direct meta-conversation
   > *"The path seems to have... paused. What would you like to see happen?"*

3. **The Scene Shift**: Claude proposes jumping forward/elsewhere
   > *"Time passes. When we next find you, where are you?"*

4. **The Shuffle**: In debug mode, user can request "shuffle the narrative deck"—Claude generates a fresh situation while preserving compass and character states

### 13.4 Arc File Structure

```markdown
# Arc: The Transformation Mystery

## Status: ACTIVE

## Core Question
What did the artifact become, and why?

## Origin
First introduced: Day 12, after meeting the Benefactor

## Current State
- The transformation has been revealed (artifact → something else)
- The "why" remains unknown
- Benefactor knows more than she's saying

## Key Beats Completed
- [ ] Discovered artifact is missing → ✓ Day 12
- [ ] Learned it wasn't stolen → ✓ Day 15
- [ ] Understood it transformed → ✓ Day 18
- [ ] Found what it became → pending
- [ ] Understood why → pending

## Resolution Conditions
Arc completes when user either:
- Discovers the full truth and makes a choice about it
- Explicitly abandons the mystery (rare, creates consequences)

## Connections
- Linked to: The Benefactor (character)
- Linked to: The Letters (arc)
- Thematic resonance: transformation, becoming, identity

## Resolution (when complete)
[Filled in when arc resolves—what happened, what was learned]

---
```

---

## XV. Design Decisions (Resolved)

### 14.1 Resolved Questions

1. **Narrative persistence scope**: 50-100 exchanges in `narrative.md`, then archive aggressively to daily logs. Compass and character files carry the important persistent state.

2. **Probe aggressiveness**: Very gentle for V0.1. Can increase later based on experience. Starting too pushy will make the system hateable.

3. **Character generation**: Template guidance with freedom to evolve. Archetype templates Claude can draw from, prevents samey or too-random characters.

4. **Genre stability**: Days-to-weeks in a genre. Transitions at natural break points (arc resolution, major choice, explicit user request). Rapid shifts prevent depth from developing.

5. **Multi-day arcs**: Handled by `arcs/active/` structure. Arc files mirror character file format—current state, momentum, resolution conditions.

### 14.2 Still Open

1. **Save/reset mechanics**: If user wants to "reset" the narrative (not life data), what gets wiped?
   - *Resolved*: Reset clears world_state.md, narrative.md, characters/, arcs/.
   - Preserves: compass.md, **compass_hidden.md**, user_context.md, discoveries/, daily_logs/.
   - The accumulated wisdom (including hidden patterns Claude has noticed) transcends any particular story. The knowledge asymmetry persists and deepens over time, even across narrative resets.

2. **Real-life failure handling**: When user truly fails at something in life, how does the narrative handle this gracefully?
   - *Proposal*: Failure becomes narrative material. Not punishment, but processing. A setback in life could manifest as a challenge in the story that, when worked through, offers insight. The narrative metabolizes failure into meaning.

### 14.3 Deferred to Implementation

- Exact AppleScript commands and their syntax
- Specific graphics assets (can iterate)
- Fine-tuning of capacity mode thresholds
- Specific character archetype templates

---

## XVI. Implementation Order

This is a **one-shot build** philosophy, but if we must sequence:

### Phase 0: File System
Create ~/.grail/ structure with all markdown templates

### Phase 1: Core Shell
- Basic SwiftUI window with text display and input
- Claude CLI process spawning and communication
- Prompt wrapper sending and output parsing

### Phase 2: Graphics
- Scene asset loading and display
- Scene tag parsing and rendering
- Basic compositing for overlays

### Phase 3: Integration
- AppleScript bridge
- Four permanent buttons wired up
- Capacity mode UI

### Phase 4: Polish
- Status bar
- Settings/preferences
- Error handling
- First launch flow

But ideally: we build it complete in one coherent effort, then debug as a whole system.

---

## XVII. Success Criteria

The system is working when:

1. **It's genuinely fun to use**. Not "useful" in a grudging way—actually engaging. The confrontation is welcomed because it comes through a medium the user *wants* to inhabit.

2. **The narrative feels alive**. Genre shifts feel natural, characters have depth, surprises happen.

3. **Life management happens invisibly**. "Do laundry" and "process trauma" flow through the same interface without the user noticing the seam.

4. **Days accumulate**. The user returns, and the system remembers, and the story continues.

5. **The user is genuinely changed**. Not just entertained, not just organized—actually confronted with truths about themselves they hadn't previously been able to see, and different for having seen them. The Speaker spoke, and the person heard.

6. **The compass evolves**. What matters shifts as the user shifts, and the system adapts. Values that were aspirational become grounded. Self-deceptions that were invisible become visible.

7. **It survives bad days**. When user is low-capacity, the system meets them there without judgment.

8. **The ghosts find peace**. Over time, the user's relationship with their own harm transforms from avoidance to acknowledgment to integration. The haunting ends not because the sins are forgotten but because they are fully seen.

---

*This document is a living specification. It will evolve through discussion and implementation.*

---

## XVIII. Implementation Status

*Last updated: 2026-02-05*

### Overall Status: **SUBSTANTIALLY COMPLETE** (Ready for Integration Testing)

---

### 18.1 macOS Application (GrailPackage)

| Component | Status | Notes |
|-----------|--------|-------|
| **UI Components** | ✅ COMPLETE | All views implemented: ContentView, SceneView, NarrativeView, InputView, ChoicesView, ButtonBar, StatusBar |
| **Claude CLI Integration** | ✅ COMPLETE | ClaudeProcess actor with process spawning, piping, error handling |
| **Output Parsing** | ✅ COMPLETE | OutputParser extracts ---GRAIL--- blocks, validates fields, graceful fallback |
| **File Management** | ✅ COMPLETE | GrailFileManager handles all ~/.grail/ operations |
| **AppleScript Bridge** | ✅ COMPLETE | Reminders, Calendar, Notifications integration |
| **State Management** | ✅ COMPLETE | StateManager tracks day count, capacity mode, compass state |
| **Prompt Building** | ✅ COMPLETE | PromptBuilder with context injection, mode-specific prompts |
| **Forging Flow** | ✅ COMPLETE | Uncertainty-driven compass forging with metrics |
| **Asset Loading** | ⚠️ PARTIAL | AssetManager ready, scene files not created |
| **Font Loading** | ⚠️ PARTIAL | FontManager ready, TTF files not in bundle |

**App Architecture**: Fully functional with clean separation of concerns. Ready for testing.

---

### 18.2 Operational File System (~/.grail/)

| File | Status | Notes |
|------|--------|-------|
| `narrative_engine.md` | ✅ COMPLETE | ~2000 lines, all protocols with worked examples |
| `compass.md` | ✅ COMPLETE | Full template with all dimensions |
| `compass_hidden.md` | ✅ COMPLETE | Experimental protocol with hypothesis tracking |
| `weather_state.md` | ✅ COMPLETE | Weather + fauna ledger |
| `world_state.md` | ✅ COMPLETE | Includes aesthetic register |
| `probes.md` | ✅ COMPLETE | Aggregation + shame-spiral protocol |
| `narrative.md` | ✅ COMPLETE | Initial forging scene |
| `user_context.md` | ✅ COMPLETE | Life context template |
| `characters/_template.md` | ✅ COMPLETE | Character generation template |
| `arcs/_template.md` | ✅ COMPLETE | Arc template with therapeutic mechanics |
| `discoveries/` | ✅ COMPLETE | insights.md, patterns.md, gifts.md |
| `daily_logs/` | ✅ COMPLETE | Directory created |

**File System Architecture**: All operational files created with full protocol implementation.

---

### 18.3 Core Mechanics Implementation

| Mechanic | Design Doc Section | Operational File | App Support | Status |
|----------|-------------------|------------------|-------------|--------|
| **Co-Construction Protocol** | I | narrative_engine.md Part I.1 | PromptBuilder | ✅ COMPLETE |
| **Speaker for the Dead** | I | narrative_engine.md Part I.2 | PromptBuilder | ✅ COMPLETE |
| **Unified Life Thesis** | I | narrative_engine.md Part I.3 | probes.md | ✅ COMPLETE |
| **Shame-Spiral Interruption** | VIII.2 | narrative_engine.md Part I.4, probes.md | PromptBuilder | ✅ COMPLETE |
| **Weather System** | VIII.2 | narrative_engine.md Part II, weather_state.md | world_state.md | ✅ COMPLETE |
| **Hidden Compass Protocol** | V.2 | narrative_engine.md Part III, compass_hidden.md | GrailFileManager | ✅ COMPLETE |
| **Virtue Testing** | VIII.4 | narrative_engine.md Part IV | — | ✅ DOCUMENTED |
| **Character System** | VI | narrative_engine.md Part V, characters/_template.md | — | ✅ DOCUMENTED |
| **Ghost Committee** | VI.3 | narrative_engine.md Part V.3, compass_hidden.md | — | ✅ DOCUMENTED |
| **The Mirror (Antagonist)** | VIII.1 | narrative_engine.md Part V.4 | — | ✅ DOCUMENTED |
| **Capacity Adaptation** | VII | narrative_engine.md Part VII | StateManager | ✅ COMPLETE |
| **Interaction Modes** | VII | narrative_engine.md Part VIII | PromptBuilder | ✅ COMPLETE |
| **The Hearth** | VIII.3 | narrative_engine.md Part VIII.5 | — | ✅ DOCUMENTED |
| **Forging (Uncertainty-Driven)** | XII.1 | compass.md, compass_hidden.md | PromptBuilder | ✅ COMPLETE |
| **Asymptotic Commitment** | VIII.7 | narrative_engine.md Part VI | — | ✅ DOCUMENTED |
| **Probe System** | V.6 | probes.md | world_state.md parsing | ✅ COMPLETE |

---

### 18.4 Asset Status

| Asset Category | Status | Location | Notes |
|----------------|--------|----------|-------|
| **Scene Images** | ❌ NOT CREATED | Assets/scenes/ | Need 20+ base scenes as 576x324 PNG |
| **Overlays** | ❌ NOT CREATED | Assets/overlays/ | Need 7 weather/lighting overlays |
| **Fonts** | ⚠️ PARTIAL | Assets/fonts/ | Silkscreen present, Press Start 2P needed |
| **UI Elements** | ✅ COMPLETE | Assets/ui/ | Spritesheet with buttons, frames |

---

### 18.5 Remaining Work

#### Critical Path (Blocking)
1. **Scene Assets**: Create or source 20+ pixel art scenes
2. **Font Bundle**: Ensure Press Start 2P TTF in bundle

#### Important (Pre-Release)
3. **Integration Testing**: Test full loop (forging → narrative → probes → weather)
4. **Error UI**: Surface Claude errors to user
5. **Settings Panel**: Manual capacity override, preferences

#### Nice to Have (Post-Release)
6. **Discovery View**: UI for browsing insights/patterns/gifts
7. **Session History**: Visual timeline of narrative
8. **Streaming Output**: Real-time text appearance
9. **Calendar Modification**: Implement calendar_modify AppleScript

---

### 18.6 Verification Checklist

Pre-launch verification:

- [ ] Forging flow completes and writes to compass.md
- [ ] Claude can read narrative_engine.md and follow protocols
- [ ] Weather system transitions correctly on probe data
- [ ] Shame-spiral protocol engaged on neglect
- [ ] Hidden compass updates without surfacing
- [ ] Scene tags map to loaded images
- [ ] Probes fire at correct thresholds
- [ ] Reminders/Calendar integration works
- [ ] Day counter persists across launches
- [ ] Capacity mode changes with time

---

*What questions do you have? What needs clarification? What's missing?*

## Related Concepts

- [[Grail]] — macOS GUI shell for Claude as narrative-driven life system
- [[Quest]] — Text adventure engine powering Grail's narrative layer
- [[Constrained Hallucination]] — Theory underpinning narrative generation
- [[Phenomenology of Alignment]] — Alignment through relational structure, not value encoding
