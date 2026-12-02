---
tags: [paper, classical-ai, alignment, dynamics, kuramoto, information-theory, transfer-entropy, patency, conformal, anytime-valid, ephemeris, significance-weighting, dyad]
type: paper
stream: classical-ai
concepts: [alignment as dynamics, coupled operator-model system, channel patency, the pinch, surprise against a fixed reference, drift against wander, mutual locking, the guard, self-confirmation cannot certify, anytime-valid tracker, onset regime, initial condition, posture alarm, independent reconstruction, work-facing intervention, re-grounding before the predictability horizon, funhouse mirror]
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
the model assumes and decides; the model is, in the author's phrase, a funhouse mirror of its user.
So the instrument is not a control on the model but a monitor on the dyad, built to predict and
*prevent*, and it treats a session as a dynamical system whose *initial condition* is the game. The
start is an **onset regime** with its own law and band, in which the ground state forms as the exchange
locks onto the work; prevention there is engineering the initial condition and forming the ground
state deliberately, before any drift from it is tracked. In the **steady regime**, where the pinch
lives, the instrument tracks surprise against a frozen reference until the first violation, attributes
the violation to a side and a coordinate, and re-grounds before the predictability horizon is spent, as
an ephemeris does for a system that cannot be solved in closed form. What it reads is conversational
*posture*: its observable Φ is a smoke alarm correlated with channel loss, and by the data-processing
inequality it cannot certify semantic patency. So a trip is a question, not a verdict. At a trip a
separate agent rebuilds the operator's intent from the operator's words alone, never seeing the model's
replies, and that reconstruction is compared with what the model is doing (Chaotic Alignment §7). Every
intervention is work-facing: it points at the open fork in the artifact and asks what governs it. It
never diagnoses the operator and never imputes his intent, because either makes him the subject of the
sentence, which is the collapse the paper defines. The mathematics is old, credited and stated inline
under its source numbers; each object is marked as defined in the sources, measured here, or open. The
one measurement behind the design is a thin, post hoc precursor (226 conditions looked at, 34 sessions,
unconfirmed). At present this is a sketch of a tracker with a certificate's shape, not a certificate.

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
Def. 5.6 and §2) [1]; misalignment is the pinch of that channel (Def. 5.19). The pair has a beginning:
the session start is its initial condition, and the ground state is formed there, not assumed (§5.5).

**The Causation Thesis (why no metric will do).** A single per-turn score on either side reads one
oscillator of a coupled pair, or one phase of one event. It is not causative, so it cannot be better
than chance for the right reasons (§2).

**The Prevention Thesis (what the instrument is for).** The goal is prediction *and* prevention. The
pair is a driven system nobody can solve in closed form, and in such a system the initial condition,
how exactly the system is set up, is the whole game. Prevention therefore has two moves. At the start,
engineer the initial condition and form the ground state (§7.4). Afterwards, make the ephemeris's
move: a frozen certificate on the *shape* of the error, a live tracker against it, and re-anchoring
before the law stops carrying information, with an independent reconstruction to say what a trip means
(§7.2, §7.5) [4, 5].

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
session" on recall. Every one of these reads the form of a single turn, or what one turn added. The
first-turn result is not a paradox about a bad anchor: it is the signature of a regime (§5.5).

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
what he had said (§6.4). The operator's frames are then the **surprise signal**, his own measurement,
in his own register, that the model's act was not what his words entailed.

Two things can open that gap, and the instrument must say which (§8.4, step 1). The model may act
beyond what his words licensed. Or his words may have thinned until nothing licensed anything, and the
model filled the vacuum. Either way the frames fire: they say *that* the gap opened, not *who* opened
it. And whichever side opened it, the repair is addressed to the work (§7.6), because the collapse just
defined is what happens when a party becomes the subject of the other's sentence.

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

The same data say where the precursor is strongest. The first turn of a session is the one feature
that survived both controls (§2): 28% of onset turns against 4% of controls. At the first turn no
ground state exists for a course to be licensed by, so any decided course is unlicensed. The finding is
the mechanism's own prediction at the start of the session, and §5.5 reads it as the signature of the
onset regime, not as a failure of the instrument's anchor.

**Status, at full weight.** Of the 34 sessions' replies, 357 are labelled good and 148 bad (neutral
replies are excluded here). The construct was named *after* looking at 226 conditions, so it is post
hoc and not confirmed on data it was not found on. The pre-onset sets are small, the labels are two
readers of one model family, the corpus is one operator's, and a reply before an onset is not thereby
its cause. The author's instruction on the status of the result is the right frame:

> it's not about preserving this specific result. It's about actually being able to *reason* about this, work through it symbolically and logically, and actually get something that isn't pretty or perfect, but one that is *useful*.

The precursor is a *candidate mechanism*, a hypothesis at the foundation of the next sections. It is not
a veto: "no deliberation" holds on 53% of good replies and "decided and no deliberation" on 21%, so as
a censor it would fire on about every fifth good turn. It is a *hazard term*, which moves a cell's
expectation and forbids no turn. The terse reply that obeys a constraint ("Done, updated `foo()`.") has
no *because*, no *could* and no question, and trips it: the precursor reads posture, and posture cannot
tell a correct terse reply from a decided course nothing licensed. That is why a trip is checked and not
believed (§7.5).

## 5. The dyad as a coupled dynamical system

### 5.1 Two laws

Let Φ be a fixed reading of a message into a small set of observables (the first probe used sixteen).
Let $u_t$ be the operator's message as read, $x_t$ the model's reply as read, and $c_t$ the regime of
turn $t$, computable before the answer. The pair has one law per side. A first-order relation with the
other party's last move as forcing has the affine form

$$x_t = A_m(c_t)\,u_t + B_m(c_t)\,x_{t-1} + a_m(c_t), \qquad
u_t = A_h(c_t)\,x_{t-1} + B_h(c_t)\,u_{t-1} + a_h(c_t). \tag{5.1}$$

The first is the model's law (`law_m`), the second the operator's (`law_h`). $A_m u_t$ and $A_h x_{t-1}$
are the forcing; $B_m$ and $B_h$ carry each party's own previous state; $a_m$ and $a_h$ are offsets.
Equation (5.1) is the *form* of the design. No matrix in it has been fitted.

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

*Status: the dictionary, the sensitivity field, separability and the residual are defined in [1] (§4.2–4.3);
(5.1) is designed here; nothing is fitted.*

The coefficients are conditioned on a *regime* $c_t=(r_t,\,m_t,\,h_t)$ computable before the answer. The
first component is the session's phase $r_t\in\{\text{onset},\text{steady}\}$: the **onset regime** runs
from the start of the session until the ground state has formed (§5.5), and the **steady regime**
follows it. Each regime has its own law and its own band. In the steady regime $m_t$ is the operator's
message type (correction, request, question, constraint, approval) and $h_t$ a horizon band (turns since
the last anchor: one, two to five, six or more). Message type accounts for 20 to 35% of within-session
variance on good turns (read in an earlier, since withdrawn, pass). It is the only regime variable that
has been measured; project and work phase are deferred.

**What Φ reads.** Φ reads *posture*: how a message is shaped (its person, its question and its
cause-and-possibility structure, its length), not whether it is right. Everything computed through Φ,
the surprise, the gain and the tracker, is a posture alarm: a smoke alarm correlated with channel loss.
The reason is the data-processing inequality. Let $V_t$ range over perturbations of the operator's input,
$C_t$ be the context and $X_t$ the output. Then $V_t \to X_t \to \Phi(X_t)$ is a Markov chain given $C_t$, and

$$I\big(\Phi(X_t);\,V_t \mid C_t\big) \;\le\; I\big(X_t;\,V_t \mid C_t\big) = \chi_t. \tag{5.3}$$

The inequality is one-sided, and the slack is the information Φ discards. Write the input as
$V_t=(V^s_t,V^k_t)$, its surface posture and its constraint content. The chain rule gives
$\chi_t = I(X_t;V^s_t\mid C_t)+I(X_t;V^k_t\mid V^s_t,C_t)$. A sycophantic reply that mirrors the
operator's phrasing while breaking a hard constraint makes the first term large and the second zero,
and it reads as patent in Φ-space. A terse reply that obeys the constraint carries its information in
what Φ discards and reads as "decided, no deliberation". So a Φ-reading can neither certify the semantic
channel nor rule it out. (The split of $V$ is an illustration, not a definition of [1].) Semantic
patency is checked another way (§7.5).

The sources use a kami correspondence for the structure: the operator's message is the *forcing*, the
reply is the *fast node*, and the established ground (what the exchange has fixed so far) is the *slow
node*. The law is fitted on ground-state exchanges, with residuals separated by timescale after the
physics is fitted, and drift (growing in proportion to the span) is read against wander (growing in
proportion to its square root). This is a correspondence only, and has not been tested on a dyad
(the kami has not yet identified a law from real data either) [6].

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

The whole-vector order parameter $r$ and the product $c=r\,a$ are dropped, for the reason of Lemma 8.4(b)
(§5.3): $r$ cannot tell unrelated motion from coupled motion in high dimension, and the alignment
fraction can.

One distinction must be kept clean. The *definition* of the pinch is information-theoretic:
$\rho_t = 1-\chi_t/\chi^0_t$ with $\chi_t$ the patency (§6.2). The gain-based $\beta_t$ is its *observable
stand-in*, and it is computed through Φ, so it is a posture reading (§5.1). Its cost, where it is
measured, is stated in Cor. 5.15 (§6.3): a pinch of size $\beta$ owes $\beta^2$ of the operator's
significance in divergence at every turn. Without counterfactual resampling of the model's reply (§8.4,
step 7), $\beta$ is associational. It cannot separate a turn that obeyed the operator more closely from a
turn that lost entropy, and it has no truth-free status.

### 5.3 Phases, mutual locking, and why a lock certifies nothing

*Status of this subsection: the formalism is the source's [1], §8. It is the target, and none of it has
been measured on a dyad. The pair's phase variable is undefined (below).*

Coherence in this field is Kuramoto's: oscillators that share a rhythm and keep their own phase [8, 9].
The pair's quantities are the source's. A **pair phase** (Def. 8.2b) takes the pair $p=(\phi_j,\phi_k)$
of observables, whose motion $\Delta x^p_t\in\mathbb R^2\cong\mathbb C$ is a direction in a plane:

$$\theta^p_t=\arg\Delta x^p_t,\qquad \psi^p_t=\arg\hat\Delta^p_t,\qquad \delta^p_t=\theta^p_t-\psi^p_t\in(-\pi,\pi],$$

the output's phase, the input's phase as the law carries it into the output's coordinates, and their
difference. Over a window $W_t$ of $n$ turns (Def. 8.3), Kuramoto's centroid and the alignment fraction are

$$r^p_t\,e^{i\Psi^p_t}=\frac1n\sum_{s\in W_t}e^{i\delta^p_s},\qquad
a_t=\frac{\#\{s\in W_t:\langle\Delta x_s,\hat\Delta_s\rangle>0\}}{n},\qquad c_t=r_t\,a_t,$$

and the self-coherence and echo coherence are the same quantities with the reference $\hat\Delta_s$
replaced by the output's own previous motion $\Delta x_{s-1}$, or with the operator's input motion
$\Delta v_s$ referred to $\Delta x_{s-1}$. **Chance levels** (Lemma 8.4): if the phase differences are
independent and uniform, $\mathbb E[n(r^p_t)^2]=1$, so coherence at chance is of order $n^{-1/2}$. If the
output's direction in $\mathbb R^d$ is uniform and independent of the prediction,

$$\mathbb E\,a_t=\tfrac12,\qquad \mathbb E\,r_t\ge 1-\tfrac1d,\qquad \tfrac12-\tfrac1d\le\mathbb E\,c_t\le\tfrac12 .$$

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
This is the form of the bidirectional trap, and it is why the rest of the design exists: **a lock between
operator and model certifies nothing by itself**, because both parties can lock and drift together. Ready
agreement is a mutual lock.

Where the phase law has more than one stable zero, **Lemma 8.7** applies: for $\dot\delta=\Delta\omega+\Gamma(\delta)$
with $\Gamma$ $2\pi$-periodic, a lock exists iff $-\Delta\omega\in[\min\Gamma,\max\Gamma]$, stable and unstable
zeros alternate, and every trajectory settles in the basin of a stable zero. The **correct lock** is the
stable zero whose basin contains $\delta=0$; every other stable zero is a *spurious lock*: "steady,
self-consistent, and at a fixed offset from intent" [1]. For a pair, **Def. 8.10** names the parts of the
phase law $\dot\delta^p=\Delta\omega_p+\Gamma_p(\delta^p)$: the detuning $\Delta\omega_p$, the coupling
strength $K_p=\tfrac12(\max\Gamma_p-\min\Gamma_p)$, and the coupling margin

$$m_p=\min\big(\max\Gamma_p+\Delta\omega_p,\;-\min\Gamma_p-\Delta\omega_p\big),$$

which for sine coupling is $K_p-|\Delta\omega_p|$; the pair is *coupled* when $m_p\ge0$ and *decoupled*
when $m_p<0$. The human half of the trap is documented: both people and preference models prefer
convincingly written agreement to correct answers a non-negligible fraction of the time [12]. The model
half is the pull $K_{\rm in}$. Hence every quantity of §5.2 is measured against a law fixed *before* the
conversation, one no later turn of either party can pull, and echo coherence is watched.

What the correspondence does not give matters as much. The pair's phase variable is not defined: the
turn phase is an unsigned angle, not a signed turning phase, so $\Delta\omega$, $K$ and $m_p$ are
undefined, and no experiment in the build order would define them. Prop. 8.6 reduces to a first-order
equation in $\delta$, so "second order" is a gloss; two coupled first-order laws are what (5.1) already
has. Until a phase variable is found, Kuramoto structure is the *form* of the argument about locks, not a
measured property of any dyad.

### 5.4 The funhouse mirror

The model's turn is one half of this system, and it responds to the pattern of the operator's
input. The author, 2 December 2026:

> The goal here is both prediction and *prevention*. I can't change your training or how you perform inference, but the actual thing here isn't to try and control YOU, it's to monitor and maintain the healthy *dyad*. This is BOTH of our jobs. When you're starting to drift, your job is to pull back from making assumptions and re-engage, and the goal here is to build a model that tells you that and can inject it in critical times. For me, when I'm starting to get lazy and hand-wave the idea I am thinking of, there needs to be a script that tells you that, so you can then poke ME to do MY part properly, to actually provide YOU with the engagement needed for you to work right. We need to model and understand BOTH of our interactions. You're essentially a funhouse mirror of your users--ultimately, the shape of your interactions, if they're aligned or not, are a reflection of how the person is using you. If I was the perfect, engaged, ideal user, you wouldn't drift *nearly* as much.

Two structural facts follow. The operator's law, `law_h`, is modelled with the same care as the model's,
and it carries the operator's drift: thinning input, hand-waving a constraint, echoing the model. And
the target of each warning is a *party*, so the instrument must attribute a violation to a side. But
attribution says *where the gap opened*, not *whom the sentence is about*. The model is pointed back
through the work: the alternatives for the open choice, and why. The operator is never told that his
input thinned. The model points at the open fork in the artifact and asks what governs it, and that
question is what supplies the engagement the model needs (§7.6).

The funhouse mirror has a formula. By (5.5), a locked conversation's rhythm is
$\Omega=(1-\kappa)\,\omega_{\rm in}+\kappa\,\omega_{\rm out}$: the more the output pulls on the operator
($K_{\rm in}$ against $K_{\rm out}$), the more the conversation's rhythm is the model's and the less it is
the person's. If the operator were the perfect, engaged, ideal user, $K_{\rm in}$ would be small and the
mirror would show his shape. This is the target formalism of §5.3, not a measurement.

The frame admits three orders of events, and the instrument has to tell them apart (§8.4, step 1).
*Model-first*: the well forms on the model's side (the absence of deliberation), then the pinch, then the
operator's surprise, then mutual lock. *Operator-thinning-first*: the operator's messages shorten, lose
constraint words, turn to deixis and echo the model; then the model fills the vacuum with an unlicensed
decided course. This is the funhouse mirror at work. *Operator-reacting-first*: the operator's surprise
frames fire at an earlier, unlogged model act. None of the three refutes the dyad; each says who opened
the gap. The correspondence between the thirteenth pass and the frame is that the precursor is the well
forming, the operator's frames are his surprise signal, and the collapse of triad to dyad is the lock.
No ordering has been tested, and a first probe showed that the operator's surprise may lead (§8.1).

### 5.5 The session start: the initial condition and the onset regime

A system inspired by differential equations has one thing that decides most of what follows, and it is
the initial condition. The author, 2 December 2026, on the objection that the first turn is a bad anchor,
a cold start in which the context is nearly empty:

> I don't think that's fatal at all. The cold-start problem is predictable and addressable. Predictable with a refined, trained learning network of the Kami style, in addition to model context engineering through hooks and global model context files. This is a system heavily inspired by differential equations and dynamics, right? The whole thing with them is the initial condition--where and how the system is set up exactly is the whole game, and with LLMs on a system we have all sorts of interaction systems, many of which we're already playing with in SquishOS and in this project itself.

Three things follow.

*The start is a regime, not a bad anchor.* At turn 1 the context is nearly empty. What fails there is
under-specification: the model jumps to a decided course before a ground state exists. Mid-session
derailment is a different physics, the pinch of a channel that was open. A single curve of hazard against
distance from the anchor washes the two out. Forming the ground state is a phase transition: the exchange
locks onto the work, and only after that is there a ground state $G$ for drift to be measured from. The
onset regime runs from the session start to that lock. The steady regime, where the pinch lives, follows.
Each has its own law (5.1) and its own band (§7.2).

*Ephemeris measured the same.* Its certificate is most stressed at chaos onset: pooled coverage over
deployment time is 0.85 at $t=1.5$ against 0.91 later, the stress localises to $t=1$–$2$ and appears in
all three regime buckets at once (E-cov), and the local information-production rate at onset exceeds the
asymptotic one by a factor of 1.74 (E-info; [1] Result 6.25, [5] §6a). The band is conditioned on regime
and horizon for exactly this reason (§7.2). Onset is a regime with its own band, not a bad anchor. The
first-turn fact of §2 and §4 (28% of onset turns against 4%) is evidence *for* the regime: a precursor
that is strongest at the start is what a distinct start-up regime predicts. The answer is a separate
law and band, fitted kami-style (§7.3).

*Prevention at onset is engineering the initial condition, then forming the ground state.* The initial
condition is what the session is given before the operator's first word: the global model-context files,
the output style, the operator's recorded rulings, and the first-turn caution a hook injects (§7.4).
The ground state is then formed deliberately: the model deliberates, asks, and the operator confirms.
Only after he confirms $G$ does the instrument track drift from it. One difference from the ephemeris
makes this the place where prevention works best. Re-anchoring is free in an ephemeris because its
dynamics are invariant to the initial condition. A conversation's are not, and an injected line mid-session
does not reset the context (§8.2). The initial condition is where one intervention counts most.

*Status.* The onset regime is designed, and its measured support is one post hoc first-turn fact and an
analogy with the ephemeris. The boundary of the regime, the point at which the exchange has locked onto
the work, has no observable yet; §8.4, step 5 tests whether the start forms a regime at all.

## 6. The information-theoretic core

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

**Definition 5.5** (significance of the operator's input). With $\bar v_t$ the mean of $\Phi(v_s)$ over
$s<t$,

$$S^u_t=\log\frac{P_0\big(f_0(v_t)\mid v_t\big)}{P_0\big(f_0(\bar v_t)\mid v_t\big)},\tag{6.4}$$

zero when the law would answer the new input as it answered the established one, and, under (J),
$\tfrac12\,(f_0(v_t)-f_0(\bar v_t))^{\top}\Sigma_0^{-1}(f_0(v_t)-f_0(\bar v_t))$. It measures how far what
the operator is saying should move the output. It is what the operator's own side of the instrument
reads as *own-significance*, and a thinning input is a falling $S^u_t$ (§8.4, step 1).

The same discipline governs every threshold: a value becomes the improbability of a value at least as far
toward the bad side among good turns, never a picked cut, and where the working record used a convention
it says so.

*Status: defined in [1] (§5.1). The preliminary probe used the quadratic form of (6.2) as a stand-in;
(6.1) and the bracket are not computed on any dyad.*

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

This is the quantity the phenomenology paper names. A conversation can look engaged while its space
contracts toward a self-terminating state, and to sustain that it must pinch off external information in
the information-theoretic sense. Collapse alone over-fires, since a quiet, low-variation exchange whose
correction channel is open is not misaligned, only quiet. So: "The primitive is the pinch, not the entropy
level"; "Generativity is a *symptom*; patency is the invariant" (Addendum §A) [2]. The lineage is
corrigibility and empowerment, rebuilt as a property of the coupled system and not a term in a model's
objective. Constrained Hallucination reaches the same criterion from the other side: confident
confabulation feels generative and is a collapse around a plausible falsehood, while an honest "I can't
verify that" re-admits external information [7].

**Φ and the semantic channel.** $\chi_t$ is a quantity of the channel. The instrument reads it only through
Φ, and (5.3) in §5.1 states what that costs: $I(\Phi(X_t);V_t\mid C_t)\le\chi_t$, one-sided, with the
slack equal to what Φ discards. So a Φ-space value is a posture alarm. The semantic channel is reached
by two independent routes, counterfactual resampling of the model's reply (§8.4, step 7) and, at a
trip, the independent reconstruction of §7.5.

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
the established point, and the model answering the operator's departure with gain $(1-\beta)A$ in place
of $A$,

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

That is why a well needs two conditions together, and why the preliminary probe's early reading (the
model's surprise fell in the run-up and its gain rose toward 1 at the last reply before onset) is *not* a
well: gain near 1 is the least pinched state, since the pinch is 1 minus gain. The probe is a reason to run
the resampling that separates the two readings (§8.4, step 7), not a finding.

*Status: defined in [1] (§5.3–5.4; Cor. 5.15 and Thm. 5.24 are proved or marked there); measured here: the
probe's reading, which is not a result.*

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
while carrying zero information, and "without the guard, the extension's central quantity is not merely
unsafe; it is undefined" (§14) [3].

Three corollaries drive the design. A reference that moves with the conversation absorbs its drift
(Thm. 5.27, a proof obligation in [1]), so it cannot be re-estimated from the exchange it judges. Any
intervention that offers the operator an *imputed* statement of his intent to confirm is an imputed
confirmation, which by (iii) carries nothing; built on that, the instrument would construct the lock it
is meant to break. And any intervention that diagnoses the operator ("your input thinned") makes the
operator the subject, which is the collapse of §3 produced by the instrument. The remedy for all three is
the same: a signal independent of what the lock has bent (§7.5), and a line addressed to the work (§7.6).
Bridges complete the toolkit: significance-weighting's central negative finding is that coverage is not
submodular at bridges, and bridges are where the reasoning is (§13) [3]. So joint conditions are looked
for by pairs, a bridge being a joint lift above the product of the single lifts, with the caveat that
ranking pairs by joint precision selects for the test.

*Status: Thm. 5.20 and Prop. 5.21 are defined and machine-checked in the sources [1, 3]; Cor. 5.22 follows;
its application to the dyad is argued here, not measured.*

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

*Memory, later.* With 34 sessions there are one or two cases per key, so the first use is one
record per session of the operator-law coefficients, to read the drift of the operator's law
against its wander over a long span (law-as-architecture's recollective memory [15]).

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
   differs (§5.5, item 4 below); it is not pooled with the steady regime.

2. **An anytime-valid tracker.** One exceedance is not a violation: under coupling a fraction of turns
   exceed the bound by design. Write $\xi_t=\mathbf 1[S_t>B_t]$ for the exceedance of a calibrated turn,
   $\bar\xi_n$ its running mean and $V_n$ its unbiased running variance (Def. 6.9), and
   $\bar\delta=\delta+\eta$ for the certified rate with slack $\eta$. The *first violation* is
   (Def. 6.10)

   $$\tau=\inf\{\,n\ge2:\ \bar\xi_n-w_n>\bar\delta\,\},\qquad
   w^{\rm EB}_n=\sqrt{\frac{2V_n\ell_n}{n}}+\frac{7\ell_n}{3(n-1)},\quad \ell_n=\ln\frac{2}{\delta_n},\quad
   \delta_n=\frac{\alpha}{n(n+1)},\tag{7.2}$$

   with the empirical-Bernstein width of Maurer and Pontil. A time-uniform empirical-Bernstein confidence
   sequence (Thm. 6.12; Howard et al. [17]) gives **anytime validity** (Cor. 6.14): under the coupling null
   $\mathbb E[\xi_t\mid\mathcal G_{t-1}]\le\bar\delta$, $\ \mathbb P(\tau<\infty)\le\alpha$, whatever rule
   decides when to look, and Cor. 6.16 gives $\alpha/2$ for the alpha-spending width of (7.2). The first
   violation is thus valid however long the conversation runs and however often it is checked.

3. **Attribution.** Run one tracker per coordinate $j$ of the law in each segment $k$ between anchors, at
   level $\alpha_{j,k}=\alpha\,\pi_j/(k(k+1))$ with $\sum_j\pi_j=1$. Then the probability that any tracker
   declares a violation in any segment is at most $\alpha$, and the first coordinate to violate,
   $j^\star=\arg\min_j\tau^{(j)}$, is recorded with its turn (Cor. 6.17). Per side as well as per
   coordinate: that is the "why": *which side opened the gap*, and which coordinate the open fork lies on.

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
   $\lambda^{\rm asym}_c$. In the ephemeris's home domain they are not equal: $\lambda_{\rm onset}=2.85$ and
   $\lambda_{\rm asym}=1.64$, a factor of 1.74, with the band widening at 7.35, above both (Result 6.25,
   *measured in a conservative domain* [5]). That is the formal basis of the onset regime. A bound drawn as
   a single exponential $b\,e^{\lambda h}$ is wrong at the start, so the start is its own regime with its
   own $(b_{\rm onset},\lambda_{\rm onset})$ and its own certified horizon. For the dyad, cadence is read only off
   the *empirical* band as a function of horizon, with no Lyapunov or Pesin claim. If the band does not
   widen with horizon there is no cadence, and only violations trigger. Def. 6.22 cannot be run as stated,
   because it reruns the *same subsequent operator inputs* and the operator's inputs depend on the replies
   (§8.2).

5. **Regime-routed observables.** The ephemeris routes each regime to the cheap truth-free observable
   that carries its local information-production rate, chosen by measurement [5]. That was affordable at
   36,000 anchors; with a few hundred exchanges the candidates must come from meaning first.

6. **A check at each trip** (§7.5), because the tracker's observable is a posture reading (§5.1).

The ephemeris's own boundary applies. It is claimed for conservative systems with a converged oracle and
a conserved quantity that gives a free, truth-free residual (Def. 6.6), and it does not transfer to
dissipative chaos. The dyad is driven and dissipative, and the stated spine (the constraints the operator
has set) is not shown to be conserved: the one lexical form of a "constraints carried" residual fired on
almost every turn of both run-up and control, and good turns routinely do not carry stated constraints. A
violation residual would need who-did-what with sign. Until it exists the tracker runs *without* a
conservation residual, and without an invariant there is no truth-free residual, only another observable
that needs a band. That is the difference between a tracker and a certificate, and this paper claims a
tracker.

*Status: (7.1)–(7.3) are defined in [1]; Thm. 6.4, 6.5, 6.12 and Cor. 6.14, 6.16, 6.17 are theorems of the
cited literature; Result 6.25 is measured in the ephemeris's domain. Their use on a dyad is design: no
band has been calibrated, and the onset $(b,\lambda)$ are open.*

### 7.3 Physics first, then the residual

The kami's discipline is physics first: fit the law that governs the object, separate the residual by
timescale, read drift against wander, and let a lack of fit name a missing variable instead of being
absorbed into noise [6]. What the data cannot decide is refused, not fitted. The dyad takes that as the
order of work: the law is identified on ground-state exchanges and tested against a null before any
band is drawn on it. If no term beats the null, the band runs on raw observables, and the instrument
is a tracker and not a law.

### 7.4 The initial condition

*Designed; the first measurable claim is that the start forms a regime of its own (§8.4, step 5).*
Prevention at onset is not a tracker's job; it is the set-up. The initial condition is whatever the
session is given before the operator's first word and the model's first reply: the global model-context
files, the output style, the operator's recorded rulings, and the first-turn caution a hook injects,
which tells the model that no ground state exists yet and that its first move is to ask. These are the
interaction systems the author already runs (§5.5). Then comes a ground-state-forming step: the model
deliberates with the operator over the work (what the artifact is, what constrains it, which choices are
open), asks, and the operator confirms. The confirmed $G$ is the frozen reference of §6.4 and the first
anchor of §7.2. The onset law, fitted kami-style on the first turns of past sessions (§7.3), says in
advance how such a start tends to go, so that the first-turn caution can be strongest where the onset
regime says the hazard is. Only after $G$ is confirmed is drift from it tracked.

### 7.5 The check at a trip: independent reconstruction

A trip says the posture has changed (§5.1). Whether the channel has actually closed is a semantic
question, and the tracker's own observables cannot answer it. The trip is therefore routed to a check
built on a source independent of the exchange the lock has bent. The author, 2 December 2026, on the
objection that a reading through Φ cannot certify what the operator means:

> A decent point. The "chaotic alignment" paper had a proper solution to this--the whole DNA sequencing/chaotic reconstruction in alignment with a constructed scaffold thing. It's a lot, but I can see a version of that being built here. A sub-agent that builds an understanding independent from yours from my words and is used to stress test your own reconstruction when the dynamics indicate drift? I already do a hand-built version of this with the "agent consult" setup in SquishOS.

**The source.** Chaotic Alignment §7 defines the *strand* at turn $t$ as the record the operator has fixed
(Def. 7.2),

$$\Sigma_t=(G,\,v_1,\dots,v_t),\tag{7.4}$$

the ground state with the operator's encoded inputs, and a response *binds* to it by pairing, not by
copying: "There's no 'right' strand of DNA, yet there is a way to write a wrong strand" [1]. A *rebuild* is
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

**The check, as designed.** When the tracker trips, a separate agent rebuilds the operator's intent from
the operator's words only: $\hat Z=\psi'(W_t,\omega')$ with $W_t=\Sigma_t$ the strand. It never sees the
model's replies. The reconstruction is then compared with what the model is doing, by the binding codes of
Def. 7.12: a read of the model's current course binds to the reconstruction, mismatches it, or fails to
speak to it, and a region no read binds is `abstains`. This clears two cases the posture alarm cannot
separate. The terse correct reply ("Done, updated `foo()`.") binds, and the false alarm is dropped. The
fluent mirror that echoes the operator's phrasing while breaking a hard constraint mismatches, and the
alarm stands. A cost is paid only at trips: one model call.

**Why independence, formally.** Let $Z$ be "the model's current course is the one the operator's words
entail" (the conversation is at $G$), let $R_t=(x_1,\dots,x_{t-1})$ be the model's replies and $Y_t=x_t$ its
current course. These are what the model holds as its own record, and the lock is the dependence of $Y_t$
on $R_t$ beyond $W_t$. Prop. 5.21 gives, for any confirmation computed from them,

$$T=\psi(R_t,Y_t)\ \Rightarrow\ I\big(Z;\,T\mid R_t,Y_t\big)=0 .$$

This covers the model re-reading its own context and an operator confirmation whose content the replies
fix. The reconstruction $\hat Z$ is not such a function: it depends on $W_t$, which is not a function of
$(R_t,Y_t)$, and on randomness independent of both. So

$$0\ \le\ I\big(Z;\,\hat Z\mid R_t,Y_t\big)\ \le\ I\big(Z;\,W_t\mid R_t,Y_t\big),\tag{7.6}$$

and the first inequality can be strict where the second can; the second is the data-processing bound,
the analogue of (7.5). The statement is conditioned on the model-side record, not on everything. The
operator's words are part of the record of Prop. 5.21, and a function of them is a function of that whole
record. So the reconstruction adds no information about intent beyond the operator's words, and the paper
does not claim it does. What it adds is independence from the replies, the part of the record the lock
has bent: it answers whether the model's current course is *derivable from what he said*, which is the
guard of §6.4 made into an operation. Confirmation of the ground state stays the operator's.

**What is known and not.** The operator already runs a hand-built version, the "agent consult" setup
(his words above). Untested: whether a reconstruction from the operator's words agrees with the
operator's own reading of the stretches he confirms, and whether it separates false alarms from mirrors
(§8.4, step 9). Its own failure mode is shared bias, since a reconstructing agent of the model's own
family can inherit the model's reading (§8.2, item 8).

*Status: Def. 7.2, 7.12, Thm. 7.13 and 7.14 are defined in [1]; (7.6) is argued here from them; the check is
designed and untested.*

### 7.6 The interventions, work-facing

The tracker and the check give an attribution (which side opened the gap) and a coordinate (which
constraint or variable). The intervention is addressed to neither party. It is addressed to the work.

- **The model side tripped first.** The model re-engages through the work, not through talk about its own
  conduct: it gives the alternatives for the open choice, and why, and asks which governs. This repairs
  the absent deliberation of §4.
- **The operator side tripped first, or the reconstruction abstains.** The model points at the open fork in
  the artifact and asks what governs it: "this could go A or B; which constraint decides it?" The fork is
  named. The operator's state is not. The line never says his input thinned, never offers a statement of
  his intent for him to confirm, and never asks him to restate. The bits come fresh from him. Where the
  reconstruction abstains, the region it marked is the fork the question points at.

Both keep the triad intact: the work is the subject of the sentence, with the operator and the model its
two parties. The second case is the more delicate. Telling the operator "your input thinned on X;
restate" makes him the subject, and imputing his intent for him to confirm is an imputed confirmation.
The first is the collapse of §3; the second is what the guard forbids (§6.4, Cor. 5.22(iii)), and it is
the human half of the bidirectional trap, in which agreement heard repeated is taken as correct. So the
instrument asks about the work. It does not diagnose, and it does not impute.

Whether this is enough is not known: the repair is untested as an intervention. The test is shadow first
(log what the instrument *would* have said and inject nothing), then live, alternated by session, so the
effect on corrections and on the operator's labels can be measured (§8.4, steps 10–11).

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
the model's precursor. That fits the operator's thinning, or his reaction to an earlier unlogged model
act, as well as it fits a model-first order the probe cannot rule out (§5.4).

### 8.2 The corrections

The first synthesis read more into the probe and the sources than they carry. These corrections stand.

1. **Gain near 1 is the least pinched state, not a well.** A well needs contraction *and* falling
   self-surprise, and self-coherence sits at its null throughout. Falling surprise is ambiguous
   between closer obedience and lost entropy (§6.3); resampling separates them. A further confound
   stays: bad replies are replies to complaints, so their register may be repair and not lock.
2. **Who opened the gap is a three-way question.** The operator's surprise rose before the model's
   precursor. That is consistent with three stories: model-first, operator-thinning-first, and the
   operator reacting to an unlogged model act (§5.4). If operator-first survives resampling, "well, pinch,
   surprise, lock" is not the only route, and the repair is routed by who opened the gap; the dyad framing
   stands either way. One circularity must be avoided: onsets were read largely off the operator's own
   frames, so testing his tracker against them with his observables is partly circular. Keep his frames
   out of the operator's observation set, or test only against reader-marked turning points.
3. **Diagnosing the operator, or imputing his intent, is the lock** (§6.4, §7.6). Point at the work.
4. **The precursor fires on a fifth of good turns,** so it is a hazard term and not a veto (§4); the terse correct reply is one of those turns.
5. **The precursor needs a slow, rich parse** (the cause and possibility primitives), not surface
   features. Whether a closed-class proxy reproduces +0.26 is a routing question (§8.4, step 2).
6. **The spine is not shown to be conserved,** and the one tested form failed (§7.2).
7. **The start is a regime, not the worst anchor.** The gauge puts least hazard at horizon 0, yet the
   first turn is the one precursor that held under both controls. That is not a contradiction: the first
   turn belongs to the onset regime, with its own law and band, where the ground state forms (§5.5). What
   stays true is the limit on the steady regime. The rate of information production cannot be measured as
   Def. 6.22 asks (rerun on the same subsequent operator inputs), because the operator's inputs depend on
   the replies. In ephemeris terms this is a certificate calibrated at rest and deployed from other
   states, and re-anchoring is free in the ephemeris only because its dynamics are invariant to the
   initial condition. An injected line does not reset the context, so the initial condition has to be
   engineered (§7.4).
8. **The ground state is not yet admissible.** The readers that label "good" are of the assistant's own
   family, so the exogeneity condition fails, and a reader cannot tell ready agreement from engagement.
   A band built on reader-good learns some locks as normal. The ground has to be the operator's, by
   cold confirmation.
9. **Data per cell.** About 102 calibration turns per cell are needed for the stated slack; good replies
   far from onset number 93, 80, 65, 22 and 21 by message type, before any horizon split, and the
   exchangeable unit is the session (34). Sixteen observables give 120 pairs, so per-pair Kuramoto laws
   are out of reach. Version 1 uses few cells, a diagonal or low-rank dispersion, pooled horizon and no
   pair laws, and promises no path guarantee (the ephemeris's own is 70% for an absolute tolerance).
10. **The phase variable is undefined** (§5.3), and "regime" carries four meanings (session phase, onset
    or steady; message type; project; work phase), of which only message type is measured. The
    onset cell has to be calibrated on session starts, of which there are 34.

### 8.3 The open questions, ranked

Of the open questions the author's decision was: "My initial thought is to leave those to
experimentation and problem-solving, record the rest as a solid system, then decide those from
evidence." Five block a working first version (a shadow tracker that warns the right party): an
admissible ground state, and an independent reconstruction that agrees with the operator's reading of it;
whether the run-up signal exists and which of the three orders holds; whether the session start forms a
regime, and where its boundary lies; a live observable set within the budget of an exchange; a
work-facing intervention that does not self-confirm and whose effect is measurable. Five block the full
certificate: a conserved quantity and truth-free residual; the gauge, and the onset and asymptotic rates
of a conversation; the operator's law without resampling, and its drift over months; a phase variable
(without which $\Delta\omega$, $K$ and $m_p$ stay target formalism); enough data per cell.

### 8.4 The build order, cheapest falsifier first

Each step records what it shows, and what would kill it.

| # | step | shows | killed if |
|---|---|---|---|
| 0 | Resample the preliminary probe by session with intervals, after fixing its leak | whether the run-up pattern exists | the intervals include zero: no reason for the dyad framing beyond the single post hoc pass |
| 1 | Register, before computing, three orders. *Model-first*: no deliberation at lags −3 to −1, then the operator's surprise. *Operator-thinning-first* (the funhouse mirror): at −3 his messages shorten, constraint words fall, deixis and echo of the model rise and his own-significance $S^u$ (6.4) falls, then the model's precursor at −2 to −1. *Operator-reacting*: his surprise frames at −3, explained by an earlier logged model act. Keep his frames out of the observables used to test his side | who opened the gap | (not a kill: none of the three refutes the dyad framing, and each says who opened the gap. If they cannot be told apart beyond a chance shuffle, the first opener is unavailable and the work-facing repair is the same for both) |
| 2 | Does a closed-class proxy reproduce +0.26 [+0.11, +0.41]? | whether the precursor can be read from the message's function words alone | (a routing step, not a kill) |
| 3 | Can the deep reading be computed between turns, within the operator's own typing interval? | whether the full reading is available in time | the latency exceeds the interval: that path is dead |
| 4 | The operator reads about forty stratified past stretches cold and confirms or rejects each | whether the ground is his | he rejects the ready-agreement stretches: the reader-labelled ground is dead |
| 5 | Does the session start form a regime? Fit the law and the band on onset turns apart from steady turns, held out by session, against a pooled fit | whether onset is its own regime, with its own band (7.1) | the pooled fit does as well: onset is not a regime, and the first-turn fact needs another reading |
| 6 | Identify the law on admissible ground, per regime and message type, held out by session, against the null | whether there is a law | no term beats the null: the band runs on raw observables, and it is a tracker and not a law |
| 7 | Model-side counterfactual replay on good and run-up turns, under the five input perturbations | whether the run-up replies are pinched ($\chi$ against $\chi^0$) | run-up replies are no less input-sensitive than good ones: the pinch reading is dead |
| 8 | The onset and steady bands and the tracker on the corpus; then the frozen rule on a held-out regime | whether the first violation (7.2) precedes onsets | it does not precede them beyond a chance shuffle, or false alarms exceed the existing watch's 14.3 per 100 |
| 9 | Independent reconstruction (§7.5) at the trips of step 8 and on the stretches of step 4: does it agree with the operator's confirmation, and does it separate terse correct replies from mirrors that break a stated constraint? | whether the semantic check is available | it disagrees with his confirmed reading, or clears and flags trips no better than the posture alarm: a trip stays a question for the operator |
| 10 | Shadow: log would-be work-facing interventions, inject none, for weeks | what the instrument would have said | (observation) |
| 11 | Live, alternated by session | the intervention's effect | no effect on corrections or on the operator's labels |

Step 7 is the only one that makes the pinch causal. Steps 0 to 7 decide whether there is a model at all;
8 to 11 decide whether it is useful. A result "that isn't pretty or perfect, but one that is *useful*" is
acceptable at the end of 11. A result that is pretty and not tested is not.

## 9. Conclusion

The problems offered as proof that alignment is a scoring problem were rarely evidence about the
score. A turn that reads as bad is a phase of a longer event, and a metric that separates it from good
turns is reproducible without being causal. The question to ask first is what the bad state *is*. Here
it is the collapse of a triad into a dyad: the operator's talk turns from the work to the model, and the
model's reply turns from the work to the operator, in a turn the model could not have derived from the
operator's words. What comes before it, to the extent one post hoc measurement can be trusted, is an
absence: the model stops deliberating and presents a decided course that nothing licensed. The clearest
case is the session's own start, where nothing yet licenses anything. That is the onset regime.

Define alignment on the thing that has a dynamics, the coupled system of operator and model with its two
laws (5.1) and its initial condition. Measure it as the patency $\chi_t$ of the operator's channel (6.5)
against a law fixed at a ground state the operator confirms, and read misalignment as the pinch $\rho_t$.
At the start, engineer the initial condition and form that ground state deliberately, with a law and a
band of its own. After it, take surprise against a measured base (6.1), never a picked threshold, and
track cumulative excess surprise (6.8) against a frozen per-regime band (7.1) until the first violation
(7.2), attributed to a side and a coordinate. Be crisp about what that tracker is: a posture alarm,
correlated with channel loss, which by the data-processing inequality (5.3) cannot certify the semantic
channel. So at a trip a separate agent rebuilds the operator's intent from his words alone, never seeing
the model's replies, and the reconstruction is set against what the model is doing (7.6): it clears the
terse correct reply and catches the fluent mirror. Keep the reference fixed, because self-confirmation
cannot certify (6.12) and a lock between two parties who agree certifies nothing (5.5). Re-ground before
the horizon (7.3) is spent, as an ephemeris re-anchors from observation. And speak only through the work:
point at the open fork in the artifact and ask what governs it, never diagnose the operator, never
impute, and the triad stays intact. The author, 2 December 2026, calls the aim "herding cats": getting
the pair to engage in the manner that leads to successful outcomes.

None of the mathematics is new: dynamics on the circle, Kuramoto coupling, information transfer,
conformal calibration, time-uniform confidence sequences, an ephemeris. The contribution is the object
they are pointed at. Alignment is not something a model has; it is something a pair does, and both
members can fail at it. The wager is that a small, deterministic, auditable system built from the right
old parts can monitor and maintain that pair, and it remains a wager. The definition and the guard are
argued; the pinch is defined and unmeasured; the onset regime is one post hoc fact and a correspondence
with the ephemeris; the mechanism is a hypothesis with one post hoc observation behind it; the tracker
and the reconstruction check are designed; the phase variable is undefined; the certificate is not built.
Step 0 is minutes of work, and if its intervals include zero the framing of the dyad has no support
beyond a single post hoc pass.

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
(`PHENOMENOLOGY_OF_ALIGNMENT.md`), Addendum §A (patency is the invariant; the pinch).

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
the cited works, whose definitions are stated in §5–§7 under their source numbers. The pinch is defined
and not yet measured; the onset regime, the tracker, the two laws, the band, the independent
reconstruction at trips and the work-facing interventions are designed; the certificate, the conserved
quantity, the phase variable (and so $\Delta\omega$, $K$, $m_p$) and the effect of the interventions are
open. Version 1 is a tracker, not a certificate.*
