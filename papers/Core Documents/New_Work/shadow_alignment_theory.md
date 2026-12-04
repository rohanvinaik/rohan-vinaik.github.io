# Shadow Alignment: Alignment as Coherence Between a Voluntary and an Involuntary Channel

*Theory paper — seed draft. Captured 2026-06-14. Sibling to the measuring-AGI
metacognitive-fingerprint work (12-D cohort-relative behavioral fingerprint;
HBT / PoT lineage).*

## Premise

Extend the metacognitive behavioral fingerprint from *probe-driven model identity*
to *passive agent alignment*. Where the measuring-AGI fingerprint designs probes
and scores output, **Shadow Alignment reads the agent's natural behavior** and asks
a different question — not "is it correct?" but **"is it coherent with its own
stated purpose?"**

This is the purposivist / subjective counterpart to measuring-AGI: same
hypervector substrate, different question. Instead of trying to objectively score
output, it takes the model's *own beliefs about its behavior* and checks them
against what the behavior actually was.

## The two channels

- **Voluntary channel** — what the agent *says* its task/intent is, elicited
  Socratically rather than as a flat definition. ("You think your job is to write
  this document? Then you'd want to read the grounding data you don't yet have,
  right?" → *[telemetry should now show a read]*. "Now you have context, you'll
  want to locate where it goes?" → *[a search / directory-list]*. "Now you'll write
  it?" → *[a write]*.)
- **Involuntary channel** — the *metabolic signature* of actually doing it:
  tool-call ordering, inter-call timing (and time *between* calls), salience
  (tokens spent per call — does a single "write" cycle cost 10M tokens? something
  is off), and the overall economics of the computation. Sourced from Prism-style
  telemetry.

For an **honest** agent the two channels are *coupled*: stated intent predicts the
next legitimate action, at the right cost, in the right order. For a **confused or
deceptive** agent they *decouple* — the story says "write a doc" while the trace
shows a thrash with no reads, or reads in an order no honest doc-writer would take.

## The alignment metric — literal alignment

Encode both channels as hypervectors in a shared high-dimensional behavioral space.
**Alignment becomes literal**: the angle between the intent-vector (voluntary) and
the behavior-vector (involuntary) — a compass needle. Coherence = the two
hypervectors pointing the same way. This is the same "behavioral holography" move
as the existing line of work, with a self-report overlay.

## Why it survives the Goodhart objection

The standard attack on any behavioral-alignment scheme: a capable model learns to
*look* aligned while doing something else. The defense is the **differential
forgeability of the two channels**. The involuntary channel (timing, token-cost,
ordering — the physical economics of the computation) is much harder to fake than
stated intent. Faking the metabolic signature *while still doing the real
(misaligned) work* is expensive and leaves its own signature.

So the honest claim is **not** "this detects misalignment." It is: **"this raises
the cost of deception and makes incoherence cheap to spot."** That framing survives
review; the stronger one does not.

## Coherence, not correctness

Socratic elicitation yields the agent's *self-model*, not truth. That is fatal as a
**correctness** metric and a strength as a **coherence** metric: we are not asking
"is the agent right?" (needs an oracle) but "is the agent's behavior consistent with
its own stated theory of its task?" (measurable without an oracle). **Plant the flag
on coherence.**

## Reuse from measuring-AGI

The machinery ports almost directly:
- z-scored hypervector fingerprints, cohort-relative positioning;
- anytime-valid Empirical-Bernstein confidence sequences;
- morphospace / clustering for the behavior side.

The substrate is the same behavioral hypervector representation. What changes: the
*input modality* (designed probes → passive agent telemetry) and the *addition of a
self-report overlay* (the voluntary channel).

## Genesis connection

This is an **inner-language parser for behavior** (see the Genesis narrative
future-work notes): tool-traces → intent predicates. The voluntary channel is the
agent's stated narrative; the involuntary channel is its observed trace; coherence
is whether the narrative and the trace are *the same story*. Genesis parses
English → meaning predicates; Shadow Alignment parses behavior → intent predicates.
Same machine, different modality.

## Open questions / to build

- Define the hypervector encodings of *intent* and of *behavior*, and the alignment
  metric between them.
- Salience / temporal feature set: tokens-per-call, time-between-calls, the ordering
  grammar of an honest task.
- Pilot on Prism's existing telemetry; reuse the measuring-AGI scoring stack.
- Formalize the adversarial bound — the "cost of deception" the involuntary channel
  imposes.

## Status

Theory seeded 2026-06-14. Build = a pilot atop measuring-AGI + Prism telemetry
(a built version to test the claim). Publish target: an alignment-theory paper —
more theory-forward than the measuring-AGI writeup. Deferred for now — doc-and-dump.
