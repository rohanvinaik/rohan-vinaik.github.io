---
tags: [paper, reference]
type: reference
stream: classical-ai
concepts: [Society of Mind, relational-ai]
---

# Distillation & Evolution Strategy: Relational AI Pipeline
## Version 2.0 — Enhanced with Outcome-Based Learning & Diversity Preservation

This document outlines the strategy for evolving the "Society of Mind" agents within the Relational AI system. It details the models currently in use, how to analyze their activity, and the workflow for using distillation to recursively improve them while preserving the architectural properties that make the system work.

---

## 1. Core Principles

### 1.1 Architecture vs. Grounding

The system has two distinct layers that must be understood separately:

| Layer | What It Is | How It Generalizes |
|-------|-----------|-------------------|
| **Architecture** | Collision dynamics, K-line attractors, interference zone targeting, Kuramoto synchronization | Domain-agnostic mathematics. These abstractions don't care about content. |
| **Grounding** | Real queries, real context, real outcomes, learned specialist combinations | Personal and contextual. This is what makes the system *useful* for a specific human. |

**Key Insight**: Training on personal data doesn't limit the architecture—it teaches the architecture how to produce useful interference for your cognitive patterns. The generalizability comes from the math; the usefulness comes from the grounding.

### 1.2 The Three Metrics That Matter

Every evolution cycle must track:

1. **Verification Rate** — Does it produce correct/useful outputs?
2. **Diversity Index** — Do specialists remain distinct?
3. **Synergy Score** — Is the resolution better than any individual agent's output?

If verification improves but diversity drops → you're collapsing into a single average identity.
If diversity is maintained but synergy drops → specialists are diverging into incoherence.
If all three improve or stay stable → the system is genuinely evolving.

---

## 2. Model Inventory & Roles

### 2.1 Active Specialists (Ollama-based)

| Agent ID | Model | Cognitive Role | Distinctiveness Pressure |
|----------|-------|----------------|-------------------------|
| `verifier_phi3_3.8b` | `phi3:3.8b` | **The Skeptic**. Verifies claims, checks consistency. | Push toward *more pedantic*, not less. |
| `transformer_deepseek-r1_7b` | `deepseek-r1:7b` | **The Lateral Thinker**. Connects disparate concepts. | Push toward *more abstract*, more metaphorical. |
| `sequencer_llama3.2_3b` | `llama3.2:3b` | **The Planner**. Orders steps, ensures causality. | Push toward *more rigid*, more procedural. |
| `math_deepseek` | `deepseek-math` | **The Calculator**. Precise numeric reasoning. | Push toward *more formal*, code-heavy. |
| `narrative_qwen_analyst` | `qwen2.5:7b` | **The Synthesizer**. Balances structure with insight. | Push toward *more integrative*, essayistic. |
| `narrative_creative` | `gemma2:9b` | **The Storyteller**. Narrative arc, emotional resonance. | Push toward *more expressive*, human-centric. |
| `narrative_deep_reasoner` | `deepseek-r1:8b` | **The Philosopher**. Deep reasoning chains. | Push toward *more Socratic*, more exhaustive. |

### 2.2 Infrastructure Models

- **Cognitive Primitives**:
  - `MiniLM`: Fast embedding for routing
  - `BART-MNLI`: Zero-shot intent classification
- **Resolution Engine**: Currently uses high-tier model for synthesis; future target for distillation.

---

## 3. Redefining Ground Truth

### 3.1 The Problem with Approval-Based Truth

Using a large model or manual approval to generate "ideal resolutions" risks teaching the system to mimic rather than reason. The system learns to produce outputs that *look right* rather than outputs that *are useful*.

### 3.2 Outcome-Based Truth

The real ground truth is **verified outcomes**:

| Signal Type | What It Means | How to Capture |
|-------------|---------------|----------------|
| **Action Success** | User acted on the suggestion and it worked | Explicit feedback, follow-up queries indicating success |
| **Reframing Adoption** | User said "oh, that's a better way to think about it" | Conversational markers, repeated use of suggested framing |
| **Correction Absence** | User didn't need to correct or clarify | Lack of "no, I meant..." or re-queries |
| **Task Completion** | The query led to a completed task | Integration with task/calendar systems |

### 3.3 K-Line Recording Enhancement

Current K-line records:
```python
{
    "query_vector": [...],
    "specialists": ["verifier", "transformer"],
    "verification_passed": True
}
```

Enhanced K-line should record:
```python
{
    "query_vector": [...],
    "specialists": ["verifier", "transformer"],
    "verification_passed": True,
    "outcome_signal": "action_success",  # NEW
    "user_adopted_framing": True,         # NEW
    "synergy_score": 0.73,                # NEW: Was resolution > individual outputs?
    "follow_up_required": False           # NEW: Did user need clarification?
}
```

---

## 4. Analyzing Agent Activity

### 4.1 Key Signals from ResonanceEngine

| Signal | Meaning | Action |
|--------|---------|--------|
| **High confidence, low diversity** | Agents are converging | Increase distinctiveness pressure in distillation |
| **Interference collision → successful outcome** | Architecture working as intended | Reinforce this specialist combination in K-lines |
| **Interference collision → poor outcome** | Wrong specialists for this topology | Weaken K-line, try different combinations |
| **Destructive collision** | Agents don't share grounding reality | Investigate which agent is miscalibrated |
| **Constructive collision** | Redundancy, low information gain | Consider specialist consolidation or role redefinition |

### 4.2 Synergy Detection

A collision produces **synergy** when:
```
Quality(Resolution) > max(Quality(Agent_i)) for all i
```

Measure this by:
1. Having each agent produce a standalone answer
2. Running the full collision → resolution pipeline
3. Evaluating both against outcome signal
4. If resolution outperforms best individual → synergy detected

Synergistic collisions are the highest-value training signal. They represent genuine emergent reasoning.

### 4.3 Diversity Tracking

Track `CosineDistance(Agent_i, Agent_j)` for all pairs over time:

```python
diversity_matrix[t] = {
    ("verifier", "transformer"): 0.73,
    ("verifier", "sequencer"): 0.68,
    # ...
}

# Alert if any pair drops below threshold
if any(d < 0.4 for d in diversity_matrix[t].values()):
    trigger_diversity_intervention()
```

Plot this over distillation cycles. Monotonic decrease = identity collapse.

---

## 5. Data Strategy

### 5.1 Real Data Sources

| Source | Role | Implementation |
|--------|------|----------------|
| **Claude conversation exports** | Training queries | High diversity, genuine cognitive challenges, reflects actual reasoning needs |
| **Calendar + location** | Passive layer grounding | Situatedness requires real context |
| **Personal writing (papers, notes)** | Specialist voice training | Teaches the system your framing patterns |
| **Interaction outcomes** | K-line reinforcement | "Did this resolution actually help?" is the real signal |
| **Challenge benchmark** | Overfitting detection | Synthetic problems to test general capability |

### 5.2 Challenge Benchmark (Overfitting Prevention)

Maintain a held-out suite of problems you *haven't* explicitly trained for:

1. **ARC-style novel reasoning** — Pattern recognition on unseen formats
2. **Philosophy/ethics edge cases** — Genuinely ambiguous situations
3. **Creative synthesis challenges** — "Explain X using metaphor Y"
4. **Multi-step inference** — Problems requiring 5+ reasoning steps
5. **Domain transfer** — Apply reasoning patterns to unfamiliar domains

**Protocol**: Test on benchmark quarterly. If general capability degrades while personal-use capability improves → overfitting detected. If both improve → architecture is genuinely learning.

### 5.3 Stretch Queries

Inject queries deliberately outside normal use patterns:
- Philosophy questions when you normally ask practical ones
- Mathematical puzzles when you normally ask verbal ones
- Creative writing prompts to exercise narrative specialists

**Purpose**: Prevent topology space collapse. Keep all specialist pathways exercised.

---

## 6. The Tinker Loop (Distillation Workflow)

### 6.1 Step 1: Generate Distillation Data

```bash
# Generate specialist-specific datasets from high-tier teacher
python -m src.distillation.tinker_integration \
    --role verifier \
    --teacher deepseek-r1:32b \
    --count 1000 \
    --out data/verifier_distill.jsonl
```

**Enhancement**: Filter for high-synergy examples:
```bash
python -m src.distillation.tinker_integration \
    --role verifier \
    --teacher deepseek-r1:32b \
    --count 1000 \
    --filter-synergy 0.6 \  # Only examples where synergy > 0.6
    --out data/verifier_distill_highsynergy.jsonl
```

### 6.2 Step 2: Fine-Tuning with Diversity Pressure

Standard loss:
```
Loss = TaskLoss
```

Enhanced loss with diversity pressure:
```
Loss = TaskLoss + λ * DiversityPenalty
```

Where `DiversityPenalty` fires if the specialist's outputs become too similar to other specialists:
```python
def diversity_penalty(specialist_output, other_outputs):
    similarities = [cosine_sim(specialist_output, o) for o in other_outputs]
    return max(0, max(similarities) - diversity_threshold)
```

### 6.3 Step 3: Modelfile Injection (Ollama)

```dockerfile
FROM phi3:3.8b
SYSTEM "You are the Verifier. You are pedantic, skeptical, and precise. You find errors others miss. You output ONLY JSON in the specified format."
PARAMETER temperature 0.1

# Few-shot examples emphasizing DISTINCTIVENESS
MESSAGE user "Verify: The sun rises in the west."
MESSAGE assistant "{\"verdict\": false, \"confidence\": 0.99, \"reasoning\": \"Astronomical fact: Earth's rotation causes apparent solar motion east-to-west, meaning sunrise occurs in the east.\"}"

MESSAGE user "Verify: All cats are mammals, Fluffy is a cat, therefore Fluffy is a mammal."
MESSAGE assistant "{\"verdict\": true, \"confidence\": 0.95, \"reasoning\": \"Valid syllogism. Major premise (all cats are mammals) + minor premise (Fluffy is a cat) → conclusion (Fluffy is a mammal) follows by modus ponens.\"}"
```

### 6.4 Step 4: K-Line Continuity on Agent Updates

When deploying `verifier_v2`, don't just prune old K-lines:

```python
def migrate_klines(old_agent_id, new_agent, sample_size=100):
    """Re-evaluate K-lines with new agent version."""
    old_klines = kline_recorder.get_klines_for_agent(old_agent_id)
    sample = random.sample(old_klines, min(sample_size, len(old_klines)))
    
    for kline in sample:
        # Re-run query through new agent combination
        new_result = pipeline.process(
            kline.query,
            force_specialists=[new_agent.agent_id] + kline.other_specialists
        )
        
        if new_result.synergy_score >= kline.synergy_score:
            # Transfer K-line to new agent
            kline.update_agent(old_agent_id, new_agent.agent_id)
            kline.strengthen(factor=1.1)
        else:
            # Mark for relearning
            kline.weaken(factor=0.5)
            kline.mark_for_relearning()
```

### 6.5 Step 5: Validation

After each evolution cycle, check:

| Metric | Target | Action if Failed |
|--------|--------|------------------|
| Verification Rate | ≥ previous | Rollback agent change |
| Diversity Index | ≥ 0.95 × previous | Increase diversity penalty in next distillation |
| Synergy Score | ≥ previous | Review distillation data quality |
| Challenge Benchmark | Stable ± 5% | Increase exploration rate, add stretch queries |

---

## 7. Exploration & Optionality Preservation

### 7.1 Exploration Rate

Maintain `exploration_rate=0.2` in routing. The system should periodically try novel specialist combinations even when K-lines suggest a known-good path.

```python
class AdaptiveRouter:
    def route(self, query_vector, ...):
        if random.random() < self.exploration_rate:
            # Try novel combination
            return self._explore_route(query_vector)
        else:
            # Use K-line recommendation
            return self._exploit_route(query_vector)
```

### 7.2 Periodic Diversity Audits

Monthly:
1. Compute full diversity matrix
2. Identify converging pairs (distance < 0.5)
3. For converging pairs, push distinctiveness in next distillation cycle
4. Log trends for long-term monitoring

### 7.3 Capability Expansion Protocol

When adding new specialist roles:
1. Define the cognitive role clearly (what does this agent do that others don't?)
2. Ensure initial training emphasizes *distinctiveness* from existing agents
3. Add to diversity tracking matrix
4. Run challenge benchmark before/after to measure capability change

---

## 8. GSE Enhancement Prerequisites

Before full evolution cycles, the GSE system should be enhanced to handle:

1. **Full sentence semantic architectures** — Current word-level encoding → sentence-level coherence
2. **Multi-sentence topologies** — Relationships between sentences in a paragraph
3. **Conversational dynamics** — Turn-taking, topic evolution, reference resolution
4. **Query complexity classification** — Route simple queries differently from complex ones

These enhancements will improve:
- K-line similarity matching (better topology signatures)
- Collision dynamics (richer interference patterns)
- Diversity measurement (more nuanced distance metrics)

---

## 9. Summary: The Evolution Cycle

```
┌─────────────────────────────────────────────────────────────┐
│                    EVOLUTION CYCLE                          │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  1. HARVEST                                                 │
│     - Run pipeline on real queries (Claude exports, etc.)  │
│     - Record outcomes (not just approvals)                 │
│     - Identify high-synergy collisions                     │
│                                                             │
│  2. MEASURE                                                 │
│     - Verification rate                                     │
│     - Diversity index                                       │
│     - Synergy score                                         │
│     - Challenge benchmark                                   │
│                                                             │
│  3. DISTILL                                                 │
│     - Generate training data (filter for synergy)          │
│     - Apply diversity penalty in loss function             │
│     - Push specialists toward MORE distinctiveness         │
│                                                             │
│  4. DEPLOY                                                  │
│     - Create new agent version                              │
│     - Migrate K-lines (re-evaluate, don't just prune)      │
│     - Validate against all metrics                         │
│                                                             │
│  5. MONITOR                                                 │
│     - Track diversity over time                             │
│     - Inject stretch queries                                │
│     - Maintain exploration rate                             │
│     - Quarterly challenge benchmark                         │
│                                                             │
│  [Repeat]                                                   │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

---

## 10. Anti-Patterns to Avoid

| Anti-Pattern | Why It's Bad | How to Detect |
|--------------|--------------|---------------|
| **Training only on "approved" outputs** | Teaches mimicry, not reasoning | Synergy scores plateau or drop |
| **Optimizing for unanimous agreement** | Kills the interference that produces creativity | Constructive collision rate → 100% |
| **Distilling all agents from same teacher** | Induces convergence to single voice | Diversity index drops monotonically |
| **Pruning K-lines on agent update** | Loses institutional memory | Performance dip after every update |
| **Training only on personal data** | Brittle to novel situations | Challenge benchmark degrades |
| **Ignoring exploration** | Lock-in to local optima | Same specialist combos every time |

---

*Document Version 2.0 — December 2025*
*Enhanced with outcome-based learning, diversity preservation, and optionality maintenance*

## Related Concepts

- [[Society of Mind]] — Multi-agent cognitive architecture
- [[relational-ai]] — Relational AI system
