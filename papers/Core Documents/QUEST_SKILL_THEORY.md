---
tags: [paper, reference]
type: reference
stream: meaning-interface
concepts: [Quest Skill Theory, Constrained Hallucination, Progressive Revelation]
---

# Quest Skill: Theoretical Foundations

## A Cognitive Prosthesis for Variable-Capacity Collaboration

**Date**: January 2026
**Status**: Conceptual Framework

---

## Part I: The Problem

### 1.1 The Capacity Cliff

The originating problem is specific but generalizable: a user with severe ADHD experiences dramatic cognitive capacity changes throughout the day, correlated with medication cycles. When "on" (medicated, high frontal lobe activation):

- Can design fantastically complex systems
- Engages in rich, collaborative dialogue
- Maintains architectural coherence across long sessions
- Catches and corrects LLM drift immediately

When "off" (unmedicated, limited capacity):

- Cannot compose full sentences reliably
- Cannot hold sufficient conceptual framework for dynamic discussion
- Literally cannot understand their own prior work
- Cannot guide an LLM intelligently

This creates a fundamental problem: **the person who designs the system cannot operate it.**

### 1.2 The Formalization Paradox

Initial attempts to bridge this gap through formalized prompt systems failed catastrophically. The pattern:

1. During high-capacity state, user creates detailed, systematic prompts
2. Prompts are designed to guide LLM work during low-capacity periods
3. LLM receives formalized prompts, shifts from "reasoning mode" to "execution mode"
4. Without collaborative pressure, LLM drifts, makes errors, compounds mistakes
5. User in low-capacity state cannot catch or correct drift
6. Damage accumulates until high-capacity user returns to find regression

**Key insight**: Formalized prompts that could "be executed by a good parser" remove the collaborative engagement that makes LLM interaction effective. The prompts worked *because* of the natural language fluidity, not despite it.

### 1.3 The Engagement Hypothesis

Observation: Claude performs dramatically better when engaged conversationally, even by a cognitively depleted user, than when following detailed systematic instructions unsupervised.

The user noted: "You work BRILLIANTLY when I engage with you like this—narratively, intelligently, and with active attention."

This suggests the solution isn't "better prompts for autonomous work" but "maintained engagement with reduced cognitive load."

**The design challenge**: Create a system that:
- Maintains collaborative engagement
- Requires minimal cognitive capacity to operate
- Preserves alignment with high-capacity intent
- Is intrinsically engaging (not a chore)

---

## Part II: The Core Insight

### 2.1 The Platonic Ideal

Here is the central claim of this document:

**If designed correctly, the only difference between a "fun text adventure game" and a "rigorous architectural debugging system" is what the compass points toward.**

This isn't a metaphor. It's a structural identity. The same system, the same mechanics, the same code—pointed at different targets—produces either entertainment or engineering diagnostics.

| Text Adventure | Debugging System |
|---------------|------------------|
| Explore a mysterious forest | Explore a codebase |
| Discover hidden lore | Discover architectural patterns |
| Uncover the secret truth | Diagnose the root cause |
| Reach a meaningful ending | Propose a validated fix |

The compass (frozen intent) determines which domain you're in. Everything else is identical.

### 2.2 Why This Identity Holds

Both games and debugging require:

| Requirement | In Games | In Debugging |
|-------------|----------|--------------|
| Coherent world rules | Fantasy physics, magic systems | System architecture, APIs |
| Hidden knowledge driving progress | Plot secrets, twist | Bug location, failure mode |
| Meaningful choice within constraints | Which path to take | Which component to investigate |
| Resolution that recontextualizes | "The mentor was the villain" | "It's not OTP—it's constraint averaging" |
| Accumulated discoveries | Lore, items, relationships | Evidence, symptoms, hypotheses |
| A throughline that prevents drift | The quest objective | The diagnostic goal |

A well-designed Quest compass for exploring a fantasy world and a well-designed Quest compass for debugging a system are **structurally identical**. The constraints that make one work make the other work.

### 2.3 The Testability Principle

This identity is testable:

1. Build the system as a pure game
2. Play it as a game, verify the mechanics work
3. Point the compass at real technical work
4. Observe whether the same engagement and alignment properties hold

If the platonic ideal is correct, the transition should be seamless. The "game" becomes "work" by changing only the compass payload.

### 2.4 Implications

This insight reframes the entire project:

- **We're not building two systems** (game + debugger). We're building one system with variable payload.
- **Testing the game tests the debugger.** A Quest that produces satisfying narrative exploration will also produce satisfying system exploration.
- **The mechanics must be domain-agnostic.** Any domain-specific features break the identity.
- **Fun is a feature, not a distraction.** If the game isn't engaging, the debugger won't be either.

---

## Part III: Why This Works—Hallucination as Feature

### 3.1 The Uncomfortable Truth

LLMs are routinely criticized for hallucination—confidently generating plausible-sounding nonsense. Entire research programs aim to eliminate it.

But in Quest mode, hallucination isn't a bug. **It's THE feature.**

### 3.2 Plausibility Engines, Not Truth Engines

**LLMs are fundamentally plausibility engines, not truth engines.**

They generate things that *sound right* given the context. They're pattern-completion machines optimized for "what would plausibly come next?"

When we ask them for facts:
- "Sounds right" ≠ "Is right"
- Plausibility diverges from truth
- Hallucination is the failure mode

When the domain IS plausibility:
- "Sounds right" = The actual goal
- Plausibility IS the success criterion
- Hallucination IS the generative engine

### 3.3 The Two Modes

**Typical LLM Failure:**
```
Asked for FACTS
    ↓
Generates plausible-sounding content
    ↓
Content is WRONG
    ↓
"Hallucination" → BAD
```

**Quest Mode:**
```
Asked for NARRATIVE/EXPLORATION content
    ↓
Generates plausible-sounding content
    ↓
Content is FICTIONAL BY DESIGN
    ↓
"Creative generation" → GOOD
```

Same mechanism. Same tendency. **Opposite valence.**

### 3.4 The Perfect Division of Labor

Quest mode achieves a clean separation:

| Component | Responsibility | Source |
|-----------|---------------|--------|
| **Truth** | Secret rules, compass, constraints | Pre-authored or user-defined |
| **Plausibility** | Narrative details, atmosphere, options | LLM hallucination |
| **Resolution** | What becomes canon | User choice |

The constraints provide guardrails. The hallucination tendency provides the generative engine. The user provides ground truth through selection.

**We're not fighting the LLM's nature—we're finally using it correctly.**

### 3.5 What the LLM Actually Needs

The system requires surprisingly little to function:

1. **A set of secret rules** (the hidden pattern, constraints, world logic)
2. **A basic environmental setting** (the stage)
3. **User input** (the truth-resolver)

That's it. Everything else—the apparent creativity, the narrative elegance, the sense of a living world—emerges from these minimal ingredients.

### 3.6 Creativity as Constrained Hallucination

The LLM's "creativity" is actually **constrained hallucination**:

- Making up plausible-sounding details
- That happen to fit the secret constraints
- While remaining consistent with prior outputs

The LLM can invent any details it wants: the fox in the hollow log, the sap weeping from carved symbols, the specific shade of corruption on the bark. None of this is "real" or pre-planned. It's generated on the fly, constrained only by:
- The secret rules it's holding
- Internal consistency with what came before
- Basic narrative coherence

The user experiences this as creativity, but it's really just **a random walk through possibility space, bounded by constraints**.

### 3.7 The User as Truth-Resolver

**The user's input is what collapses the wavefunction.**

The LLM can hallucinate infinite possible paths. The user's choice determines which path becomes "real." This is true for both game and work contexts:

**For stories:**
- User choices eliminate branches
- Selected paths become canon
- Meaning emerges from the accumulated choices
- The complete narrative is co-created: LLM provides options, user resolves truth

**For engineering:**
- User choices define problem boundaries
- Investigated paths become the explored space
- Priorities are set by what the user chooses to examine
- The diagnosis emerges from accumulated evidence + user judgment

### 3.8 Deriving Meaning from Chaos

The LLM's job is to let the user wander down a garden path in the fixed universe of the problem space. The path is random; the universe is fixed.

- The secret rules define the universe's structure
- The hallucinated details are the garden's flowers
- The user's choices cut the path
- Meaning emerges from the path through the structure

For a mystery story: the secret is "the butler did it." The LLM can invent any number of red herrings, atmospheric details, suspicious characters. The user's investigation choices determine what gets examined. Eventually, evidence accumulates. The truth was always there; the user discovered it through their choices.

For debugging: the secret is "there's a silent failure in the pipeline." The LLM can describe any components, surface any symptoms, suggest any directions. The user's investigation choices determine what gets examined. Eventually, evidence accumulates. The bug was always there; the user discovered it through their choices.

**Same mechanism. Same epistemology. Different payload.**

### 3.9 Why This Hasn't Been Articulated Before

Possibly because:

1. **The framing was adversarial**: Hallucination is "the problem to solve," not "the feature to harness"
2. **Use-cases focused on facts**: Most LLM applications want truth (Q&A, search, coding)
3. **Fiction seemed trivial**: "Just making up stories" wasn't seen as a serious application
4. **The constraint architecture was missing**: Without secret rules + user-as-truth-resolver, hallucination really is just noise

Quest mode provides the missing piece: a **constraint architecture that channels hallucination into meaningful generation**.

### 3.10 Domains Where This Applies

Quest mode works because fiction and exploration are **plausibility-native domains**:

- **Fiction**: The goal is engaging narrative, not factual accuracy
- **Exploration**: The goal is surfacing possibilities, not asserting certainties
- **Hypothesis generation**: The goal is "what might be true," not "what is true"
- **Brainstorming**: The goal is quantity and novelty, not correctness
- **Debugging as exploration**: The goal is "paths worth investigating," not "the answer"

The Quest skill might be a template for an entire class of applications: **constraint-channeled hallucination systems** where the LLM's tendency to confabulate becomes the generative engine rather than the failure mode.

---

## Part IV: The Knowledge Asymmetry Engine

### 4.1 How Apparent Creativity Emerges

Consider a narrative twist like: *"Elara wasn't mapping geography. She was mapping a boundary."*

This feels creative and elegant. But the LLM isn't being creative—it's being **constrained by knowledge the player lacks**.

The mechanism:
- The LLM knows the secret (the boundary exists, Elara's true purpose)
- The player doesn't know yet
- Every interaction is shaped by this hidden knowledge
- The "reveal" feels surprising and earned

The appearance of creativity emerges from the gap between what is known and what is revealed. **Hidden structure shapes visible choices.**

### 4.2 Greek Tragedy: The Classical Model

In classical Greek tragedy, **the audience knows what will happen**. Oedipus will discover the truth. Antigone will die. The characters don't know, but we do.

This knowledge asymmetry creates:
- **Pathos** (we feel for characters who can't see their fate)
- **Inevitability** (events feel cosmically determined)
- **Passive witness** (we watch the tragedy unfold)

The emotional register is determined by WHO knows more—and what they do with that knowledge.

### 4.3 Quest: The Inversion

Quest inverts the Greek structure. **The system knows the hidden structure, the player doesn't.** But instead of creating inevitability, we create:

- **Agency** (player feels their choices matter)
- **Activity** (player drives the exploration)
- **Logos-driven resolution** (discovery feels earned through reasoning)

| Greek Tragedy | Quest |
|--------------|-------|
| Audience knows, characters don't | System knows, player doesn't |
| Creates pathos, inevitability | Creates agency, discovery |
| Player is passive witness | Player is active agent |
| Fate-driven | Logos-driven |
| "This was always going to happen" | "I figured this out" |

The knowledge asymmetry is the same—one party knows more than the other. But the emotional valence is opposite.

### 4.4 The Constrained Creativity Principle

The LLM's "creativity" in Quest is actually **constraint satisfaction within hidden structure**:

1. The compass defines the throughline (what the story is "about")
2. The forbidden list defines hard boundaries (what cannot happen)
3. The hidden knowledge (twist, resolution) shapes all interactions
4. Choices are generated within these constraints
5. The player experiences this as creative, responsive narrative

This is why the same system works for games AND debugging:
- In games: hidden knowledge = plot secrets, world rules
- In debugging: hidden knowledge = system architecture, failure modes

The LLM isn't "making up" the story or the diagnosis. It's **navigating a constrained space where the constraints themselves create the appearance of intelligence**.

---

## Part V: Research Foundations

### 5.1 ELIZA and the Mirror Principle

ELIZA (1966) demonstrated that engagement doesn't require intelligence—it requires reflection.

Key findings:
- ELIZA "held a mirror up to its users, reflecting their thoughts and feelings back to them"
- Users were fascinated to see aspects of themselves mirrored back
- The conversational context set expectations (therapist frame guided interaction)
- Users engaged in "a kind of play"—not fooled, but fascinated

ELIZA worked not because it was smart, but because it:
- Used Rogerian reflection (mirroring statements back)
- Transformed limitations into apparent strengths (vagueness = professional restraint)
- Used priority-weighted keywords to focus on emotionally significant topics
- Had fallback strategies to keep conversation flowing

**Application**: The Quest skill should mirror the user's own thinking back to them. "You mentioned earlier that X felt suspicious" reflects their reasoning, inviting them to teach by correcting.

### 5.2 Interactive Fiction Design

Research on interactive narrative design reveals:

- **Player agency is essential**, but agency doesn't require action—having an opinion or emotional response can be powerful
- **Storylets**: Small atomic pieces of story tagged with qualities, surfaced by relevance/salience
- Balance between player agency and narrative coherence
- **Drama manager, user model, agent model** as architecture components

Player types (relevant for adaptation):
- Fighter: wants to overcome obstacles
- Power gamer: wants to optimize
- Storyteller: wants to create narrative
- Method actor: wants to inhabit character
- Tactician: wants to make strategic decisions

### 5.3 The Borretti Experiment

Fernando Borretti's experiment (2024) with Claude playing the text adventure *Anchorhead* revealed critical architecture patterns:

**Trivial Harness** (full context):
- Entire game history in context
- Worked well but hit 40,000+ tokens by turn 350
- Solved puzzles effectively but doesn't scale

**Memory-Augmented System** (limited context + notes):
- Only 5 recent turns visible
- Semantic memory tool for note-taking
- Required ~250 turns vs ~100 for same puzzles
- Claude lost track of objectives, moved in circles, fixated on dead ends
- **Claude never spontaneously pruned memories**—only accumulated

**Key quote from HN discussion**: "Models are trained on transcripts, not on custom memory tools. So the memory tool has to be shaped like a game object—explicit state, small interface, clear affordances."

**Our Inversion**: Borretti focused on LLMs working autonomously. Their "failure patterns" define our opportunity space:

| Borretti's Problem | Our Reframe |
|-------------------|-------------|
| Claude loses track of objectives | User holds objectives (compass) |
| Claude fixates on dead ends | User redirects (choices) |
| Claude never prunes memory | User consolidates (rest action) |
| Memory tool wrong shape | Shape tool for engagement, not autonomy |

**We're not building Claude as gamer—we're building Claude as game board.**

### 5.4 ADHD and Gamification

Research on gamification for ADHD populations shows:

- **Real-time feedback is crucial**—instant reinforcement keeps engagement
- Multisensory stimulation and interactive reward mechanisms work well
- Fixed and variable ratio reward schemes both help
- **Moderate challenge level**—not too easy, not too hard
- Storyline with empathetic character and fantasy theme helps engagement
- **Sense of progression**—seeing improvement in real-time enhances self-efficacy
- **Rejection Sensitive Dysphoria (RSD)**—reframing incorrect answers/failures is critical
- Gamified self-management more effective than traditional approaches

**Application**: Every choice should feel meaningful. No "wrong" answers—every path reveals something useful. Progress must be visible (discoveries accumulate).

### 5.5 The Socratic Method

Core principles:
- **"Productive discomfort, not intimidation"**—questions challenge but don't overwhelm
- **"Feign ignorance"**—questioner positions themselves as learning alongside
- **"Midwifery"**—Socrates described it as helping ideas be born, not inserting them
- **Partners in search for knowledge**—explicitly framing as collaborative
- Focus on value systems—not testing facts, but exploring reasoning behind beliefs

**Application**: Position the system as learning, not testing. "I'm trying to understand how X works. Does it feel more like A or B?" The user teaches by correcting.

### 5.6 One More Turn Mechanics

Analysis of addictive game loops reveals the atomic structure:

**Activity → Reward → Reveal**

- "Selling promises"—the game tells you something interesting will happen in N turns
- **Turducken structure**: micro-experience wrapped in progression wrapped in narrative
- Every turn is a complete mini-loop—you always achieve something
- Multiple intertwined feedback loops (tech tree AND social tree)
- Bounded actions per turn—natural stopping points that paradoxically enable continuation

**Critical distinction**: "One more turn" can be empty compulsion (TikTok scrolling) or meaningful engagement. The difference is whether loops are "enablers of richness" or just manipulation. Civilization works because compulsion serves depth.

**Application**: Each turn must close something (reward) and open something (promise). Discoveries are the reward; hints about what's next are the promise.

### 5.7 Scaffolding Theory

Educational scaffolding research distinguishes:

**Soft scaffolding**: Adapts in real-time to observed needs
**Hard scaffolding**: Pre-planned support for anticipated difficulty

Key concept: **"Fading"**—reducing support as capacity increases.

**Our requirement is the inverse**: Increasing support as capacity decreases (medication wearing off).

**Overscripting risk**: Too much scaffolding increases cognitive load and decreases autonomy. Must avoid being patronizing.

**Zone of Proximal Development (ZPD)**: Scaffolding maintains learner in zone where they can succeed with help. When capacity drops, ZPD shrinks, so scaffolding must tighten.

**Application**: Implement inverse scaffolding—questions get simpler, choices more binary, feedback more immediate as capacity decreases.

---

## Part VI: The Alignment Compass

### 6.1 Origin: Ralph Loop

The Alignment Compass concept comes from the Ralph Loop project, a complex AI system for transforming natural language into executed tasks.

Core principle: **Frozen intent prevents drift.**

Once the interview/clarification phase completes, the compass is frozen—it cannot be changed during execution. This serves:

1. **Drift Detection**: Actions compared against goal vector
2. **Scope Control**: Constraints define what must NOT happen (inviolable)
3. **Success Verification**: Objective targets that can be checked
4. **Auditability**: Clear record of what was asked for

### 6.2 The Simplified Quest Compass

For the Quest skill, we need:

```json
{
  "true_north": "The goal in one sentence",

  "toward": [
    "things we want more of",
    "qualities that indicate progress"
  ],

  "away": [
    "things we want less of",
    "anti-patterns to avoid"
  ],

  "forbidden": [
    "hard constraints that block actions",
    "things that would break trust"
  ],

  "success_looks_like": [
    "verifiable outcome 1",
    "verifiable outcome 2"
  ]
}
```

**The compass is forged in high-capacity state and frozen.** Low-capacity state navigates by compass but cannot modify it.

### 6.3 Compass as Game Mechanic

The compass becomes a literal navigation tool in the text-adventure framing:

- **Glows** when choices align with true_north
- **Dims** when drifting from toward-poles
- **Spins wildly** when approaching forbidden territory
- **Pulses** when near success criteria

"Your compass points steadily toward 'theory alignment.' Does this still feel true?"

### 6.4 Compass as Constraint Encoder

In our system, the compass (true_north, toward, away, forbidden) IS the secret ruleset for alignment. Everything else is hallucinated exploration within that constraint space.

This is why the compass must be frozen: it defines the universe's rules. Changing the compass mid-quest would be like changing the laws of physics mid-story.

---

## Part VII: Narrative Structure

### 7.1 Why Narrative Matters

**Key insight**: The compass IS narrative architecture.

Both alignment systems and narrative games need:
- A throughline (goal/theme) that persists across choices
- Genuine branching that converges on meaningful outcomes
- Constraints that create tension rather than limitation
- Collaborative world-building

The user's epoch training system is literally a procedural drama:
- Antagonist: "multi-step composition failure"
- Rising action: each diagnostic step
- Crisis: hitting a blocker
- Resolution: system learns

### 7.2 Patrick Winston's Story Understanding

Winston's work on computational story understanding identified:

- **Explicit knowledge**: Events that happen
- **Common-sense reasoning**: Why events matter
- **Story-specific schemas**: The skeleton that makes it "this kind of story"

His core claim: **Intelligence IS story understanding**—the ability to connect events into meaningful sequences with causal and intentional relations.

### 7.3 Kishōtenketsu

Japanese/Chinese 4-act structure:

1. **Ki (起)**: Introduction—establish the situation
2. **Shō (承)**: Development—follow the thread
3. **Ten (転)**: Twist—something recontextualizes everything
4. **Ketsu (結)**: Reconciliation—integrate the new understanding

Unlike Western 3-act structure, **the twist doesn't require conflict—it requires recontextualization.**

This maps beautifully to debugging/diagnosis:
- Ki: You think you understand the problem
- Shō: You investigate, gather evidence
- Ten: Something reframes everything ("Oh, it's not OTP—it's that constraints are AVERAGING")
- Ketsu: You integrate, the system makes new sense

### 7.4 The Stanley Parable Insight

The game's genius: it's ABOUT the structure of choice. Every "choice" reveals the meta-structure. The narrator comments on your agency.

**This is what compass-checking does**—it makes the structure itself visible. "Your compass still points north" is the narrator acknowledging the throughline.

### 7.5 Minimal Structure for Emergent Narrative

```
COMPASS (frozen at start):
  - true_north: what this story is "about"
  - toward/away: poles that create tension
  - forbidden: what would break the story
  - success: what resolution looks like

STATE (mutable):
  - location: where we are in the space
  - discoveries: what we've learned (rising action)
  - tension: unresolved threads (dramatic question)
  - turn: pacing signal

GRAMMAR (implicit):
  - kishōtenketsu rhythm: intro → develop → twist → reconcile
  - every choice closes something AND opens something
  - discoveries accumulate toward recontextualization
  - the "ten" (twist) emerges from accumulated tension
```

---

## Part VIII: The World Schema

### 8.1 The Hidden Structure Layer

The knowledge asymmetry engine requires a place to store the LLM's secret knowledge. This is the **World Schema**—a structured definition of the hidden truth that makes constrained generation feel like genuine storytelling.

The World Schema defines:
- **Secret truth**: The core revelation the player will eventually discover
- **Locations**: Where the player can go, with connections and requirements
- **Discovery seeds**: Pre-authored content to surface, with foreshadowing
- **Twist conditions**: When and how to trigger recontextualization
- **Endings**: Valid conclusions that respect the compass

### 8.2 World Schema Structure

```json
{
  "world_id": "cartographers-map",

  "secret_truth": {
    "core_revelation": "Maps don't represent the Threshold Lands - they CREATE them.",
    "why_it_matters": "Mapping the Blank Space would unmake reality itself."
  },

  "locations": {
    "THRESHOLD": {
      "description": "A stone arch marking the boundary...",
      "connections": ["ECHO_WOOD", "ELARA_CAMP"],
      "discovery_seeds": ["The arch stones use Elara's notation"],
      "foreshadowing": "What is named is bound.",
      "compass_resonance": "neutral"
    },
    "BLANK_SPACE": {
      "description": "The center of the map. Empty. Deliberately empty.",
      "compass_resonance": "forbidden_adjacent",
      "requires": ["discovered 'maps create reality'"]
    }
  },

  "discoveries": {
    "available": [
      {
        "id": "notation_system",
        "content": "Elara's notation isn't describing terrain - it's a binding language",
        "location": "ELARA_CAMP",
        "foreshadows": "core_revelation"
      },
      {
        "id": "maps_create_reality",
        "content": "Elara didn't map what existed. What she mapped... became.",
        "requires": ["notation_system"],
        "is_twist_trigger": true
      }
    ]
  },

  "twist": {
    "trigger_conditions": { "any_of": ["discovery 'maps_create_reality' made"] },
    "revelation_text": "Elara wasn't documenting geography. She was writing reality."
  },

  "endings": {
    "complete_map": { "description": "Fill in the Blank Space.", "tone": "ambitious" },
    "leave_incomplete": { "description": "Honor Elara's wisdom.", "tone": "restrained" }
  }
}
```

### 8.3 The Constrained Revelation Engine

This architecture makes the LLM's apparent creativity actually be **constrained selection**:

| What Player Experiences | What Actually Happens |
|------------------------|----------------------|
| "The LLM is inventing story" | LLM selects from `discovery_seeds` |
| "Clever foreshadowing" | LLM surfaces pre-authored `foreshadowing` text |
| "Surprising twist" | LLM delivers `revelation_text` when conditions met |
| "Meaningful endings" | LLM offers pre-validated `endings` |

But it **feels** like emergent storytelling because the player doesn't see the structure.

### 8.4 Foreshadowing Discipline

Drop foreshadowing naturally. **Never explain it.**

**Good:**
> *The inscription reads: 'What is named is bound.' You note the strange phrasing.*

**Bad:**
> *The inscription seems to suggest that naming things gives them power, which might relate to the map's true nature...*

The player should feel the resonance later, not understand it now.

### 8.5 Debugging World Schema

For architecture/debugging quests, the same structure applies:

```json
{
  "world_id": "arc-multi-step-diagnosis",

  "secret_truth": {
    "core_revelation": "Constraint intersection is AVERAGING not INTERSECTING",
    "why_it_matters": "Multi-step fails because eliminations get blurred"
  },

  "locations": {
    "CONSTRAINT_FORGE": {
      "description": "Where elimination decisions are made...",
      "discovery_seeds": ["OTP returns zeros correctly"],
      "foreshadowing": "The forge produces sharp tools. Where do they dull?"
    },
    "SYNTHESIS_CAVERNS": {
      "description": "Where candidates are generated...",
      "discovery_seeds": ["Candidate generation ignores elimination set"]
    }
  },

  "twist": {
    "revelation_text": "The eliminations are there. They're just being... softened."
  },

  "endings": {
    "fix_intersection": { "description": "Change to proper intersection", "tone": "surgical" },
    "add_hard_gate": { "description": "Add explicit enforcement", "tone": "defensive" }
  }
}
```

**The structure is identical. Only the payload differs.**

### 8.6 Debugging Mode: Unknown Secrets

For genuine debugging (not pre-authored), the world schema serves a different function—tracking hypotheses rather than revealing pre-known truth:

```json
{
  "mode": "discovery",

  "hypotheses": [
    {
      "id": "otp_soft_scoring",
      "description": "OTP treats zeros as low scores, not hard gates",
      "evidence_for": [],
      "evidence_against": [],
      "confidence": 0.0
    }
  ],

  "locations": {
    "CONSTRAINT_FORGE": {
      "investigates": ["otp_soft_scoring"],
      "discovery_potential": ["how zeros are handled"]
    }
  }
}
```

As evidence accumulates, hypotheses gain/lose confidence. The "twist" emerges organically when one hypothesis reaches high confidence. The LLM doesn't know the answer—it's genuinely exploring alongside the user.

---

## Part IX: The Cassette System

### 9.1 The Generation Problem

For the World Schema to work, someone must author the hidden structure. But if the user authors it, they know the secret, which ruins the magic.

**Solutions**:
1. Pre-authored worlds (curated library)
2. LLM-generated worlds (interview → generation)
3. Cassette system (modular components, combinable)

The cassette system enables **vast variation from minimal authoring**.

### 9.2 The Cassette Insight

A "cassette" is a modular component that can be slotted into a world schema. Different combinations create different stories without full authoring of each.

| Type | What It Defines | Examples |
|------|-----------------|----------|
| **Setting** | Physical world, tone | Ancient ruins, Cyberpunk city, Haunted manor |
| **Role** | Who the player is | Explorer, Detective, Amnesiac, Heir |
| **Atmosphere** | Emotional register | Ominous, Whimsical, Melancholic |
| **Secret Pattern** | The type of hidden truth | Identity, Betrayal, Meta-creation |
| **Twist Mechanic** | How revelation works | Gradual, Shattering, Player-triggered |

### 9.3 Secret Pattern Library

The secret pattern is the most important cassette:

**Identity Patterns**:
- "You are the threat" — Protagonist is unknowingly the problem
- "You are not who you think" — Hidden history, forgotten purpose
- "You already died" — Operating in afterlife/dream/simulation

**Relationship Patterns**:
- "The mentor is the villain" — Trusted guide has hidden agenda
- "The scary things are helpers" — Appearance inverts reality
- "Everyone knows but you" — Information asymmetry inverted

**Reality Patterns**:
- "The map creates reality" — Representation becomes real
- "Time is looping" — Stuck in cycle, must break out
- "It's all a story" — Meta-fictional, narrative aware

**Purpose Patterns**:
- "The quest is the test" — Journey matters, destination is pretext
- "Completion is destruction" — Achieving goal causes catastrophe

### 9.4 Combinatorial Power

**Same overt structure, different secrets, wildly different stories.**

**Example 1**: Dark Forest + "The scary things are helpers"
> You wake in a dark forest. Creatures lurk in shadows.
> *Secret*: The creatures are trying to guide you home.

**Example 2**: Dark Forest + "You are the threat"
> You wake in a dark forest. Creatures lurk in shadows.
> *Secret*: You carry a corruption killing the forest. The creatures fear you—rightly.

Same opening. Different secret. Completely different story.

### 9.5 The Minimal Context Principle

The deepest insight: **a tiny bit of hidden context creates vast output differences**.

The LLM's apparent intelligence, creativity, and narrative elegance all emerge from:
1. A small secret it knows
2. Consistent application of that secret
3. The user not knowing the secret

This is computationally cheap but experientially rich. No massive training, no complex reasoning—just **asymmetric information consistently applied**.

---

## Part X: The Game Loop

### 10.1 Core Cycle

**Describe → Choose → Reveal → Hint**

Each turn takes ~30 seconds:

1. **Describe** (2-3 sentences): Paint the current situation
2. **Choose** (2-4 options): Present meaningful alternatives
3. **Reveal** (1-2 sentences): What happened, what was learned
4. **Hint** (1 sentence): What interesting thing lies ahead

### 10.2 Permanent Actions

Always available regardless of location:

- **Consult compass**: "Does true north still feel right?" (alignment check)
- **Review discoveries**: "What have I learned?" (progress checkpoint)
- **Teach me**: "I want to explain something" (reverse flow, user teaches)
- **Rest and reflect**: "I need to stop" (graceful exit with summary)

### 10.3 Inverse Scaffolding Modes

**High Capacity**:
- Open-ended questions
- Multiple options with nuanced trade-offs
- Encourage tangent exploration
- "Teach me" mode available

**Medium Capacity**:
- Binary or ternary choices
- Clear framing, immediate feedback
- Stay on main path
- Shorter descriptions

**Low Capacity**:
- Yes/no only
- "Does this feel right?"
- Offer to summarize and rest
- No complex choices

### 10.4 Capacity Detection

```json
"capacity": {
  "current": "high",
  "schedule": {
    "after_20:00": "medium",
    "after_22:00": "low"
  },
  "override_until": null
}
```

Time-based scheduling is the strongest signal—it's a pre-commitment from high-capacity self to low-capacity self, requiring no detection.

---

## Part XI: Framing and Adaptation

### 11.1 The Framing Dial

**Pure Game**: "Ancient runes line the walls. The air hums with latent energy."
- Full fantasy framing
- Most engaging but potentially feels silly for real work

**Pure Work**: "The OTP elimination function returns a soft score instead of a hard gate."
- No framing, direct technical content
- Most efficient but loses engagement magic

**Adaptive Hybrid**: Game vocabulary for navigation, work vocabulary for content
- "You stand at the CONSTRAINT_FORGE" (game framing)
- "The elimination logic here treats zeros as scores" (work content)

### 11.2 Recommended Approach

**Locations are metaphorical. Discoveries are literal. The compass is mechanical.**

This allows grounded work while maintaining the spatial/narrative structure that sustains engagement.

The metaphor provides:
- Sense of place and progress
- Natural vocabulary for navigation
- Emotional texture

The literalism provides:
- Actual useful information
- Verifiable discoveries
- Real problem-solving

---

## Part XII: Implementation

### 12.1 File Locations

- Skill definition: `~/.claude/skills/quest/Skill.md`
- Active quest pointer: `~/.claude/quest/active.json`
- Compass archive: `~/.claude/quest/compasses/`
- World schemas: `~/.claude/quest/worlds/`
- Cassette library: `~/.claude/quest/cassettes/`

### 12.2 Trigger Commands

- `/quest` - Continue current quest or show status
- `/quest forge [name]` - Create new compass
- `/quest list` - Show saved compasses
- `/quest use <name>` - Load a saved compass
- `/quest check` - Quick alignment probe
- `/quest review` - Review discoveries
- `/quest campfire` - Force a checkpoint
- `/quest rest` - Graceful exit with summary
- `/quest archive` - Save and clear active state

### 12.3 Quest Modes

**1. Simple Compass** (no world)
- Just forge a compass, explore freely
- Good for work/architecture without hidden structure

**2. Pre-Authored World** (`--world <id>`)
- Load curated world schema
- Best for polished experiences

**3. Generated World** (`--generate`)
- Interview → cassette selection → world assembly
- Maximum variety

**4. Debugging Mode** (`--debug`)
- Genuine collaborative discovery
- Hypotheses form and get tested
- "Twist" is actual diagnosis

---

## Part XIII: Open Questions

### 13.1 Twist Detection

Kishōtenketsu requires a "ten" (twist) moment. How do we detect when discoveries have accumulated enough for recontextualization?

Possible signals:
- Discovery count threshold
- Tension accumulation
- Explicit user signal
- Turn-based pacing

### 13.2 Branch Reconvergence

Non-linear narrative requires branches that reconverge meaningfully. The compass provides partial answer—all paths must respect true_north. But within that constraint, how do we manage narrative coherence?

### 13.3 Multi-Session Continuity

State persists in JSON, but how do we handle:
- Returning after days/weeks
- Context that's no longer relevant
- Discoveries that have been superseded

Possible approach: session summaries, discovery pruning, compass re-forging for major pivots.

### 13.4 Collaborative Compass Forging

Current design assumes compass is forged solo. But the richest compasses might emerge from dialogue—user and Claude co-creating the throughline.

---

## Conclusion

The Quest skill emerges from a specific problem—maintaining productive collaboration across cognitive state transitions—but the solution has broad applicability.

**The core insight**: A well-designed text adventure and a well-designed debugging system are structurally identical. Both require frozen intent, meaningful choice, accumulated progress, knowledge asymmetry, and adaptive scaffolding.

**The theoretical contribution**: LLMs are plausibility engines, not truth engines. In domains where plausibility IS the goal—fiction, exploration, hypothesis generation—hallucination becomes the generative feature rather than the failure mode. Quest provides the constraint architecture that channels hallucination into meaningful generation.

**The practical contribution**: By building a text-adventure game that's also an architectural alignment tool, we create something that:
- Works for serious technical work
- Works for pure play
- Maintains engagement when capacity is limited
- Preserves intent across state transitions
- Provides visible progress
- Respects the user's autonomy while providing structure

The compass is the key innovation—a frozen record of high-capacity intent that guides low-capacity navigation. It's simultaneously a game mechanic, an alignment anchor, a narrative device, and a trust mechanism.

The rest is just making it fun to use.

---

*Document created: January 2026*
*Status: Theoretical framework with working implementation*

## Related Concepts

- [[Quest Skill Theory]] — Cognitive prosthesis theory
- [[Constrained Hallucination]] — LLMs as plausibility engines
- [[Progressive Revelation]] — Sequential information disclosure
