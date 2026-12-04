---
tags: [paper, gse, genesis, narrative, compression, symbolic-ai, determinism]
type: paper
stream: classical-ai
concepts: [document compression, narrative skeleton, protagonist backbone, set-theoretic significance, coreference, determinism, provenance, abstention]
status: draft
---

# A Compact System for Text: Deterministic Narrative Compression by Protagonist-Backbone Extraction

**Abstract.** A symbolic story-understanding engine reasons over a few tens of typed facts; a
real short story is a few hundred sentences of dialogue, metaphor, and digression. Between the
two sits a compression problem: distill the prose to the facts that actually *carry* the
narrative, and discard the rest — without a language model, without hallucination, and with a
record of every decision. This paper reports such a system: a deterministic, set-theoretic
**document-compaction layer** that turns raw English narrative into a compressed **narrative
skeleton** — the protagonist causal spine — and hands *that* to the reasoner in place of the N
raw per-sentence parses. The compression criterion is not a learned salience score but a
**set operation**: a fact is significant iff it participates in the causal component of the
story's *recurring agents*. We give the mechanism and discharge it against literal execution
traces on five stories (36–177 sentences, O. Henry through *Black Beauty*): the layer drops a
six-fold metaphor digression that the prior, degree-based compactor had promoted to the spine,
recovers a load-bearing plot event the prior budget cap had discarded, collapses each story to
its spine (e.g. 126 → 60 facts on *The Gift of the Magi*), and does not regress the reasoner's
existing derivations. We localize the residual noise to its true source — the
encoding→narrative *extraction* step, not the sentence encoder — and own the boundaries: this
is *narrative* compression, bounded by the front-end's register, validated early. It is the
symbolic counterpart of context-compaction, and it is the component that lets arbitrary-length
real prose drive a Macbeth-scale engine. Companion to *Understanding, Mechanized* [1]; the
substrate is GSE [2], the reasoner is Winston's Genesis [3].

---

## 1. The problem between the parser and the reasoner

The companion paper [1] reports a deterministic path from English to Winston's elaboration
graph: a semantic compiler (GSE) is swapped in behind Genesis's dead parser, and the engine
reasons over the typed clause graph GSE emits. That path is verified on hand-clean, Macbeth-
grade sentences. It says nothing about what happens when you feed it *Pride and Prejudice* — or
even a single O. Henry story.

What happens is noise. A 177-sentence story resolves into well over a hundred per-sentence
facts, and most of them do not carry the narrative: descriptive flourish, rhetorical metaphor,
quoted small-talk, subordinate scene-setting. A reasoner that fires commonsense rules forward
over *all* of them does combinatorial work on material that was never load-bearing, and — worse
— a single florid digression, elaborated at length, can dominate the graph and bury the plot.
The engine reasons over a Macbeth's worth of facts; the prose hands it a haystack.

The obvious modern tool for "shorten this document to its essence" is a language-model
summarizer. It is the wrong tool here, for three structural reasons, each of which the rest of
this paper turns into a property of the alternative:

- **It hallucinates.** A summarizer can introduce a fact the text never stated. A reasoner that
  then derives consequences from that fact is deriving from fiction.
- **It has no provenance.** It cannot tell you *why* a sentence was kept or dropped, or which
  source sentence a skeletal fact came from.
- **It is non-deterministic.** The same document yields different summaries; the downstream
  derivation is no longer reproducible from source.

We want the opposite on all three axes — a compressor that can only keep what the text actually
says, that records every keep-and-drop, and that is a pure function of its input. That rules out
the learned summarizer and rules *in* a set operation over the resolved meaning.

## 2. The idea — significance is a set, not a score

A story is not a bag of sentences; it is a small cast of **recurring agents** and the web of
**caused and sequenced events** that connects them. *The Gift of the Magi* is Della and Jim and
the chain-for-hair, watch-for-combs exchange between them. Everything else — that Della's hair
would shame the Queen of Sheba's jewels, that her cheeks were a powdered ruin — is true, and
inert. It elaborates the cast; it does not move the plot.

So the compression criterion writes itself, and it is **set-theoretic**, in exactly the sense
the substrate already uses for logic. GSE answers an LSAT-style ordering problem by transitive
closure over a clause graph — reducing a pile of premises to the few on the entailment path and
*refusing* the rest [1, §IV-0]. Narrative compaction is the same move, one level up: reduce the
pile of stated facts to the few on the **protagonist causal spine**, and set-difference the
rest away. A fact is significant **iff** it participates in the causal component of the story's
recurring agents. Significance is membership in a set, computed; it is not a salience weight to
be tuned.

Two consequences follow directly, and they are the answer to §1. Because the skeleton is a
*subset* of the resolved facts, it can contain nothing the text did not state — **no
hallucination**, by construction. Because membership is computed from explicit graph structure,
each decision carries its reason — **provenance**, by construction. And because the whole
pipeline is integer-and-set graph work, the skeleton is a pure function of the prose —
**determinism**, by construction.

## 3. The mechanism

The layer (`gse.symbolic.narrative`) runs after GSE has resolved the document. The pipeline:

```
raw English
   │  GSEEncoder.encode  →  from_trace → resolve → evaluate_tree     [per sentence]
   ▼
typed predicates  (Event, Causation, Temporal, TypeAssertion, …)
   │  resolve_document — globally-resolved coreference (one referent → one entity_id)
   ▼
NarrativeGraph.from_document  —  entities (+ role-timelines) and event/causal/temporal edges
   │  _backbone — protagonist set by a set operation (this paper)
   ▼
emit  —  the spine as time-ordered v2 contracts the Genesis bridge walks 1:1
```

The construction step (`from_document`) is the conservative half — graph assembly:
a clause earns a graph place only if it relates *resolved* entities; a degenerate or unanchored
triple contributes no edge and drops out by construction. The contribution of this paper is the
definition of the **protagonist set** — the criterion that decides which entities anchor the
spine, replacing an earlier degree-and-budget compactor that promoted digression over plot (§4).

**A protagonist is a recurring agent.** It both *acts* (it is the agent of events) and *threads
the story* (its participation spans the narrative timeline). The discriminating signal is the
second one. A digression and a protagonist can have the *same local density* — the Queen-of-
Sheba passage is a burst of six events, as connected as any six plot events — so density alone
cannot separate them. What separates them is **spread**: the protagonist recurs from the first
page to the last; the digression flares once and is gone. We score each eligible entity by

> `score = (agent-participation count) × (timeline-span)`

and admit, as protagonists, those clearing a **story-relative** floor (a fixed fraction of the
top score). Story-relative, not absolute, because a short tight story has small absolute spans
and must not be punished for it. The set then takes its **causal closure**: the patients those
protagonists act upon are pulled in — a murdered king never *acts*, but his role-states ("is
king" → "becomes dead") are load-bearing for the inferences that follow, so the set must contain
what the protagonists *touch*, not only who they are. The spine is the closed set plus the events
for which a protagonist is the **agent** — protagonist *agency* — with causal and temporal links
retained whenever either endpoint is on it. Everything else is the set-difference, and it is
dropped.

Three design points are worth stating because each was forced by a concrete failure, not chosen
a priori (§4):

- **Connectivity is insufficient.** One might hope the protagonist's *connected component*
  already excludes the digression. It does not: a counterfactual ("Had the Queen of Sheba lived
  across the airshaft, Della would…") links the metaphor entity to the protagonist, fusing them
  into one component. Spread is the discriminator that connectivity cannot supply.
- **Significance is not grounding.** An earlier attempt restricted the spine to *grounded*
  entities. It deleted the protagonists — Della, Jim, Joe are fictional proper names with no
  world-grounding at all. Topic-worthiness is recurrence, not grounding; in a story the most
  important entity is often the least grounded.
- **Agency, not mere participation.** Admitting any event that *touches* a protagonist re-admits
  noise where a garbage entity acts upon her ("`beard —collect→ della`"). Requiring the
  protagonist to be the **agent** keeps the spine to what the protagonists *do*.
- **But the patient's *states* are load-bearing.** Pure agency, taken alone, drops a murdered
  king: he is only ever a patient, so his "is king" state leaves the spine and the multi-hop
  succession inference that needed it cannot fire (§4.4). The causal closure is the repair —
  protagonist agency for *events*, but the patients of those events kept for their *states*.

When no protagonist clears the floor — a very short arc with no recurrence to measure — the
layer falls back to the full eligible set and compresses nothing. Short inputs need no
compaction; the fallback makes the layer a no-op exactly there.

## 4. What actually runs

Every figure below is literal output of the running layer, on five stories sliced from a public
Project Gutenberg corpus (*The Gift of the Magi*, *A Service of Love*, *After Twenty Years*, and
two *Black Beauty* episodes; 36–177 sentences). Numbers are reproducible from a single warm run.

### 4.1 The noise is in the extraction, not the encoding

Before fixing the compactor we localized the noise — tracing one sentence at a time through
*encode → resolve → evaluate*, GSE's per-sentence reading, and comparing it to what the skeleton
extracted. The load-bearing sentences **encode cleanly**:

```
"Della sold her hair to Madame."   →  Event  sell(della → her hair, madame)
"Jim gave Della the combs."        →  Event  give(jim → della, comb)
"Jim drew a package … and threw it"→  Event  draw(jim → …) / throw(jim → …)
```

The reciprocal sacrifice is present in the encodings. The noise enters *downstream*. The clearest
case is the Queen-of-Sheba counterfactual: encoded in isolation it yields **zero** skeleton
facts (its garbled predicates anchor no resolved entity — correctly discarded). But in the full
document it had become a **degree-six** entity with six events. A document-level repair pass — a
zero-anaphora heal that binds a dropped subject to the running topic — was *re-animating* garbled
fragments by attaching them to whatever entity was current, manufacturing spine from metaphor.
The encoder was not the problem; the extraction layer was. This is the finding that scoped the
work: rebuild the layer, not the parser.

### 4.2 Metaphor out, plot in

The prior compactor scored significance by graph-degree and op-class informativeness, capped at a
fixed budget. On *The Gift of the Magi* it **kept the digression and dropped the plot**: the
emitted skeleton contained `live / depreciate / jewel / pile / fall / shine (queen sheba)` — the
metaphor, six times — while `draw(jim, package)` (Jim producing the combs, the story's turn) was
discarded under the budget cap. The protagonist-backbone layer inverts both:

```
                                  prior compactor      backbone layer
  Queen-of-Sheba metaphor events       6 (kept)          0  (set-differenced out)
  draw(jim, package)  [the reveal]     dropped (cap)     kept
  emitted spine facts                  80 (half noise)   60 (all della/jim agency)
```

The discriminator behaves as designed. Della's agent-participation × span is 51 × 165 ≈ **8415**;
the Queen of Sheba's is 7 × 10 ≈ **70** — two orders of magnitude apart, on a doc span of 174.
The largest connected component (31 nodes) contains *both*, confirming that spread, not
connectivity, is what separates them.

### 4.3 The collapse, across the corpus

The same behavior holds on all five stories: each collapses to its protagonist spine.

```
  story                 sents   resolved-ent   spine: raw → kept
  after_twenty_years     113        124           72 →  23
  black_beauty/early      58         49           30 →   6
  black_beauty/the_hunt   80         69           53 →  20
  the_gift_of_the_magi   177        161          126 →  60
  a_service_of_love      189        169          116 →  48
```

In every case the recovered protagonists are the right ones — `della`/`jim`; `joe`/`clementina`
(the two artists of *A Service of Love*, itself a second mutual-sacrifice tale); `colt`/`my
mother` (the *Black Beauty* narrator and dam); `man` (the waiting friend of *After Twenty
Years*) — and the surviving residual noise (a mis-tagged adverb that happens to recur) is named
and bounded, not hidden.

### 4.4 End to end: raw noise in, a named map out

The skeleton exists to feed the reasoner; the only test that finally matters is whether the
reasoner, given the skeleton, *understands*. We ran a fourteen-sentence story — a usurpation core
buried in digression (a castle on a grey hill, wind in the stone halls, a raven on the battlement
"as dark as the ambition in his heart", guttering torches, softly falling snow) — from **raw
text**, through compaction, into Genesis (via the engine's warm caller). The compaction discards
every digression and the metaphor, keeping eight facts: the protagonist's agency and the murdered
king's states. On *that*, the engine reasons:

```
  [raw 14 sentences — usurpation core + metaphor + scene-setting]
     ↓  compaction: every digression and the raven metaphor dropped → 8 spine facts
  "macbeth —murder→ duncan"
     derive  duncan —become→ dead
     derive  macbeth —become→ king    via x —is→ king ∧ y —is→ successor ∧ x —become→ dead ⇒ y —become→ king
     derive  macbeth —harm→ duncan
     derive  macbeth —become→ guilty  via x —kill→ y ∧ x —is→ person ∧ y —is→ person ⇒ x —become→ guilty
  === Genesis derived 4 conclusion(s) the text never stated ===
  *** this is Usurpation
```

Four inferences and the named arc, from prose that stated none of them — and the compaction is
*what made it possible*, by handing the engine eight load-bearing facts instead of fourteen
sentences of which six were flavor. The run also exhibits the §3 causal closure: *before* the
closure the identical input derived only **one** conclusion and named nothing, because the
murdered king's "is king" state had been compressed away with the noise; pulling the patient back
restored the multi-hop succession chain, taking the map from one fact to four-plus-arc. (Short
arcs hit the no-protagonist fallback and reach the reasoner unchanged — the layer regresses
nothing it does not improve.)

This is the whole claim, executed: raw narrative English in, a complete and *named* Genesis
story-understanding map out, with the compression step doing exactly its job — signal kept, noise
gone, and the reasoner left to do the reasoning.

## 5. Why this is not a summarizer

| Criterion | LLM summarizer | This layer |
|---|---|---|
| **Output** | new prose, possibly unsupported | a subset of the *stated* facts — nothing invented |
| **Faithfulness** | can hallucinate | cannot, by construction (subset of resolved facts) |
| **Provenance** | none | every kept/dropped fact carries its reason; heals are audit-stamped |
| **Determinism** | a distribution over summaries | a pure function of the prose; byte-identical re-runs |
| **Consumer** | a human reader | a reasoner — the skeleton *is* the reasoner's input, walked 1:1 |

The point is not that the layer summarizes *better*. It is that it occupies a different
mechanism: it is **lossy semantic compression that preserves the inferentially load-bearing
content**, and it is the kind of compression a downstream proof can stand on, because it can
only drop what the text contains and it can show you what it dropped.

## 6. Boundaries owned

So the claim cannot inflate past what it is:

- **Narrative, not general English.** The criterion presumes a *protagonist causal backbone*.
  Stories have one; an argument, a contract, or a list may not. The architecture is
  domain-portable in principle (swap the commonsense the spine feeds), but that is asserted, not
  shown here.
- **Bounded by the front-end's register.** The layer selects the right *entities*; it does not
  repair the *parse*. Dialogue deixis (a quoted "I"/"you" not yet resolved to speaker/addressee)
  and florid counterfactuals still degrade individual facts — so some kept facts have a clean
  subject and a garbled object. The hair-sale and watch-sale of *The Gift of the Magi* are
  dialogue-borne, and recovering them in full is pending that deixis pass.
- **Validated early.** Five stories and one regression arc. The mechanism is the claim; breadth
  is future work.
- **One metric still honest-by-omission.** The layer's internal signal-to-noise number measures
  op-class structure, not narrative relevance, and is near-saturated by construction; it is a
  development gauge, not evidence, and is slated for replacement by a backbone-connectedness
  measure.

None of these is a hidden flaw. Each is a frontier on a mechanism that runs.

## 7. Where it sits

In the trilogy [1] — world-grounding (sparse-wiki) → meaning (GSE) → understanding (Genesis) —
this layer is the document tier of the middle: GSE resolves a *sentence*; this resolves a
*document* into the spine the apex consumes. It is also the answer to a frontier the companion
paper names explicitly: **scale**. Forward-firing over a growing elaboration graph is
combinatorial, and a Macbeth-scale reasoner cannot be handed a novel's worth of facts. The
compaction layer is what makes the input tractable — the refinery on the fuel line. The
companion paper reconnected the line; this one keeps what flows through it signal.

There is a sharper way to say the whole thing. The dominant paradigm's tool for "compress this
text to its essence" generates a plausible précis and cannot tell you what it left out. The tool
here computes a provable subset of what the text said, hands you the derivation of every cut, and
returns the same answer twice. On the narrow domain of narrative, on a laptop, with every step in
the open, it is a *compact system for text* in the literal sense — and it is the front-end a
symbolic reasoner always needed and never had.

---

## Contributions

- A **deterministic, set-theoretic document-compaction layer** for narrative English: raw prose →
  the protagonist causal spine, as a subset of the resolved facts, with no hallucination, full
  provenance, and byte-identical reproducibility.
- A **significance criterion that is a set operation, not a learned score** — membership in the
  causal component of the story's recurring agents, with timeline-spread (not graph-degree, not
  connectivity, not grounding) as the discriminator that separates a protagonist from a
  digression.
- A **localization result**: on real prose the per-sentence encodings are clean; the noise is the
  document-level extraction step — which scoped the fix to the compaction layer, not the parser.
- An **end-to-end validation**: the layer drops a six-fold metaphor digression and recovers a
  cap-dropped plot event on *The Gift of the Magi*, collapses five stories to their spines, and
  regresses none of the reasoner's existing derivations.

The standing assumption is that distilling a document to its essence is a generative act, and so
the province of a model that may invent and cannot explain. On narrative, it is instead a
deductive one — a subset, computed, with its reasons attached.

---

## References

[1] R. Vinaik. *Understanding, Mechanized: Reviving and Extending Winston's Strong Story
Hypothesis.* This collection. (The GSE→Genesis revival; reasoning, learning, coherence, and the
trilogy framing this paper's layer belongs to.)

[2] GSE — the deterministic semantic compiler (`gse.api` + `gse.symbolic`): text → a typed,
entity-resolved clause graph; the substrate this layer compresses. `gse.symbolic.narrative`
(the compaction layer); `gse.symbolic.inference` (the LSAT-style transitive-closure engine whose
set-theoretic move this layer generalizes to narrative).

[3] P. H. Winston. *The Genesis Story Understanding and Story Telling System.* CBMM Memo No. 019,
2014; and *The Strong Story Hypothesis and the Directed Perception Hypothesis*, AAAI Fall
Symposium FS-11-01, 2011. (The reasoner the skeleton feeds.)

[4] R. Nallapati, B. Zhou, et al., and the extractive/abstractive summarization literature — the
generative neighbor this layer is defined against (faithfulness, provenance, determinism).

[5] N. Chambers and D. Jurafsky. *Unsupervised Learning of Narrative Event Chains.* ACL 2008. (The
statistical cousin: protagonist-anchored event structure, induced from corpus frequency rather
than resolved within one document.)

---

*Engine and traces: GSE (`gse.symbolic.narrative`) over a public-domain Gutenberg corpus, feeding
Winston's Genesis through the bridge of [1]; the engine binary is unmodified. Every trace is the
layer's own output. All figures reproducible from a single warm run of the committed system on the
five-story evaluation corpus.*
