# The Story of Stories: Specification, Surprise and the Path to Exact Learning

## Abstract

What can be known about a person who tells us that they love *Beowulf* and the *Odyssey*? We can say that they love
epics, and that is true. It is not all that can be said, and it is not all that cannot be said. A story has more than
one lawful reading, each complete within the frame that fixes it, so a person who loves two stories holds a set of
readings.

Two tellings say together what one cannot. Where both stories are ruled alike on a dimension, the pair licenses a
statement. Where both lack a quality, it licenses the hypothesis of a rule that the person dislikes it. Where the two
contradict, it licenses a strong hypothesis that what the person likes is not a function of that dimension, and the
contradiction is information, since it excludes every taste that depends on the dimension. Exceptions are tolerated
without killing the rules they meet. A rule that every case supports is promoted to fact, and the connections between
dimensions become explanatory rules. This is the path from approximate to exact learning, and it is made exact by
counting. For a program the count is of the tests that distinguish it from every other lawful variant of it
(Specification Complexity), and for a text it is of the context constraints that fix one reading among the lawful
readings (Semantic Specification Learning), with surprise as the signal of a degree of freedom resolved or opened.
Significance weighting handles surprise and the warranted exception. Regenesis, a deterministic port of Winston's
Genesis, is the machinery that reads stories and, across them, learns.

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

The chapter takes the question from one telling to two, then to the count that makes the answer exact, then to what
happens to a rule that meets an exception, then to the machinery, then to a world the account has been run on, and last to the
path that the parts make (Figure 1).

```
 GRAIN AND PLURALITY
   1  Grain and Salience                         2  Plural Lawful Readings
    |
    |   What do two tellings say about the one who loves them?
    v
 THE STORY OF STORIES
   3  The Story of Stories
    |
    |   How many constraints make that statement exact, and how does the count settle?
    v
 SPECIFICATION
   4  Specification Complexity                   5  How a Specification Settles
   6  Semantic Specification Learning
    |
    |   When a rule meets an exception, what survives, what becomes fact, and what is forgotten?
    v
 EXCEPTION, PROMOTION AND FORGETTING
   7  Significance and the Warranted Exception   8  Promotion, Bridges and the Guard
   9  What May Be Forgotten
    |
    |   What reads the stories, and does the keeping and the forgetting?
    v
 THE MACHINERY
   10 The Machinery That Reads Stories
    |
    |   Does the account hold on a world that keeps its own record of who did what?
    v
 A WORLD
   11 A Story in a Physical Space
    |
    |   How do the parts make one path from approximate to exact learning?
    v
 THE PATH
   12 One Field, and the Path to Exact Learning              13 The Principles at a Glance
```

*Figure 1.* The chapter in the order its questions arise. Each arrow is the question that the band above hands to the
band below.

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

The extra bits do more than add nothing. They compete. Let a reading spread over $m$ dimensions, with a signal $u$
lying in the $k$ of them that a question reads, and independent variation of power $\nu^2$ in every dimension.
Projecting onto the $k$ dimensions keeps all the signal and only $k$ of the $m$ shares of variation:
$$\frac{\lVert u\rVert^2}{k\,\nu^2} \;=\; \frac{m}{k}\cdot\frac{\lVert u\rVert^2}{m\,\nu^2},$$
so the ratio of signal to variation rises by $m/k$. This is the squint: a reader who narrows a reading to the
dimensions a question reads gains that factor. It holds where the variation is independent across dimensions and the
question reads only $k$ of them. Where the question reads the numbers, the same projection keeps them. A reading that
carries every dimension to a reader who needs a few leaves the reader to find the few. This is how irrelevant bits
drown the salient story. The fine reading is true, and for this question it carries the same signal at a worse ratio.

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
is to decide what to do. A decision made on the numbers alone has not read what the numbers are for, and one made on
the narrative alone has not read how fast. Each reading is right in the semantic domain it fits, and the pair says at
least as much as either. The three tasks of the fire show how the grain follows the question. To track the fire is to
ask for a quantity, how many trees and how fast, and the distortion that matters is the error in a number. To inform
people is to ask a categorical question, whether this reader is in danger, and the distortion is 0 if the answer is
the same and 1 if it is not. To stop the fire is to ask both at once, and its description is the pair. A semantic
domain, in this usage, is such a pairing of a question with what counts as an answer to it, and a reading is more
correct in a domain when it answers that question with fewer bits that the question does not use.

A system that works on stories must therefore keep the fine reading whole and rank what it derives from it by what a
question needs. What ranks low stays in the record, so that the parse fragment and the profound chain are both kept,
the first sunk beneath the second. The ranking has two parts. One counts what a reader still has to be told and what
structure supplies for free (§6), and the other orders the derivations of a read by how improbable and coherent each
chain is (§7).

A telling therefore has more than one right grain. It has more than one right reading at a single grain as well, and
that is the next question.

## 2. Plural Lawful Readings

Consider the sentence *the Germans captured Stalingrad*. At the height of the battle the Wehrmacht held something like
ninety-five percent of the city, so in the ordinary sense of the word they captured it. There is also an objection. If
they never won the belief of the people who lived there, did they ever hold the place, or only a temporary
superposition of a city already on its way back to being lost? The two readings contradict. One says captured and the
other says never held, and both are correct. Under the constraint frame of military control of terrain the sentence
resolves completely to *captured*. Under the frame of sovereignty as the consent of the governed, extended through
time, it resolves completely to *never held*.

*Beowulf* is the same case at a larger scale. It is an epic, and to read it as an epic is correct and complete. It is
also the tragedy of Grendel, and to read it so is also correct and complete. Each reading is a coherent story model.
Each lets a reader answer questions about the poem and relate it to other stories. A reader may prefer one, and two
readers may disagree about which is the better, but neither reading is wrong. Disagreement and error are different
things, and a story understood as a set of lawful readings keeps them apart.

The plurality can be counted. For a text $T$, the reader enumerates a **neighborhood** $N(T)$ of candidate readings,
each a way the text might be taken, and writes $H(N)$ for the uncertainty that remains among those still consistent
with what has been fixed:
$$H(N) = \log_2 \lvert \text{surviving candidate readings} \rvert.$$
A **constraint frame**, also called a meta-narrative, is a set of constraints that removes candidates. As the
constraints of a frame accrue, $H$ falls, $H_0 > H_1 > \dots$, and it reaches 0 when one reading survives. That is a
**zero-entropy resolution**, and it is a resolution within the frame, not within the text. A text has one zero-entropy
resolution for each frame that fixes it completely, so a text may have several, and they may contradict. The plurality
is not a smear across a continuum of half-opinions. It is a small, countable set of distinct and internally complete
resolutions, and the logarithm is the Shannon entropy of a uniform choice among the survivors.

A reading is lawful when its frame holds, and a frame holds when it recovers structure that the text has and does not
import structure that the text lacks. The line is drawn as a guard on non-literal readings. A framed reading is
recovery when it restores structure the surface has voided, and hallucination when it imports structure that was never
there. The tragedy of Grendel is recovery: its events, its causes and its outcome are in the poem. A reading that gave
Grendel a motive the poem never offers would be a reading of another poem.

Subjectivity is something else. It would be two readers projecting private preferences onto a sentence that supports
neither. Here the sentence supports both, each under a constraint anyone can state, and each derived from it
deterministically. Winston's own finding is of this kind: the interpretation that Genesis, his story-understanding
engine, gives of a story changes with the reader's frame, while each interpretation is derived by the same rules.
Standard learning theory has no native notion of two contradictory targets that are both correct, so a learner of
meanings must be able to hold a set of targets and not only one. Because the set is countable, plurality is a number
of degrees of freedom, each resolvable to zero entropy within its own frame, and it is not a matter of taste.

Readings made independently are orthogonal partials. Neither is the whole, and what they say together is more than
either. Truth here is the integration of orthogonal wrongs, and not the selection of one right. This sharpens
Winston's observation that which reading of a story is right depends on the reader (Winston, 2011) into a form that
can be computed: partial readings, each wrong alone, sum. The epic reading and the tragic reading of *Beowulf* are
partials of this kind.

A text, then, is a set of readings, each correct in its frame. A frame has to be chosen, and the choice must not
remove the others. What can be said about someone who loves two such texts is the question of the next section.

## 3. The Story of Stories

A man says that he loves *Beowulf*. What can be said about what he likes? Winston's work on story understanding
supplies the first half of the answer: it builds the capacity to construct a valid and coherent model of a story and
to draw from it inferences that the story never states (Winston, 2011). A telling is in his terms an outer story,
anything that produces an inner story, and the model a reader builds of it is the inner story (Winston and Holmes,
2017). Once a story model can be constructed, the second half becomes possible, and it is the part this chapter adds:
a specification of what a set of such models licenses about the one who holds the story, and no more. We call the
reading of a set of tellings for what they say about the one who tells or loves them **the story of stories**.

Begin with the one telling. At the floor we can say what the poem is: it is an epic, and it is the tragedy of Grendel.
We cannot say that everyone who loves *Beowulf* loves tragedies, and we cannot say that everyone who loves it loves
epics. We can say that what he likes is not orthogonal to tragedies, since one of the readings of what he loves is
tragic. Can we say that he loves tragedies? The answer is yes and no. It is yes because he does love a tragedy, and
that is a fact. It is no in the sense that matters, since whether the thing he loves in *Beowulf* includes its tragic
reading is not known. Maybe it does, and maybe it does not. Perhaps what he loves is not epic stories at all, but
stories with two very different lawful models that each explain their core, of which *Beowulf* and the *Odyssey* are
two good examples. A few examples do not decide among these, and the reason he loves them may never be told. The two
sorts of claim are different in kind. A claim about the story he loves is a fact about the story, and it is exact. A
claim about what in the story he loves is a claim about a cause, and it stays open until something decides it.

A single telling supports a minimal set of statements about the cause. It rules out what he does not like, and it
leaves standing what is not incompatible with what he likes. Both are revisable. Suppose the story he loves happens to
contain a romance. That does not rule out the rule that he does not like romances, because a story can be good enough
that a part of it that he would otherwise dislike is tolerated, and a rule can survive one case that contradicts it.
What handles the exception is surprise, the divergence between the naive reading of a case and the reading under its
context (§6). A rule that is confirmed often is confirmed at a small cost of information, and a violation costs a
great deal. At a confidence of 0.99 a confirmation carries $-\log_2 0.99 \approx 0.0145$ bits, and a failure carries
$-\log_2 0.01 \approx 6.64$ bits. The violation is informative because it was unexpected, and what it informs about is
where the rule's boundary lies, which it need not abolish. Significance weighting (§7) is the measure by which a
story's strong parts and its weak ones are told apart. Here it is enough that one exception is a datum about a rule,
and does not decide it.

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
   is X            is X                Hypothesize a rule that he likes X.
   is not Y        is not Y            Hypothesize a rule that he does not like Y.
   is X            is not X            Hypothesize that what he likes is not informed by this dimension:
                                       a strong hypothesis, and actively informative.
   not ruled       (either)            Nothing, from this dimension.
```

*Figure 2.* The ternary statement for one dimension. A story must be ruled on the dimension, with a yes or a no, for
it to contribute. A story that says nothing there contributes nothing, and is not counted as a no.

The first row is agreement. If both stories are ruled to be X, we hypothesize a rule that he likes X. The pair cannot
say whether X is the whole of the taste or only a part. The second row is joint absence. If neither is a science
fiction story, we can hypothesize a causative rule that he does not like science fiction. It is a hypothesis, and a
causative one, since it is offered as the mechanism by which the two stories came to be loved. The third row is
contradiction, and it is the one that matters most. Suppose the two stories take opposite values on a dimension, and
he loves both. To report that nothing can be concluded about that dimension would be the wrong report. We form a
strong hypothesis that what he likes is not informed by it. A man who loves a story that has the quality and a story
that has not has told us, by the pair, that having the quality or lacking it is not what decides his love. The
contradiction is informative and eliminates a rival: the whole family of tastes that depend on that dimension alone.

Take *Beowulf* and the *Odyssey* and four dimensions, with the rulings given for illustration (Figure 3).

```
 Dimension             Beowulf      Odyssey      What the pair licenses
 epic                  is           is           Hypothesize that he likes epics.
 science fiction       is not       is not       Hypothesize that he does not like science fiction.
 the hero dies         is           is not       Hypothesize that what he likes is not informed by whether the hero dies.
 tragic                is           not ruled    Nothing, from this dimension.
```

*Figure 3.* Figure 2 applied to two stories. The fourth row is the one the opening question turns on: *Beowulf* is a
tragedy, and the *Odyssey* has not been ruled on the dimension, so the pair is silent on it.

This is the detective move, and Detective is a tool that makes it on programs. Detective changes a function in small
lawful ways, each change a mutant, and asks which changes no test can tell from the original. Each survivor is a rival
that the evidence has not excluded, and Detective writes the test that kills it: an input on which the function and
the rival disagree. A survivor that no input distinguishes is not claimed to be equivalent. It is left alone and
labelled, since for programs in general whether two functions agree everywhere is undecidable.

Doyle's story makes the same point. The curious incident is that the dog did nothing in the night-time. A stranger
would have set it barking, so its silence excluded a stranger and pointed to someone it knew (Doyle, 1892). Carnap and
Bar-Hillel made exclusion the measure of what a statement says: the content of a statement is the set of possible
states of affairs it excludes, within a space that a language lays out in advance (Carnap and Bar-Hillel, 1952). The
contradiction between two liked stories excludes every taste that hard-requires either value of the dimension, and
supports the strong hypothesis that the taste is not a function of it. What it says is the size of what it excludes. A
reader who treats a contradiction as the absence of an answer has thrown away the statement.

The dog and Detective make one move, and this account measures it as Specification Complexity measures it for
programs. A test that kills a mutant is a labeled example that distinguishes a target from one lawful alternative. A
pair of liked stories that differ on a dimension is a labeled example of the same kind. It distinguishes the true
taste from the rival that says the dimension matters, and a set of such pairs, chosen so that every rival is
distinguished from the true one, is a specification of the taste. The question the whole chapter asks then takes its
exact form: what does it take to learn the parameters that define a space, or a statement of truth, correctly, and in
a way that can be told apart from every other lawful interpretation? A rival that no example kills remains a degree of
freedom, and a taste is exactly specified when none remains.

Two conditions keep the statement exact. The first is that a dimension must be ruled for each story, and a ruling can
be a yes, a no or nothing said. Three claims on one question are different: evidence for, evidence against and nothing
said. A system that records nothing said as a no has made the move that a closed-world assumption makes, reading
silence as denial (Reiter, 1978). The fourth row of Figure 2 forbids it. The second condition is that a contradiction
licenses a hypothesis about one dimension taken alone. Dimensions interact. A staircase light has a switch at the head
of the stairs and one at the foot, and either switch alone says nothing about the lamp while the two together say
everything. A taste that depends on two dimensions jointly can show a contradiction on each when the dimensions are
read one at a time. That is no failure of the contradiction's message. It is the reason the next move exists.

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
that does not is a coincidence. Warranted exceptions to such a rule are tolerated, and they do not kill it.

How many tellings, and how many rulings, an exact statement takes is a question of counting, and counting needs a
measure. For programs there is one, and it is the subject of the next section.

## 4. Specification Complexity

A program that returns the larger of two numbers passes a test: given 5 and 3 it returns 5. A program that returns its
first argument passes it too, and the test cannot tell the two apart. Add a second test, 3 and 5. The larger-of
program returns 5, and the first-argument program returns 3, and now they differ. The first test left a way the
program could go wrong without anyone noticing. The second closed it.

The observation can be made exact. Fix a program $P$ and a **mutation policy** $\mu$, a rule that generates for each
program a finite set $\mathrm{Mut}_\mu(P)$ of variants of it. For the larger-of program, let the policy give three:
return the first argument, return the second, and return the smaller. A test $t$ **kills** a mutant $m$ if the two
programs give different outputs on its input, $\mathrm{sem}(P, t.\mathrm{input}) \neq \mathrm{sem}(m,
t.\mathrm{input})$. Two programs are truly equivalent if they agree on every input, and the non-equivalent mutants are
the ones that remain. A suite of tests achieves **specification completeness**, written SC = 1, if it kills every
non-equivalent mutant. Then the **specification complexity** of $P$ under $\mu$ is
$$\sigma(P, \mu) = \min\{\,|T| : T \text{ achieves SC} = 1 \text{ for } P \text{ under } \mu\,\} \qquad \text{(\textit{Specification Complexity}, Definition 2.1)},$$
the size of the smallest suite that kills them all. In the example, 5 and 3 kills the second and the third mutant and
leaves the first. 3 and 5 kills the first and the third and leaves the second. No single input kills all three, and
the two together do, so $\sigma = 2$.

A mutant that survives is not evidence of a careless tester. It is a variant that computes a different function, and
no test in the suite tells it from the original. The program could drift in that direction and nothing would notice. A
surviving mutant is therefore a **behavioral degree of freedom** that the tests leave unconstrained, and the set of
survivors is a map of the dimensions along which the program's behavior is unspecified. The quantity $\sigma$ belongs
to the program, relative to $\mu$, and not to a tester: it measures how hard the program is to specify, and not how
good a given suite is. All of this holds over a finite domain, where equality of two programs is decidable by checking
every input, and for tests answered by a **faithful oracle**, one that returns the program's true output. Over an
infinite domain whether two programs are equal is undecidable, and a survivor that no test separates is then left
unclaimed and not declared equivalent.

Several properties are those a complexity measure should have, and each is proved on finite domains. A suite with one
test for each non-equivalent mutant always suffices, so $\sigma(P, \mu) \le |\mathrm{Mut}_\mu^{\neq}(P)|$. The measure
is a property of the computation up to the structure of $\mu$: if two programs are equivalent and a map between their
mutants preserves equivalence, the complexity of one is bounded by the complexity of the other. And it satisfies
Blum's axioms, that it is defined for every program and that a bound on it can be decided, so that "how hard is this
program to specify?" is a well-posed question in the way that "how long does this program take to run?" is.

Two further properties say what $\sigma$ counts. It is independent of Kolmogorov complexity. There are programs with
$K(P) = O(\log n)$ and $\sigma(P, \mu) = \Omega(2^n/n)$, as a pseudorandom function is short and expensive to tell
from its mutants. There are also programs with $K(P) = \Omega(2^n)$ and $\sigma(P, \mu) \le 1$, as a long lookup table
with one distinguishing input is long and takes a single test (*Specification Complexity*, Theorem 2.4). What $\sigma$
counts is how much of what a program contains is observable from outside. And an exponential separates easy from hard.
There are $2^{2^n}$ Boolean functions on $n$ inputs and a suite of $k$ tests distinguishes at most $2^k$ classes, so
some programs need $\Omega(2^n/n)$ tests, while programs whose behavioral dimensions are independent can be specified
one dimension at a time with $O(\mathrm{poly}(n))$ (*Specification Complexity*, Theorem 2.6). Shannon's counting shows
that most functions are hard to compute. The same count shows that some programs are hard to specify, and the programs
with independent behavioral dimensions are not.

The number $\sigma$ is also a number that other fields already compute. Teaching dimension, in learning theory, is the
fewest labeled examples that single out a target concept in a class (Goldman and Mathias, 1996). A test that kills a
mutant is a labeled example that distinguishes the target from it, and a minimum suite that achieves SC = 1 is a
minimum teaching set. The two are equal, and not merely close:
$$\sigma(P, \mu) = \mathrm{TD}\big([P]_\mu\big) \qquad \text{(\textit{Specification Complexity}, Theorem 4.2)},$$
where $[P]_\mu$ is the semantic equivalence class of $P$ in the concept space that $\mu$ induces. There is a bijection
between teaching sets and specification-complete suites that preserves cardinality. Four more fields name quantities
that equal it, and Table 1 lists the five (*Specification Complexity*, Theorems 4.2 to 4.6).

| Field | Quantity | Reference |
|---|---|---|
| Learning theory | Teaching dimension | Goldman and Mathias (1996) |
| Exact learning | Query complexity of an Angluin-style exact learner, up to the set-cover logarithmic factor | Angluin (1988) |
| Property testing | Queries to test identity against every non-equivalent mutant | Blais et al. (2012) |
| Coding theory | The local testability parameter: how little of a word must be read to tell a codeword from a corrupted one, with programs as codewords and mutations as errors | Goldreich and Sudan (2006) |
| Complexity theory | Membership in SpecP, the programs whose $\sigma$ is polynomial in the size of the domain | Defined in *Specification Complexity* |

*Table 1.* The Five-Field Identification. Each field defines a natural parameter, and each counts the same
combinatorial object: a minimum set of constraints that pins down a function's identity in a space of alternatives.
The identifications are exact for finite-domain programs with faithful oracles, the exact-learning one up to the
set-cover logarithmic factor.

A bound proved for one of the five is a bound on the others. A bound on teaching sets is a bound on the queries an
exact learner must make, up to the set-cover factor, and on the checks an identity test needs. A greedy tester, which
at each step chooses the test that kills the most survivors, is an Angluin-style exact learner whose number of queries
equals $\sigma$ up to that logarithm (*Specification Complexity*, Theorem 4.3). Membership queries, on this reading,
are single tests, and equivalence queries are runs of the whole suite against a mutant.

Everything above is relative to $\mu$. A coarse policy yields a lower $\sigma$ and a fine one a higher, and the choice
of policy decides what "specification" means: a coarse policy asks whether a program computes roughly the right
function, and a fine one whether it computes exactly this function in exactly this way. The framework gives no
canonical policy. Gate bases in circuit complexity are related by polynomial simulation, and no theorem of that kind
is known for mutation policies. Whether $\sigma$ is robust across policies is the central open problem of the
framework. What is proved is that the regime a policy puts a program in follows from a symmetry. The **mutation
symmetry group** $G_\mu$ is the group of permutations of the input domain $D$ that commute with the mutation operator.
If $G_\mu$ is large, with $|G_\mu| \ge |D|!/\mathrm{poly}(|D|)$, then $\sigma(P, \mu) = O(\mathrm{poly}(|D|))$ for
every $P$, and the system is in **Regime A**. If it is small, with $|G_\mu| \le \mathrm{poly}(|D|)$, then some
programs in **Regime B** have $\sigma(P, \mu) = \Omega(2^{|D|}/|D|)$ (*Specification Complexity*, Theorem 4.1). For
Boolean functions of $n$ inputs the exponent is $n$, as above. Two systems with the same number of mutants can have
opposite regimes, one that swaps gates inside a circuit and one that flips single input bits. What decides is neither
the number of mutants nor the size of the program. It is the symmetry of the operator, which turns a local observation
into a global constraint when it is large and leaves each observation local when it is small.

A program with $\sigma = 1$ is identified exactly by a single example, and the statistical and the exact learning
tasks coincide. A program with $\sigma = k$ may be easy to identify approximately and takes $k$ constraints to
identify exactly. The number $\sigma$ is the distance between approximately knowing what a program does and knowing
exactly. That this distance is a formal measure of the gap between statistical and exact learning, as György and
colleagues (2025) distinguish them in arguing that exact learning, the precise identification of a function, is needed
for general intelligence, is conjectured.

Return to the man who loves *Beowulf*. Take his taste as the program. The tastes that tell stories apart as lawfully
as his does are its mutants, and a liked story that separates his from a rival is a test. The ternary statement of §3
is then a kind of test: a pair that disagrees on a dimension kills the rival taste that says the dimension decides.
This carries the mechanism of this section from programs to the readings of stories, by the transport of §6. First the
dynamics of a specification, which are proved for programs, must be seen.

## 5. How a Specification Settles

Anyone who has built a test suite knows that its first tests do the most work. One test kills a dozen mutants at once,
because the mutants shared a fault, and the last few tests kill one mutant apiece, and take the longest to find. The
dynamics of a specification say why.

A **specification trajectory** is a chain of suites $T_0 \subset T_1 \subset \dots \subset T_\ell$ with $T_0 =
\emptyset$ and $T_\ell$ achieving SC = 1. The killed set $K_i$ of the suite $T_i$ can only grow, and the survivor set
$S_i = \mathrm{Mut}_\mu^{\neq}(P) \setminus K_i$ can only shrink, down to $S_\ell = \emptyset$. The specification
score $\mathrm{SC}_i = |K_i|/|\mathrm{Mut}_\mu^{\neq}(P)|$ runs from 0 to 1. The natural way to build a trajectory is
greedy: at each step take the test that kills the most survivors. Specification trajectories are set cover instances,
and the three results that say how greedy settles are the standard analysis of greedy set cover (Chvátal, 1979),
applied to a new object (*Specification Complexity*, Theorems 3.1 to 3.3). For the man who loves *Beowulf*, the suite
is the stories he is asked about, and a step puts one story to the tastes still alive.

At any step there is a test that kills at least a $1/\sigma$ share of what remains. If $T^*$ is a suite of the optimal
size $\sigma$, its $\sigma$ tests together kill every survivor, so by pigeonhole one of them kills at least
$|S_i|/\sigma$, and greedy does at least as well. Each step then removes at least a $1/\sigma$ share of what is left,
and the survivors decay geometrically:
$$|S_i| \;\le\; |S_0|\Big(1 - \frac{1}{\sigma(P,\mu)}\Big)^{i},$$
and all mutants are killed after at most $\sigma \ln |S_0|$ steps. The proof uses $(1 - 1/\sigma)^i \le e^{-i/\sigma}$
and the condition $|S_0|e^{-i/\sigma} < 1$, which, survivor counts being integers, leaves none. The rate $1/\sigma$ is
the characteristic timescale of specification: a program of low $\sigma$ settles fast. Greedy uses at most $\sigma
\cdot \mathrm{Har}(|S_0|)$ tests, with $\mathrm{Har}(n) = \sum_{j=1}^{n} 1/j$ the harmonic number, within an $O(\ln
n)$ factor of the best possible.

The same dynamics has an information reading. Write $H_i = \log_2 |S_i|$ for the **specification entropy** at step
$i$: the uncertainty that remains about the program's identity among its mutants, where $S_i$ holds the surviving
non-equivalent mutants and the program itself is not among them. It never rises along a trajectory, and for the greedy
one $H_0 = \log_2 n$ and $H_\ell = 0$, with $n$ the number of non-equivalent mutants. Each greedy test carries at
least $\log_2\big(\sigma/(\sigma-1)\big)$ bits of specification information, and the whole specification takes exactly
$\log_2 n$ bits. The total is a telescoping sum, $\sum_i \log_2(|S_i|/|S_{i+1}|) = \log_2(|S_0|/|S_\ell|) = \log_2 n$.
Add the cost of the tests still to come and the entropy becomes a free energy, $F_i = H_i + \sigma\, r_i$, with $r_i$
the number of tests remaining, and greedy lowers it at every step by at least the minimum above, $F_{i+1} \le F_i -
\log_2\big(\sigma/(\sigma-1)\big)$ (*Specification Complexity*, Theorems 3.7, 3.8 and 3.11). This can be read as
variational inference: the algorithm minimizes a functional over the space of suites.

The dynamics changes character partway through. There is a critical step $i^*$ before which every test kills at least
two survivors, $\Delta K_i \ge 2$ for $i < i^*$, and $i^* \le |S_0| - \sigma$ whenever $|S_0| \ge 2\sigma$
(*Specification Complexity*, Theorem 3.4). Before $i^*$ mutants die in correlated clusters, since one test kills
several that fail together. After $i^*$ each survivor needs a test of its own. The first phase is efficient and the
second is expensive, and the step between them is a transition set by the structure of the survivors and not by the
choice of testing strategy. The transition is structural and not only a change of rate: it divides the survivors into
an easy part, in which a test still kills two or more at once, and a hard part, in which every test kills at most one
and no test crosses between them. Random testing is polynomially competitive with greedy in Regime A, and in Regime B
the least disagreement probability among the non-equivalent mutants, which bounds random testing from below, can be
exponentially small.

The transition reads as a passage from statistical to exact learning. In the bulk phase each test eliminates
correlated mutants, so it is performing statistical learning: one observation constrains many alternatives at once. In
the tail phase the survivors are effectively independent, the correlations are exhausted, and the tester must identify
each remaining degree of freedom individually, which is exact learning. For the man who loves *Beowulf*, the first
stories he loves are bulk tests, each excluding whole families of tastes, and the stories that must still separate the
last rivals are tail tests. The step $i^*$ is where the problem shifts from the first to the second, and $\sigma$
measures how many degrees of freedom must be resolved in the exact phase. That is why the last few mutants are
disproportionately expensive. They are expensive because the problem has changed character, and not because the tester
lacks ingenuity. The critical-step theorem is proved. The reading of its two phases as statistical and exact learning
is an interpretation of the theorem and not a separate theorem.

Two programs can have the same $\sigma$ and settle differently. In one, each test eliminates a predictable share of
the survivors. In the other, long plateaus are followed by sudden collapses, because entangled concerns keep the
survivors alive together. The difference is measured by the stability of a trajectory $\tau$ of $\ell$ steps,
$\mathrm{Stab}(\tau) = \frac{1}{\ell}\sum_{i=0}^{\ell-1} \lvert \Delta K_{i+1} - \Delta K_i \rvert$, the mean change
in how many mutants a step kills, and for a greedy trajectory $\mathrm{Stab}(\tau) \le (|S_0|/\ell)\,(1 + 1/\sigma)$
(*Specification Complexity*, Theorem 3.5). A low value means nearly independent dimensions and a high one entangled
concerns, and the practical consequence is that the tail begins early where the concerns are tangled. A function whose
arithmetic, conditional and string mutants all survive together has mixed concerns that it should not, and decomposing
it along its surviving categories lowers $\sigma$ for each component. Independently testable components are, by
construction, those whose complexity adds and does not multiply.

A test that adds nothing can be named. A test is **redundant** exactly when its information gain is zero, that is,
when it kills no survivor that the suite did not already kill. Greedy never selects one, and for a trajectory that
reaches full specification the redundancy ratio converges to 1 as tests are appended. Once SC = 1 is reached every
further test is redundant: the program's behavioral identity has been determined, and further observations add
nothing.

Specifications compose. Sub-frames that are entangled cost a product of their sizes in constraints, $\Theta(\prod_i
n_i)$, and sub-frames that are independent cost a sum, $\Theta(\sum_i n_i)$. That cost law is stated, not proved. What
is proved for programs is the composition inequality: for programs $A$ and $B$,
$$\sigma(A \circ B, \mu) \;\le\; \sigma(A, \mu) + \sigma(B, \mu) + \gamma(A, B), \qquad \gamma(A,B) \ge 0,$$
where $\gamma$ is the **composition gap**, and $\gamma = 0$, so complexity is additive, when $A$ and $B$ are
specification-independent (*Specification Complexity*, Theorem 3.16). Extracting two independent concerns from a
function with $\sigma = k_1 \cdot k_2$ should then lower the effort from $O(k_1 k_2 \ln n)$ to $O((k_1 + k_2)\ln n)$,
which is a prediction and not a theorem. Readings made apart that agree where they overlap compose, and where they
fail to agree the failure is a quantity that can be counted. A taste that turns on whether the story is an epic and a
taste that turns on whether it holds a romance are specified one dimension at a time, and their costs add. A taste
that tolerates romance in epics and not elsewhere couples the two, and the coupling is the gap.

Carry the dynamics to the man and his stories. If each liked story is a test on the space of tastes, the first stories
told remove many rival tastes at once: every rival that the shared dimensions already exclude falls together. That is
the bulk. Later stories find that each remaining rival differs from the true taste in a way no earlier story touched,
and each needs a telling of its own. That is the tail, and the point at which the stories stop helping one another is
the point at which a taste has to be specified exactly. A man's taste is not a program, and the carrying of the
dynamics from programs to meanings is the next section.

## 6. Semantic Specification Learning

A sentence says *she walked to the bank to deposit her wages*. The word *bank* has several senses, and nothing in the
word picks one. The words around it do. *Deposit* and *wages* are financial, and a reader who holds the **genealogy**
of the word, the chain of kinds that each sense belongs to (the bank of wages is an institution, which is an
organization, which is a kind of group), finds that only one sense of *bank* stands in that company. The reading was
fixed by structure, before any fact was told. We call that the **static prior**. What the structure fixes is not
everything, and the question of Semantic Specification Learning is how much it fixes, what remains, and how learning
proceeds from there.

The answer begins with a transport. A noun substitution on Specification Complexity carries it from programs to texts,
and nothing in the machinery breaks while only the vocabulary changes. Table 2 gives the rows.

| Specification Complexity (programs) | Semantic Specification Learning (texts) |
|---|---|
| program identity | a text's meaning |
| surviving mutant, an unconstrained behavioral degree of freedom | a candidate reading that the naive read leaves open |
| a test that kills a mutant | the meta-narrative context that fixes a reading |
| $\sigma$, the minimum number of tests to zero entropy | $\sigma_{\mathrm{sem}}$, the semantic teaching dimension |
| the surviving mutant is the signal of the unconstrained | surprise, the divergence of naive from contextual reading, is the signal of a resolved degree of freedom |

*Table 2.* The homology of Specification Complexity and Semantic Specification Learning.

That the noun translation preserves the theorems is argued and not re-proved in conceptual space. What is proved is
the part of the apparatus that does not depend on the translation, and this section keeps the two apart.

The count needs a set to count in. For a text $T$ the neighborhood $N(T)$ holds the candidate readings, and the
entropy is $H(N) = \log_2 |\text{surviving candidate readings}|$ (§2). The count is well posed when the enumeration is
finite, invariant under paraphrase, and complete. Each condition has a proved core. Whether the enumeration finds
every lawful reading in practice is a question of fidelity and not of proof. If it missed a lawful reading, the count
would overstate certainty, and $\sigma_{\mathrm{sem}}$ would report a false SC = 1.

With the neighborhood fixed, the **semantic teaching dimension** of a reading $m$ is the size of the smallest set of
context constraints that leaves exactly $m$ among the candidates,
$$\sigma_{\mathrm{sem}}(m) = \min\,\{\,|E| : \text{the readings consistent with } E \text{ are exactly } \{m\}\,\},$$
and that of a text is the worst case over its readings, $\sigma_{\mathrm{sem}}(T) = \max_{m \in N(T)}
\sigma_{\mathrm{sem}}(m)$. It is the port of $\sigma$ under the homology of Table 2.

A small case shows the count. Suppose the neighborhood of *bank* in the sentence holds four readings: the financial
institution, the edge of a river, the tilt of an aircraft in a turn, and a stock held in reserve. The constraint that
the sentence speaks of a deposit leaves the institution and the reserve. The constraint that wages are paid in there
leaves the institution. Two constraints reduce four readings to one, so $\sigma_{\mathrm{sem}} = 2$ for the
institution, and the entropy falls from 2 bits to 1 and then to 0. The numbers are chosen for the example, which is
constructed.

**Understanding**, in this account, is a process and not a point. The $\sigma$-trajectory of a meaning is the ordered
sequence of context constraints that drives the entropy to zero, $H_0 > H_1 > \dots > 0$, each constraint removing the
candidates it is inconsistent with, as candidate elimination does in a version space. A single reading is the terminus
of that sequence, and the sequence is what a reader does in arriving at it.

What a reader learns along the way is where the naive reading and the contextual reading disagree. The divergence is
**surprise**. In its Bayesian form it is the divergence of the context-constrained belief from the naive one over
$N(T)$,
$$\mathrm{Sur}_{\mathrm{sem}} = D_{\mathrm{KL}}\big(P_{\text{context}}\,\|\,P_{\text{naive}}\big),$$
large exactly when the evidence forces a revision of belief (Itti and Baldi, 2009). Lindley's information gain and the
code-length saving of the framed reading over the naive one are its two other forms, and averaged over contexts the
three coincide in one mutual information, which is proved. A neighbor is proved as well: the discrete test of whether
a degree of freedom is resolved and the continuous measure of surprise are two readings of one Fisher information
matrix, the matrix that says how sharply the data pin down each parameter. Surprise is not a mood. It is the realized
information of a degree of freedom that was resolved or opened.

**Learning** is the persisted shape of surprise. One surprise on one sub-reading is a shock. When the same shape of
divergence recurs across sub-readings, a rule can be induced that predicts it, and the rule changes what is surprising
next. Learning is the shape, and not the shock. Its negative half is that you do not learn where your frame already
predicts correctly. You learn at the residual, where the current constraints fail, and the informative constraints are
those that kill a candidate you did not know was alive. Winston said it of his learner: the positive confirms, and the
near miss teaches (Winston, 1970).

Three kinds of information can be told apart.

| Kind | Semantic phenomenon | What carries it |
|---|---|---|
| Known knowns | The reading is fixed by structure | The enumeration $N(T)$, and the $\sigma_{\mathrm{sem}}$ trajectory |
| Unknown knowns | An expectation is violated, and the violation is the information | Surprise, as the divergence of the two readings |
| Known unknowns | A reading that structure does not fix, and that the system declines to fabricate | The remainder still to be told, and a certified abstention |

*Table 3.* The three kinds of information. The third is the remainder to be told, and equally a confident refusal to
guess.

With the kinds named, the dynamics of learning can be written. Each epoch injects $q$ external facts, readings
revealed directly. A fact does not resolve only itself, since committed to the substrate it becomes context that
resolves other readings through the genealogy: readings the learner was never told. The entropy therefore falls by
more than the $q$ facts told. The equation for the whole is the **Semantic Completeness Equation**,
$$\frac{dH}{dt} \;=\; -\!\!\sum_{v \,\in\, \mathrm{taught}(t)}\!\!\big(1 + \kappa(v \mid A_t)\big), \qquad H(0) = H_0,$$
with $A_t$ the set already taught and $\kappa(v \mid A) = \lvert \mathrm{cover}(v) \setminus \mathrm{cover}(A) \rvert$
the **marginal coverage** of $v$: how many still-unresolved readings its genealogy discriminates. The $1$ in $1 +
\kappa$ is the told fact's own direct share, and $\kappa$ is what it settles beyond itself. The lumped form is $dH/dt
= -(q + C(H))$, with $C(H) = \sum_v \kappa(v\mid A)$ the amplification that structure supplies; the summed form lets
the curriculum enter. The resolved-set function $f(A) = \lvert \bigcup_{v \in A} \mathrm{cover}(v) \rvert$ is monotone
and submodular, so $\kappa$ falls as $A$ grows, which is diminishing returns, and teaching by greedy maximum $\kappa$,
hubs first, is $(1 - 1/e)$-optimal for a fixed number of taught facts (Nemhauser, Wolsey and Fisher, 1978). These
three facts are proved, for coverage over a fixed structure.

Two phases of $C(H)$ follow, inherited from the homology with the bulk-to-tail transition of §5. In the **bulk**,
readings are correlated, one fact collapses a cluster, and the amplification is proportional to what remains, $C(H) =
\lambda H$, which gives
$$H(t) = \Big(H_0 + \frac{q}{\lambda}\Big)e^{-\lambda t} - \frac{q}{\lambda},$$
an exponential descent, with each fact buying more than itself. In the **tail**, readings are independent, nothing
propagates, $C(H) \to 0$, and $dH/dt = -q$: linear, and limited as PAC learning is, since each remaining bit must be
told. The transition between them is $H^*$, where structure stops doing the work and the statistical pole takes over.
Asked what kind of curve this is, exponential, linear or PAC-bounded, the answer is that it is each in sequence: a
convergence bounded by $H_0$, exponential in the bulk and linear in the tail, with the transition as its seam (Figure
4).
```
 H
 H0 |*
    |  *
    |    *          Bulk: C(H) = lambda H; each fact buys more than one bit
    |       *
    |          *
 H* |             *  <- the seam: readings become independent
    |               .
    |                 .   Tail: dH/dt = -q; each remaining bit is told
    |                   .
  0 +---------------------------------------------- t
```

*Figure 4.* The completeness equation's two phases. The curve falls steeply while structure amplifies each told fact,
and linearly once nothing propagates. The drawing is schematic and carries no scale.

Two statements about the seam are proved, each conditional. The bulk is bounded, $2H^* \le M$, where $M$ is the number
of readings that the taught facts can reach, on the hypothesis that every bulk step removes at least two readings.
What remains decays geometrically when each step contracts it by a factor $1 - 1/\sigma$. The form $C(H) = \lambda H$
is the mean-field case, and $C$ depends in fact on the connectivity of the genealogy and not only on the entropy that
remains. In a dense, overlapping genealogy the knee between bulk and tail is sharp because coverage saturates there,
and no scale-free hierarchy of hubs is needed.

Integrate the equation and a domain becomes a few numbers. The total semantic entropy $H_0(D)$ is the entropy of §2
counted over every text of the domain, $\sum_{T \in D} H(N(T))$: how much there is to know. Completeness$(t) = 1 -
H(t)/H_0$ is how far along the learner is, and the domain is solved at $H = 0$. The **structural leverage** $L(D) =
\int C\,dt\,/\,H_0$ is the fraction the substrate resolves without being told, and $I_{\mathrm{solve}}(D) = H_0 - \int
C\,dt$ is the information that must still be supplied after structure has done all it can. With the transition $H^*$
they form the tuple $(H_0, L, H^*, I_{\mathrm{solve}}, \text{Completeness}(t))$, an explicit and measurable
specification of what it takes to understand a domain completely. It is relative to the substrate, the closed basis
the domain is defined over, and that relativity is the feature. Most consequential domains contain a well-defined
artifact inside a messy, open field. What is claimed is the artifact, which is exactly what can be specified, and not
the field.

One constraint protects all of this. A frame that selects a reading must not remove the others, because a surprise has
to be able to break the story. The **falsifiability lower bound** states it: a valid **controller**, the process that
chooses the frame and sets the priors of its sub-frames, must leave $\sigma_{\mathrm{sem}}(T \mid
\text{meta-narrative}) > 0$, so that more than one lawful reading survives its priors and the other lawful readings
stay expressible. A controller that leaves 0 is a self-fulfilling frame. The failure the bound guards against is this.
A controller sees giants because it decided in advance to see giants, as Don Quixote does, and every sub-reading
confirms it, the naive and framed readings never diverge, and the surprise channel reports nothing. Three signatures
mark it, and they agree. A self-confirming query has expected information gain zero by construction, and a test whose
every outcome leaves the decision unchanged has a value of information of exactly zero. The frame is non-minimal in
code length, since forcing the residual to zero by inflating the model is memorization. And it has zero epistemic
value. These are equivalent: $\sigma_{\mathrm{sem}} > 0$ exactly when the information gain is positive, the epistemic
value is positive and the code is minimal. The pivot on which they turn is proved: a joint distribution has positive
mutual information exactly when the channel is not degenerate. The three reductions to the pivot are stated and not
separately proved.

A learner of meaning now has a space of readings to count, a trajectory by which constraints narrow it, a signal that
says where the narrowing was surprising, an equation for how fast it settles and a floor beneath which a frame may not
push the plurality. What it does not yet have is what to do when a rule it holds meets a case that contradicts it.

## 7. Significance and the Warranted Exception

Suppose we have been told of four stories he loves, and none has a romance in it, and we have supposed that he
dislikes romances. The fifth story he loves has one. A rule held with confidence has met a case that contradicts it.
The rule can be dropped, the case can be set aside, or the rule can be kept with a limit.

A reader of stories must keep it with a limit. The contradiction is a surprise, because the model broke here, and the
rule that produced the expectation must go from categorical to defeasible, so that it no longer claims universality.
Where the story supplies a distinguishing feature, the exception is recorded as a censor of the form *R unless E*, and
R is not retracted. That is defeasible revision by exception and not by deletion: the general rule survives, the
plural reading survives, and the exception is absorbed without collapsing either. The converse is accrual. A relation
that recurs across different actors should make the reader posit a rule, and each recurrence should raise the rule's
weight, while a candidate that has not yet reached threshold and meets a contradicting statement should be withdrawn
before it fires. A counterexample can mean an incorrect identity, an overbroad guard, a systematic exception, or a
genuinely different sign. Which of these a given counterexample is, nothing in the rule's history decides alone.

What then ranks one chain of reasoning against another, for a reader's own derivations? Significance does, and it
measures with surprise. The significance of a derived fact is how improbable its reconstruction chain is by idle
coincidence, because a chain that is improbable and also coherent is the interesting story. This is surprisal, $-\log
P$, turned inward on the reader's own derivations and not only on its input. It is not depth. It is depth weighted by
the branching freedom that the rules afforded. A long chain through steps that were each forced is not surprising, and
a short one that took a path among many open ones may be.

The weight is a bracket. Let a chain have $h$ hops, and let $B$ be the largest number of branches open at any hop of
the rule graph, and $b$ the mean. If every hop had the freest branching the graph allows, the improbability of a chain
would be $\prod_{i=1}^{h}(i \cdot B) = B^h h!$, and that is the ceiling of the improbability. If the branching were
constant, the number would be $b^h$, and that is the floor. In log space,
$$\text{floor} = h \log b, \qquad \text{ceiling} = h \log B + \log h!, \qquad \text{error} = \text{ceiling} - \text{floor}.$$
The true improbability lies in $[b^h, B^h h!]$, and where in the bracket is read off the real rule graph and never
asserted: the rule is to compute and not to impose. Correlation among the hops can only shrink the effective number of
independent choices, walking the ceiling down toward the floor as the chain deepens, and the estimate is worst exactly
where it is most relied on, so the reader should report the floor, the conservative reading.

The graph of narrative rules that this argument uses has a mean branching below one: the mean out-degree is about one
half, against a maximum near ten. Most derivable states are terminal. A character is dead, doomed or fallen, and
nothing follows from it. Two quantities then measure depth, and they move differently. The floor $b^h$ uses the mean
over the whole graph, and with $b < 1$ it falls as a chain deepens, so it scores a deeper chain lower. That is
correct, since where branching is low and paths re-converge a deep chain was nearly forced, and the weight declines to
manufacture significance that a shallow library of rules does not have. The path-local form keeps what the global mean
loses. The significance of a derived fact $j$ is
$$\mathrm{sig}(j) = \sum_{a \in \mathrm{anc}_{\text{shortest}}(j)} \log \deg_{\text{out}}(a) \qquad (\deg_{\text{out}}(a) > 0),$$
the sum, over the ancestors the fact descended through along its shortest derivation, of the logarithm of how many
ways each could have gone on. Every term is zero or positive, and a forced hop has out-degree one and adds nothing, as
an entailed step should. So this sum cannot fall as hops are added, and a chain rooted at a hub with many branches
scores by that local freedom and not by the global average. The same quantity is $\sum_i \log_2 b_i$ over a chain's
hops, in bits or in nats according to the base of the logarithm.

The two still leave a paradox: a deep chain of independent hops and a deep chain that collapses a whole cluster of
conclusions score alike on both, and they are not alike. Marginal coverage resolves it. In §6, $\mathrm{cover}(v)$ is
the set of readings that a taught fact's genealogy discriminates. Here a rule's coverage $\kappa(v) =
|\mathrm{cover}(v)|$ is the size of what is forward-reachable from $v$ in the graph of rules, and the marginal form is
$\kappa(v \mid S) = |\mathrm{cover}(v) \setminus \mathrm{cover}(S)|$. A source hub such as *kill*, from which being
dead, doomed, fallen and a tragedy follow, covers many nodes, while a terminal state covers none. A deep chain that
collapses a cluster has high $\kappa$, and is worth proposing as a rule that compresses it. A chain of independent
hops has low $\kappa$, and is left as the remainder to be told, $I_{\mathrm{solve}}$ of §6. In the code-length
reading, the rule earns its keep by the bits it saves. Significance is therefore the prior for induction and the point
at which induction stops, when $\kappa$ falls to zero. That is the tail of §6.

A last piece keeps the measure honest, and it explains what the fire of §1 meant by irrelevant bits drowning a story.
Some derived facts are structurally identical to signal at the level of the chain, and no composition of chain and
$\kappa$ can tell them apart. A parse that yields *woman —anger→ woman*, a reflexive fragment, has a chain and a
$\kappa$ like any other. The resolution of signal from noise is therefore inherent in the **spine**, the facts the
text itself states, and is not statistical: an outside read of corpus frequencies is useful, and never the fundamental
resolution. A fact is **spine noise** if its verb is of low content, if its subject is a closed-class function word, a
bare determiner, or if a coordination placeholder stands in either role, or if its subject is its object. Statives
such as *becomes dead* are never floored. A weighted ranking then puts the spine-clean facts first and sorts them by
significance, so the order of the key is $(\text{spine-noise},\, -\mathrm{sig})$, and nothing is dropped: noise is
flagged and sunk. What is significant stands at the top and what is not stays in the record.

Now return to the romance. A rule, *he dislikes romances*, was confirmed by four stories with none and contradicted by
a fifth with one. A rule that is confirmed in some reads and contradicted in others is **oscillating**. It is neither
a rule to delete nor a fact: it is an over-general law that holds in a sub-region, and the oscillation announces where
the boundary of that sub-region lies. A reader must look for what separates the cases: a kind that every case the rule
fit shares, and that no contradicting case has. The rule is then narrowed to that kind. Take a rule that anyone who
kills becomes fallen, confirmed on royalty and contradicted on a soldier who killed lawfully: it narrows to *the
victim is royalty*. Each narrowing is strictly more specific and so descends a finite hierarchy of kinds, which is why
the process terminates. Where no kind separates the cases, the oscillation is logged, and the oscillation is the
finding. Read this way, the narrowing of a rule by what separates its confirmations from its exceptions is the form of
"tolerated in these, not in those": the taste that tolerates romance in epics or classics and not in science fiction.

The other half of the statement, that a story can be so good that some bad parts are tolerated, concerns weighing. A
story is read by its significant chains. A part that ranks low is sunk and kept, and the love attaches to what ranks
high. What remains is to set one violation against many confirmations. A candidate rule, *he dislikes romances*, makes
a prediction on each story, and each prediction is **confirmed**, **contradicted**, or **standing**, which is to say
that the candidate has no sign-definite opinion there, the informational zero. Should one contradiction among many
confirmations end the candidate? The coherence meter of Homeostat, a system that ranks candidate explanations by how
their predictions fare, answers by counting outcomes. It takes the ternary of §3 as a track record, read as a count of
eliminations and never as a vote.

With $n_+$, $n_-$ and $n_0$ the three counts, $n = n_+ + n_- + n_0$, and $o = 3$ outcomes, the meter is
$$\mathrm{meter}(n_+, n_-, n_0) \;=\; \frac{n_+ - n_-}{\,n + o/2\,}.$$
It is the net confirmation of the Krichevsky–Trofimov predictor, the add-one-half estimator of a rate process over $o$
outcomes. The half added to each category cancels in the numerator, which leaves $n_+ - n_-$, and the denominator $n +
o/2$ carries the correction for a small sample. Four properties follow. A single confirmation reads $1/2.5 = 0.4$, and
two of two confirmed read $2/3.5 \approx 0.57$, below twenty of twenty, $20/21.5 \approx 0.93$, so that a small sample
is not trusted as a large one is. A standing outcome dilutes the score toward zero and never subtracts from it, so a
candidate that only abstains reads zero. One contradiction among many confirmations moves the score a little and does
not end it: nineteen confirmations and one contradiction read $18/21.5 \approx 0.84$, against $0.93$ for twenty
confirmations. The romance rule, with four confirmations and one contradiction, reads $3/6.5 \approx 0.46$: held
loosely, and not dropped. And the calibration has a cost that the meter reports, the minimax regret of the normalized
maximum likelihood distribution, which is, to leading order, $\tfrac{o-1}{2}\log_2 n$ plus a constant, and so about
$\log_2 n$ bits for $o = 3$. The track record is modeled as a rate process over exactly these three outcomes, after
Rissanen and Shtarkov, and the optimality core of the regret bound is proved.

How a rule that has survived its exceptions becomes a fact, and what that requires, is the next section.

## 8. Promotion, Bridges and the Guard

Read as tellings, the Crimean War and *Macbeth* are both tragedy-shaped: each is the fall of someone whose own act
dooms them. Neither telling supports that law alone, and what a reader induces from one telling is returned with that
reading and dies with it. Together they support it, and the law is a rule that neither contains. A reader of a corpus
must therefore be able to promote a rule that every case supports into a fact that it keeps, so that the connections
between dimensions become rules of their own. What makes a candidate rule admissible as a fact, and what promotion
does to the dynamics of §6, is the question of this section.

The equation of §6 describes a learner taught from outside. $q$ facts arrive each epoch and structure amplifies them
by $C(H)$. A corpus that teaches itself adds a term,
$$\frac{dH}{dt} \;=\; -\big(q_{\mathrm{ext}} + q_{\mathrm{ind}}(H) + C(H)\big),$$
where $q_{\mathrm{ind}}(H)$ is the rate at which admissible promotions occur when $H$ remains. The two amplifiers are
different in kind. $C(H)$ amplifies within a text, through the structure that one reading brings.
$q_{\mathrm{ind}}(H)$ amplifies across the population, through rules that no single reading supports. They are
coupled, since a promoted rule is itself an edge in the graph, so it raises coverage, and coverage feeds $C$.

What must still be told splits accordingly:
$$I_{\mathrm{solve}}(D) = I_{\mathrm{ind}}(D) + I_{\mathrm{ext}}(D), \qquad L_{\mathrm{ind}}(D) = \frac{I_{\mathrm{ind}}}{I_{\mathrm{solve}}},$$
with $I_{\mathrm{ind}}$ the part the corpus can teach itself and $I_{\mathrm{ext}}$ the part a teacher must supply,
and $L_{\mathrm{ind}}$ the self-teaching fraction. The first part is latent and unreachable in any one read: a single
story does not support the law, and the stories together do. $I_{\mathrm{ind}}$ is the information of the law that
makes the Crimean War and *Macbeth* both tragedy-shaped. The extended specification of a domain, which is conjectured,
is the tuple $(H_0, L, L_{\mathrm{ind}}, H^*, I_{\mathrm{ext}})$.

Whether the extension's central quantity means anything depends on the guard. A rule that a reader confirms from its
own derivations reduces $H$ by construction while carrying no information. The descent would look fast and mean
nothing, and $L_{\mathrm{ind}}$ would tend to one vacuously. Without the guard $q_{\mathrm{ind}}$ and
$I_{\mathrm{ind}}$ are undefined, which is argued here and not proved, so that the guard is a condition of
well-definedness on the mathematics and not only of caution. A case shows the vacuity. A reader takes a killing and
derives that the victim is dead. If it then counted that derived fact as confirmation of the rule that a killing makes
its victim dead, every story in which the rule fires would confirm it, and the rule's support would grow with the
number of times it had been used and not with anything the stories said. The same principle holds for a memory in
general (*What an \<Object> Is*): only a signal independent of the memory can teach it. With $X$ the truth, $K$ the
memory, $Y$ the candidate and $Z = g(K, Y)$ the memory's own answer,
$$I(X; K, Y, Z) = I(X; K, Y),$$
since $Z$ is computed from what $K$ and $Y$ already hold, and nothing computed from them says more about $X$ than they
do. A call $W$ that the memory and the candidate fix teaches nothing either, since $I(X; W \mid K, Y) = 0$ for it.

A promotion is admissible when three conditions hold. Its confirmation is sourced from the stated spine. The corpus
still admits plural lawful readings after the promotion, $\sigma_{\mathrm{sem}}(D \mid P \cup \{r\}) > 0$, with $P$
the rules promoted so far and $r$ the candidate. And the rule's marginal coverage is positive, so that a candidate
which recurs but re-derives only what was already reachable is not promoted. The first condition is structural and not
a matter of discipline. A fact counts as anticipated only if it is derived and a corroborating fact stands in the
stated spine. The stated spine and the derived facts are different sets, so a reader cannot confirm a rule from its
own output, since the shape forbids it. Corroboration is lenient about the copula, so that *Duncan is dead*
corroborates *Duncan becomes dead*. The second condition rests on the falsifiability bound of §6. It is evaluated as a
plurality count, whether more than one reading survives the rules, which stands in for $\sigma_{\mathrm{sem}} > 0$,
and it is proved that if every hypothesis answers every query alike then two distinct hypotheses cannot be told apart.

The deepest limit is on the guarantees of §6. They hold for coverage $f(U) = |\bigcup_{v \in U} \mathrm{cover}(v)|$
over a **static** structure, in which $\mathrm{cover}(\cdot)$ does not depend on the chosen set. In the corpus loop it
does. A promotion adds an edge to the graph that $\kappa$ is read from. Let cluster $A$ reach a node $x$ by a rule
$r'$, and let cluster $B$ be disconnected from $A$. Let $r$ be a **bridge**, an edge from $x$ to $B$. With nothing yet
chosen, adding $r'$ covers $x$ and $A$'s small downstream, and the gain is small. With $r$ already chosen, adding $r'$
reaches $B$ through $x$ and the gain is large (Figure 5). So for $S \subseteq T$,
$$f(T \cup \{r'\}) - f(T) \;>\; f(S \cup \{r'\}) - f(S),$$
and diminishing returns fails. The gain is super-additive, and $r$ and $r'$ are complementary and not redundant. This
is a constructive counterexample, and it is stated and not proved in general.
```
   cluster A                          cluster B
   [ a1  a2 ]  --- r' --->  ( x )  --- r --->  [ b1  b2  b3  b4  b5 ]

   Nothing chosen yet.  Adding r' reaches x and A's small downstream:           gain small.
   r already chosen.    Adding r' reaches x, and through r all of cluster B:    gain large.
```

*Figure 5.* The bridge counterexample. The gain from $r'$ grows once $r$ is in place, so the two rules are
complementary.

This is no edge case. A bridge is the shape of a deep inference: a rule learned from two instances that fires cold on
an unseen domain joins two clusters that were apart. Every deep inference worth having is a bridge of this kind, so
that the cases that violate submodularity are the interesting ones. The staircase light of §3 is the extreme case of
the synergy, where neither switch says anything alone. Here it is in what becomes derivable and not in bits. A single
bridge can matter a great deal. In a reading of *Macbeth*, promoting the one bridge that leads from *aid* to
*ascendant* raises the coverage of sixteen other nodes.

The counterexample does not arise in a graph that is dense and connected, with almost nothing left to bridge, as the
graph of §6 is. What survives on the rule graph is monotonicity, since reachability under a forward closure never
shrinks when an edge is added, and submodularity away from bridges, within a connected component. The right object for
the rest is bounded curvature, or a bounded **supermodular degree** $d$, which counts for each element how many others
it is complementary with (Feige and Izsak, 2013). The result that is proved concerns a sequence of numbers and
mentions no graph. For real numbers $\mathrm{opt}$ and $\mathrm{gap}_0, \dots, \mathrm{gap}_t$, if $\mathrm{gap}_0 \le
\mathrm{opt}$ and each step contracts the gap by the factor $1 - 1/((d+1)t)$, then after $t$ steps
$$\mathrm{opt} - \mathrm{gap}_t \;\ge\; \big(1 - e^{-1/(d+1)}\big)\,\mathrm{opt}.$$
That greedy maximum-$\kappa$ promotion on a rule graph meets this hypothesis, with $d$ bounded by the number of
promotions that join previously disjoint components, is the conjecture. If it holds, the guarantee degrades in $d$ and
recovers $(1 - 1/e)$ at $d = 0$.

The rule graphs of real readings are far from the bridge-free case. They are fragmented, with between fifteen and
twenty-six components, so that $d$ is bounded, statically, by the number of components less one: a number in the tens
and not zero. The $(1 - 1/e)$ needs $d = 0$.

A rule that has been admitted is a fact within the corpus. What does a learner do with a fact that no longer helps?

## 9. What May Be Forgotten

Suppose a taste has been fixed exactly by four tellings, as in the small case worked in §12, and a fifth arrives, of
any kind. It kills no rival that was alive. Every test after SC = 1 is of this kind, and a fifth telling is redundant.
Whether any of the four could be dropped is a different question, and in that case none can, since three tellings do
not suffice. What may be forgotten is what the rest of the specification already fixes.

Promotion and the corpus generate meaning: they accumulate $\sigma$. Forgetting runs the same invariant backward.
Given the structure accumulated, it prunes it to raise the signal-to-noise of what remains. Forgetting is safe when it
preserves what was specified. Equivalent programs are specified alike (representation independence), and a constraint
is redundant exactly when it has zero information gain (redundancy), so that with the nouns carried over as in §6 the
criterion is this. A spine edit is safe to forget exactly if it preserves the significance-weighted closure: if
re-deriving after the prune leaves the high-$\kappa$, spine-clean survivors that witness $\sigma_{\mathrm{sem}}$
unchanged. The derived facts are divided by the ranking of §7 into signal and noise, and a noise fact may be forgotten
if it is not an ancestor of any signal fact in the derivation graph, taking every path of premises and not only the
shortest. That this ancestor test is equivalent to the criterion is conjectured. The operation is a selection. The
closure is never mutated, and committing a forget has an undo.

The forward trajectory of §5, read in reverse, is wake and sleep. Waking is the forward greedy trajectory: derivations
are added and the bulk is accumulated, which is correlated, redundant and prone to drift. Sleep is redundancy
elimination back to the minimal witness: the derivations that the redundancy theorem certifies one by one as carrying
no information are struck, and the independent tail is kept, where the degrees of freedom that carry meaning lie. A
spurious memory is a derivation of zero $\kappa$. Read this way, the reverse learning that Crick and Mitchison (1983)
proposed is greedy $\sigma$-reduction under a preserved witness. To forget the statistical bulk and keep the exact
tail is the statistical-to-exact transition of §5 enacted offline. That consolidation minimizes the specification free
energy of §5, sleep as inference, is conjectured.

Someone has to read the stories, hold the rules, promote and demote them, and do the pruning. What that is, is the
next section.

## 10. The Machinery That Reads Stories

Given the text of *Macbeth*, Regenesis reports that King Duncan becomes dead. The text never states the fact in those
words. Regenesis derives it from a killing that the text does state, by a rule that says whoever is killed becomes
dead, and it can name the rule and the sentence the derivation rests on. That is story understanding in Winston's
sense: drawing out what a story implies and never states (Winston, 2011). Regenesis is a deterministic port into
Python of Genesis, Winston's engine, which reads short stories in simple English and derives such consequences with
commonsense rules, and it is a conservative extension: where the two overlap, a reading is the original's. It is the
machinery that this chapter's account runs on. A parser supplies for each role in a reading a confidence and a
provenance, and the engine resolves a role or abstains, and never fabricates.

A reading is a set of **role-frames**, each a verb together with the roles it takes and the entities that fill them,
rendered *subject —verb→ object*: *Macbeth —kill→ Duncan*. Polarity is part of a fact's identity at every layer. A
constructed case shows why. Suppose a text states that Macbeth did *not* kill Duncan. A rule that fires on a killing
must not fire on this denial. If it did, the engine would derive from the denial that Duncan became dead and that
Macbeth became fallen, and would write itself a law from a statement that says the opposite. Pattern and datum must
therefore agree on negation, and a rule never fires on a stated denial.

Rules come in four moods, each introduced by one English word and all sharing one parse.

| Word | Kind | What it does |
|---|---|---|
| *then* | Deduction | Fires forward, always true: form recognition, commonsense equivalence |
| *may* | Explanation | Applied backward: observing the consequent abduces the antecedent as an unstated cause, a hypothesis never asserted as derived truth |
| *must* | Presumption | A forward, defeasible leap to an unstated resolver, a weaker claim than a deduction, added as a leaf and never fed back as a premise |
| *cannot* | Censor | Vetoes a derivation during the fixpoint |

*Table 4.* The four rule moods of Regenesis.

Presumptions are leaves so that a hard deduction never rests on a defeasible leap. A presumption is marked, is
retractable if later contradicted, and can be vetoed by a censor as a deduction can. The mood does the work of
warrant, in the sense of *What an \<Object> Is*: what a derivation may be taken to assert depends on the rule that
produced it.

Rules are gathered into a **universe**, a library of rule bundles with an index of archetypes. An **archetype** is a
recurring story shape such as tragedy, betrayal or revenge, and its rules are loaded only when a verb of its **trigger
class**, the kinds of verb that signal it, occurs in the story. A **genre ground** of commonsense, inherited by every
story of the genre, is always loaded. For *Macbeth*, the ground holds that whoever is killed becomes dead, and the
verb *kill* triggers tragedy. Tragedy is a genus with species under it. The doom species, in which one who murders is
doomed by the act, registers as tragedy as well. A conjunction of premises is the only way to write a bridge between
two clusters of rules, and a universe of single-antecedent rules has no bridges, which is the property that §8 says
matters.

A story is understood by a pipeline. Prose is parsed into contracts, which are lifted into role-frames. The rules and
facts the story selects are run to a fixpoint by forward chaining, under the guards and the censors. The closure has
two parts, the stated spine and the facts derived beyond it, and the derived part is ranked by the significance of §7.
In *Macbeth* the spine holds the killing and the derived part holds that Duncan becomes dead and that Macbeth becomes
fallen. The same pass yields the rules the read wrote itself, the presumptions, the explanations and the beliefs the
text contradicts. A held fact and its derived negation that coexist in a closure are a retraction, the belief-revision
event that §6 calls a surprise, and the pair is logged. Nothing follows where nothing is warranted, and the engine
says that it abstains.

Several readings of one story coexist, which is plurality in the sense of §2. The engine recognizes an archetype for
each clean derived fact that an archetype's rules produced, and ranks the recognized archetypes by the summed
significance of the derivations they fired on, so that a deep pattern such as tragedy leads a shallow over-fire. They
are not exclusive, and what is reported is what the engine's own rules recognized. A frame, the rules together with
the identity that is its reading lens, is admissible only if it is falsifiable: it must not collapse the derivable
facts to a single self-confirming reading. The test requires that forward chaining under the frame yield more than one
fact, a count that stands in for the retained-plurality floor of §6 and for $\sigma_{\mathrm{sem}} > 0$.

One story can teach a rule. Where a text asserts a cause, the engine writes a rule from that single stated causation.
It is sound from one example because nothing has to be counted to close a gap between correlation and causation, and
the rule's generalization ranges over the bounded profile of kinds that the parser supplies. A chain of derivations
can be compressed into one macro rule, which is chunking. A candidate rule that has not reached threshold and meets a
contradicting statement of the form *does not* is withdrawn before it fires. When several rules differ in exactly one
position, the version-space step merges them into one rule with a variable there, guarded by the kind the entities in
that position share. Suppose a read yields that Duncan's being killed makes him dead and that Banquo's being killed
makes him dead: the two merge into a rule that whoever is killed is dead, guarded by *person*. That is the form of a
general rule taking the one thing that varies across cases, as the elements two stories have in common take their
shape in §3. It merges only where at least two distinct entities appear in that position, since a position with one
has nothing that varies, and a variable there would leave the consequent free. A candidate confirmed in one read and
contradicted in another is oscillating, and is specialized to a guard as in §7. Oscillation is a Boolean property of a
candidate, a confirmation and a contradiction each seen at least once, and a candidate is not scored by how many of
each.

Across stories, three tools take over. The first is a recurrence count. It tallies the patterns, the learned rules and
the tails of derived states that recur across stories, and takes as common any that at least two stories show. If the
Crimean War and *Macbeth* each end in a fallen protagonist, the count finds the shared tail, and it reports the most
specific kind that the protagonists share, as a king and an emperor share *royalty*. A single occurrence is never a
shared frame. The count does not see the graph, and the second tool does. The **ledger** is the running record of
candidate rules from all reads. It ranks them by the marginal coverage $\kappa$ of §6 and §7, merges the candidates
that are the same rule, and keeps each rule's groundings in the reads that supported it.

The third is the **frame-of-frames**, and it is the machinery by which the engine reads across stories. A single pass
derives the states of each part of a story. But the rising action of a story, or of a game of chess, lives in the
trajectory of those states and not in any one of them. The frame-of-frames pools the derived facts of every read,
restates each as a sentence, assembles one meta-narrative, and reads that with a second universe. The result is a
derivation over the derivations, and never a frequency count, since a verb histogram cannot tell a real bind from a
coincidental pile of moves. Applied across a corpus, this recognizes the architecture that the population shares,
which is visible only across reads: that the Crimean War and *Macbeth* are both tragedy-shaped. It recognizes. It
promotes nothing, since promotion must be confirmed by the stated spine of the original reads and never by the derived
spine of the meta-read, or the loop would confirm itself.

The promotion itself is the **corpus fixpoint**. It reads the corpus, promotes every admissible candidate under the
three conditions of §8, rereads the whole corpus with the expanded rule set, and repeats until no new admissible
candidate appears, the fixpoint where $\kappa \to 0$. A converged result requires a final round that read every source
under the final rules and changed nothing. Promoted rules are a per-read parameter and never alter the shared library,
and each rule is promoted at most once. Termination follows from that, together with the finiteness of the space of
rules that can be chunked. A promoted rule can also be pulled back out. A consequent that the corpus contradicts, or
that a censor forbids, demotes the rule, in a single veto that does not weigh one contradiction against the
confirmations that promoted it, and a demoted rule is never promoted again.

Table 5 sets each move of the account of the classics lover against the part of the account that carries it.

| The move | Where the account carries it |
|---|---|
| Plural lawful readings of one telling | §2, and §10: several archetypes recognized in one story, ranked, none exclusive |
| Both ruled X, so hypothesize that he likes X | §3 and Figure 2; §8 and §10: recurrence across reads, version-space merge, the ledger ranked by $\kappa$, promotion of spine-confirmed, plural, $\kappa > 0$ candidates |
| Both not Y, so hypothesize he dislikes Y | §3 (the second row of Figure 2) and §12 (the toy); learning at the residual (§6) |
| Contradiction, so not a function of that dimension | §3 (the third row of Figure 2), §11 (the facing and terrain arms) and §12 |
| A warranted exception does not kill a rule | §7: defeasible revision by exception, oscillation specialized to a guard, significance ranking and the coherence meter; §10: presumptions, the retraction, censors, demotion |
| Connections between dimensions become explanatory rules, parsimoniously | §3 and §12 |
| Exact learning | §4 to §6 and §12 |
| The moves run on a world that keeps its own record: arms as tellings, "not ruled" kept apart, a surprise that locates a boundary | §11 |

*Table 5.* Each move of the account, and the part of it that carries it.

The account has so far been run on a toy and on texts. Whether it holds on a world, a closed one that keeps its own
record of who did what, is the next section, and how the parts make one field is the last.

## 11. A Story in a Physical Space

Black & White (Lionhead, 2001) is a game in which the player is a god whose Hand throws rocks at villages. Demis
Hassabis was an early lead of its AI, and Richard Evans built the Creature AI it shipped with. Read from inside, it is
symbolic and deterministic, and it keeps two things side by side. One is the engine's record of who did what to whom.
The other is minds that know part of it. That is the shape this chapter has been about, in a world small enough to run
the account on. Eden runs the shipped original exactly and reads its rules by experiment, each experiment registered
before it is run. This section reports what has been measured, with its sizes: one saved game, one throw in an arm, one
to four villagers in an arm. Nothing in it is proved, and a reading is called a reading.

The theory applies to this world for a reason that is also a condition. The results of §4 and §5 are proved for finite
domains with faithful oracles (Table 1). The game is a closed, defined artifact, and it answers for itself. Eden's
runtime is exact: on the pairs compared (a run native until a fixed tick against the same run in the interpreter
throughout, for the arms below and the arm before them), the instruction totals, the guest digests and the end dumps
agree byte for byte, so a throw replayed from the save is the same throw. The game is a faithful oracle for its own
rules. The other condition is not met in the same way. The rivals are the ones a reader of the code registered by hand,
and not the mutants of a policy $\mu$, so $\sigma$ is not computed here and no list of rivals is claimed complete.

Each scored arm is a telling, and each rival rule registered before it is a candidate, in the sense of §3 and §4. The
candidate here is a rule about when a thrown rock moves a town's belief, stated with what would kill it: only a villager
facing the act is told, killed by an available villager in range, facing away, that is told all the same. Figure 6 sets
three arms in the form of Figure 2.

```
 Dimension             One villager          Another               What the pair licenses
 facing the act        faces it (one);       faces away (three);   Delivery is not a function of facing:
                       delivered             delivered             a strong hypothesis, informative.
 terrain between its   clear to the impact   hidden from the       Delivery is not a function of terrain
 eye and the impact    point (two);          impact point (one);   hiding the impact point. The same row.
 point                 delivered             delivered
 life, either side     0.424;                0.0546;               Life separates the pair: a rule that
 of 0.15               delivered             refused               ignores life is killed.
```

*Figure 6.* Three arms of one experiment, in the form of Figure 2. The first two are the third row of Figure 2, a
contradiction between two villagers who were both told. The third is a separating test: the two villagers differ on the
dimension and in the outcome.

Each row is one throw in one save. In the facing arm four villagers walked within range, one facing the throw and three
facing away, and all four were delivered the reaction and added to the town's belief. In the terrain arm one of three
villagers had the impact point hidden from its eye by terrain, and it was delivered; the Hand, 2.7 m above the ground,
stayed in view of all three, so the arm tests the hiding of the impact point and not of the act. In the life arm there
were two villagers, and the facing of neither is claimed. The arms say that delivery is not a function of facing or of
terrain between the eye and the impact point, as far as one throw each shows. They do not say that the amount a villager
takes is independent of either: the sample has one facing villager and one hidden one, and the amounts were not matched
to facing. The pair of the life arm does not test a villager just either side of 0.15, and it leaves open a high-life
villager refused for another cause. The staircase light of §3 applies: a rule that depends on two dimensions jointly
could look uninformative on each.

The reading of the code did the bulk and the runs the tail. Reading the path from the thrown rock's reaction to the
town's ledger of belief found an availability test, a priority gate and a range, and no test of sight or facing in the
functions read. That excluded at once every rival that put a sight test on the path, as one shared dimension excludes a
family of tastes in §3 and as the first tests do in the bulk of §5. The structural leverage $L$ of §6 is that fraction.
No $L$ has been computed and the rivals were not counted, so this is a reading of the figure and not a measure. Each run
was chosen for one rival the reading could not exclude, because some functions on the path were read by name and not by
body, and a hidden test might have been in one of them. That is the tail: each telling separates one surviving rival.

The fourth row of Figure 2 was needed before the first arm could be scored. The facing site was first chosen with
villagers who were standing still, and their facing field read the same value, 0, for every one of the six that were
read. Counted as a facing, that reads a field that says nothing as an answer about which way the villager looks. Whether
a standing villager's field is its facing or an unset field is not known. The convention for the field had been fitted
on villagers who walked, 110 of 110 agreeing, so a walker's facing is ruled and a standing villager's is not. Counting
it was the closed-world move that §3 forbids, and the correction and then the review caught it. The site was redone with
walkers only, and the claim about the life arm's two standing villagers, whose field also read alike, was withdrawn. The
third value, not ruled, is the game's own null, not probed and never guessed.

Twice the model broke, and each break located something. In the first, a rock set down gently created no reaction at
all. Four pilot throws released the rock at a squared horizontal speed of 0.03 to 1.41, against a constant of 4.0 in the
game's table, and none made the type-9 reaction (radius 25.0 m) that the earlier arms had. The break found a boundary. A
thrown object makes the reaction unless it is set down gently, which is a squared speed at or below 4.0 and no
intersection to be raised out of: a censor of the form *R unless E* (§7), with R the reaction and E the gentle set-down.
An earlier confirmation of the plain rule had been an exception passing as the rule. The throws of that arm had a
villager within 0.4 m of the release, and the rock was raised out of the intersection, the one way a slow release still
makes the reaction. The scored throws, released at a squared speed of 38.5, made it on the fast branch. That the
condition is the whole of it is inferred; the code it is inferred from was read in the disassembly.

In the second, a predicted sum came out at 0.62 of itself. The registered clause said that the town's belief amount
would rise by the sum of the amounts the villagers added. It rose by 0.6202 of that sum in all three arms, so the clause
is refuted as registered. The residual was a rule: at each update of the town's belief the game multiplies the amount by
0.997, 159 updates ran between the throw and the reading, and $0.997^{159} = 0.620$. The records show the amount falling
by that factor at consecutive updates. This is surprise in the sense of §6: the registered reading and the one the
evidence forced diverged, and the divergence resolved a degree of freedom. That the factor is the value of a field in a
player's info block, which the dump does not hold, is inferred. Why the town's belief in the control falls and in the
throw arms hardly does is not read.

So far the game has been read. The rest is a design, proposed and not built. The game has a mind of this kind for the
Creature, which learns from what it sees. The extension is to give every villager that mind and to read it with
Regenesis, so that the machinery of §10 runs on a physical space. A villager's mind is a Regenesis read of what it
perceived. The Hand's act is the outer story, the engine's record, and what the villager saw of it is its telling, the
inner story. Two villagers read one act lawfully and differently, one having seen the Hand and one only the impact, and
each reading is complete in its frame (§2). The plurality is grounded in geometry, because who could see what is
computed from the terrain and not chosen: the line-of-sight reader of the terrain arm already gives sight of the Hand
and sight of the impact point as separate classes. A role's sub-universe is a Regenesis universe, a bundle of rules
loaded by the trigger class of §10 over a genre ground that every villager inherits, so that what a villager is in its
village selects its rules and the ground is shared. The moods of Table 4 carry the inferences a physical story needs.
Winston's "a person who is killed is then interpreted as dead" is a *then* deduction, and "dead can't feel anger" is a
*cannot* censor that vetoes the derivation of anger in a dead villager. These are conjectured as a design. Nothing of it
exists in Eden yet.

The guard of §8 becomes, in a world, a constraint on shape. A villager confirms or promotes a belief only from what it
perceived, its stated spine, never from its own derivations. The engine's truth ledger is the only spine there is, and
each witness's spine is the part of it that its perception reached. What the engine knows to be true is then kept apart
from what a witness believes, in two sets that cannot be confused, as the stated spine and the derived facts are in §8.
Evans asked the same of his Creature and called it epistemic verisimilitude. Whether the shipped game keeps the law
beyond the Creature is the open question, and the arms give a partial answer: the delivery to a villager tests
availability, range and life, not sight, and a villager whose view of the impact point was blocked by terrain was told.
The game's belief path, as far as it has been read, takes the record as it stands. The guard is where Eden would go
beyond it, and it is conjectured.

The game and the account part in two places, both measured. The game's belief of a town is a frequency count, a sum of
the impressions of villagers, each a number added when one takes a reaction in. It says how much, and not why. The
frame-of-frames of §10 is a derivation over derivations, a reading of the pattern of what was derived, which a count of
the same events cannot give. And the game forgets by uniform decay, a factor of 0.997 on the whole amount at every
update, whatever it holds, where §9 forgets only what the specification already fixes, an edit that leaves the
significance-weighted closure unchanged. The decay preserves nothing in particular.

What stands, then, is this. The three arms and the two breaks are measured, in one game, at the sizes given, and the
code behind them is read. The reading of the arms as tellings, and of the code reading as the bulk and the runs as the
tail, is an interpretation. The minds and the guard are a design. The game is a closed artifact inside an open field,
and the artifact is what can be specified (§6). How the parts make one field is the last question.

## 12. One Field, and the Path to Exact Learning

A small domain carries the whole path. Let a story have three properties, each yes or no: epic, tragic and romantic.
Let a taste be a rule that, for each property, requires yes, requires no, or ignores it, and say that a person with
that taste loves a story exactly when it meets every requirement. There are $3^3 = 27$ tastes, and a reader who knows
only that the person has one of them holds $\log_2 27 \approx 4.75$ bits of uncertainty about which. The case is a
constructed toy, built to show the counting, and a taste that tolerates romance in epics and not in science fiction
needs the richer space of §3, over which the same counting applies. The true taste here requires epic, requires no
romance, and ignores tragedy.

He loves a story that is epic, tragic and not romantic. The tastes it fits are those that, on each property, either
ignore it or require the value the story has, which are $2^3 = 8$ of the 27. He loves a second, epic, not tragic and
not romantic. A taste that requires tragedy does not fit it, and one that requires its absence does not fit the first.
Only tastes that ignore tragedy fit both, and four remain, an entropy of 2 bits. The pair has done what Figure 2 says.
The contradiction on tragedy has removed every taste that required either value of it, the agreement on epic and on
romance has removed every taste that required the opposite of what both stories have, and 23 of the 27 are gone. This
is the bulk. The four that remain are those that require epic or ignore it, and require the absence of romance or
ignore it (Figure 7).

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

*Figure 7.* A toy domain of 27 tastes, worked by hand. The first two tellings are the bulk and the last two the tail.

A search over all the suites confirms that three tellings do not suffice. In the language of §4, $\sigma = 4$ for this
taste in this space. The first two tellings are the bulk, which removed 23 of the 27 tastes and more than half of the
4.75 bits at once. The last two are the tail, which removed three between them, each by a separation that no story
already told could supply. Bulk and tail are used here in the sense of §5, the steps in which a telling removes two or
more tastes and the steps in which it removes one. The bits include the true taste among those that fit, as in §6,
where the specification entropy $H_i$ of §5 counts only the rivals and would begin at $\log_2 26$.

The same small case shows what is approximate and what is exact. After two tellings, two of the rivals each differ
from the true taste on a quarter of all stories, and a statistical learner that accepts an error of a quarter could
stop at the true taste or at either of them. After four tellings the reader holds the taste exactly, and every other
lawful taste has been told apart from it. The difference is the one drawn at the phase transition of §5: in the bulk
each observation removes many alternatives, which is statistical learning, and the learner may tolerate a residue; in
the tail what is left are rivals that the stories already told cannot separate, so that each further telling is chosen
for the separation it alone supplies, which is exact identification. What makes the counting apply to a real domain is
the structure of §4 to §9, and Table 6 puts those parts side by side.

| Quantity | The question it answers | Stated in |
|---|---|---|
| Surprisal and entropy, $-\log_2 p$ and $H$ | How much does an outcome say, and how uncertain is a source, under a model | §1 |
| Rate–distortion, $R(D)$ | How few bits does a description need, for the question it serves | §1 |
| $H(N) = \log_2 \lvert \cdot \rvert$ over readings | How many lawful readings remain | §2 |
| $\sigma(P,\mu)$, the teaching dimension and its four neighbors | How many constraints distinguish this target from every lawful rival | §4 |
| Greedy decay, entropy per test, the bulk and the tail | How fast a specification settles, and where it changes character | §5 |
| $\sigma_{\mathrm{sem}}$, the counterpart of $\sigma$ for readings | How many context constraints fix one reading of a text among its lawful readings | §6 |
| Surprise, $D_{\mathrm{KL}}$ | How far a context moved a reading, which is where learning happens | §6 |
| $\kappa$, and $C(H)$ | How much one told fact settles beyond itself | §6 |
| Significance, $\sum \log \deg_{\mathrm{out}}$ | How improbable and how coherent a chain of derivation is | §7 |
| $I_{\mathrm{solve}} = I_{\mathrm{ind}} + I_{\mathrm{ext}}$ | What must still be told, and whether the corpus or a teacher tells it | §8 |
| The guard, and the falsifiability bound | When a quantity is well defined, and when a frame may be trusted | §6, §8 |
| The composition gap | What it costs when separately made specifications disagree | §5 |
| Safe forgetting | What may be dropped without changing what is specified | §9 |

*Table 6.* The quantities of the account, each in the setting in which it is defined, and the question each answers.
$\sigma$ is defined over a program and a mutation policy, $\sigma_{\mathrm{sem}}$ over the readings of a text, and
significance over the rules and derivations of a read.

Shannon set meaning aside to measure the transmission of a message. Carnap and Bar-Hillel measured the content of a
statement by the states of affairs it excludes. The question that comes next is about a specified object and not a
transmitted one: how many constraints it takes to exclude every lawful alternative, how fast the exclusion settles,
which constraints are told and which are structure's to give, and what the learner must be sure of before it counts a
rule as fact. For programs the answer is a complexity measure with its dynamics. For the readings of a text it is a
learning theory with an equation for how a domain is learned. Each answer is a count in bits or in constraints over
its own set of alternatives.

The path from approximate to exact learning runs through these parts. It begins from a defined domain. Exactness is
relative to a substrate, the closed basis the domain is defined over, and most consequential domains hold a
well-defined artifact in a messy, open field; the artifact is what can be specified. For the man who loves *Beowulf*
the artifact is the space of tastes over a stated set of dimensions of stories. What counts as a lawful rival is fixed
by the mutation policy for programs, and by the enumeration of lawful readings for texts, which must be finite,
invariant under paraphrase, and faithful. A neighborhood that misses a lawful reading yields a false SC = 1, and that
is the principal way an exact claim can be wrong. Whether the count is robust across policies is the central open
problem of Specification Complexity.

Two poles of learning meet along the path, and each has its work. Standard learning theory tolerates an error
$\epsilon > 0$ and is distributional. The resolution of a single text demands SC = 1, zero entropy on one
deterministic instance. Only the combinatorial exact-identification tradition, version spaces, teaching dimension and
identification, transfers cleanly to the top-down resolution of a text, and the statistical pole, PAC and uniform
convergence, governs how a rule induced from residual surprise generalizes. To conflate the two would be an error.
Bulk and tail meet the two poles in two settings. In a specification trajectory the bulk, in which a test kills
correlated mutants, is statistical learning, and the tail, in which each survivor needs a test of its own, is exact
identification. In the completeness equation the tail, where $C(H) \to 0$, is linear and limited as PAC learning is,
since each remaining bit must be told, and the transition $H^*$ lies between the mode where structure does the work
and the statistical pole. A third way to learn, in which the answer is a fixed grounding functional over a
representation the learner already holds and no teacher answers at query time, is proved to separate from PAC and
membership learning on a class of witnesses whose target is the measure-zero minimum of a non-negative field; the
teacher's knowledge is compiled into the field.

Along the path learning proceeds at the residual. Constraints are told or derived, and the informative ones are those
that kill a rival nobody knew was alive (§6). Surprise is the signal. An exception scopes a rule and does not kill it
(§7). A candidate becomes a fact when a signal independent of the memory confirms it and plural readings survive it
(§8), and a controller may not leave fewer than two lawful readings (§6). When structure does not decide, the system
abstains and names what it still needs, which is $I_{\mathrm{solve}}$.

The person who loves *Beowulf* and the *Odyssey* can now be answered. It is a fact that they love two epics, and that
they love a tragedy, since one of the readings of what they love is tragic. Whether what they love includes that
reading is not known from the two, and may never be. What is held in common by the two stories is a strong prior for
the mechanics of their taste. Wherever both stories are ruled alike on a dimension, the account supports a
hypothesized rule. Where they are ruled oppositely, what they love is probably not a function of that dimension, and
the contradiction is information. An exception, a romance loved in one telling, scopes a rule and does not kill it,
and a rule becomes a fact when something independent of what the reader already believes confirms it. How many more
tellings would make the taste exact is a question of counting, and the count is $\sigma$ of §4, taken over tastes.
What remains after it is what must be told, or cannot be.

## 13. The Principles at a Glance

Table 7 maps each principle of the chapter to the question it answers, to the section that states it, and to its
mathematical standing: proved when it has a proof, stated when it is set out with its conditions or its argument and
is not proved, and conjectured when it is open.

The results of §4 and §5 are proved, for finite domains with faithful oracles. §6 is partly proved and partly argued,
and its homology with §4 is argued. §7 to §9 state the significance and corpus apparatus, with proved results where
the table marks them. §11 reports arms measured in one game, at the sizes it gives, and a design for minds that is not
built; its rows are stated or conjectured, and nothing in Eden is proved. What the account claims, within the limits the last column marks, is a route. In a domain that
has been defined, whose lawful alternatives can be enumerated, learning can be carried from a bulk that structure
resolves, through a tail that is told one exclusion at a time, to a statement distinguished from every other lawful
one.

| Principle | Question | Stated in | Status |
|---|---|---|---|
| The data-processing inequality and the rate–distortion bound: a description needs only the bits its question uses | What does a telling say, and at what grain | §1 | proved |
| A reading is right for a question; the fine and the coarse reading are both kept, and a finer reading is not thereby more useful | What does a telling say, and at what grain | §1 | stated |
| A text has a countable set of lawful readings, each zero-entropy in its frame; plurality is a count of degrees of freedom and not subjectivity | How many readings, and are they errors | §2 | stated |
| The union of two tellings is bigger and separate; the common elements are a prior | What have two tellings told | §3 | stated |
| Agreement, joint absence and contradiction license three different statements | What can be said about the one who loves them | §3 | stated |
| The properties of $\sigma$: the bound by the number of non-equivalent mutants, representation independence, independence from Kolmogorov complexity, Blum's axioms and the exponential separation | How hard is a program to specify | §4 | proved |
| $\sigma$ equals teaching dimension and is identified with four other parameters, the exact-learning one up to a set-cover factor | What other quantities does $\sigma$ equal | §4 | proved |
| $\sigma$ is a formal measure of the gap between statistical and exact learning | What does $\sigma$ measure beyond counting | §4 | conjectured |
| $\sigma$ is robust across mutation policies | Relative to what is $\sigma$ counted | §4 | conjectured |
| Greedy specification decays geometrically, with a bulk and a tail | How a specification settles | §5 | proved |
| The bulk and the tail are statistical and exact learning | What the transition means | §5 | stated |
| Redundancy is zero information gain | What adds nothing | §5, §9 | proved |
| The complexity of a composition is at most the sum of the parts plus a gap, which is zero when the parts are specification-independent | What does composing specifications cost | §5 | proved |
| Entangled sub-frames cost a product of their sizes in constraints, and independent sub-frames a sum | What does entanglement cost | §5 | stated |
| The neighborhood of a text is finite, the same under paraphrase, and a sound and complete enumeration, in its core | When is the count of readings well posed | §6 | proved |
| $\sigma_{\mathrm{sem}}$ is the counterpart of $\sigma$ for readings, by a homology that is argued | How hard is a reading | §6 | stated |
| The code-length saving, the expected Bayesian surprise and one mutual information are a single quantity | Where is learning | §6 | proved |
| The discrete test that a degree of freedom is resolved and the continuous measure of surprise are two readings of one Fisher information matrix | Where is learning | §6 | proved |
| The completeness equation, $dH/dt = -\sum(1 + \kappa)$, and the tuple of numbers it integrates to | How fast a domain is learned | §6 | stated |
| Coverage is monotone and submodular, and greedy teaching is $(1 - 1/e)$-optimal for a fixed number of taught facts | How fast a domain is learned | §6 | proved |
| The bulk of the completeness equation is exponential and its tail linear | How fast a domain is learned | §6 | stated |
| A controller must leave $\sigma_{\mathrm{sem}}(T \mid \text{meta-narrative}) > 0$ | When may a controller be trusted | §6 | stated |
| The pivot of the bound: a joint distribution has positive mutual information exactly when the channel is not degenerate | When may a controller be trusted | §6 | proved |
| The three reductions of the falsifiability bound to its pivot | When may a controller be trusted | §6 | stated |
| Significance is $-\log P$ of a chain; $\kappa$ resolves the depth paradox; the spine floor sinks noise | Which derivations are worth keeping | §7 | stated |
| An oscillating rule is specialized to a separating kind, or logged | What an exception does to a rule | §7 | stated |
| The coherence meter is the net confirmation of the Krichevsky–Trofimov predictor, with a small-sample correction | How is one violation set against many confirmations | §7 | stated |
| The optimality core of the regret bound for the meter's calibration | How is one violation set against many confirmations | §7 | proved |
| A promotion needs spine-sourced confirmation, plurality and $\kappa > 0$ | When does a rule become fact | §8 | stated |
| Confirmation by one's own output makes $I_{\mathrm{ind}}$ undefined | When is the corpus quantity well defined | §8 | stated |
| The corpus equation, $I_{\mathrm{solve}} = I_{\mathrm{ind}} + I_{\mathrm{ext}}$ and the self-teaching fraction | What can a corpus teach itself | §8 | conjectured |
| Submodularity fails at bridges, by a constructive counterexample | Do the guarantees of §6 hold for a corpus | §8 | stated |
| For real numbers, a gap that contracts by $1 - 1/((d+1)t)$ at each of $t$ steps leaves $\mathrm{opt} - \mathrm{gap}_t \ge (1 - e^{-1/(d+1)})\,\mathrm{opt}$, with $d$ the supermodular degree | What guarantee survives a bridge | §8 | proved |
| Greedy $\kappa$-promotion on a rule graph meets that contraction, with $d$ bounded by the promotions that join disjoint components | Does that guarantee apply to the corpus loop | §8 | conjectured |
| Representation independence and redundancy, the two theorems that make forgetting safe | What may be dropped | §9 | proved |
| Safe forgetting is $\sigma$-preserving reduction | What may be dropped | §9 | stated |
| The ancestor test is equivalent to preserving $\sigma_{\mathrm{sem}}$ | What may be dropped | §9 | conjectured |
| Consolidation minimizes the specification free energy | Is sleep inference | §9 | conjectured |
| A frame-of-frames recognizes shared architecture and promotes nothing | What do many stories share | §10 | stated |
| The corpus fixpoint terminates | When does promotion stop | §10 | stated |
| The game, run exactly, is a faithful oracle for its own rules, so the finite-domain results apply to that artifact; its rivals are registered by hand and $\sigma$ is not computed | Where does the theory apply to a world | §11 | stated |
| An arm of an experiment is a telling and a registered rival rule a candidate: agreement, joint absence and contradiction license the statements of Figure 2 | What do the arms say | §11 | stated |
| Reading the code is the bulk and the runs are the tail, and the structural leverage $L$ is the fraction the reading excludes | Which part of an experiment does the work | §11 | conjectured |
| A field that reads alike for every villager is not ruled, and counting it as a ruling is the closed-world move | What is a third value in a world | §11 | stated |
| A surprise that breaks the model locates a boundary, *R unless E*, and a residual is a rule, a decay | What a surprise in a world locates | §11 | stated |
| A villager's mind is a Regenesis read of what it perceived, a role is a sub-universe, and two villagers read one act lawfully and differently | Can the machinery be given to every agent in a world | §11 | conjectured |
| The guard in a world: the engine's ledger is the only spine, and a witness's spine is the part its perception reached | When may an agent in a world confirm a belief | §11 | conjectured |
| The game's belief is a count and it forgets by uniform decay, where the account derives over derivations and forgets what the specification fixes | Where does the shipped game part from the account | §11 | stated |
| Exactness is relative to a defined domain and a faithful enumeration | Where does exact learning hold | §12 | stated |
| The substrate-grounded mode separates from PAC and membership learning, on its witness class | Why PAC alone is not enough | §12 | proved |

*Table 7.* The chapter's principles, with their mathematical standing.

