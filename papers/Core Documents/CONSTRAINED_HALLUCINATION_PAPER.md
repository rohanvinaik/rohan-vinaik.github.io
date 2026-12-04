---
tags: [paper, reference]
type: reference
stream: meaning-interface
concepts: [Constrained Hallucination, Quest Skill Theory, Phenomenology of Alignment]
---

# Constrained Hallucination: Toward a Correct Theory of Large Language Model Application

## Leveraging Confabulation for Narrative Generation, Cognitive Accessibility, and Collaborative Exploration

**January 2026**

---

## Abstract

Large Language Models are fundamentally *plausibility engines*, not truth engines. The field has largely treated this as a defect to be mitigated through grounding, retrieval augmentation, and verification chains. This paper argues the opposite: hallucination is the core capability, and we have been systematically misapplying LLMs to domains that punish their natural behavior.

We present a theoretical framework—**Constrained Hallucination**—that harnesses confabulation as a feature by (1) providing hidden structural constraints that focus generative output, and (2) using human input as a reality-collapse mechanism that converts plausible possibilities into canonical truth. The framework emerges from a specific accessibility problem—maintaining productive human-AI collaboration across dramatic cognitive state transitions—but generalizes to narrative generation, system debugging, and alignment verification.

The key insight is that LLM "creativity" is actually constraint satisfaction within hidden structure. When the constraints encode narrative rules rather than factual accuracy, the same generative tendency that produces hallucination produces compelling, coherent storytelling. User choices then collapse the possibility space into accumulated meaning.

We instantiate this theory in a text-adventure system called Quest, which serves simultaneously as an engagement game, an alignment anchor, and a cognitive prosthesis. The architecture reveals a deep structural isomorphism between narrative coherence and debugging coherence, suggesting that the same system can produce satisfying stories and useful diagnoses.

---

## 1. Introduction

### 1.1 The Fundamental Mischaracterization

The dominant framing of Large Language Models positions hallucination as a bug—an unfortunate tendency to generate confident-sounding falsehoods that must be suppressed through increasingly sophisticated interventions. Retrieval-Augmented Generation, chain-of-thought verification, constitutional AI, and human feedback loops all attempt to constrain LLMs toward factual accuracy.

This paper proposes an alternative framing: **LLMs are plausibility engines, not truth engines.** Their fundamental operation is generating content that *sounds right given the context*. When we demand factual accuracy, "sounds right" frequently diverges from "is right," producing the phenomenon we call hallucination. But when the domain *is* plausibility—when the task is generating content that is narratively consistent, emotionally resonant, or structurally coherent rather than factually accurate—the same tendency becomes a powerful generative capability.

The question is not "how do we stop LLMs from hallucinating?" but "what domains reward plausibility over truth, and how do we properly constrain the generation?"

### 1.2 The Originating Problem

This theoretical framework emerged from a specific, concrete problem. A user with severe ADHD experiences dramatic cognitive capacity changes throughout the day, correlated with medication cycles:

**High-capacity state** (medicated):
- Designs complex systems with architectural coherence
- Engages in rich, collaborative dialogue
- Catches and corrects LLM drift immediately
- Maintains context across long sessions

**Low-capacity state** (unmedicated):
- Cannot reliably compose full sentences
- Cannot hold conceptual frameworks for dynamic discussion
- Literally cannot understand their own prior work
- Cannot guide an LLM intelligently

This creates a fundamental problem: **the person who can design the system cannot operate it, and the person who must operate it cannot design it.**

### 1.3 The Formalization Paradox

Initial attempts to bridge this gap through detailed prompt engineering failed catastrophically. The pattern:

1. During high-capacity state, user creates detailed, systematic prompts
2. Prompts are designed to guide LLM work during low-capacity periods
3. LLM receives formalized prompts and shifts from "reasoning mode" to "execution mode"
4. Without collaborative pressure, LLM drifts, makes errors, compounds mistakes
5. User in low-capacity state cannot catch or correct drift
6. Damage accumulates until high-capacity user returns to find regression

The critical insight: **formalized prompts that could "be executed by a good parser" remove the collaborative engagement that makes LLM interaction effective.** The prompts worked *because of* the natural language fluidity, not despite it.

Observation confirmed this: Claude performs dramatically better when engaged conversationally, even by a cognitively depleted user, than when following detailed systematic instructions unsupervised.

### 1.4 The Design Challenge

The solution is not "better prompts for autonomous work" but "maintained engagement with reduced cognitive load." The system must:

- Maintain collaborative engagement (preserving LLM quality)
- Require minimal cognitive capacity to operate (accessibility)
- Preserve alignment with high-capacity intent (continuity)
- Be intrinsically engaging, not a chore (sustainability)

This set of requirements led to the Quest system—a text-adventure framework that harnesses constrained hallucination for narrative generation, cognitive accessibility, and collaborative exploration.

---

## 2. Theoretical Foundations

### 2.1 ELIZA and the Mirror Principle

Weizenbaum's ELIZA (1966) demonstrated that engagement does not require intelligence—it requires reflection. ELIZA held a mirror up to its users, reflecting their thoughts back to them. Users were fascinated to see aspects of themselves mirrored, engaging in "a kind of play"—not fooled, but fascinated.

ELIZA worked not because it was smart, but because it:
- Used Rogerian reflection (mirroring statements back as questions)
- Transformed limitations into apparent strengths (vagueness read as professional restraint)
- Used priority-weighted keywords to focus on emotionally significant topics
- Maintained conversational flow through fallback strategies

**Application**: A well-designed system should mirror the user's own thinking back to them. "You mentioned earlier that X felt suspicious" reflects their reasoning, inviting them to teach by correcting.

### 2.2 The Socratic Method

Socratic dialogue offers a model for productive engagement that positions the questioner as learner, not tester:

- **Productive discomfort, not intimidation**: Questions challenge but don't overwhelm
- **Feigned ignorance**: The questioner positions themselves as learning alongside
- **Midwifery**: Socrates described his method as helping ideas be born, not inserting them
- **Partners in search**: Explicitly framing interaction as collaborative discovery

**Application**: Position the system as learning, not testing. "I'm trying to understand how X works. Does it feel more like A or B?" The user teaches by correcting, maintaining agency while requiring minimal cognitive load.

### 2.3 ADHD and Gamification Research

Research on gamification for ADHD populations reveals design requirements:

- **Real-time feedback is crucial**: Instant reinforcement maintains engagement
- **Moderate challenge level**: Not too easy (boring), not too hard (overwhelming)
- **Visible progression**: Seeing improvement in real-time enhances self-efficacy
- **Rejection Sensitive Dysphoria (RSD)**: Reframing failures as useful information is critical
- **Storyline with empathetic character**: Fantasy themes and narrative framing help engagement
- **Autonomy matters**: Sense of genuine choice, not railroading

**Application**: Every choice should feel meaningful. No "wrong" answers—every path reveals something useful. Progress must be visible through accumulated discoveries.

### 2.4 "One More Turn" Mechanics

Analysis of addictive game loops reveals a fundamental structure: **Activity → Reward → Reveal**.

The "turducken structure" wraps micro-experiences in progression in narrative. Every turn is a complete mini-loop—you always achieve something. The key is "selling promises": the game tells you something interesting will happen, creating the pull for continuation.

Critical distinction: "One more turn" can be empty compulsion (TikTok scrolling) or meaningful engagement (Civilization). The difference is whether loops are "enablers of richness" or just manipulation.

**Application**: Each turn must close something (reward) and open something (promise). Discoveries are the reward; hints about what's next are the promise.

### 2.5 Scaffolding Theory

Educational scaffolding research distinguishes soft scaffolding (adapts in real-time) from hard scaffolding (pre-planned support). The key concept is "fading"—reducing support as capacity increases.

**Our requirement is the inverse**: increasing support as capacity decreases. When medication wears off, cognitive capacity drops, the Zone of Proximal Development shrinks, and scaffolding must tighten accordingly.

**Application**: Implement inverse scaffolding. High capacity gets open-ended questions and nuanced options. Low capacity gets binary choices and "does this feel right?" Capacity can be scheduled (time-based pre-commitment from high-capacity self) or detected (response latency, response length, explicit signals).

### 2.6 The Borretti Insight

Fernando Borretti's experiments (2024) with Claude playing the text adventure *Anchorhead* revealed critical failure patterns:

**With full context**: Claude solved puzzles effectively but hit 40,000+ tokens by turn 350—unsustainable.

**With limited context + memory tools**: Claude lost track of objectives, moved in circles, fixated on dead ends. Claude never spontaneously pruned memories—only accumulated. Required ~250 turns versus ~100 for the same puzzles.

Borretti proposed domain-specific memory structures, automatic geographic mapping, and explicit structure matching the problem domain.

**The Inversion**: Borretti focused on making Claude a better autonomous player. We invert this: what if the human does what Claude is bad at (holding objectives, pruning, redirecting), and Claude does what Claude is good at (generating plausible content, maintaining narrative coherence, providing choices)?

| Borretti's Problem | Our Reframe |
|-------------------|-------------|
| Claude loses track of objectives | User holds objectives (compass) |
| Claude fixates on dead ends | User redirects (choices) |
| Claude never prunes memory | User consolidates (rest action) |
| Memory tool wrong shape | Shape tool for engagement, not autonomy |

**We're not building Claude as gamer—we're building Claude as game board.**

---

## 3. Core Theory: Constrained Hallucination

### 3.1 The Plausibility Engine

An LLM's fundamental operation is generating tokens that are probable given context. This is neither "understanding" nor "reasoning" in human senses—it is sophisticated pattern matching that produces content fitting the statistical landscape of its training data.

When we ask for facts, this produces hallucination: content that *sounds* factual but isn't. When we ask for fiction, this produces narrative: content that *sounds* like story and is. The mechanism is identical; only the evaluation criteria differ.

The insight: **hallucination is not a malfunction. It is the core capability, misapplied.**

### 3.2 Constraints as Focusing Lens

Unconstrained generation produces generic, drifting content. Constraints focus the generative beam:

- **Factual constraints** demand correspondence with external reality (often fails)
- **Structural constraints** demand internal consistency (often succeeds)
- **Narrative constraints** demand coherence with story logic (naturally aligned with LLM capabilities)

The same LLM that struggles to report accurate stock prices can maintain perfect narrative consistency across a 50-turn text adventure, because the latter requires only internal coherence, not external correspondence.

### 3.3 User Choice as Reality Collapse

Consider a narrative possibility space: the LLM can generate many plausible continuations. Before the user chooses, all are equally "real" within the fiction. The user's choice collapses this superposition into a single canonical state, which then constrains future generation.

This is the mechanism:

```
HIDDEN CONSTRAINTS (rules the LLM knows, user doesn't)
           ↓
LLM generates plausible content within constraints
           ↓
USER CHOICE collapses possibilities → becomes canonical
           ↓
Accumulated choices = emergent "truth" of the narrative
```

The LLM doesn't need to "know" the whole story. It generates locally consistent content respecting hidden constraints. The user's engagement converts chaos into meaning. The LLM provides raw material; the user provides selection pressure.

### 3.4 The Knowledge Asymmetry Engine

Consider a narrative twist: *"Elara wasn't mapping geography. She was mapping a boundary."*

This works because of knowledge asymmetry:
- The LLM knows the secret (the boundary exists, Elara's true purpose)
- The player doesn't know yet
- Every interaction is shaped by this hidden knowledge
- The "reveal" feels creative and elegant

But the LLM isn't being creative—it's being **constrained by knowledge the player lacks**. The appearance of creativity emerges from the gap between what is known and what is revealed.

This is the engine: **hidden structure that shapes visible choices**.

### 3.5 Inverted Dramatic Irony

In Greek tragedy, the audience knows what will happen—Oedipus will discover the truth, Antigone will die. The characters don't know, but we do. This knowledge asymmetry creates pathos, inevitability, and passive witness.

Quest inverts this structure. The system knows the hidden structure; the player doesn't. But instead of inevitability, we create:
- **Agency**: Player feels their choices matter
- **Activity**: Player drives the exploration
- **Logos-driven resolution**: Discovery feels earned through reasoning

| Greek Tragedy | Quest |
|--------------|-------|
| Audience knows, characters don't | System knows, player doesn't |
| Creates pathos, inevitability | Creates agency, discovery |
| Player is passive witness | Player is active agent |
| Fate-driven | Logos-driven |
| "This was always going to happen" | "I figured this out" |

### 3.6 The Minimal Context Principle

The deepest insight: **a tiny bit of hidden context creates vast output differences**.

The LLM's apparent intelligence, creativity, and narrative elegance all emerge from:
1. A small secret it knows
2. Consistent application of that secret
3. The user not knowing the secret

This is computationally cheap but experientially rich. No massive training, no complex reasoning—just asymmetric information consistently applied.

---

## 4. The Alignment Compass

### 4.1 Frozen Intent Prevents Drift

The Alignment Compass is a mechanism for preserving high-capacity intent across low-capacity operation. The core principle: **once forged, the compass cannot be modified during execution.**

This serves multiple functions:
- **Drift Detection**: Actions compared against the goal vector
- **Scope Control**: Constraints define what must NOT happen (inviolable)
- **Success Verification**: Objective targets that can be checked
- **Auditability**: Clear record of what was originally intended
- **Trust Mechanism**: Low-capacity self trusts high-capacity self's compass

### 4.2 Compass Structure

```json
{
  "compass_id": "quest-20260123",
  "created_at": "2026-01-23T09:00:00",
  "frozen": true,

  "true_north": "The goal in one sentence",

  "toward": [
    "qualities that indicate progress",
    "things we want more of"
  ],

  "away": [
    "anti-patterns to avoid",
    "things we want less of"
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

The compass is forged during high-capacity state through structured interview. Once frozen, it guides all subsequent navigation but cannot be altered by low-capacity state decisions.

### 4.3 Compass as Game Mechanic

The compass becomes a literal navigation tool in the text-adventure framing:
- **Glows** when choices align with true_north
- **Dims** when drifting from toward-poles
- **Spins wildly** when approaching forbidden territory
- **Pulses** when near success criteria

"Your compass points steadily toward 'theory alignment.' Does this still feel true?"

This makes the alignment mechanism visible and tangible, part of the experience rather than hidden infrastructure.

### 4.4 The Compass IS Narrative Architecture

Both alignment systems and narrative games need:
- A throughline (goal/theme) that persists across choices
- Genuine branching that converges on meaningful outcomes
- Constraints that create tension rather than limitation
- Collaborative world-building

The compass provides all of these. It is simultaneously:
- A game mechanic (navigation tool)
- An alignment anchor (drift detection)
- A narrative device (throughline)
- A trust mechanism (constraints are inviolable)
- An accessibility tool (frozen high-capacity intent)

---

## 5. Narrative Structure

### 5.1 Kishōtenketsu: The Four-Act Structure

The Japanese/Chinese kishōtenketsu structure maps beautifully to exploration and diagnosis:

1. **Ki (起)**: Introduction—establish the situation
2. **Shō (承)**: Development—follow the thread, gather evidence
3. **Ten (転)**: Twist—something recontextualizes everything
4. **Ketsu (結)**: Reconciliation—integrate the new understanding

Unlike Western three-act structure, **the twist doesn't require conflict—it requires recontextualization.** This is exactly what happens in debugging: you think you understand the problem, you investigate, something reframes everything ("Oh, it's not OTP—it's that constraints are AVERAGING"), you integrate and the system makes new sense.

### 5.2 Propp's Morphology and Story Grammar

Vladimir Propp analyzed Russian folktales and found 31 narrative functions that appear in order when present. Not all functions appear, but they maintain sequence when they do.

This is a grammar of story—a structural skeleton that enables infinite variation while maintaining recognizability. Quest uses a similar grammar: discoveries accumulate, tension builds, the twist emerges from accumulated evidence, resolution follows.

### 5.3 Winston's Story Understanding

Patrick Winston's work on computational story understanding identified that intelligence IS story understanding—the ability to connect events into meaningful sequences with causal and intentional relations.

Quest leverages this: even technical debugging becomes a story with antagonist (the bug), rising action (each diagnostic step), crisis (hitting a blocker), and resolution (the system learns).

---

## 6. System Architecture

### 6.1 The World Schema

The knowledge asymmetry engine requires a place to store the LLM's secret knowledge. The World Schema defines:

- **Secret truth**: The core revelation the player will eventually discover
- **Locations**: Where the player can go, with connections and requirements
- **Discovery seeds**: Pre-authored content to surface, with foreshadowing
- **Twist conditions**: When and how to trigger recontextualization
- **Endings**: Valid conclusions that respect the compass

### 6.2 The Constrained Revelation Engine

The architecture makes apparent creativity actually be constrained selection:

| Player Experience | Actual Mechanism |
|------------------|------------------|
| "The LLM is inventing story" | LLM selects from discovery_seeds |
| "Clever foreshadowing" | LLM surfaces pre-authored foreshadowing |
| "Surprising twist" | LLM delivers revelation_text when conditions met |
| "Meaningful endings" | LLM offers pre-validated endings |

But it *feels* like emergent storytelling because:
- The player doesn't see the structure
- Discoveries feel earned (they chose to investigate)
- Foreshadowing creates "aha" moments in retrospect
- The twist recontextualizes their entire journey
- Endings feel like genuine choices with weight

### 6.3 The Game Loop

**Describe → Choose → Reveal → Hint**

Each turn takes approximately 30 seconds:
1. **Describe** (2-3 sentences): Paint the current situation
2. **Choose** (2-4 options): Present meaningful alternatives
3. **Reveal** (1-2 sentences): What happened, what was learned
4. **Hint** (1 sentence): What interesting thing lies ahead

Permanent actions always available:
- **Consult compass**: "Does true north still feel right?"
- **Review discoveries**: "What have I learned?"
- **Teach me**: "I want to explain something" (reverse flow)
- **Rest and reflect**: "I need to stop" (graceful exit with summary)

### 6.4 Inverse Scaffolding

**High Capacity**: Open-ended questions, multiple options with nuanced trade-offs, tangent exploration encouraged, "teach me" mode available.

**Medium Capacity**: Binary or ternary choices, clear framing, immediate feedback, shorter descriptions, stay on main path.

**Low Capacity**: Yes/no only, "does this feel right?", offer to summarize and rest, no complex choices.

Capacity detection uses time-based scheduling (pre-commitment from high-capacity self), response latency, response length, and explicit signals ("I'm tired").

### 6.5 The Cassette System

For the World Schema to work, someone must author the hidden structure. But if the user authors it, they know the secret. The cassette system solves this through modular components:

| Cassette Type | What It Defines | Examples |
|--------------|-----------------|----------|
| Setting | Physical world, tone, aesthetics | Ancient ruins, Cyberpunk city, Haunted manor |
| Role | Who the player is | Explorer, Detective, Amnesiac, Heir |
| Atmosphere | Emotional register | Ominous, Whimsical, Melancholic, Tense |
| Secret Pattern | Type of hidden truth | Identity, Betrayal, Inversion, Meta-creation |
| Twist Mechanic | How revelation works | Gradual, Shattering, Player-triggered |

**Secret Pattern Library** (examples):

*Identity Patterns*: "You are the threat," "You are not who you think," "You already died," "You are the test"

*Relationship Patterns*: "The mentor is the villain," "The scary things are helpers," "The enemy is yourself," "Everyone knows but you"

*Reality Patterns*: "The map creates reality," "Time is looping," "It's all a story," "The rules just changed"

*Purpose Patterns*: "The quest is the test," "You were sent to fail," "The treasure is the journey," "Completion is destruction"

**Combinatorial Power**: Same overt structure + different secret pattern = wildly different story. The LLM doesn't need creativity—it needs to consistently apply the secret pattern. The apparent creativity emerges from the player not knowing which pattern is active.

---

## 7. Applications

### 7.1 Pure Narrative Mode

```json
{
  "true_north": "Uncover the builders' secrets",
  "toward": ["knowledge", "understanding", "connection to the past"],
  "away": ["destruction", "greed", "disturbing the sealed"],
  "forbidden": ["take artifacts for personal gain"],
  "success_looks_like": ["understand why the builders left", "find the central chamber"]
}
```

The LLM knows the secret truth (e.g., the builders didn't leave—they transformed). Every interaction respects this hidden knowledge. The player experiences discovery and revelation.

### 7.2 Architecture/Debugging Mode

```json
{
  "true_north": "Understand why multi-step composition fails",
  "toward": ["theory alignment", "working code", "clear diagnosis"],
  "away": ["implementation hacks", "broken tests", "scope creep"],
  "forbidden": ["modify code without approval", "change documentation"],
  "success_looks_like": ["identified top 3 blockers", "evidence for each"]
}
```

Locations map to system components (CONSTRAINT_FORGE → constraint_ledger.py). The "secret" is the actual bug architecture. The "twist" is the diagnosis—the moment symptoms cohere into understanding.

### 7.3 Discovery Mode (Unknown Secret)

For genuine debugging where the answer is unknown:

```json
{
  "mode": "discovery",
  "hypotheses": {
    "active": [
      {"id": "otp_soft_scoring", "description": "OTP treats zeros as low scores", "confidence": 0.0},
      {"id": "constraint_averaging", "description": "Constraints are averaged not intersected", "confidence": 0.0}
    ]
  }
}
```

Evidence accumulates, hypotheses gain/lose confidence, the twist emerges organically. The LLM doesn't know the answer—it's genuinely exploring alongside the user. This makes debugging quests actually useful for debugging, not just entertaining framings.

### 7.4 The Structural Isomorphism

| Narrative Quest | Debugging Quest |
|----------------|-----------------|
| secret_truth | The actual bug/architecture |
| locations | System components to investigate |
| discovery_seeds | Symptoms and evidence to find |
| foreshadowing | Hints that make sense after diagnosis |
| twist | Moment symptoms cohere into diagnosis |
| endings | Valid fixes that respect constraints |

**A well-designed Quest compass for exploring a fantasy world and a well-designed Quest compass for debugging a system are structurally identical.** The constraints that make one work make the other work. Testing the game tests the debugger.

---

## 8. Discussion

### 8.1 Implications for LLM Application Theory

The Constrained Hallucination framework suggests a reorientation of how we think about LLM capabilities:

**Current framing**: LLMs are flawed reasoners that must be corrected, grounded, and verified.

**Alternative framing**: LLMs are plausibility engines that excel when plausibility is the goal.

This doesn't mean abandoning factual applications—it means recognizing that different tasks require different relationships to the generative mechanism. Tasks requiring external correspondence (fact retrieval, calculation, current events) will always fight the LLM's nature. Tasks requiring internal coherence (narrative, exploration, hypothesis generation) align with it.

### 8.2 The Engagement-Alignment Connection

The framework reveals an unexpected connection: **engagement systems and alignment systems share architecture.** Both need:
- Frozen intent that persists across interactions
- Meaningful choice within constraints
- Accumulated progress toward goals
- Adaptive scaffolding for varying capacity

This suggests that making AI systems engaging and making them aligned may not be separate problems. A system that maintains engagement through meaningful choice and visible progress is also a system that maintains alignment through constraint checking and goal preservation.

### 8.3 Accessibility as Design Principle

The originating problem—cognitive accessibility across state transitions—turns out to be a powerful design constraint. Building for variable capacity forces:
- Simplification of interaction patterns
- Explicit state management
- Clear progress indication
- Graceful degradation

These are good design principles regardless of accessibility needs. The Quest system works better for everyone because it was designed to work for someone at their worst.

### 8.4 Limitations and Open Questions

**Twist Detection**: How do we detect when discoveries have accumulated enough for recontextualization? Current approaches use thresholds, tension accumulation, and explicit signals, but this remains underspecified.

**Branch Reconvergence**: Non-linear narrative requires branches that reconverge meaningfully. The compass provides partial constraint, but coherence management across branching paths needs further development.

**Multi-Session Continuity**: State persists, but handling returns after days/weeks, context that's no longer relevant, and discoveries that have been superseded requires session summaries and intelligent pruning.

**The Creativity Question**: Is "constrained selection from pre-authored components" genuinely creative? The user experiences it as creative, which may be what matters. But the philosophical status of this creativity remains ambiguous.

---

## 9. Conclusion

Large Language Models are plausibility engines that we have been systematically misapplying to truth-requiring domains. The phenomenon we call "hallucination" is not a bug but the core capability—generative confabulation that produces content fitting contextual constraints.

The Constrained Hallucination framework harnesses this capability by:
1. Providing hidden structural constraints that focus generation
2. Using human choice as a reality-collapse mechanism
3. Accumulating choices into emergent canonical truth
4. Leveraging knowledge asymmetry to create apparent creativity

The Quest system instantiates this theory as a text-adventure framework that serves simultaneously as:
- An engagement game (narrative generation)
- An alignment anchor (drift detection via frozen compass)
- A cognitive prosthesis (variable-capacity accessibility)
- A debugging tool (collaborative system exploration)

The deep insight is that these are not four separate applications but four views of the same underlying architecture. Engagement systems and alignment systems share structure. Narrative coherence and debugging coherence share structure. The constraints that make a satisfying story also make a useful diagnosis.

The compass—a frozen record of high-capacity intent that guides low-capacity navigation—is the key innovation. It is simultaneously game mechanic, alignment anchor, narrative throughline, trust mechanism, and accessibility tool.

The rest is just making it fun to use.

---

## References

Borretti, F. (2024). Claude plays text adventures. *Fernando Borretti's Blog*.

Propp, V. (1928). *Morphology of the Folktale*. University of Texas Press.

Weizenbaum, J. (1966). ELIZA—a computer program for the study of natural language communication between man and machine. *Communications of the ACM*, 9(1), 36-45.

Winston, P. H. (2011). The strong story hypothesis and the directed perception hypothesis. *AAAI Fall Symposium Series*.

---

*Document Status: Theoretical Framework*
*Next Step: Implementation and empirical validation*

## Related Concepts

- [[Constrained Hallucination]] — LLMs as plausibility engines
- [[Quest Skill Theory]] — Text-adventure cognitive prosthesis
- [[Progressive Revelation]] — Sequential information disclosure
