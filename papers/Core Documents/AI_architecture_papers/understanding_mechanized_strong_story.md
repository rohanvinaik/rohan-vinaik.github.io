---
tags: [paper, genesis, strong-story-hypothesis, classical-ai, narrative, janus]
type: paper
stream: classical-ai
concepts: [Strong Story Hypothesis, Inner Language, Directed Perception, elaboration graph, version-space generalization, defeasible reasoning, narrative understanding, Janus two-faced architecture]
status: draft
---

# Understanding, Mechanized: Reviving and Extending Winston's Strong Story Hypothesis

**Abstract.** Patrick Winston argued, across the last decade of his work, that the
faculty separating human cognition from that of every other animal is the ability to
tell, understand, and recombine *stories*, and that this faculty rests on an *inner
language* older than speech. The position was never refuted; it was set aside as the
field turned to statistical learning. This paper reports a working system — Genesis,
a story-understanding engine of Winston's own design, its dead English front-end
replaced by a deterministic semantic compiler (GSE) — and uses it to argue, with
literal execution traces, that Winston was right. We organize the argument in three
explicit tiers. **Tier I** states each load-bearing claim of Winston's thesis and
discharges it against a trace from the running engine. **Tier II** takes the two
shortcomings Winston himself named — that Genesis understood only elementary language,
and that it grew only by "more teaching" — and shows each closed by a concrete
mechanism, one of them by Winston's *own* 1970 theory of learning. **Tier III** sets
out the capabilities the running engine has that neither classical Genesis *nor* a
modern language model possesses: cross-applicable "Platonic" rules, defeasible
revision with learned exceptions, induction validated against the story's own
coherence, a Socratic mode in which a question writes a rule, and a two-faced
("Janus") organization that turns the same comparator into an alignment instrument.
Along the way we dismantle the oldest objection to symbolic AI — that it is "too
brittle to work" — with three structural mechanisms, each demonstrated, not promised.

---

## 1. Two cultures, and an abandoned wager

There are two ways to make a machine that behaves intelligently with language. The
first, dominant today, models the *surface*: it estimates, over an enormous corpus,
which symbols tend to follow which, and samples fluent continuations from that
estimate. The second, older and presently unfashionable, models the *situation*: it
builds an explicit, manipulable representation of the events a text describes — who
did what to whom, why, with what consequence — and reasons over that representation.
The first culture produces systems astonishing at *producing language that looks like
understanding*. The second aspired to produce understanding itself, and was widely
judged to have failed.

Patrick Winston spent his last years insisting that the second culture gave up too
early, and on the wrong layer. His claim was not that symbolic rules over hand-built
ontologies would, with enough engineering, finally scale. It was deeper: that
intelligence of the human kind is *organized around narrative*, and that a system
built on the right narrative substrate would exhibit the signatures of genuine
understanding — explanation, prediction, the recognition of abstract structure,
transfer across domains, the revision of belief — for structural reasons, not as
emergent accidents.

This paper takes the wager seriously enough to *run* it. We do not summarize Winston's
argument and assent; we instantiate it in an executable engine and report what the
engine does, trace by trace. The thesis is the thesis of the title: understanding can
be mechanized, the mechanism is roughly the one Winston described, and having built it
we can see — concretely, in the output — both why it differs from a language model and
where it already exceeds anything Winston himself demonstrated.

## 2. The thesis, restated

Winston framed his position as three linked hypotheses [1]. We restate them in our own
words, with the connection to his made explicit, because the restatement is also the
design specification for the system in §3.

**The Inner Language Hypothesis.** Beneath the outer language we use to communicate
lies an inner language of thought, and the inner one is evolutionarily prior. Its
representations are not words but *relations* — predications over entities, tuned to
the categories survival depends on: classification ("X is a king"), motion and
location, social relationship, and above all *causation*. Outer language is a late,
partial serialization of an inner combinatorial capacity whose real purpose is thought
itself. A faithful system computes over relational predicates, not tokens.

**The Strong Story Hypothesis.** Given an inner language, the decisive human capacity
is to assemble its predicates into *stories* — structured causal accounts — and to
understand, compare, and recombine them. "Strong" is load-bearing: stories are not one
module among many but the central organizing machinery; almost everything a culture
transmits — law, history, religion, the worked example in a science text — travels as a
story. A faithful system treats the causal-relational account, not the sentence, as its
unit of meaning.

**The Directed Perception Hypothesis.** Much of the common sense a story requires is
obtained by aiming the perceptual apparatus at events real and *imagined* — running the
world forward in the mind's eye and reading off what would happen. Commonsense
inference is internalized perception. A faithful system, given a partial story,
*generates the unstated* and treats those generated elements as predictions about how
the story will continue.

The methodological commitment beneath all three is Winston's constructive creed: you
understand a capacity only when you can build a computational account of it that
*illuminates the mind*. The sections that follow are written in that spirit — every
claim attached to a mechanism, every mechanism to a trace.

## 3. The system

Winston's Genesis [2] read short, simply-worded stories, built an *elaboration graph* —
the explicit statements of the text plus everything its commonsense rules let it infer —
and inspected that graph for higher-order *concept patterns* it had never been told to
look for: revenge, Pyrrhic victory, tragic greed. By the mid-2010s the engine had a
severed fuel line: its English front-end was a remote call to a parser at MIT, and when
that service went dark (~2016) the core could no longer turn a sentence into
inner-language predicates and faulted on boot.

The work reported here reconnects it. We place a deterministic semantic compiler —
**GSE** — behind Genesis's own parser interface, so English is resolved locally into the
typed clause graph the engine consumes; the engine binary is never modified. The result
is an end-to-end path,

```
English  →  GSE (deterministic clause graph)  →  bridge  →  Innerese  →  Genesis elaboration graph,
```

in which every load-bearing stage is deterministic and inspectable: the same input
yields the same predicates, and every derived conclusion can name the rule that produced
it. This is what lets the rest of this paper consist of *traces* rather than anecdotes.
Every trace below is the engine's own output, rendered by its reporting layer in an
arrow form (`x —verb→ y`) that carries rule provenance and cross-sentence coreference;
only engine start-up logging is suppressed. No derived line is added, removed, or
altered — including one the engine itself produces, the plural "childs," kept verbatim
because the system's morphology is part of what it actually does.

---

# Tier I — Winston's thesis, validated

Each subsection states one load-bearing claim of Winston's as a claim, then discharges
it against the running engine.

### Claim W1 — Meaning is inner-language relations, not tokens

*The unit the engine reasons over is a relational predicate over typed entities, not a
string.* English enters; the engine commits to structure:

```
"Cassius murders Brutus."   parse   cassius —murder→ brutus
"Brutus is the king."       parse   brutus —is→ king
```

`murder(cassius, brutus)` and `be(brutus, king)` are inner-language predicates —
relation, agent, object — exactly the classification-and-causation primitives Winston
named. Everything downstream operates on these, never on the words.

### Claim W2 — Understanding is the elaboration of the unstated

*A competent reader supplies what the text omits, by closing the stated under
commonsense.* Three flat statements ("Brutus is the king," "Cassius is the successor,"
"Cassius murders Brutus") plus a small causal bundle:

```
"Cassius murders Brutus."
   parse   cassius —murder→ brutus
   derive   brutus —become→ dead    via x —murder→ y  ⇒  y —become→ dead
   derive   cassius —become→ king    via x —is→ king ∧ y —is→ successor ∧ x —become→ dead  ⇒  y —become→ king
```

The text never says Brutus dies or that Cassius takes the throne. The engine says both —
the first by `murder → dead`, the second by *chaining* that result through the
multi-antecedent rule *a dead king's named successor inherits the throne*. Two inferences,
neither on the page, and — read the `via` clauses — each prints the exact rule that
produced it. This is the elaboration graph: meaning as the closure of the stated, not
the stated itself.

### Claim W3 — Concepts are recognized as structure, without their names

*An abstract narrative concept is a pattern of cause and consequence, detectable even
when the word never appears.* The same three-sentence run reports:

```
=== Genesis sees 1 narrative pattern(s) ===
   *** this is Usurpation
```

The word "usurpation" occurs nowhere in the text. The engine recognizes the *shape* — a
killing that clears a path to power — as Winston's Genesis recognized "revenge" in both
*Macbeth* and a cyberwar account that shared neither the word nor its synonyms [2]. The
concept lives in the structure, and the structure is what the engine matches.

### Claim W4 — Directed perception is anticipation, and it is measurable

*Derived-but-unstated inferences are predictions; a story that goes on to state one has
confirmed a prediction, and confirmation is countable.* The engine derives Duncan's
death from the murder, then reads on and meets it stated:

```
"Duncan becomes dead"
   parse   duncan —become→ dead
   ✓ ANTICIPATED — the engine inferred this after "Macbeth murders Duncan"

=== Coherence: the story confirmed 1 and contradicted 0 of the engine's 1 prediction(s) — 100% saturation ===
   ✓ become(duncan,dead)  (foreseen after "Macbeth murders Duncan")
```

Directed perception, a claim about how minds get common sense, becomes an instrument
reading: a *coherence meter* reporting what fraction of the engine's anticipations the
text bore out. The engine is not consuming the story; it is continuously predicting it
and scoring itself against what arrives.

---

# Tier II — The gaps Winston named, now closed

Winston was explicit about Genesis's shortcomings. In his own summary, *"Genesis has
obvious shortcomings: it only understands elementary language stripped of metaphor,
dialogue, complex expression, and quotation. To grow its capacity for understanding,
Genesis needs more concept patterns — in other words, more teaching"* [2]. Two gaps are
named there: a **language** gap (only elementary expression) and an **acquisition** gap
(growth requires hand-teaching). Each is closed below by a concrete mechanism.

### Gap G1 — Elementary language → complex expression, resolved deterministically

*The named limitation: Genesis handled only elementary, stripped language.* The GSE
front-end (§3) is the structural answer — a deterministic compiler for exactly the
"complex expression" Winston set aside. Three constructions the original could not take,
now resolved end to end:

```
"Brutus, who is a senator, murders Caesar."
   parse   brutus —is→ senator
   parse   brutus —murder→ caesar

"Cassius persuades Brutus to murder Caesar."
   parse   cassius —persuade→ brutus   (to: brutus —murder→ caesar)
   (brutus ≡ the senator, S1)

"Cassius is loyal to Brutus."
   parse   cassius —loyal→ brutus
```

Each is a clause type Winston's "elementary language" excluded: a relative clause whose
embedded predication survives as its own assertable fact (`brutus —is→ senator`), a
control verb whose infinitival complement is a *nested* event (`(to: brutus —murder→
caesar)`), and an adjective that is secretly a relation (`loyal`). The front-end resolves
all three deterministically — and binds them across sentences, not merely within one: the
`(brutus ≡ the senator, S1)` line is the engine recognizing that the Brutus who is
persuaded in the second sentence is the senator of the first. The language gap is closed
not by approximation but by compilation.

### Gap G2 — "More teaching" → the engine teaches itself

*The named limitation: Genesis grew only by a human authoring more patterns.* The
running engine grows by reading. A single causal sentence is not merely recorded; it is
generalized into a rule that fires on the rest of the story:

```
"Macbeth becomes king because Macbeth murders Duncan"
   parse   macbeth —murder→ duncan  ⇒  macbeth —become→ king   [because]
   LEARNED:  x —murder→ duncan  ⇒  x —become→ king
```

One sentence, one general rule, no corpus and no human in the loop. And when further
instances of the pattern arrive, the engine does not store special cases — it
*generalizes*, climbing a type hierarchy and reporting the climb:

```
"Galba becomes king because Galba murders Nero"     (a third example — Nero is an emperor)
   STRENGTHENED (3 examples):  x —murder→ y ∧ y —is→ sovereign  ⇒  x —become→ king

"Brutus murders Tarquin"                            (Tarquin is a fresh emperor)
   derive   brutus —become→ king
```

Having seen the pattern hold for two kings and an emperor, the engine raises the guard
from the literal `king` to the least common supertype `sovereign` that covers all three,
keeps the shared structure as the rule's invariant, and then fires it on a *new* emperor
it was never given. This is not a coincidental match to Winston's program; it *is*
Winston's program. His 1970 doctoral work [3] introduced learning structural descriptions
from examples by walking a space of hypotheses between a most-specific and a most-general
boundary — the version space, with generalization driven by near-misses. The strengthening
mechanism here is that theory, four decades later, running inside the story reader he
spent his last years designing. Winston said Genesis needed more teaching; we gave it the
capacity to learn — using the learning theory he himself invented.

### A two-faced acquisition path: common sense by recognition, not authoring

There is a second, cheaper answer to the acquisition gap, and stating it correctly
requires care, because it is *not* a pure-symbolic lookup. Consider a run with no rule
file supplied at all:

```
auto-select: story matches archetype(s): usurpation
commonsense: 2 rule(s) loaded from gsebridge/rules/usurpation.rules
   derive   brutus —become→ dead      derive   cassius —become→ king
   *** this is Usurpation
```

What happens here is two-faced in the precise sense of the companion *Janus* architecture
[4]. A **top-down recognizer face** — a Society-of-Mind theme specialist [5], a k-line
[6] that completes the cue *"this is a usurpation"* from the partial activation of the
story's verbs and the type-genealogies of its entities — names the narrative *situation*.
That recognition then licenses a **bottom-up symbolic face**: the flat import of the
small, legible rule bundle keyed to that situation. The recognizer is a pattern /
classification process; the rules it hands off to are deterministic logic. Common sense
is acquired neither by authoring it per story nor by training a monolith, but by
*recognizing what kind of story this is* and inheriting the commitments that kind
carries — the apex theme-judgment and the ground-level rule firing reusing one design,
each on its proper face. (The maturity of the recognizer face is a real variable: today
it is a coarse verb/type matcher; in its developed form it is the trained theme
specialist the Janus account describes. The two-faced *structure* is the claim; the
recognizer's depth is the build axis.) The expense is a few authored rules per archetype
plus an index. For that price, "common sense" stops being a hand-wave and becomes
something the system has and applies, selected automatically by what the story is about.

---

# Tier III — Beyond Winston, and beyond the language model

Tiers I and II show the engine doing what Winston said understanding does, and closing
the gaps he named. This tier sets out what the running engine does that *neither*
classical Genesis *nor* a modern language model does. Each is a mechanism, with a trace.

### Insight N1 — Platonic rules: matching the idea, not the word

*A rule authored for one form applies to its whole synonym class, with no enumeration.*
The oldest charge against symbolic systems is that a rule written for one surface form
fails the moment the text uses a synonym. The engine refuses the charge structurally.
A rule authored for *dislike*, run against a story that never uses that word:

```
rule:   if x dislikes y then x betrays y

"Cassius hates Caesar."
   parse   cassius —hate→ caesar
   derive   cassius —betray→ caesar   via x —dislike→ y  ⇒  x —betray→ y
```

The story says *hates*; the rule says *dislikes*; the `via` clause shows the *dislike*
rule firing anyway. Matching happens at the level of the *concept* the two words share —
each relation carries its semantic genealogy, and the rule keys to that, not to either
token. The rule is in this sense *Platonic*: written about the form `dislike`, it applies
to every worldly shadow of that form — hate, despise, resent — uninstructed. One authored
rule covers a synonym class. A language model would also "handle" the synonym, but
opaquely and unauditably; classical Genesis matched surface forms and would have missed
it.

### Insight N2 — Defeasible revision with learned exceptions

*A confident belief, contradicted by the story, is not discarded and not blindly kept —
it is revised, and the exception is captured as reusable knowledge.* This is the mark of
a mind, not a rule base:

```
"Macduff does not harm Macbeth"
   ✗ CONTRADICTED — the text negates what the engine inferred after "Macbeth harms Macduff"
   ⚡ SURPRISE — the model broke here. It is no longer safe to believe this categorically; the violation is meaningful.
   ↳ REVISED — the rule that predicted it is demoted from CATEGORICAL to DEFEASIBLE (holds by default, but no longer here).
   • the harm-rule is now DEFEASIBLE — exception(s): macduff
```

And when the story offers a *distinguishing feature*, the engine learns the rule's
boundary of competence as an explicit censor, in the Minskian sense [5] — here, that the
`betray → distrust` rule fails for a child:

```
   ↳ EXPLAINED — the surprise reveals an EXCEPTION: distrust does not follow when y is a child. Censor recorded — the engine will no longer predict it for childs.
```

Classical Genesis applied its rules categorically; a language model has no individuated
rule *to* demote and no record of *which* commitment a new sentence broke. Here a belief's
confidence tracks evidence: narrowed to where it holds, with the exception retained — and
behavior changes downstream, a fresh thane still drawing the prediction while a fresh
child no longer does.

### Insight N3 — Induction validated against the story's own coherence

*The engine posits a rule from co-occurrence, but trusts it only if the coherence meter
confirms it.* When a pair of events recurs across distinct actors with no causal
connective stated, the engine hypothesizes the missing rule — then *predicts the next
pair and is confirmed*:

```
"Banquo distrusts Macbeth"
   HYPOTHESIZED (induction, support 2/2) — the pattern recurred across actors, so it now earns a rule:  x —betray→ y  ⇒  y —distrust→ x

"Lennox distrusts Macbeth"
   ✓ ANTICIPATED — the engine inferred this after "Macbeth betrays Lennox"
```

Correlation is not causation — which is exactly why the posited rule is not trusted on
co-occurrence alone but is put through the predict-and-check loop of Claim W4, and earns
its keep only when the third pair confirms it. This is hypothesis formation disciplined by
evidence, running inside a story reader. Neither classical Genesis (which did not induce
rules from bare co-occurrence) nor a language model (which has no explicit rule to posit,
validate, or reject) does this.

### Insight N4 — Socratic learning: a question that writes a rule

*Asked about a character's inner state with no emotion rule preloaded, the engine
grounds the valence of the words, answers from the sign, and persists the judgment as a
reusable rule.* The question leaves the system knowing more than it did:

```
=== Socratic query: "Is Macbeth happy?" ===
   grounding:  "happy" = 1   |   macbeth's situation = -1  [hopeless(-1)]
   ANSWER: NO — macbeth is not happy. macbeth's state computes to negative valence (-1), the opposite of "happy" (1).
   LEARNED — recorded live AND persisted to gsebridge/rules/socratic.rules:
      if x becomes hopeless then x is unhappy
```

A language model would answer fluently and learn nothing reusable, with no grounding to
show; classical Genesis had no mechanism to convert a query into a persisted rule from
first principles. Here the question itself grows the engine's common sense — the Socratic
ideal, mechanized: an examiner's question that ends with the examined knowing more.

### Insight N5 — The Janus turn: the same comparator becomes an alignment instrument

*The two-faced organization seen in the acquisition path (Tier II) is general, and its
deepest use is not linguistic.* The companion paper [4] develops it fully; the
consequence relevant here is that one comparator — a literal reading against an expected
one — names different things under different stakes. Point it at *behavior* rather than
language: let the expected face carry what an agent *claims* (its stated goal, the frame
it professes), and the literal face carry what its trace *actually did*. The comparator's
discrepancy is then an *alignment* signal — a measured, auditable account of how far an
agent's conduct departs from its stated intent, abstaining honestly where the trace
under-determines the question. Winston used stories to explain minds; the same instrument,
turned outward, can hold agents to account. That is a claim built on top of his, available
only because the engine now runs.

---

## 4. Why this is not a language model

A language model, asked about the Brutus story, would very likely *produce the sentence*
"Brutus dies," because that continuation is probable given its corpus. The engine
*derives* `become(brutus, dead)`, because a stated rule licensed it from stated facts —
and it can show the rule. The difference is not stylistic. The model has no explicit
model of the situation to interrogate: it cannot hand you the inference chain, cannot
tell you which prior commitment a new sentence contradicts, cannot demote a belief to
defeasible and record the exception, and learns nothing from this one story that a single
later sentence could revise. Its knowledge is an opaque average over billions of examples;
the engine's is a transparent structure built from this story plus a few legible rules.
The model answers *"what is a likely thing to say next?"*; the engine answers *"what is
actually the case here, why, and what does that let me expect?"* — and shows its work. The
first is generation; the second is understanding, and understanding has a definite
computational signature: an explicit model, inference with provenance, prediction, and
revision. That signature is present in every trace above and absent, by construction,
inside a transformer.

## 5. The brittleness objection, dismantled

It is worth collecting the structural argument, because it bears on more than this one
engine. "Classical AI is too brittle to work" was never a theorem; it was an induction
from the expert systems of the 1980s, and it conflated three separable failures: rules
keyed to surface strings (so synonyms break them), rules keyed to individuals (so they
never generalize), and rules held categorically (so a single exception is fatal). Each
failure has a structural remedy, and this engine implements all three — Platonic keying
to shared meaning (N1) defeats the synonym failure; version-space generalization over a
type lattice (G2) defeats the individual-case failure; defeasibility with learned censors
(N2) defeats the single-exception failure. What remained genuinely hard for the 1980s
systems — acquiring the rules at all — is addressed from two directions: cheap two-faced
archetype inheritance for the generic core, and learning-from-text for the rest (Tier
II). Brittleness was a property of a *particular* way of building symbolic systems, not of
symbolic systems as such. Build them to key on meaning, generalize over types, revise
under contradiction, and acquire rules from the text they read, and the objection has
nothing left to point at. Read against statistical learning theory, the same point is
sharper still [4]: brittleness was the brittleness of an *unbounded* hypothesis class
(one rule per surface form, no generalization); keying to a closed basis of meaning is
the bounded capacity that buys generalization back.

## 6. Conclusion

Winston's wager was that human-grade understanding is organized around narrative, rests
on an inner language of causal-relational predicates, and grows its common sense by
perceiving real and imagined events — and that a machine on this substrate would
understand rather than merely perform. The field set the wager aside, not because it was
refuted, but because a different bet paid off spectacularly on a different problem. This
paper has shown the wager running. Tier I discharged every load-bearing element of the
thesis against a trace. Tier II closed the two shortcomings Winston named — extending the
language with a deterministic compiler, and replacing "more teaching" with learning, by
means of his own version-space theory. Tier III exhibited what the running engine does
that neither his system nor a language model can: cross-applicable Platonic rules,
defeasible revision with learned exceptions, coherence-validated induction, a question
that writes a rule, and a two-faced organization that doubles as an alignment instrument.

What this says about intelligence is the thing Winston spent his last years saying, now
with traces attached: intelligence is not the compression of correlation but the
*construction and revision of causal narrative models*, and this can be built — small,
transparent, learnable — rather than only hoped for at scale. The fluent statistical
engines are extraordinary, and they lack precisely this. The two are not rivals so much
as halves: perception and fluency on one side, understanding and revision on the other,
with coherence between them as the binding signal. Winston told us which half had been
neglected. The engine in these pages is that half, running — and, in the places marked
Tier III, running past where he left it.

---

## References

[1] P. H. Winston. *The Strong Story Hypothesis and the Directed Perception Hypothesis.*
AAAI Fall Symposium: Advances in Cognitive Systems, Technical Report FS-11-01, 2011.

[2] P. H. Winston. *The Genesis Story Understanding and Story Telling System: A 21st
Century Step toward Artificial Intelligence.* Center for Brains, Minds & Machines, CBMM
Memo No. 019, 2014. (Source of the named shortcomings — "elementary language … needs more
teaching" — and the *Macbeth*/cyberwar shared-revenge result.)

[3] P. H. Winston. *Learning Structural Descriptions from Examples.* Ph.D. thesis, MIT,
1970; reprinted in P. H. Winston (ed.), *The Psychology of Computer Vision*, McGraw-Hill,
1975. (Learning by walking a hypothesis space between specific and general boundaries,
driven by near-misses — the origin of version-space generalization.)

[4] R. Vinaik. *Two-Faced Meaning: A Relational Account of Irony, Humor, and the
"Subjective" Tail of Machine Understanding.* Companion paper, this collection. (The Janus
two-faced architecture; the closed-basis / PAC account of why bounded representation buys
sound inference; the alignment instrument.)

[5] M. Minsky. *The Society of Mind*, Simon & Schuster, 1986; and *A Framework for
Representing Knowledge*, MIT-AI Memo 306, 1974. (Specialists scoped to their own
distinctions; the *censor* as a unit of negative, exception-encoding knowledge.)

[6] M. Minsky. *K-lines: A Theory of Memory.* Cognitive Science 4(2), 1980. (Stored
activation patterns that complete a partial cue — the recognizer face of the acquisition
path.)

[7] R. C. Schank and R. P. Abelson. *Scripts, Plans, Goals and Understanding.* Lawrence
Erlbaum, 1977. (The principal antecedent: understanding as the application of stored
causal-structural expectations.)

---

*Engine and traces: Genesis (P. H. Winston et al., MIT) with the GSE deterministic
front-end swapped in behind its parser interface; the engine binary is unmodified. Every
trace in this paper is the engine's own run-honest output as rendered by its reporting
layer (arrow form, rule provenance, coreference); only engine start-up logging is
suppressed. All traces are reproducible from a single warm run of the committed system.*
