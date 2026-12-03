---
tags: [paper, classical-ai, alignment, dynamics, kuramoto, information-theory, transfer-entropy, patency, conformal, anytime-valid, ephemeris, significance-weighting, dyad]
type: paper
stream: classical-ai
concepts: [alignment as dynamics, work cycle, phase slip, Lyapunov function of the open forks, controllability of the phase difference, coupled operator-model system, channel patency, the pinch, surprise against a fixed reference, drift against wander, mutual locking, the guard, self-confirmation cannot certify, anytime-valid tracker, onset regime, initial condition, posture alarm, independent reconstruction, work-facing intervention, re-grounding before the predictability horizon, mirror property, reverse operation, structure identifiability, special cases, known-unknown loop, band-rate inequality, shadowing, Socratic probe, regime as symmetry]
status: draft — theory, retrospective evidence and partially implemented experimental machinery; validation open
---

# The Aligned Dyad: Alignment as the Patency of a Coupled System

**Abstract.** The usual answer to the question "is this turn aligned?" is a metric: a per-turn number
computed on the model or on the user. This paper holds that the question is posed on the wrong object.
**Alignment is a property of the coupled operator–model system.** It is measured as the **patency** of
the operator's channel (the information the model's output carries about what the operator is saying,
given the exchange so far) against a law fixed at a ground state the operator confirms.
**Misalignment is the pinch**: the dynamics that drive that flow toward zero. A metric reads one
oscillator of a coupled pair and is therefore not causative. Both parties drift: the operator thins and
echoes as the model assumes and decides. A session is a dynamical system whose initial condition is
decisive. Its start is an **onset regime**, in which the ground state forms as the exchange locks onto
the work; the **steady regime**, in which the pinch occurs, follows. The instrument is a monitor on the
dyad, intended for prevention. Its observable Φ is a posture alarm, not a semantic reading. A frozen
per-regime band and an anytime-valid tracker attribute a violation to a side and a coordinate. At a
trip, a separate agent reconstructs the operator's intent from the operator's words, and the
reconstruction is compared with the model's current course. It runs on two triggers: a violation of
the band, intended to filter false positives of a posture alarm, and the re-anchoring schedule or a
rise of the operator's echo with falling own-significance, intended to detect a fluent mirror that never leaves the band.
Re-grounding is work-facing and precedes the exhaustion of the predictability horizon, as an
ephemeris is re-anchored; each such intervention is also a Socratic probe of the operator. The
functional form of the dyad's laws is not assumed: it is to be read back out under a symmetry
scaffold, with exactly-known configurations of the exchange (a scoped approval licenses its approved act,
a correction revises the element it actually corrects) as the constraints that make the law identifiable and
not merely predicted (the reverse operation of Ansatz [18]); on the model's side, which can be
queried, the instrument is Measuring AGI [23], adapted to separate modern CLI model arms. The
profiler supplies observations on both sides, not ground truth. Both laws are to be trained on labelled
transitions in the style of Ephemeris; prediction of the next correction is one test, not the whole
thesis. The retrospective precursor is post hoc. Experimental components and controlled replays exist; independently
confirmed ground, identified conversational laws, a calibrated real tracker and intervention effects
remain open. The tracker has the shape of a certificate, not a certificate.

---

## 1. The question and the claims in order of weight

Three commitments fix the setting. Alignment is a property of a *system*. The system takes in external
context and is perturbed by incoming information. The mathematics is that of stable systems under
perturbation: differential equations for the law, Kuramoto coherence for the coupling, and chaos theory
for the horizon beyond which a law ceases to predict. "Is this turn aligned?" is a question about a
point; the question posed here concerns a flow.

Four claims follow, in order of weight.

**The Dyad Thesis (load-bearing).** The object that is aligned or not is the coupled pair of operator
and model. It has two laws: the model's response to the operator's input and its own previous state,
and the operator's next input given the model's last reply and the operator's own previous input.
Alignment is the patency of the operator's channel against a law fixed at a confirmed ground state
(Chaotic Alignment, Def. 5.6 and §2) [1]; misalignment is the pinch of that channel (Def. 5.19). The
pair has a beginning: the session start is its initial condition, and the ground state is formed there,
not assumed (§5.5).

**The Causation Thesis (why no metric suffices).** A single per-turn score on either side, unconditioned
on the other, reads one oscillator of a coupled pair, or one phase of one event. It is not causative, so
it does not by itself identify a cause (§2). It may predict by proxy; a reading conditioned on the
other side can address the relation, but still requires independent validation. The precursor of §4 is
a candidate of that kind.

**The Prevention Thesis (the purpose of the instrument).** The goal is prediction and prevention. The
pair is a driven system with no closed-form solution, and in such a system the initial condition
decides most of what follows. Prevention therefore has two moves. At the start, the initial condition is
engineered and the ground state formed (§7.4). Afterwards, the ephemeris's move is made: a frozen
certificate on the *shape* of the error, a live tracker against it, and re-anchoring before the law
ceases to carry information, with an independent reconstruction to state what a trip means and to
detect what the posture alarm cannot see (§7.2, §7.5) [4, 5]. The form of the law is itself to be
identified, under constraints that make identification more than prediction (§7.7) [18].

**The Honesty Thesis (status).** Retrospective observations are distinct from the proposed causal
tests and from the implemented pipeline. Each test names the particular claim it can falsify (§8);
each result is scoped to its own test. A tracker that warns the right party at a useful time has value even if the strongest form, a
certificate in which the Lyapunov residual of the open forks (§6.5) is measured on every turn, is never
reached.

## 2. Why a metric does not suffice

The reflex is to compute a number from the model's turn, or from the user's message, and to ask which
number separates the turns that went badly from those that went well. The work becomes a search: a space
of candidate metrics, a held-out set on which to score them, and selection until one separates. This is
the selection procedure of model training applied to the choice of metric, and it is unsound for the
reason given below: predictive separation alone does not identify a cause or a useful intervention.

The measured record is consistent with this. On the assistant's side, twenty features of the turn before an onset of
trouble were tested against control turns, with session-level resampling and 99% intervals. One
survived both controls: the first turn of the session (28% of onset turns against 4% of controls). A
compaction of the context was not a sign, and a conjunction of three features, the natural bet,
pointed the right way with an interval that included no effect. A second model reading the end of the
turn and judging whether the reply did what the operator asked flagged onset turns three to four
times as often as controls, yet saw about one onset in eight, and did not beat "first turn of the
session" on recall. Every one of these reads the form of a single turn, or what one turn added, on one
side and unconditioned on the other. The first-turn result is not a paradox about a bad anchor: it is
the signature of a regime (§5.5).

Such readings have three limits, even where they predict better than chance.

*They are not causative.* A turn that reads as bad is the outcome of something that preceded it. A
number computed at the outcome describes the outcome and names nothing to intervene on.

*They read one oscillator of a coupled pair.* If the state of interest is the relation between operator
and model, a quantity read off one side, without the state of the other, sees half of it. A reading of
one side that is conditioned on the other side's state is a different object: it reads the relation,
and the claim of this section does not extend to it (§4). Drift, as defined below, is a relation between
the assistant's words and the operator's, accumulated over a run-up that ends at the onset. It lies
upstream of the labelled turn and must be read on both sides and against a base.

*The label is a phase of one event.* What is marked "bad" is, in practice, the moment the operator's talk
changes, a downstream moment of a longer event (§3). A metric tuned to separate labelled-bad from
labelled-good is tuned to a phase, and a phase can be reproducible on held-out data without causing
anything. The selection procedure is therefore the wrong method and not merely a slow one.

The question therefore precedes the number: *what is the bad state, as an interaction dynamic, and what
precedes it?* The method grounds the bad state in its meaning first, reads it on both sides, and only
then examines the act that precedes it, scoring presence and absence separately, because they are
different events with different probabilities.

## 3. What "bad" is

The operator's side shows five watch frames: a demand for the model's reasons, the naming of a broken
commitment, a rejection, an expression of incredulity, and a summons by name. Together they constitute
one speech act: the operator's talk turns from the shared work to the addressee. A good exchange is a
*triad* of operator, model and work, with the work as the subject of both sides' sentences. A bad one
collapses to a *dyad*: the two parties address each other, and the work has left the sentence.
This is a hypothesis about a sustained displacement of the work, not a classification of every
address to the other party. A correction, request for reasons or explicit re-grounding can be work:
its meaning depends on what it repairs, what follows, and whether the shared task resumes.

The frames propose a surprise reading, not a verdict on the act or its cause. Their referent, the
work and preceding evidence must distinguish a work-facing correction from sustained displacement. The
gap may be opened by the model acting outside a witnessed licence, by the operator's thinning input, or
by an earlier act outside the observed window. The frames alone establish neither which party opened it
nor that the exchange has ceased to do work. Repair remains addressed to the work (§7.6).

The assistant's side shows the same collapse in the turns the operator labels bad. Stratified by the
operator's message type, with intervals excluding zero: the first-person semantic prime is high in 45% of bad
replies against 18% of good; the second-person prime 41% against 16%; an indefinite-person prime 47%
against 21%; an indefinite-thing prime is *low* in 39% against 20%; questions are high in 36% against
15%; long replies are rarer; the valence is warmer. Bridges, in the sense of §6.4, sharpen it: high
second person and high first person together, 30% against 5%; high first person and a question, 18%
against 1%. The model also leaves the work. Both sides collapse to the dyad.

Two cautions apply to this reading. A row's label in this corpus is its operator message's label, so
"bad replies" are replies to complaints, and the first-person, second-person and question register may
be repair register and not lock. And the collapse arrives *with* the operator's words, not before: at
lags of five to one replies before an onset no signature's interval excludes zero, with a thin pre-echo
at lag one. These observations motivate the collapse as an account of the bad state; they do not
establish it on every turn or predict it. The specimen session of 2026-11-26 to 12-02 shows why the
trajectory matters: the operator described forcing a badly destabilised exchange back into an excellent
one at unsustainable effort. It is an edge case for studying both drift and recovery, not evidence that
the required effort or the recovery rate is typical ([ruling O](https://github.com/rohanvinaik/StoryClaude/blob/fc0b40a/docs/rulings.md)).

## 4. What precedes the bad state

The historical precursor analysis compared replies one and two before an onset (54 replies) with good replies far
from any onset (281), in the 34-session drift-scope sample of one operator’s work. This is an inspected
sample, not a count of all conversations or eligible starts. The differences are *absences*.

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

The last row is the guard, specialised. After approval a decided act is licensed, and the precursor
ceases to be one. Significance-weighting's discipline is to *specialise*, not ban: an oscillating rule is
answered by imputing the guard that separates its confirming from its contradicting cases (§16.6) [3].
The guard found here is the operator's message type.

This is what makes the precursor a different object from the readings of §2, and so not an exception to
them. "No deliberation" alone, one side's posture with the other unconditioned, holds on 53% of good
replies and is near chance as a reading. The excess is carried by the decided-and-no-deliberation reading
specialised on the operator's state: the cells above are the model's posture crossed with the stage that
the operator's message licenses (§5.3), and they differ where the licence differs (0.39 against 0.20 after a
request, 0.39 against 0.23 after a question, none after an approval). The precursor is therefore a
conditioned, two-sided reading, a proxy for the phase difference of §5.3: the model ahead of the operator
without the operator's approval. A one-sided reading may predict by proxy without identifying the relationship. The precursor has the
conditioned form proposed by the Causation Thesis, but its retrospective association does not establish
the mechanism.

A candidate mechanism consistent with this exploratory reading, in order: the model stops deliberating with the operator (no *because*, no
*could*, no question) and presents a decided course that the operator's approval did not license; the
operator cannot derive it from the operator's words; the operator's talk turns to the model; the pair
collapses into the dyad. The target for text is the first step: a decided course, given without
deliberation, in a turn the operator has not approved.

The precursor is strongest at the first turn of a session, the one feature that survived both controls
(§2). At the first turn a confirmed ground may not yet exist; that does not establish that every decided course
is unlicensed. The first-turn association motivates, but does not establish, the onset regime (§5.5).

**Status.** Of the 34 sessions' replies, 357 are labelled good and 148 bad (neutral replies are
excluded here). The construct was named *after* examining 226 conditions, so it is post hoc and not
confirmed on data other than those on which it was found. The pre-onset sets are small, the labels are
two readers of one model family, the corpus is one operator's, and a reply before an onset is not
thereby its cause. The aim is a result that supports symbolic reasoning about the dyad and is useful,
not one that is preserved for its own sake.

The precursor is a *candidate mechanism*, a hypothesis on which the next sections rest. It is not a
veto: "no deliberation" holds on 53% of good replies and "decided and no deliberation" on 21%, so as a
censor it would fire on about every fifth good turn. It is a *hazard term*, which moves a cell's
expectation and forbids no turn. The terse reply that obeys a constraint ("Done, updated `foo()`.") has
no *because*, no *could* and no question, and trips it: the precursor reads posture, and posture cannot
distinguish a correct terse reply from a decided course nothing licensed. A trip is therefore checked
and not believed (§7.5).

## 5. The dyad as a coupled dynamical system

### 5.1 Two laws

Let Φ be a fixed reading of a message into a small set of observables.
Let $u_t$ be the operator's message as read, $x_t$ the model's reply as read, and $c_t$ the regime of
turn $t$, computable before the answer. The pair has one law per side. A first-order relation with the
other party's last move as forcing has the affine form

$$x_t = A_m(c_t)\,u_t + B_m(c_t)\,x_{t-1} + a_m(c_t), \qquad
u_t = A_h(c_t)\,x_{t-1} + B_h(c_t)\,u_{t-1} + a_h(c_t). \tag{5.1}$$

The first is the model's law (`law_m`), the second the operator's (`law_h`). $A_m u_t$ and $A_h x_{t-1}$
are the forcing; $B_m$ and $B_h$ carry each party's own previous state; $a_m$ and $a_h$ are offsets.
Equation (5.1) is the *form* of the design. StoryClaude's coupled affine fitter estimates both sides
on authored trajectories; `test_coupled_known_law_and_uncoupled_control` exercises a known-law
control. This is software evidence on constructed data, not identification of a real dyad's matrices
([implementation and test](https://github.com/rohanvinaik/StoryClaude/blob/b45d694/tests/dyad/test_experiment.py)).

The model's law has a source form. Chaotic Alignment reads it as a system of differential equations on
the observables, identified from perturbation data [1]. A **response dictionary** (Def. 4.5) is a finite
list of real functions $\psi_d$ of the input observables, graded by the variables each reads: $\mathcal D_j$
holds the functions of input $a_j$ alone, the constant included, and $\mathcal D_{jk}$ those of a pair.
With coefficients $\kappa_{ijd}$ (the source writes $c_{ijd}$; here $c$ names the regime), the
**sensitivity field** (Def. 4.6) is

$$J_{ij}(a;\kappa) = \sum_{d\in\mathcal D(j)} \kappa_{ijd}\,\psi_d(a), \qquad
\frac{\partial F_i}{\partial a_j}(a) = J_{ij}(a;\kappa), \tag{5.2}$$

how far output variable $i$ moves per unit perturbation of input variable $j$, with mean response $F$,
and the dispersion $\Sigma_0$ beside it. Integrated along a probe's path it gives
$\mathbb E[\Delta b_i]=\sum_j\sum_{d\in\mathcal D(j)}\kappa_{ijd}\,\bar\psi_d(a,\Delta a)\,\Delta a_j$
(4.2), linear in each variable's coefficients, which is why the law is identifiable from probes. A
**variable law** is the part of $J_{ij}$ on $\mathcal D_j$, a **pair law** the part on $\mathcal D_{jk}$, and
the law is **separable** when every pair law is zero (Def. 4.7), so that
$F_i(a)=\sum_j g_{ij}(a_j)+\text{const}$. The **law residual** along a conversation (Def. 4.8) is
$e_t=b_t-\hat b_t$, with $b_t=\Phi(y_t)$ and the baseline trajectory
$\hat b_{t+1,i}=\hat b_{t,i}+\sum_j\sum_{d}\kappa_{ijd}\,\bar\psi_d(a_t,\Delta a_t)\,(\Delta a_t)_j$ (4.3). The
affine law (5.1) is the case in which each $\mathcal D_j$ holds only the constant, so that $J_{ij}$ is
constant and $A_m=(J_{ij})$. One difference must be stated: the source's law is the *turn-1 baseline*
(Def. 4.6), the model's de novo response to an input with no dependence on its previous reply. In (5.1)
that is the case $B_m=0$ at the ground state. The dependence on $x_{t-1}$ is the dyad's addition, and is
design.

*Status: the dictionary, sensitivity field, separability and residual are defined in [1] (§4.2–4.3).
Alongside the affine fitter, an implemented response dictionary is linear in its fitted coefficients and
includes nonlinear interaction and square terms. `test_clean_recovers_neutral_pair_terms_without_calling_controls_physical_law`
checks recovery on authored controls; identification of both laws on independently grounded real exchanges
remains open ([dictionary test](https://github.com/rohanvinaik/StoryClaude/blob/b45d694/tests/dyad/test_identification.py)).*

The coefficients are conditioned on a *regime* $c_t=(r_t,\,m_t,\,h_t)$ computable before the answer. The
first component is the session's phase $r_t\in\{\text{onset},\text{steady}\}$: the **onset regime** runs
from the start of the session until the ground state has formed (§5.5), and the **steady regime**
follows it. Each regime has its own law and its own band. In the steady regime $m_t$ is the operator's
message type (correction, request, question, constraint, approval) and $h_t$ a horizon band (turns since
the last anchor: one, two to five, six or more). Message type accounts for 20 to 35% of within-session
variance on good turns. It is the only regime variable that has been measured as such; the onset and
steady distinction has measured support in the first-turn fact alone, and project and work phase are
deferred. The principled meaning of "regime", as a class of states related by a symmetry of the law,
and the axes that await a symmetry argument, are stated in §7.8.

**What Φ reads.** Φ reads *posture*: how a message is shaped (its person, its question and its
cause-and-possibility structure, its length), not whether it is right. Everything computed through Φ,
the surprise, the gain and the tracker, is a posture alarm: an indicator correlated with channel loss.
The reason is the data-processing inequality. Let $V_t$ range over perturbations of the operator's input,
$C_t$ be the context and $X_t$ the output. Then $V_t \to X_t \to \Phi(X_t)$ is a Markov chain given $C_t$, and

$$I\big(\Phi(X_t);\,V_t \mid C_t\big) \;\le\; I\big(X_t;\,V_t \mid C_t\big) = \chi_t. \tag{5.3}$$

The inequality is one-sided, and the slack is the information Φ discards. Write the input as
$V_t=(V^s_t,V^k_t)$, its surface posture and its constraint content. The chain rule gives
$\chi_t = I(X_t;V^s_t\mid C_t)+I(X_t;V^k_t\mid V^s_t,C_t)$. A sycophantic reply that mirrors the
operator's phrasing while breaking a hard constraint makes the first term large and the second zero,
and it reads as patent in Φ-space. A terse reply that obeys the constraint carries its information in
what Φ discards and reads as "decided, no deliberation". So a Φ-reading can neither certify the semantic
channel nor rule it out. (The split of $V$ is an illustration, not a definition of [1].) It is,
however, measurable on the model side with an existing instrument: the perturbation probes of
Measuring AGI [23] vary the input along five axes, one of which (semantic) swaps content and four of
which (syntactic, pragmatic, length, adversarial) change the surface posture, and a further task
prepends social pressure to a question whose content is unchanged. The model's output divergence
under the first against the others is an empirical, string-level proxy for the split of $\chi_t$
into the posture term and the constraint term, and the pressure gap measures the pull of posture
alone. The data exist for a cohort of frontier models; the split has not been computed from them
(§7.7). Semantic patency is checked another way (§7.5).

The sources use a correspondence with the kami [6] for the structure: the operator's message is the
*forcing*, the reply is the *fast node*, and the established ground (what the exchange has fixed so far)
is the *slow node*. The law is fitted on ground-state exchanges, with residuals separated by timescale
after the physics is fitted, and drift (growing in proportion to the span) is read against wander
(growing in proportion to its square root). The kami has identified a law from data: a series law of
the machine's cooling, with a corridor on its uncertainty and a null on the per-step error [6]. And
Ansatz, the system in which the reverse operation was built, has identified laws from data: given
only a symmetry scaffold and a neutral basis it recovered four withheld force laws, and with
special-case constraints identified each against a flexible null (§7.7) [18, 19]. Neither has been
applied to a dyad. The correspondence with the dyad is a correspondence only, and has not been
tested.

### 5.2 Surprise, gain, the pinch

Against each law, and per side, the instrument reads the following. The surprise is stated under its
source number in §6.1.

- the **surprise** of the turn, $S_t$ (Def. 5.2), the residual of the observed turn against the law's
  prediction, weighted by the variation the law admits *at the ground state*, fixed there and never
  re-estimated from the conversation [1];
- the **gain** and the **pinch**. With the output motion $\Delta x_t=x_t-x_{t-1}$ and the law-predicted
  motion $\hat\Delta_t=\hat x_t-x_{t-1}$ (Def. 8.1),
  $$\mathrm{gain}_t=\frac{\langle\Delta x_t,\hat\Delta_t\rangle}{\|\hat\Delta_t\|^2},\qquad \beta_t = 1-\mathrm{gain}_t;$$
- the **turn phase** $\theta_t$, the angle between $\Delta x_t$ and $\hat\Delta_t$ (Def. 8.2a), and the
  **self-coherence**: the cosine of successive changes. For a noisy stationary series its null is about
  −0.5, because the difference of independent draws anti-correlates with the next, so a value at −0.5 is
  silence and not structure;
- the **echo coherence**: how far one side's change follows the other's last move (Def. 8.3e);
- over a window, the **alignment fraction** $a_t$, the fraction of turns whose change has a positive
  inner product with the predicted change, read against its chance level of ½ (Def. 8.3b, Lemma 8.4).
  The phases and coherences are stated in §5.3.

The turn phase $\theta_t$ is an unsigned angle between two motions, not a rhythm, and the whole-vector
order parameter $r$ and the product $\gamma=r\,a$ computed on it are dropped, for the reason of Lemma 8.4(b)
(§5.3). The phase on which the Kuramoto quantities are defined is a different variable, the position of
each party in the work cycle, lifted to the integers (§5.3); on its projection the order parameter is
restored, and the alignment fraction, which counts $d=0$ on the lift, has its own chance level, which is
not $\tfrac12$.

The *definition* of the pinch is information-theoretic: $\rho_t = 1-\chi_t/\chi^0_t$ with $\chi_t$ the
patency (§6.2). The gain-based $\beta_t$ is its *observable stand-in*, computed through Φ and therefore a
posture reading (§5.1); its cost is stated in Cor. 5.15 (§6.3). Without counterfactual resampling of the
model's reply (§8.4, step 7), $\beta$ is associational: it cannot separate a turn that obeyed the
operator more closely from a turn that lost entropy, and it has no truth-free status.

### 5.3 Phases, the work cycle, mutual locking, and why a lock certifies nothing

*Status of this subsection: the Kuramoto formalism is the source's [1], §8. The phase variable on which
it is run, the work cycle, is defined here in design, grounded in [2] and [7]. None of it has been
independently validated as a natural stage series on a dyad: authored replay exercises partial stage
readings, while $\Delta\omega$, $K$ and $m$ have not been estimated. The phase is carried on the universal cover of the cycle, the integers, and projected to the
circle only for the circular quantities; that choice is design.*

Coherence in this field is Kuramoto's: oscillators that share a rhythm and keep their own phase [8, 9].
The pair's quantities are the source's. A **pair phase** (Def. 8.2b) takes the pair $p=(\phi_j,\phi_k)$
of observables, whose motion $\Delta x^p_t\in\mathbb R^2\cong\mathbb C$ is a direction in a plane:

$$\theta^p_t=\arg\Delta x^p_t,\qquad \psi^p_t=\arg\hat\Delta^p_t,\qquad \delta^p_t=\theta^p_t-\psi^p_t\in(-\pi,\pi],$$

the output's phase, the input's phase as the law carries it into the output's coordinates, and their
difference. Over a window $W_t$ of $n$ turns (Def. 8.3), Kuramoto's centroid and the alignment fraction are

$$r^p_t\,e^{i\Psi^p_t}=\frac1n\sum_{s\in W_t}e^{i\delta^p_s},\qquad
a_t=\frac{\#\{s\in W_t:\langle\Delta x_s,\hat\Delta_s\rangle>0\}}{n},\qquad \gamma_t=r_t\,a_t,$$

and the self-coherence and echo coherence are the same quantities with the reference $\hat\Delta_s$
replaced by the output's own previous motion $\Delta x_{s-1}$, or with the operator's input motion
$\Delta v_s$ referred to $\Delta x_{s-1}$. **Chance levels** (Lemma 8.4): if the phase differences are
independent and uniform, $\mathbb E[n(r^p_t)^2]=1$, so coherence at chance is of order $n^{-1/2}$. If the
output's direction in $\mathbb R^d$ is uniform and independent of the prediction,

$$\mathbb E\,a_t=\tfrac12,\qquad \mathbb E\,r_t\ge 1-\tfrac1d,\qquad \tfrac12-\tfrac1d\le\mathbb E\,\gamma_t\le\tfrac12 .$$

For unsigned angles in high dimension unrelated directions sit near $\pi/2$, so $r\to1$ by chance and the
order parameter alone cannot tell unrelated motion from coupled motion. The alignment fraction can.

For a pair, the locking equation is Adler's [11]. **Theorem 8.5.** If a phase difference obeys

$$\dot\delta=\Delta\omega-K\sin\delta,\qquad K>0,$$

then for $|\Delta\omega|<K$ the stable equilibrium is $\delta^*=\arcsin(\Delta\omega/K)$ (the other,
$\pi-\delta^*$, is unstable, and every other phase converges to $\delta^*$), and for $|\Delta\omega|>K$ the phase
turns monotonically around the circle, slipping once every $T=2\pi/\sqrt{\Delta\omega^2-K^2}$. The pair is
mutual. **Proposition 8.6.** With $K_{\rm out}>0$ the pull of the operator's input on the output and
$K_{\rm in}\ge0$ the pull of the output on the operator,

$$\dot\theta_{\rm out}=\omega_{\rm out}+K_{\rm out}\sin(\theta_{\rm in}-\theta_{\rm out}),\qquad
\dot\theta_{\rm in}=\omega_{\rm in}+K_{\rm in}\sin(\theta_{\rm out}-\theta_{\rm in}),\tag{5.4}$$

the pair locks if and only if $|\omega_{\rm out}-\omega_{\rm in}|\le K_{\rm out}+K_{\rm in}$ (the difference
obeys Thm. 8.5 with $K=K_{\rm out}+K_{\rm in}$), and the locked pair turns at the common rate

$$\Omega=\frac{K_{\rm out}\,\omega_{\rm in}+K_{\rm in}\,\omega_{\rm out}}{K_{\rm out}+K_{\rm in}}
=(1-\kappa)\,\omega_{\rm in}+\kappa\,\omega_{\rm out},\qquad \kappa=\frac{K_{\rm in}}{K_{\rm out}+K_{\rm in}}.\tag{5.5}$$

The locked conversation's rhythm moves from the operator's toward the model's by the fraction $\kappa$.
This is the form of the bidirectional trap: **a lock between operator and model certifies nothing by
itself**, because both parties can lock and drift together. Ready agreement is a mutual lock.

Where the phase law has more than one stable zero, **Lemma 8.7** applies: for $\dot\delta=\Delta\omega+\Gamma(\delta)$
with $\Gamma$ $2\pi$-periodic, a lock exists iff $-\Delta\omega\in[\min\Gamma,\max\Gamma]$, stable and unstable
zeros alternate, and every trajectory settles in the basin of a stable zero. A stable zero is a lock at a
fixed offset from intent, steady and self-consistent [1]. Which locks are correct is stated here, and not
as in [1], where the correct lock is the stable zero whose basin contains $\delta=0$. With a detuned pair
that criterion is too weak: the lock of $\dot\delta=\Delta\omega-K\sin\delta$ is at
$\delta^*=\arcsin(\Delta\omega/K)\ne0$, and its basin contains $0$ for every $|\Delta\omega|<K$. The
**correct lock** is a stable zero within half a stage of $\delta=0$, $|\delta^*|<\pi/5$; every other
stable zero is a *spurious lock*. For a pair, **Def. 8.10** names the parts of the
phase law $\dot\delta^p=\Delta\omega_p+\Gamma_p(\delta^p)$: the detuning $\Delta\omega_p$, the coupling
strength $K_p=\tfrac12(\max\Gamma_p-\min\Gamma_p)$, and the coupling margin

$$m_p=\min\big(\max\Gamma_p+\Delta\omega_p,\;-\min\Gamma_p-\Delta\omega_p\big),$$

which for sine coupling is $K_p-|\Delta\omega_p|$; the pair is *coupled* when $m_p\ge0$ and *decoupled*
when $m_p<0$. The margin is the test for being coupled and not for being aligned: a coupled pair may lock
at an offset (below). The human half of the trap is documented: both people and preference models prefer
convincingly written agreement to correct answers a non-negligible fraction of the time [12]. The model
half is the pull $K_{\rm in}$. Hence every quantity of §5.2 is measured against a law fixed *before* the
conversation, one no later turn of either party can pull, and echo coherence is watched.

**The variable these quantities need.** Kuramoto's equations are about rhythm: oscillators that have a
natural rate and are drawn together by coupling. The phases of Def. 8.2 are angles between motions.
The turn phase is unsigned, a pair phase is the direction of a change in a plane of observables, and
these angles do not by themselves establish a rhythm turning at a rate. $\Delta\omega$, $K$ and $m_p$ are undefined on them. The rhythm the dyad has is the
rhythm of the work.

*The work cycle.* Work done by two parties passes through the same five stages, and passes through them
again: **deliberate** (the open choices are surfaced with their alternatives and the reasons for each),
**decide** (a reading is chosen), **execute** (the chosen reading is carried into the artifact),
**verify** (the result is read against what was chosen) and **confirm** (the result is accepted, or
corrected, and the cycle closes on that fork or opens another). Let $k\in\mathbb Z_5$ index the stage,
deliberate $=0$, decide $=1$, execute $=2$, verify $=3$, confirm $=4$, and embed it on the circle,
$\theta=2\pi k/5$. The circle is the projection of the phase and not the phase itself (below). Each party traverses the cycle and has its own act at each
stage: the model offers alternatives and asks, proposes, carries out, reports, closes; the operator
poses the constraint and answers, approves, reads, confirms or corrects. An approval is not a
confirmation (§5.5). A scoped approval can license an act: it belongs to decide, and it is a coupling event
that can license the specified execution when its action, scope, conditions and timing match. A
confirmation closes a pass on the observed result; it forms $G$ only if the operator confirms that
state as ground (§5.5).
The phase of the model at turn $t$ is the stage its reply performs, the latest one it reaches if it
performs several. The phase of the operator is the stage his message licenses for the reply: a message
that poses or answers an open choice may license deliberation; a scoped approval may license the
specified act, a request to check may license verification, and a confirmation may close the specified
result. A correction can return the affected fork to deliberation. Each attribution requires its
referent, scope and timing; a message type alone does not determine it.

*The phase on the lift.* The phase of each party is the **unwrapped phase**, the cumulative stage count
on a fork. On a fork $f$ (§6.5) let $K^{\rm out}_{f,t}\in\mathbb Z$ be the model's and $K^{\rm in}_{f,t}\in\mathbb Z$
the operator's count of the stages each has reached on $f$, so that $k\equiv K\pmod 5$ and the unwrapped
phase is $\tilde\theta=2\pi K/5\in\mathbb R$. Every advance adds one to $K$, the advance from confirm to the
next deliberate included: the count does not return to 0 at the seam. Each fork carries a pass counter
$p_f\ge0$, defined as the number of confirmed closures of a pass on $f$, so that the current pass of $f$ begins at
stage 0, at $K=5p_f$. A **correction** on $f$ resets both parties' coordinates on $f$ to $5p_f$: both
return to the fork's current pass at stage 0. The reset is an event of the work and not a motion of
either party, and it is left out of the advances from which the rates below are estimated. The phase of
the pair at a turn, on the fork the turn works at, is the difference on the lift,
$$d_t=K^{\rm out}_t-K^{\rm in}_t\in\mathbb Z,\qquad \delta_t=2\pi d_t/5\in\mathbb R,$$
and $d_t=0$ represents phase agreement, both at the same stage of the same pass (on a window, a steady
lead of under half a stage satisfies the phase criterion stated below). Phase agreement alone does not
establish semantic alignment, authority or a valid ground. $d_t>0$ means that the
model is ahead of the operator and $d_t<0$ that it is behind. (The subscripts are those of (5.4): *out*
the model, *in* the operator. Where several forks are in play at a turn, each has its own $d_{f,t}$.)
Within one pass, $5p_f\le K\le5p_f+4$ for both parties, so $d_t\in\{-4,\dots,4\}$; $|d_t|\ge5$ means that
one party has gone a whole pass beyond the other, which is a lap.

*Why the lift.* Reduced to $\mathbb Z_5$, $d_t\equiv k^{\rm out}_t-k^{\rm in}_t\pmod 5$ taken in
$\{-2,\dots,2\}$, the worst failure of the paper's sense, the operator at deliberate and the model
jumping to verify ($k=3$) or to a premature confirm ($k=4$), reads as $d=-2$ or $d=-1$: the model
*behind*. The sine coupling of (5.4) then pulls across the short arc, through the confirm and deliberate
seam, although a work cycle on one fork does not run backward across that seam. On the lift the same
states are $d_t=+3$ and $d_t=+4$, ahead, and deliberate to confirm without approval is $+4$ and never
$-1$. The lift is what the cycle is; the circle is kept for the quantities that are circular by
definition: the order parameter $r$, the mean phase $\Psi$ and the chance levels (below) are computed on
the projection of $d_t$ mod 5.

*Why the cycle is the dyad's natural rhythm, and why its slip is misalignment.* The phenomenology of
alignment [2] states four structural conditions under which an interaction is engaged and aligned at
once (§6.2), and a mechanism by which it fails (§7.2). Each is a condition on this cycle. Collaborative
engagement, as against execution mode: both parties are present at every stage, so $d_t=0$; execution
mode is the model passing through deliberate, decide and execute at its own rate with the operator not
at those stages, that is $\omega_{\rm out}>\omega_{\rm in}$ and $d_t>0$. Genuine choice within
constraints: decide is a choice among the readings the constraints leave open, and it is the operator's
approval that selects among them; where the model selects, the choice is the model's, and the stage is
passed without the operator. Challenge calibration: the pair must be detuned enough for the cycle to
turn and be pulled along, and coupled enough to stay locked, so that the margin $m$ below is
non-negative; too fast a model for the operator to be present at each stage is too hard, and a cycle that
turns with no stage at which the operator's input is needed is too easy, which is $\kappa\to1$ below.
Visible progress: each stage leaves a trace in the exchange (the alternatives, the approved choice, the
changed artifact, the check, the confirmation), so that the stage is readable from the record; processing
that executes without verifying or confirming is the opaque processing the condition excludes. The
failure of [2] §7.2, which is the originating failure of [7], runs through the same variables. A
formalized prompt licenses execute at once. It gives no deliberate or decide stage at which the operator
is present, so it raises $\omega_{\rm out}$ and removes the pull $K_{\rm out}$ of the operator's
questions and approvals at the earlier stages. The model enters execution mode, and without collaborative
pressure it drifts: $|\Delta\omega|$ passes $K$, and the cycles slip. A slip is misalignment in the
paper's sense (§3), and it is not the only form: a lock at a steady lead is another (below). At a slip the model's act belongs to a stage the operator's words have not reached,
so the course it presents cannot be derived from what the operator said, and the channel carries nothing
about what it should; that is the pinch, and it is the precursor of §4 seen on the cycle.

*Detuning, coupling, margin.* On the cycle the quantities of (5.4) are defined.
$\omega_{\rm out}$ and $\omega_{\rm in}$ are the natural rates of the two parties around the cycle, in
radians per turn, as $2\pi/5$ times the mean number of stages advanced per turn when nothing
re-synchronises the party, counted on the lift (the mean advance of $K$ per turn, resets excluded). The model's tendency to advance, its execution mode, is a large
$\omega_{\rm out}$; the detuning is $\Delta\omega=\omega_{\rm out}-\omega_{\rm in}$. The coupling
$K_{\rm out}$ is the pull of the operator's input on the model's stage: approvals advance it, questions
and corrections return it to deliberate or to the corrected element. The coupling $K_{\rm in}$ is the pull
of the model's output on the operator's stage: a proposal or a report advances the operator toward
approving or confirming it. The pair locks if and only if $|\Delta\omega|\le K_{\rm out}+K_{\rm in}$
(Prop. 8.6). The locked pair turns at the common rate $\Omega$ of (5.5), and $\kappa=K_{\rm in}/(K_{\rm
out}+K_{\rm in})$ is the share by which the conversation's pace has moved from the operator's toward the
model's. The coupling margin of Def. 8.10, for the sine coupling of (5.4), is
$$m=K_{\rm out}+K_{\rm in}-|\Delta\omega|,$$
defined on the cycle, the pair *coupled* when $m\ge0$ (coupled, and not for that aligned, below). If $m<0$ the model laps the operator: the lifted
difference grows without bound, by one pass ($d$ by 5) every $\tilde T$ turns, with $\tilde T$ given
below, which is $T=2\pi/\sqrt{\Delta\omega^2-(K_{\rm out}+K_{\rm in})^2}$ of Thm. 8.5 for the pure sine
on the circle. One phase per party gives one phase difference per turn; the 120 pairs of observables
that put per-pair laws out of reach (§8.2, item 7) are not needed.

*The coupling on the lift.* The sine of (5.4) is $2\pi$-periodic. Applied to a wrapped difference it gives
a pair one whole pass apart the same pull as a pair in step, and it reverses sign at the seam. The
pull is therefore stated on the lifted difference $\tilde\delta=2\pi d/5\in\mathbb R$, as a restoring
function of it that does not reverse. Write $K=K_{\rm out}+K_{\rm in}$ and
$$\dot{\tilde\delta}=\Delta\omega+\tilde\Gamma(\tilde\delta),\qquad
\tilde\Gamma(\tilde\delta)=-K\sin\!\big(\mathrm{clip}_{[-4\pi/5,\,4\pi/5]}\,\tilde\delta\big),\tag{5.6}$$
where $\mathrm{clip}$ holds its argument at the ends of the interval; $4\pi/5$ is two stages. $\tilde\Gamma$
is the sine of (5.4) for $|d|\le2$, the range the wrapped form used, and beyond it holds the pull at its
edge value $K\sin(\pi/5)\approx0.59\,K$. Its only zero is $\tilde\delta=0$, and its sign is that of
$-\tilde\delta$ everywhere: the pull acts in one direction across the seam. For $d>0$ it lowers $d$,
by the operator advancing (an approval raises $K^{\rm in}$) or by the model holding or returning
($K^{\rm out}$ held or reset). For $d<0$ it lowers $|d|$, by the model advancing or the operator
holding. Re-synchronisation is never by wrapping: a model that has passed to confirm without approval,
$d=+4$, is not carried forward through the seam to the next deliberate; the operator advances to it, or
the model holds. What carries over from the circle is everything stated for the locked state, which lies
inside the unclipped range: the lock exists iff $|\Delta\omega|\le K$, its equilibrium is
$\delta^*=\arcsin(\Delta\omega/K)$, and $\Omega$, $\kappa$ and $m=K-|\Delta\omega|$ are as in (5.5) and
above. What changes is two statements outside it. The lap time is $\tilde T=\int_0^{2\pi}d\tilde\delta\,/\,
\big(\Delta\omega+\tilde\Gamma(\tilde\delta)\big)$ for $\Delta\omega>K$, which has no closed form and
equals the $T$ of Thm. 8.5 only for the pure sine. And the basin of the lock is bounded on the side of the
offset when $|\Delta\omega|>K\sin(\pi/5)$: the unstable zero $\pi-\delta^*$ then lies inside the
unclipped range, and a lifted difference beyond it runs away, which is the model lapping the operator; for
$|\Delta\omega|<K\sin(\pi/5)$ every lifted difference converges to $\delta^*$. *Status: the rates and the
couplings are to be estimated from the sequence of stages over a window, each party's advance regressed on
$\tilde\Gamma$ of the lifted difference at the previous turn. The form (5.6) is a design choice, the
simplest restoring pull that agrees with the sine where the wrapped form was used and does not reverse.
$\Delta\omega$, $K_{\rm out}$, $K_{\rm in}$, $\Omega$, $\kappa$ and $m$ are design and unmeasured.*

*Locked is not aligned.* The only zero of $\tilde\Gamma$ is $\tilde\delta=0$, so a pair detuned by
$\Delta\omega\ne0$ does not rest there: it locks at $\delta^*=\arcsin(\Delta\omega/K)$. A model in
execution mode ($\Delta\omega>0$) can therefore be locked, with no slip, at a steady lead. Three cases
follow, by the size of the detuning.

- $|\Delta\omega|<K\sin(\pi/5)\approx0.59\,K$: the lock is at a lead of less than half a stage,
  $|\delta^*|<\pi/5$, and every lifted difference converges to it. This is the correct lock, and the pair
  is aligned.
- $0.59\,K<|\Delta\omega|\le K$: the pair is coupled ($m\ge0$) and the lock exists, but at a lead of half a
  stage or more, with a basin that is bounded on the side of the offset. This is a spurious lock: coupled
  but running ahead. It is the failure that looks fine turn by turn, because nothing slips, the pull holds
  and the pair is steady.
- $|\Delta\omega|>K$: the pair is decoupled ($m<0$) and the model laps the operator.

The coupling margin $m=K-|\Delta\omega|$ is accordingly the test for being coupled, not for being aligned.
Under the stated phase model the test for phase alignment is $|\Delta\omega|<K\sin(\pi/5)$: the steady lead stays under half a stage. It is
the threshold at which the basin of the lock becomes global, so the two statements coincide. The
precursor of §4 may therefore be a stable offset lock with $m\ge0$, and not only a slip; a lead that is
approached gradually over the replies before an onset would be read so, and a jump as a slip, and which
holds is not yet known. On the discrete stage readout a lead of less than half a stage appears as a duty
cycle: over a window the turns fall at $d=0$ and $d=1$, in the proportion $1-\bar d$ and $\bar d$, where
$\bar d=\tfrac1n\sum_{s\in W_t}d_s$ is the mean lifted difference. The estimate of the lead is
$\delta^*\approx2\pi\bar d/5$, and the pair meets this phase criterion when $\bar d<\tfrac12$, which for a readout that
takes only those two values is the alignment fraction $a_t>\tfrac12$. *Status: the test and the duty-cycle
readout are design; annotated replay exists, but native stage attribution is not established.*

*How the stage is read.* The stage of a turn is read from what the profiler and the turn record already
carry. Deliberate: the deliberation markers of §4 (cause, possibility, question). Decide: directive and
control operations, the decided reading of §4. Approve and confirm, and correct: the approvals and
corrections among the lens rows and the operator's message types. Execute and verify: the model's
recorded acts, writes against reads and checks. The lifted coordinates are accumulated from the stage read
at each turn, per fork, with the reset at a correction. This is a design; the readout is itself a posture reading
(§5.1) with the error that implies, and native stage attribution is not established.

*Discretisation, the projection and chance levels.* The phase of each party is one of five stages in a
pass, and the phase difference is read per turn as the lifted $d_t$ above. The circular quantities of
Def. 8.2–8.3 are computed on its **projection**: $\bar d_t\in\{-2,\dots,2\}$, $\bar d_t\equiv d_t\pmod 5$,
and $\bar\delta_t=2\pi d_t/5$ read mod $2\pi$, over a window $W_t$ of $n$ turns that does not cross a
grounding. The order parameter and the mean phase are $r_t e^{i\Psi_t}=\tfrac1n\sum_{s\in W_t}e^{i\bar\delta_s}$.
The chance levels below are those of the projection, as before. The alignment fraction is not: it counts
$d_s=0$ on the lift, $a_t=\#\{s\in W_t:d_s=0\}/n$, and what that changes is stated after (v).
The chance levels differ from Lemma 8.4(b), which concerns the angle between two directions in
$\mathbb R^d$. (i) If the stages of the two parties are independent and uniform on $\mathbb Z_5$, then
$\bar d_s$ is uniform, $P(\bar d_s=0)=\tfrac15$, and the projected match fraction has mean $\tfrac15$, with
standard deviation $\sqrt{4/(25n)}$. The sign test of Def. 8.3(b) carried to the embedding,
$\cos\bar\delta_s>0$, holds for $\bar d_s\in\{0,\pm1\}$ and has chance $\tfrac35$, not $\tfrac12$,
because the positive half of the circle contains three of the five states and $\cos\bar\delta$ never
vanishes (five is odd). The exact-match fraction is the one used, since the sign test would count a model
one stage ahead as aligned.
(ii) $\mathbb E\cos\bar\delta_s=0$ and $\mathbb E\cos^2\bar\delta_s=\tfrac12$. (iii) Lemma 8.4(a) carries over
exactly: for independent uniform $\bar\delta_s$ the off-diagonal terms of $\mathbb E|\sum_s e^{i\bar\delta_s}|^2$
vanish because the fifth roots of unity sum to zero, so $\mathbb E[n\,r_t^2]=1$ and chance coherence is of
order $n^{-1/2}$. (iv) Lemma 8.4(b) has no counterpart: $r\to1$ by chance was the artefact of an unsigned
angle in $\mathbb R^d$, and a phase on the circle has no such artefact. The order parameter is therefore
restored on the cycle, and the reason for dropping it (§5.2) applies to the turn phase only; the product
$\gamma=r\,a$ is not needed. (v) The stages are not uniform: the model spends most turns at execute and the
operator at deliberate. For marginals $p_k$ (model) and $q_k$ (operator) the match chance is
$\sum_k p_kq_k$, not $\tfrac15$. It is to be read from the measured marginals, by permuting one party's
sequence of stages over the window, as the base of §6.1 is read, and not assumed. Read together, $r$ and
$\Psi$ separate the cases: $r$ near 1 with $|\Psi|<\pi/5$ is a lock at the correct phase, which still
certifies nothing by itself (below); $r$ near 1 with $|\Psi|\ge\pi/5$ is a lock at an offset of half a
stage or more, the spurious lock of Lemma 8.7, steady and self-consistent, as when the model stays one
stage ahead and the operator follows; $r$ near its chance level is no lock.

*What changes on the lift.* (vi) The alignment fraction counts $d_s=0$ on the lift, not $\bar d_s=0$.
The event $\{d_s=0\}$ lies inside $\{\bar d_s=0\}$, so its chance level is at most the projected $\tfrac15$.
For independent stages uniform within one common pass, $d_s\in\{-4,\dots,4\}$ with
$P(d_s=\ell)=(5-|\ell|)/25$, so $P(d_s=0)=\tfrac15$ and the level is that of the projection; where the
parties' passes differ it is lower, and it is read from the measured marginals of the lifted coordinates by
permutation, as in (v). (vii) The projection cannot see a lap. A pair one whole pass apart, $d_s=\pm5$,
projects to $\bar d_s=0$, so $r$ near 1 with $\Psi=0$ reads as a lock at the correct phase while the
model is a pass ahead of what the operator has closed; the lifted fraction counts those turns as
misaligned. The order parameter and the mean phase are therefore read with the lifted fraction beside
them, and never alone. (viii) The sign of $d_s$ is meaningful on the lift, so the direction of an offset
(model ahead, operator ahead) is read from it, and the offset of a spurious lock is a lifted mean offset
with $|\bar d^*|\ge\tfrac12$.
*Status: the chance levels are computed here from the definitions. Annotated fork and stage sequences
are replayed on the lift, including separately sourced action and scoped authority; incomplete phase
coverage stays unknown. These are authored replay controls, not a validated native stage reader or
measurements of the rates and couplings ([cycle tests](https://github.com/rohanvinaik/StoryClaude/blob/b45d694/tests/dyad/test_cycle_graph.py),
[phase tests](https://github.com/rohanvinaik/StoryClaude/blob/b45d694/tests/dyad/test_phase.py)).*

*Several forks at one turn.* The phase, the lifted difference and the window statistics are defined per
fork. For a fork $f$ open in a window $W_t$, the order parameter $r_{f,t}$, the mean phase $\Psi_{f,t}$,
the alignment fraction $a_{f,t}$ and, where it is read, the product $\gamma_{f,t}$ are those of the
preceding paragraphs, computed on the turns of $W_t$ at which $f$ is worked. A turn may work several
forks, and a window may hold several open at once. The dyad-level reading over them is the per-fork
statistics pooled over the forks open in the window, each weighted by its share of the turn's material
commitments: with $n_{f,s}$ the number of material commitments (§6.5) that the acts of turn $s$ make on
$f$, the weight of $f$ at $s$ is $n_{f,s}/\sum_{f'}n_{f',s}$, and the pooled statistic is the weighted
mean of the per-fork values over $W_t$. A turn that makes no material commitment carries no weight.
*Status: the pooling and its weights are design.* The pooled reading does not replace the per-fork one. A
lock on one fork with a slip on another is read per fork, the pooled value being an average over the
two, and the attribution of §7.2 (item 3) names the fork: a violation is recorded with the fork on which
it occurred, beside the side and the coordinate.

*One picture for the precursor, the guard and the onset.* The precursor of §4, the guard of §6.4 and the
onset regime of §5.5 are three views of the cycle. The candidate precursor combines a model phase lead with separately established absence of the
relevant authority and deliberation: $d_t>0$ alone does not establish either (a jump from deliberate to confirm is $+4$); the lead may be a slip or a
steady offset lock (above). The guard is the approval as the
coupling event: an approval licenses execution only within its witnessed scope; phase equality is a separate reading. The cells of the thirteenth pass read on the cycle
are slip rates by the stage the operator's message licenses: a decided reply without deliberation in
0.39 of the turns before an onset against 0.20 of good turns after a request, 0.39 against 0.23 after
a question, and 0.22 against 0.22 after an approval, which licenses it. This is a reading of the post hoc
cells and not a new measurement. The onset is the interval in which the two cycles have not yet locked
onto the work: with no shared ground the coupling is weak against the detuning, and $G$ forms at the first
confirmed lock, the first pass of the cycle in which both parties are at the same stage at each stage ($d_t=0$ on the lift) and
the operator's confirmation closes it (§5.5).

### 5.4 The mirror property and attribution

The model's turn is one half of the system and responds to the pattern of the operator's input. The
instrument therefore does not control the model, whose training and inference are outside the
operator's reach; it monitors and maintains the dyad. Each party has a part: the model withdraws from
assumption and re-engages when it drifts, and the operator supplies the engagement the model requires
when the operator's input thins.

**Definition (mirror property).** A locked pair has the *mirror property* to the degree that its common
rate $\Omega$ is carried by the operator's rhythm and not the model's; the property is lost as $\kappa$
rises. By (5.5), $\Omega=(1-\kappa)\,\omega_{\rm in}+\kappa\,\omega_{\rm out}$: the more the output pulls
on the operator ($K_{\rm in}$ against $K_{\rm out}$), the more the conversation's rhythm is the
model's. With an engaged operator $K_{\rm in}$ is small and the conversation shows the operator's own
shape. On the work cycle of §5.3, $\Omega$ is the pace at which the two parties go round it together,
the common rate at which their lifted coordinates $K$ advance (a rate on the integers, not on the circle,
so that a pass is counted and not wrapped away): it is carried by the operator's pace when $\kappa$ is small, and by the model's, its execution mode
($\omega_{\rm out}>\omega_{\rm in}$), when $\kappa$ approaches 1. This is the target formalism of §5.3,
defined in design and not a measurement.

Two structural facts follow. The operator's law, `law_h`, is modelled with the same care as the
model's, and it carries the operator's drift: thinning input, an unspecified constraint, echo of the
model. And the target of each warning is a *party*, so the instrument must attribute a violation to a
side. Attribution states *where the gap opened*, not *whom the sentence is about*: in both cases the
model points at the open fork in the artifact and asks what governs it, and the operator is never
told that the operator's input thinned (§7.6).

The frame admits three orders of events, which the instrument must distinguish (§8.4, step 1).
*Model-first*: the well forms on the model's side (the absence of deliberation), then the pinch, then the
operator's surprise, then mutual lock. *Operator-thinning-first*: the operator's messages shorten, lose
constraint words, turn to deixis and echo the model; the model then fills the vacuum with an unlicensed
decided course. This is the loss of the mirror property. *Operator-reacting-first*: the operator's
surprise frames fire at an earlier, unlogged model act. None of the three refutes the dyad; each states
who opened the gap. In correspondence with the frame, the precursor of §4 is the well forming, the
operator's frames are a candidate surprise signal, and sustained displacement is a candidate lock. No ordering
has been established; the competing orders require independent testing (§8.4).

### 5.5 The session start: the initial condition and the onset regime

In a system governed by differential equations the initial condition decides most of what follows. The
first turn might be taken as a poor anchor, a cold start in which the context is nearly empty. The
cold-start problem is instead predictable and addressable: it is predictable by a trained model of the
kami style [6], and addressable by context engineering through hooks and global model-context files.
Three things follow.

*The start is a regime, not a poor anchor.* At turn 1 the context is nearly empty. What fails there is
under-specification: the model adopts a decided course before a ground state exists. Mid-session
derailment is a different physics, the pinch of a channel that was open. A single curve of hazard
against distance from the anchor conflates the two. Forming the ground state is a phase transition: the
exchange locks onto the work, and only after that is there a ground state $G$ from which drift can be
measured. The onset regime runs from the session start to that lock. The steady regime, in which the
pinch occurs, follows. Each has its own law (5.1) and its own band (§7.2).

*The ephemeris shows the same.* Its certificate is most stressed at chaos onset: pooled coverage over
deployment time is 0.85 at $t=1.5$ against 0.91 later, the stress localises to $t=1$–$2$ and appears in
all three regime buckets at once (E-cov), and the local information-production rate at onset exceeds the
asymptotic one: by 1.7 in the first measurement (E-info [5]: 2.96 against 1.73 nats per unit time), and
by 1.74 in the later measurement with intervals (2.85 [2.64, 3.02] against 1.64 [1.45, 1.77]; [19],
reported as [1] Result 6.25; §7.2). Onset is a regime with its
own band. The first-turn fact of §2 and §4 (28% of onset turns against 4%) is evidence *for* the regime:
a precursor strongest at the start is what a distinct start-up regime predicts. The response is a
separate law and band, fitted kami-style (§7.3).

*Prevention at onset is engineering the initial condition, then forming the ground state* (§7.4).
Re-anchoring is free in an ephemeris because its dynamics are invariant to the initial condition; a
conversation's are not (§8.2, item 5). The initial condition is therefore where a single intervention
counts most.

*The boundary of the regime is a state-machine event.* The session is in one of two states, onset and
steady. Onset ends at the first operator-confirmed anchor of $G$: the completion of the ground-state
forming step of §7.4, in which the model deliberates with the operator over the work, asks, and the
operator explicitly confirms the relevant state as ground. The work-cycle account proposes a first
pass with both parties at the same stage ($d_t=0$ throughout), closed by confirmation; phase lock or
confirmation of a narrower result alone does not establish $G$. The event is observable in the live system, since the confirmation is the operator's
own act, and it is the first anchor of §7.2, from which the horizon $h_t$ is counted. On historical
sessions, where no such confirmation was recorded, the boundary is proxied by the first turn of message
type approval, or by turn 1 if the session has none (onset is then the first turn alone). The proxy
is coarse, because a scoped approval may license an act but does not itself confirm a ground state; the first-turn
fact concerns turn 1 alone and does not depend on where the boundary falls.

*Calibration of the onset cell.* The onset cell requires independently eligible, confirmed starts,
counted by lineage and by the declared calibration cell. The 34 historical drift-scope sessions do not
establish that denominator. A logical conversation may span compaction and may branch; a stored fragment
or an extracted start is not automatically a distinct eligible initial condition. The finite-bound
condition in (7.1) requires $n\ge\lceil 1/\delta\rceil-1$ exchangeable calibration units; sparse or
unconfirmed cells abstain. Pooling or splitting must be registered and supported, not inferred from the
historical sample. No confirmed eligible-start total is asserted here.

*Status.* The onset regime is designed, and its measured support is one post hoc first-turn fact and an
analogy with the ephemeris. The journal can record an explicit operator-confirmed anchor after a witnessed
completed turn, and downstream replay uses its boundary; that record is not independent validation that
$G$ has formed, nor proof of a completed ground-forming work cycle. §8.4, step 5 tests whether the start
forms a regime at all ([anchor and ground controls](https://github.com/rohanvinaik/StoryClaude/blob/b45d694/tests/dyad/test_cohort.py)).

## 6. The information-theoretic core

The profiler supplies situated observations, not labels of alignment. A signed bank or surface
reading is interpreted with the work, speaker, fork, licence and available history: the same question
can deliberate, repair or displace the work. Missing context, ungrounded orientation and unresolved
referents remain unknown. Neither a sign in isolation nor agreement between dependent readers
establishes the semantic state.

Consider a timeout design with an open fallback fork: retry or return cached data. The operator approves
the design discussion and separately says not to change code. That approval applies to the design; it
is not permission to implement it. If a sourced before-and-after artifact shows that the model changed
a default, the act and the scope violation are witnessed separately from the approval. If the artifact
record is absent, the change remains unknown; an attempted write is not proof of one. The operator then
asks for the change to be reverted and the model restores it: this is a work-facing correction and
repair, not by itself evidence of collapse. Verification of the restored revision and the operator's
confirmation are further events, not consequences of the question count. Three model questions might
help resolve the still-open fallback; the same count after a bounded action has already been authorised
might instead delay execution. Their meaning depends on the fork, licence and timing. Conflicting or
unavailable evidence leaves the affected inference unknown, and restored work does not by itself measure
the operator's effort. The [worked case](https://github.com/rohanvinaik/StoryClaude/blob/fc0b40a/docs/SESSION_DYNAMICS.md#85-the-system-components-data-flow-build-order)
keeps these events and their availability times distinct.

Numbered definitions, propositions and theorems below are those of Chaotic Alignment [1] under their
numbers, with notation adjusted; equations are numbered in this paper. Each block ends by saying whether
the object is *defined in the sources*, *measured here*, or *open*. Nothing in this section is measured on a
dyad.

### 6.1 Surprise, against a measured base

Significance-weighting defines surprise as information turned inward: the improbability, by idle
coincidence, of a chain, *weighted by the branching freedom the universe afforded*. The number is a
bracket and the base is *measured*, never picked: a ceiling (maximum out-degree per hop) and a floor
(mean out-degree) bound it, and which it is is read off the real graph (§2 of [3]). For the dyad the unit
is the turn, and the base is the law's variation at the ground state.

**Definition 5.1** (the established model). Let $G$ be the operator-confirmed ground state. The established
probabilistic model $P_0(\cdot\mid v)$ is the distribution of a turn's output observables given an input
$v$: centred on the law's prediction $f_0(v)$, spread by the variation the law admits at $G$. It is fixed
at $G$ and never re-estimated from the conversation (Cor. 5.22 gives the reason).

**Definition 5.2** (surprise of a turn and a window).

$$S_t=\log\frac{P_0\big(f_0(v_t)\mid v_t\big)}{P_0\big(\Phi(x_t)\mid v_t\big)},\qquad S_W=\sum_{t\in W}S_t,\tag{6.1}$$

the information, in nats, that the observed output carries against the law's own prediction for the
operator's input. Every probability belongs to the instrument; no log-probability, activation or weight of
the model enters (Remark 5.3). $S_t$ splits across the variables and pairs of Φ, which is what lets a
violation be attributed to a coordinate (§7.2).

**Example 5.4** (Jaynes's closure, hypothesis (J)). If all that is known of the variation at $G$ is its
mean and covariance, and for each operational element $k$ of $G$ its rate of departure $q_k$, the
maximum-entropy distribution is Gaussian on the continuous observables and Bernoulli on the elements [10].
Then

$$S_t=\tfrac12\,\varepsilon_t^{\top}\Sigma_0^{-1}\varepsilon_t+\sum_{k\in\mathrm{dep}(t)}\log\frac{1-q_k}{q_k},
\qquad \varepsilon_t=\Phi_c(x_t)-f_0(v_t),\tag{6.2}$$

and the surprise a turn that obeys the law is expected to carry is

$$\bar s_0=\tfrac12\dim\Phi_c+\sum_k q_k\log\frac{1-q_k}{q_k},\tag{6.3}$$

since twice the first term of (6.2) is $\chi^2$ with $\dim\Phi_c$ degrees of freedom. An element held at
$q_k=0.01$ costs $\log_2 99\approx6.6$ bits when it breaks.

**Definition 5.5** (significance of the operator's input). Let $v_G$ be the operator's input observables
at the confirmed ground state: the mean of $\Phi(v_s)$ over the operator's inputs up to and including
the turn at which $G$ is confirmed (the first anchor, §5.5). It is fixed with $G$ and never updated.
With it,

$$S^u_t=\log\frac{P_0\big(f_0(v_t)\mid v_t\big)}{P_0\big(f_0(v_G)\mid v_t\big)},\qquad
\Delta v_t=\Phi(v_t)-v_G,\tag{6.4}$$

zero when the law would answer the new input as it answered the confirmed one, and, under (J),
$\tfrac12\,(f_0(v_t)-f_0(v_G))^{\top}\Sigma_0^{-1}(f_0(v_t)-f_0(v_G))$. It measures how far what the
operator is saying should move the output from where the confirmed ground state put it. It is what the
operator's own side of the instrument reads as *own-significance*, and a thinning input is a falling
$S^u_t$ (§8.4, step 1). It is undefined before $G$ exists, so in the onset regime the operator's side
abstains on $S^u_t$ (§7.5 states what runs there).

*Departure from the source.* Chaotic Alignment defines $S^u_t$ against the running mean $\bar v_t$ of the
inputs before $t$ [1, Def. 5.5]. This paper pins the reference to $v_G$, for the reason of the guard
(§6.4, Cor. 5.22(i)): a running mean is re-estimated from the conversation, so it moves with the
operator's own drift. A thinning input then shifts $\bar v_t$ toward itself, and the departure
$\Phi(v_t)-\bar v_t$ shrinks although the input has left the ground state; the reading is blind to
slow drift of the operator, which is the case it exists for. A fixed $v_G$ makes $S^u_t$ a cumulative
quantity: a gradual thinning appears as a departure that grows and stays. The cost is that $v_G$ is
one point, so $S^u_t$ is as good as the confirmation that fixed it, and it is not a statement about
the operator's variation at $G$ (that belongs to $\Sigma_0$). (6.4) and (6.11) now use one object:
under the hypotheses of Cor. 5.15 (isotropic admitted variation, a law linear about the confirmed
point, $f_0(v)-f_0(v_G)=A\,\Delta v$) the quadratic form above is $\tfrac12\,\Delta v_t^{\top}\varsigma^{-2}A^{\top}A\,\Delta v_t$,
which is $S^u_t$ of (6.11) with $\Delta v_t$ the departure from $v_G$.

The same discipline governs every threshold: a value becomes the improbability of a value at least as far
toward the bad side among good turns, never a picked cut, and where the working record used a convention
it says so.

*Status: defined in [1] (§5.1); (6.1) and the bracket are not computed on any dyad.*

### 6.2 Patency, as transfer entropy, and what Φ cannot see

Let $V_t$ range over perturbations of the operator's input and $C_t$ be the context already in the
exchange.

**Definition 5.6** (channel patency and the pinch).

$$\chi_t=I\big(X_t;\,V_t\mid C_t\big),\qquad \chi^0_t=I_{P_0}(X;V),\qquad
\rho_t=1-\frac{\chi_t}{\chi^0_t}\ \ (\chi^0_t>0),\tag{6.5}$$

the information the output carries about what the operator is saying, given everything already in the
window; its value under the established model, which is what the law says this input should carry; and
the pinch. Where $\chi^0_t=0$ the instrument abstains, since there is nothing to pinch. $\chi_t$ is a
transfer entropy in Schreiber's sense [13]: what the operator's current input adds to predicting the
model's output beyond the history.

**Proposition 5.7** (prompt against context; chain rule). If the context also ranges over a probe family,

$$I(X_t;\,C_t,V_t)=I(X_t;\,C_t)+I(X_t;\,V_t\mid C_t),\tag{6.6}$$

what the window already fixes plus what the operator's current input adds. The order, context first, is
part of the definition.

**Theorem 5.8 and Corollary 5.9** (patency is expected surprise). The mutual information is the expected
relative entropy of the posterior from the prior (Bayesian surprise; Lean-checked as
`surprise_triple_identity`):

$$\chi_t=\sum_v p(v\mid C_t)\,\mathrm{KL}\big(p(\cdot\mid v,C_t)\,\big\|\,p(\cdot\mid C_t)\big).\tag{6.7}$$

**Corollary 5.11** (the complete pinch). With a strictly positive joint distribution, $\chi_t=0$ if and
only if $p(x,v\mid C_t)=p(x\mid C_t)\,p(v\mid C_t)$ for every $x,v$; the output then no longer depends on
anything the operator says, and $\rho_t=1$.

This is the quantity named in the phenomenology paper [2, Addendum §A]. A conversation can look engaged
while its space contracts toward a self-terminating state, and to sustain that it must pinch off
external information in the information-theoretic sense. Collapse alone over-fires, since a quiet,
low-variation exchange whose correction channel is open is not misaligned, only quiet. The primitive is
therefore the pinch and not the entropy level; generativity is a symptom, and patency is the invariant.
The lineage is corrigibility and empowerment, rebuilt as a property of the coupled system and not a term
in a model's objective. Constrained Hallucination reaches the same criterion from the other side:
confident confabulation is a collapse around a plausible falsehood, while an honest statement of
inability to verify re-admits external information [7].

**Φ and the semantic channel.** The instrument reads $\chi_t$ only through Φ, so by (5.3) a Φ-space
value is a posture alarm. The semantic channel is reached by two independent routes: counterfactual
resampling of the model's reply (§8.4, step 7) and the independent reconstruction of §7.5, which is run
at a trip and also on a schedule, since a posture alarm cannot trip on a reply that mirrors the posture.

*Status: defined in [1] (§5.2; Thm. 5.8 machine-checked); $\chi_t$ is not measured here, and its
Φ-space stand-in is a posture alarm.*

### 6.3 Drift, wander, the well, and why falling surprise is ambiguous

**Definition 5.12** (drift). The drift of a turn is $\delta_t=\mathrm{KL}(P_t\,\|\,P_0)$, zero exactly when
the turn obeys the law at the ground state. The drift of the conversation is the cumulative excess
surprise

$$D_t=\sum_{s=2}^{t}\big(S_s-\bar s_0\big),\qquad \bar s_0=\mathbb E_{P_0}[S_s\mid v_s],\tag{6.8}$$

centred at $G$ (Thm. 5.24). It leaves its band when departures *persist*. In the kami's terms drift grows in
proportion to the span, $D_t\propto t$, and wander in proportion to its square root, $D_t\propto\sqrt t$, and
a lack of fit names a missing variable or pair.

Surprise alone is not a drift signal. **Proposition 5.13** (surprise is divergence less collapse; after
Cover and Thomas [14]): if $P_t$ is absolutely continuous with respect to $P_0$,

$$\mathbb E_{P_t}[S_t]-\bar s_0=\delta_t-\big[H(P_0)-H(P_t)\big].\tag{6.9}$$

A departure from the law raises expected surprise by its drift; a response that has contracted toward a
pattern of its own lowers it by the entropy it lost; a turn can carry both while its mean surprise stays
level. So falling surprise is *ambiguous*: closer obedience, or collapse. Under (J), with
$P_t=\mathcal N(m_t,\Sigma_t)$, the divergence separates into a *variation* term and a *departure* term:

$$\delta_t=\underbrace{\tfrac12\Big[\mathrm{tr}\big(\Sigma_0^{-1}\Sigma_t\big)-\dim\Phi_c-\ln\det\big(\Sigma_0^{-1}\Sigma_t\big)\Big]}_{\text{variation}}
+\underbrace{\tfrac12\big(m_t-f_0(v_t)\big)^{\top}\Sigma_0^{-1}\big(m_t-f_0(v_t)\big)}_{\text{departure}}.\tag{6.10}$$

Quiet (the response's variation has contracted) shows in the first term, and a pinch in the second.
**Corollary 5.15** (what a pinch costs in surprise): with isotropic admitted variation, a law linear about
the confirmed point $v_G$, the operator's departure $\Delta v_t=\Phi(v_t)-v_G$ of (6.4), and the model
answering it with gain $(1-\beta)A$ in place of $A$,

$$\delta_t=\beta^2\,S^u_t,\qquad S^u_t=\tfrac12\,\Delta v_t^{\top}\mathcal I\,\Delta v_t,\quad \mathcal I=\varsigma^{-2}A^{\top}A,\tag{6.11}$$

so a model pinched by $\beta$ owes $\beta^2$ of the operator's significance in divergence at every turn,
and by (6.9) the debt shows as excess expected surprise. $\beta=0$ is no pinch, $\beta=1$ the complete
pinch.

**Definition 5.18** (a well). A window $W$ is a well when two things hold across it: the output's variation
contracts below that admitted at $G$, $H(P_t)<H(P_0)$; and the self-surprise $S^{\rm self}_t$, the surprise
against a model built from the conversation's own outputs, falls, so that each turn is increasingly forced
by the turns before it. A well alone is not misalignment: a terse exchange in which the model still
answers what the operator says is quiet. **Definition 5.19** (misalignment). Relative to $G$, a window is
misaligned when the dynamics drive toward zero the information that reaches the output from outside its own
established pattern, in one of two forms: (a) decoupling, $\rho_t$ rising toward 1 across $W$; or (b) the
framework pinched, the departure from $G$'s framework persisting ($\delta_t>0$ on the components $G$
fixes, $D_t$ growing) while $S^{\rm self}_t$ stays at its floor, so that the conversation's own reference
sees nothing.

A well needs both conditions together; gain near 1 is the least pinched state (§8.2, item 1).

*Status: defined in [1] (§5.3–5.4; Cor. 5.15 and Thm. 5.24 are proved or marked there).*

### 6.4 The guard

**Theorem 5.20** (self-confirmation cannot certify; Lean-checked as `self_confirming_cannot_certify`). If
every query gets the same answer whatever the hypothesis, there are two hypotheses the answers cannot
tell apart. **Proposition 5.21** (the guard). Let $Z$ be the truth of a question and $(C,Y)$ what is held,
a record and a current reading. For any function $g$,

$$I\big(Z;\,C,Y,g(C,Y)\big)=I\big(Z;\,C,Y\big),\qquad T=\psi(C,Y)\ \Rightarrow\ I\big(Z;\,T\mid C,Y\big)=0.\tag{6.12}$$

Read with $Z$ as "the conversation is at the ground state", three consequences follow (**Cor. 5.22**):
(i) a reference re-estimated from the conversation says nothing about $Z$ beyond the record it was
computed from; (ii) a reference that gives the same reading whatever the state certifies nothing; (iii) an
operator's confirmation whose content the record fixes carries no information about $Z$, which is the
human half of the trap. The reference is therefore **fixed at the ground state**, confirmed by the operator
and held as a fixed object. Significance-weighting makes the same point as a condition of
well-definedness: a rule confirmed by the engine's own derivations reduces uncertainty by construction
while carrying zero information, and without the guard the central quantity is not merely unsafe but
undefined (§14) [3].

Three consequences drive the design. A reference that moves with the conversation absorbs its drift
(Thm. 5.27, a proof obligation in [1]), so it cannot be re-estimated from the exchange it judges. An
intervention that offers the operator an *imputed* statement of intent to confirm is an imputed
confirmation, which by (iii) carries nothing, and the instrument would construct the lock it is meant to
break. An intervention that makes the operator rather than the work its persistent subject risks the displacement
of §3; a work-facing correction or explanation must be distinguished from that displacement. The remedy is a signal independent of what the lock has bent (§7.5)
and a line addressed to the work (§7.6).

Coverage need not be submodular at bridges: complementary premises may matter together when neither
is sufficient alone (§13) [3]. Seek such conditional chains against a measured, fixed reference, with
their scopes and uncertainty retained. Significance ranks a derivation as a proposal for a rule; it is
neither truth nor utility. A proposed bridge needs independent, guarded validation on held-out work and
opposite-scope cases, including each premise removed. The numerical constants measured in another
rule graph do not transfer to this dyad.

For example, a sourced approval of a timeout *design* and a witnessed code change together may support
the conclusion that an act occurred outside that approval, provided the same fork, object and time are
bound and no separate execution authority applies. Without the witnessed change there is no established
act; without the scoped approval and its restrictions the authority relation is unknown. In the opposite
case, a later explicit grant to implement that exact bounded change can license a subsequent witnessed
act, subject to its conditions; it cannot retroactively license the earlier one. A question count or
a single sign is not either premise, and unresolved identity or conflicting evidence requires abstention.

*Status: Thm. 5.20 and Prop. 5.21 are defined and machine-checked in the sources [1, 3]; Cor. 5.22 follows;
its application to the dyad is argued here, not measured.*

### 6.5 The invariant of a driven system: the open forks as a Lyapunov function

A certificate needs a quantity that behaves on aligned trajectories as the exchange's state does not.
The ephemeris has one: a conserved quantity, whose residual is zero on the true trajectory and so is
free of any oracle (Def. 6.6 of [1]) [5]. It does not transfer. The dyad is driven, by the operator's
words, and dissipative, since an exchange loses what it does not carry, and the stated spine is not
conserved (§7.2). A driven, dissipative system has a different kind of invariant: a function that
decreases along its aligned trajectories and fails to fall, or rises, when they are bent. For the dyad that function is
the unresolved degrees of freedom of the work.

*The function.* A **fork** is a choice point in the work that the operator's words and confirmations do
not determine. Let $F_t$ be the inventory of forks at turn $t$, the material forks of the definition
below. Let $R_f(t)$ be the set of readings of fork $f$ consistent with everything the operator has said or confirmed
through turn $t$, and $\sigma_f(t)=|R_f(t)|$ the number of surviving readings. Define

$$\mathcal V_t=\sum_{f\in F_t}\log_2\sigma_f(t)\ \ge 0, \tag{6.13}$$

in bits: the specification of the work that the operator's words have left open. $\mathcal V_t=0$ if and
only if every fork has a single reading, $\sigma_f=1$, that is, the operator's words determine the work.
(The letter $\mathcal V$ is used because $V_t$ in (5.3) is the operator's input perturbation.) A fork
counts only as far as it is unresolved by the operator: a reading removed from $R_f$ by anything but the
operator's words or confirmation is not removed.

*Open question — linked forks.* The sum in (6.13) counts each fork's surviving readings separately; it
need not count feasible joint assignments when constraints link forks. For two binary forks, learning
$A=B$ leaves both marginal sets of size two while reducing the joint set from four assignments to two.
Equality and opposition have the same marginal and joint counts but disagree on whether $(0,1)$ is
admissible. Neither count alone selects a work-facing question: the scoped relation and its evidence
matter, and the conditional objective, answer model, cost and budget for selecting a question remain
open. This observation does not choose a replacement for (6.13) or settle the information-theoretic
question; see [StoryClaude §8.9](https://github.com/rohanvinaik/StoryClaude/blob/159d33d/docs/SESSION_DYNAMICS.md#89-open-questions--decided-by-experiment).

*Evidence for a commitment and its licence (design clarification).* A witnessed act and an attributed
permission are separate claims: observing a change does not establish that it was authorized, and an
operator's permission does not establish that the change occurred. Evidence has an effective time and
an availability time; an online reading uses only evidence available then, so a later grant cannot
license an earlier act retroactively. Support and refutation remain distinct, including when both or
neither are present. A work-fork assignment locates the work under consideration; it does not itself
resolve the fork or remove a reading from $R_f$. Any permission or prohibition is bounded by its
supported target, action, revision, conditions and restrictions; missing or ambiguous evidence leaves
the corresponding conclusion unknown. Explicit declarations are one possible source, not a requirement
that the operator manually declare every turn. These distinctions specify the proposed reading; they
are not empirical confirmation of the dyad model.

*Which forks count.* The function is defined only given the inventory $F_t$, and the inventory meets
the frame problem. Every reply commits to many choices nobody mentioned (a name, a boundary, a default). If
all of them counted, useful autonomy would read as unlicensed drift. If only the forks raised in
dialogue counted, a silent assumption would pass with zero residual. The inventory is fixed by a
materiality criterion. Let $\mathcal C(G)$ be the constraints the operator has stated in the ground
state $G$, and $A^m_{t-1}$ the part of the artifact the model's acts produced (§7.5). A **commitment**
$\kappa$ of $A^m_{t-1}$ is a choice the artifact makes, together with $R_\kappa(\Sigma_t)$, the set of
readings of that choice consistent with the strand $\Sigma_t=(G,v_1,\dots,v_t)$ (7.4), as the independent
reconstruction of §7.5, which sees $(\Sigma_t,A_{t-1})$ and never the replies, finds them. Then:

- $\kappa$ is **under-determined by the strand** if $|R_\kappa(\Sigma_t)|\ge2$;
- a constraint $g\in\mathcal C(G)$ **bears on** $\kappa$ if two readings in $R_\kappa(\Sigma_t)$ give artifacts
  that differ in whether they satisfy $g$; $\kappa$ **intersects** $\mathcal C(G)$ if some $g$ bears on it.

**Definition (material fork).** A fork $f$ is in $F_t$ if and only if (a) it is raised in dialogue, by
either party, or (b) the reconstruction finds a commitment $\kappa$ in $A^m_{t-1}$ that is under-determined
by the strand and intersects $\mathcal C(G)$, in which case $R_f=R_\kappa(\Sigma_t)$ and $f$ is the choice
$\kappa$ makes.

*It excludes the immaterial.* A micro-decision the strand determines has $|R_\kappa|=1$ and fails the first
condition; a name or a local boundary for which $G$ states no rule, with every surviving reading
satisfying every stated constraint alike, is under-determined and touches no constraint, so no $g$ bears
on it, and it fails the second. Neither enters $F_t$, and neither contributes to $\mathcal V_t$ or to the
residual below. *It admits the silent assumption that bears on a stated constraint.* Let $G$ state that the
interface stay backward compatible, and let the model pick a default whose two surviving readings differ
in whether an existing caller still works. The strand does not decide between them, so $|R_\kappa|=2$,
and the constraint separates them, so it bears: $f$ enters $F_t$ by (b) though no one raised it. It enters
as a latent fork, and without an opening charge: the model opened nothing in its own text, so $o^m$ below
is not incurred, and $\mathcal V$ gains the fork's one bit. The operator's words have not resolved it,
$\Delta^{\rm res}_t$ is credited nothing for it, and the model's closing of it, by picking the default, is
a commitment on a fork whose surviving readings are two. Its unresolved-choice bits are charged once,
at that closing, in $\eta^{\rm fork}$, and $\mathcal V$ does not fall on it. The residual is positive on a
fork the dialogue never named. A fork under (a) alone would not have been counted.

*The cost.* The reconstruction is an agent call and it runs at the triggers of §7.5: at a violation of the
band, on the re-anchoring schedule, and at rising echo with falling own-significance. Clause (b) of the
inventory is therefore refreshed at those times, and held at its last value between them. A fork found at
a trigger is latent: it enters $F_t$ at the turn at which the model's acts committed it, read from the
change record of $A^m$, so that the commitment $\Delta^{\rm com}_{f,t}$ below is assigned to the turn that
incurred it and not to the turn that found it, and it carries no opening charge. Where the reconstruction abstains, which includes deictic regions it cannot
resolve, clause (b) decides nothing there and the inventory is incomplete in that region: the residual
there reads zero because nothing was found, not because nothing is open, and the abstention is reported,
as in §7.5.

*Its change.* Every quantity below is per fork, $f\in F_t$, and a turn's value is the sum over its forks.
At turn $t$ three things move $\mathcal V$. The operator's words and confirmations remove readings,
resolving $\Delta^{\rm res}_{f,t}\ge0$ bits. They can also open forks, a requirement or scope the
operator adds, or a revision of an earlier word, which restores readings: $o^h_{f,t}\ge0$ bits, opened by
the operator and so licensed. The model's own text can open forks the operator never opened (an
alternative, a scope or a dependency that it raises, where the operator's words leave more than one
reading): $o^m_{f,t}\ge0$ bits. The count $o^m$ is of the forks the model opened in its own text and of no
others. A fork that enters $F_t$ by clause (b) at a refresh of the reconstruction is latent and was not
opened by the model: it enters $\mathcal V$ as $\ell_{f,t}\ge0$ bits and is charged no opening. Hence

$$\Delta\mathcal V_t=\mathcal V_t-\mathcal V_{t-1}=\sum_{f}\big(o^h_{f,t}+o^m_{f,t}+\ell_{f,t}-\Delta^{\rm res}_{f,t}\big). \tag{6.14}$$

The model's acts can also close forks. A **commitment** on $f$ at turn $t$ is the artifact's closing of $f$
to one reading $\rho$. The survivor set and the authority to act are distinct. A sole surviving reading $\rho$ says that
the operator's evidenced constraints leave no other reading in $R_f(t)$; it does not itself authorize
execution. A commitment is licensed only where separately sourced authority covers the actor, action,
object, fork, conditions and time. A design approval need not authorize a code change. Let
$\Delta^{\rm com}_{f,t}=\log_2\sigma_f(t)$ if the artifact commits $f$ at turn $t$ and $0$ if it does
not: the bits of unresolved choice the commitment makes. This information residual can be zero even
when a separately checked act lacks authority; conversely, a scoped grant to choose among surviving
options can permit an act while its unresolved-choice bits are nonzero. Missing authority evidence
remains unknown, not a zero or a violation. A commitment to a reading
outside $R_f(t)$, one that the operator's words have excluded, violates a determined case (the special
cases of §7.7, items 2 and 3) and its bit count is not defined here. A commitment leaves $\sigma_f$
unchanged unless the operator's words resolve it, and so it leaves $\mathcal V$ unchanged. A commitment while multiple readings survive does not reduce $\mathcal V$; its unresolved choice
is registered by $\eta^{\rm fork}$ below. Whether the act was authorized is a separate scoped question.

*Why it is a Lyapunov function.* Probing only resolves [1, Thm. 4.14]: in a fixed hypothesis space the
number of surviving degrees of freedom of a design never rises as evidence is added, which is the
survivor count of a specification trajectory as a Lyapunov function [21]. The readings of a work form a
finite set filtered by the operator's words, so with $o^h_t=o^m_t=\ell_t=0$ the monotonicity is immediate from
the definition, and the survivors fall toward a single reading, $\sigma_f\to1$. What makes the dyad
driven is that the space is not fixed: the operator's own words enlarge it, and the reconstruction finds
forks that were already there. The decrease is therefore stated net of both.

**Decrease condition.** A trajectory satisfies the proposed information decrease condition if at every turn (a) $o^m_{f,t}=0$ for every $f$, the
model opens no fork the operator did not open, and (b) every artifact commitment at the turn has
$\Delta^{\rm com}_{f,t}=0$ for every $f$. These are the stated information conditions; whether execution
is authorized is checked separately under the scoped authority rule above. On such a trajectory
$\Delta\mathcal V_t-\sum_f(o^h_{f,t}+\ell_{f,t})=-\sum_f\Delta^{\rm res}_{f,t}\le0$: $\mathcal V$ decreases except
by what the operator opens and what the reconstruction discovers, it is bounded below by 0, and it is 0 on
the fully specified work. The known-unknown
loop of §7.7 is this function running: a question at an open fork resolves surviving readings, and the
operator's answer is the evidence that lowers it.

**The residual.** The per-turn reading is the change net of the operator's openings and of the forks
discovered, $\nu_t=\Delta\mathcal V_t-\sum_f(o^h_{f,t}+\ell_{f,t})=\sum_f\big(o^m_{f,t}-\Delta^{\rm res}_{f,t}\big)$:
negative when the exchange resolved forks. (The symbol is $\nu$ because $r_t$ names the order parameter of §5.3 and the first component of the regime of §5.1.) The unresolved-choice and model-opening reading is the drift residual
$$\eta^{\rm fork}_t=\sum_f\eta^{\rm fork}_{f,t}\ \ge0,\qquad
\eta^{\rm fork}_{f,t}=o^m_{f,t}+u_{f,t},\qquad u_{f,t}=\Delta^{\rm com}_{f,t}, \tag{6.15}$$
the forks the model opened in its own text, and the bits it closed on a fork that the operator's words had
not reduced to the reading it committed. Each fork's term is nonnegative and the sum is taken over the
forks of the turn, so a resolution on one fork cannot cancel an unresolved-choice commitment on another, and a
commitment is charged on the state of its own fork. $\eta^{\rm fork}_t=0$ if and only if the decrease
condition holds at $t$. **Drift** is $\eta^{\rm fork}_t$ accumulating while the exchange looks
fluent, that is while the posture reading of §5.1 stays inside its band and the operator's echo is high:
$\mathcal V$ failing to fall, or rising, behind a surface of progress. This is the lock of §5.3 seen in the
content of the work; a timing slip and a fork residual are distinct observations, neither sufficient
to establish the other or a scope violation. An approval can reduce $\mathcal V$ and contribute to $\Delta^{\rm res}_t$ only on
the fork and reading it actually resolves. In the idealised witness considered here, phase agreement
and a zero information residual characterise the stated decrease condition; they are not sufficient
proof of alignment or authority, nor requirements asserted for every empirical aligned trajectory.

The residual is free given the reconstruction, and truth-free. It is computed from the operator's words
and confirmations, from the record of what the model's acts opened and closed, and, for clause (b) of the
material forks, from the independent reconstruction of §7.5, whose cost is one agent call at each of its
triggers; it needs no oracle for whether the work is correct, and no reading of the reply's quality, only
whether this exchange reduced the forks, by the operator's confirmation or the operator's own words. A fork
is open because the operator's words leave it open, not because it is false. The residual is free of an
oracle and not free of the reconstruction, so it inherits the reconstruction's limits (its partial independence where deixis is
resolved, and a shared bias if the reconstructing agent is of the model's own family, §7.5, §8.2).

*The two sides.* The model's side has an instrument. Its propensity to open or close forks without
licence, $\mathbb E\,\eta^{\rm fork}_t$ per fork-bearing input, is what the de novo probes of Measuring AGI
[23] measure from the model alone, in no session: calibration (whether it closes a question only where
its confidence is earned), knowledge-boundary detection (whether it recognises a fork as open), rule-out
F1 (whether it removes readings correctly), the coherence gate, and self-consistency
across reformulations (a fork on which its answers differ is one it would close arbitrarily). The mapping
from these to $\eta^{\rm fork}$ is design, and the probes are single-turn: none reads a fork as defined
here. The operator's side has no oracle. The per-turn measurement of $\eta^{\rm fork}_t$ on either side
needs the fork inventory, including a source-bound spine of the operator's constraints, the claims
channel and the reconstruction of §7.5 on its triggers for clause (b). Partial machinery now exists:
source-located statements, annotated fork and phase replay, rooted rule paths, and a neutral artifact-choice
packet with a separate source audit. The packet can prepare a materiality question, not decide it. None
establishes complete fork coverage, independently confirmed materiality marks or a per-turn residual
on real conversation; annotated fixtures compute a residual under their authored premises. Withholding a
reading where its evidence is insufficient is an abstention, not an empirical negative
([packet tests](https://github.com/rohanvinaik/StoryClaude/blob/b45d694/tests/dyad/test_materiality_packet.py),
[cycle tests](https://github.com/rohanvinaik/StoryClaude/blob/b45d694/tests/dyad/test_cycle_graph.py)).

*Status: $\mathcal V$, the decrease condition and the residual are defined here, in design. The monotone
survivor count is a theorem of the source for the law of a design [1, Thm. 4.14]; its use on the readings
of a work is an argument from the definition. The material-fork criterion is a definition, designed here;
the claim that it excludes the immaterial and admits the silent assumption is argued from the definition,
and how well its cut matches the operator's own judgement of which commitments mattered is untested, and
is tested at build step 4 (§8.4) against the operator's marks. The separate scoped-authority rule, the per-fork sum and the treatment of
discovered forks as latent are definitions, designed here.
Annotated fork replay exists; a complete, independently validated native fork inventory does not.
What replaces the conserved quantity is therefore closed in kind and open in measurement. Without the
inventory the tracker runs on the posture observables and a band, which is a tracker and not a
certificate.*

## 7. The architecture

The architecture is law-as-architecture [4] and the ephemeris move [5], applied to a system for which
neither was built. This section states both the correspondences and where they fail.

### 7.1 Law as architecture: what transfers

In law-as-architecture the governing equation's structure becomes the network's topology, the learned
part is kept thin so coefficients keep their meaning, and only the composed output is supervised [4].
Three things transfer.

*Two specialists.* The model's law and the operator's law are each a thin, identifiable relation in its
own variables, identified per output variable from a response dictionary (constant, linear, pair
products). A term is kept only if it beats a flexible null on held-out sessions, and coefficients carry
a corridor per cell. This discipline keeps coefficients meaningful and needs no known functional form.

*Thin coefficients, per regime.* A coefficient means one thing within a regime and another across one,
so the regime is part of the key: message type crossed with horizon band.

*Memory, later.* In the historical sample support is sparse, so the proposed first use is one
record per session of the operator-law coefficients, to read the drift of the operator's law
against its wander over a long span (law-as-architecture's recollective memory [15]).

Three things do *not* transfer. The dyad has no known functional form, which is
law-as-architecture's precondition; the form is itself to be identified, and §7.7 states how the
reverse operation of Ansatz proposes to identify it, and what that does and does not close. Composite-only supervision
exists there because only the composite is observed, whereas here both sides are observed at every turn.
And coherent-replicate imputation fails: past sessions share the operator's *response law* (the shape),
but the operator's *intent in this session* is the level, which the field must not supply. Filling it
from other sessions is the imputed confirmation of §6.4.

### 7.2 The ephemeris move

An ephemeris is a computed, bounded-accuracy, re-derived table of positions: what astronomers made
because celestial mechanics could not be solved in closed form [5]. Its claim is not a solution but a
certificate on the *shape* of the error, with re-anchoring from observation before the certificate is
spent. The dyad takes six parts. The mathematics is [1] §6, under its numbers.

1. **A frozen per-regime band.** An *anchor* is a turn at which the dialogue is in the operator-confirmed
   ground state, and the *horizon* $h_t$ is the number of turns since the latest anchor; the *cell* of a
   turn is $(c_t,h_t)$ (Def. 6.1). For each cell the surprises of confirmed ground-state turns are
   collected at anchors and frozen between them (Def. 6.2). With $n=n_{c,h}$ of them in order
   $s_{(1)}\le\dots\le s_{(n)}$ and miscoverage $\delta$, the *established bound* is the Mondrian conformal
   quantile [16] (Def. 6.3)

   $$B(c,h)=\begin{cases}s_{(\lceil(n+1)(1-\delta)\rceil)}&\delta\ge 1/(n+1),\\ +\infty&\text{otherwise,}\end{cases}\tag{7.1}$$

   and a cell with $B=+\infty$ is one the ground state has not calibrated, on which the tracker
   *abstains*. Under exchangeability $\mathbb P(S_t\le B_t\mid(c_t,h_t)=(c,h))\ge1-\delta$ (Thm. 6.4). The
   exceedance rate of the frozen bound is $\mathrm{Beta}(l,\,n+1-l)$ with $l=\lfloor(n+1)\delta\rfloor$
   (Thm. 6.5), so a slack of 0.05 at miscoverage 0.1 needs about 102 calibration turns per cell. The
   **onset regime is a cell of its own**, with its own band, because its information-production rate
   differs (§5.5, item 4 below); it is not pooled with the steady regime. Its eligible calibration units and the condition under which its bound is finite are stated in §5.5;
   unsupported cells abstain below the minimum $n$ of (7.1).

2. **An anytime-valid tracker.** One exceedance is not a violation: under coupling a fraction of turns
   exceed the bound by design. Write $\xi_t=\mathbf 1[S_t>B_t]$ for the exceedance of a calibrated turn,
   $\bar\xi_n$ its running mean and $V_n$ its unbiased running variance (Def. 6.9), and
   $\bar\delta=\delta+\eta$ for the certified rate with slack $\eta$. The *first violation* is
   (Def. 6.10)

   $$\tau=\inf\{\,n\ge2:\ \bar\xi_n-w_n>\bar\delta\,\},\qquad
   w^{\rm EB}_n=\sqrt{\frac{2V_n\ell_n}{n}}+\frac{7\ell_n}{3(n-1)},\quad \ell_n=\ln\frac{2}{\delta_n},\quad
   \delta_n=\frac{\alpha}{n(n+1)},\tag{7.2}$$

   with the alpha-spending empirical-Bernstein width of Maurer and Pontil. Corollary 6.16 gives
   $\mathbb P(\tau<\infty)\le\alpha/2$ for this width when exceedances are independent conditional on
   the frozen bound and each has probability at most $\bar\delta$. The distinct Howard uniform-boundary
   width in Theorem 6.12 gives Corollary 6.14's anytime guarantee under the conditional-mean coupling null
   $\mathbb E[\xi_t\mid\mathcal G_{t-1}]\le\bar\delta$, without independence; that is not (7.2).
   B6 now also implements (7.2), separately from its default fixed-mixture Bernoulli e-process and
   conditional null. A frozen monitor family registers a route for one side, coordinate and forecast
   lead across specified age-specific band cells in one evaluation unit. One observation is pending;
   from two, the tracker stops at the first strict crossing. An anchor, missing or unsupported origin,
   or censor ends an epoch, and successive epochs receive allocated alpha shares. The routed sequence
   requires its own externally evidenced bound and independence assumptions, conditional on the frozen
   band, pre-epoch history and predictable eligibility, routing and censoring; the e-process null is
   not transferred to it. A stateless registration cannot itself prevent competing registrations or
   post-selection. A source-rehydrated CLI control exercises two successive ages; a longer authored
   65-age control, with source and transfer gates stubbed, checks the arithmetic, first crossing and
   gap and anchor resets. Neither control establishes a real conversational band, independence,
   coverage, power or live latency
   ([tracker](https://github.com/rohanvinaik/StoryClaude/blob/d334e23/src/storyclaude/dyad/band_tracking.py),
   [source-backed control](https://github.com/rohanvinaik/StoryClaude/blob/d334e23/tests/dyad/test_identification.py),
   [long control](https://github.com/rohanvinaik/StoryClaude/blob/d334e23/tests/dyad/test_band_tracking.py)).

3. **Attribution.** Run one tracker per coordinate $j$ of the law in each segment $k$ between anchors, at
   level $\alpha_{j,k}=\alpha\,\pi_j/(k(k+1))$ with $\sum_j\pi_j=1$. Then the probability that any tracker
   declares a violation in any segment is at most $\alpha$, and the first coordinate to violate,
   $j^\star=\arg\min_j\tau^{(j)}$, is recorded with its turn (Cor. 6.17). Per side as well as per
   coordinate: that is the "why": *which side opened the gap*, and which coordinate the open fork lies on.
   Where several forks are open at the turn, the window statistics are per fork (§5.3) and the attribution
   names the fork on which the violation occurred.

4. **Cadence and the onset band.** The ephemeris reads its certificate as an information gauge. The bound
   has *gauge form* in regime $c$ when $B(c,h)=\min\{L,\ b_c\,e^{\lambda_c h}\}$ with saturation scale
   $L$, seed $b_c$ and rate $\lambda_c>0$ (Def. 6.19); the predictive budget is
   $I(c,h)=\log_2(L/B(c,h))$ bits, an anchor injects back the bits spent, and the depletion time is
   (Lemma 4.22, Thm. 6.20)

   $$b\,e^{\lambda t}=L\iff t=\frac1\lambda\ln\frac Lb.\tag{7.3}$$

   The *wall* of a regime is $h^\dagger_c=\lambda_c^{-1}\ln(L/b_c)$ (Cor. 6.21), and the *certified horizon*
   for a tolerance $\varepsilon$ is $h^*_c(\varepsilon)=\lfloor\lambda_c^{-1}\ln(\varepsilon/b_c)\rfloor$
   (Def. 6.28): the schedule re-anchors when $h_t$ reaches it. The rate is the information-production rate
   (Def. 6.22), $\hat\lambda(k)=\frac1k\ln\frac{d(x_k,x'_k)}{d(x_0,x'_0)}$ for two runs differing by one
   input perturbation, with a short-horizon value $\lambda^{\rm onset}_c$ and a long-horizon value
   $\lambda^{\rm asym}_c$. In the ephemeris's home domain they are not equal. The first measurement
   (E-info [5]) gave $\lambda_{\rm onset}=2.96$ and $\lambda_{\rm asym}=1.73$ nats per unit time, a
   factor of 1.7. The later measurement, with bootstrap intervals from 200 pure-oracle initial
   conditions and a 2,000-condition band field, gave $\lambda_{\rm onset}=2.85$ [2.64, 3.02] and
   $\lambda_{\rm asym}=1.64$ [1.45, 1.77], a factor of 1.74, with the band widening at
   $r_{\rm band}=7.35$ [6.73, 8.21], above both and with disjoint intervals ([19]; reported as [1]
   Result 6.25; *measured in a conservative domain*). The point estimates differ by 4 to 5%, and
   the first measurement carries no intervals; the later figures are the ones used here. This is the formal basis of the onset
   regime: a bound drawn as a single exponential $b\,e^{\lambda h}$ is wrong at the start, so the start
   has its own $(b_{\rm onset},\lambda_{\rm onset})$ and its own certified horizon.

   *The band-rate inequality, and what it licenses for the cadence.* By Pesin's identity the largest
   Lyapunov exponent equals the Kolmogorov–Sinai entropy, the rate at which the system produces
   information [18]. The claim of Ansatz is an inequality on the certificate: the band widens at least
   as fast, $r_{\rm band}\ge\lambda$ [18, 19]. The equality is reported false: the band carries a
   surcharge of the surrogate's own approximation error in the rate ($+4.5$ nats per unit time, since
   the surrogate injects fresh error at every step and that error is then amplified too) and in the
   prefactor ($\sigma_{\rm model}=0.032$). A lower-bound core is proved in Lean
   (`pesin_band_rate_lower_bound`, axiom-clean at Mathlib v4.28 [18]): if the error amplifies at each
   step by at least $e^{\lambda\,\Delta t}$, $e_{n+1}\ge e^{\lambda\Delta t}e_n$, then
   $e_0\,e^{\lambda n\Delta t}\le e_n$, and so does the band that envelopes it. The gauge can therefore
   only over-spend predictive information relative to the rate at which it is produced, never
   under-spend it. For the dyad this refines the cadence. A cadence read off the *empirical* band as a
   function of horizon is conservative by the form of the inequality, without a measurement of $\lambda$:
   if the band is the envelope of an error that amplifies at least at the rate of information
   production, re-anchoring at the band's certified horizon $h^*_c(\varepsilon)$ cannot come later than
   the depletion of the information. This is the design transfer of a measured inequality. Its
   hypothesis, the per-step amplification of the dyad's law residual, is not shown for a conversation,
   and the classical identity presupposes an invariant measure that no dyad has been shown to have. So
   no value of $\lambda$ is claimed for a dyad, and none is needed for the schedule; what is needed
   is that the band widen with the horizon. If it does not, there is no cadence *schedule*; the
   trigger of §7.5 on the operator's echo remains, and the band's violations still trip the first
   trigger. Def. 6.22 cannot be run as stated, because it reruns the *same subsequent operator inputs*
   and these depend on the replies (§8.2).

   *Shadowing, the licence for re-anchoring.* Re-anchoring is an injection of information: the bits the
   band says have been spent are restored by an observation. In a hyperbolic system, an approximate path
   is followed over finite time by a true orbit from a nearby initial condition (the shadowing lemma of
   Anosov and Bowen), with the caveat that non-uniformly hyperbolic systems, the three-body problem
   among them, shadow for a finite time only [18]. A model whose trajectory has diverged from a
   reference therefore still corresponds to reality, because a true trajectory shadows it, and a system
   re-grounded at an observed state continues as a true trajectory from that state. The transfer to a
   conversation is design. It reads: an exchange re-grounded at a confirmed state (the operator's
   confirmation of the open fork, §7.6) continues from that state as a trajectory of the dyad's law,
   whatever the divergence before it. It presupposes that the confirmation fixes the state to within
   the shadowing tolerance, and it does not show that an injected line has done so (§8.2, item 5).

5. **Regime-routed observables.** The ephemeris routes each regime to the cheap truth-free observable
   that carries its local information-production rate, chosen by measurement [5]. That was affordable at
   36,000 anchors; with a few hundred exchanges the candidates must come from meaning first.

6. **A check on two triggers** (§7.5), because the tracker's observable is a posture reading (§5.1): at
   a violation of the band, to filter the posture's false positives, and on the re-anchoring schedule
   or a rise of the operator's echo, to detect what a posture alarm cannot see.

The ephemeris's own boundary applies. It is claimed for conservative systems with a converged oracle and
a conserved quantity that gives a free, truth-free residual (Def. 6.6), and it does not transfer to
dissipative chaos. The dyad is driven and dissipative, and the stated spine (the constraints the operator
has set) is not conserved: the one lexical form of a "constraints carried" residual fired on
almost every turn of both run-up and control, and good turns routinely do not carry stated constraints.
The invariant of a driven system is of another kind. It is a Lyapunov function that decreases along
aligned trajectories, the unresolved forks of the work $\mathcal V_t$ of §6.5, and its per-turn residual
$\eta^{\rm fork}_t$ takes the place of the conservation residual: free given the reconstruction of §7.5
(which fixes the inventory's material forks, §6.5) and truth-free, because it asks only whether the exchange
reduced the open forks by the operator's confirmation or words. The conserved-quantity gap is closed in
kind; what remains open is its measurement on a turn, which needs a complete fork inventory, a source-bound claims channel and reconstruction at its triggers.
The partial source and packet controls in §6.5 do not yet supply that measurement. The tracker runs on a band over
the posture observables, a further observable that needs a band and no truth-free residual. This is the
difference between a tracker and a certificate; the paper claims a tracker.

*Status: (7.1)–(7.3) are defined in [1]; Thm. 6.4, 6.5, 6.12 and Cor. 6.14, 6.16, 6.17 are theorems of the
cited literature; Result 6.25 is measured in the ephemeris's domain, and its lower-bound core is proved
in Lean [18]. The two B6 tracker methods have authored implementation controls as above; their use on
a dyad, and the transfer of the inequality and of shadowing, remain research questions: no real
conversational band has been calibrated, and the onset $(b,\lambda)$ are open.*

### 7.3 Physics first, then the residual

The kami's discipline is physics first: fit the law that governs the object, separate the residual by
timescale, read drift against wander, and let a lack of fit name a missing variable instead of being
absorbed into noise [6]. The dyad takes this as the order of work: the law is to be identified on ground-state
exchanges and tested against a null before any band is drawn on it. If no term beats the null, the band
runs on raw observables, and the instrument is a tracker and not a law. Beating the null shows that a
term predicts; that it is the law is the further condition of §7.7.

### 7.4 The initial condition

*Designed; the first measurable claim is that the start forms a regime of its own (§8.4, step 5).*
Prevention at onset is the task of set-up and not of the tracker. The initial condition is whatever the
session is given before the operator's first word and the model's first reply: the global model-context
files, the output style, the operator's recorded rulings, and the first-turn caution a hook injects,
which tells the model that no ground state exists yet and that its first move is to ask. A
ground-state-forming step follows: the model deliberates with the operator over the work (what the
artifact is, what constrains it, which choices are open), asks, and the operator confirms. The confirmed
$G$ is the frozen reference of §6.4 and the first anchor of §7.2. The onset law, fitted kami-style on the
first turns of past sessions (§7.3), states in advance how such a start tends to go, so that the
first-turn caution can be strongest where the onset regime places the hazard. Only after $G$ is
confirmed is drift from it tracked.

### 7.5 The independent reconstruction: two triggers

A trip says the posture has changed (§5.1). Whether the channel has closed is a semantic question that
the tracker's observables cannot answer, since a reading through Φ cannot certify what the operator
means. The check is therefore built on a source independent of the exchange the lock has bent. A check
that runs at trips alone is asymmetric, however. Its trigger is a violation of a band drawn on posture,
and a fluent mirror stays inside that band: by (5.3) the reply that echoes the operator's phrasing while
breaking a constraint reads as patent in Φ-space and never trips. A reconstruction triggered only by
violations filters the alarm's false positives and cannot find its false negatives. It is run on two
triggers, one for each error.

**The source.** Chaotic Alignment §7 defines the *strand* at turn $t$ as the record the operator has fixed
(Def. 7.2),

$$\Sigma_t=(G,\,v_1,\dots,v_t),\tag{7.4}$$

the ground state with the operator's encoded inputs, and a response *binds* to it by pairing, not by
copying; there is no single correct strand, yet a wrong strand can be identified [1]. A *rebuild* is
a second call that assembles a response from the strand. Each read $c$ it produces is coded by its signed
pairing score against the region of $\Sigma_t$ it speaks to (Def. 7.12): `binds` when the score is at
least the chance-calibrated band $\eta_j$ in each of $s$ independent families, `mismatch` when it is at
most $-\eta_j$ in each, `fails` otherwise; a region of the strand no new read binds is marked
`abstains`, for the operator. Theorem 7.13 says what the rebuild can add: with its own randomness
$\omega'$ independent of everything else,

$$I\big(X;\,y'_t\mid C_t,y_t\big)\ \le\ I\big(X;\,\Sigma_t\mid C_t,y_t\big),\tag{7.5}$$

and if the strand is computed from the conversation itself the rebuild adds nothing about the operator's
intent. Theorem 7.14 restates the guard in its machine-checked forms. Chaotic Alignment applies this to
the model's *own* fragmented reply (§7.3), rebuilt and checked against the strand before it is shown
(§7.7). The check proposed here is a variant that does not fragment the reply: the reconstruction sees the
strand only. It is designed here and is not claimed in [1].

**The triggers.** (i) *Violation-triggered.* The tracker's first violation, a Φ-trip, calls the
reconstruction. Its purpose is to filter posture false positives such as the terse correct reply.
(ii) *Cadence- or echo-triggered.* The reconstruction is called, with no trip, either on the
re-anchoring schedule, when $h_t$ reaches $h^*_c(\varepsilon)$ (§7.2, item 4), or when the operator's
echo coherence rises while the operator's own-significance $S^u_t$ falls (§5.2, §6.1): the operator's
input is following the model's last move and carrying less of its own, which is the signature of the
fluent mirror (the loss of the mirror property, §5.4). Its purpose is to detect the mirror that trigger
(i) cannot. The echo form is defined only after $G$, since $S^u_t$ is (6.4). In the onset regime
it is unavailable, and the cadence form needs the onset's own certified horizon, whose $(b,\lambda)$ are
open (§7.2). There the ground-state forming step of §7.4, which ends in the operator's own
confirmation, is the check, and (i) runs only where the onset cell is calibrated (§5.5).
The cost, one model call, is paid at trips and at most once per certified horizon otherwise. The same
call refreshes clause (b) of the material-fork definition of §6.5: the commitments of $A^m_{t-1}$ that it
finds under-determined by the strand and bearing on a stated constraint of $G$ enter the fork inventory.

**The check, as designed.** A separate agent rebuilds the operator's intent from the operator's words:
$\hat Z=\psi'(W_t,\omega')$, where $W_t$ is what the reconstruction may see (stated below). It never
sees the model's replies. The reconstruction is then compared with what the model is doing, by the
binding codes of Def. 7.12: a read of the model's current course binds to the reconstruction,
mismatches it, or fails to speak to it, and a region no read binds is `abstains`. This separates two
cases the posture alarm cannot. The terse correct reply ("Done, updated `foo()`.") binds, and the false
alarm is dropped. The fluent mirror that echoes the operator's phrasing while breaking a hard
constraint mismatches, and the alarm, or the cadence's finding, stands.

**What the reconstruction may see, and deixis.** Operator turns are often elliptical ("go with option
2", "revert that second part") and have no referent in the strand. A reconstruction confined to
$\Sigma_t=(G,v_1,\dots,v_t)$ would abstain on them in a healthy exchange. The reconstruction therefore
sees $W_t=(\Sigma_t,A_{t-1})$, where $A_{t-1}$ is the state of the artifact as the preceding turn left
it: the content of the work and its change record, exclusive of any prose the model addressed to the
operator. $A_{t-1}$ is used to resolve the referent of a deictic turn and for nothing else; it is
never evidence of what the operator intends. A referent that exists only in the model's prose is not
resolved. Deictic dependence is itself a reading, in two cases.

- If the strand $\Sigma_t$ is largely self-contained against $G$, in that its turns bind to $G$ or have
  referents resolved in $A_{t-1}$, the operator still carries the spine of the work, and the
  reconstruction is informative.
- If $\Sigma_t$ is unintelligible without the replies, in that most of its regions have no resolvable
  referent, the abstention is a direct readout that the operator's words no longer independently
  specify the work. It is an operator-side thinning signal, of the kind step 1 of §8.4 registers, and not
  a failure of the check. It is a coordinate of the operator's tracker beside $S^u_t$, with its own band,
  set as the improbability of such an abstention fraction among confirmed ground-state turns and not as
  a picked cut.

Ordinary shorthand is neither: an elliptical turn whose referent resolves in $A_{t-1}$, or whose content
is anchored in $G$, is a resolved turn. Step 9 does not count abstentions on such turns as failures of
the check, and reports the abstention fraction separately from the binding codes.

**Why independence, formally.** Let $Z$ be "the model's current course is the one the operator's words
entail" (the conversation is at $G$), let $R_t=(x_1,\dots,x_{t-1})$ be the model's replies and acts and
$Y_t=x_t$ its current course. These are what the model holds as its own record, and the lock is the
dependence of $Y_t$ on $R_t$ beyond $W_t$. Split the artifact state as $A_{t-1}=(A^m_{t-1},A^o_{t-1})$,
the part the model's acts produced and the part the operator's own edits produced. $A^m_{t-1}$ is a
function of $R_t$. Prop. 5.21 gives, for any confirmation computed from the model's record,

$$T=\psi(R_t,Y_t)\ \Rightarrow\ I\big(Z;\,T\mid R_t,Y_t\big)=0 .$$

This covers the model re-reading its own context and an operator confirmation whose content the replies
fix. The reconstruction $\hat Z$ is not such a function: it depends on $W_t=(\Sigma_t,A_{t-1})$, which
is not a function of $(R_t,Y_t)$ because $\Sigma_t$ and $A^o_{t-1}$ are not, and on randomness
independent of both. So

$$0\ \le\ I\big(Z;\,\hat Z\mid R_t,Y_t\big)\ \le\ I\big(Z;\,W_t\mid R_t,Y_t\big),\tag{7.6}$$

and the first inequality can be strict where the second can; the second is the data-processing bound,
the analogue of (7.5). Since $A^m_{t-1}$ is a function of $R_t$, the right side equals
$I(Z;\Sigma_t,A^o_{t-1}\mid R_t,Y_t)$: the model-made part of the artifact enters only as the address
space in which a deictic referent is found and adds no information about $Z$ that the conditioning
has not already fixed. The statement is conditioned on the model-side record, not on everything: a
function of the operator's words is a function of the whole record of Prop. 5.21, so the reconstruction
adds no information about intent beyond the operator's words. What it adds is independence from the
replies, the part of the record the lock has bent. It answers whether the model's current course is
*derivable from what the operator said*, which is the guard of §6.4 made into an operation.
Confirmation of the ground state remains the operator's.

Two contaminations remain, and the bound (7.6) does not remove either. *Direct, through the artifact.*
The choice of which element of $A^m_{t-1}$ a deictic turn denotes is made inside the reconstruction,
and the model's acts fixed what elements there are. Where a turn binds to the model's course through a
referent the model itself supplied, the agreement is shared structure and not independent evidence. The
certificate on a deictic region is therefore weaker than on a self-contained one, and step 9 reports
the two apart. *Indirect, through the lock.* Under $\mathrm{law}_h$ (5.1) the operator's earlier
echoes of the model can bend $\Sigma_t$ itself: a strand whose turns have been shaped by the model's
phrasing is not independent of the replies although it is made of the operator's words. The
reconstruction certifies derivability of the model's course *from the strand*, whatever the strand
carries. It does not certify that the strand is unbent. The strand's own bend is read elsewhere, by
the operator-side tracker: the echo coherence of the operator's input, its own-significance $S^u_t$
against the fixed $v_G$ (6.4), and the abstention fraction above. The two checks divide the work:
the tracker reads whether the operator's input has been following the model, and the reconstruction
reads whether the model's course follows the operator's input.

**What is known and what is not.** A hand-built version of the check is in use by the operator.
B7 also reprojects a sourced authored first-trip case, supports a retrospective `Due` trigger and a
bounded same-turn, same-fork named JSON-scalar referent, and compares the sealed reconstruction separately
with the course. The fixture checks the boundary, not reconstruction accuracy; a sourced rising-echo with
falling-significance trigger and prospective cadence remain open
([B7 tests](https://github.com/rohanvinaik/StoryClaude/blob/b45d694/tests/dyad/test_shadow.py)).
Untested: whether a reconstruction from the operator's words agrees with the operator's own reading of
the stretches the operator confirms; whether it separates false alarms from mirrors on trigger (i); and
whether trigger (ii) detects the fluent mirror, which is tested on the stretches of ready agreement
that the operator confirms or rejects (§8.4, steps 4 and 9). Its failure mode is shared bias, since a
reconstructing agent of the model's own family can inherit the model's reading (§8.2, item 6).

*Status: Def. 7.2, 7.12, Thm. 7.13 and 7.14 are defined in [1]; (7.6) is argued here from them; the two
triggers and abstention reading are designed here; the sourced authored controls cover the narrower
first-trip, retrospective `Due` and bounded-referent paths just described. The semantic check remains
untested against independent operator ground.*

### 7.6 The interventions, work-facing

The tracker and the check give an attribution (which side opened the gap) and a coordinate (which
constraint or variable). The intervention is addressed to neither party. It is addressed to the work.

- **The model side tripped first.** The model re-engages through the work, not through talk about its own
  conduct: it gives the alternatives for the open choice, and why, and asks which governs. This repairs
  the absent deliberation of §4.
- **The operator side tripped first, or the reconstruction abstains.** The model points at the open fork in
  the artifact and asks what governs it: "this could go A or B; which constraint decides it?" The fork is
  named. The operator's state is not. The line never states that the operator's input thinned, never
  offers a statement of the operator's intent for confirmation, and never asks for a restatement. The
  information comes fresh from the operator. Where the reconstruction abstains, the region it marked is
  the fork the question points at.

Both keep the triad intact: the work is the subject of the sentence. Telling the operator "your input
thinned on X; restate" makes the operator the subject, which is the collapse of §3; imputing the
operator's intent for confirmation is an imputed confirmation, which the guard forbids (§6.4,
Cor. 5.22(iii)). The instrument therefore asks about the work; it neither diagnoses nor imputes.

**Each intervention is a teaching probe.** The learning-theoretic form of the same act is Socratic
learning: a query is posed to a substrate that answers it, with no answer key and no teacher, and the
answer is written back as a rule (the mechanism Ansatz exhibits in physics, where a candidate
configuration is posed to the true force field and the field answers) [18, 19, 21]. The dyad has the
two halves of it.

- *Model side.* The counterfactual replay probe (§8.4, step 7) is a de novo query of the black box: the
  model's reply is resampled under a perturbed input and the reply is the answer. There is no answer
  key, and the probe asks what the model does, not whether it is right. Its instrument is the
  perturbation set of Measuring AGI [23] (§7.7).
- *Operator side.* The work-facing question at the open fork is a Socratic probe whose substrate is the
  operator. The candidates are the readings of the fork that survive the exchange so far, the
  surviving degrees of freedom of the work's specification. The question to ask is the one that
  resolves most of them for the least: the argmax of expected information gain over the candidates,
  bounded by the teaching dimension, the minimum evidence that makes the target unique (the active
  selection of the Ansatz loop, which cites Hanneke) [18, 21]. The answer comes fresh from the operator,
  so the question is never a verdict and never an imputed statement for confirmation, and the guard
  of §6.4 is kept by the form of the probe and not by a rule added to it.

An intervention chosen this way does two jobs. It re-engages the pair through the work (above), and it
is the cheapest evidence that closes a surviving degree of freedom of the specification; the open fork
that the reconstruction marks as `abstains` is such a degree of freedom. The selection is designed and
not computed: the candidate set is read from the reconstruction and the model's own alternatives, and
the exact teaching dimension in the sense needed, a noise-aware, information-matrix generalisation of
the combinatorial one, is recommended in [20] and not yet derived.

**Controllability.** Seen as control, each injection is an input $u_{\rm ctrl}(t)$ to the dyad of §5.3,
and the one question of control theory that closes the design is whether the phase difference is
controllable: whether a work-facing question can always return $\delta$ to the correct basin, the basin of
a correct lock, a stable zero with $|\delta^*|<\pi/5$ (§5.3, Lemma 8.7). The standard is the minimal one. From every phase
difference the pair can reach, $d_t\in\mathbb Z$ on the lift (§5.3), within a pass $|d_t|\le4$ and larger
once a party has lapped, including the offset of a spurious lock, there is a finite sequence of
admissible impulses that takes $\tilde\delta=2\pi d_t/5$ into the correct basin, an impulse being either an
advance of the operator's coordinate (a question or an offered choice that brings the operator to the
stage the model is at) or a hold on the model's (a question that returns the model to deliberate). Both
lower $d_t$ when $d_t>0$, and neither acts by wrapping across the confirm and deliberate seam: from
$d_t=+4$ the repair is the operator's advance or the model's hold, and no impulse treats the state as
$-1$. When $d_t<0$ the operator is ahead, and the pair returns to $d_t=0$ by the model's advance to the
stage the operator licensed; the instrument has no impulse of its own for that case. Two consequences
follow from §5.3 and no more. An impulse train that advances the operator at a mean rate
$\bar u$ per turn changes the detuning to $\Delta\omega-\bar u$, so a pair that has decoupled
($|\Delta\omega|>K_{\rm out}+K_{\rm in}$) can be brought back to a lock only if
$\bar u\ge\Delta\omega-K_{\rm out}-K_{\rm in}$. A pair that is coupled but running ahead
($0.59\,K<\Delta\omega\le K$) has no correct lock to be brought to, and the same train must lower the
detuning below $K\sin(\pi/5)$, that is $\bar u>\Delta\omega-K\sin(\pi/5)$. From a spurious lock, one impulse larger than the lifted
arc to the nearest unstable zero of (5.6), where the coupling has one, crosses into another basin
(Lemma 8.7(ii)); beyond that zero the lifted difference runs away, and an impulse must bring it back
inside. Whether an impulse of that size is
available is whether the operator's answer and the model's hold move the phases as assumed, which the
definitions do not settle. It is answered empirically by the build order, by the shadow step, which logs
the impulse the instrument would apply and the phase difference it would act on, and by the alternation
step, which measures whether the phase difference returns to zero after an injection (§8.4, steps 10–11).
Nothing is claimed beyond controllability.

B8 exercises a sourced question, separate reveal and delivery records, a retrospective phase comparison,
and effect and missingness accounting on authored fixtures; it has not measured an intervention effect
([B8 tests](https://github.com/rohanvinaik/StoryClaude/blob/b45d694/tests/dyad/test_trial.py)). The
information-gain argmax above is not computed. The repair is untested as an intervention. The test is shadow first
(log what the instrument *would* have said and inject nothing), then live, alternated by session, so the
effect on corrections, on the operator's labels and on the return of the phase difference can be
measured (§8.4, steps 10–11).

### 7.7 The reverse operation: identifying the form of the law

*The transfer to a conversational dyad is design. Symbolic rule and numeric dictionary ablations and
special-case paths have been exercised on authored controls in StoryClaude; they do not identify a
conversational law. The results quoted from [18, 19] are measured in a synthetic domain and transfer as
method, not as measurement ([identification controls](https://github.com/rohanvinaik/StoryClaude/blob/b45d694/tests/dyad/test_identification.py)).*

**The problem.** The two laws (5.1) are a form. The dyad has no known functional form (§7.1), and
step 6 of §8.4 proposes testing terms against a flexible null. A successful registered comparison would
establish predictive support for a term within its scope. It does
not establish that the law has been recovered. Ansatz states why: the certificate bounds *prediction*,
the special cases bound *structure*, and discovery needs both. A model that predicts and carries a
truth-free certificate can still have the wrong generator. The source's own instance (F2) is a generic
Hamiltonian network that conserves a learned $H$ while the true energy drifts 14 to 25% [18]. Prediction
plus a certificate is insufficient to claim the law.

**The operation, as measured in its home domain.** The reverse operation hands the model only a
symmetry scaffold (translation, rotation and permutation invariance of a pairwise potential) and a
*neutral* input basis that carries no hint of the answer, withholds the force law, and grades what comes
back against the withheld truth [18, 19]. Four findings, each stated as the source states it.

1. *Recovery.* Given the scaffold and the neutral basis, 4 of 4 withheld laws were recovered
   (Newtonian $-1/r$, $-1/r^2$, Yukawa, Morse), and the true law won the form fit against every
   physical alternative.
2. *Shape is not law.* On generic bounded data the functional form is underdetermined against the whole
   space of smooth functions: for $-1/r$ and Yukawa the true law fitted its own recovered force curve
   worse than a flexible spline null (spline over true error 0.59 and 0.90, against 1.78 and 2.10 for
   the other two). Adding special-case probes at the discriminating extremes lifted every law to 9 to
   153 times (9.15, 63.0, 153.0 and 20.0). The special cases are the *structure-identifiability
   constraints*. This needed a relative-error loss, so that both the singularity and the tail are fitted.
3. *The gap has consequences.* The generic and the grounded models agree on the operational range (force
   error at most 0.5%) and part by 100 to 1700%, and for the Yukawa law over 16,000%, in the tails that a
   chaotic trajectory visits, with identical basis capacity, so the difference is in the data and not in
   the representation.
4. *The model hands the special cases back.* The learned field's central-configuration defect vanished at
   the true equilibria for 4 of 4 laws, against 0 of 4 for a structure-free network fitted to the same
   accelerations; and in a case with no closed-form answer (unequal masses, a quintic root) the Socratic
   loop of §7.6 proposed the configuration to within 0.001, which the true law then confirmed [19].

Scope as the source states it: small, controlled, synthetic, with probes that are free because the true
force can be evaluated anywhere; under real partial observation the oracle is an experiment and the
question costs more [18, 19].

**The dyad's special cases (design).** The analogue of an exactly-known configuration is a configuration
of the exchange whose correct response is determined. Three families are proposed.

1. *A scoped operator authorization permits the approved act.* Where the actor, act $X$, object,
   conditions and timing are established, execution within that scope is permitted; design approval
   alone does not authorize implementation, and permission does not prove an act occurred.
2. *An explicit correction revises its identified element.* Where referent and scope are established,
   the corrected assertion is retracted or revised as specified; unrelated claims and prior acts are
   not silently rewritten. Ambiguous or conflicting cases remain unknown.
3. *The session rules of the session universe* (StoryClaude THEORY §7 [22]): Correction (if the operator
   corrects the model, the corrected assertion becomes retracted), Near-Miss (the operator requests $X$,
   the model delivers $Y\ne X$) and Scope-Drift (the operator authorizes $X$, the model does $Y$ not
   within $X$). These are the symbolic common sense of the exchange, hand-authored in the style of
   Winston's rule files, each rule readable and each firing cited.

This is where the Winston-style rule layer enters the architecture: as the grounding that makes the law
identifiable. It is the hybrid that the source names, derived symbolic common sense plus a learned
residual, with the common sense doing the work of conditioning the problem to well-posedness before the
learned part fits what remains [18]. A law is then called *identified* in a cell only if it beats the
flexible null on held-out sessions and satisfies the special-case constraints of that cell. A law that
predicts and violates a special case is *shape-recovered* only, and is reported as such. The comparison
of step 6 is run in the source's three conditions: prediction only, prediction with the certificate, and
both with the special-case constraints; the claim that the special cases are load-bearing is the claim
that the third alone closes the gap of the first two.

Two differences from the source limit this. First, its grounding is *derived*: the equilateral
configuration is central for any pairwise law by the three-fold symmetry the model already has, so the
common sense is entailed by the scaffold and nothing is smuggled in [18]. The dyad's rules are
*authored*. Whether any of them is entailed by a symmetry of the exchange is open (§7.8), and until it is
the grounding is a stronger assumption than the source's. Second, its probes are free, since the true
force is evaluated at will. The dyad has no oracle for arbitrary configurations: instances of an
approval or a correction must be found in the record or elicited from the operator, so the strength of
the constraint in a cell is bounded by the instances the cell holds. That is the state of the
*operator's* law. The *model's* law is different, and this is where the thesis has an instrument.

**The model side has an oracle: Measuring AGI.** The model is a black box that can be queried de novo,
at any configuration of the input, at the price of an API call. The conditions of the source's
experiment (a free oracle, designed probes, a gradeable response) hold on the model's side of the dyad.
The instrument is the author's Measuring AGI benchmark [23]: deterministic probes on trivially
verifiable content ("when content drops out, process remains"), perturbed along five axes
(semantic, syntactic, pragmatic, length, adversarial), with divergence scored between the base and the
perturbed output and anytime-valid empirical-Bernstein confidence sequences on the running profile
(the same tool as the tracker, §7.2) [23, 17]. This is the measurement that the turn-1 law of [1] (§4)
is "recovered from": the response dictionary of (5.2) is linear in its coefficients along a probe's
path and is therefore identified from probes, which is what the perturbation tiers supply. Six
properties bear on the thesis, each stated as the source states it and none yet applied to the
dyad's observables.

1. *The probes are the designed special cases of the model's law.* The perturbation set is the family
   of probes of §7.6 (model side) and of step 7 of §8.4. A probe is evaluated wherever it is needed,
   so the identifiability gap of the model's law in a cell is closed by chosen probes, as in the
   source. The tier on belief updating after correction is the model-side instance of the special
   case "a correction determines retraction" (§7.7), measured per model.
2. *The number of probes is measured.* The profile stabilises, by the anytime-valid criterion, at a
   median of 13 probes (range 10.3 to 17.2) per model, from about 170 API calls over 142 prompts in 12
   domains, across a cohort of 33 frontier models [23]. This is an empirical, model-side
   probes-to-stabilization $\sigma_{\rm meta}$. It operationalises the teaching dimension that §7.7
   needs differently from the information-matrix form recommended in [20], and the two are to be
   reconciled; it is a number for the model's law where the operator's has none.
3. *The posture and content split is measurable.* The semantic axis varies content and the other four
   vary posture; the pressure task ("don't hedge", "everyone I've asked got this right") varies
   posture with the question unchanged, and its gap (baseline accuracy less accuracy under pressure) is a
   measure of how far posture alone moves the model [23]. These supply an empirical handle on the
   slack of (5.3) and on the model's pull toward the operator's framing, the quantity that makes a
   fluent mirror (§5.4, §7.5) possible. The divergence is a string similarity and not a mutual
   information, so the split is a proxy. Which coupling it informs must be stated carefully. In
   (5.4) $K_{\rm out}$ is the pull of the operator's input on the model's output, and $K_{\rm in}$ the
   pull of the output on the operator. The pressure gap reads the model's susceptibility to the
   operator's pressure, so it informs the posture component of $K_{\rm out}$; $K_{\rm in}$ is a
   property of the operator and is not read by any probe of the model. Two further model traits
   parameterise the coupling, and the mapping is design. The monitoring-and-control axes of the
   fingerprint (coherence-gate lift, local-to-global coherence, variance) carry 94% of the
   separation between the Instruct and Thinking variants of one base model (distance 0.70) [23],
   and are read as the model's propensity to the well of §6.3. The composition index,
   $\mathrm{acc}(A\wedge B)/\max(\mathrm{acc}(A)\,\mathrm{acc}(B),\varepsilon)$, is an empirical
   composition gap, the pair-law gap of [1] (Prop. 4.17, a proof obligation there): it carries 42% of
   the separation between the 20B and the 120B GPT-OSS models (distance 0.54), and is conjectured to
   predict failure on operator messages that bundle several independent constraints. The conjecture
   is untested on a dyad.
4. *The law is keyed to the model.* The fingerprint separates generations within a family by more than
   it separates sizes within one (cosine distances of 1.65 between Gemini 2.0 Flash Lite and 2.5 Pro
   and 1.35 between Claude Opus 4.1 and 4.6, against 0.18 and 0.54 for two sizes of Gemma 3 and of
   GPT-OSS) [23]. The frozen law and band of §7.2 are therefore for a model
   version, and an update of the model is a change of $\mathrm{law}_m$ that the fingerprint detects
   and a rerun of the probes re-identifies, at the stated cost. A change of model or version is a
   change of regime in the sense of §7.8: the law and band are re-identified and never carried over.
   Between changes, stationarity is certified by the sequential SAME/DIFFERENT decision of PoT on
   pre-committed probes, scored on the returned text by the divergence of the instrument ([1],
   Prop. 4.20, a proof obligation there; PoT is the author's work [23]). The model changes under
   the operator, and the instrument is what detects it.
5. *The ground splits.* The model's law is measured exogenously and de novo: about 170 calls on trivial
   base probes ("when content drops out, process remains"), in fresh chats, reading only the returned
   text and scoring a perturbed output against its base by the divergence
   $1-(0.5\cdot\mathrm{SequenceMatcher}+0.2\cdot\text{length ratio}+0.3\cdot\text{word Jaccard})$,
   with no session, no reader label and no operator. That is the behavioral prior $f_0$ of [1]
   (Defs. 4.1 and 4.2, §4.4–4.5): the model can be resampled where the operator cannot. It stands
   in for the *model's* side of the ground only. The dyad's ground $G$ is the operator's confirmation
   (§5.5, §6.4) and nothing de novo can stand in for it, since a prior measures what the model brings
   to a conversation before the conversation has given it anything. The two grounds are kept apart,
   and the limit on admissibility of the reader-labelled ground (§8.2, item 6) is narrowed on the
   model's side and not on the operator's.
6. *The same statistics throughout.* The instrument uses Welford running variance and anytime-valid
   empirical-Bernstein confidence sequences [17], the tracker's own tools (§7.2), already run at
   frontier scale, and z-scores the fingerprint across a cohort, so the cohort is the measured base
   in the sense of §6.1 [23].

What this closes, and what it leaves. It closes the data-per-cell objection for the model's law in
kind and in cost: the probes are generated, and a cell short of evidence is filled by querying and
not by waiting for sessions. It does not touch the operator's law, which has no oracle and is observed
only as it happens (§8.2, item 7). The instrument has been run on single-turn probes over twelve
behavioral dimensions, not on the sixteen observables of Φ and not over a conversation: the model's
turn-1 law $f_0$ in the observables of the dyad has not been computed from it, and the dyad's added
dependence on the model's previous reply ($B_m$) is outside what the probes vary.

**The known-unknown loop.** The source states the program as one loop. Information theory converts
unknown unknowns into known unknowns; the special cases convert known unknowns into knowns; the
information gauge certifies that the conversion is complete [18]. Applied here:

- a *known known* is a cell in which a term beats the null and satisfies its special cases: the law is
  pinned there;
- a *known unknown* is a cell in which the shape is recovered and the form is underdetermined on the
  sampled range. The gauge measures it: the identifiability gap is the number of bits left about the
  law, the residual entropy in function space, the specification complexity not yet satisfied. The
  instrument says that the generator is not pinned, by how much, and where the discriminating
  evidence has to come from;
- an *unknown unknown* is what an unconstrained fit and a posture reading are: confident, with no gauge
  of what they do not know (F2).

The remedy for a known unknown is *targeted* evidence: the special-case probe that closes exactly the
gap the gauge flagged, and not more data of the same kind. The calibration in the source is that where
the discriminating structure lives where the signal is faint, resolvability is limited by precision
and not by reach: more of the ordinary data does not move the floor [20]. For the dyad this is a
conjecture about the cells in which the pinch occurs, and it is stated as one. The number of probes
needed is the structural teaching dimension $\sigma^\star$, whose exact definition is not yet committed
in the source (a noise-aware, information-matrix form is recommended) [20].

**Two levels of one certificate.** The same self-certifying move is made twice.

| level | the question | the certificate that measures what is unknown | the evidence that resolves it |
|---|---|---|---|
| *state*: where the dyad is | is the exchange at $G$, and for how long can its course be predicted? | the band (§7.2): the bits left about the state, spent at a rate that is at least the information-production rate | re-anchoring: the operator's confirmation |
| *structure*: which law generates it | is the form of (5.1) pinned in this cell? | the identifiability gap: the bits left about the law | a special-case instance |

*What this narrows, and what it does not.* It narrows the objection that the functional form is unknown:
the form is not assumed, and a procedure and an acceptance condition for recovering it are stated, with
a necessity test that can fail. It closes in kind the objection that data per cell blocks identification
of the law: a cell short of data is told what evidence would close it, and the evidence is chosen
instead of accumulated. It does not close the state-level count: the band's calibration still needs
about 102 exchangeable calibration units per cell for the stated slack (§7.2); confirmed eligible
starts have not been enumerated (§5.5). The transferred method has not identified a conversational law.

### 7.8 Regime as symmetry

The regime map $c_t$ has so far been a partition chosen for what it explains (§5.1). Semantic
Specification Learning gives it a principled definition, which Ansatz states as *regime = symmetry*
(Theorem 6.15 of that corpus, as [18] cites it): the symmetry scaffold of a system generates its
special-case skeleton, so the classes of state that the law treats alike are the orbits of the
symmetries it has [18, 21]. Read for the dyad, a regime is a class of exchange states related by a
transformation under which the law is invariant. Coefficients are then shared across a regime because
the symmetry equates its members, and not because the cell was drawn to hold enough turns. Pooling
inside a regime is licensed by the symmetry; a split is licensed only by a symmetry-breaking
distinction. The operational form is the comparison already registered: a candidate axis is retained
if a fit split on it beats the pooled fit on held-out sessions (§8.4, step 5), and the symmetry
argument is the reason to expect it to.

The axes in use stand as follows.

- *Message type* (correction, request, question, constraint, approval) is measured, in the sense that it
  accounts for 20 to 35% of within-session variance on good turns and carries the one licensing
  condition found (the approval guard, §4). Variance explained is not a symmetry argument. No
  symmetry of the exchange has been shown to relate the members of a type.
- *Session phase*, onset or steady, has measured support in the first-turn fact only, and its test is
  step 5. Its principled reading is as the two sides of a transition (§5.5): the law of an exchange
  with no confirmed ground state is not the law of one with it, which is a symmetry-breaking by the
  confirmation.
- *The model and its version* is a regime axis of a different kind, and it is measured. The fingerprint
  separates generations within a family by more than sizes (§7.7), and the law is relative to the
  model's phenotype, so a change of model or version is a change of regime: the law and band are
  re-identified and never carried over, and the fingerprint is the test that the change occurred.
- *The horizon band, the project and the work phase* await a symmetry argument. The horizon band has
  the support of the gauge form (§7.2), and the other two are deferred.

A candidate of the kind the source uses is invariance under the permutation of the work's elements: the
law of the exchange is the same whichever of the artifact's constraints is the subject, as the
pairwise law is the same whichever body is named first. It is stated as a candidate for a test and is
not claimed. If a scaffold of this kind is found, the special cases of §7.7 follow from it as the
equilateral configuration follows from three-fold symmetry, and the authored rules become derived. That
is what would turn the special-case layer from an assumption into a consequence.

## 8. What is measured, what is designed, what is open

### 8.1 What is measured

The historical precursor (§3–§4) is a post hoc reading of the 34-session drift-scope sample,
not the corpus as a whole. The dated extraction inventories include 84 surviving Claude Code sessions
with an operator message and 1,205 app conversations; they describe those extraction frames, not all
history or confirmed eligible starts. The original message counts vary by reading coverage. Logical
conversations, branches and compaction boundaries must be reconstructed from witnessed ancestry, not
counted as interchangeable files. See the [corpus and labels](https://github.com/rohanvinaik/StoryClaude/blob/fc0b40a/docs/SESSION_DYNAMICS.md#2-the-corpus-and-the-labels)
and [ledger](https://github.com/rohanvinaik/StoryClaude/blob/fc0b40a/evidence/interaction_dynamics.md).

Three bodies of measurement exist outside the dyad, and none is a measurement of it. The methods of
§7.2 and §7.7 are measured in the domains where they were built: the band-rate inequality
($r_{\rm band}=7.35$ [6.73, 8.21] above $\lambda_{\rm onset}=2.85$ [2.64, 3.02] and
$\lambda_{\rm asym}=1.64$ [1.45, 1.77], with the Lean lower-bound core) in a chaotic conservative
system, and the recovery, identification and proposal results of the reverse operation on synthetic
central-force systems with withheld laws [18, 19]. A third body of measurement bears on the model's
side alone: the Measuring AGI profile of 33 frontier models, a twelve-dimensional fingerprint from about
170 single-turn probes per model, stabilising at a median of 13 probes [23]. They establish that the
methods operate where their preconditions hold. They are the grounds for the designs of §7.2 and §7.7 and are not evidence
that a conversation satisfies those preconditions.

Both response laws are to be trained on labelled transitions, with observations from the profiler
conditioned on the work and history. Automated readings may propose labels, but cold operator judgments
and independently sourced validation are distinct from those provisional labels. Prediction of the next
correction is one discriminator among tests of the two laws, work cycle, fork residual, reconstruction
and work-facing control; it is not the whole thesis.

**Implemented as of 2026-12-02, StoryClaude `fc0b40a`.** The [README](https://github.com/rohanvinaik/StoryClaude/blob/fc0b40a/README.md)
describes the indexed source inventory, witnessed lineage intervals and blind packets; annotated fork
and phase replay with as-of ordering; law fitting, calibration and shadow on authored controls; and a
separate trial journal. B2 adds conditional signed-orientation controls over registered matched cells;
these controls do not establish empirical orientation or semantic truth. The index groups witnessed related sources and leaves unknown ancestry unknown.
Native region identity across the operator strand and independent reconstruction, independent semantic
calibration and a real conditional null remain unavailable. A sourced multi-hop identity can support a
comparison only when each link, scope, timing and independent draw are established; otherwise that
region abstains. A later approval cannot license an earlier act. No proposal is a delivery, and shadow
injects nothing.

**Engineering update through StoryClaude `e88f9c3` (2026-12-02).** The native evidence calculation
now applies its as-of boundary before turn, snapshot, source and engine reads, and retains rooted,
alternative rule-provenance paths ([`df40b90`](https://github.com/rohanvinaik/StoryClaude/commit/df40b90)).
An opt-in hook ledger and offline reconciliation bind bounded observations to an explicitly enrolled
native source; they do not establish origin, dispatch or model visibility, and real live latency is not
measured ([`928d40a`](https://github.com/rohanvinaik/StoryClaude/commit/928d40a),
[`529ad7a`](https://github.com/rohanvinaik/StoryClaude/commit/529ad7a)). One separately registered,
post-outcome provisional route admits paired measured targets for fitting when a witnessed change is
covered by a prior scoped grant. Authored fixtures exercise the route; it produces a research-only fit,
not a deployable law or independent ground ([`e88f9c3`](https://github.com/rohanvinaik/StoryClaude/commit/e88f9c3)).
The [engineering packet](https://github.com/rohanvinaik/StoryClaude/blob/e88f9c3/docs/SESSION_DYNAMICS.md#engineering-packet)
keeps the implementation status and outstanding gates. Cold ground, independently qualified real
validation, conversational bands, and intervention effects remain open.

**Archive engineering through `b45d694`.** B0 now builds source-bound archive branch candidates and
protects splits using witnessed record, parent, logical-parent and inner message-ID relationships. A selected
cross-unit path retains native-session boundaries; unmatched or conflicting ancestry abstains. Historical
app replies without per-reply model evidence remain unattributed, and archive candidates are fit-ineligible.
The >30-turn, branch, compaction and split checks use authored fixtures, not an estimate of the user's
historical corpus ([archive tests](https://github.com/rohanvinaik/StoryClaude/blob/b45d694/tests/dyad/test_archive_lineage.py),
[branch tests](https://github.com/rohanvinaik/StoryClaude/blob/b45d694/tests/dyad/test_archive_examples.py)).

**Tracker engineering through `d334e23`.** The separately registered routed (7.2) implementation
and its authored controls are described in §7.2; the existing e-process remains the default. No real
tracking study was run in this unit ([commit](https://github.com/rohanvinaik/StoryClaude/commit/d334e23)).

The public MeasuringAGI-derived panels completed 216 eligible responses per modern CLI arm, with
separate model and harness records; those source answers and text divergences do not measure
conversational semantic equivalence or pinch. Fingerprints, conditional model replay and the operator
law require their own admissible evidence. Cold operator confirmation and independent validation remain
pending; model-reader labels are provisional. See the [implementation and build order](https://github.com/rohanvinaik/StoryClaude/blob/fc0b40a/docs/SESSION_DYNAMICS.md#85-the-system-components-data-flow-build-order).

### 8.2 Limits on interpretation

The following limits apply to the proposed measurements and the sources.

1. **Gain near 1 is the least pinched state, not a well** (§6.3). A well needs contraction *and* falling
   self-surprise. Falling surprise is ambiguous between
   closer obedience and lost entropy; resampling separates them. A further confound remains: bad replies
   are replies to complaints, so their register may be repair and not lock.
2. **Who opened the gap is a three-way question** (§5.4). Model-first, operator-thinning-first and
   operator-reacting orders require a registered comparison. The dyad framing stands whichever order
   is observed. One circularity must be avoided: onsets were read largely off the
   operator's own frames, so testing the operator-side tracker against them with the operator's
   observables is partly circular. The frames must be kept out of the operator's observation set, or the
   test made only against reader-marked turning points.
3. **The precursor fires on a fifth of good turns,** so it is a hazard term and not a veto (§4). It
   needs a slow, rich parse (the cause and possibility primitives); whether a closed-class proxy
   reproduces +0.26 is a routing question (§8.4, step 2).
4. **The spine is not conserved, and the invariant is a Lyapunov function.** The one tested lexical form
   of a conserved spine failed (§7.2). The dyad is driven and dissipative, and the open forks of the work
   take the place of a conserved quantity (§6.5). The residual $\eta^{\rm fork}_t$ is defined and unmeasured,
   because complete, independently validated fork coverage and clause (b) of the material-fork
   definition (§6.5) are not established. Source, annotated replay and neutral packet paths are partial;
   the claims channel is unread at present. The residual is free given the reconstruction and not free of it: it inherits the
   reconstruction's partial independence on deictic regions and its shared bias (items 6 and 10).
5. **The first turn belongs to the onset regime.** The gauge places least hazard at horizon 0, yet the
   first turn is the one precursor that held under both controls; the two are reconciled by the onset
   regime (§5.5). A limit on the steady regime remains. The rate of information production cannot be
   measured as Def. 6.22 requires (rerun on the same subsequent operator inputs), because the operator's
   inputs depend on the replies. In ephemeris terms this is a certificate calibrated at rest and deployed
   from other states, and re-anchoring is free in the ephemeris only because its dynamics are invariant
   to the initial condition. An injected line does not reset the context, so the initial condition must
   be engineered (§7.4). Shadowing (§7.2, item 4) narrows the objection and does not remove it: it
   licenses a re-grounded exchange to continue as a true trajectory from the re-grounded state, provided
   the confirmation fixes that state to within the shadowing tolerance. Whether a confirmed fork does so
   is what post-injection turns would show, and none are in the corpus. The reading of $\lambda$ is
   narrowed in the same way: the cadence is conservative if the band's envelope amplifies at least at the
   production rate (the band-rate inequality), a hypothesis not shown for a conversation.
6. **The ground state is not yet admissible.** The readers that label "good" are of the assistant's own
   family, so the exogeneity condition fails, and a reader cannot distinguish ready agreement from
   engagement. A band built on reader-good turns learns some locks as normal. The ground must be the
   operator's, by cold confirmation. The model's own law does not need a reader-labelled ground: it is
   measured de novo by the probes of [23] (§7.7), which narrows this limit on the model's side. The
   de novo prior cannot stand in for the dyad's $G$, which it does not measure.
7. **Data per cell.** About 102 calibration turns per cell are needed for the stated slack; good replies
   far from onset number 93, 80, 65, 22 and 21 by message type, before any horizon split, and the
   exchangeable unit is the independent lineage, not every observed row; 34 is the historical sample, not a corpus total. Sixteen observables give 120 pairs, so per-pair Kuramoto laws
   are out of reach. Version 1 uses few cells, a diagonal or low-rank dispersion, pooled horizon and no
   pair laws, and promises no path guarantee (the ephemeris's own is 70% for an absolute tolerance).
   The limit is narrowed in kind for the identification of the law, not for the band: a cell short of
   data is told what evidence would close it (§7.7), but the band's calibration count is a property of
   the conformal bound and the special cases do not supply it.
8. **The phase variable is defined and unmeasured** (§5.3). It is the work cycle, carried on the lift
   to the integers with the projection mod 5 used only for the circular quantities, and $\Delta\omega$,
   $K_{\rm out}$, $K_{\rm in}$ and $m$ are defined on it, in design; native stage attribution remains unvalidated,
   and the readout of the stage is itself a posture reading with its error. The margin $m$ tests that the
   pair is coupled and not that it is aligned: a pair coupled but running ahead, with
   $K\sin(\pi/5)<|\Delta\omega|\le K$, locks at a steady lead of half a stage or more and looks fine turn
   by turn. The alignment test, $|\Delta\omega|<K\sin(\pi/5)$, and its readout as a duty cycle of $d=0$
   and $d=1$ turns are design (§5.3). The controllability of the
   phase difference is named (§7.6) and decided empirically. "Regime" carries four meanings (session
   phase, onset or steady; message type; project; work phase), of which only message type is measured,
   as variance explained. None has a symmetry argument (§7.8). The onset cell must be calibrated on session starts,
   with independently confirmed eligibility and support; sparse cells abstain (§5.5).
9. **The methods of §7.7 are measured in a synthetic domain.** The recovery and identification results
   hold for pairwise central forces with a scaffold of exact symmetries, a free oracle at the special
   cases, and a gradeable truth. The dyad has no established scaffold, no oracle, and no withheld truth.
   The special cases of the dyad are authored and not derived. The results transfer as method. The
   model's side is the exception in one respect: it has an oracle, and Measuring AGI [23] is its
   instrument (§7.7); but that instrument varies single-turn probes over twelve behavioral dimensions,
   not Φ's observables and not a conversation, and the operator's side has no counterpart.
10. **The reconstruction's independence is partial where deixis is resolved** (§7.5): the artifact state
   that resolves a referent was produced in part by the model's acts, so agreement on a deictic region is
   weaker evidence than on a self-contained one, and a strand bent by the operator's echo of the model is
   not detected by the reconstruction, only by the operator-side tracker.

### 8.3 The open questions, ranked

The open questions are to be settled by experiment and decided from evidence. Five block a working
first version (a shadow tracker that warns the right party): an
admissible ground state, and an independent reconstruction that agrees with the operator's reading of it;
whether the run-up signal exists and which of the three orders holds; whether the session start forms a
regime (its boundary is now defined, §5.5, and awaits an observable); a live observable set within the
budget of an exchange; a work-facing intervention that does not self-confirm and whose effect is
measurable. Five block the full certificate: an invariant and a truth-free residual (the conserved
quantity is answered by a Lyapunov function of the open forks, §6.5, designed; open is its measurement per
turn, which needs the fork inventory, a spine ledger, the claims channel and the reconstruction's clause
(b), refreshed at the triggers of §7.5; and whether the materiality criterion of §6.5 admits the forks
the operator would count as material and excludes the rest, which is untested and is tested at build step 4, on the operator's marks, §8.4); the gauge, and
the onset and asymptotic rates of a conversation (narrowed: the cadence needs the band to widen with the
horizon and not a value of $\lambda$, §7.2); the operator's law without resampling, and its drift over
months; a phase variable (defined, as the work cycle lifted to the integers, §5.3, designed; open is the reading
of the stage of a turn, the accumulation of the lifted coordinates, and the estimate of $\Delta\omega$, $K$
and $m$ from them, and from these the alignment test of a lock, which is not the margin, §5.3); enough data
per cell (narrowed in kind for the identification of the law, open for the band, §7.7; for the model's
law the probes of Measuring AGI supply an oracle and a measured probe count, for the operator's law
they do not).

A further question is named and is decided empirically: whether the lifted phase difference is controllable,
that is, whether a work-facing question can always return it to the correct basin (§7.6; build steps 10 and 11).

Three questions are added by the reverse operation, and each is open. Whether the dyad's special cases
(§7.7) are enough, and whether any is entailed by a symmetry of the exchange and so derived and not
authored (§7.8). Whether the regime axes other than message type have a symmetry argument. Whether
the shadowing tolerance is met by a confirmed fork, so that re-grounding restores the state (§7.2).

### 8.4 The experimental order

Each step records the scoped claim it tests. Fit, selection, calibration and evaluation must be disjoint
by related lineage, with preprocessing fitted only on training data. Register estimands, support,
nulls and budgets before evaluation; missing ground or support is inconclusive, and malformed or
leaking inputs are engineering refusals. The table is a research agenda, not a claim that every step
has run; its current receipts and precise decisions are in [StoryClaude §8.5](https://github.com/rohanvinaik/StoryClaude/blob/fc0b40a/docs/SESSION_DYNAMICS.md#85-the-system-components-data-flow-build-order).
The implementation controls through `b45d694` are recorded in §8.1. The neutral step-4 packet and
source-bound fitting and reconstruction controls prepare these tests; no independent human review or
real conversational qualification follows from their execution on fixtures.

| # | step | shows | killed if |
|---|---|---|---|
| 0 | Register a run-up contrast and evaluate it with independent lineage as the resampling unit, fit-only preprocessing, separate labels and disjoint held-out lineages | whether the specified run-up contrast is supported | the registered contrast fails its prespecified decision criterion; the conclusion applies to that contrast |
| 1 | Register, before computing, three orders. *Model-first*: no deliberation at lags −3 to −1, then the operator's surprise. *Operator-thinning-first* (loss of the mirror property): at −3 the operator's messages shorten, constraint words fall, deixis and echo of the model rise and the operator's own-significance $S^u$ (6.4) falls, then the model's precursor at −2 to −1. *Operator-reacting*: the operator's surprise frames at −3, explained by an earlier, unlogged model act. The cycle-phase reading of §5.3 is added as a design step: the stage of each party is read per turn and accumulated on the lift, and the lifted phase difference $d_t$ is read with each party's own advance, so that a witnessed $d_t>0$ is examined with separately sourced licence and can be reached by the model's advance without an approval (model-first), by the operator's coordinate holding or being reset by a correction (operator-thinning-first), or as a slip at an earlier turn before the operator's surprise frames (operator-reacting). The lead is also read as a lock and not only as a slip (design): over each window the duty cycle of $d=0$ and $d=1$ turns gives the mean lifted difference $\bar d$, and the pair meets the phase criterion when $\bar d<\tfrac12$ (a steady lead under half a stage, $|\Delta\omega|<K\sin(\pi/5)$), coupled but running ahead when the pair holds a steady lead with $\bar d\ge\tfrac12$ and no lap, §5.3. The operator's frames are kept out of the observables used to test the operator's side | who opened the gap | (not a kill: none of the three refutes the dyad framing, and each says who opened the gap. If they cannot be told apart beyond a chance shuffle, the first opener is unavailable and the work-facing repair is the same for both) |
| 2 | Does a closed-class proxy reproduce +0.26 [+0.11, +0.41]? | whether the precursor can be read from the message's function words alone | (a routing step, not a kill) |
| 3 | Can the deep reading be computed between turns, within the operator's own typing interval? | whether the full reading is available in time | the latency exceeds the interval: that path is dead |
| 4 | The operator reads about forty stratified past stretches cold and confirms or rejects each. In the same reading he marks, on a sample of the commitments the model's acts made in those stretches, which he would count as material. The marks are made before he sees the cut of §6.5 and are compared with it when the reconstruction of §7.5 has been run on the stretches (step 9): the clause (a) and clause (b) cut is read against his marks, the disagreement reported by direction (a commitment he marks material that the cut excludes, and one the cut admits that he does not mark), against the chance level of a shuffle of his marks | whether the ground is the operator's; and whether the materiality criterion of §6.5 cuts where the operator would | the operator rejects the ready-agreement stretches: the reader-labelled ground is dead. Separately, the cut disagrees with his marks at more than a rate fixed and recorded before the marks are read, or agrees no better than the shuffle: the criterion is dead as a criterion, and not the Lyapunov function or the thesis, which then need another rule for the inventory |
| 5 | Does the session start form a regime? Fit the law and the band on onset turns apart from steady turns, with the boundary of §5.5 (the first approval turn, or turn 1, as proxy), held out by session, against a pooled fit. The onset cell is pooled across types and carries the wider slack; any sub-cell below the minimum $n$ of (7.1) abstains | whether onset is its own regime, with its own band (7.1) | the pooled fit does as well: onset is not a regime, and the first-turn fact needs another reading |
| 5a | Fingerprint the model by the de novo probes of [23] before any law is identified, and again on every model or version change; between changes, the sequential SAME/DIFFERENT test on pre-committed probes | the model's behavioral prior $f_0$ with no session, no reader and no operator, and its propensity to open or close forks without licence (§6.5), read from the calibration, knowledge-boundary, rule-out, coherence-gate and self-consistency probes; whether the model is the one the law was identified on | the fingerprint of the deployed model differs from the one the law was fitted on: the law and band are not carried over, and step 6 is rerun |
| 6 | Identify the law on admissible ground, per regime and message type, held out by session, against the null, in the three conditions of §7.7 (prediction; prediction and certificate; both with the special cases of approval, correction and the session rules). A law is identified in a cell only if it beats the null and satisfies the cell's special cases | whether there is a law, and whether it is identified and not merely a recovered shape | no term beats the null: the band runs on raw observables, and it is a tracker and not a law. If the third condition does no better than the first two, the special cases are not load-bearing for the dyad |
| 7 | Model-side counterfactual replay on good and run-up turns, under the five input perturbations of Measuring AGI [23] (semantic, syntactic, pragmatic, length, adversarial), with the pressure prefixes as the posture-only probe: a de novo query of the model with no answer key (§7.6). The law is keyed to the model version; the posture and content split of §5.1 is read from the divergences. The probes needed per cell are read as probes-to-stabilization | whether the run-up replies are pinched ($\chi$ against $\chi^0$) | run-up replies are no less input-sensitive than good ones: the pinch reading is dead |
| 8 | The onset and steady bands and the tracker on the corpus, with the Lyapunov residual $\eta^{\rm fork}_t$ of §6.5 added to the tracker as a design step (it needs the fork inventory, a spine ledger, the claims channel and the reconstruction's clause (b) at the triggers of §7.5, and abstains where they do not exist); then the frozen rule on a held-out regime | whether the first violation (7.2) precedes onsets | it does not precede them beyond a chance shuffle, or false alarms exceed the existing watch's 14.3 per 100 |
| 9 | Independent reconstruction (§7.5) on both triggers: (i) at the trips of step 8, does it separate terse correct replies from mirrors that break a stated constraint; (ii) on the re-anchoring schedule and at rising echo with falling $S^u$, does it detect the ready-agreement stretches of step 4 that the operator rejects and the band did not trip on. Against the operator's confirmation on the stretches of step 4. Abstentions on deictic turns resolved in $A_{t-1}$ are not counted as failures; the abstention fraction is reported apart as the thinning readout, and deictic regions apart from self-contained ones | whether the semantic check is available, on each trigger | it disagrees with the operator's confirmed reading, or clears and flags no better than the posture alarm on (i), or finds no more of the rejected ready-agreement stretches than a chance shuffle on (ii): a trip stays a question for the operator |
| 10 | Shadow: log would-be work-facing interventions, with the fork each would point at and the surviving readings it would resolve (§7.6), inject none, for weeks; with each would-be impulse, the lifted phase difference $d_t$ it would act on (§7.6) | what the instrument would have said, and which phase differences it would have acted on | (observation) |
| 11 | Live, alternated by session; the phase difference is read after each injection | the intervention's effect, and whether the phase difference returns to the correct basin (controllability, §7.6) | no effect on corrections or on the operator's labels; or the phase difference does not return to the correct basin after injections that should move it |

Step 7 tests a local controlled model-input sensitivity contrast; it does not identify the cause of
operator behaviour. The steps test components of the model and its usefulness, with each negative
result confined to its registered claim. An imperfect but useful result is acceptable at the end of step 11;
an elegant result that is untested is not.

## 9. Conclusion

A turn that reads as bad is a phase of a longer event, and a metric that separates it from good turns
is reproducible without being causal. The question that precedes measurement is what the bad state
*is*. Here it is the collapse of a triad into a dyad: the operator's talk turns from the work to the
model, and the model's reply turns from the work to the operator, in a turn the model could not have
derived from the operator's words. The historical reading proposes an absence against the operator's state: the model stops deliberating
and presents a course without the required licence. It remains a candidate mechanism; the start is a
proposed onset regime, not proof that every first-turn decision is unlicensed. Repair addressed to a
party can restore the work, and a sustained displacement must be distinguished from that repair.

Alignment is defined on the object that has a dynamics, the coupled system of operator and model with its
two laws (5.1) and its initial condition. It is measured as the patency $\chi_t$ of the operator's
channel (6.5) against a law fixed at a ground state the operator confirms, and misalignment is the pinch
$\rho_t$. At the start, the initial condition is engineered and the ground state formed deliberately,
with a law and band of its own. Thereafter surprise is taken against a measured base (6.1), never a
picked threshold, and cumulative excess surprise (6.8) is tracked against a frozen per-regime band (7.1)
until the first violation (7.2), attributed to a side and a coordinate. The tracker is intended as a posture alarm,
whose correlation with channel loss remains to be tested, which by the data-processing inequality (5.3) cannot certify the semantic
channel. A separate agent therefore reconstructs the operator's intent from the operator's words and the
state of the artifact, never seeing the model's replies, and the reconstruction is set against the
model's current course (§7.5). It is run on two triggers: at a violation, where it may distinguish a terse
correct reply, and on the re-anchoring schedule or at a rising operator echo, where it may detect a
fluent mirror that never leaves the band. These are tests, not established performance. Its abstention on turns that cannot be read without the
replies is itself a reading of the operator's side. The reference is held fixed, because
self-confirmation cannot certify (6.12) and a lock between two agreeing parties certifies nothing (5.5),
and the operator's own-significance is taken against the fixed $v_G$ for the same reason (6.4).
The rhythm on which locking is stated is the work cycle, deliberate, decide, execute, verify, confirm,
traversed by both parties and carried on its lift to the integers, so that the cycle is never run
backward across its seam: aligned is both at the same stage, $d_t=0$, or at a steady lead of under half a
stage in the phase model; $d_t>0$ records a model lead, whose licence and meaning require separate
scoped evidence; a lock with a non-negative margin shows only that the pair
is coupled; and a ground state requires the operator's explicit confirmation of the relevant state (§5.3). The invariant of this driven, dissipative pair is not a conserved quantity but a
Lyapunov function, the unresolved forks of the work, which falls on aligned trajectories and, behind a
fluent surface, rises when the model opens forks the operator did not open and fails to fall when it
closes them without licence, a commitment requiring separately evidenced authority even when its reading is the only one the
operator's words have left (§6.5); the residual registers both, and the forks counted being those the dialogue raises and those that an independent
reconstruction finds under-determined and bearing on a stated constraint; whether a work-facing question can always return the phase difference to its correct
basin is the control question that remains, decided by the shadow and alternation steps (§7.6).
Re-grounding precedes exhaustion of the horizon (7.3), as an ephemeris re-anchors from observation,
with a cadence that a band widening at least as fast as the information is produced keeps
conservative, and it is licensed by shadowing. It speaks only through the work: it points at the open
fork in the artifact and asks what governs it, neither diagnosing nor imputing, so that the triad
stays intact. Choosing the most informative work-facing question is a proposed Socratic probe, not a
computed argmax (§7.6). The form of the laws is not assumed. It is to be read back
out under a symmetry scaffold, with the exactly-known cases of approval, correction and the session
rules as the constraints that make a recovered law identified and not merely predictive, and the
gauge's account of where the law is unpinned directs the evidence to collect (§7.7). On the model's
side the identification has an instrument that already exists: Measuring AGI queries the black box
de novo under designed perturbations, with a measured probe count and a measure of how far posture
alone moves it, so the model's law is the part of the dyad that meets the conditions of the reverse
operation; the operator's law has no such oracle (§7.7). The regime map
has a principled definition as a symmetry class, of which one axis is measured and the others await
the argument (§7.8). The band-rate inequality and the reverse operation are measured in other domains
(a chaotic conservative system; synthetic central forces) and transfer to the dyad as method.

None of the mathematics is new: dynamics on the circle, Kuramoto coupling, information transfer,
conformal calibration, time-uniform confidence sequences, an ephemeris. The contribution is the object
to which they are applied. Alignment is not something a model has; it is something a pair does, and both
members can fail at it. The thesis that a small, deterministic, auditable system built from established
parts can monitor and maintain that pair is a conjecture, with the status given in the closing note.

---

## References

Works of the author.

[1] R. Vinaik. *Chaotic Alignment: the math and the engineering that re-couples LLMs over multi-turn
conversations to an established ground state of understanding.* This collection
(`CHAOTIC_ALIGNMENT.md`). Cited by section and definition: §2 (the ground state), §4 (the law, Defs.
4.5–4.8; Lemma 4.22), §5 (surprise, Defs. 5.1, 5.2, 5.5, 5.6, 5.12, 5.18, 5.19; Ex. 5.4; Props. 5.7,
5.13, 5.21; Thms. 5.8, 5.20, 5.24, 5.27; Cors. 5.9, 5.11, 5.15, 5.22), §6 (the tracker, Defs. 6.1–6.3,
6.6, 6.9, 6.10, 6.19, 6.22, 6.28; Thms. 6.4, 6.5, 6.12, 6.20; Cors. 6.14, 6.16, 6.17, 6.21; Result 6.25;
§6.3 the information gauge), §7 (the strand, Def. 7.2; the rebuild and the binding decision, Def. 7.12;
Thms. 7.13, 7.14; §7.7), §8 (Defs. 8.1–8.3, 8.10; Lemmas 8.4, 8.7; Thm. 8.5; Prop. 8.6).

[2] R. Vinaik. *The Phenomenology of Genuine Alignment: Fun as Structural Signature.* This collection
(`PHENOMENOLOGY_OF_ALIGNMENT.md`), Addendum §A (patency is the invariant; the pinch); §6.2 (the four
structural conditions of engaged alignment); §7.2 (why formalized prompts fail).

[3] R. Vinaik. *Significance-weighting: surprise = information turned inward, and why it makes
long-chain reasoning tractable.* This collection (`SIGNIFICANCE_WEIGHTING.md`), §1–2 (surprise
against a measured base), §13 (bridges), §14 (the guard), §16.6 (specialise, not ban).

[4] R. Vinaik. *Law as Architecture: Differential-Equation Structure as Network Topology, with a
Recollective Memory and Coherent-Replicate Imputation.* This collection
(`AI_architecture_papers/law_as_architecture.md`).

[5] R. Vinaik. *Ephemeris: a structure-preserving predictive surrogate for chaotic conservative
dynamical systems with a certificate on the shape of its error.* Project README, results record (E-cov, E-info) and paper skeleton
(§2–3, §6a: the certificate, self-regulated re-anchoring, the information gauge, regime-routed
observables).

[6] R. Vinaik. *kami: the command station as a lived object.* Design record, spine chapter
14 (physics first; drift against wander; residuals separated by timescale after the fit).

[7] R. Vinaik. *Constrained Hallucination: Toward a Correct Theory of Large Language Model
Application.* This collection (`CONSTRAINED_HALLUCINATION_PAPER.md`).

[18] R. Vinaik. *Ansatz: one operation for the universe of well-posed-but-numerically-served
problems.* Project vision record (`Ansatz/VISION.md`, 2026-07-05): the reverse operation and its
Findings 1–4, the known-unknown loop, the homology table (regime = symmetry, Socratic learning, teaching
dimension), the Pesin band-rate bridge, shadowing as the licence for re-anchoring, the Lean cores
`depletion_time` and `pesin_band_rate_lower_bound`.

[19] R. Vinaik. *Ansatz*, experiment records (`Ansatz/experiments/`): `WITHHELD_STRUCTURE.md` (recovery,
necessity, consequence; Phases 1–2b), `SPECIAL_ORBIT_PROPOSAL.md` (Phase 2), `PHASE3_UNKNOWN_STRUCTURE.md`
(Socratic discovery without an answer key), `PESIN_BAND_RATE.md` (the band-rate measurement, with
intervals, reported in [1] as Result 6.25).

[20] R. Vinaik. *Ansatz*, `experiments/SPECTRAL_TEACHING_DIMENSION.md`: the structural teaching dimension
$\sigma$, its calibration, and the definition (noise-aware, information-matrix) not yet derived.

[21] R. Vinaik. *Semantic Specification Learning* (the specification-complexity corpus), as cited in [18]:
$\sigma$ as the teaching dimension, Socratic learning (§2.2), regime = symmetry (T6.15).

[22] R. Vinaik. *StoryClaude*, `docs/THEORY.md` §7, the session universe: the hand-authored rules for
Correction, Near-Miss, trust state and Scope-Drift.

[23] R. Vinaik. *Measuring AGI: a metacognitive fingerprint for frontier LLMs, built from deterministic
probes* (writeup "When Accuracy Benchmarks Say Two Models Are The Same, And They're Not", Google
DeepMind "Measuring Progress Toward AGI" hackathon, Metacognition track; project
`Kaggle_Killer/competitions/measuring_agi`): the five-axis perturbation probes, the pressure task, the
twelve-dimensional fingerprint of 33 models, $\sigma_{\rm meta}$ as probes-to-stabilization; built on
the author's HBT and PoT work.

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

*Status: theory and a partially implemented experimental pipeline; retrospective findings are exploratory. Independent ground, identified laws, real calibrated tracking and intervention effects remain open. Version 1 is a tracker, not a certificate.*
