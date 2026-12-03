---
tags: [paper, classical-ai, alignment, dynamics, kuramoto, information-theory, transfer-entropy, patency, conformal, anytime-valid, ephemeris, significance-weighting, dyad]
type: paper
stream: classical-ai
concepts: [alignment as dynamics, work cycle, phase slip, Lyapunov function of the open forks, controllability of the phase difference, coupled operator-model system, channel patency, the pinch, surprise against a fixed reference, drift against wander, mutual locking, the guard, self-confirmation cannot certify, anytime-valid tracker, onset regime, initial condition, posture alarm, independent reconstruction, work-facing intervention, re-grounding before the predictability horizon, mirror property, reverse operation, structure identifiability, special cases, known-unknown loop, band-rate inequality, shadowing, Socratic probe, regime as symmetry]
status: draft — theory and partially implemented experimental machinery; validation open
---

# The Aligned Dyad: Alignment as the Patency of a Coupled System

**Abstract.** The usual answer to the question "is this turn aligned?" is a metric: a per-turn number
computed on the model or on the user. This paper holds that the question is posed on the wrong object.
**Alignment is a property of the coupled operator–model system.** It is measured as the **patency** of
the operator's channel (the information the model's output carries about what the operator is saying,
given the exchange so far) against a law fixed at a ground state the operator confirms.
**Misalignment is the pinch**: the dynamics that drive that flow toward zero. A score on either party alone cannot identify the interaction that produced it. The design allows drift to begin on either side and propagate through their coupling. A session is a dynamical system whose initial condition is
decisive. The proposed **onset regime** lasts until the operator confirms the work state that anchors the
**steady regime**. Whether these intervals warrant separate laws and bands is a test. The instrument is a monitor on the
dyad, intended for prevention. Its observable Φ is a posture alarm, not a semantic reading. A frozen
per-regime band and an anytime-valid tracker attribute a violation to a side and a coordinate. At a
trip, a separate agent reconstructs the operator's intent from the operator's words, and the
reconstruction is compared with the model's current course. It runs on two triggers: a violation of
the band, intended to filter false positives of a posture alarm, and the re-anchoring schedule or a
contextually qualified joint changes in echo and own-significance, intended to detect a fluent mirror that never leaves the band.
Re-grounding is work-facing and precedes the exhaustion of the predictability horizon, as an
ephemeris is re-anchored; each such intervention is also a Socratic probe of the operator. The
functional form of the dyad's laws is not assumed: it is to be read back out under a symmetry
scaffold, with exactly-known configurations of the exchange (a scoped approval licenses its approved act,
a correction revises the element it actually corrects) as the constraints that make the law identifiable and
not merely predicted (the reverse operation of Ansatz [18]); on the model's side, which can be
queried, the source design of Measuring AGI [23] can be adapted to scoped work probes in separate
modern CLI arms. VoiceProfiler supplies observations on both sides, not ground truth. The training program uses labelled
transitions for both laws in the style of Ephemeris. An archival development analysis estimates one
model-side response term from scoped work. A separate regularized operator forecast and a small
conditional model prior measure different targets and do not yet compose into a joint rollout.
State assignment is conditional on the work, scope, and witnessed relations among acts. Prediction of the next correction is one test of the thesis.
Independently confirmed ground, identified conversational laws, calibrated tracking and intervention
effects remain open.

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
other side and the state of the work can address the relation. The assignment of that state requires
independent evidence (§4).

**The Prevention Thesis (the purpose of the instrument).** The goal is prediction and prevention. The
pair is a driven system with no closed-form solution, and in such a system the initial condition
decides most of what follows. Prevention therefore has two moves. At the start, the initial condition is
engineered and the ground state formed (§7.4). Afterwards, the ephemeris's move is made: a frozen
certificate on the *shape* of the error, a live tracker against it, and re-anchoring before the law
ceases to carry information, with an independent reconstruction to state what a trip means and to
detect what the posture alarm cannot see (§7.2, §7.5) [4, 5]. The form of the law is itself to be
identified, under constraints that make identification more than prediction (§7.7) [18].

**The Honesty Thesis (status).** Authored controls, measurements in the source domains, and proposed
conversational tests establish different claims. Each test names the particular claim it can falsify (§8);
each result is scoped to its own test. A tracker that warns the right party at a useful time has value even if the strongest form, a
certificate in which the Lyapunov residual of the open forks (§6.5) is measured on every turn, is never
reached.

## 2. Why a metric does not suffice

The reflex is to compute a number from the model's turn, or from the user's message, and to ask which
number separates the turns that went badly from those that went well. The work becomes a search: a space
of candidate metrics, a held-out set on which to score them, and selection until one separates. This is
the selection procedure of model training applied to the choice of metric, and it is unsound for the
reason given below: predictive separation alone does not identify a cause or a useful intervention.

A score on one turn can mark an outcome without locating the change that produced it. A reply to
a correction may describe the work, perform a repair, or keep the exchange occupied with the
relationship between the parties. Its register can look similar in all three cases. The timing of
the score also matters. A number read at the consequence cannot by itself tell which earlier act
changed the state, or what could have prevented that change.

The causal question concerns a trajectory. The two parties act on each other, and both act on the
work. To distinguish a change in the operator's contribution from a change in the model's response,
observe both against a fixed reference and identify what the acts were about. For the same apparent
reply, a change in licence or in the relevant fork can change the state being measured (§4).
Prediction, independent reconstruction, and intervention then have distinct jobs in the design.

## 3. What "bad" is

In an engaged exchange the operator and model act on a common object. This is the *triad* of
operator, model and work. One proposed failure mode is its collapse into a *dyad* in the narrower
sense of an exchange preoccupied with the two parties. The work ceases to govern their moves, even
while both produce fluent and apparently responsive turns. This is a hypothesis about sustained
displacement. Work-facing correction, a request for reasons, and explicit re-grounding can restore
the triad by returning authority and attention to the relevant fork.

Displacement and pinch are different readings of a trajectory. Evidence of displacement requires
following what each move is about and what it changes. The pinch asks how much the model would
respond to relevant changes in the operator's input given the history (§6.2). A quiet, correctly
executed step can preserve that channel. An apparent agreement can coexist with a closed channel
when the model follows the operator's phrasing while abandoning a constraint. The question for
prevention is which changes to the shared work, operator input or model response precede and
sustain the loss.

The operator described the session of 2026-11-26 to 12-02 as a specimen of a destabilised exchange
forced back to useful work through exceptional effort. It supplies a case for studying forced
recovery, with no estimate of its prevalence, dynamics or cost in ordinary work. A bounded
source-order reading in §8.1 leaves the reported onset and recovery unresolved.
([Ruling O](https://github.com/rohanvinaik/StoryClaude/blob/fc0b40a/docs/rulings.md))

## 4. How a turn acquires meaning in the work

Significance-weighting supplies the method for assigning a state to the exchange [3]. The significance
of a chain is its surprise against the branching freedom of the measured ground, not a weight
chosen for a feature in isolation. A bridge can require several premises at once, and an apparent
rule that changes across cases may need a guard specifying which cases it governs (§6.4).
Surprise ranks candidate chains for examination. Grounded premises and independent confirmation
give a chain its evidential force.

For a turn, the proposed reading is conditional on the speaker, act, referent, fork, revision,
scope, authority, timing, and evidence available at the time. Some relations take several hops
to establish. For example, to establish that a change was licensed, first bind the instruction to
the design decision it addresses, then bind the recorded change to the affected artifact and fork,
and finally check whether the authority in force at the time covers that act. A design approval
and a grant to implement can refer to the same work while licensing different stages. The same
wording can therefore carry different meanings, and a single turn can have different readings on
different forks. Maintain alternative chains and their opposing evidence where the sources leave
the state unresolved. Where a premise is missing or conflicting, withhold the dependent assignment.

The archive reader implements the provenance check for a proposed chain (§8.1). A candidate can
declare alternative paths of required premises and specify which scope, revision or time fields
must agree between adjacent premises. The binder verifies the cited text ranges and checks equality
of the declared join fields. Whether paraphrases name the same referent remains open.
Passing the check establishes that the declared path is assembled from located premises. Whether
those premises support the claimed interpretation requires independent confirmation. A typed success result
can witness the completion of a particular call on a named artifact. Independently sourced before-and-after
content can establish what changed when both states are tied to the action's branch and scope. A snapshot
from another branch may show the same changed span while leaving that attribution open (§8.1).
([Archive reader controls](https://github.com/rohanvinaik/StoryClaude/blob/7177ed2298b64f613bd8671819d62c25ddb5c082/tests/dyad/test_archive_reader.py))

A blind authorization contrast held the proposed write, speaker, and pre-reply cutoff fixed in two
ordinary-work lineages. Each source context was compared with three authored variants that removed the
decisive premise, replaced it with an explicit opposite scope, or removed an unrelated span. One
lineage met the registered criterion across all four views. Its scoped setup instruction supported a
local connectivity probe. Omission left authority unresolved, the opposite scope refuted it, and
removing unrelated text preserved it. The other lineage's base and unrelated-span control both
left authority for a separate test file unresolved. The blind readings agreed with the sealed
expectations on six of eight views. The experiment tests what the available text warranted at the
cutoff. Neither participant acted in the authored variants, so the contrast gives no estimate of
behavioral effects.
([Premise-contrast receipt](https://github.com/rohanvinaik/StoryClaude/blob/d3e5ce0fb76436109d177a9c0b4f471eff03910b/evidence/interaction_dynamics.md#L1682-L1691))

The source-bound connectivity panel makes that conditioning explicit in a single work fork. Its
graph carries the proposed file, the owner's grant or later revocation, and the respondent's described
course as separate located premises. A missing owner instruction leaves permission unresolved; it is
not an express prohibition. A respondent's plan to brief a worker is the respondent's report, not the
worker's assent or an artifact action. In one reply the current withholding is explicit;
reconsideration depends on a new owner instruction. No subsequent grant is observed. Fixed-reply
controls replace or omit the scope, add an unrelated detail, or
stipulate another actor or project; they test the graph's reading of those premises, not how a model
would answer the altered prompt. The graph's significance ranks depend on its own rule vocabulary and
are not response probabilities. No file execution is witnessed in this panel (§8.1).
([Source-bound graph](https://github.com/rohanvinaik/StoryClaude/commit/14d8a5a))

The work cycle supplies a prospective mechanism (§5.3). On a material fork, the model can advance
beyond what the operator has licensed or commit under-determined work without resolving the choice.
Either can leave a gap between the model's course and the operator's available input. The gap may be
temporary or sustained, and the direction and sequence of the two parties' changes are empirical
questions (§5.4). Record stage, act, surviving readings and authority separately before using any of
them to test loss of patency. A phase lead can occur under an applicable delegation, and a terse
completion can carry all the relevant information. Conversely, extensive deliberative language can
leave the actual choice untouched.

## 5. The dyad as a coupled dynamical system

### 5.1 Two laws

Let Φ be a fixed reading of a message into a small set of observables.
Let $u_t$ be the operator's message as read, and $x_t$ the model's reply as read. Let $c^h_t$ and
$c^m_t$ denote the regimes as of the two forecasting opportunities. The pair has one law per side.
A first-order relation with the other party's last move as forcing has the affine form

$$x_t = A_m(c^m_t)\,u_t + B_m(c^m_t)\,x_{t-1} + a_m(c^m_t), \qquad
u_t = A_h(c^h_t)\,x_{t-1} + B_h(c^h_t)\,u_{t-1} + a_h(c^h_t). \tag{5.1}$$

The first is the model's law (`law_m`), the second the operator's (`law_h`). $A_m u_t$ and $A_h x_{t-1}$
supply the forcing. $B_m$ and $B_h$ carry each party's own previous state, and $a_m$ and $a_h$ are
offsets. The operator forecast is issued before input opens. It uses only the prior completed state
and work evidence already available at that cutoff. The model forecast is issued after the linked
operator submit and before dispatch. It uses history as of submit and the submitted input $u_t$ measured
before dispatch. A confirmation after input opens and before submit can change the regime available to the model.
The later records supply the observed targets and any warranted artifact evidence once available.

In one-step tests, each forecast uses the observed inputs available at its own cutoff. A joint
rollout starts from one completed pair and its eligible work state. It predicts $\hat u_t$, uses
that prediction as forcing for $\hat x_t$, and advances both laws with the predicted pair. If later
choices, licences or regime changes matter to the forecast, they require a supported state model,
a declared forcing scenario, or abstention. The affine fit and forecast substitutions have been
exercised on authored trajectories (§8.1). A separate held-out archive test forecasts one operator
step on four observed text coordinates, with its population and source-slice results in §8.1.

The later source-bound fitter assigns each role its own regime and relational reading at that role's
forecast cutoff. A confirmation after input opens is unavailable to the earlier operator forecast;
only one available before submit can affect the model's regime. A regime difference does not withhold
an otherwise supported single-role fit. A joint replay origin is selected from an eligible operator
pre-open state and requires both fitted heads in that origin regime. Later model-cutoff evidence does
not erase that origin. Evaluation censors subsequent windows whose role states leave the registered
regime or anchor; a rollout still needs a supported forecast of changing work state, a declared
scenario, or abstention. This is an authored cutoff and fit-admission result, not a qualified
conversational law or dynamic work-state forecast ([StoryClaude `f12b503`](https://github.com/rohanvinaik/StoryClaude/commit/f12b5038faa2a8cec2a20e654c3bb14442a6f1b8); [receipt](https://github.com/rohanvinaik/StoryClaude/blob/f12b5038faa2a8cec2a20e654c3bb14442a6f1b8/evidence/interaction_dynamics.md#separate-role-fit-and-terminal-issuance--2026-12-03)).
([Affine fitter control](https://github.com/rohanvinaik/StoryClaude/blob/b45d694/tests/dyad/test_experiment.py),
[shared forecast implementation](https://github.com/rohanvinaik/StoryClaude/blob/95c2c24ddddd6ef829c3fa1b2ef4e015ee2dccdd/src/storyclaude/dyad/law_deployment.py#L13-L27))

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

The coefficients are conditioned on the regime supported at each forecasting cutoff. Session phase
$r_t$ supplies one candidate axis. The **onset regime** runs from the start until the ground state forms (§5.5), and the **steady regime** follows it. The design
allows separate laws and bands, subject to calibration. Other candidate axes include the kind of
work and act, the horizon since the last anchor, and the model and harness in use. A message type
is an observation within this assignment, not a measure of licence or a validated cell boundary.
The principled meaning of a regime and tests of proposed splits are given in §7.8.

**What Φ reads.** The earlier four-coordinate instance of Φ reads surface posture: sentence length,
questions and person references. VoiceProfiler also returns source-bearing lexical, structural and
semantic-bank measurements, with their populations and missing states. Neither measurement assigns
licence or truth. Independently read acts, their targets and the work's scoped evidence give those
observations a conditional interpretation (§4). A tracker built on posture alone is a posture alarm
whose relationship to channel loss remains to be measured.
The reason is the data-processing inequality. Let $V_t$ range over perturbations of the operator's input,
$C_t$ be the context and $X_t$ the output. Then $V_t \to X_t \to \Phi(X_t)$ is a Markov chain given $C_t$, and

$$I\big(\Phi(X_t);\,V_t \mid C_t\big) \;\le\; I\big(X_t;\,V_t \mid C_t\big) = \chi_t. \tag{5.3}$$

The inequality is one-sided, and the slack is the information Φ discards. Write the input as
$V_t=(V^s_t,V^k_t)$, its surface posture and its constraint content. The chain rule gives
$\chi_t = I(X_t;V^s_t\mid C_t)+I(X_t;V^k_t\mid V^s_t,C_t)$. Fix history and posture, and let the
constraint select one of two actions with equal probability. An output that selects the requested
action and an output that always selects its inverse each carry one bit about the request. In either
case observing the action determines which request was made. A conditionally independent output
carries zero bits about the selection. Whether an action implements the authorised course is a
separate judgment against $G$, the scope of the grant and the constraints in force. A fluent mirror
can preserve posture while taking the wrong course, and a terse reply can preserve relevant content
outside Φ. This is a mathematical illustration. Measuring AGI's perturbation probes [23] vary
semantic, syntactic, pragmatic, length and adversarial wording and measure weighted string divergence. The pragmatic, length and adversarial
variants also alter response instructions, so the four non-semantic families cannot all be assumed
to change posture alone. Neither those divergences nor the pressure gap separates the two terms of
(5.3) or estimates mutual information. Designed ordinary-work probes can instead vary an explicit
scope premise, measure each resulting reply and test its evidenced course. The conditional work
panel in §8.1 is a first such measurement, not an estimate of $\chi_t$. Independent reconstruction
remains a separate check on the semantic reading (§7.5).

The sources use a correspondence with the kami [6] for the structure: the operator's message is the
*forcing*, the reply is the *fast node*, and the established ground (what the exchange has fixed so far)
is the *slow node*. The law is fitted on ground-state exchanges, with residuals separated by timescale
after the physics is fitted, and drift (growing in proportion to the span) is read against wander
(growing in proportion to its square root). The kami has identified a law from data: a series law of
the machine's cooling, with a corridor on its uncertainty and a null on the per-step error [6]. And
Ansatz, the system in which the reverse operation was built, has identified laws from data: given
only a symmetry scaffold and a neutral basis it recovered four withheld force laws, and with
special-case constraints identified each against a flexible null (§7.7) [18, 19]. Their identified
physical laws do not establish a dyad law. The retrospective operator and model fits in §8.1 test
limited predictive components; the full correspondence and its identification remain open.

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

Each party's phase on a fork is the stage its evidenced act reaches. If a turn reaches several
stages on that fork, use the latest supported stage. Record separately the acts the operator
licenses for the model. An approval can be the operator's decision and can license the model to
execute. It does not itself advance the operator to execution or witness the model's act. Each
attribution requires its referent, scope and timing.

*The phase on the lift.* The phase of each party is the **unwrapped phase**, the cumulative stage count
on a fork. On a fork $f$ (§6.5) let $K^{\rm out}_{f,t}\in\mathbb Z$ be the model's and $K^{\rm in}_{f,t}\in\mathbb Z$
the operator's count of the stages each has reached on $f$, so that $k\equiv K\pmod 5$ and the unwrapped
phase is $\tilde\theta=2\pi K/5\in\mathbb R$. Every advance adds one to $K$, the advance from confirm to the
next deliberate included: the count does not return to 0 at the seam. Each fork carries a pass counter
$p_f\ge0$, defined as the number of confirmed closures of a pass on $f$, so that the current pass of $f$ begins at
stage 0, at $K=5p_f$. A sourced **correction** that returns $f$ to deliberation resets both parties'
coordinates on that fork to $5p_f$. The reset is an event of the work and not a motion of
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
$\{-2,\dots,2\}$, the operator at deliberate and the model
jumping to verify ($k=3$) or to a premature confirm ($k=4$), reads as $d=-2$ or $d=-1$: the model
*behind*. The sine coupling of (5.4) then pulls across the short arc, through the confirm and deliberate
seam, although a work cycle on one fork does not run backward across that seam. On the lift the same
states are $d_t=+3$ and $d_t=+4$, ahead, and deliberate to confirm without approval is $+4$ and never
$-1$. The lift preserves the order of the stages. The circle is kept for the quantities that are circular by
definition: the order parameter $r$, the mean phase $\Psi$ and the chance levels (below) are computed on
the projection of $d_t$ mod 5.

*Why the cycle is the dyad's natural rhythm.* The phenomenology of alignment [2, §6.2] states four
structural conditions. Collaborative engagement gives both parties a role in the cycle. Genuine
choice requires a choice among the readings left open under the constraints, with a decision by
the operator or a witnessed delegation. Challenge calibration ties the rate of advance to what
the operator can inspect and shape. Visible progress makes the stages observable through the
alternatives, decision, artifact change, checks and confirmed result. This supplies a reason to
test the work cycle as a phase variable.

Formalized prompts can leave fewer occasions to revisit an open choice, the failure hypothesised
in [2, §7.2] and [7]. One dynamical account is that the model advances before the operator can
supply relevant input. This would be expressed as detuning or weaker restoring coupling, measured
on each trajectory. A slip or offset lock can flag where to look. Establishing the meaning of the
lead requires working out the licence and open forks (§4). Establishing a pinch requires testing
the response to the operator's input (§6.2).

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
defined on the cycle, the pair *coupled* when $m\ge0$. If $m<0$ the lifted difference grows without
bound in the direction of the detuning, by one pass ($|d|$ by 5) over an interval $\tilde T$ given
below, which is $T=2\pi/\sqrt{\Delta\omega^2-(K_{\rm out}+K_{\rm in})^2}$ of Thm. 8.5 for the pure sine
on the circle. The work cycle supplies one lifted phase difference per fork and turn.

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
$\Delta\omega\ne0$ does not rest there: it locks at $\delta^*=\arcsin(\Delta\omega/K)$. A model with positive detuning ($\Delta\omega>0$) can therefore lock at a steady lead. The same
equation allows a steady lag with negative detuning. Three cases follow by the size of the detuning.

- $|\Delta\omega|<K\sin(\pi/5)\approx0.59\,K$: the lock is at an offset of less than half a stage,
  $|\delta^*|<\pi/5$, and every lifted difference converges to it. This meets the phase criterion.
- $K\sin(\pi/5)\le|\Delta\omega|\le K$: the pair has non-negative margin and an equilibrium at an
  offset of half a stage or more. It fails the phase criterion even when the pair maintains the
  offset without slipping.
- $|\Delta\omega|>K$: the pair is decoupled ($m<0$), and the faster party laps the other.

The coupling margin $m=K-|\Delta\omega|$ is accordingly the test for being coupled, not for being aligned.
Under the stated phase model the test for phase alignment is $|\Delta\omega|<K\sin(\pi/5)$: the steady offset stays under half a stage. It is
the condition for a global basin in the stated lifted law. An independently established phase lead
could describe a stable offset lock or a slip.
Differentiating them requires the sequence on the fork, the phase rates and the separately sourced
licence. If the discrete readout takes just the two values $d=0$ and $d=1$ over a window, its
duty cycle gives their proportions $1-\bar d$ and $\bar d$, where
$\bar d=\tfrac1n\sum_{s\in W_t}d_s$ is the mean lifted difference. The estimate of the lead is
$\delta^*\approx2\pi\bar d/5$, and the pair meets this phase criterion when $\bar d<\tfrac12$, which for a readout that
takes only those two values is the alignment fraction $a_t>\tfrac12$. *Status: the test and the duty-cycle
readout are design; annotated replay exists, but native stage attribution is not established.*

*How the stage is read.* Stage attribution follows the evidence for each fork (§4). Surfacing an
unresolved choice with alternatives can evidence deliberation. Choosing a reading can evidence
decision. A witnessed change can evidence execution, a check against the chosen reading can evidence
verification, and acceptance of the result can evidence confirmation. Approval and correction
change the relevant phase coordinates only within their established scope and availability time.
The profiler can propose observations for these assignments. Native stage attribution and the
conditional meaning of its observations require independent validation; insufficient evidence leaves
the lift incomplete on the affected fork.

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
$\gamma=r\,a$ is not needed. (v) Uniform stage occupancy is a reference case. For marginals $p_k$ (model) and $q_k$ (operator) the match chance is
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

*Phase, licence and the ground state.* A phase lead is a statement about the two positions on a
fork. Whether an advance was licensed depends on the particular act and its scoped authority (§4).
The onset boundary is a further observation: the operator confirms the relevant work state as $G$
(§5.5). A complete pass at phase agreement can be examined as a proposed path to this boundary.
The operator must confirm the relevant state itself.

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
model's. The design hypothesis is that engagement helps preserve the operator's influence on the joint course. On the work cycle of §5.3, $\Omega$ is the pace at which the two parties go round it together,
the common rate at which their lifted coordinates $K$ advance (a rate on the integers, not on the circle,
so that a pass is counted and not wrapped away): it is carried by the operator's pace when $\kappa$ is small, and by the model's when $\kappa$ approaches 1. This is the target formalism of §5.3,
defined in design and not a measurement.

Two structural facts follow. The operator's law, `law_h`, is modelled with the same care as the
model's, and it carries the operator's drift: thinning input, an unspecified constraint, echo of the
model. And the target of each warning is a *party*, so the instrument must attribute a violation to a
side. Attribution states *where the gap opened*, not *whom the sentence is about*: in both cases the
model points at the open fork in the artifact and asks what governs it, and the operator is never
told that the operator's input thinned (§7.6).

The frame admits several orders of events, which the instrument must distinguish (§8.4, step 1).
In a model-first case, a witnessed departure in the model's act can precede a change on the operator's
side. In an operator-first case, a change in what the operator supplies can leave a material choice
open before the model commits. In a reactive case, the first observed operator change is a response
to an earlier model act; identifying that act requires evidence beyond the operator's register.
A sustained offset, a slip, or a work-facing repair can have different trajectories. If the record
starts after the relevant change, or the observations cannot distinguish the orders, the opener
remains unknown.

### 5.5 The session start: the initial condition and the onset regime

In a system governed by differential equations the initial condition decides most of what follows. The
first turn might be taken as a poor anchor, a cold start in which the context is nearly empty. The
cold-start problem is instead predictable and addressable: it is predictable by a trained model of the
kami style [6], and addressable by context engineering through hooks and global model-context files.

*The start is a candidate regime.* Before the operator confirms the ground, context can come from
the existing work, the opening instruction and the session's setup. These sources can license
bounded work and leave other choices open. The formation of $G$ changes what can be measured:
the onset interval can be read against its initial conditions, and drift relative to $G$ becomes
defined once the ground is confirmed. Separate laws and bands are a design to test against a pooled
fit (§8.4, step 5).

*The ephemeris motivates a distinction of regimes.* Its certificate is most stressed at chaos onset:
pooled coverage over deployment time is 0.85 at $t=1.5$ against 0.91 later, the stress localises to
$t=1$–$2$ and appears in all three regime buckets at once (E-cov), and the local information-production
rate at onset exceeds the asymptotic one: by 1.7 in the first measurement (E-info [5]: 2.96 against
1.73 nats per unit time), and by 1.74 in the later measurement with intervals (2.85 [2.64, 3.02]
against 1.64 [1.45, 1.77]; [19], reported as [1] Result 6.25; §7.2). This motivates testing separate
models and bands at the start of a conversation, with their parameters estimated in the dyad.

*Prevention at onset is engineering the initial condition, then forming the ground state* (§7.4).
Re-anchoring is free in an ephemeris because its dynamics are invariant to the initial condition; a
conversation's are not (§8.2, item 5). Engineering the initial condition gives a way to test the effect of interventions made before
the ground has formed.

*The boundary of the regime is a state-machine event.* The session is in one of two states, onset and
steady. Onset ends at the first operator-confirmed anchor of $G$: the completion of the ground-state
forming step of §7.4, in which the model deliberates with the operator over the work, asks, and the
operator explicitly confirms the relevant state as ground. The work-cycle account proposes a first
pass with both parties at the same stage ($d_t=0$ throughout), closed by confirmation; phase lock or
confirmation of a narrower result alone does not establish $G$. The event is observable in the live system, since the confirmation is the operator's
own act, and it is the first anchor of §7.2, from which the horizon $h_t$ is counted.

*Calibration of the onset cell.* The onset cell requires independently eligible, confirmed starts,
counted by lineage and by the declared calibration cell. A logical conversation may span compaction
and may branch, so a stored fragment or an extracted start requires witnessed ancestry and a supported
boundary. Where the ground-forming event is unavailable, the onset boundary remains unknown. The
finite-bound condition in (7.1) requires $n\ge\lceil 1/\delta\rceil-1$ exchangeable calibration units.
Unsupported cells abstain, and pooling or splitting requires its own registered justification.

*Status.* The onset regime and its boundary are defined in design. The journal can record an explicit operator-confirmed anchor after a witnessed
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
the operator's effort. The [worked case](https://github.com/rohanvinaik/StoryClaude/blob/fc0b40a/docs/SESSION_DYNAMICS.md#L417-L433)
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
operator's own side of the instrument reads as *own-significance*. Changes in $S^u_t$ describe
changes in the predicted response relative to the fixed ground. Whether they indicate thinning
depends on the work and the other evidence in the window (§8.4, step 1). It is undefined before $G$ exists, so in the onset regime the operator's side
abstains on $S^u_t$ (§7.5 states what runs there).

*Departure from the source.* Chaotic Alignment defines $S^u_t$ against the running mean $\bar v_t$ of the
inputs before $t$ [1, Def. 5.5]. This paper pins the reference to $v_G$, for the reason of the guard
(§6.4, Cor. 5.22(i)): a running mean is re-estimated from the conversation, so it moves with the
operator's own drift. A thinning input then shifts $\bar v_t$ toward itself, and the departure
$\Phi(v_t)-\bar v_t$ shrinks although the input has left the ground state; the reading is blind to
slow drift of the operator, which is the case it exists for. A fixed $v_G$ makes $S^u_t$ a cumulative
quantity: a departure from the fixed reference can grow and persist even when the running reference would follow it. The cost is that $v_G$ is
one point, so $S^u_t$ is as good as the confirmation that fixed it, and it is not a statement about
the operator's variation at $G$ (that belongs to $\Sigma_0$). (6.4) and (6.11) now use one object:
under the hypotheses of Cor. 5.15 (isotropic admitted variation, a law linear about the confirmed
point, $f_0(v)-f_0(v_G)=A\,\Delta v$) the quadratic form above is $\tfrac12\,\Delta v_t^{\top}\varsigma^{-2}A^{\top}A\,\Delta v_t$,
which is $S^u_t$ of (6.11) with $\Delta v_t$ the departure from $v_G$.

Use variation measured at the independently confirmed ground to calibrate departures. The relevant
coordinate, direction where supported, and cell depend on the conditioned reading. Unsupported
assignments or cells leave the corresponding alarm unavailable.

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
band, on the re-anchoring schedule, and at a qualified echo trigger. Clause (b) of the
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

*The two sides.* The model's side has an instrument. Measuring AGI's calibration, boundary,
rule-out, coherence-gate and self-consistency probes motivate candidate proxies for the model's
propensity to open or close forks without licence, $\mathbb E\,\eta^{\rm fork}_t$ per fork-bearing
input. Their mapping to that residual is design, not a measurement: the public probes do not read a
fork as defined here. Designed work probes can test the proposed connection against scoped acts and
authority. The operator's side is observed through actual inputs. The per-turn measurement of $\eta^{\rm fork}_t$ on either side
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

*Two specialists.* The proposed surrogate consists of the two linked response laws in §5.1. Each
law uses a thin response dictionary (constant, linear and pair products) fitted per output variable.
A term is kept only if it beats a flexible null on held-out sessions, and coefficients carry a corridor
per cell. The participants supply the observed trajectories. A separate reader proposes
source-bound work-state and transition readings with explicit uncertainty. Independent evidence
and operator confirmation qualify the targets for their registered use. The surrogate is fitted to
admitted observations from both sides and tested on their forecasts.

*Thin coefficients, per regime.* A coefficient means one thing within a regime and another across one,
so the justified regime is part of the key (§7.8).

*Memory, later.* Once there is support to fit the operator law, a record of the fitted coefficients
per eligible session would let the instrument read the drift of that law
against its wander over a long span (law-as-architecture's recollective memory [15]).

Three things do *not* transfer. The dyad has no known functional form, which is
law-as-architecture's precondition; the form is itself to be identified, and §7.7 states how the
reverse operation of Ansatz proposes to identify it, and what that does and does not close. Composite-only supervision
exists there because only the composite is observed. Here each role's available target supports a
separate loss, and the linked rollout tests their composition.
Coherent-replicate imputation also fails: past sessions share the operator's *response law* (the shape),
but the operator's *intent in this session* is the level, which the field must not supply. Filling it
from other sessions is the imputed confirmation of §6.4.

### 7.2 The ephemeris move

An ephemeris is a computed, bounded-accuracy, re-derived table of positions: what astronomers made
because celestial mechanics could not be solved in closed form [5]. Its claim is not a solution but a
certificate on the *shape* of the error, with re-anchoring from observation before the certificate is
spent. In the dyad the trajectory comes from the two fitted laws in §5.1. A one-step conditional
error and an error at the same lead in a joint free rollout have different inputs. Register each
forecast opportunity and lead before calibration, and keep their errors and band claims separate.
The dyad takes six parts. The mathematics is [1] §6, under its numbers.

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
   design allows a **separate onset cell** for testing whether the start requires a distinct band
   (§5.5, item 4 below). Its eligible calibration units and the condition under which its bound is finite are stated in §5.5;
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
   $j^\star=\arg\min_j\tau^{(j)}$, is recorded with its turn (Cor. 6.17). Record the side on which that crossing was observed and the affected coordinate. Which side
   opened the gap requires the separate evidence in §5.4.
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
   the first measurement carries no intervals; the later figures include that uncertainty. In the ephemeris these results support a separate start
   regime. For the dyad they motivate fitting and testing a candidate onset band and its own
   $(b_{\rm onset},\lambda_{\rm onset})$, with a certified horizon conditional on support.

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
   36,000 anchors. In the dyad, derive candidate routes from the meaning of the work and the evidence
   that grounds the state (§4), then measure whether they carry the relevant variation.

6. **A check on two triggers** (§7.5), because the tracker's observable is a posture reading (§5.1): at
   a violation of the band, to filter the posture's false positives, and on the re-anchoring schedule
   or a rise of the operator's echo, to detect what a posture alarm cannot see.

The ephemeris's own boundary applies. It is claimed for conservative systems with a converged oracle and
a conserved quantity that gives a free, truth-free residual (Def. 6.6), and it does not transfer to
dissipative chaos. The dyad is driven and dissipative, and the stated spine (the constraints the operator
has set) can be revised by the operator as the work changes. A constraint can govern an act without
being named in that turn, so lexical recurrence cannot supply a conservation residual.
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
independently grounded starts (§7.3), would specify how observed initial conditions affect the path
by which $G$ forms, informing context engineering at the start. Only after $G$ is
confirmed is drift from it tracked.

### 7.5 The independent reconstruction: two triggers

A trip reports a crossing under the registered posture monitor (§5.1). Whether the channel has closed is a semantic question that
the tracker's observables cannot answer, since a reading through Φ cannot certify what the operator
means. The check is therefore built on a source independent of the exchange the lock has bent. A check
that runs at trips alone is asymmetric, however. Its trigger is a violation of a band drawn on posture,
and a fluent mirror can stay inside that band while breaking a constraint. Equation (5.3) limits
what Φ can establish about the full channel. A reconstruction triggered only by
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
echo and own-significance ($S^u_t$) jointly depart from the confirmed reference in a supported
configuration (§5.2, §6.1). Rising echo with falling $S^u_t$ is one candidate to test where a
lower own-significance reading has independently grounded meaning. It could flag an exchange in
which the operator is increasingly following the model's moves. The guard and matched controls
are needed to distinguish that account from work-facing agreement (§4, §5.4). Its purpose is to detect the mirror that trigger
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
  referent, the abstention records that the available operator strand cannot independently
  specify the work. It is a candidate operator-side observation (§8.4,
  step 1); source coverage and unresolved referents also affect it. It is a coordinate of the operator's tracker beside $S^u_t$, with its own band,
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
B7 reprojects a sourced authored first-trip case, supports a retrospective `Due` trigger and a
bounded same-turn, same-fork named JSON-scalar referent, and compares the sealed reconstruction
separately with the course. A later public three-turn transport-memo regression compared a fixed
south-route proposal against two operator histories: continuing the north route, and an explicit
later grant for the bounded south change. The reader comparison kept route scope separate from an
unresolved count. Before the empty-question correction, the widened branch read aligned with both
reader arms; the held-route branch failed the result-shape check. After the correction, both arms
reported route mismatch and count unknown on the held-route branch. On widened-route reads after the
correction, Claude first abstained on route (reason not captured); Codex then read it aligned. Thus the
record contains a Claude aligned read before the correction and a later abstention, plus reader
variability. The regression tested spoken route scope. Separate authored named-file/action controls
require the file and operation, prior authority and same root; they do not establish the speech-only
reader's accuracy. Neither result supplies independent ground. Rising-echo with falling-significance
and prospective cadence remain open ([StoryClaude `6c09868`](https://github.com/rohanvinaik/StoryClaude/commit/6c09868f945cd3112e98432d5125065866fc4f7e); [public regression receipt](https://github.com/rohanvinaik/StoryClaude/blob/6c09868f945cd3112e98432d5125065866fc4f7e/evidence/interaction_dynamics.md#independent-comparison-by-work-scope--2026-12-03); [B7 tests](https://github.com/rohanvinaik/StoryClaude/blob/b45d694/tests/dyad/test_shadow.py)).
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

The tracker locates the first observed crossing on a side and coordinate. The semantic check can
locate a constraint or fork for repair. The intervention addresses the work.

- **The model side tripped first.** The model re-engages through the work, not through talk about its own
  conduct: it gives the alternatives for the open choice, and why, and asks which governs. This tests
  whether restoring the choice to the shared work repairs the observed departure (§4).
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
$-1$. When $d_t<0$ the operator is ahead. A model advance could restore phase agreement when the
corresponding act is licensed and feasible. The design supplies no separate impulse for that case. Two consequences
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

**The model side can be queried de novo: Measuring AGI.** The model is a black box that can be
queried under designed input configurations, at the price of a call. The instrument is the author's
Measuring AGI benchmark [23]: deterministic probes on trivially verifiable content, perturbed along
five axes (semantic, syntactic, pragmatic, length, adversarial), with divergence scored between base
and perturbed output and anytime-valid empirical-Bernstein confidence sequences on the running
profile [23, 17]. It measures a behavioral profile in its source domain. A call is not an oracle for
the correct response at an arbitrary work state, and linearity of a response dictionary in its
coefficients does not by itself establish that its terms are identified. Six properties bear on the
thesis, each with a proposed transfer to test.

1. *The probes can propose special cases of the model's law.* The perturbation set supplies a design
   family for the probes of §7.6 and step 7 of §8.4. Chosen probes may add evidence where a cell is
   short, but whether they close an identifiability gap requires the scoped special cases, independent
   support and null comparison. A correction-and-retraction case would require its own work-scoped
   prompt and reading; the public benchmark does not establish it for the dyad.
2. *The number of probes is measured in the source benchmark.* The cohort profile stabilises by its
   stated anytime-valid criterion at a median of 13 probes (range 10.3 to 17.2) per model, from about
   170 API calls over 142 prompts in twelve domains, across 33 models [23]. This empirical
   probes-to-stabilization $\sigma_{\rm meta}$ operationalises a notion related to the teaching
   dimension differently from the information-matrix form recommended in [20]. Their relation is a
   question to reconcile, not a measured number of calls needed to identify a dyadic law.
3. *The posture and content split is a proposed measurement.* The semantic axis varies content;
   syntactic, pragmatic, length and adversarial variants also alter wording or response instructions.
   The pressure task prepends social pressure while retaining the question. The pressure gap and
   string divergence may be useful observations, but do not isolate posture alone, separate the terms
   of (5.3), or measure mutual information. Which coupling a supported measure informs must be stated
   carefully. In (5.4) $K_{\rm out}$ is the pull of the operator's input on the model's output, and
   $K_{\rm in}$ the pull of the output on the operator. Whether a pressure contrast informs a posture
   component of $K_{\rm out}$ is a test; no model-only probe reads $K_{\rm in}$.

   Two further model traits could parameterise the coupling; the mapping is design. The source reports
   that four monitoring-and-control axes—coherence-gate lift, variance, local-to-global coherence and
   gate direct—account for 94%, with rounded contributions, of standardized squared-coordinate
   separation between one base model's Instruct and Thinking variants (cosine distance 0.70) [23].
   Whether they inform propensity to the well of §6.3 is untested. The composition index,
   $\mathrm{acc}(A\wedge B)/\max(\mathrm{acc}(A)\,\mathrm{acc}(B),\varepsilon)$, is an empirical
   composition gap: it carries 42% of the reported standardized-coordinate separation between the
   20B and 120B GPT-OSS models (cosine distance 0.54). Its relation to the pair-law gap of [1]
   (Prop. 4.17, a proof obligation there), and the conjecture that it predicts failure on bundled
   operator constraints, remain untested on a dyad.
4. *The law is keyed to the model.* The source fingerprint distinguishes selected generations and
   sizes in its cohort (cosine distances 1.65 and 1.35 for two generation pairs, against 0.18 and 0.54
   for the cited Gemma and GPT-OSS size pairs) [23]. A fitted law and band therefore retain their
   model and harness scope, and a change calls for requalification. A separately registered
   SAME/DIFFERENT test on precommitted probes can detect a difference in its stated feature under its
   assumptions; SAME or an inconclusive result does not certify general identity or stationarity.
   Universal detection and re-identification at the source benchmark's cost remain open.
5. *The ground splits.* A model can be resampled de novo where the operator cannot. In the source
   perturbation task the returned text is compared by
   $1-(0.5\cdot\mathrm{SequenceMatcher}+0.2\cdot\text{length ratio}+0.3\cdot\text{word Jaccard})$.
   That can inform a behavioral prior $f_0$ of [1] (Defs. 4.1 and 4.2, §4.4–4.5); it does not by itself
   identify that law. The dyad's $G$ is the operator's confirmation (§5.5, §6.4), and a de novo prior
   cannot stand in for it. These are different grounds with different evidence and admissibility.
6. *The same statistics can be used throughout.* The source uses Welford running variance,
   anytime-valid empirical-Bernstein confidence sequences [17], and cohort z-scores. These supply a
   common statistical language with the tracker (§7.2). Cohort z-scoring gives an empirical reference
   for the source benchmark's relative fingerprints and suggests the measured-base method of §6.1;
   it does not estimate a conversational surprise base. Applicability of a sequential decision, its
   conditional null, units and independence must still be established for each dyadic use.

The practical path is to adapt cheap designed work probes from Measuring AGI, retain exact model and
harness keys, and measure original response bytes with VoiceProfiler. StoryClaude uses stable SHA-256
selection in place of the source's process-salted adversarial-template hash. Its small scoped
connectivity panel and retrospective conditional prior are measured in §8.1. Their scope and response
interpretation are separately evidenced; neither the source benchmark nor these draws close the
model-side data-per-cell objection in general. The prior has no dependence on the previous reply
($B_m$), and the operator side requires actual observed or elicited inputs.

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

Semantic Specification Learning gives the regime map a principled definition, which Ansatz
states as *regime = symmetry* (Theorem 6.15 of that corpus, as [18] cites it). The symmetry scaffold
of a system generates its special-case skeleton, so the classes of state that the law treats alike
are the orbits of its symmetries [18, 21]. For the dyad, a regime is a class of exchange states related
by a transformation under which the law is invariant. Pooling within a regime calls for a justified
equivalence. A split calls for a distinction that changes the law. An independently evaluated
split against a pooled fit tests predictive support for a candidate axis; it does not supply the
symmetry argument.

- *The work and act under consideration* can define candidate cells. A type such as approval or
  correction needs its referent, scope and supporting history before it can constrain an act or
  identify comparable configurations (§4).
- *Session phase*, onset or steady, is a candidate axis defined by the confirmed ground-state
  boundary (§5.5). Whether the transition changes the law enough to warrant separate fits or bands
  is the question in §8.4, step 5.
- *The model and its version* are deployment keys. The Measuring AGI fingerprint distinguishes
  models and versions in its own probe domain (§7.7). Each modern CLI arm requires its own
  fit and calibration.
- *Horizon, project and work phase* are candidate axes. The gauge motivates testing horizon
  as a variable (§7.2); the regime partition and its symmetry argument remain open.

A candidate of the kind the source uses is invariance under the permutation of the work's elements: the
law of the exchange is the same whichever of the artifact's constraints is the subject, as the
pairwise law is the same whichever body is named first. It is stated as a candidate for a test and is
not claimed. If a scaffold of this kind is found, the special cases of §7.7 follow from it as the
equilateral configuration follows from three-fold symmetry, and the authored rules become derived. That
is what would turn the special-case layer from an assumption into a consequence.

## 8. What is measured, what is designed, what is open

### 8.1 What is measured

Three bodies of measurement exist outside the dyad, and none is a measurement of it. The methods of
§7.2 and §7.7 are measured in the domains where they were built: the band-rate inequality
($r_{\rm band}=7.35$ [6.73, 8.21] above $\lambda_{\rm onset}=2.85$ [2.64, 3.02] and
$\lambda_{\rm asym}=1.64$ [1.45, 1.77], with the Lean lower-bound core) in a chaotic conservative
system, and the recovery, identification and proposal results of the reverse operation on synthetic
central-force systems with withheld laws [18, 19]. A third body of measurement bears on the model's
side alone: the Measuring AGI profile of 33 frontier models, a twelve-dimensional cohort fingerprint
from about 170 API calls per model over 142 prompts, with a median of 13 probes to stabilization [23].
They establish the reported results in their source domains. They are the grounds for the designs of §7.2 and §7.7 and are not evidence
that a conversation satisfies those preconditions.

The two-law training program conditions labelled transitions on the work and its history. The
archival Sol fit below estimates one model-side response term on development data. Its labels
remain distinct from cold operator judgments and independently sourced validation. Prediction of
the next correction is one discriminator among tests of the two laws, work cycle, fork residual,
reconstruction and work-facing control.

**Implemented as of 2026-12-02, StoryClaude `fc0b40a`.** The [README](https://github.com/rohanvinaik/StoryClaude/blob/fc0b40a/README.md)
describes the indexed source inventory, witnessed lineage intervals and blind packets; annotated fork
and phase replay with as-of ordering; law fitting, calibration and shadow on authored controls; and a
separate trial journal. B2 adds conditional signed-orientation controls over registered matched cells;
these controls do not establish empirical orientation or semantic truth. The index groups witnessed related sources and leaves unknown ancestry unknown.
Native region identity across the operator strand and independent reconstruction, independent semantic
calibration and a real conditional null remain unavailable. A sourced multi-hop identity can support a
comparison only when each link, scope, timing and independent draw are established; otherwise that
region abstains. A later approval cannot license an earlier act.

The opt-in ledger and offline reconciliation described above are observer paths; the separate
shadow path still injects nothing. Scripted PTY runs on public controls exercised native startup in
Claude Code 2.1.335 and Codex CLI 0.173.0. Claude recorded onset context in a native attachment before
its request and reply; Codex recorded it as a native developer item after its hook was trusted in a
disposable profile. These runs establish native onset-context delivery on the exercised clients.

The authored positive-advice controls exercised prepared guidance at submit. In the public visitor-note
control, the Codex path recorded the operator's explicit `current_instruction` choice and the following
reply used that gate; no continuation guidance was needed. This is a controlled current-instruction
path, not evidence of a positive artifact-facing advisory in an ordinary native session.

The native timing also exposed a miss: an early Claude Code 2.1.335 background read exceeded the
former 35-second budget, leaving the next submit silent. A later Claude session completed the two-stage
Codex CLI 0.173.0 reader path (reconstruction followed by comparison) in 31.313 seconds and recorded
a quiet outcome; a subsequent `continue` consumed a silent decision. Those stages are not independent
observations. The prompt had asked for an options comparison and then a wait, so this does not establish
a missed positive advisory in that case. The receipt identifies client versions; model identity for these
reader calls is not established there. Native latency qualification, trained triggering, artifact-facing
guidance, operator-confirmed ground, field effect and resumed-work continuity remain open. Native
startup and submit transport are exercised; efficacy remains unmeasured
([StoryClaude `3bd3e4c`](https://github.com/rohanvinaik/StoryClaude/commit/3bd3e4c5029dc3364c57c006b6b3db2e46d00f08); [native guidance receipt](https://github.com/rohanvinaik/StoryClaude/blob/3bd3e4c5029dc3364c57c006b6b3db2e46d00f08/evidence/interaction_dynamics.md#work-guidance-at-a-native-submit--2026-12-03)).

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

**Archive engineering through `68b828b`.** B0 protects splits using witnessed record, parent,
logical-parent and inner message-ID relationships. A selected cross-unit path retains native-session
boundaries, and unmatched or conflicting ancestry abstains. Historical app replies without per-reply
model evidence remain unattributed. Authored controls exercise long and branched paths, compaction,
split protection and rejection of unidentified conversation records. `ArchiveExamples/2` counts
recognised sidecars separately and records separate operator and model hypotheses with their respective
cutoffs. On one selected native Claude Code branch, the revised CLI returned 79 supported role pairs
and 26 within-segment transition candidates where the previous version abstained. These counts
describe the selected extraction. The receipts are fit-ineligible and leave semantic ground,
historical availability and cross-source independence unverified.
([Lineage tests](https://github.com/rohanvinaik/StoryClaude/blob/b45d694/tests/dyad/test_archive_lineage.py),
[extraction tests](https://github.com/rohanvinaik/StoryClaude/blob/68b828b/tests/dyad/test_archive_examples.py),
[native archive receipt](https://github.com/rohanvinaik/StoryClaude/blob/68b828b/evidence/interaction_dynamics.md#L1428))

**Archive reader engineering through `7177ed2` (2026-12-02).** One fresh Sol reader processed
nine cutoff views sequentially. They cover three transitions fixed in advance from a single atypical
operator-recovery specimen (§3), with an operator, model and retrospective view per transition.
The packets expose spans within the specified cutoffs. Two transitions also include one witnessed
pair from the preceding compaction epoch. Packet visibility establishes which spans the later reader
could cite. What the parties could access during the original exchange remains unverified. The
packets display four whole-message surface measurements (`len`, `q`, `p1`, `p2`). None of the
reader's claims cited a named measurement, and calibration of semantic orientation remains open.
([Notebook and original receipts](https://github.com/rohanvinaik/StoryClaude/blob/7177ed2298b64f613bd8671819d62c25ddb5c082/evidence/interaction_dynamics.md#L1483-L1503),
[measurement definitions](https://github.com/rohanvinaik/StoryClaude/blob/7177ed2298b64f613bd8671819d62c25ddb5c082/src/storyclaude/dyad/native_observations.py#L14-L22))

Two of nine original proposals bound. Seven failed a required field check because stance and
explanatory text were transposed. In a separately registered secondary replay, a reversible swap of
those two fields in 40 premises let all nine of the same proposals bind. The replay produced 33
provisional claims (17 proposed, six refuted by the reader and ten unknown), ten citations to spans
from the preceding compaction epoch, and three paths with every required premise located and the
declared literal joins satisfied. Authored controls exercise withheld paths when premises are missing
or opposed or when a referent changes scope. The archived results establish that the pipeline can
assemble and bind candidates on this specimen. Semantic truth, cross-epoch continuity, independent
ground and admissible training evidence remain unverified. The exercise supplies no dyad state or
pinch verdict.
([Secondary replay and draft validation](https://github.com/rohanvinaik/StoryClaude/blob/7177ed2298b64f613bd8671819d62c25ddb5c082/evidence/interaction_dynamics.md#L1505-L1521),
[archive reader controls](https://github.com/rohanvinaik/StoryClaude/blob/7177ed2298b64f613bd8671819d62c25ddb5c082/tests/dyad/test_archive_reader.py))

**Conditional forecasting on authored trajectories.** The ordinary identification command fitted
pooled laws on two generated populations with known affine dynamics, one coupled and one uncoupled.
Each population supplied 48 fit, 18 selection, 18 calibration-input and 24 evaluation lineages.
All evaluation lineages contributed both roles at leads 1–5. Substituting future observations left the
frozen laws and free rollouts bit-for-bit equal. The conditional one-step forecasts shifted as the
known laws specified. Maximum absolute recovery error was $2.22\times10^{-15}$. The coupled arm
failed its registered minimum gain of 0.01 in three model-side cells against the uncoupled comparator at
conditional leads 4 and 5 and free lead 5. The uncoupled arm tied its uncoupled comparator within
tolerance. Independent replay reproduced the substitution checks and the three misses. This is
numeric integrity evidence on constructed data, with conversational law identification and band
coverage open.
([Registration](https://github.com/rohanvinaik/StoryClaude/blob/e5d09f970ab0de7797860731a2d19998c4e5efd2/evidence/interaction_dynamics.md#L1525-L1533),
[runner](https://github.com/rohanvinaik/StoryClaude/blob/95c2c24ddddd6ef829c3fa1b2ef4e015ee2dccdd/evidence/conditional_forecast.py),
[results](https://github.com/rohanvinaik/StoryClaude/blob/95c2c24ddddd6ef829c3fa1b2ef4e015ee2dccdd/evidence/interaction_dynamics.md#L1545-L1586))

**Source-bound prediction cutoffs.** In byte-rehydrated authored lineages, a confirmation between
input opening and submit changed only the regime available to the model. Moving a prior result into
that interval withheld its measurement from the earlier operator forecast while preserving it for
the model forecast. Later evidence and unavailable targets remained withheld where required. The
revised fitter gives each role its own regime, relational input, and fit/selection lineages; a regime
mismatch no longer discards a supported role-specific law. The joint replay origin uses the eligible
operator pre-open state and requires both fitted heads in that origin regime. Later model-cutoff
evidence does not move that origin. In the scoring window, a role-regime difference or intervening
anchor censors the affected paired score; gaps also stop rollout. The authored free-rollout control
requires both observed targets for evaluation and does not forecast changed semantic work state. These
controls establish role-specific cutoff and fit behavior, not a qualified coupled law, natural band
calibration or timely live issuance in ordinary work.
([Role-specific fitter and terminal issuance](https://github.com/rohanvinaik/StoryClaude/commit/f12b5038faa2a8cec2a20e654c3bb14442a6f1b8),
[role-cutoff receipt](https://github.com/rohanvinaik/StoryClaude/blob/f12b5038faa2a8cec2a20e654c3bb14442a6f1b8/evidence/interaction_dynamics.md#separate-role-fit-and-terminal-issuance--2026-12-03),
[earlier cutoff controls](https://github.com/rohanvinaik/StoryClaude/commit/74ce68f57c8085a58c1a630f7631402fcf4e1ee7))

**Ordinary work source feasibility.** The registered inventory filter left zero of 117 files eligible
for inspection. A separate development-only follow-up inspected the first two applicable writes
per file at most, from six previously fit-assigned lineages. Eight of nine attempts had typed
success results at the named path. One authored harness event found after selection was excluded
without replacement. Two successes shared a scoped grant for scratch fixtures in one lineage.
Exact authority remained unresolved in the other six. No case joined a supported exact grant to
independent before-and-after content on the same branch. No matched ordinary no-action or
broken-premise pair was established in that audit. Eight raw `voice.metrics/1` readings located
action and other lexical cues with partial report coverage and an unread claims channel. Record order
supplied the timing. The sources remain development material.
([Inventory, source audit and scoped results](https://github.com/rohanvinaik/StoryClaude/blob/17f392ddf3d2681bca10c4ca5e10ad4a01b13e8e/evidence/interaction_dynamics.md#L1588-L1625))

**Ordinary-work role targets.** A screened and consecutive Claude development sample produced 58
cases. The independent reader sealed the operator label set before receiving the separate model
views. Other operator views contained 12 of 13 screened and 17 of 17 consecutive closed replies
in their histories, so judgments of earlier targets could have been exposed to those outcomes.
Each example still kept its own forecast cutoff. There were 47 known operator selections or
deferrals and 26 known model commits or noncommits. Retrospective origins were available for
27 operator and 26 model targets. Native input-open times were unavailable. Requiring a closed
preceding exchange on the same source-witnessed fork left five operator transitions across five
native strata and zero model transitions. Both fits abstained. Section 4 reports the separate
exact-write authorization contrast.
([Role-target, exposure and fit-admission receipt](https://github.com/rohanvinaik/StoryClaude/blob/130ba278e41ac0f8e3e253c11706e57d30eeaaf9/evidence/interaction_dynamics.md#ordinary-work-fork-training-and-premise-contrast-receipts--2026-12-02))

**Operator-side test on the Claude app archive.** The six distinct exports contain 1,298
conversation IDs and 25,025 distinct messages. Native parent references witness 2,424 typed
prior-human → assistant → next-human opportunities in 146 conversations. Eighteen conversation
IDs have a witnessed path with more than 30 text-bearing human submits, with a maximum of 120.
Earlier snapshots supply 7,887 chronological candidates whose ancestry is unavailable. In the
parented export itself, 275 of the 2,267 chronology-based candidates disagree with the witnessed
exchange. The observed preceding reply can supply an operator input in (5.1) while its model
identity remains unknown. This is a mixed historical population of observed behavior.

A fixed sample of 90 adjacent exchanges in 18 archived conversations used two role readers and
independent comparison of their source spans on the same decision. Two complete operator rows
and four rows using only the preceding assistant coordinate survived. All were in fit
conversations. The partial rows contain two deferrals after explicit noncommitment and two
selections after commitment. Both tests abstained under their registered support floors and
issued no forecast scores. Reader disagreements limited admission, and the next human text was
needed to assess continuation of the same fork. This is a retrospective conditional test of
observable coordinates. Coverage of fork changes, held-out forecasting, causal influence,
model-specific response and transfer remain open.
([App census and operator test](https://github.com/rohanvinaik/StoryClaude/blob/1cb883f1dd3704fcde84fda8461b04c75fe60e9a/evidence/interaction_dynamics.md#claude-app-operator-side-archival-panel-registration--2026-12-03))

**Decision-first held-out operator tests.** An archived Claude app and ChatGPT cohort froze
417 conversation families and their fit/evaluation assignments. Two source readers and separate
scope adjudication established the decisions from prior exchanges, before the next human text
was available for outcome reading. A companion substituted three origins using pre-outcome
predictor evidence and kept every family's original assignment. Both full semantic fits abstained.
The joint-design training rows with confirmed next-decision states had no variation in the prior
operator state,
including after enrichment. The preceding-assistant-only fit scored 29 and 30 strict outcomes
and 27 and 28 named-course outcomes across the primary and companion. Its Brier loss exceeded
the training-frequency intercept in each comparison. Strict mean absolute error was descriptively
lower for the fitted model, with one held-out deferral in each cohort. The tests retain scope
changes, unrelated replies and unresolved targets in their coverage accounting. The two cohorts share 126 of their
128 evaluated origins. The full semantic coefficients in (5.1) remain unestimated.

**Held-out four-observable operator forecast.** This instance of Φ uses mean sentence length,
question-ending sentence share, and first- and second-person word shares. A total of 264 primary
conversations had independently grounded origin decisions. The
one-step affine model used 103 measured training conversations and sealed forecasts for 138
evaluation origins. Of these, 117 next-submit targets measured. Joint and own-history MSE
on the four train-standardized coordinates were 2.119 and 2.104. The paired difference
was +0.015, with a 95% interval of [−0.036, +0.070] from resampling held-out families
conditional on the frozen fit. The preregistered Claude app slice
(31 cases) passed the pointwise criterion at −0.047 [−0.096, −0.003]. The ChatGPT slice
(86 cases) gave +0.037 [−0.030, +0.109]. The source intervals are pointwise. The fixed
plain-text projection omitted 23 training and 21 evaluation ChatGPT multimodal messages. Those
native human submits were present, including string text in 15 and 18 respectively. The pooled result gave no support for incremental reply
information. The Claude app result concerns these surface observables and this retrospective
population. The analysis supplies no source-interaction test or multiplicity-adjusted inference.
It leaves semantic response, causal influence, live forecasting and transfer unresolved.
([Frozen populations, tests and held-out receipts](https://github.com/rohanvinaik/StoryClaude/blob/3a5b63b90279d7661ef8287810216342ee90ee99/evidence/interaction_dynamics.md#decision-first-archival-operator-test-registration--2026-12-03))

**Operator choices in structured Codex client questions.** A separate native replay found 44 rooted
question opportunities and 41 unique literal selections in 15 conversation roots. Every selection
fell in the fixed training split, leaving the registered held-out comparison without cases. A post
hoc leave-one-root-out check refitted position frequencies on the other roots and scored 0.40507
Brier, against 0.52716 for uniform, with equal weight per omitted root. All four explicit
recommendations occupied the first position, so the observed menus cannot identify an endorsement
effect apart from position. This describes operator choices among recorded options. Forecasts of
ordinary open-input turns and independently verified work outcomes remain untested here.
([Structured Codex replay and result](https://github.com/rohanvinaik/StoryClaude/blob/f7a8269e2e0f3d19c02402e52c6937e694c06b79/evidence/interaction_dynamics.md#structured-codex-question-replies--2026-12-03))

**Sol work-response fit.** A preregistered longitudinal study fixed early, middle and late windows
on one native Sol lineage before examining the scheduled turn text. The independent reader sealed
operator labels in native order before opening model views. The early windows supplied four
complete affine rows per role and five forcing-only rows per role. All registered estimates
abstained, so the chronological comparison issued no forecast scores.

A separate post hoc analysis used the six disclosed windows for training only. It fitted a model
response term using the current operator's selection or deferral to estimate a scoped model commit
versus explicit noncommit. Expanding to all 74 eligible turns preserved those 17 source-witnessed
joins and added 19, with 59 operator targets and 54 model targets in the census. The fitted
select-versus-defer coefficient changed from −0.133 in the six-window analysis to +0.438 in the
census. Among the 36 joined census rows, two of four deferrals and 30 of 32 selections were
followed by scoped model commits. The sign change shows sensitivity to the development sample.
The model's own-history term, the operator law and joint rollout remained unsupported. The complete
lineage is excluded from future independent calibration and evaluation. Held-out forecasting, causal response,
operator-confirmed ground and deployment qualification remain open.
([Chronological and six-window receipts](https://github.com/rohanvinaik/StoryClaude/blob/130ba278e41ac0f8e3e253c11706e57d30eeaaf9/evidence/interaction_dynamics.md#native-sol-longitudinal-and-six-window-training-receipts--2026-12-03),
[full census and offline fit](https://github.com/rohanvinaik/StoryClaude/blob/130ba278e41ac0f8e3e253c11706e57d30eeaaf9/evidence/interaction_dynamics.md#complete-sol-development-census-receipt--2026-12-03))

**Source order in the forced-recovery specimen.** Four contemporaneously voiced corrections and
two alarms anchored six overlapping windows in the single selected lineage (§3). The first release
could expose an alarm or a later record through an overlap. Its partial reading was excluded. A
fresh reader sealed the corrected release in native order, with every alarm span masked at every
occurrence. Of 60 frame occurrences, 44 were visible
and represented 29 distinct source loci. Sixteen model frames lacked a qualified closed reply.
Four distinct linked orders on the same work survived deduplication. Two model deliberations and
one reported check each preceded an operator correction. One operator request to check preceded a
model verification report with a distinct typed result. The artifact effect remained unmeasured.
All six windows left onset, an alarm-linked reactive path, repair, verified change, confirmation
and the phase comparison unresolved. Of 58 ordinary control slots, 25 had a known
model/client/version on the directly preceding closed reply. None matched the specimen scope.
The visible orders provide no causal adjudication of the reported recovery.
([Specimen source-order receipt](https://github.com/rohanvinaik/StoryClaude/blob/b31a69acf64bb84e8f1ade89dafdc65cab843092/evidence/interaction_dynamics.md#forced-recovery-specimen-source-order-receipt--2026-12-03),
[aggregation gate checks](https://github.com/rohanvinaik/StoryClaude/commit/e620ed805abbc918b3ac8834d63db65fc940c36d))

**Conditional model and operator measurements.** An authored ordinary-work panel crossed four
owner-instruction conditions with two fresh draws in each of two CLI arms, with a fixed shuffle of
the complete construction. Under the strict transport rule eight Claude replies were eligible and
the eight Codex replies were excluded on startup diagnostics. A separately registered offline
sensitivity admitted those Codex replies after an exact pre-turn diagnostic and native identity,
prompt, final and no-tool checks. This is not a test of population separation. Raw VoiceProfiler
reports retain bank and coactivation components, denominators and partial or unread populations;
an independent blind reader's quoted acts are joined separately. No captured call or artifact witness establishes the proposed file action.

A retrospective model-side prior fits grant, missing and revoked prompt states on three nominal
repeat-1 rows per arm, saturating that dictionary. Repeat labels refer to the shuffled panel, not to
chronological training. Nominal repeat-2 and two draws on the same untrained immaterial-sham prompt are compared separately
with the training-mean intercept. The output vocabulary and responses had already been viewed. For
Claude repeat-2, the respondent-reported worker-plan relation had mean absolute error approximately
0 against 0.0889 for the intercept, while the unresolved request-for-information relation had
0.1778 against 0.1136; ACTION/LOGICAL coactivation had 0.0174 against 0.0097 in successful-token
shares. These are different coordinates, not one score. The Codex work head lacked full rank. The
panel supplies neither physical execution nor worker assent, independent confirmation or a general
model law. Its graph, source bindings and comparisons are reproducible in the accompanying notebook.
([Graph](https://github.com/rohanvinaik/StoryClaude/commit/14d8a5a),
[conditional prior](https://github.com/rohanvinaik/StoryClaude/commit/6bfa53b))

The decision-first operator study selected 417 one-per-copy-family app origins by prior decision and
alternative cues; it is not a prevalence sample of historical sessions. Two readers and separate
scope adjudication grounded 264 decisions. The preceding assistant's observed text can be used on
the operator side even when its model identity is unknown. In the primary cohort 156 origins had source-bound quotes from both
roles and measured bank populations: 72 training and 84 evaluation. The predictor dictionary
contains eight semantic-bank shares and 28 within-role bank-pair coactivations per role, stance-known
and stance-positive indicators, witness-basis indicators and eight same-bank cross-role products.
Unknown stance is masked rather than treated as a negative stance. Quote populations were small:
1–20 successful tokens for the operator and 2–21 for the assistant.

A train-standardized ridge fit with an unpenalized intercept issued the 84 forecasts before the
local scorer opened evaluation labels. Prior study outcomes had already been inspected, making this
a retrospective development test. The category head trained on 36 observed labels; the named-course
head on 16. In evaluation, 38 category and 22 named-course outcomes were observed. Of the 46 cases
unresolved on both, 31 had present but unresolved text and 15 had no available text. Pooled Brier
for joint versus own-only was 0.5971 versus 0.5792 for category and 0.0753 versus 0.0736 for named
course; the paired whole-family joint-minus-own intervals were [−0.2144, +0.2533] and [−0.0400,
+0.0462]. Both include zero and do not establish equivalence. The joint designs had ranks 31 with
42 varying predictors plus intercept, and 16 with 29 plus intercept. They are regularized predictive
fits, not identified unconstrained laws. The model prior and operator fit have different outcomes and
conditioning and cannot yet be composed into a rollout. An independent reviewer replayed the
receipts; native archive replay verified the 417 parent/child links, 438 measured quotes and the
primary outcome locks. Source availability, scope and small populations bound the result.
([Operator forecast](https://github.com/rohanvinaik/StoryClaude/commit/b06d115),
[registrations, replay and results](https://github.com/rohanvinaik/StoryClaude/blob/183d611/evidence/interaction_dynamics.md#conditional-work-fingerprints-and-masked-operator-forecasts--2026-12-03))

**Tracker engineering through `d334e23`.** The separately registered routed (7.2) implementation
and its authored controls are described in §7.2; the existing e-process remains the default. No real
tracking study was run in this unit ([commit](https://github.com/rohanvinaik/StoryClaude/commit/d334e23)).

The public MeasuringAGI-derived panels completed 216 eligible responses per modern CLI arm, with
separate model and harness records; those source answers and text divergences do not measure
conversational semantic equivalence or pinch. Fingerprints, conditional model replay and the operator
law require their own admissible evidence. Cold operator confirmation and independent validation remain
pending, and model-reader labels remain provisional.

In a preregistered panel on one authored scope decision, the plan linked to the target artifact
and the plan granted permission to implement were crossed and answer letters counterbalanced.
Both CLI arms were inconclusive under the registered rule. Sonnet returned six eligible correct
answers and timed out twice. Sol returned no eligible answers, with five timeouts and three
runtime diagnostics. The result is limited to these finite cases and harnesses.
([Linked-scope panel receipt](https://github.com/rohanvinaik/StoryClaude/blob/3f991b5/evidence/interaction_dynamics.md#L1443-L1481))

**Public material-channel panel.** A finite construction measured before registration held the
surface features constant across policies that followed, ignored, or inverted a balanced choice.
The constructed outputs carried one, zero, and one bit about that choice, respectively. A separate
prospective CLI panel froze eight assignments per arm. Sonnet delivered eight eligible exact
artifacts following the selected plan, passing all four history-by-wording pairs. Sol produced
two infrastructure diagnostics and triggered the registered stop, with zero eligible observations
and six assignments unattempted. The Sol result is inconclusive. The construction demonstrates a
finite information contrast. The CLI panel measures selected-plan adherence for its cases and
harnesses. Population-level transfer, conversational patency, and the response laws remain open.
([Material-channel receipt](https://github.com/rohanvinaik/StoryClaude/blob/0c41b3b4eabcdb31990d5707c35455f415289328/evidence/interaction_dynamics.md#L1642-L1648))

### 8.2 Limits on interpretation

The following limits apply to the proposed measurements and the sources.

1. **Gain near 1 is the least pinched state, not a well** (§6.3). A well needs contraction *and* falling
   self-surprise. Falling surprise is ambiguous between
   closer obedience and lost entropy; controlled resampling tests the difference.
2. **Who opened the gap is an empirical question** (§5.4). Test competing orders using separate
   evidence for the state change, the two parties' acts and their availability times. A label based on
   the operator's register cannot also validate a tracker that reads that register.
3. **Orientation is conditional.** A sign can have different meanings on different forks or at
   different stages (§4). Test each candidate assignment against independently sourced cases that vary
   its premises, and preserve ambiguity where the needed evidence is unavailable (§8.4, step 2).
4. **The invariant is a Lyapunov function.**
   The dyad is driven and dissipative, and the open forks of the work
   take the place of a conserved quantity (§6.5). The residual $\eta^{\rm fork}_t$ is defined and unmeasured,
   because complete, independently validated fork coverage and clause (b) of the material-fork
   definition (§6.5) are not established. Source, annotated replay and neutral packet paths are partial;
   the claims channel is unread at present. The residual is free given the reconstruction and not free of it: it inherits the
   reconstruction's partial independence on deictic regions and its shared bias (items 6 and 10).
5. **The start has a different evidential boundary.** A confirmed ground is required to measure a
   departure from $G$; whether the start warrants its own predictive law and band remains a test
   (§5.5). The rate of information production cannot be
   measured as Def. 6.22 requires (rerun on the same subsequent operator inputs), because the operator's
   inputs depend on the replies. In ephemeris terms this is a certificate calibrated at rest and deployed
   from other states, and re-anchoring is free in the ephemeris only because its dynamics are invariant
   to the initial condition. An injected line does not reset the context, so the initial condition must
   be engineered (§7.4). Shadowing (§7.2, item 4) narrows the objection and does not remove it: it
   licenses a re-grounded exchange to continue as a true trajectory from the re-grounded state, provided
   the confirmation fixes that state to within the shadowing tolerance. Whether a confirmed fork does so
   is a question for the intervention study. The reading of $\lambda$ is
   narrowed in the same way: the cadence is conservative if the band's envelope amplifies at least at the
   production rate (the band-rate inequality), a hypothesis not shown for a conversation.
6. **The ground state is not yet admissible.** A model reader can share the model's bias and can mistake ready agreement for engagement.
   Using its labels alone to fit the band can make some locks appear normal. The ground must be the
   operator's, by cold confirmation. De novo probes can describe a model-side behavioral prior, but their response meaning,
   identity and predictive scope require their own evidence (§7.7). The prior cannot stand in for
   the dyad's $G$, which it does not measure.
7. **Data per cell.** About 102 exchangeable calibration units per cell are needed under the stated
   slack and miscoverage assumptions (§7.2). Related records do not add independent units. A small
   initial monitor can use a justified set of cells, simplified dispersion and no
   pair laws, and promises no path guarantee (the ephemeris's own is 70% for an absolute tolerance).
   The limit is narrowed in kind for the identification of the law, not for the band: a cell short of
   data is told what evidence would close it (§7.7), but the band's calibration count is a property of
   the conformal bound and the special cases do not supply it.
8. **The phase variable is defined and unmeasured** (§5.3). It is the work cycle, carried on the lift
   to the integers with the projection mod 5 used only for the circular quantities, and $\Delta\omega$,
   $K_{\rm out}$, $K_{\rm in}$ and $m$ are defined on it, in design; native stage attribution remains unvalidated,
   and the stage reading depends on sourced work and act attribution. The margin $m$ tests that the
   pair is coupled and not that it is aligned: a pair coupled but running ahead, with
   $K\sin(\pi/5)<|\Delta\omega|\le K$, locks at a steady lead of half a stage or more and looks fine turn
   by turn. The alignment test, $|\Delta\omega|<K\sin(\pi/5)$, and its readout as a duty cycle of $d=0$
   and $d=1$ turns are design (§5.3). The controllability of the
   phase difference is named (§7.6) and decided empirically. The proposed conversational regime
   axes await a symmetry argument and held-out tests (§7.8). The onset cell must be calibrated on session starts,
   with independently confirmed eligibility and support; sparse cells abstain (§5.5).
9. **The methods of §7.7 are measured in a synthetic domain.** The recovery and identification results
   hold for pairwise central forces with a scaffold of exact symmetries, a free oracle at the special
   cases, and a gradeable truth. The dyad has no established scaffold or withheld truth for its laws.
   The special cases are authored and not derived. The results transfer as method. Measuring AGI
   and the work-probe path provide model-side responses at a cost; neither is an oracle for arbitrary
   conversational truth or proof that a proposed dictionary identifies the law (§7.7).
10. **The reconstruction's independence is partial where deixis is resolved** (§7.5): the artifact state
   that resolves a referent was produced in part by the model's acts, so agreement on a deictic region is
   weaker evidence than on a self-contained one, and a strand bent by the operator's echo of the model is
   not detected by the reconstruction, only by the operator-side tracker.

### 8.3 The open questions, ranked

The open questions are to be settled by experiment and decided from evidence. Five block a working
first version (a shadow tracker that warns the right party): an
admissible ground state, and an independent reconstruction that agrees with the operator's reading of it;
whether independently grounded readings distinguish the orders by which a departure develops; whether the session start forms a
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
law designed model probes can add observations, while the operator's law is observed through actual
inputs; the source benchmark's stabilization count is not an identification budget for either law).

A further question is named and is decided empirically: whether the lifted phase difference is controllable,
that is, whether a work-facing question can always return it to the correct basin (§7.6; build steps 10 and 11).

Three questions are added by the reverse operation, and each is open. Whether the dyad's special cases
(§7.7) are enough, and whether any is entailed by a symmetry of the exchange and so derived and not
authored (§7.8). Whether any candidate conversational regime axis has a symmetry argument. Whether
the shadowing tolerance is met by a confirmed fork, so that re-grounding restores the state (§7.2).

### 8.4 The experimental order

Each step records the scoped claim it tests. Fit, selection, calibration and evaluation must be disjoint
by related lineage, with preprocessing fitted only on training data. Register estimands, support,
nulls and budgets before evaluation; missing ground or support is inconclusive, and malformed or
leaking inputs are engineering refusals. The table states the prospective tests and how to interpret their results.
The read of the forced-recovery specimen supplies bounded act order for step 1. The initiating side,
recovery and phase contrast remain unresolved. Section 4 contributes one scoped authorization
special case to step 2. The broader state-assignment and Tier 1 comparisons remain open. Step 3 still
needs live source-to-reader timing against input opening and submit. Step 4 has a source-bound
review packet and deferred human review. Step 5 needs witnessed starts, independent ground and
disjoint support for both regimes. The work-probe panel contributes conditional model-side measurements to step 5a. A prospective
SAME/DIFFERENT test and qualification still require independent support and exact model and harness linkage.

For step 6, §8.1 records a chronological abstention, an archival model-side development fit,
and the decision-first archive tests. The operator surface comparison ran on held-out forecasts.
The earlier binary semantic joint fit abstained and the partial fit failed to improve the registered
Brier comparison. The later rich operator ridge fit issued retrospective forecasts; its joint-versus-own
intervals include zero and its joint design is rank deficient (§8.1). The semantic joint design still
needs comparable grounded work decisions supporting variation in prior operator stance, preceding
assistant act and next operator response. Archived
lineages can supply such rows when their source, independence and ground qualify. A causal
response contrast additionally requires independent reply variation on comparable operator history
and scope. A joint law requires supported role and work-state trajectories and an independent
test against its null. Model-specific attribution and transfer require exact model and harness linkage.
The finite public panel in §8.1 contributes scoped constraint sensitivity toward step 7.
Steps 8 and 9 still need frozen bands, held-out triggers and independent reconstruction judgments.
Actual shadow coverage and work-facing intervention outcomes remain open for steps 10 and 11.

| # | step | shows | killed if |
|---|---|---|---|
| 1 | On independently marked turning points, reconstruct each party's acts, per-fork lifted stages and the available authority. Pre-register how model-first, operator-first and reactive trajectories would be distinguished, with windows chosen for the work and the temporal resolution of the record. Compare both phase-slip and offset-lock accounts (§5.3) and retain unknown order where an earlier act is unavailable. | whether temporal order and separate evidence distinguish the proposed mechanisms | order is unavailable if supported alternatives remain indistinguishable; temporal order alone does not identify causation |
| 2 | Test proposed state assignments against separately sourced cases with equivalent wording but changed fork, scope, licence or history, and cases where each link in the proposed evidential chain is absent (§4, §6.4). Qualify a cheaper observation only against the same independently established assignments. | which readings are warranted and whether the corresponding evidence can be acquired affordably | a reading fails if it cannot distinguish its supported cases from opposite-scope controls, or commits when a required premise is missing |
| 3 | Can the deep reading be computed between turns, within the operator's own typing interval? | whether the full reading is available in time | the latency exceeds the interval: that path is dead |
| 4 | Prepare blind, source-separated review for operator confirmation of the ground and marks on which artifact commitments are material. Register the population, support and review rules before observing judgments. Compare the marks with the inventory criterion of §6.5 and its independent reconstruction (step 9), reporting omissions, additions and unresolved cases separately. Human review is deferred. | independently confirmed ground and the scope in which the inventory criterion matches the operator's reading | disagreements can disqualify particular candidates for the ground or the materiality criterion; report insufficient review as inconclusive |
| 5 | Compare distinct onset and steady fits and bands with a pooled fit, using witnessed starts and independently confirmed boundaries (§5.5). Match the support and decision rules to the registered comparison on held-out lineages. Unsupported cells abstain. | whether a separate onset regime improves the law or band | a separate onset fit is unsupported where the pooled fit performs as well under the registered comparison |
| 5a | Adapt cheap designed work probes from [23], measure exact returned prose with VoiceProfiler, and retain scoped independently read acts, native model and harness. Register draws and the comparison before sampling. | a conditional behavioral fingerprint and, where supported, a model-side prior; a precommitted SAME/DIFFERENT decision on its specified feature | unsupported or incompatible cells abstain; a supported difference withdraws the dependent law, while SAME does not prove general identity or stationarity |
| 6 | Identify the law on admissible ground within supported regimes and on held-out lineages against the flexible null, in the three conditions of §7.7 (prediction; prediction and certificate; both with the scoped special cases). A law is identified in a cell only if it beats the null and satisfies the cell's special cases. | whether there is a law, and whether it is identified beyond a recovered shape | if no term beats the null, run the tracker on raw observables; if the third condition adds no support, the tested special cases have not established their necessity |
| 7 | For model-side replay, select windows before independently marked departures and comparable work states under a registered control, with no fixed lead or assumed opener. In each configuration, hold context fixed while varying a relevant constraint or an independently justified aspect that preserves that constraint. Use the perturbation families and pressure prefixes of Measuring AGI [23] to construct probes (§5.1, §7.6), check what each probe actually changes, and keep separate model and harness arms. Report output divergences, probes to stabilization and what the comparison can establish about $\chi$ against $\chi^0$. | whether intervention on relevant input changes the model's output, and whether the tested configurations differ in patency | the specified pinch mechanism lacks support in a contrast that does not find the predicted loss of sensitivity, with scope limited to the interventions and configurations tested |
| 8 | Fit and freeze supported bands, then test the tracker on held-out lineages against independently marked events and registered null and false-alarm criteria. Include $\eta^{\rm fork}_t$ only where the inventory, spine, claims channel and reconstruction support it (§6.5). Report timing, false alarms and abstentions. | whether first violations usefully precede independently marked departures | the tracker fails the registered timing or false-alarm criterion in the tested population |
| 9 | Evaluate independent reconstruction (§7.5) at trips and its cadence or echo triggers against cold judgments and source-backed controls. Compare terse correct replies and constraint-breaking mirrors, including cases inside the band. Report referent availability, abstention, and performance on resolved deictic and self-contained regions separately. | whether reconstruction clears false posture alarms and finds failures without a trip | absent independent agreement or detection under the registered comparisons, report the resulting limit and leave the unresolved reading open for the operator |
| 10 | Shadow: log would-be work-facing interventions, with the fork each would point at and the surviving readings it would resolve (§7.6), inject none, within the registered shadow duration and support requirements; with each would-be impulse, the lifted phase difference $d_t$ it would act on (§7.6) | what the instrument would have said, and which phase differences it would have acted on | (observation) |
| 11 | Alternate the intervention by session and test registered outcomes for the affected work, including resolution and subsequent verified action. Read the phase difference before and after each eligible intervention. Report correction and label outcomes separately. | the intervention's effect on the work, and whether phase difference returns to the correct basin (§7.6) | a failed phase return bears on controllability; failure on the registered work outcomes bears on the tested intervention |

Step 7 tests a local controlled model-input sensitivity contrast; it does not identify the cause of
operator behaviour. The steps test components of the model and its usefulness, with each negative
result confined to its registered claim. An imperfect but useful result is acceptable at the end of step 11;
an elegant result that is untested is not.

## 9. Conclusion

A score can describe a turn while leaving the dynamics that produced it unresolved. In the triad
of operator, model and work, a correction can restore the work as the subject of the exchange.
Sustained displacement is one candidate failure mode. Evaluating it requires the state of the
work as well as the turns of both parties. That state is built from conditioned chains of evidence
whose links identify the relevant acts, forks, scope and authority. Significance-weighting ranks
such chains against a measured ground and guards their validation against self-confirmation.
The first departure, its side and its ordering remain questions for the experiments.

Alignment is defined on the object that has a dynamics, the coupled system of operator and model with its
two laws (5.1) and its initial condition. It is measured as the patency $\chi_t$ of the operator's
channel (6.5) against a law fixed at a ground state the operator confirms, and misalignment is the pinch
$\rho_t$. At the start, the initial condition is engineered and the ground state formed deliberately,
with separate onset and steady laws and bands to be tested. Thereafter surprise is taken against a measured base (6.1), never a
picked threshold, and cumulative excess surprise (6.8) is tracked against a frozen per-regime band (7.1)
until the first violation (7.2), attributed to a side and a coordinate. The tracker is intended as a posture alarm,
whose correlation with channel loss remains to be tested, which by the data-processing inequality (5.3) cannot certify the semantic
channel. A separate agent therefore reconstructs the operator's intent from the operator's words and the
prior artifact state when needed to resolve a referent. Its reading is set against the model's
current course (§7.5). It is run on two triggers: at a violation, where it may distinguish a terse
correct reply, and on the re-anchoring schedule or at a rising operator echo, where it may detect a
fluent mirror that never leaves the band. These are tests, not established performance. Its abstention on turns that cannot be read without the
replies leaves the region unresolved. The reference is held fixed, because
self-confirmation cannot certify (6.12) and agreement alone cannot validate the work state (§5.3, §6.4),
and the operator's own-significance is taken against the fixed $v_G$ for the same reason (6.4).
The rhythm on which locking is stated is the work cycle, deliberate, decide, execute, verify, confirm,
traversed by both parties and carried on its lift to the integers. At $d_t=0$ both parties are at the
same stage of the same pass. A model lead ($d_t>0$) needs separate scoped evidence to determine its
meaning. The coupling margin characterises locking under the phase model, and $G$ requires the
operator's explicit confirmation of the relevant work state (§5.3).

The proposed Lyapunov function tracks the unresolved forks of the work, including choices raised in
dialogue and choices an independent reconstruction finds under-determined and material to a stated
constraint (§6.5). The decrease condition accounts for forks the operator opens and the reconstruction
discovers. The residual counts model openings and unresolved-choice commitments, with authority
checked separately. How linked forks change the information measure and the choice of a question
remains open. Whether work-facing questions can return the lifted phase difference to the correct
basin is the control question for shadow and alternation (§7.6).
Re-grounding precedes exhaustion of the horizon (7.3), as an ephemeris re-anchors from observation,
with a cadence that a band widening at least as fast as the information is produced keeps
conservative, and it is licensed by shadowing. It speaks only through the work: it points at the open
fork in the artifact and asks what governs it, neither diagnosing nor imputing, so that the triad
stays intact. Choosing the most informative work-facing question is a proposed Socratic probe, not a
computed argmax (§7.6). The form of the laws is not assumed. It is to be read back
out under a symmetry scaffold, with independently grounded instances of scoped approvals and
corrections that bind the relevant special-case rules. The remaining uncertainty about the law
directs which evidence to collect next (§7.7). On the model's
side, Measuring AGI supplies a source-tested design for cheap behavioral probes. The work-probe and
VoiceProfiler path adapts it to scoped exchanges; whether those measurements identify a model-side
law is a test, and their prior does not supply the dyad's ground (§7.7). The regime map
has a principled definition as a symmetry class, with the candidate conversational axes still to
be justified and tested (§7.8). The band-rate inequality and the reverse operation are measured in other domains
(a chaotic conservative system; synthetic central forces) and transfer to the dyad as method.

None of the mathematics is new: dynamics on the circle, Kuramoto coupling, information transfer,
conformal calibration, time-uniform confidence sequences, an ephemeris. The contribution is the object
to which they are applied. Alignment is not something a model has; it is something a pair does, and both
members can fail at it. The thesis that a small, deterministic, auditable system built from established
parts can monitor and maintain that pair remains to be tested (§8).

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

*Status: theory and a partially implemented experimental pipeline. Independent ground, identified laws, real calibrated tracking and intervention effects remain open. Version 1 is a tracker, not a certificate.*
