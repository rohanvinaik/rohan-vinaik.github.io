# Shadow MCPs: Capability as Composition, Not Monolith

*Position paper — seed draft. Captured 2026-06-14.*

## Thesis

The practical capability an MCP server (or skill, or agent tool) provides should
**emerge from the composition of small, single-purpose "platonic" tools** — not be
packed into a monolith. The "real" feature is the *shadow* several minimal tools
cast when used together; no single tool encodes it, and the composite is
materialized on demand rather than stored as a feature.

This inverts the prevailing pattern (ever-larger MCPs, ever-longer skills,
ever-fatter `CLAUDE.md`). The claim is that the prevailing pattern is not just
inelegant but **actively counterproductive on two independent axes** — context
economics and behavioral alignment — and that composition is the structurally
correct alternative.

## The argument has two legs

### 1. Architectural — anti-bloat (context economics)

Every additional tool, skill, or directive is a tax on the agent's attention: it
is undifferentiated surface the model must manually select among. Monolithic MCPs
flood the context with options that must be read, ranked, and chosen between
*before any work happens*. This is epistemically backwards — it forces the most
expensive component (model inference over a crowded context) to do the cheap
work of orientation.

Composition keeps each tool minimal and single-altitude. The capability is a
**function of joint use**, reconstructed when queried, not a feature carried in
every tool's surface area. You pay for the composite only when the pattern that
produces it actually occurs.

### 2. Behavioral — patterns beat directives (alignment economics)

Singular, context-free directives ("do X", "don't do Y") are among the *weakest*
levers on model behavior. They work mostly via recency bias and the literal-prompt
prioritization of the context window — a brittle, position-dependent effect that
decays as the window fills and the directive recedes. The tokens that say "do X"
are some of the worst tokens for actually guiding behavior over time.

What guides behavior durably is **long-running patterns and the model's own
inferred beliefs/priors**. A set of non-specific patterns — small tools whose
*joint use forms a behavioral grammar* — is therefore both:

- **token-efficient** (each tool is small; hard rules are minimal; no need to
  bloat MCPs/skills/`CLAUDE.md`), and
- **more durable** (it updates priors and self-beliefs rather than relying on a
  recency-weighted instruction that the model will discount as context grows).

The composite-of-patterns is a heavier, more persistent update to how the model
construes the task than any single directive can be. This is the alignment payoff:
guidance as grammar, not as a wall of instructions.

## Existence proof: the Shadow Trilogy

Built 2026-06-14. SetupAtlas / Prism / LintGate each remain small and
single-altitude (environment / operation / artifact). The "project fingerprint"
capability lives in **none** of them — it emerges when they are used together:
each writes its own layer to a shared file as a side effect of its normal run,
and the repo-aware tools surface the composite *in their own output*. The
fingerprint is the shadow the three cast. It **converges only when all three have
run** (a 1/3 → 2/3 → 3/3 progression), and the *cross-layer flags* (e.g. "dirty
tree atop N unresolved blockers", "redundant dependency sources") are emitted only
by the composite — no single tool can see them. No new tool, no new callable
surface, nothing for an agent to invoke by hand.

## Proposed design principles (best-practice)

1. **Platonic tools** — minimal, single-purpose, opinion-free, and *loud*
   (authoritatively declare ground truth; let the agent decide).
2. **Capability = composition** — the useful feature emerges from patterns of
   joint use, materialized on demand, not stored in any one tool.
3. **Patterns over directives** — encode guidance as long-running structure that
   updates priors, not as recency-weighted "do X / don't Y."
4. **Emergent surfacing in-channel** — the composite appears in the channel the
   agent already reasons over (tool output), not a separable hook. Non-actionable
   hook context is behaviorally discounted; tool-stream content is not.
5. **Convergence as meaning** — the composite gains meaning only when the
   constituent pattern is complete; partial states are honestly partial.

## Why it helps alignment / drift

Durable priors beat brittle directives; composition resists the monolith's
tendency to accrete contradictory rules; the agent is guided by a *grammar of use*
rather than a wall of instructions that compete for recency. The misalignment
surface shrinks because there is less context-free instruction to misweight.

## Open questions / to build & publish

- Formalize the "platonic tool" criteria (what makes a tool minimal-and-composable?).
- **Measure it**: does pattern-based guidance outperform directive-based guidance
  on drift/alignment over long sessions? Tie to Prism telemetry as the substrate.
- The deeper form: capability invoked by an activation *pattern* (functional
  invocation) rather than a keyword — the "Shadow MCP" research bet (see also
  `shadow_alignment_theory.md`).
- The economics argument: a budget/context-cost model for monolith vs. composition.

## Status

Position seeded 2026-06-14. Existence proof built (the Shadow Trilogy). Publish
target: a position / best-practice paper for MCP (and skill / agent-tool) design.
Deferred for now — doc-and-dump.
