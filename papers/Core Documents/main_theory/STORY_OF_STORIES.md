# The Story of Stories: Specification, Surprise and the Path to Exact Learning

## Abstract

What can be known about a person who tells us that they love *Beowulf* and the *Odyssey*? We can say that they love
epics, and that is true. It is not all that can be said, and it is not all that cannot be said. A story has more than
one lawful reading, each complete within the frame that fixes it. The person who loves two stories holds, in the two
of them, a set of readings, and a set of readings supports statements that one reading does not: what both share, what
both lack, and where they contradict, which is itself information about what the person likes.

This chapter explains how those statements are specified exactly. Specification Complexity is a complexity measure for
programs: it counts the tests that distinguish a program from every other lawful variant of it, and it gives the
dynamics by which that count settles, from a bulk in which one test kills many variants to a tail in which each needs a
test of its own. Semantic Specification Learning is a learning theory of meaning. It counts the context constraints
that fix one reading of a text among its lawful readings, gives surprise as the signal of a degree of freedom resolved
or opened, and gives an equation for how a domain is learned, with a bulk and a tail of its own. Significance
weighting says which derivations are worth keeping and how a rule survives an exception. Regenesis, a port of
Winston's Genesis, is the machinery that reads stories and, across them, learns. Each principle is stated with the
conditions that make it exact and with the status its paper gives it: proved in Lean, asserted, measured, conjectured,
designed or built. Together they form one account of how learning moves from approximate to exact in a domain that has
been defined.

## The Question

Someone tells us that they love *Beowulf* and the *Odyssey*. We can say that they love epics, and the statement is
true. Whether it is all we can say is the question of this chapter: what can be known about what this person likes,
and what would it take to know it exactly?

Shannon gave information its measure and set meaning aside on purpose: "These semantic aspects of communication are
irrelevant to the engineering problem. The significant aspect is that the actual message is one selected from a set of
possible messages" (Shannon, 1948). Weaver distinguished three problems of communication. How accurately can the
symbols be transmitted? How precisely do they convey the intended meaning? How effectively does the meaning affect
conduct? Shannon's theory answers the first, and Weaver warned that in it "information must not be confused with
meaning" (Weaver, 1949). Our question is of the second kind. A person's statement of what they love is a message that
means something, and the meaning is not in the symbols. It is in the stories the symbols name, and in the readings
those stories allow.

A story can be read more than one way, and every valid and coherent way can be correct. *Beowulf* is an epic. It is
also the tragedy of Grendel. A reader who holds both readings can answer questions that a reader of one cannot, and
two readers who prefer different ones disagree without either being wrong. What can be said about the person who loves
*Beowulf* depends on which readings are lawful, how many there are, and what a second story adds. A second story adds
more than a second reading. It adds a comparison, and a comparison can say what a single reading cannot: that two
things agree, that two things are both absent, and that two things contradict.

We make the question exact in four steps, in the order that the account raises them. First comes what a
single telling says, and at what grain (§1, §2). Second comes what two tellings say together about the one who loves
them (§3). Third comes how much must be told for the answer to be exact, and how a specification settles as it is told
(§4 to §6). Fourth comes what survives an exception, what becomes fact, and what may be forgotten (§7 to §9). Two
sections close the account: what has been built of this (§10), and the path from approximate learning to exact
learning that the parts make (§11). We cite the papers we draw on by title and section. They are  *Specification
Complexity: Reframing Mutation Testing as a Program Complexity Measure* (SC), *Understanding as Constrained
Resolution: Specification Complexity in Conceptual Space* (SSL), its companions *The Semantic Completeness Equation*
(SSL-CE), *The σ_sem Benchmark* (SSL-B), *Conceptual Framing* (SSL-CF) and *Exact Specification Learning* (ESL), *From
Semantic Teaching to Reusable Lexical Rules* (SSL-L), and *Significance-Weighting* (SW), together with the Regenesis
code and documentation (§10), the documentation of Detective, and the code and architecture document of Homeostat (§7). *What an \<Object> Is* (OBJ) supplies the account of information, structure and meaning
that this chapter assumes. We state it again where it is used.

The papers are of two kinds, and the chapter keeps them apart. SC is a complexity metric, defined over programs and a
mutation policy. SSL is a learning theory, defined over the readings of a text and the dynamics of learning them. SSL
takes its vocabulary from SC by a transport that it argues and does not re-prove (§6). Each quantity below is stated in
the setting of its own paper, with that paper's conditions, and the relation between two papers is said only as far as
the papers say it. SC exists in two manuscripts under one title, the March 2026 manuscript and the LintGate manuscript of
July 2026, and they number the dynamics results differently. In the March manuscript Theorem 3.10 is the free-energy
bound, for the quantity $F_i = -\log_2(|S_i|/n)$, and Theorem 3.11 is redundancy. In the July manuscript Definition 3.10
is the free energy $F_i = H_i + \sigma\, r_i$, Theorem 3.11 is its bound and Theorem 3.12 is redundancy. The chapter
follows the July manuscript, and every SC theorem number below is that manuscript's. SW and the SSL documents cite SC by
the March numbers or by the labels of SC's Lean development (T5.17, T6.8, T3.2); where the chapter reports what they
cite, it gives their citation and says so.

We state each principle with the conditions that make it exact, and give it the label its source gives it. **Proved**
means a theorem checked in Lean. **Asserted** means a move the source makes and argues, and does not prove.
**Measured** means a quantity found on data. **Conjectured** means a claim the source marks as open. **Designed**
means a mechanism the source specifies and has not built, and **built** means one that runs. Where a result is proved
for programs and used here for readings, both facts are stated. Figure 1 gives the route.

```
 WHAT DOES A TELLING SAY?
   1  Grain and Salience                         2  Plural Lawful Readings
    |
    |   A telling is a set of readings, each correct in its frame; what follows from holding two is not yet said
    v
 WHAT DO TWO TELLINGS SAY TOGETHER?
   3  The Story of Stories
    |
    |   The statement is a specification; how many constraints it takes to make it exact is still to be counted
    v
 HOW MUCH MUST BE TOLD, AND HOW DOES IT SETTLE?
   4  Specification Complexity                   5  How a Specification Settles
   6  Semantic Specification Learning
    |
    |   A rule that is told, or learned, meets an exception; whether it survives is still to be decided
    v
 WHAT SURVIVES AN EXCEPTION, AND WHAT BECOMES FACT?
   7  Significance and the Warranted Exception   8  Promotion, Bridges and the Guard
   9  What May Be Forgotten
    |
    |   The theory names its quantities; what a machine reads and learns of them is still to be shown
    v
 WHAT IS BUILT?
   10 Regenesis
    |
    |   Each part answers one question about a reading; together they are a path
    v
 THE PATH
   11 One Field, and the Path to Exact Learning              12 The Principles at a Glance
```

*Figure 1.* The chapter's questions in the order they arise. Each band asks its question, and the arrow beneath it says what it hands on.

## 1. Grain and Salience

A fire burns in a forest west of Seattle. One report says: there is a fire in the forest west of Seattle. Another
says: 3,543,863 trees have burned, at 45 more a minute, and the rate is increasing at an increasing rate. Both are
correct. The second says more, in Shannon's sense: under any model of how reports vary, it is one of a far larger set
of messages that might have been sent, and so it carries more bits. It is also less useful to a reader who wants to
know whether to leave. The first names what matters about the event, its capacity to spread, to damage the land and to
harm people. The second is a correct count, and the count buries that.

The two reports differ in **grain**, the fineness at which a reading divides what it describes. The count divides the
fire into trees. The narrative divides the world into a fire and what it threatens. Neither grain is wrong about the
fire. Each is exactly right for a different question, and a reading is right for a question, never in general. Whoever
wants to track the fire needs the numbers. Whoever wants to inform people about it needs the narrative. Whoever wants
to stop it needs both.

Information theory says why a finer reading can be less useful. Shannon's measure assigns an outcome $x$ its
surprisal,
$$s(x) = -\log_2 p(x),$$
the information the outcome carries under a model of the source, and the entropy $H(X) = \mathbb{E}[s(X)]$ is its
average (Shannon, 1948). Nothing in the measure asks what the outcome is for. A count of burned trees has a high
surprisal because it is one of very many possible counts, whether or not any of its digits bears on the question a
reader has. What a description is for enters the theory through rate–distortion (Shannon, 1959). For a source of
independent symbols $X$, described in long blocks by a reproduction $\hat{X}$ held within an average distortion $D$,
the fewest bits the description needs for each symbol are
$$R(D) = \min_{p(\hat{x}\mid x)\,:\;\mathbb{E}\,d(X,\hat{X}) \le D} I(X;\hat{X}),$$
and the distortion measure $d$ is set by what the description is for (Cover and Thomas, 2006). A question with a few
answers accepts any description that leaves its answer unchanged. If $d$ is 0 when $x$ and $\hat{x}$ give the same
answer $A$, and 1 when they do not, an exact answer needs $R(0) = H(A)$ bits, at most $\log_2$ of the number of
answers. Whether the fire will reach the town has two answers, and one bit is the most a description need carry for
it. A description that carries the count carries many bits that the answer does not use, unless the count is itself
what the question reads.

The extra bits do more than add nothing. They compete. Let a reading spread over $N$ dimensions, with a signal $s$
lying in the $k$ of them that a question reads, and independent variation of power $\sigma^2$ in every dimension.
Projecting onto the $k$ dimensions keeps all the signal and only $k$ of the $N$ shares of variation:
$$\frac{\lVert s\rVert^2}{k\,\sigma^2} \;=\; \frac{N}{k}\cdot\frac{\lVert s\rVert^2}{N\,\sigma^2},$$
so the ratio of signal to variation rises by $N/k$. This is the argument of the squint in OBJ (§1.3). It holds where
the variation is independent across dimensions and the question reads only $k$ of them. Where the question reads the
numbers, the same projection keeps them. A reading that carries every dimension to a reader who needs a few leaves the
reader to find the few. This is how irrelevant bits drown the salient story. The fine reading is true, and for this
question it carries the same signal at a worse ratio.

Two things keep this from becoming a preference for the coarse. First, a coarse reading is a reduction. If $T(Y)$ is
any processing of a reading $Y$ of $X$, then
$$I(X;T(Y)) \;\le\; I(X;Y),$$
the data-processing inequality (Cover and Thomas, 2006), with equality when $T$ keeps everything $Y$ says about $X$.
The narrative cannot return the count. The count can return the narrative only through something the count does not
hold: which of its consequences matter, and why. That something is a model of the domain, of fires, of how they spread
and of whom they harm, and it is what a story model is. So the fine reading is kept whole, and the coarse one is
derived from it for a question, and a different question derives a different one.

Second, readings combine, and combining never lowers what is known. For two readings $Y_1$ and $Y_2$ of $X$,
$$I(X; Y_1, Y_2) = I(X; Y_1) + I(X; Y_2 \mid Y_1) \;\ge\; I(X; Y_1),$$
the chain rule for mutual information (Cover and Thomas, 2006). It needs no assumption that the readings are
independent, and its second term is never negative, and zero only when the second reading adds nothing. To stop a fire
is to decide what to do. We take it that a decision made on the numbers alone has not read what the numbers are for,
and one made on the narrative alone has not read how fast. Each reading is right in the semantic domain it fits, and
the pair says at least as much as either. The three tasks of the fire show how the grain follows the question. To
track the fire is to ask for a quantity, how many trees and how fast, and the distortion that matters is the error in
a number. To inform people is to ask a categorical question, whether this reader is in danger, and the distortion is 0
if the answer is the same and 1 if it is not. To stop the fire is to ask both at once, and its description is the
pair. A semantic domain, in this usage, is such a pairing of a question with what counts as an answer to it, and a
reading is more correct in a domain when it answers that question with fewer bits that the question does not use.

We read the same passage as a statement of the design of the system this chapter describes. Such a system keeps the
finer reading whole and ranks what it derives from it by what a question needs, and what it ranks low stays in the
record. Significance weighting (§7) does this: it orders the derivations of a read by how improbable and coherent each
chain is, and it drops none, so that the parse fragment and the profound chain are both kept, the first sunk beneath
the second. In the same way the completeness equation (§6) counts what a reader still has to be told and what
structure supplies for free. These measures, which count and rank, are the numbers layer. The readings of a story, and
what several of them say together, are the narrative layer. The design needs both, as the fire does.

A telling therefore has more than one right grain. It has more than one right reading at a single grain as well, and
that is the next question.

## 2. Plural Lawful Readings

Consider the sentence *the Germans captured Stalingrad*. At the height of the battle the Wehrmacht held something like
ninety-five percent of the city, so in the ordinary sense of the word they captured it. There is also an objection. If
they never won the belief of the people who lived there, did they ever hold the place, or only a temporary
superposition of a city already on its way back to being lost? The two readings contradict. One says captured and the
other says never held, and both are correct. Under the constraint frame of military control of terrain the sentence
resolves completely to *captured*. Under the frame of sovereignty as the consent of the governed, extended through
time, it resolves completely to *never held* (SSL-CF, "The Hinge").

*Beowulf* is the same case at a larger scale. It is an epic, and to read it as an epic is correct and complete. It is
also the tragedy of Grendel, and to read it so is also correct and complete. Each reading is a coherent story model.
Each lets a reader answer questions about the poem and relate it to other stories. A reader may prefer one, and two
readers may disagree about which is the better, but neither reading is wrong. Disagreement and error are different
things, and a story understood as a set of lawful readings keeps them apart.

SSL makes the plurality countable. For a text $T$, the reader enumerates a **neighborhood** $N(T)$ of candidate
readings, each a way the text might be taken, and writes $H(N)$ for the uncertainty that remains among those still
consistent with what has been fixed:
$$H(N) = \log_2 \lvert \text{surviving candidate readings} \rvert.$$
A **constraint frame**, which SSL also calls a meta-narrative, is a set of constraints that removes candidates. As the
constraints of a frame accrue, $H$ falls, $H_0 > H_1 > \dots$, and it reaches 0 when one reading survives (SSL, §2.1
and §2.3). That is a **zero-entropy resolution**, and it is a resolution within the frame, not within the text. A text
has one zero-entropy resolution for each frame that fixes it completely, so a text may have several, and they may
contradict. The plurality is not a smear across a continuum of half-opinions. It is a small, countable set of distinct
and internally complete resolutions (SSL-CF, "The Hinge"). The logarithm is the Shannon entropy of a uniform choice
among the survivors, and the count is a count of the candidates the enumeration holds. What the enumeration must
satisfy for the count to be exact is stated in §6, and the measure that makes this a count and not a matter of taste
is the one §4 and §5 give.

A reading is lawful when its frame holds, and a frame holds when it recovers structure that the text has and does not
import structure that the text lacks. SSL draws the line as a guard on non-literal readings. A framed reading is
recovery when it restores structure the surface has voided, and hallucination when it imports structure that was never
there (SSL-CF, "The Controller's Falsifiability Constraint"). The tragedy of Grendel is recovery: its events, its
causes and its outcome are in the poem. A reading that gave Grendel a motive the poem never offers would be a reading
of another poem.

Subjectivity is something else. It would be two readers projecting private preferences onto a sentence that supports
neither. Here the sentence supports both, each under a constraint anyone can state, and each derived from it
deterministically. Winston's own finding is of this kind: the interpretation Genesis gives of a story changes with the
reader's frame, while each interpretation is derived by the same rules (SSL-CF, "The Positioning"). Standard learning
theory has no native notion of two contradictory targets that are both correct (SSL, §5.5), so a learner of meanings
must be able to hold a set of targets and not only one.

SSL borrows the structure of plural resolution from Specification Complexity. In SC, a program's lawful variants fall
into regimes set by the symmetry of the mutation operator (SC, §4.1, Theorem 4.1, proved for programs). SSL reads a
text's admissible zero-entropy resolutions as the lawful symmetry-breakings of its conceptual space, indexed by the
invariance group of the constraint frame (SSL, §2.4 and §5.4). That the translation from programs to meanings
preserves the theorems is **asserted**: SSL says that the homology is argued, and not re-proved in conceptual space
(SSL, §9.1). What the transported statement adds is a reason that plurality is lawful: plurality is regime
multiplicity and not subjectivity, a countable set of degrees of freedom, each resolvable to zero entropy within its
own frame (SSL, §2.4).

SSL also states a cost law for frames. Sub-frames that are entangled cost a product of their sizes in constraints,
$\Theta(\prod_i n_i)$, and sub-frames that are independent cost a sum, $\Theta(\sum_i n_i)$ (SSL, §2.4); the table of
SSL's §6.1 lists the pair in the column headed "Specification Complexity (proved prior)". SC states two things of its
own on the same theme. For programs it proves the composition gap, an upper bound:
$\sigma(A \circ B, \mu) \le \sigma(A,\mu) + \sigma(B,\mu) + \gamma(A,B)$, with $\gamma = 0$ when $A$ and $B$ are
specification-independent (SC, §3.9, Theorem 3.16, proved). And in §6.2 it gives as a prediction for the tool, not as a
theorem, that extracting two independent concerns from a function with $\sigma = k_1 \cdot k_2$ lowers the effort from
$O(k_1 k_2 \ln n)$ to $O((k_1 + k_2)\ln n)$. SSL names the additive case after a claim of Winston's, which it calls H3: that truth is the integration of
orthogonal wrongs, and not the selection of one right. Where the epic reading and the tragic reading of *Beowulf* are
independent in this sense, they are orthogonal partials of this kind. Neither is the whole, and what they say together
is more than either.

A text, then, is a set of readings, each correct in its frame. A frame has to be chosen, and the choice must not be
allowed to remove the others, a condition we meet in §6. What can be said about someone who loves two such texts is
the question of the next section.

## 3. The Story of Stories

Winston's work on story understanding built the capacity to construct valid and coherent stories, and to draw
inferences from them that the story never states (Winston, 2011). In his terms a telling is an outer story, anything
that produces an inner story, and the model a reader builds of it is the inner story (Winston and Holmes, 2017). Once
a story model can be constructed, a further question becomes possible, and it is the one the person who loves
*Beowulf* raises. What exactly can be said about the one who holds the story? The work this chapter describes adds to
the capacity to construct a story model a specification of what a set of such models licenses, and no more. We call
the reading of a set of tellings for what they say about the one who tells or loves them **the story of stories**.

Start with one telling. A man says that he loves *Beowulf*. At the floor we can say what the poem is: it is an epic,
and it is the tragedy of Grendel. We cannot say that everyone who loves *Beowulf* loves tragedies, and we cannot say
that everyone who loves it loves epics. We can say that what he likes is not orthogonal to tragedies, since one of the
readings of what he loves is tragic. Can we say that he loves tragedies? The answer is yes and no. It is yes because
he does love a tragedy, and that is a fact. It is no in the sense that matters, since whether the thing he loves in
*Beowulf* includes its tragic reading is not known. Maybe it does, and maybe it does not. Perhaps what he loves is not
epic stories at all, but stories with two very different lawful models that each explain their core, of which
*Beowulf* and the *Odyssey* are two good examples. A few examples do not decide among these, and the reason he loves
them may never be told. The two sorts of claim are different in kind. A claim about the story he loves is a fact about
the story, and it is exact. A claim about what in the story he loves is a claim about a cause, and it stays open until
something decides it.

A single telling supports a minimal set of statements about the cause. It rules out what he does not like, and it
leaves standing what is not incompatible with what he likes. Both are revisable. Suppose the story he loves happens to
contain a romance. That does not rule out the rule that he does not like romances, because a story can be good enough
that a part of it that he would otherwise dislike is tolerated, and a rule can survive one case that contradicts it.
What handles the exception is surprise, which SSL defines as the divergence between the naive reading of a case and
the reading under its context (SSL, §3.1, and §6 below). A rule that is confirmed often is confirmed at a small cost
of information, and a violation costs a great deal. At a confidence of 0.99 a confirmation carries $-\log_2 0.99
\approx 0.0145$ bits, and a failure carries $-\log_2 0.01 \approx 6.64$ bits (OBJ, §1.7). The violation is informative
because it was unexpected, and what it informs about is where the rule's boundary lies, which it need not abolish.
Significance weighting, which §7 sets out, is the measure by which a story's strong parts and its weak ones are told
apart. We keep it for that section, and say here only that one exception is a datum about a rule, and does not decide
it.

Now take two tellings: the *Beowulf* he loves and the *Odyssey* he loves. Two operations are at work, and they are
different. The first is what was told. Two tellings that say the same thing say it with more weight than either does
alone, and each remains a separate telling with parts of its own. The story is both bigger and separate. In the
language of sets, what has been received is the union of the two coherent narratives. If a person tells us that they
love *Beowulf* and the *Odyssey*, the correct and parsimonious reading of what we have been told is that they love
epics. The second operation is what the two have in common. Take the story-understanding elements that both tellings
contain, and gather them. That gathering is a strong causative prior for the mechanics of what he likes in a story,
and it is a prior and not a conclusion. The union holds everything told. The common elements are the prior, and the
absences, the contradictions and the interactions among dimensions are read beside them.

With two tellings in hand, a comparison becomes possible that one telling cannot support. Take any dimension along
which the two stories are each ruled, that is, along which a reading has said yes or no for each of them. Three cases
occur, and each licenses a different statement.

```
 For one dimension, in which each story is ruled

   One story       The other story     What the pair licenses
   ---------       ---------------     ------------------------------------------------------------------
   is X            is X                He likes X.
   is not Y        is not Y            Hypothesize a rule that he does not like Y.
   is X            is not X            Hypothesize that what he likes is not informed by this dimension:
                                       a strong hypothesis, and actively informative.
   not ruled       (either)            Nothing, from this dimension.
```

*Figure 2.* The ternary statement for one dimension. A story must be ruled on the dimension, with a yes or a no, for it to contribute. A story that says nothing there contributes nothing, and is not counted as a no.

The first row is agreement. If both stories are ruled to be X, he likes X. The second row is joint absence. If neither
is a science fiction story, we can hypothesize a causative rule that he does not like science fiction. It is a
hypothesis, and a causative one, since it is offered as the mechanism by which the two stories came to be loved. The
third row is contradiction, and it is the one that matters most. Suppose the two stories take opposite values on a
dimension, and he loves both. To report that nothing can be concluded about that dimension would be the wrong report.
We form a strong hypothesis that what he likes is not informed by it. A man who loves a story that has the quality and
a story that has not has told us, by the pair, that having the quality or lacking it is not what decides his love. The
contradiction is informative and eliminates a rival: the whole family of tastes that depend on that dimension alone.

Take *Beowulf* and the *Odyssey* and four dimensions, with the rulings given for illustration (Figure 3).

```
 Dimension             Beowulf      Odyssey      What the pair licenses
 epic                  is           is           He likes epics.
 science fiction       is not       is not       Hypothesize that he does not like science fiction.
 the hero dies         is           is not       Hypothesize that what he likes is not informed by whether the hero dies.
 tragic                is           not ruled    Nothing, from this dimension.
```

*Figure 3.* Figure 2 applied to two stories. The fourth row is the one the opening question turns on: *Beowulf* is a
tragedy, and the *Odyssey* has not been ruled on the dimension, so the pair is silent on it.

This is the move Detective makes. Detective takes a function and drives its specification to completeness, relative to a stated universe of mutants. Wesker
generates the mutants of the function, each a function that is almost the one written and wrong in one way, and
Detective writes the tests that kill the mutants that survive the tests already there (Detective, README; ESL, §4.1).
Each killing test is an input on which the target and one lawful rival disagree, so it distinguishes the one from the
other. A survivor that no input distinguishes is not claimed as equivalent. It is left alone and labelled, since whether
it is equivalent is undecidable (Detective, README).

*What an \<Object> Is* uses Doyle's story for the same purpose. The curious incident is that the dog did nothing in the
night-time. A stranger would have set it barking, so its silence excluded a stranger and pointed to someone it knew
(Doyle, 1892; OBJ, §1.5). Carnap and Bar-Hillel made exclusion the measure of what a statement says: the content of a
statement is the set of possible states of affairs it excludes, within a space that a language lays out in advance
(Carnap and Bar-Hillel, 1952). The contradiction between two liked stories excludes every taste that hard-requires
either value of the dimension, and supports the strong hypothesis that the taste is not a function of it. What it says
is the size of what it excludes. A reader who treats a contradiction as the absence of an answer has thrown away the
statement.

The dog and Detective make one move, and this account measures it as SC measures it for programs. A test that kills a
mutant is a labeled example that distinguishes a target from one lawful alternative (SC, §2.4). A pair of liked stories that differ
on a dimension is a labeled example of the same kind. It distinguishes the true taste from the rival that says the
dimension matters, and a set of such pairs, chosen so that every rival is distinguished from the true one, is a
specification of the taste. The question the whole chapter asks then takes its exact form: what does it take to learn
the parameters that define a space, or a statement of truth, correctly, and in a way that can be told apart from every
other lawful interpretation? A rival that no example kills remains a degree of freedom, and a taste is exactly
specified when none remains.

Two conditions keep the statement exact. The first is that a dimension must be ruled for each story, and a ruling can
be a yes, a no or nothing said. Three claims on one question are different: evidence for, evidence against and nothing
said. A system that records nothing said as a no has made the move that a closed-world assumption makes, reading
silence as denial (OBJ, §1.12; Reiter, 1978). The fourth row of Figure 2 forbids it. The second condition is that a
contradiction licenses a hypothesis about one dimension taken alone. Dimensions interact. A staircase light has a
switch at the head of the stairs and one at the foot, and either switch alone says nothing about the lamp while the
two together say everything (OBJ, §1.6). A taste that depends on two dimensions jointly can show a contradiction on
each when the dimensions are read one at a time. That is no failure of the contradiction's message. It is the reason
the next move exists.

As more is told, the statements strengthen. Some rules are supported by every story told and are promoted to fact. The
connections between dimensions become rules in their own right. Suppose he loves an epic with a romance in it, an epic
without one and a classic with one, and rejects a science fiction story with one. Read dimension by dimension, the two
epics give a contradiction on romance, and by the third row we form the hypothesis that his taste is not informed by
romance. Read together with the genre, the same stories give something sharper: he does not hate romance, but
tolerates it in epics or classics, and not in science fiction. The dimension that looked uninformative alone is
informative in combination, and the connection between the two dimensions is itself a rule, one that explains the data
the pair of single-dimension statements could not. Among the rules that fit everything told, we look for the most
parsimonious connection that is lawful and coherent. Rissanen made the general point a principle of inference: of the
descriptions that account for a body of data, prefer the one that makes the whole description shortest, the
description of the rule included (Rissanen, 1978). A regularity that shortens the description is structure, and one
that does not is a coincidence. Warranted exceptions to such a rule are tolerated, and they do not kill it. Each of
these steps, the promotion of a rule to fact, the discovery of an interaction and the tolerance of an exception,
depends on a quantity the following sections define.

The account in this section is the one this chapter sets out. Specifying what a set of tellings licenses, as the ternary, as the union
and the common elements, and as the informative contradiction, is not a theorem of any of the papers cited here, and
no program among those described in §10 states it in these terms. The chapter treats it as the account to be
supported, and the parts that follow supply the quantities it needs. §11 counts it in a small case. Three neighbors
say pieces of it. The lexicon paper of SSL gives each coordinate of a definition a justified sign in $\{-1, 0, +1\}$
or leaves several possibilities open, and says that a zero is a substantive conclusion of orthogonality on that
coordinate (SSL-L, §1). OBJ gives the three claims on one question, and a constructed orthogonality that lets a claim
speak to one question and stay silent on another (§1.12). SC defines exactness as the distinction of the target from
every non-equivalent alternative (§2). The ternary is related to each and is identical to none.

How many tellings, and how many rulings, an exact statement takes is a question of counting, and counting needs a
measure. SC gives the measure for programs.

## 4. Specification Complexity

A program that returns the larger of two numbers passes a test: given 5 and 3 it returns 5. A program that returns its
first argument passes it too, and the test cannot tell the two apart. Add a second test, 3 and 5. The larger-of
program returns 5, and the first-argument program returns 3, and now they differ. The first test left a way the
program could go wrong without anyone noticing. The second closed it.

Specification Complexity makes that observation exact (SC, §2). Fix a program $P$ and a **mutation policy** $\mu$, a
rule that generates for each program a finite set $\mathrm{Mut}_\mu(P)$ of variants of it. For the larger-of program,
let the policy give three: return the first argument, return the second, and return the smaller. A test $t$ **kills**
a mutant $m$ if the two programs give different outputs on its input, $\mathrm{sem}(P, t.\mathrm{input}) \neq
\mathrm{sem}(m, t.\mathrm{input})$. Two programs are truly equivalent if they agree on every input, and the
non-equivalent mutants are the ones that remain. A suite of tests achieves **specification completeness**, written SC
= 1, if it kills every non-equivalent mutant. Then the **specification complexity** of $P$ under $\mu$ is
$$\sigma(P, \mu) = \min\{\,|T| : T \text{ achieves SC} = 1 \text{ for } P \text{ under } \mu\,\} \qquad \text{(SC, Definition 2.1)},$$
the size of the smallest suite that kills them all. In the example, 5 and 3 kills the second and the third mutant and
leaves the first. 3 and 5 kills the first and the third and leaves the second. No single input kills all three, and
the two together do, so $\sigma = 2$.

A mutant that survives is not evidence of a careless tester. It is a variant that computes a different function, and
no test in the suite tells it from the original. The program could drift in that direction and nothing would notice. A
surviving mutant is therefore a **behavioral degree of freedom** that the tests leave unconstrained, and the set of
survivors is a map of the dimensions along which the program's behavior is unspecified (SC, §1). The quantity $\sigma$
belongs to the program, relative to $\mu$, and not to a tester: it measures how hard the program is to specify, and
not how good a given suite is. All of this is exact for tests that return exact outputs and, for the theorems below
that equate $\sigma$ with other quantities, for programs over finite domains.

Some of its properties are the ones a complexity measure should have. A suite with one test for each non-equivalent
mutant always suffices, so $\sigma(P, \mu) \le |\mathrm{Mut}_\mu^{\neq}(P)|$ on finite domains with decidable equality
(SC, Theorem 2.2). If two programs are equivalent and a map between their mutants preserves equivalence, the
complexity of one is bounded by the complexity of the other, so $\sigma$ is a property of the computation up to the
structure of $\mu$, and is not invariant under arbitrary rewrites (Theorem 2.3; SC, §4.5). It is independent of Kolmogorov
complexity. There are programs with $K(P) = O(\log n)$ and $\sigma(P, \mu) = \Omega(2^n/n)$, as a pseudorandom
function is short and expensive to tell from its mutants. There are also programs with $K(P) = \Omega(2^n)$ and
$\sigma(P, \mu) \le 1$, as a long lookup table with one distinguishing input is long and takes a single test (Theorem
2.4). What $\sigma$ counts is how much of what a program contains is observable from outside. It satisfies Blum's
axioms, totality and decidability of the bound. "How hard is this program to specify?" is then a well-posed question
in the way that "how long does this program take to run?" is (Theorem 2.5). The paper notes that the finite case is
nearly trivial and that the substantive case needs a finite obstruction certificate. And it separates easy from hard
by an exponential. There are $2^{2^n}$ Boolean functions on $n$ inputs and a suite of $k$ tests distinguishes at most
$2^k$ classes, so some programs need $\Omega(2^n/n)$ tests, while programs whose behavioral dimensions are independent
can be specified one dimension at a time with $O(\mathrm{poly}(n))$ (Theorem 2.6). Shannon's counting shows that most
functions are hard to compute. The same count shows that some programs are hard to specify, and the programs with
independent behavioral dimensions are not.

The number $\sigma$ is also a number that other fields already compute. Teaching dimension, in learning theory, is the
fewest labeled examples that single out a target concept in a class (Goldman and Mathias, 1996). A test that kills a
mutant is a labeled example that distinguishes the target from it, and a minimum suite that achieves SC = 1 is a
minimum teaching set. The two are equal, and not merely close:
$$\sigma(P, \mu) = \mathrm{TD}\big([P]_\mu\big) \qquad \text{(SC, Theorem 2.7 = 4.2)},$$
for programs over finite domains with faithful oracles, where $[P]_\mu$ is the semantic equivalence class of $P$ in
the concept space that $\mu$ induces. There is a bijection between teaching sets and specification-complete suites
that preserves cardinality. Four more fields name quantities that equal it, and Table 1 lists the five (SC, §4).

| Field | Quantity | SC theorem | Source |
|---|---|---|---|
| Learning theory | Teaching dimension | 4.2 | Goldman and Mathias (1996) |
| Exact learning | Query complexity of an Angluin-style exact learner, up to the set-cover logarithmic factor | 4.3 | Angluin (1988) |
| Property testing | Queries to test identity against every non-equivalent mutant | 4.4 | Blais et al. (2012) |
| Coding theory | The local testability parameter, with programs as codewords and mutations as errors | 4.5 | Goldreich and Sudan (2006) |
| Complexity theory | Membership in SpecP, the programs with $\sigma$ polynomial in the domain's size | 4.6 | SC |

*Table 1.* The Five-Field Identification. Each field defines a natural parameter, and each counts the same combinatorial object: a minimum set of constraints that pins down a function's identity in a space of alternatives. The identifications are exact for finite-domain programs with faithful oracles, with the exact-learning edge holding up to the set-cover logarithmic factor, and SpecP is a membership class that SC relates to P/poly in Regime A. At least three of the edges between the fields had precedents in the literature. SC's abstract and introduction list the five with the certificate size for semantic uniqueness in the place of exact-learning query complexity, and SSL's framing document, skeleton and benchmark repeat that list; the table follows the theorems of SC's §4.

SC states that a theorem about one of the five carries to the others along these identifications, for the settings
above. A bound proved for teaching sets is then a bound on the queries an exact learner must make, up to the set-cover
factor, and on the checks an identity test needs. In particular the exact-learning edge (Theorem 4.3) says that a
greedy tester, which at each step chooses the test that kills the most survivors, is an Angluin-style exact learner
whose number of queries equals $\sigma$ up to the logarithm that set cover costs. Membership queries, on this reading,
are single tests, and equivalence queries are runs of the whole suite against a mutant.

Everything above is relative to $\mu$. A coarse policy yields a lower $\sigma$ and a fine one a higher, and the choice
of policy decides what "specification" means: a coarse policy asks whether a program computes roughly the right
function, and a fine one whether it computes exactly this function in exactly this way. SC does not give a canonical
policy. It also states what it lacks: gate bases in circuit complexity are related by polynomial simulation, and no
theorem of that kind is known for mutation policies. Proving or disproving one is the central open problem of the
framework (SC, §2.3). What the paper does prove is that the regime a policy puts a program in follows from a symmetry.
The **mutation symmetry group** $G_\mu$ is the group of permutations of the input domain $D$ that commute with the
mutation operator. If $G_\mu$ is large, with $|G_\mu| \ge |D|!/\mathrm{poly}(|D|)$, then $\sigma(P, \mu) =
O(\mathrm{poly}(|D|))$ for every $P$, and the system is in Regime A. If it is small, with $|G_\mu| \le
\mathrm{poly}(|D|)$, then some programs in Regime B have $\sigma(P, \mu) = \Omega(2^{|D|}/|D|)$ (Theorem 4.1). We
state it as SC writes it, with $|D|$ in the exponent. SC's Theorem 2.6, for Boolean functions of $n$ inputs, is written
$\Omega(2^n/n)$. Two systems with the same number of mutants can have opposite regimes, one that swaps gates inside a circuit and one
that flips single input bits. What decides is neither
the number of mutants nor the size of the program. It is the symmetry of the operator, which turns a local observation
into a global constraint when it is large and leaves each observation local when it is small.

The theorems of this section are **proved**. They are formalized in Lean 4 with Mathlib, in about ten thousand lines
whose theorems carry the Lean names listed in the paper's Appendix B, and they hold for the setting stated: finite
domains, faithful oracles, and a fixed policy. Three statements are not proved and the paper says so. That $\sigma$ is
robust across policies is open. That $\sigma$ is a formal measure of the gap between statistical and exact learning,
in the sense of a reduction to the exact-learning framework of György and colleagues (2025), is a conjecture the paper
regards as promising and does not claim to have established. And the relation of SpecP to the standard complexity
classes in Regime B is open. What the reading offers, with those limits, is this, in SC's words (§4.3). A program with
$\sigma = 1$ is identified exactly by a single example, and the statistical and the exact learning tasks coincide. A
program with $\sigma = k$ may be easy to identify approximately and takes $k$ constraints to identify exactly, and
$\sigma$ is "the quantitative distance between approximately knowing what a program does and knowing exactly." The
paper says in the same section that the formal reduction that would make this a measure of the gap is a conjecture.

Return to the man who loves *Beowulf*. Take his taste as the program. The tastes that tell stories apart as lawfully
as his does are its mutants, and a liked story that separates his from a rival is a test. The ternary statement of §3
is then a kind of test: a pair that disagrees on a dimension kills the rival taste that says the dimension decides.
This carries the mechanism of this section from programs to the readings of stories, and the carrying is what SSL
does. It is asserted, and §6 states how. First the dynamics of a specification, which SC proves for programs and which
the transport inherits, must be seen.

## 5. How a Specification Settles

Anyone who has built a test suite knows that its first tests do the most work. One test kills a dozen mutants at once,
because the mutants shared a fault, and the last few tests kill one mutant apiece, and take the longest to find. SC
turns that experience into dynamics (SC, §3).

A **specification trajectory** is a chain of suites $T_0 \subset T_1 \subset \dots \subset T_n$ with $T_0 = \emptyset$
and $T_n$ achieving SC = 1. The killed set $K_i$ of the suite $T_i$ can only grow, and the survivor set $S_i =
\mathrm{Mut}_\mu^{\neq}(P) \setminus K_i$ can only shrink, down to $S_n = \emptyset$. The specification score
$\mathrm{SC}_i = |K_i|/|\mathrm{Mut}_\mu^{\neq}(P)|$ runs from 0 to 1. The natural way to build a trajectory is
greedy: at each step take the test that kills the most survivors. Three results say how greedy settles, and they are
the standard analysis of greedy set cover (Chvátal, 1979), which SC applies to a new object, since specification
trajectories are set cover instances.

At any step there is a test that kills at least a $1/\sigma$ share of what remains. If $T^*$ is a suite of the optimal
size $\sigma$, its $\sigma$ tests together kill every survivor, so by pigeonhole one of them kills at least
$|S_i|/\sigma$, and greedy does at least as well (SC, Theorem 3.1). Each step then removes at least a $1/\sigma$ share
of what is left, and the survivors decay geometrically:
$$|S_i| \;\le\; |S_0|\Big(1 - \frac{1}{\sigma(P,\mu)}\Big)^{i},$$
and the theorem states that all mutants are killed after at most $\sigma \ln |S_0|$ steps (Theorem 3.2). Its proof uses
$(1 - 1/\sigma)^i \le e^{-i/\sigma}$ and the condition $|S_0|e^{-i/\sigma} < 1$, which, survivor counts being integers,
leaves none. The rate $1/\sigma$ is the characteristic timescale of specification: a program of low $\sigma$ settles
fast. Greedy uses at most $\sigma \cdot H(|S_0|)$ tests, with $H$ here the harmonic number, within an
$O(\ln n)$ factor of the best possible (Theorem 3.3).

The same dynamics has an information reading. Write $H_i = \log_2 |S_i|$ for the **specification entropy** at step
$i$, as SC defines it: the uncertainty that remains about the program's identity among its mutants, where $S_i$ holds
the surviving non-equivalent mutants and the program itself is not among them. It never rises along a trajectory, and
SC writes that for the greedy one $H_0 = \log_2 n$ and $H_n = 0$ (Theorem 3.7). Each greedy test carries at least
$\log_2\big(\sigma/(\sigma-1)\big)$ bits of specification information, and the whole specification takes exactly
$\log_2 n$ bits, where $n$ is the number of non-equivalent mutants (Theorem 3.8). SC's argument for the total is a
telescoping sum, which it writes as $\sum_i \log_2(|S_i|/|S_{i+1}|) = \log_2(|S_0|/|S_n|) = \log_2 n$. Add the cost of
the tests still to come and the entropy becomes a free energy, $F_i = H_i + \sigma\, r_i$, with $r_i$ the number of
tests remaining (Definition 3.10), and greedy lowers it at every step by at least the minimum above, $F_{i+1} \le F_i -
\log_2\big(\sigma/(\sigma-1)\big)$ (Theorem 3.11). SC reads this as variational inference: the algorithm minimizes a
functional over the space of suites.

The dynamics changes character partway through. There is a critical step $i^*$ before which every test kills at least
two survivors, $\Delta K_i \ge 2$ for $i < i^*$, and $i^* \le |S_0| - \sigma$ whenever $|S_0| \ge 2\sigma$ (Theorem
3.4). Before $i^*$ mutants die in correlated clusters, since one test kills several that fail together. After $i^*$
each survivor needs a test of its own. The first phase is efficient and the second is expensive, and the step between
them is a transition set by the structure of the survivors and not by the choice of testing strategy. Along the way the
largest disagreement probability among the survivors falls and the smallest rises, so what remains grows uniformly
harder (Theorem 3.13). SC then names a transition point $i_{AB}$, before which the system operates in Regime A and from
which it operates in Regime B (Theorem 3.14), and at it the survivors divide into an easy part, in which a test still
kills two or more survivors at once, and a hard part, in which every test kills at most one, and no test crosses
between them (Theorem 3.15). SC says that Theorems 3.14 and 3.15 establish that the phase transition of Theorem 3.4 is a
structural transition and not only a change of rate; it does not state that $i^*$ and $i_{AB}$ are the same step.
Theorem 3.9 bounds greedy by $\sigma \cdot H(|S_0|)$ tests, and random testing from below by $\lceil 1/(2\delta_{\min})
\rceil$ with probability at least $3/4$, where $\delta_{\min}$ is the least disagreement probability among the
non-equivalent mutants. SC's text adds that in Regime A random testing is polynomially competitive with greedy, and
that in Regime B $\delta_{\min}$ can be exponentially small.

SC reads the transition through exact learning (§4.3). In the bulk phase each test eliminates correlated mutants, so
it is performing statistical learning: one observation constrains many alternatives at once. In the tail phase the
survivors are effectively independent, the correlations are exhausted, and the tester must identify each remaining
degree of freedom individually, which is exact learning. The step $i^*$ is where the problem shifts from the first to
the second, and $\sigma$ measures how many degrees of freedom must be resolved in the exact regime. That is why the
last few mutants are disproportionately expensive. They are expensive because the problem has changed character, and
not because the tester lacks ingenuity. We state the status of this plainly. Theorem 3.4 is **proved**. The reading of
its two phases as statistical and exact learning is an **interpretation** the paper attaches to the theorem, and not a
separate theorem; SC speaks of statistical and of exact learning, and does not use the term PAC. The formal reduction
of $\sigma$ to the exact-learning model of György and colleagues is, as §4 said, a **conjecture**.

Two programs can have the same $\sigma$ and settle differently. In one, each test eliminates a predictable share of
the survivors. In the other, long plateaus are followed by sudden collapses, because entangled concerns keep the
survivors alive together. SC measures the difference with the stability of a trajectory, $\mathrm{Stab}(S,n) =
\frac{1}{n}\sum_{i=0}^{n-1} \lvert \Delta K_{i+1} - \Delta K_i \rvert$, the mean change in how many mutants a step
kills, and proves for a greedy trajectory that $\mathrm{Stab}(S,n) \le (|S_0|/n)\,(1 + 1/\sigma)$ (Theorem 3.5). SC
reads a low value as nearly independent dimensions and a high one as entangled concerns, and draws the practical
consequence that the tail begins early where the concerns are tangled. A function whose arithmetic, conditional and
string mutants all survive together has mixed concerns that it should not, and decomposing it along its surviving
categories lowers $\sigma$ for each component. Independently testable components are, by construction, those whose
complexity adds and does not multiply.

A test that adds nothing can be named. A test is **redundant** exactly when its information gain is zero, that is,
when it kills no survivor that the suite did not already kill. Greedy never selects one, so its redundancy ratio is 0,
and for a trajectory that reaches full specification the ratio converges to 1 as tests are appended (SC, Theorem 3.12).
The paper's comment on the second statement is that once SC = 1 is reached every further test is redundant: the
program's behavioral identity has been determined, and further observations add nothing. We use this in §9.

Specifications compose. For programs $A$ and $B$, the complexity of the composition satisfies
$$\sigma(A \circ B, \mu) \;\le\; \sigma(A, \mu) + \sigma(B, \mu) + \gamma(A, B), \qquad \gamma(A,B) \ge 0,$$
where $\gamma$ is the **composition gap**, and $\gamma = 0$, so complexity is additive, when $A$ and $B$ are
specification-independent: no mutant of one can be told apart only through its interaction with the other (Theorem
3.16). The gap is bounded by the number of interface mutants, those whose distinguishability depends on the
interaction itself (Theorem 3.17). Suppose modules agree on their shared interfaces, the **sheaf condition**: local
data that agree on overlaps glue into global data (§5.1). Then local specifications compose additively,
$\sigma_{\mathrm{global}} \le \sum_m \sigma_{\mathrm{local}}(m)$ (Theorem 5.2). When the condition fails, the penalty
is bounded by the **obstruction class** $\mathcal{O} = \sum_{(i,j)} \gamma(i,j)$ (Theorem 5.3, Definition 5.4), and
$\mathcal{O} = 0$ exactly when the condition holds (Theorem 5.5). If the sheaf condition holds and every module is
covered by some agent's effort, global SC = 1 is achieved (Theorem 5.6). Convergence survives agents that communicate
asynchronously and lossily, provided the killed set only grows and every interface mutant is eventually observed by
some agent (Theorem 5.7). The paper states this for modules of a program. It says nothing of stories, and we do not
claim that it does. We note only that the shape is the one a story of stories has. Readings made apart that agree
where they overlap compose, and where they fail to agree the failure is a quantity that can be counted.

The theorems of this section are **proved** in Lean 4, under the assumptions of §4. Theorems 3.1 to 3.3 are the
standard greedy analysis applied to a new object, and the paper claims the application and not the technique. The
reading of Theorem 3.4 is an interpretation. The Lyapunov property of the survivor count is, in the paper's words, a
remark and not a theorem, since it follows directly from the definitions.

Carry the dynamics to the man and his stories. If each liked story is a test on the space of tastes, the first stories
told remove many rival tastes at once: every rival that the shared dimensions already exclude falls together. That is
the bulk. Later stories find that each remaining rival differs from the true taste in a way no earlier story touched,
and each needs a telling of its own. That is the tail, and the point at which the stories stop helping one another is
the point at which a taste has to be specified exactly. The carrying of the theorems from programs to meanings is the
homology of SSL, and it is the subject of the next section.

## 6. Semantic Specification Learning

A sentence says *she walked to the bank to deposit her wages*. The word *bank* has several senses, and nothing in the
word picks one. The words around it do. *Deposit* and *wages* are financial, and a reader who holds the genealogy of
the word, the chain of kinds that each sense belongs to, finds that only one sense of *bank* stands in that company
(SSL-CE, Parts 0 and 1). The reading was fixed by structure, before any fact was told. We call that the **static
prior**. What the structure fixes is not everything, and SSL asks how much it fixes, what remains, and how learning
proceeds from there.

SSL answers by a transport. It performs a noun substitution on Specification Complexity, and says that nothing in the
machinery breaks while only the vocabulary changes (SSL-CF, "The Homology"). Table 2 gives the rows.

| Specification Complexity (programs) | Semantic Specification Learning (texts) |
|---|---|
| program identity | a text's meaning |
| surviving mutant, an unconstrained behavioral degree of freedom | a candidate reading that the naive read leaves open |
| a test that kills a mutant | the meta-narrative context that fixes a reading |
| $\sigma$, the minimum number of tests to zero entropy | $\sigma_{\mathrm{sem}}$, the semantic teaching dimension |
| the surviving mutant is the signal of the unconstrained | surprise, the divergence of naive from contextual reading, is the signal of a resolved degree of freedom |

*Table 2.* The homology of Specification Complexity and Semantic Specification Learning, from SSL-CF.

That the noun translation preserves the theorems is **asserted**. SSL says that the homology is argued, and not
re-proved in conceptual space (SSL, §9.1). What is proved is the part of the apparatus that does not depend on the
translation, and the rest of this section keeps the two apart.

The count needs a set to count in. For a text $T$ the neighborhood $N(T)$ holds the candidate readings, and the
entropy is $H(N) = \log_2 |\text{surviving candidate readings}|$ (§2). Three conditions make the count well-posed:
$N(T)$ must be finite, the same under paraphrase, and a sound and complete enumeration of the lawful readings. Each
has a machine-checked core in Lean (`neighborhood_finite`, `sigma_sem_paraphrase_invariant`,
`enumeration_sound_complete`), and the operators of the sentence-scale engine that enumerates readings, GSE, are
checked to generate the whole paraphrase orbit (`gse_enumeration_complete`, `gse_paraphrase_complete`), leaving three
isolated, code-checkable properties of the compiler. Whether the enumeration finds every lawful reading in practice is
a question of fidelity, and a measured one: SSL reports full candidate recall on a first at-scale test, and says that
this is a measurement and not a proof of fidelity at all scales (SSL, §9.1). If the enumeration missed a lawful
reading, the count would overstate certainty, and $\sigma_{\mathrm{sem}}$ would report a false SC = 1.

With the neighborhood fixed, the **semantic teaching dimension** of a reading $m$ is the size of the smallest set of
context constraints that leaves exactly $m$ among the candidates,
$$\sigma_{\mathrm{sem}}(m) = \min\,\{\,|S| : \text{the readings consistent with } S \text{ are exactly } \{m\}\,\},$$
and that of a text is the worst case over its readings, $\sigma_{\mathrm{sem}}(T) = \max_{m \in N(T)}
\sigma_{\mathrm{sem}}(m)$ (SSL, §2.2). SSL presents it as the port of $\sigma$ under the homology of Table 2, and the
statement that it is one quantity with $\sigma$ rests on that homology, which is **asserted**. The two are defined over
different objects. SC's $\sigma(P, \mu)$ is the size of the smallest suite that kills every non-equivalent mutant of one
program under one policy. $\sigma_{\mathrm{sem}}(m)$ is the size of the smallest set of context constraints that leaves
one reading of a text among its enumerated candidates, and $\sigma_{\mathrm{sem}}(T)$ takes the worst case over the
readings. Their entropies also differ in what they count. SC's $H_i$ counts the surviving non-equivalent mutants, and
the program is not among them. SSL's $H(N)$ counts the surviving candidate readings, the intended reading among them,
and is 0 when one survives. SSL-B measures $\log_2(1 + |\text{surviving readings}|)$, a form that includes the target. ESL,
which works over programs, writes $\log_2|\{f\} \cup \text{survivors}|$ (ESL, §2.3), which also includes it. SSL, §6.4, calls $\sigma$ a Blum
measure over a sequence of constraints, a computable count of resources, in contrast to Kolmogorov complexity, which is
a non-computable property of an output, and calls $\sigma_{\mathrm{sem}}$ its computable, resource-counting cousin;
SSL-B (Part 3) calls $\sigma_{\mathrm{sem}}$ a Blum-axiomatic quantity. That $\sigma$ satisfies Blum's axioms is SC's
Theorem 2.5, for programs over finite domains. On the tokens of a word-sense benchmark, the computed value equals the exact minimum
teaching set over the feature space the engine exposes (SSL-B, Part 6.2). That equality is **measured** and is
bounded to that space, and the benchmark says that the representational question, whether the space is the right one,
is not settled by it.

A small case shows the count. Suppose the neighborhood of *bank* in the sentence holds four readings: the financial
institution, the edge of a river, the tilt of an aircraft in a turn, and a stock held in reserve. The constraint that
the sentence speaks of a deposit leaves the institution and the reserve. The constraint that wages are paid in there
leaves the institution. Two constraints reduce four readings to one, so $\sigma_{\mathrm{sem}} = 2$ for the
institution, and the entropy falls from 2 bits to 1 and then to 0. The numbers are chosen for the example, and the
count is what SSL's $\sigma_{\mathrm{sem}}$ is.

**Understanding**, in this account, is a process and not a point. The $\sigma$-trajectory of a meaning is the ordered
sequence of context constraints that drives the entropy to zero, $H_0 > H_1 > \dots > 0$, each constraint removing the
candidates it is inconsistent with, as candidate elimination does in a version space (SSL, §2.3). A single reading is
the terminus of that sequence, and the sequence is what a reader does in arriving at it.

What a reader learns along the way is where the naive reading and the contextual reading disagree. SSL calls the
divergence **surprise**, and gives it three forms, each from a mature tradition (SSL, §3). In the Bayesian form it is
the divergence of the context-constrained belief from the naive one over $N(T)$,
$$S_{\mathrm{sem}} = D_{\mathrm{KL}}\big(P_{\text{context}}\,\|\,P_{\text{naive}}\big),$$
as the skeleton writes it, large exactly when the evidence forces a revision of belief (Itti and Baldi). In Lindley's form it is the information
of the reading actually realized, $H(\pi_{\text{naive}}) - H(\pi_{\text{context}} \mid r)$. In the code-length form it
is the saving, $\Delta L = L_{\text{naive}}(x) - L_H(x \mid H) = \log_2\big[p_H(x)/p_{\text{naive}}(x)\big]$, the
pointwise mutual information between reading and frame. The skeleton first said that the three coincide under
stateable conditions and not as a blanket identity. It now records that the code-length saving, the expected Bayesian
surprise and one mutual information are a single quantity, a theorem in Lean (`surprise_triple_identity`): the mutual
information between reading and context equals the context-weighted average of the divergences of each context's
posterior from the prior. The outcome-specific forms are the values that average is taken over. The paper adds a
neighbor that is also machine-checked. The discrete test of whether a degree of freedom is resolved and the continuous
measure of surprise are two readings of one Fisher information matrix, the matrix that says how sharply the data pin
down each parameter (`kl_eq_fisher_quadform`, `resolve_iff_surprise`). What remains open is the semantic transfer of
that parametric metric (SSL, §9.1). (The documents of SSL give the direction of the divergence in different forms. The
skeleton, in §3.2 and Appendix A, and the benchmark, in Part 0.5, write it as above, with the context-constrained
distribution in the first place. The Lean theorem averages, over contexts, the divergence of each context's posterior from
the prior. The framing document says in words that the divergence is "from the naive prior to the framed posterior" and
that the direction is pinned, and does not write the order.) Surprise is not a mood. It is the realized information of a degree of freedom that was resolved or opened.

**Learning** is the persisted shape of surprise. One surprise on one sub-reading is a shock. When the same shape of
divergence recurs across sub-readings, a rule can be induced that predicts it, and the rule changes what is surprising
next. SSL puts it in one line: learning is the shape, and not the shock (SSL-CF, "The Two Directions"). It adds the
negative half. You do not learn where your frame already predicts correctly. You learn at the residual, where the
current constraints fail, and the informative constraints are those that kill a candidate you did not know was alive.
Winston said it of his learner: the positive confirms, and the near miss teaches (§7). Genesis does it literally: a
candidate rule below threshold that meets a contradicting statement of the form *does not* is withdrawn before it ever
fires (SSL-CF, "The Genesis Mechanisms Already Running").

SSL names three regimes of information and says what each is.

| Regime | Semantic phenomenon | What carries it |
|---|---|---|
| Known knowns | The reading is fixed by structure | The enumeration $N(T)$, and the $\sigma_{\mathrm{sem}}$ trajectory |
| Unknown knowns | An expectation is violated, and the violation is the information | Surprise, as the divergence of the two readings |
| Known unknowns | A reading that structure does not fix, and that the system declines to fabricate | The remainder still to be told, and a certified abstention |

*Table 3.* The three information regimes, after SSL-B (Part 0.5) and SSL-CE (Part 3). Where the sources describe the third regime in two ways, as the remainder to be told and as a confident refusal to guess, both are given.

With the regimes named, the dynamics of learning can be written. Each epoch injects $N$ external facts, readings
revealed directly. A fact does not resolve only itself, since committed to the substrate it becomes context that
resolves other readings through the genealogy: readings the learner was never told. The entropy therefore falls by
more than the $N$ facts told. SSL's equation for the whole is the **Semantic Completeness Equation** (SSL-CE, Part 2),
$$\frac{dH}{dt} \;=\; -\!\!\sum_{v \,\in\, \mathrm{taught}(t)}\!\!\big(1 + \kappa(v \mid S_t)\big), \qquad H(0) = H_0,$$
with $S_t$ the set already taught and $\kappa(v \mid S) = \lvert \mathrm{cover}(v) \setminus \mathrm{cover}(S) \rvert$
the **marginal coverage** of $v$: how many still-unresolved readings its lineage discriminates. The lumped form is
$dH/dt = -(N + C(H))$, with $C(H) = \sum_v \kappa(v\mid S)$ the amplification that structure supplies; the summed form
lets the curriculum enter. The resolved-set function $f(S) = \lvert \bigcup_{v \in S} \mathrm{cover}(v) \rvert$ is
monotone and submodular, so $\kappa$ falls as $S$ grows, which is diminishing returns, and teaching by greedy maximum
$\kappa$, hubs first, is $(1 - 1/e)$-optimal for a fixed number of taught facts (Nemhauser, Wolsey and Fisher, 1978).
The three facts are **proved** in Lean (`coverage_submodular`, `marginal_antitone`, `greedy_coverage_bound`), for
coverage over a fixed structure.

SSL predicts two regimes of $C(H)$. It says that it inherits them from the homology with SC, from SC's greedy
convergence (Theorem 3.2) and from SC's bulk-to-tail transition (SSL, §2.5), and that the transition law is now proved
natively for readings, as the two Lean statements below. The words bulk and tail are SSL's own here: they name the
regimes of the amplification $C(H)$, where SC's name the steps before and after $i^*$ in which a test kills two or more
survivors. In the **bulk**, readings are correlated, one fact collapses a cluster, and the amplification is proportional
to what remains, $C(H) = \lambda H$, which gives
$$H(t) = \Big(H_0 + \frac{N}{\lambda}\Big)e^{-\lambda t} - \frac{N}{\lambda},$$
an exponential descent, with each fact buying more than itself. In the **tail**, readings are independent, nothing
propagates, $C(H) \to 0$, and $dH/dt = -N$: linear, and limited as PAC learning is, since each remaining bit must be
told. The transition between them is $H^*$, where structure stops doing the work and the statistical pole takes over.
The paper's answer to the question of what kind of curve this is, exponential, linear, PAC-bounded, is that it is each
in sequence, a convergence bounded by $H_0$, exponential in the bulk and linear in the tail, with the transition as
its seam (Figure 4). The unit throughout is that of $H$: the $1$ in $1 + \kappa$ is the told fact's own direct share,
and $\kappa$ is what it settles beyond itself.
```
 H
 H0 |*
    |  *
    |    *          Bulk: C(H) = lambda H; each fact buys more than one bit
    |       *
    |          *
 H* |             *  <- the seam: readings become independent
    |               .
    |                 .   Tail: dH/dt = -N; each remaining bit is told
    |                   .
  0 +---------------------------------------------- t
```

*Figure 4.* The completeness equation's two regimes. The curve falls steeply while structure amplifies each told fact, and linearly once nothing propagates. The drawing is schematic and carries no scale.

Some of this is proved. That the bulk is bounded, $2H^* \le M$ for $M$ reachable readings, and that what remains
decays geometrically when each step contracts it by a factor $1 - 1/\sigma$, are Lean theorems
(`resolution_bulk_bounded`, `resolution_greedy_decay`). Each is conditional: the first takes as its hypothesis that
every bulk step removes at least two readings, the second that each step contracts the remainder by that factor. SSL
calls them the ports of SC's `transition_step_properties` and Theorem 3.2. The functional form $C(H) = \lambda H$ is the mean-field case,
and the paper says that $C$ depends in fact on the connectivity of the genealogy and not only on the entropy that
remains. The prediction was then **measured** on a word-sense domain, where the knee was located and not assumed.
Under greedy teaching it falls near three percent of the curriculum, with about nine tenths of the entropy resolved
there, and the yield of a told fact drops by a factor of about twenty-eight. The paper corrects its own explanation of
that sharpness. It is the saturation of dense, overlapping coverage, and not a scale-free hierarchy of hubs, so that
no heavy-tailed premise is needed (SSL, §2.5).

Integrate the equation and a domain becomes a few numbers. $H_0(D)$ is the total semantic entropy: how much there is
to know. Completeness$(t) = 1 - H(t)/H_0$ is how far along the learner is, and the domain is solved at $H = 0$. The
**structural leverage** $L(D) = \int C\,dt\,/\,H_0$ is the fraction the substrate resolves without being told, and
$I_{\mathrm{solve}}(D) = H_0 - \int C\,dt$ is the information that must still be supplied after structure has done all
it can. With the transition $H^*$ they form the tuple $(H_0, L, H^*, I_{\mathrm{solve}}, \text{Completeness}(t))$,
which SSL presents as an explicit and measurable specification of what it takes to understand a domain completely
(SSL-CE, Part 3). It is relative to the substrate, the closed basis the domain is defined over, and SSL says that
relativity is the feature. Most consequential domains contain a well-defined artifact inside a messy, open field. The
theory does not claim the field. It claims the artifact, which is exactly what can be specified (SSL-CE, Part 0.5).

One constraint protects all of this. A frame that selects a reading must not remove the others, because a surprise has
to be able to break the story. SSL's **falsifiability lower bound** states it: a valid controller must leave
$\sigma_{\mathrm{sem}}(T \mid \text{meta-narrative}) > 0$, so that more than one lawful reading survives its priors. A
controller that leaves 0 is a self-fulfilling frame. SSL states two things that a reader should hold side by side. A
text resolves to zero entropy within each constraint frame that fixes it (§2; SSL-CF, "The Hinge"). And the bound is on
the controller, which sets the priors of the sub-frames, is "forbidden from suppressing the plural resolutions", and
must leave the other lawful readings expressible (SSL-CF, "The Controller's Falsifiability Constraint"; SSL, §4.3). SSL
calls the constraint frame that pins a reading a meta-narrative, and writes the bound as
$\sigma_{\mathrm{sem}}(T \mid \text{meta-narrative}) > 0$. The failure the bound guards against is this. A
controller sees giants because it decided in advance to see giants, as Don Quixote does, and every sub-reading
confirms it, the naive and framed readings never diverge, and the surprise channel reports nothing. SSL gives three signatures of it, and they agree. A self-confirming
query has expected information gain zero by construction, and a test whose every outcome leaves the decision unchanged
has a value of information of exactly zero. The frame is non-minimal in code length, since forcing the residual to
zero by inflating the model is memorization. And it has zero epistemic value. SSL states a four-way equivalence:
$\sigma_{\mathrm{sem}} > 0$ exactly when the information gain is positive, the epistemic value is positive and the
code is minimal. The pivot on which they turn is **proved**: a joint distribution has positive mutual information
exactly when the channel is not degenerate (`falsifiability_pivot`). The three reductions to the pivot are stated and
not separately formalized (SSL, §4.3 and §9.1). The bound is meant to be checked, and it was, on a small scale. Four
agent-driven narratives, *Hamlet*, *Oedipus Rex*, *Macbeth* and the Battle of Stalingrad, each resolved to
$\sigma_{\mathrm{sem}} > 0$ and to a range of readings. Three impersonal processes, the water cycle, plate tectonics
and photosynthesis, collapsed to 0, as the bound predicts for texts with a single lawful reading. The paper calls the
sample small, and the result is **measured**, not proved.

A learner of meaning now has a space of readings to count, a trajectory by which constraints narrow it, a signal that
says where the narrowing was surprising, an equation for how fast it settles and a floor beneath which a frame may not
push the plurality. What it does not yet have is what to do when a rule it holds meets a case that contradicts it.

## 7. Significance and the Warranted Exception

Suppose we have been told of four stories he loves, and none has a romance in it, and we have supposed that he
dislikes romances. The fifth story he loves has one. A rule held with confidence has met a case that contradicts it.
The rule can be dropped, the case can be set aside, or the rule can be kept with a limit. The choice is the subject of
this section, and the two ideas that bear on it are the revision of a rule by exception and the weighting of a
derivation by its significance.

Genesis revises by exception. A contradiction is a surprise, because the model broke here. The rule that produced the
expectation is revised from categorical to defeasible, so that it no longer claims universality. When the story
supplies a distinguishing feature, the engine records the exception as a censor of the form *R unless E*, and R is not
retracted (SSL-CF, "The Genesis Mechanisms Already Running"). That is defeasible revision by exception and not by
deletion. The general rule survives, the plural reading survives, and the exception is absorbed without collapsing
either. The converse is accrual. A relation that recurs across different actors makes the engine posit a rule, and
each recurrence raises the rule's weight, while a candidate that has not yet reached threshold and meets a
contradicting statement is withdrawn before it fires. The lexicon work of SSL records the cases a counterexample can
mean: an incorrect identity, an overbroad guard, a systematic exception, or a genuinely different sign (SSL-L, §3).
Which of these a given counterexample is remains to be decided, and nothing in the rule's history decides it alone.

Significance weighting measures how much one chain of reasoning is worth against another, for the engine's own
reading, and it measures with surprise (SW, §1). The significance of a derived fact is how improbable its
reconstruction chain is by idle coincidence, because a chain that is improbable and also coherent is the interesting
story. This is surprisal, $-\log P$, turned inward on the engine's own derivations and not only on its input. It is
not depth. It is depth weighted by the branching freedom that the universe of rules afforded. A long chain through
steps that were each forced is not surprising, and a short one that took a path among many open ones may be.

The weight is a bracket. Let a chain have $N$ hops, and let $C$ be the largest number of branches open at any hop of
the rule graph, and $b$ the mean. If every hop had the freest branching the graph allows, the improbability of a chain
would be $\prod_{i=1}^{N}(i \cdot C) = C^N N!$, and that is the ceiling of the improbability. If the branching were
constant, the number would be $b^N$, and that is the floor. In log space,
$$\text{floor} = N \log b, \qquad \text{ceiling} = N \log C + \log N!, \qquad \text{error} = \text{ceiling} - \text{floor}.$$
The true improbability lies in $[b^N, C^N N!]$, and where in the bracket is read off the real rule graph and never
asserted, a rule SW calls compute-not-impose. Correlation among the hops can only shrink the effective number of
independent choices, walking the ceiling down toward the floor as the chain deepens, and the estimate is worst exactly
where it is most relied on, so the engine reports the floor, the conservative reading (SW, §2). This is **built** and
**measured**.

The first thing the graph shows is that the mean branching of a narrative universe is less than one, while its rule
set is closed. Most derivable states are terminal: a character is dead, doomed or fallen, and nothing follows from it.
(Once the engine induces rules as it reads, the set is open, and the layer becomes a pressure toward long chains, SW,
§4.) Then $b^N$ falls as a chain deepens and a deeper chain scores as less significant, which is correct, since in a
universe of low branching and re-convergent paths a deep chain was nearly forced (SW, §3). The weight is a joint
diagnostic of the reading and of how rich the library of rules is, and it declines to manufacture significance that a
shallow library does not have. The chain-local form of the weight keeps what the global mean loses. The significance
of a derived fact $j$ is
$$\mathrm{sig}(j) = \sum_{a \in \mathrm{anc}_{\text{shortest}}(j)} \log \deg_{\text{out}}(a) \qquad (\deg_{\text{out}}(a) > 0),$$
the sum, over the ancestors the fact descended through along its shortest derivation, of the logarithm of how many
ways each could have gone on (SW, §8). A forced hop has out-degree one and adds nothing, as an entailed step should. A
chain rooted at a hub with many branches scores by that local freedom and not by the global average. OBJ states the
same quantity as $\sum_i \log_2 b_i$ over a chain's hops (§1.7), and the two are one quantity, written in bits or in
nats according to the base of the logarithm.

Raw depth weighted by branching still leaves a paradox: a deep chain of independent hops and a deep chain that
collapses a whole cluster of conclusions score alike, and they are not alike. SW resolves it with the marginal
coverage of SSL's equation (§6), taken over a different graph. In SSL, $\mathrm{cover}(v)$ is the set of readings that a
taught fact's IS-A lineage discriminates. In SW, a rule's coverage $\kappa(v) = |\mathrm{cover}(v)|$ is the size of what
is forward-reachable from $v$ in the graph of rules, and the marginal form is $\kappa(v \mid S) = |\mathrm{cover}(v)
\setminus \mathrm{cover}(S)|$ (SW, §5). SW carries the form over and measures it on its own graph, and finds that
SSL's constants do not carry (§8). A source hub such as *kill*, from which being dead, doomed, fallen and a tragedy follow, covers many nodes,
while a terminal state covers none. A deep chain that collapses a cluster has high $\kappa$, and is worth proposing as
a rule that compresses it. A chain of independent hops has low $\kappa$, and is left as the remainder to be told,
$I_{\mathrm{solve}}$ of §6. In the code-length reading, the rule earns its keep by the bits it saves. Significance is
therefore the prior for induction and the point at which induction stops, when $\kappa$ falls to zero. That is the
tail of §6 (SW, §7).

A last piece keeps the measure honest, and it explains what the fire of §1 meant by irrelevant bits drowning a story.
Some derived facts are structurally identical to signal at the level of the chain, and no composition of chain and
$\kappa$ can tell them apart. A parse that yields *woman —anger→ woman*, a reflexive fragment, has a chain and a
$\kappa$ like any other. SW's conclusion is that the signal-to-noise resolution is inherent in the spine, the
structure of the stated facts, and not statistical: an outside read of corpus frequencies is useful, and never the
fundamental resolution. A fact is **spine noise** if its verb is of low content, if its subject is a closed-class
function word, a bare determiner, or if a coordination placeholder stands in either role, or if its subject is its
object. Statives such as *becomes dead* are never floored. A weighted ranking then puts the spine-clean facts first
and sorts them by significance, so the order of the key is $(\text{spine-noise},\, -\mathrm{sig})$, and nothing is
dropped: noise is flagged and sunk (SW, §6). On a reading of the Battle of Stalingrad, nearly half of the facts that
looked like signal had parse fragments for subjects. Sinking them leaves what is significant at the top and what is
not in the record. This is **built** and **measured**, on narrative, and SW notes that on a corpus of software the
relation between being grounded and being an agent inverts, so that the floor's prescription is to be read as one for
narrative.

Now return to the romance. A rule, *he dislikes romances*, was confirmed by four stories with none and contradicted by
a fifth with one. In Regenesis a rule that is confirmed in some reads and contradicted in others is **oscillating**,
and it is treated neither as a rule to delete nor as a fact: it is an over-general law that holds in a sub-region, and
the oscillation announces where the boundary of that sub-region lies. The system looks for a type that separates the
cases. It collects the positive types shared by every confirming filler of the rule's slot and present on no
contradicting filler, and narrows the rule to the one it finds (SW, §16). SW's demonstration is a rule that anyone who
kills becomes fallen, confirmed on royalty and contradicted on a soldier who killed lawfully, which narrows to *the
victim is royalty*. Each narrowing is strictly more specific and so descends a finite lattice of types, which is why
the process terminates. Where no type separates the cases, the oscillation is logged, and the oscillation is the
finding. This is **built** and tested, on rules over stories.

The shape of the result is the shape of a taste that tolerates romance in epics or classics and not in science
fiction. The narrowing of a rule by the type that separates its confirmations from its exceptions is the built form of
"tolerated in these, not in those." We state the correspondence as a reading. It has not been demonstrated on tastes.

The other half of the statement, that a story can be so good that some bad parts are tolerated, concerns weighing. In
the account a story is read by its significant chains. A part that ranks low is sunk and kept, and the love attaches
to what ranks high. What remains is to set one violation against many confirmations, and that is built too, in
Homeostat's coherence meter. Homeostat is a separate system, in a different domain: it reads one person's observed
deviations against a web of couplings and ranks candidate mechanisms that could explain them, and it can read its
surviving structure through Regenesis (Homeostat, `ARCHITECTURE.md`, §5). Its meter takes the ternary of §3 as a
track record. Over the predictions a candidate makes, each is **confirmed**, **contradicted**, or **standing**, which
is to say that the candidate has no sign-definite opinion there, the informational zero. The track record is read as a
count of eliminations, and never as a vote (Homeostat, `meter.py`).

With $c$, $x$ and $s$ the three counts, $n = c + x + s$, and $m = 3$ outcomes, the meter is
$$\mathrm{meter}(c, x, s) \;=\; \frac{c - x}{\,n + m/2\,}.$$
It is the net confirmation of the Krichevsky–Trofimov predictor, the add-one-half estimator of a rate process over $m$
outcomes. The half added to each category cancels in the numerator, which leaves $c - x$, and the denominator $n + m/2$
carries the correction for a small sample. Four properties follow, and the code states each. A single confirmation
reads $1/2.5 = 0.4$, and two of two confirmed read $2/3.5 \approx 0.57$, below twenty of twenty, $20/21.5 \approx 0.93$,
so that a small sample is not trusted as a large one is. A standing outcome dilutes the score toward zero and never
subtracts from it, so a candidate that only abstains reads zero. One contradiction among many confirmations moves the
score a little and does not end it: nineteen confirmations and one contradiction read $18/21.5 \approx 0.84$, against
$0.93$ for twenty confirmations. And the calibration has a cost that the meter reports, the minimax regret of the
Normalized Maximum Likelihood distribution, $\tfrac{m-1}{2}\log_2 n$, which is $\log_2 n$ bits for $m = 3$
(Homeostat, `meter.py`). The ground of this is SSL, §9.3, which models the coherence track record as a rate process
over exactly these three outcomes, after Rissanen and Shtarkov, and states the optimality core of the regret bound,
`shtarkov_regret_lb`, as machine-checked: **proved**. The meter itself is **built** and tested in Homeostat.

Two limits of this belong to the same statement. The meter counts outcomes equally. It does not weigh a confirmation by
the significance of the chain that made it, and the significance of §7 enters Homeostat's ranking elsewhere, as
coverage, the hard factor of a blend in which coherence and the meter are soft refinements (Homeostat,
`ARCHITECTURE.md`, §5). And Homeostat keeps a hard veto beside the soft score: a candidate is censored if it has even
one contradiction, because its requirements then demand both directions, and the meter is the soft-rank sibling of that
veto. The meter ranks, and the veto eliminates.

Regenesis carries the rest of the machinery for the exception, in its own terms. A held fact and its derived negation
that coexist in a closure are a retraction, the belief-revision event that SSL calls a surprise, and the engine logs
the pair (Regenesis, `matcher.py`, `retractions`). A presumption, the leap of the *must* mood of §10, is a defeasible
leaf: it carries a mark, it is retractable if later contradicted, and it is never fed back as a premise, so a
deduction does not rest on it. A censor can veto a presumption as it vetoes a deduction. A candidate rule that was
confirmed in one read and contradicted in another is oscillating and is specialized to a guard, as above. Oscillation
there is a Boolean property of a candidate, a confirmation and a contradiction each seen at least once, and a
candidate is not scored by how many of each.

One veto remains. When the corpus fixpoint of §10 meets a promoted rule whose consequent is contradicted in any read,
or forbidden by a censor, it demotes the rule, and a demoted rule is never promoted again (Regenesis,
`promotion_ledger.py`, `_demotion_keys` and `corpus_fixpoint`). That gate is a single veto, and it does not weigh one
contradiction against the confirmations that promoted the rule. The meter is not used there. Regenesis does not import
Homeostat, and Homeostat uses Regenesis. So the calibrated tolerance of a warranted exception is built in Homeostat,
over candidate mechanisms, and the tolerance of an exception by specialization is built in Regenesis, over promoted and
candidate rules. Joining the meter to the demotion of a promoted rule is not built.

How a rule that has survived its exceptions becomes a fact, and what that requires, is the next section.

## 8. Promotion, Bridges and the Guard

As more is told, some rules are supported by every case and are promoted to facts, which SW's machinery implements as
the promotion of a rule into the engine's persistent library, and the connections between dimensions become rules of
their own. What makes a candidate rule admissible as a fact, and what that does to the dynamics of §6, is the subject
of the second part of SW, which concerns what happens when a reader holds not one story but a corpus (SW, §10). Read
singly, a story teaches nothing to the next: what the engine induces from one reading is returned with that reading
and dies with it. The corpus layer closes that gap.

The equation of §6 describes a learner taught from outside. $N$ facts arrive each epoch and structure amplifies them
by $C(H)$. SW adds a term for a corpus that teaches itself,
$$\frac{dH}{dt} \;=\; -\big(N_{\mathrm{ext}} + N_{\mathrm{ind}}(H) + C(H)\big),$$
where $N_{\mathrm{ind}}(H)$ is the rate at which admissible promotions occur when $H$ remains (SW, §11). The two
amplifiers are different in kind. $C(H)$ amplifies within a text, through the structure that one reading brings.
$N_{\mathrm{ind}}(H)$ amplifies across the population, through rules that no single reading supports. They are
coupled, since a promoted rule is itself an edge in the graph, so it raises coverage, and coverage feeds $C$. SW reads
this extension as pricing the regime that SSL names, the unknown knowns of Table 3, as latent structure that lies
across stories, and says plainly that this reading is its own move and not a claim of SSL. It is **asserted**.

What must still be told splits accordingly:
$$I_{\mathrm{solve}}(D) = I_{\mathrm{ind}}(D) + I_{\mathrm{ext}}(D), \qquad L_{\mathrm{ind}}(D) = \frac{I_{\mathrm{ind}}}{I_{\mathrm{solve}}},$$
with $I_{\mathrm{ind}}$ the part the corpus can teach itself and $I_{\mathrm{ext}}$ the part a teacher must supply,
and $L_{\mathrm{ind}}$ the self-teaching fraction (SW, §12). The first part is latent and unreachable in any one read:
story A alone does not support the law, and A through N together do. A common frame, as Genesis's corpus tool computes
it, can recognize that the Crimean War and *Macbeth* are both tragedy-shaped. $I_{\mathrm{ind}}$ is the information of
the law that makes them so, and the corpus fixpoint of §10 is the operator that extracts it. The extended
specification of a domain is the tuple $(H_0, L, L_{\mathrm{ind}}, H^*, I_{\mathrm{ext}})$. This is **conjecture**: SW
says that nothing in these sections is proved. What is built is a coverage analogue of $L_{\mathrm{ind}}$, the share
of the candidates' $\kappa$ that is spine-confirmed, operationalized in units of coverage and not in the bits of SSL,
which are a later target.

Whether the extension's central quantity means anything depends on the guard. A rule that the engine confirms from its
own derivations reduces $H$ by construction while carrying no information. The descent would look fast and mean
nothing, and $L_{\mathrm{ind}}$ would tend to one vacuously. SW's conclusion is that without the guard
$N_{\mathrm{ind}}$ and $I_{\mathrm{ind}}$ are not merely unsafe but undefined, so that the guard is a condition of
well-definedness on the mathematics and not only of caution (SW, §14). A case shows the vacuity. The engine reads a
killing and derives that the victim is dead. If it then counted that derived fact as confirmation of the rule that a
killing makes its victim dead, every story in which the rule fires would confirm it, and the rule's support would grow
with the number of times it had been used and not with anything the stories said. It is the same principle OBJ states
for a memory in general: only a signal independent of the memory can teach it. With $X$ the truth, $K$ the memory, $Y$
the candidate and $R = g(K, Y)$ the memory's own answer,
$$I(X; K, Y, R) = I(X; K, Y),$$
since $R$ is computed from what $K$ and $Y$ already hold, and nothing computed from them says more about $X$ than they
do (OBJ, §1.14). A call that the memory and the candidate fix teaches nothing either, since $I(X; T \mid K, Y) = 0$
for it.

A promotion is admissible, in SW's terms, when its confirmation is sourced from the stated spine and the corpus still
admits plural lawful readings after the promotion, $\sigma_{\mathrm{sem}}(D \mid P \cup \{r\}) > 0$. The code adds a
third condition, that the rule's marginal coverage is positive, so that a candidate which recurs but re-derives only
what was already reachable is not promoted. The first condition is structural and not a matter of discipline. The
engine takes a fact to be anticipated only if it is derived and a corroborating fact stands in the stated spine, that
is, in the facts the text asserts. The stated spine and the derived facts are different sets, so the engine cannot
confirm a rule from its own output, since the shape forbids it. Corroboration is lenient about the copula, so that
*Duncan is dead* corroborates *Duncan becomes dead*. The second condition rests on the falsifiability bound of §6,
whose pivot is proved. In the code it is implemented as a plurality count, whether more than one reading survives the
rules, which stands in for $\sigma_{\mathrm{sem}} > 0$. Two statements about it are **proved**, as Lean theorems
inherited from SSL: if every hypothesis answers every query alike then two distinct hypotheses cannot be told apart
(`self_confirming_cannot_certify`), and the pivot of §6 (`falsifiability_pivot`). That confirmation by one's own
output makes $I_{\mathrm{ind}}$ undefined is **asserted**; its Lean target is listed and unproved. The guard's
structure is **built** and tested.

The deepest finding of SW is negative, and the guarantees of §6 are where it bites. They hold for coverage $f(S) =
|\bigcup_{v \in S} \mathrm{cover}(v)|$ over a **static** structure, in which $\mathrm{cover}(\cdot)$ does not depend
on the chosen set. In the corpus loop it does. A promotion adds an edge to the graph that $\kappa$ is read from. Let
cluster $A$ reach a node $x$ by a rule $r'$, and let cluster $B$ be disconnected from $A$. Let $r$ be a **bridge**, an
edge from $x$ to $B$. With nothing yet chosen, adding $r'$ covers $x$ and $A$'s small downstream, and the gain is
small. With $r$ already chosen, adding $r'$ reaches $B$ through $x$ and the gain is large (Figure 5). So for $S
\subseteq T$,
$$f(T \cup \{r'\}) - f(T) \;>\; f(S \cup \{r'\}) - f(S),$$
and diminishing returns fails. The gain is super-additive, and $r$ and $r'$ are complementary and not redundant (SW,
§13).
```
   cluster A                          cluster B
   [ a1  a2 ]  --- r' --->  ( x )  --- r --->  [ b1  b2  b3  b4  b5 ]

   Nothing chosen yet.  Adding r' reaches x and A's small downstream:           gain small.
   r already chosen.    Adding r' reaches x, and through r all of cluster B:    gain large.
```

*Figure 5.* The bridge counterexample. The gain from $r'$ grows once $r$ is in place, so the two rules are complementary.

This is no edge case. The cities move, in which *gain-structure* and *navigable* together give *computable*, is the
target shape of the machinery: a rule learned from two instances that fires cold on an unseen domain, and that joins
two clusters that were apart. It was learned in an earlier proof packet, outside Regenesis. SW's view is that every
deep inference worth having is a bridge of this kind, so that the cases that violate submodularity are the interesting
ones. The staircase light of §3 is the extreme case of the synergy, where neither switch says anything alone. Here it
is in what becomes derivable and not in bits (OBJ, §1.7).

SSL did not meet the counterexample because its graph was dense and connected, with almost nothing left to bridge.
SW's conclusion is that the structure of its results transfers and the constants do not. What survives is
monotonicity, since reachability under a forward closure never shrinks when an edge is added, and submodularity away
from bridges, within a connected component. The right object for the rest is bounded curvature, or a bounded
**supermodular degree** $d$ (Feige and Izsak). SW's conjecture is that rule-graph coverage under promotion is monotone
with $d$ bounded by the number of promotions that join previously disjoint components, and that greedy
maximum-$\kappa$ promotion keeps an approximation guarantee that degrades in $d$ and recovers $(1 - 1/e)$ at $d = 0$.
SW states this as a **conjecture** (§13), and its status list (§15) names `bridge_curvature_bound` as an asserted Lean
target as follows: greedy maximum-$\kappa$ retains a guarantee degrading in the supermodular degree $d$, and $d = 0$
gives $(1 - 1/e)$. A Lean file of that name is in the SSL proofs. Its statement is this: for real numbers $\mathrm{opt}$
and $\mathrm{gap}_i$, if the gap begins no larger than $\mathrm{opt}$ and contracts at each step by the factor
$1 - 1/((d+1)k)$, then after $k$ steps
$$\mathrm{opt} - \mathrm{gap}_k \;\ge\; \big(1 - e^{-1/(d+1)}\big)\,\mathrm{opt}.$$
The file's hypotheses are about a sequence of numbers and mention no graph, coverage or promotion.

The measurement SW makes of it describes the graph. On six real readings, among them *Macbeth*, *Hamlet*, the Crimean
War and the Battle of Stalingrad, the rule graphs are fragmented, with from fifteen to twenty-six components and the
largest holding a half of the nodes, so $d$ is bounded, statically, by the number of components less one, a number in
the tens and not zero. The $(1 - 1/e)$ needs $d = 0$, and the measured graphs are far from it. There is a bulk, with
between a half and seven tenths of coverage reached early, so the loop is not starved. But the constants measured on
the dense graph do not carry: the knee falls three to twelve times later in the curriculum than the three percent of
§6, and the drop from bulk to tail is three and a half to eight times where SSL found twenty-eight. SW's instruction
follows from it, that the promotion machinery is not to be shipped citing the greedy bound, and its prediction, which
is untested, is that if induction connects the graph, $d$ falls and the guarantee strengthens. On *Macbeth*, promoting
the bridge that leads from *aid* to *ascendant* raises the coverage of sixteen other nodes. This is **measured**.

A rule that has been admitted is a fact within the corpus. A fact that no longer helps is a different matter.

## 9. What May Be Forgotten

The first two parts of SW generate meaning: they accumulate $\sigma$. The third runs the same invariant backward.
Given the structure accumulated, it prunes it to raise the signal-to-noise of what remains (SW, §17).

Forgetting is safe when it preserves what was specified. SW transports two results of SC for the purpose.
Representation independence says that if two programs are equivalent and a map between their mutants preserves
equivalence, then $\sigma(P_1, \mu) \le \sigma(P_2, \mu)$ (SC, Theorem 2.3). Redundancy says that a constraint is
redundant exactly when it has zero information gain (SW cites this as SC Theorem 3.11, the March numbering). With the nouns carried over as SW says SSL
does, a program to a text's meaning, a mutant to a candidate
reading, a killing test to the derivation that fixes one, the criterion is that a spine edit is safe to forget exactly
if it preserves the significance-weighted closure: if re-deriving after the prune leaves the high-$\kappa$,
spine-clean survivors that witness $\sigma_{\mathrm{sem}}$ unchanged (SW, §17). In the code, the derived facts are
divided by the ranking of §7 into signal and noise, and a noise fact may be forgotten if it is not an ancestor of any
signal fact in the derivation graph, taking every path of premises and not only the shortest. The operation is a
selection. The closure is never mutated, and committing a forget has an undo (SW, §17).

SW reads SC's forward trajectory in reverse, as wake and sleep (SW, §17.1). Waking is the forward greedy trajectory of
§5: derivations are added and the bulk is accumulated, which is correlated, redundant and prone to drift. Sleep is
redundancy elimination back to the minimal witness: the derivations that SC's redundancy theorem certifies one by one
as carrying no information are struck, and the independent tail is kept, where the degrees of freedom that carry
meaning lie. A spurious memory, in SW's account, is a derivation of zero $\kappa$, and reverse learning, as Crick and
Mitchison proposed it, is greedy $\sigma$-reduction under a preserved witness (Crick and Mitchison, 1983). SW's sentence
is that forgetting the statistical bulk to keep the exact tail is the statistical-to-exact transition of SC's Theorem
3.4 enacted offline. The statistical-to-exact reading of Theorem 3.4 is, in SC, an interpretation of the theorem (§5),
and SW's use of it is SW's.

In the toy of §11 the point is plain. Once four tellings have fixed the taste, a fifth of any kind is redundant: it
kills no rival that was alive, and SC's comment on its redundancy theorem is that every test after SC = 1 is of this
kind. Whether any of the
four could be dropped is a different question, and in the toy none can, since three tellings do not suffice. What may
be forgotten is what the rest of the specification already fixes.

The status is mixed, and SW sorts it. The two theorems are **proved**, in SC. The safe-forgetting criterion is
**built**, as the ancestor test above. That the test is equivalent to preserving $\sigma_{\mathrm{sem}}$ is
**asserted**, with the Lean targets `safe_forget_preserves_sigma_sem` and `consolidation_terminates` listed and
unproved. That consolidation minimizes the specification free energy of SC, sleep as inference, is a **conjecture**
that needs the SSL quantities wired in, and is not built. SW cites that free energy as SC Theorem 3.10, the March
numbering; the two manuscripts define the free energy differently (see "The Question").

## 10. Regenesis

Give the engine the text of *Macbeth*, and it reports that King Duncan becomes dead. The text never states the fact in
those words. The engine derived it from a killing that the text does state, by a rule that says whoever is killed
becomes dead, and it can name the rule and the sentence the derivation rests on. That is story understanding in
Winston's sense: drawing out what a story implies and never states (Winston, 2011). Genesis, Winston's engine, reads
short stories in simple English and derives such consequences with commonsense rules. **Regenesis**, a deterministic
port of it into Python, is the machinery this chapter's account runs on. Its original is checked
as an oracle, unit by unit, and the port is a conservative extension of it: where the two overlap the floor is
byte-identical to the original (Regenesis, `REGENESIS.md`). It differs in what it carries. The front end, GSE,
supplies for each role in a reading a confidence and a provenance, and the engine resolves a role or abstains, and
never fabricates (Regenesis, `ARCHITECTURE.md`).

A reading is a set of **role-frames**: a verb, a subject and roles, each role a marker with a filler, rendered
*subject —verb→ object*. Polarity is part of a fact's identity at every layer, and the engine has a case that shows
why. Once it derived that Duncan became dead and that Macbeth became fallen from the single stated fact that Macbeth
did *not* kill Duncan, and wrote itself a law from the denial. The original requires pattern and datum to agree on
negation, and the port did not. The fault was a departure from the oracle, and was repaired against it. A rule must
never fire on a stated denial.

Rules come in four moods, one for each English marker, sharing one parse (Regenesis, `UNIVERSE_AUTHORING.md`, §2).

| Marker | Kind | What it does |
|---|---|---|
| *then* | Deduction | Fires forward, always true: form recognition, commonsense equivalence |
| *may* | Explanation | Applied backward: observing the consequent abduces the antecedent as an unstated cause, a hypothesis never asserted as derived truth |
| *must* | Presumption | A forward, defeasible leap to an unstated resolver, a weaker claim than a deduction, added as a leaf and never fed back as a premise |
| *cannot* | Censor | Vetoes a derivation during the fixpoint |

*Table 4.* The four rule moods of Regenesis.

Presumptions are leaves so that a hard deduction never rests on a defeasible leap. The mood does the work of warrant,
in the sense of OBJ (§1.10): what a derivation may be taken to assert depends on the rule that produced it.

Rules are gathered into a **universe**, a directory of rule bundles and an index of archetypes. A universe has two
levels. A genre ground of commonsense, inherited by every story of the genre, is always loaded. A trigger archetype,
such as tragedy, betrayal or revenge, is loaded only when one of its trigger verb-classes occurs in the story. Tragedy
is a genus with species under it. The doom species, in which one who murders is doomed by the act, registers as
tragedy as well. A conjunction of premises is the only way to write a bridge between two clusters of rules, and a
universe of single-antecedent rules has no bridges, which is the property that §8 says matters.

A story is understood by a pipeline. Prose is parsed by GSE into contracts, which are lifted into role-frames. The
rules and facts the story selects are run to a fixpoint by forward chaining, under the guards and the censors. The
closure has two parts, the stated spine and the facts derived beyond it, and the derived part is ranked by the
significance of §7. The same pass yields the rules the read wrote itself, the presumptions, the explanations and the
beliefs the text contradicts (Regenesis, `understand.py`). Nothing follows where nothing is warranted, and the engine
says that it abstains. SW and the documentation say honestly where the reading stops: the death entailments come
through on real narratives, and the meaning layer above them, the hypocrite, the villain and the domination, mostly
stays silent, because the spine is the bottleneck.

Several readings of one story coexist, which is plurality in the sense of §2. The engine recognizes an archetype for
each clean derived fact that an archetype's rules produced, and ranks the recognized archetypes by the summed
significance of the derivations they fired on, so that a deep pattern such as tragedy leads a shallow over-fire. They
are not exclusive, and what is reported is what the engine's own rules recognized. A frame, the rules together with
the identity that is its reading lens, is admissible only if it is falsifiable: it must not collapse the derivable
facts to a single self-confirming reading (Regenesis, `matcher.py`; SW, §14). The code tests this by requiring that
forward chaining under the frame yield more than one fact, a count that stands in for the retained-plurality floor of
§6 and for $\sigma_{\mathrm{sem}} > 0$.

One story can teach a rule. Where a text asserts a cause, the engine writes a rule from that single stated causation.
It is sound from one example because nothing has to be counted to close a gap between correlation and causation, and
the rule's generalization ranges over GSE's bounded, grounded profile of types. A chain of derivations can be
compressed into one macro rule, which chunking does. When several rules differ in exactly one slot, the version-space
step merges them into one rule with that slot a variable, guarded by the type the fillers share (Regenesis,
`induction.py`). That is the built form of a general rule taking the one thing that varies across cases, as the
elements two stories have in common take their shape in §3. It merges only where there are at least two distinct
fillers, for the engine once merged two readings that both ended in *become rubble* into a rule with a free
consequent, and the fix is a recorded check.

Across stories the engine has three tools. The first is a recurrence count. It tallies the patterns, the learned rules
and the tails of derived states that recur across stories, and takes as common any that at least two stories show, and
it reports the most specific kind that the protagonists share, so that Napoleon and Cleopatra share *royalty*
(Regenesis, `corpus.py`). A single occurrence is never a shared frame. The count is blind to the graph, and the second
tool replaces it. The ledger ranks candidate rules from all reads by the marginal coverage $\kappa$ of §6 and §7,
merges the candidates that are the same rule, and keeps each rule's groundings in the reads that supported it
(Regenesis, `promotion_ledger.py`).

The third is the **frame-of-frames**, and it is the machinery by which the engine reads across stories. A single pass
derives the states of each part of a story. But the rising action of a story, or of a chess game on which the module
was first used, lives in the trajectory of those states and not in any one of them. The module pools the derived facts
of every read, restates each as a sentence, assembles one meta-narrative, and reads that with a second universe. The
result is a derivation over the derivations, and never a frequency count, since a verb histogram cannot tell a real
bind from a coincidental pile of moves (Regenesis, `frame_of_frames.py`). Applied across a corpus, this recognizes the
architecture that the population shares, which is visible only across reads: that the Crimean War and *Macbeth* are
both tragedy-shaped. It recognizes. It promotes nothing, since promotion must be confirmed by the stated spine of the
original reads and never by the derived spine of the meta-read, or the loop would confirm itself.

The promotion itself is the **corpus fixpoint**. It reads the corpus, promotes every admissible candidate under the
three conditions of §8, rereads the whole corpus with the expanded rule set, and repeats until no new admissible
candidate appears, the fixpoint where $\kappa \to 0$. A converged result requires a final round that read every source
under the final rules and changed nothing. Promoted rules are a per-read parameter and never alter the shared library,
and each rule is promoted at most once. SW argues termination from that, together with the finiteness of the space of
rules that can be chunked, and lists the Lean statement of it as asserted and unproved. A promoted rule can also be
pulled back out. A consequent that the corpus contradicts, or that a censor forbids, demotes the rule, and a demoted
rule is never promoted again, which is what keeps a rule promoted from derived confirmation, an option that is off by
default and marks the rule as such, honest. On the clean real readings the fixpoint terminates at the first generation
having promoted nothing. Confirmation by the stated spine is rare, since clean narrative seldom restates what it
implies, and a rule compressing a chain that the graph already contains adds no coverage. A positive promotion needs a
corpus built to satisfy both conditions, and that demonstration is still to run. SW reads the result as the loop being
correct on clean data, and not eager (SW, §16).

Table 5 sets the moves of his account of the classics lover against what the machinery does, and says which parts run.

| The move | What Regenesis does | Status |
|---|---|---|
| Plural lawful readings of one telling | Several archetypes recognized in one story, ranked, none exclusive; genus and species; a plurality floor for any promotion | **Built** within a story; nothing arbitrates agreement or disagreement between readings |
| Both ruled X, so he likes X | Recurrence across reads, version-space merge, ledger ranked by $\kappa$, promotion by spine-confirmed, plural, $\kappa > 0$ candidates | **Built** and tested; on clean real data it promotes nothing; the engine's unit is a rule over derivations, and a person's likes are not modeled |
| Both not Y, so hypothesize he dislikes Y | Authored censors; negative learning at the residual; denials carried as facts | **Absent** as a cross-story inducer of a negative rule |
| Contradiction, so not a function of that dimension | An oscillating rule is specialized to a separating type, or logged as the finding | A related operation is **built**, with other semantics; the operation by that name is **absent** |
| A warranted exception does not kill a rule | Defeasible presumptions, the retraction log, oscillation specialized to a guard, significance ranking; the weighted tolerance is Homeostat's coherence meter | **Built**, in two systems; corpus demotion of a promoted rule is still a **single veto**, and the meter is not wired to it |
| Connections between dimensions become explanatory rules, parsimoniously | Conjunction-bridge proposals, chunked macro rules, type guards, $\kappa$-ranked selection | **Designed** and in part built; no demonstration of the form *tolerated in epics or classics, not in science fiction* |
| Exact learning | Results of SC and SSL cited and inherited; coverage analogue of $L_{\mathrm{ind}}$ | Nothing is proved in the repository; its own Lean targets are listed and **asserted** |

*Table 5.* What Regenesis does for each move of the account, and whether it is built, designed or absent.

*Beowulf*, Grendel and the *Odyssey* appear in no rule file, fixture or document of the repository. The stories on
which the machinery has been run are *Macbeth*, *Hamlet*, *Antigone*, a fixture drawn from *Othello*, the Crimean War,
Stalingrad, Dreyfus and Esther. Table 5 is about the moves, and says nothing of those stories.

Each part of the account answers a question about a reading. How the questions fit together as one field, and where
the path from approximate to exact learning runs through them, is the last section.

## 11. One Field, and the Path to Exact Learning

A small domain carries the whole path. Let a story have three properties, each yes or no: epic, tragic and romantic.
Let a taste be a rule that, for each property, requires yes, requires no, or ignores it, and say that a person with
that taste loves a story exactly when it meets every requirement. There are $3^3 = 27$ tastes, and a reader who knows
only that the person has one of them holds $\log_2 27 \approx 4.75$ bits of uncertainty about which. This is a toy,
built to show the counting, and a taste that tolerates romance in epics or classics and not in science fiction is
beyond it; the account of §3 handles that taste by a richer space, over which the same counting applies. The three-way
requirement is the toy's version of the ternary, and the toy does not prove it.

He loves a story that is epic, tragic and not romantic. The tastes it fits are those that, on each property, either
ignore it or require the value the story has, which are $2^3 = 8$ of the 27. He loves a second, epic, not tragic and
not romantic. A taste that requires tragedy does not fit it, and one that requires its absence does not fit the first.
Only tastes that ignore tragedy fit both, and four remain, an entropy of 2 bits. The pair has done what Figure 2 says.
The contradiction on tragedy has removed every taste that required either value of it, the agreement on epic and on
romance has removed every taste that required the opposite of what both stories have, and 23 of the 27 are gone. This
is the bulk. The four that remain are those that require epic or ignore it, and require the absence of romance or
ignore it (Figure 6).

Now the stories agree, and agreement leaves a question. On the epic property both are yes, which fits a taste that
requires it and fits equally a taste that ignores it, so that the first row of Figure 2 gives a hypothesis and no
more. The same holds for romance. The four rivals differ in what they predict about stories not yet told. Taking the
eight kinds of story as equally likely, the rival that requires epic and ignores romance disagrees with the true taste
on one story in four, the one that requires no romance and ignores epic does likewise, and the taste that ignores
everything disagrees on three in four. A learner content with an error of a quarter has two rivals to choose from,
besides the true taste. A learner that wants the taste exactly has none of them to choose, since each rival must be
told apart from the true one, and stories he loves cannot do it. A story he loves fits every taste that ignores its
properties. Only a story he rejects can kill such a taste. So the next two tellings are rejections: a story that is
not epic, not tragic and not romantic, which the taste that ignores epic would accept, and one that is epic, not
tragic and romantic, which the taste that ignores romance would accept. With them the suite is four tellings, two
loved and two rejected, and the taste is the only one left.
```
 Tellings so far                                            Tastes that still fit   Bits left
 none                                                              27                 4.75
 loved:    epic, tragic, not romantic                               8                 3.00
 loved:    epic, not tragic, not romantic                           4                 2.00
 rejected: not epic, not tragic, not romantic                       2                 1.00
 rejected: epic, not tragic, romantic                               1                 0.00
```

*Figure 6.* A toy domain of 27 tastes, worked by hand. The first two tellings are the bulk and the last two the tail.

A search over all the suites confirms that three tellings do not suffice. In the language of §4, $\sigma = 4$ for this
taste in this space. The first two tellings are the bulk, which removed 23 of the 27 tastes and more than half of the
4.75 bits at once. The last two are the tail, which removed three between them, each by a separation that no story
already told could supply. Bulk and tail are used here in SC's sense, the steps in which a telling removes two or more
tastes and the steps in which it removes one. The bits are counted as SSL counts them, with the true taste among the
tastes that still fit; SC's $H_i$ counts only the rivals, and would begin at $\log_2 26$.

The same small case shows what is approximate and what is exact. After two tellings, two of the rivals each differ
from the true taste on a quarter of all stories, and a statistical learner that accepts an error of a quarter could
stop at the true taste or at either of them. After four tellings the reader holds the taste exactly, and every other
lawful taste has been told apart from it. The difference is the one SC draws at its phase transition, in SC's reading
of it: in the bulk each observation removes many alternatives, which SC calls statistical learning, and the learner may
tolerate a residue; in the tail what is left are rivals that the stories already told cannot separate, so that each
further telling is chosen for the separation it alone supplies, which SC calls exact identification. The case is illustrative, constructed here, and it makes no claim beyond
counting. It does not model exceptions, which a conjunction of hard requirements cannot hold, and the richer space of
§3 is where they live. What makes the counting apply to a real domain is the structure of §4 to §9, and it is time to
put those parts side by side.

Each part answers one question about a body of readings. Table 6 lists the quantities, each in the setting of the paper
that defines it. Those of SC are defined over programs and a mutation policy, those of SSL over the readings of a text,
and those of SW over the rules and derivations of a read. Each counts a set of lawful alternatives and the constraints
that remove them; SSL states its quantities as ports of SC's under a homology that it argues, and SW measures what it
takes from SSL on its own graph.

| Quantity | The question it answers | Stated in |
|---|---|---|
| Surprisal and entropy, $-\log_2 p$ and $H$ | How much does an outcome say, and how uncertain is a source, under a model | §1 |
| Rate–distortion, $R(D)$ | How few bits does a description need, for the question it serves | §1 |
| $H(N) = \log_2 \lvert \cdot \rvert$ over readings | How many lawful readings remain | §2 |
| $\sigma(P,\mu)$, the teaching dimension and its four neighbors | How many constraints distinguish this target from every lawful rival | §4 |
| Greedy decay, entropy per test, the bulk and the tail | How fast a specification settles, and where it changes character | §5 |
| $\sigma_{\mathrm{sem}}$, SSL's counterpart of $\sigma$ | How many context constraints fix one reading of a text among its lawful readings | §6 |
| Surprise, $D_{\mathrm{KL}}$ | How far a context moved a reading, which is where learning happens | §6 |
| $\kappa$, and $C(H)$ | How much one told fact settles beyond itself | §6 |
| Significance, $\sum \log \deg_{\mathrm{out}}$ | How improbable and how coherent a chain of derivation is | §7 |
| $I_{\mathrm{solve}} = I_{\mathrm{ind}} + I_{\mathrm{ext}}$ | What must still be told, and whether the corpus or a teacher tells it | §8 |
| The guard, and the falsifiability bound | When a quantity is well defined, and when a frame may be trusted | §6, §8 |
| The composition gap and the obstruction class | What it costs when separately made specifications disagree | §5 |
| Safe forgetting | What may be dropped without changing what is specified | §9 |

*Table 6.* The quantities of the account and the question each answers.

Shannon set meaning aside to measure the transmission of a message. Carnap and Bar-Hillel measured the content of a
statement by the states of affairs it excludes. SC and SSL ask the question that comes next, about a specified object
and not a transmitted one: how many constraints it takes to exclude every lawful alternative, how fast the exclusion
settles, which constraints are told and which are structure's to give, and what the learner must be sure of before it
counts a rule as fact. SC answers for programs, as a complexity measure with its dynamics. SSL answers for the readings
of a text, as a learning theory with an equation for how a domain is learned. Each answer is a count in bits or in
constraints over its own set of alternatives. That the dynamics of one carry to the other is SSL's argument, and SW's
measurements on rule graphs show where the constants do not carry (§8).

The path from approximate to exact has stages that the preceding sections have supplied, each with its own status.

*The ground is a defined domain.* Exactness is relative to a substrate, the closed basis the domain is defined over.
SSL puts it as the artifact inside a field: most consequential domains hold a well-defined artifact in a messy, open
field, and the artifact is what can be specified (SSL-CE, Part 0.5). The neighborhood must be finite, the same under
paraphrase and a faithful enumeration of the lawful readings. Those have machine-checked cores, and the fidelity of
the enumeration is a measured quantity (§6). A neighborhood that misses a lawful reading yields a false SC = 1, and
that is the principal way an exact claim can be wrong.

*The count depends on the policy.* $\sigma$ is relative to the mutation policy $\mu$ of §4, which fixes what counts as
a lawful rival. That $\sigma$ is robust across policies is open, and SC calls it the central open problem (SC, §2.3).
SSL's counterpart of the policy is the enumeration of readings, which GSE supplies (SSL, §9.2).

*The approximate pole and the exact pole are different, and each has its work.* Standard learning theory tolerates an
error $\epsilon > 0$ and is distributional. The resolution of a single text demands SC = 1, zero entropy on one
deterministic instance. SSL states that only the combinatorial exact-identification tradition, version spaces,
teaching dimension and identification, transfers cleanly to the top-down resolution of a text, and that the
statistical pole, PAC and uniform convergence, governs how a rule induced from residual surprise generalizes. To
conflate the two would be an error (SSL-CF, "Cross-Tradition Placement" and "Honest Boundaries"). The papers place the
two poles against their bulk and tail in different ways, and we state each. SC reads its bulk, the steps in which a test
kills correlated mutants, as statistical learning, and its tail, in which each survivor needs its own test, as exact
identification (SC, §3.3; §5 above). SSL's completeness equation calls its tail, where $C(H) \to 0$, linear and limited
as PAC learning is, since each remaining bit must be told, and places the transition $H^*$ between the substrate-grounded
mode, where structure does the work, and the statistical pole (SSL-CE, Parts 1 and 2; §6 above). SSL's skeleton and
benchmark use bulk and tail a third time, for the boundary between a genuine resolution and an overfit one, and for the
boundary between tractable resolution and the definitional gap (SSL, §4.3; SSL-B, Part 1). ESL describes the SC
transition as the shift from statistical to exact learning and, in the same section, calls the tail where $C(H) \to 0$
the PAC-limited regime.

*There is a third mode, and it is proved to differ.* SSL separates three ways to learn. In PAC learning the learner is
given samples and tolerates error. In exact learning an outside teacher answers queries. In the substrate-grounded
mode the answer is a fixed grounding functional over a representation the learner already holds, so no teacher answers
at query time (SSL-CE, Part 1). On a class of witnesses in which the target is the measure-zero minimum of a
non-negative grounded field, the first two provably cannot localize it. PAC cannot, because it is tolerant of error
and the target is null (`target_is_null`). A binary membership oracle cannot, because it answers yes only at the
target and no everywhere else, so that it never says which way to move, and for any finite set of queries two distinct
targets answer alike (`membership_cannot_localize`). The grounded field can, because its value and its gradient carry
the direction a bit cannot (`field_identifies`), and descent converges at a linear rate
(`socratic_descent_converges`). The assembled statement is `socratic_separation`. It is **proved**, on that witness
class, and the paper adds that the answer is teacher-free at query time and not grounding from nowhere: the teacher's
knowledge is compiled into the field the learner descends.

*Learning proceeds at the residual, and is protected.* Constraints are told or derived, and the informative ones are
those that kill a rival nobody knew was alive (§6). Surprise is the signal. An exception scopes a rule and does not
kill it (§7). A candidate becomes a fact when a signal independent of the memory confirms it and plural readings
survive it (§8), and a controller may not leave fewer than two lawful readings (§6). When structure does not decide, the
system abstains and names what it still needs, which is $I_{\mathrm{solve}}$.

The status of the whole is as the sources give it. SC is proved, for finite domains with faithful oracles. SSL's
apparatus is partly proved, partly measured and partly asserted, and its homology with SC is argued. The significance
and corpus work is built in part, measured in part and conjectured in part, and the demonstration that the promotion
loop learns a positive rule on real stories is still to be run. Four statements are open in the sources: that $\sigma$
is robust across policies, that it is a formal measure of the gap between statistical and exact learning in the sense
of György and colleagues, that the bounded-bridge guarantee holds (stated as a conjecture in SW, §13; §8 gives the
Lean file that bears its name), and that the corpus quantities $N_{\mathrm{ind}}$
and $I_{\mathrm{ind}}$ are well defined under the guard as SW argues. What the account claims, within those limits, is
a route. In a domain that has been defined, whose lawful alternatives can be enumerated, learning can be carried from
a bulk that structure resolves, through a tail that is told one exclusion at a time, to a statement distinguished from
every other lawful one.

The person who loves *Beowulf* and the *Odyssey* can now be answered. It is a fact that they love two epics, and that
they love a tragedy, since one of the readings of what they love is tragic. Whether what they love includes that
reading is not known from the two, and may never be. What is held in common by the two stories is a strong prior for
the mechanics of their taste. Wherever both stories are ruled alike on a dimension, the account supports a statement
or a hypothesis. Where they are ruled oppositely, what they love is probably not a function of that dimension, and the
contradiction is information. An exception, a romance loved in one telling, scopes a rule and does not kill it, and a
rule becomes a fact when something independent of what the reader already believes confirms it. How many more tellings
would make the taste exact is a question of counting, and the count is $\sigma$ of §4, taken over tastes. What remains after it is what
must be told, or cannot be.

## 12. The Principles at a Glance

Table 7 maps each principle of the chapter to the question it answers, to the section that states it, and to its
status in its source.

| Principle | Question | Stated in | Status |
|---|---|---|---|
| A reading is right for a question; a finer reading is not thereby more useful | What does a telling say, and at what grain | §1 | Standard information theory (Shannon; Cover and Thomas) |
| A text has a countable set of lawful readings, each zero-entropy in its frame | How many readings, and are they errors | §2 | Homology with SC **asserted**; enumeration cores **proved**, fidelity **measured** |
| The union of two tellings is bigger and separate; the common elements are a prior | What have two tellings told | §3 | This account; no source states it |
| Agreement, joint absence and contradiction license three different statements | What can be said about the one who loves them | §3 | This account; nearest relatives named; not built as such |
| $\sigma(P,\mu)$ is the least number of tests that kill every non-equivalent mutant | How many constraints identify a target | §4 | A definition (SC, 2.1); its properties **proved** (Lean), finite domains, faithful oracles |
| $\sigma$ equals teaching dimension and is identified with four other parameters, the exact-learning one up to a set-cover factor | The Five-Field Identification | §4 | **Proved**; the reduction to György et al. is a **conjecture** |
| The policy $\mu$ fixes what is lawful; robustness across policies is open | Relative to what is $\sigma$ counted | §4 | **Open** (SC) |
| Greedy specification decays geometrically, with a bulk and a tail | How a specification settles | §5 | **Proved**; the statistical-exact reading is an **interpretation** |
| Redundancy is zero information gain | What adds nothing | §5, §9 | **Proved** (SC, Theorem 3.12) |
| $\sigma_{\mathrm{sem}}$ is SSL's counterpart of $\sigma$ for readings; surprise is the divergence of naive from contextual | How hard is a reading, and where is learning | §6 | Homology **asserted**; surprise triple identity **proved**; $\sigma_{\mathrm{sem}}$ **measured** |
| The completeness equation: $dH/dt = -\sum(1 + \kappa)$, bulk exponential and tail linear | How fast a domain is learned | §6 | Coverage facts **proved**; regimes **predicted**, then **measured** on one domain |
| A controller must leave $\sigma_{\mathrm{sem}}(T \mid \text{meta-narrative}) > 0$ | When may a controller be trusted | §6 | Pivot **proved**; the three reductions stated; small test **measured** |
| Significance is $-\log P$ of a chain; $\kappa$ resolves the depth paradox; the spine floor sinks noise | Which derivations are worth keeping | §7 | **Built** and **measured** (per read) |
| An oscillating rule is specialized to a separating type, or logged | What an exception does to a rule | §7 | **Built**: specialization in Regenesis, the calibrated net confirmation in Homeostat (meter's optimality core **proved**, SSL §9.3); corpus demotion is still a single veto |
| A promotion needs spine-sourced confirmation, plurality and $\kappa > 0$ | When does a rule become fact | §8 | **Built**; the guard's well-definedness role is **asserted** |
| Submodularity fails at bridges; the bounded-bridge guarantee degrades in $d$ | Do the guarantees hold for a corpus | §8 | Counterexample **constructive**, **measured** on real graphs; guarantee a **conjecture** in SW §13; the Lean file of its name is stated in §8 |
| Safe forgetting is $\sigma$-preserving reduction | What may be dropped | §9 | Theorems **proved**; criterion **built**; equivalence **asserted** |
| A frame-of-frames recognizes shared architecture and promotes nothing | What do many stories share | §10 | **Built** |
| Exactness is relative to a defined domain and a faithful enumeration | Where does exact learning hold | §11 | Conditions as in §4 and §6; false SC = 1 is its failure |
| The substrate-grounded mode separates from PAC and membership learning | Why PAC alone is not enough | §11 | **Proved**, on the valley witness class |

*Table 7.* The chapter's principles, with the status each carries in its source.
