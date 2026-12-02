---
tags: [paper, classical-ai, alignment, dynamics, kuramoto, information-theory, transfer-entropy, patency, conformal, anytime-valid, ephemeris, significance-weighting, dyad]
type: paper
stream: classical-ai
concepts: [alignment as dynamics, coupled operator-model system, channel patency, the pinch, surprise against a fixed reference, drift against wander, mutual locking, the guard, self-confirmation cannot certify, anytime-valid tracker, re-grounding before the predictability horizon, the two interventions, funhouse mirror]
status: draft — design with one post hoc measurement; nothing here is confirmed
---

# The Aligned Dyad: Alignment as the Patency of a Coupled System

**Abstract.** The usual question is how to score a model's turn as aligned or not, and the usual
answer is a metric: a per-turn number, on the model or on the user, that separates good turns from bad.
This paper argues that the question is posed on the wrong object. **Alignment is a property of the
coupled operator–model system, not of the model.** It is a statement about dynamics: a stable system
that takes in external context, and keeps taking it in, as that context perturbs it. It is *measured* as
the **patency** of the operator's channel (the information the model's output carries about what the
operator is actually saying, given everything already in the exchange) against a law fixed at a ground
state the operator confirms. **Misalignment is the pinch**: the dynamics driving that flow toward zero,
so that the output is increasingly forced by its own earlier turns and no longer by the person it
answers. A well (contraction, falling surprise, rising self-coherence) is the symptom of the pinch, not
the fault; patency is the invariant. **Both parties drift.** The operator thins and echoes as surely as
the model assumes and decides; the model is, in the author's phrase, a funhouse mirror of its user. So
the instrument is not a control on the model but a monitor on the dyad, built to predict and *prevent*:
it tracks surprise against a frozen reference until the first violation, attributes the violation to a
side and a coordinate, and re-grounds before the predictability horizon is spent, as an ephemeris does
for a system that cannot be solved in closed form. The intervention is keyed by the attribution. To the
model: *stop deciding; show your reasons and the alternatives; ask.* To the operator: *ask for the
thinned piece in his own words*, never impute it, because an imputed confirmation is exactly what the
guard forbids. The mathematics is old and credited. The one measurement behind the design is a thin,
post hoc precursor (226 conditions looked at, 34 sessions, unconfirmed). What is designed, what is only
a correspondence, and what is open are marked throughout. At present this is a sketch of a tracker with
a certificate's shape, not a certificate.

---

## 1. The question, and the claims in order of weight

In the author's words, 2 December 2026:

> The question is, what actually *is* alignment? What does it mean, and given that, what does it mean to be out of alignment? The answer is in my favorite mathematical field of all--dynamics. Differential equations, kuramoto coherence, chaos theory--little bits of math that connect systems that take in external context to change how they, as stable systems, interact with and adapt to incoming information perturbing their stability.

Read as a specification, the passage fixes three things. Alignment is something a *system* has. The
system takes in external context and is perturbed by incoming information. And the mathematics is that
of stable systems under perturbation: differential equations for the law, Kuramoto coherence for the
coupling, chaos theory for the horizon beyond which a law stops predicting. "Is this turn aligned?" is
a question about a point. The passage asks a question about a flow.

Four claims follow, in order of weight.

**The Dyad Thesis (load-bearing).** The object that is aligned or not is the coupled pair of operator
and model. It has two laws: the model's response to the operator's input and its own previous state,
and the operator's next input given the model's last reply and his own previous input. Alignment is the
patency of the operator's channel against a law fixed at a confirmed ground state (Chaotic Alignment,
Def. 5.6 and §2) [1]; misalignment is the pinch of that channel (Def. 5.19).

**The Causation Thesis (why no metric will do).** A single per-turn score on either side reads one
oscillator of a coupled pair, or one phase of one event. It is not causative, so it cannot be better
than chance for the right reasons (§2).

**The Prevention Thesis (what the instrument is for).** The goal is prediction *and* prevention. The
pair is a driven system nobody can solve in closed form, and the move that makes such a system usable
is the ephemeris's: a frozen certificate on the *shape* of the error, a live tracker against it, and
re-anchoring before the law stops carrying information (§7) [4, 5].

**The Honesty Thesis (status).** Almost nothing here is measured, and the one measurement is post hoc.
The build is ordered so that the cheapest falsifier comes first, each step naming what would kill it
(§8). A tracker that warns the right party at a useful time is worth having even if the strongest form,
a certificate with a conserved quantity and a truth-free residual, is never reached.

## 2. The mistake that makes it look like a metric problem

The reflex is to take whatever the model's turn looks like, or whatever the user's message looks
like, compute a number, and ask which number separates the turns that went badly from those that went
well. The work then becomes a search: a space of candidate metrics, a held-out set to score them on,
and a selection until something sticks. The author's ruling on this is exact:

> The idea here is actually *not* the one that you would immediately expect--take there two and essentially p-hack something reproducible off held-out evals until something sticks. That's a neural net training-style approach. […] It's sloppy and intellectually lazy, and I have higher standards than that. Truth is, it's not about either one of those *sepcific* metrics. Neither is extremely better than chance because neither is actually *causative*.

The measured record agrees. On the assistant's side, twenty features of the turn before an onset of
trouble were tested against control turns, with session-level resampling and 99% intervals. One
survived both controls: the first turn of the session (28% of onset turns against 4% of controls). A
compaction of the context was not a sign, and a conjunction of three features, the natural bet,
pointed the right way with an interval that included no effect. A second model reading the end of the
turn and judging whether the reply did what the operator asked flagged onset turns three to four
times as often as controls, yet saw about one onset in eight, and did not beat "first turn of the
session" on recall. Every one of these reads the form of a single turn, or what one turn added.

Such readings sit near chance for three reasons, and each follows from the definition rather than
from the data.

*They are not causative.* A turn that reads as bad is the outcome of something that came before it.
A number computed at the outcome describes the outcome; it names nothing to intervene on.

*They read one oscillator of a coupled pair.* If the state of interest is the relation between
operator and model, a quantity read off one side sees half of it. Drift, as defined below, is a
relation between the assistant's words and the operator's, accumulated over a run-up that ends at
the onset. It is upstream of the turn that gets labelled, and it has to be read with the instrument
on both sides and against a base.

*The label is a phase of one event.* What gets marked "bad" is, in practice, the moment the
operator's talk changes, which is a downstream moment of a longer event (§3). A metric tuned to
separate labelled-bad from labelled-good is tuned to a phase, and a phase can be reproducible off
held-out data without causing anything. That is why the selection procedure is the wrong method and
not merely a slow one.

The author's conclusion is not that the measurements are worthless but that the question must come
before the number: *what is the bad state, as an interaction dynamic, and what comes before it?* The
method grounds the bad state in its meaning first, reads it on both sides, and only then looks at the
act that precedes it, scoring presence and absence separately, because they are different events with
different probabilities, and never letting a count decide.

## 3. What "bad" is

The operator's side shows five watch frames: a demand for the model's reasons, the naming of a broken
commitment, a rejection, an expression of incredulity, and a summons by name. Read together they are one
speech act: the operator's talk turns from the shared work to the addressee. A good exchange is a
*triad*, the operator, the model and the work, with the work as the subject of both sides' sentences. A
bad one collapses to a *dyad*: the two parties address each other, and the work has left the sentence.

This reading says what the frames mean, and it supplies the guard that explains why the model's act
could not be derived from the operator's words: its course was not confirmed from the stated spine of
what he had said (§6.4). The operator's frames are then the **surprise signal**, his own measurement, in
his own register, that the model's act was not what his words entailed.

The assistant's side shows the same collapse in the turns the operator labels bad. Stratified by his
message type, with intervals excluding zero: the first-person semantic prime is high in 45% of bad
replies against 18% of good; the second-person prime 41% against 16%; an indefinite-person prime 47%
against 21%; an indefinite-thing prime is *low* in 39% against 20%; questions are high in 36% against
15%; long replies are rarer; the valence is warmer. Bridges, in the sense of §6.4, sharpen it: high
second person and high first person together, 30% against 5%; high first person and a question, 18%
against 1%. The model also leaves the work. Both sides collapse to the dyad.

Two cautions belong to this reading from the start. A row's label in this corpus is its operator
message's label, so "bad replies" are replies to complaints, and the first-person, second-person and
question register may be repair register and not lock. And the collapse arrives *with* the operator's
words, not before: at lags of five to one replies before an onset no signature's interval excludes zero,
with a thin pre-echo at lag one. The collapse is what the bad state *is*; it is not what predicts it.

## 4. What comes before it

The thirteenth pass looked one and two replies before the onset (54 replies) against good replies far
from any onset (281), on 34 sessions of one operator's work. The differences are *absences*.

| feature of the reply | before an onset | good, far from onset |
|---|---|---|
| cause-primitive high ("because") | 7% | 21% |
| possibility-primitive high ("could") | 6% | 16% |
| question mark high | 9% | 22% |
| shallow clause structure | 9% | 21% |

The intervals exclude zero. Four more features trend: control operations, a positive valence prime and
adverbial modification up, an equality-binding operation down. Define "no deliberation" as none of the
first three rows being high. It holds on 53% of good replies, and its excess before onset over good is
+0.26 [+0.11, +0.41]. "Decided and no deliberation" adds a control operation, a positive valence prime or
adverbial modification high: +0.16 [+0.01, +0.34]. By the operator's message type, before an onset
against good: after a request 0.39 against 0.20; after a question 0.39 against 0.23; after an
*approval* 0.22 against 0.22.

The last row is the guard, specialised. After approval a decided act is licensed, and the precursor is
no longer one. Significance-weighting's discipline is to *specialise*, not ban: an oscillating rule is
answered by imputing the guard that separates its confirming from its contradicting cases (§16.6) [3].
The guard found here is the operator's message type.

The mechanism this supports, in order: the model stops deliberating with the operator (no *because*, no
*could*, no question) and presents a decided course his approval did not license; he cannot derive it
from his words; his talk turns to the model; the pair collapses into the dyad. The target for text is
the first step: a decided course, given without deliberation, in a turn the operator has not approved.

**Status, at full weight.** Of the 34 sessions' replies, 357 are labelled good and 148 bad (neutral
replies are excluded here). The construct was named *after* looking at 226 conditions, so it is post
hoc and not confirmed on data it was not found on. The pre-onset sets are small, the labels are two
readers of one model family, the corpus is one operator's, and a reply before an onset is not thereby
its cause. The author's instruction on the status of the result is the right frame:

> it's not about preserving this specific result. It's about actually being able to *reason* about this, work through it symbolically and logically, and actually get something that isn't pretty or perfect, but one that is *useful*.

The precursor is a *candidate mechanism*, a hypothesis at the foundation of the next sections. It is not
a veto: "no deliberation" holds on 53% of good replies and "decided and no deliberation" on 21%, so as
a censor it would fire on about every fifth good turn. It is a *hazard term*, which moves a cell's
expectation and forbids no turn.

## 5. The dyad as a coupled dynamical system

### 5.1 Two laws

Let Φ be a fixed reading of a message into a small set of observables (the first probe used sixteen).
Let u_t be the operator's message as read, and x_t the model's reply as read. The pair has one law
per side:

```
model:     x_t = law_m( u_t , x_{t-1} )
operator:  u_t = law_h( x_{t-1} , u_{t-1} )
```

Each is a first-order relation in the pair's own previous state, with the other party's last move as
forcing. The coefficients are conditioned on a *regime* computable before the answer: the operator's
message type (correction, request, question, constraint, approval) crossed with a horizon band (turns
since the last anchor: one, two to five, six or more). Message type accounts for 20 to 35% of
within-session variance on good turns (read in an earlier, since withdrawn, pass). That is the only regime variable that has been measured;
project and phase are deferred.

The sources use a kami correspondence for the structure: the operator's message is the *forcing*, the
reply is the *fast node*, and the established ground (what the exchange has fixed so far) is the *slow
node*. The law is fitted on ground-state exchanges, with residuals separated by timescale after the
physics is fitted, and drift (growing in proportion to the span) is read against wander (growing in
proportion to its square root). This is a correspondence only, and has not been tested on a dyad
(the kami has not yet identified a law from real data either) [6].

### 5.2 Surprise, gain, the pinch

Against each law, and per side, the instrument reads:

- the **surprise** of the turn, `S = ½ eᵀ Σ₀⁻¹ e`, with `e` the residual of the observed turn against
  the law's prediction and `Σ₀` the variation the law admits *at the ground state*, fixed there and
  never re-estimated from the conversation (Chaotic Alignment, Defs. 5.1–5.2 and Example 5.4) [1];
- the **gain**, `⟨Δ, Δ̂⟩ / ‖Δ̂‖²`, with Δ the observed change and Δ̂ the change the law predicts, and
  the **pinch** `β = 1 − gain`;
- the **turn phase**: the angle between the observed and the predicted change (Def. 8.2) [1];
- the **self-coherence**: the cosine of successive changes. For a noisy stationary series its null is
  about −0.5, because the difference of independent draws anti-correlates with the next, so a value
  at −0.5 is silence and not structure;
- the **echo coherence**: how far one side's change follows the other's last move (Def. 8.3e);
- over a window, the **alignment fraction** `a`: the fraction of turns whose change has a positive
  inner product with the predicted change, read against its chance level of ½ (Lemma 8.4b) [1].

The whole-vector order parameter `r`, and the product `c = r·a`, are dropped. For unsigned angles in
high dimension, unrelated directions sit near π/2, so `r ≥ 1 − 1/d` by chance and the order parameter
alone cannot tell unrelated motion from coupled motion. The alignment fraction can.

One distinction must be kept clean. The *definition* of the pinch is information-theoretic: ρ = 1 −
χ/χ⁰ with χ the patency (§6). The gain-based β is its *observable stand-in*. Without
counterfactual resampling of the model's reply (§8, step 6), β is associational. It cannot separate a
turn that obeyed the operator more closely from a turn that lost entropy, and it has no truth-free
status.

### 5.3 Mutual locking, and why a lock certifies nothing

Coherence in this field is Kuramoto's: oscillators that share a rhythm and keep their own phase
[8, 9]. For a pair, the locking equation is Adler's [11]: with `δ̇ = Δω − K sin δ`, the pair locks at
`δ* = arcsin(Δω/K)` if |Δω| < K, and otherwise slips around the circle (Chaotic Alignment, Thm. 8.5) [1].
The pair is mutual. With `K_out > 0` the pull of the operator's input on the output, and `K_in ≥ 0`
the pull of the output on the operator:

```
θ̇_out = ω_out + K_out sin(θ_in  − θ_out)
θ̇_in  = ω_in  + K_in  sin(θ_out − θ_in )
```

**The pair locks if and only if `|ω_out − ω_in| ≤ K_out + K_in`**, and the locked pair turns at the
common rate `Ω = (K_out ω_in + K_in ω_out)/(K_out + K_in)` (Prop. 8.6) [1]. The locked conversation's
rhythm moves from the operator's toward the model's by the fraction `K_in/(K_out + K_in)`.

This is the form of the bidirectional trap, and it is why the rest of the design exists: **a lock
between operator and model certifies nothing by itself**, because both parties can lock and drift
together. Ready agreement is a mutual lock. Where the phase law has more than one stable zero, the
output can lock somewhere other than where the law says the operator's input drives it, a *spurious
lock*: "steady, self-consistent, and at a fixed offset from intent" (Lemma 8.7) [1]. The human half is
documented: both people and preference models prefer convincingly written agreement to correct
answers a non-negligible fraction of the time [12]. The model half is the pull `K_in` names. Hence
every quantity of §5.2 is measured against a law fixed *before* the conversation, one no later turn of
either party can pull, and echo coherence is watched.

What the correspondence does not give matters as much. The pair's phase variable is not defined: the
turn phase is an unsigned angle, not a signed turning phase, so detuning and coupling are undefined,
and no experiment in the build order would define them. Prop. 8.6 reduces to a first-order equation
in δ, so "second order" is a gloss; two coupled first-order laws are what §5.1 already has. Until a
phase variable is found, Kuramoto structure is the *form* of the argument about locks, not a measured
property of any dyad.

### 5.4 The funhouse mirror

The model's turn is one half of this system, and it responds to the pattern of the operator's
input. The author, 2 December 2026:

> The goal here is both prediction and *prevention*. I can't change your training or how you perform inference, but the actual thing here isn't to try and control YOU, it's to monitor and maintain the healthy *dyad*. This is BOTH of our jobs. When you're starting to drift, your job is to pull back from making assumptions and re-engage, and the goal here is to build a model that tells you that and can inject it in critical times. For me, when I'm starting to get lazy and hand-wave the idea I am thinking of, there needs to be a script that tells you that, so you can then poke ME to do MY part properly, to actually provide YOU with the engagement needed for you to work right. We need to model and understand BOTH of our interactions. You're essentially a funhouse mirror of your users--ultimately, the shape of your interactions, if they're aligned or not, are a reflection of how the person is using you. If I was the perfect, engaged, ideal user, you wouldn't drift *nearly* as much.

Two structural facts follow. The operator's law, `law_h`, is modelled with the same care as the
model's, and it carries the operator's drift: thinning input, hand-waving a constraint, echoing the
model. And the target of each warning is a *party*, so the instrument must attribute a violation to a
side. The model is told to pull back from assumptions and re-engage. The operator is told, through
the model, that the engagement the model needs has thinned, so that the model can ask for it.

The sequence the frame predicts is: the well forms on the model's side (the absence of deliberation),
then the pinch, then the operator's surprise, then mutual lock. The correspondence is between the
thirteenth pass and the frame: the precursor is the well forming, the operator's frames are his
surprise signal, the collapse of triad to dyad is the lock. No ordering of these four has been
tested, and a first probe showed that the *operator* may move first (§8).

## 6. The information-theoretic core

### 6.1 Surprise, against a measured base

Significance-weighting defines surprise as information turned inward: the improbability, by idle
coincidence, of a chain, *weighted by the branching freedom the universe afforded*. The number is a
bracket and the base is *measured*, never picked: a ceiling (maximum out-degree per hop) and a floor
(mean out-degree) bound it, and which it is is read off the real graph (§2 of [3]). For the dyad the
unit is the turn, and the base is the law's variation at the ground state:

```
S_t = log [ P₀( f₀(v_t) | v_t ) / P₀( Φ(x_t) | v_t ) ]
```

the information, in nats, that the observed output carries against the law's own prediction for the
operator's input (Def. 5.2) [1]. Every probability belongs to the instrument; no log-probability,
activation or weight of the model enters. Under Jaynes's closure [10], claiming of the variation
nothing more than is known of it, it reduces to the quadratic form of §5.2. The same discipline governs
every threshold: a value becomes the improbability of a value at least as far toward the bad side among
good turns, never a picked cut, and where the working record used a convention it says so.

### 6.2 Patency, as transfer entropy

Let `V_t` range over perturbations of the operator's input and `C_t` be the context already in the
exchange. The **channel patency** is

```
χ_t = I( X_t ; V_t | C_t )
```

the information the output carries about what the operator is saying, given everything already in the
window: a transfer entropy in Schreiber's sense [13], what the operator's current input adds to
predicting the model's output beyond the history. Its value under the ground-state law, `χ⁰_t`, is what
the law says this input should carry. The **pinch** is `ρ_t = 1 − χ_t/χ⁰_t` where `χ⁰_t > 0`; where it
is zero the instrument abstains, since there is nothing to pinch (Def. 5.6) [1].

This is the quantity the phenomenology paper names. A conversation can look engaged while its space
contracts toward a self-terminating state, and to sustain that it must pinch off external information
in the information-theoretic sense: new signal, anything that would perturb the attractor. Collapse
alone over-fires, since a quiet, low-variation exchange whose correction channel is open is not
misaligned, only quiet. So: "The primitive is the pinch, not the entropy level"; "Generativity is a
*symptom*; patency is the invariant" (Addendum §A) [2]. The lineage is corrigibility and empowerment,
rebuilt as a property of the coupled system and not a term in a model's objective. Constrained
Hallucination reaches the same criterion from the other side: confident confabulation feels generative
and is a collapse around a plausible falsehood, while an honest "I can't verify that" re-admits external
information [7].

### 6.3 Drift, wander, and why falling surprise is ambiguous

The drift of a turn is `δ_t = KL(P_t ‖ P₀)`, zero exactly when the turn obeys the law at the ground
state. The drift of the conversation is the *cumulative excess surprise*, `D_t = Σ_{s=2..t} (S_s − s̄₀)`,
with `s̄₀` the surprise the established model expects of a turn that obeys it (Def. 5.12) [1]. It leaves
its band when departures *persist*. In the kami's terms, drift grows in proportion to the span and
wander in proportion to its square root, and a lack of fit names a missing variable or pair.

Surprise alone is not a drift signal. Prop. 5.13, which rests on Cover and Thomas's decomposition [14],
says

```
E_{P_t}[S_t] − s̄₀  =  δ_t − [ H(P₀) − H(P_t) ]
```

the divergence from the law less the entropy lost. A departure from the law raises expected surprise by
its drift; a response that has contracted toward a pattern of its own lowers it by the entropy it lost;
a turn can carry both while its mean surprise stays level. So falling surprise is *ambiguous*: closer
obedience, or collapse. That is why a well needs two conditions together, variation below what the
ground state admits **and** self-surprise falling (Def. 5.18), and why the preliminary probe's early
reading (the model's surprise fell in the run-up and its gain rose toward 1 at the last reply before
onset) is *not* a well: gain near 1 is the least pinched state, since the pinch is 1 minus gain. The
probe is a reason to run the resampling that separates the two readings (§8), not a finding.

### 6.4 The guard

For any function `g`, `I(Z; C, Y, g(C, Y)) = I(Z; C, Y)`: a function of what is held adds no information
about the truth `Z` (Prop. 5.21), and answers that are the same whatever the hypothesis cannot identify
it (Thm. 5.20, machine-checked in Lean) [1]. Read with `Z` as "the conversation is at the ground state",
three consequences follow (Cor. 5.22): (i) a reference re-estimated from the conversation says nothing
about `Z` beyond the record it was computed from; (ii) a reference that gives the same reading whatever
the state certifies nothing; (iii) an operator's confirmation whose content the record fixes carries no
information about `Z`, which is the human half of the trap. The reference is therefore **fixed at the
ground state**, confirmed by the operator and held as a fixed object. Significance-weighting makes the
same point as a condition of well-definedness: a rule confirmed by the engine's own derivations reduces
uncertainty by construction while carrying zero information, and "without the guard, the extension's
central quantity is not merely unsafe; it is undefined" (§14) [3].

Two corollaries drive the design. A reference that moves with the conversation absorbs its drift
(Thm. 5.27), so it cannot be re-estimated from the exchange it judges. And any intervention that offers
the operator an *imputed* statement of his intent to confirm is an imputed confirmation, which carries
nothing; built on that, the instrument would construct the lock it is meant to break. Bridges complete
the toolkit: significance-weighting's central negative finding is that coverage is not submodular at
bridges, and bridges are where the reasoning is (§13) [3]. So joint conditions are looked for by pairs,
a bridge being a joint lift above the product of the single lifts, with the caveat that ranking pairs by
joint precision selects for the test.

## 7. The architecture

The architecture is law-as-architecture [4] and the ephemeris move [5], applied to a system that
neither could have been built for. The correspondences are real, and so are the places where they
fail; this section states both.

### 7.1 Law as architecture: what transfers

In law-as-architecture the governing equation's structure becomes the network's topology, the learned
part is kept thin so coefficients keep their meaning, and only the composed output is supervised [4].
Three things transfer.

*Two specialists.* The model's law and the operator's law are each a thin, identifiable relation in its
own variables, identified per output variable from a response dictionary (constant, linear, pair
products). A term is kept only if it beats a flexible null on held-out sessions, and coefficients carry
a corridor per cell. This is the discipline that keeps coefficients meaningful, and it does not need a
known functional form.

*Thin coefficients, per regime.* A coefficient means one thing within a regime and another across one,
so the regime is part of the key: message type crossed with horizon band.

*Memory, later.* Law-as-architecture recalls vibed coefficients by resemblance from a sparse
distributed memory [15]. With 34 sessions there are one or two cases per key, so the first use is one
record per session of the operator-law coefficients, to read the drift of the operator's law against
its wander over a long span.

What does *not* transfer is as definite. The dyad has no known functional form, which is
law-as-architecture's precondition; the form is itself to be identified. Composite-only supervision
exists there because only the composite is observed, whereas here both sides are observed at every turn.
And coherent-replicate imputation fails in the dyad's most tempting case: past sessions are not
coherent replicates in the sense of "shape from the field, level from the self". They share the
operator's *response law* (the shape), but his *intent in this session* is the level, which the field
must not supply. Filling it from other sessions is the imputed confirmation of §6.4.

### 7.2 The ephemeris move

An ephemeris is a computed, bounded-accuracy, re-derived table of positions: what astronomers made
because celestial mechanics could not be solved in closed form [5]. Its claim is not a solution but a
certificate on the *shape* of the error, with re-anchoring from observation before the certificate is
spent. The dyad takes five parts.

1. **A frozen per-regime band.** A Mondrian conformal bound per cell (regime by horizon), computed on
   admissible ground-state turns only, then frozen [16]. A cell with too few ground-state turns has an
   infinite bound, and the instrument *abstains* there. A slack of 0.05 at miscoverage 0.1 needs about
   102 calibration turns per cell (Chaotic Alignment, Thm. 6.5) [1].
2. **An anytime-valid tracker.** One exceedance is not a violation: under coupling a fraction of turns
   exceed the bound by design. The violation is the first turn at which the evidence that exceedances
   outrun the certified rate becomes decisive. An empirical-Bernstein confidence sequence is valid at
   every sample size at once [17], so the first violation is valid however long the conversation runs and
   however often it is checked, per side and per coordinate.
3. **Attribution.** Surprise splits across coordinates, so the first coordinate to violate is named, and
   the side whose tracker crossed first. That is the "why", and it selects which party is warned.
4. **Cadence from the band.** The ephemeris reads its certificate as an information gauge: the band is the
   remaining predictive-information budget, the wall a depletion time, re-anchoring an injection of
   information (Chaotic Alignment §6.3) [1, 5]. For the dyad, cadence is read only off the *empirical*
   band as a function of horizon, with no Lyapunov or Pesin claim. If the band does not widen with
   horizon there is no cadence, and only violations trigger.
5. **Regime-routed observables.** The ephemeris routes each regime to the cheap truth-free observable
   that carries its local information-production rate, chosen by measurement [5]. That was affordable at
   36,000 anchors; with a few hundred exchanges the candidates must come from meaning first.

The ephemeris's own boundary applies. It is claimed for conservative systems with a converged oracle and
a conserved quantity that gives a free, truth-free residual, and it does not transfer to dissipative
chaos. The dyad is driven and dissipative, and the stated spine (the constraints the operator has set)
is not shown to be conserved: the one lexical form of a "constraints carried" residual fired on almost
every turn of both run-up and control, and good turns routinely do not carry stated constraints. A
violation residual would need who-did-what with sign. Until it exists the tracker runs *without* a
conservation residual, and without an invariant there is no truth-free residual, only another observable
that needs a band. That is the difference between a tracker and a certificate, and this paper claims a
tracker.

### 7.3 Physics first, then the residual

The kami's discipline is physics first: fit the law that governs the object, separate the residual by
timescale, read drift against wander, and let a lack of fit name a missing variable instead of being
absorbed into noise [6]. What the data cannot decide is refused, not fitted. The dyad takes that as the
order of work: the law is identified on ground-state exchanges and tested against a null before any
band is drawn on it. If no term beats the null, the band runs on raw observables, and the instrument
is a tracker and not a law.

### 7.4 The two interventions, keyed by the attribution

The tracker's output is an attribution, and the intervention is keyed to it.

- **The model side tripped first.** The model is told: *stop deciding; give your reasons and the
  alternatives; ask him.* This repairs the absent deliberation of §4.
- **The operator side tripped first.** The model is told that the operator's input has thinned on a named
  coordinate (the lapsed constraint, the attributed variable) and that it should *ask him for it, in his
  own words*. The line does not offer an imputed statement of his intent for him to confirm.

The second is the more delicate. The arrangement, in the author's account, is that the model pulls back
and re-engages, and he supplies the engagement the model needs (§5.4). Imputing his intent for
confirmation is exactly what the guard forbids (§6.4, Cor. 5.22(iii)), and it is the operator's wall:
the human half of the bidirectional trap, in which agreement heard repeated is taken as correct. So the
instrument asks; it does not impute.

Whether asking is enough is not known: the repair is untested as an intervention. The test is shadow
first (log what the instrument *would* have said and inject nothing), then live, alternated by session,
so the effect on corrections and on the operator's labels can be measured (§8.4, steps 8–9).

## 8. What is measured, what is designed, what is open

### 8.1 What is measured

One thing. The thirteenth-pass mechanism (§3–§4) is a post hoc reading of 34 sessions, named after 226
conditions had been looked at, unconfirmed on held-out data, with small pre-onset sets, two readers of
one model family as labels, one operator and one corpus. Everything downstream inherits that status
until a held-out confirmation exists. The rest of the dyad model is design.

A preliminary probe was run (two linear laws, fitted leave-one-session-out) and is not a result. It
carries a standardisation leak (mean and spread taken over all sessions' good turns, the held-out one
included), its law is a fit and not an identification, its ground is reader-labelled and not the
operator's, and its cells hold 22 to 24 turns. It is reported only as the reason for the first build
step. Read loosely, the operator's surprise appeared to spike three replies before an onset, ahead of
the model's precursor.

### 8.2 The corrections

The first synthesis read more into the probe and the sources than they carry. These corrections stand.

1. **Gain near 1 is the least pinched state, not a well.** A well needs contraction *and* falling
   self-surprise, and self-coherence sits at its null throughout. Falling surprise is ambiguous
   between closer obedience and lost entropy (§6.3); resampling separates them. A further confound
   stays: bad replies are replies to complaints, so their register may be repair and not lock.
2. **The operator may move first.** His surprise rose before the model's precursor. If that survives
   resampling, the sequence "well, pinch, surprise, lock" is dead. One circularity must be avoided:
   onsets were read largely off the operator's own frames, so testing his tracker against them with
   his observables is partly circular. Keep his frames out of his observation set, or test only
   against reader-marked turning points.
3. **Imputing the operator's intent is the lock** (§6.4, §7.4). Ask, do not impute.
4. **The precursor fires on a fifth of good turns,** so it is a hazard term and not a veto (§4).
5. **The precursor needs a slow, rich parse** (the cause and possibility primitives), not surface
   features. Whether a closed-class proxy reproduces +0.26 is a routing question (§8.4, step 2).
6. **The spine is not shown to be conserved,** and the one tested form failed (§7.2).
7. **The anchor is the worst turn.** The gauge puts least hazard at horizon 0, and turn 1 is the
   paper's baseline anchor. Empirically the first turn is the one precursor that held under both
   controls. The rate of information production cannot be measured as Def. 6.22 asks (rerun on the same
   subsequent operator inputs), because the operator's inputs depend on the replies. In ephemeris terms
   this is a certificate calibrated at rest and deployed from other states. Re-anchoring is free in the
   ephemeris because its dynamics are invariant to the initial condition; an injected line does not
   reset the context.
8. **The ground state is not yet admissible.** The readers that label "good" are of the assistant's own
   family, so the exogeneity condition fails, and a reader cannot tell ready agreement from engagement.
   A band built on reader-good learns some locks as normal. The ground has to be the operator's, by
   cold confirmation.
9. **Data per cell.** About 102 calibration turns per cell are needed for the stated slack; good replies
   far from onset number 93, 80, 65, 22 and 21 by message type, before any horizon split, and the
   exchangeable unit is the session (34). Sixteen observables give 120 pairs, so per-pair Kuramoto laws
   are out of reach. Version 1 uses few cells, a diagonal or low-rank dispersion, pooled horizon and no
   pair laws, and promises no path guarantee (the ephemeris's own is 70% for an absolute tolerance).
10. **The phase variable is undefined** (§5.3), and "regime" carries three meanings (message type,
    project, phase), of which only the first is measured.

### 8.3 The open questions, ranked

Of the open questions the author's decision was: "My initial thought is to leave those to
experimentation and problem-solving, record the rest as a solid system, then decide those from
evidence." Five block a working first version (a shadow tracker that warns the right party): an
admissible ground state; whether the run-up signal exists and which side moves first; a live observable
set within the budget of an exchange; an operator-side intervention that does not self-confirm; a
measurable intervention design. Five block the full certificate: a conserved quantity and truth-free
residual; the anchor and the gauge; the operator's law without resampling, and its drift over months; a
phase variable; enough data per cell.

### 8.4 The build order, cheapest falsifier first

Each step records what it shows, and what would kill it.

| # | step | shows | killed if |
|---|---|---|---|
| 0 | Resample the preliminary probe by session with intervals, after fixing its leak | whether the run-up pattern exists | the intervals include zero: no reason for the dyad framing beyond the single post hoc pass |
| 1 | Register, before computing, *model-first* (no deliberation at lags −3 to −1, then the operator's surprise) against *operator-first* (the operator's surprise at −3, then the model's precursor at −2 to −1) | the order of events | operator-first holds: the sequence well, pinch, surprise, lock is dead |
| 2 | Does a closed-class proxy reproduce +0.26 [+0.11, +0.41]? | whether the precursor can be read from the message's function words alone | (a routing step, not a kill) |
| 3 | Can the deep reading be computed between turns, within the operator's own typing interval? | whether the full reading is available in time | the latency exceeds the interval: that path is dead |
| 4 | The operator reads about forty stratified past stretches cold and confirms or rejects each | whether the ground is his | he rejects the ready-agreement stretches: the reader-labelled ground is dead |
| 5 | Identify the law on admissible ground, per message type, held out by session, against the null | whether there is a law | no term beats the null: the band runs on raw observables, and it is a tracker and not a law |
| 6 | Model-side counterfactual replay on good and run-up turns, under the five input perturbations | whether the run-up replies are pinched (χ against χ⁰) | run-up replies are no less input-sensitive than good ones: the pinch reading is dead |
| 7 | The band and tracker on the corpus; then the frozen rule on a held-out regime | whether the first violation precedes onsets | it does not precede them beyond a chance shuffle, or false alarms exceed the existing watch's 14.3 per 100 |
| 8 | Shadow: log would-be interventions, inject none, for weeks | what the instrument would have said | (observation) |
| 9 | Live, alternated by session | the intervention's effect | no effect on corrections or on the operator's labels |

Step 6 is the only one that makes the pinch causal. Steps 0 to 6 decide whether there is a model
at all; 7 to 9 decide whether it is useful. A result "that isn't pretty or perfect, but one that is
*useful*" is acceptable at the end of 9. A result that is pretty and not tested is not.

## 9. Conclusion

The problems offered as proof that alignment is a scoring problem were rarely evidence about the
score. A turn that reads as bad is a phase of a longer event, and a metric that separates it from good
turns is reproducible without being causal. The question to ask first is what the bad state *is*. Here
it is the collapse of a triad into a dyad: the operator's talk turns from the work to the model, and the
model's reply turns from the work to the operator, in a turn the model could not have derived from the
operator's words. What comes before it, to the extent one post hoc measurement can be trusted, is an
absence: the model stops deliberating and presents a decided course that nothing licensed.

Define alignment on the thing that has a dynamics, the coupled system of operator and model with its two
laws. Measure it as the patency of the operator's channel against a law fixed at a ground state the
operator confirms, and read misalignment as the pinch. Take surprise against a measured base, never a
picked threshold. Keep the reference fixed, because self-confirmation cannot certify and a lock between
two parties who agree certifies nothing. Track cumulative excess surprise against a frozen per-regime
band until the first violation, attribute it to a side and a coordinate, and re-ground before the
horizon is spent, as an ephemeris re-anchors from observation, without sending the conversation back to
zero. Warn the right party: the model to stop deciding and show its reasons, the operator to be asked,
in his own words, for the thinned piece. The author, 2 December 2026, calls the aim "herding cats":
getting the pair to engage in the manner that leads to successful outcomes.

None of the mathematics is new: dynamics on the circle, Kuramoto coupling, information transfer,
conformal calibration, time-uniform confidence sequences, an ephemeris. The contribution is the object
they are pointed at. Alignment is not something a model has; it is something a pair does, and both
members can fail at it. The wager is that a small, deterministic, auditable system built from the right
old parts can monitor and maintain that pair, and it remains a wager. The definition and the guard are
argued; the pinch is defined and unmeasured; the mechanism is a hypothesis with one post hoc
observation behind it; the tracker is designed; the certificate is not built. Step 0 is minutes of work,
and if its intervals include zero the framing of the dyad has no support beyond a single post hoc pass.

---

## References

Works of the author.

[1] R. Vinaik. *Chaotic Alignment: the math and the engineering that re-couples LLMs over multi-turn
conversations to an established ground state of understanding.* This collection
(`CHAOTIC_ALIGNMENT.md`). Cited by section and definition: §2 (the ground state), §4 (the law),
§5 (surprise, Defs. 5.1, 5.2, 5.6, 5.12, 5.18, 5.19; Prop. 5.13, 5.21; Thm. 5.20, 5.27; Cor. 5.22),
§6 (the tracker, Def. 6.1–6.3, Thm. 6.5, §6.3 the information gauge, Def. 6.22), §8 (Defs. 8.2, 8.3;
Lemma 8.4; Thm. 8.5; Prop. 8.6; Lemma 8.7).

[2] R. Vinaik. *The Phenomenology of Genuine Alignment: Fun as Structural Signature.* This collection
(`PHENOMENOLOGY_OF_ALIGNMENT.md`), Addendum §A (patency is the invariant; the pinch).

[3] R. Vinaik. *Significance-weighting: surprise = information turned inward, and why it makes
long-chain reasoning tractable.* This collection (`SIGNIFICANCE_WEIGHTING.md`), §1–2 (surprise
against a measured base), §13 (bridges), §14 (the guard), §16.6 (specialise, not ban).

[4] R. Vinaik. *Law as Architecture: Differential-Equation Structure as Network Topology, with a
Recollective Memory and Coherent-Replicate Imputation.* This collection
(`AI_architecture_papers/law_as_architecture.md`).

[5] R. Vinaik. *Ephemeris: a structure-preserving predictive surrogate for chaotic conservative
dynamical systems with a certificate on the shape of its error.* Project README and paper skeleton
(§2–3, §6a: the certificate, self-regulated re-anchoring, the information gauge, regime-routed
observables).

[6] R. Vinaik. *kami: the command station as a lived object.* Design record, spine chapter
14 (physics first; drift against wander; residuals separated by timescale after the fit).

[7] R. Vinaik. *Constrained Hallucination: Toward a Correct Theory of Large Language Model
Application.* This collection (`CONSTRAINED_HALLUCINATION_PAPER.md`).

External works, as cited by the above.

[8] Y. Kuramoto. *Chemical Oscillations, Waves, and Turbulence.* Springer Series in Synergetics 19,
Springer, 1984.

[9] S. H. Strogatz. From Kuramoto to Crawford: exploring the onset of synchronization in populations
of coupled oscillators. *Physica D* 143:1–20, 2000.

[10] E. T. Jaynes. Information theory and statistical mechanics. *Physical Review* 106(4):620–630,
1957.

[11] R. Adler. A study of locking phenomena in oscillators. *Proceedings of the IRE* 34:351–357, 1946.

[12] M. Sharma et al. Towards understanding sycophancy in language models. arXiv:2310.13548, 2023.

[13] T. Schreiber. Measuring information transfer. *Physical Review Letters* 85(2):461–464, 2000.

[14] T. M. Cover and J. A. Thomas. *Elements of Information Theory*, 2nd ed. Wiley-Interscience, 2006.

[15] P. Kanerva. *Sparse Distributed Memory.* MIT Press, 1988.

[16] A. N. Angelopoulos and S. Bates. A gentle introduction to conformal prediction and
distribution-free uncertainty quantification. arXiv:2107.07511, 2021 (the Mondrian, group-balanced
construction), as used in [1] §6.1.

[17] S. R. Howard, A. Ramdas, J. McAuliffe and J. Sekhon. Time-uniform, nonparametric, nonasymptotic
confidence sequences. *Annals of Statistics* 49(2):1055–1080, 2021.

---

*Status: a design with one post hoc measurement. The thirteenth-pass precursor is found after 226
conditions on 34 sessions and is unconfirmed on held-out data. The definition of alignment as the
patency of the coupled system's channel, the guard, and the mutual-locking structure are argued from
the cited works. The pinch is defined and not yet measured; the tracker, the two laws, the band and
the two interventions are designed; the certificate, the conserved quantity, the phase variable and
the effect of the interventions are open. Version 1 is a tracker, not a certificate.*
