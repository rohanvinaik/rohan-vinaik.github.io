---
title: "GSE — The Core Thesis"
subtitle: "A formal statement of the definitional lexicon, its construction by constraint propagation, and the information theory it rests on"
status: "written from the founder record F001–F254; not committed"
replaces: "docs/THEORY.md of the GSE repository (known invalid, per the repository AGENTS.md); GSE_PAPER_EXPERIMENTS/GSE_PAPER_SKELETON.md (F242.6); the other older papers of this folder and GSE_PAPER_EXPERIMENTS/* (F239)"
---

# GSE — The Core Thesis

> **FLAGGED FOR AUDIT: the usage prior may pick a sense**
>
> **The rule.** After symbolic constraint propagation through grammar and syntax has run, when more than one legal sense remains, the most common legal sense by the SUBTLEX usage prior may be picked (F254; SUBTLEX as the source, F251.7). Principle 4.6 states it; Principle 4.6b says how it sits with the resolver's margin; R8 and R8b carry it into the requirements.
>
> **It is not the main decider.** The decision is made by the symbolic constraints. The prior comes after them, and only among the senses they leave legal. It never admits a sense that propagation removed, and it is used only "occasionally" (F254).
>
> **It can be audited and removed.** Each such pick is recorded as resting on the prior [synthesis: the recording is the mechanism that makes the audit possible], so that every place where the prior chose can be found, audited, and taken out if he does not like it.
>
> **His words, F254:** "Flag it REALLY big in the thesis, so we never forget and I can audit and remove it if I don't like it...but we can occasionally allow it to pick the most common sense. It is NOT the main decider, it comes AFTER we do the symbolic constraint propagation through grammar/syntax...but after that, we can pick the most common legal/possible sense"

> F242, 2026-11-29: "Write this up properly, rigorously, FORMALLY, as the core thesis of GSE. Put it in that GSE folder. I don't care if it takes 50 pages to do right, do it *properly*, link my words to every core element, explain the FULL thesis properly, enough to rebuild the whole project from scratch if need be."

> F241: "And we're working on theory, not build instructions."

This document is theory. It states what GSE is, what its representation means, how a value in that representation is warranted, and what supports the claim that the construction is symbolic rather than statistical (Part VII says, claim by claim, what is proved, transported, measured or only asserted). It contains no build instructions, no schedule and no module plan. Where a requirement on any future build follows from the theory, it is stated in Part IX as a requirement on the build, traced to the part that gives rise to it.

**Contents.** 0 Reading conventions. I The claim and its scope. II The representation (the basis, the four values, the informational zero, NUMBER). III The base word, modifiers and stack operations. IV Scales and grammar as the constraint harness. V From definitions to the concept vector. VI How values are established. VII The information theory. VIII What GSE is not. IX What a rebuild must satisfy. X Open questions. Appendix A: his words linked to the core elements, and an F-number index. Appendix B: the source ledger. One rule, the usage prior's pick of a sense, is flagged for audit in the box above Part 0.

---

## 0. Reading conventions

### 0.1 What is his and what is mine

The author of this document is a worker who was handed his words and the project's papers. The thesis is his. Three marks keep the two apart.

- **Quotation.** A block quotation or a quoted phrase is his own wording (or, where the Source line says so, the wording of one of his papers), copied exactly, including his spelling. A reference of the form F123 is a message in the founder record (`docs/program/LEXICON_FOUNDER_WORDS_2026-10-24.md`, F001–F254). A reference of the form F242.7 is item 7 of the numbered notes inside F242. Capitalisation, emphasis and expletives are his and are kept. The text states the position of the latest F-numbers (F161: "if there's substantial epistemological conflict in code, look at the dates").
- **[synthesis].** A sentence, a derivation, a definition's wording or a joining of two sources that is the writer's and not his statement carries this mark. Every `Remark [synthesis]` block is wholly the writer's. A Definition or Principle that is partly or wholly the writer's says so in its Status line; one that does not is a restatement of what he said, with its Source line. Where a Definition's *form* is mine but its *content* is his, the Source line says so. The wording of a Principle is the writer's compression of the rulings quoted in its Source line; its status is *ruling* only to the extent that the Source line quotes him for it.
- **Context only.** Text that another agent wrote and he pasted into the record (the "Heads up" notes and quoted reviews: F128, F130–F132, F135, F136, F146, F151, F155, F156, F158–F160, F171, F193, F206, F208, F213, F216, F217, F229) is context, not his claim. Where his own reaction follows a pasted note in the same message (F171, F208, F216, F217), the reaction is his and is cited as such. Of F232–F234 only his answer line is his. The assistant's questions that precede F235–F237 and F242 are context. None of this context is cited here as his claim.

### 0.2 Status tags

Each Proposition, and each Principle that makes a claim of fact, carries one of these.

| Tag | Meaning |
|---|---|
| **proved** | A theorem machine-checked in Lean, with its Lean name where the source gives one. Always scoped to what the theorem is about (see 0.4). |
| **transported** | A proved result carried to a new domain by an argued noun-translation. The source marks it argued, not re-proved. |
| **measured** | A number from a run, with its source, and the domain it was measured on. |
| **ruling** | His design decision, stated in his words. This is the status of the thesis proper. A ruling he accepted *provisionally* (F251.3) is marked **provisional** and stands until he rules otherwise. |
| **asserted** | A claim in his papers or the writer's synthesis that is neither proved nor measured. |
| **open** | Not settled by any source I could read. Listed in Part X. |

### 0.3 Terms that collide, and the term used here

Several words mean different things in different documents. This document fixes one meaning for each and says so where a source uses another.

| Word | Used here for | Used elsewhere for |
|---|---|---|
| **bank** | One of the 56 ternary coordinates of the lexical basis (Part II). This is his usage: "this bank is directly applicable" (F242.7). | `GSE/curation/schema.py` calls `BANK_0`…`BANK_7` eight *groupings* of the primitives; `GSE_HDC_architecture.md` and the ARC HDC paper call a grouping a bank. Here a grouping is a **family of banks**. |
| **0** | The informational zero: the bank is definitionally not relevant (F242.7). | In Kleene's logic and in OTP §2.2, 0 is "Unknown". That is not GSE's 0: GSE writes the unknown or declined assertion as Null (F242.2, F242.7). |
| **Null / empty / silent** | The fourth cell value: neither relevant nor not relevant (F242.2, F242.7; F059; F118). "Silent" and "empty" and "Null" are one value. | The ARC HDC paper §8.2 and OTP §11.5 use "silence" and "empty banks" for *informational zeros* ("The empty banks ARE the signal"). In GSE silent is Null (F242.2: "Silent is empty. Null. Not 0."). |
| **silence never narrows** | TrialLedger's rule that the *absence of evidence* does not narrow a domain. | Not a statement about the Null value. Null is a decided value (F140). Keep the two apart. |
| **unresolved** | A cell whose legal states are still more than one. It is a status of a cell, not a value. | — |
| **conflict** | A cell whose legal set is empty. A status, not a value. | — |
| **coherence** | (i) agreement of sense-defining banks across the definitions of one word (sense collapse; F167.3, F168.1); and (ii) stability of a relation between banks across datasets (rule discovery; F101, F108). Neither is a threshold, a vote or a statistic (F225). | The Kuramoto-inspired metric of the `harmonizing` project is the model for (ii); it is not imported. |
| **sense** | A base word's single definition (Definition 3.1). | A WordNet synset, a dictionary sub-entry, or a spelling's record. These are *evidence about* senses, not senses. |
| **spelling** | A surface string. It is not a lexical unit (Definition 3.1). | The old lexicon's unit, which F239 repudiates. |

### 0.4 How far each number and theorem reaches

Three cautions apply throughout.

1. The Lean theorems cited in Part VII are theorems over programs (specification complexity) or over a *static* coverage structure (`coverage_submodular` and relatives). Their application to the lexicon is a transport argued in the papers, not a re-proof. The papers say so (SSL §9.1; NS §19). This document labels every such use *transported*.
2. The numbers 0.528, 43%, ~3%, ~28× and 73.3% were measured on SemCor word-sense disambiguation over a dense IS-A graph. They were not measured on the 56-bank lexicon. SW §13 and §16.1a show that the dense-graph constants do not transfer to a sparse graph. Where this document quotes them it quotes the domain with them.
3. A passing check of a build establishes consistency with its own recorded evidence, not semantic correctness. The `07_GSE_LEXICON_NSM_WORKING_DRAFT` ledger says this itself ("Corpus replay establishes reproducibility and consistency under the recorded evidence", line 705).

### 0.5 What this document does not do

It does not state the lexicon's contents, a schedule, or a module structure. It does not treat the repository planning documents as ground truth. The repository's own instruction file says: "This repo is in active drift. `docs/THEORY.md` is known-invalid — do not use it as a source. Treat the other planning docs as unverified. Authoritative sources: Rohan, then the code. When sources conflict, surface it." Where this document uses a repository document it cites the code or the F-number that backs it.

---

## Part I. The claim and its scope

### 1.1 The thesis in his words

The thesis has several articulations in the record. They are one claim.

> F167: "Grammar is a constraint harness. It *rigidly* constrains the representation space of possible meanings of words."

> F167: "What's left after this isn't *a* definitions, it's an encoded vector of the concept of what the word represents, guided by constraint propagation across a set of ground truth and simple, deterministic, symbolic rules that constructively and destructively interfere with one another in high-dimensional representational space to produce *meaning*."

> F098: "Simple HDC math across orthogonal bank encodings that enable representational collapse while also preserving intensity as a purely relative measurement between otherwise identical words"

> F083: "this high-dimensional constraint collapse is a general information-theoretic principle that is *deeply* entwined with what language IS, fundamentally."

**Statement of the thesis [synthesis, built only from the four quotations above and from F242].** A word's contribution to meaning, its *definition*, is a point in a closed space: a ternary sign (+1, −1, 0) or Null over a fixed set of 56 banks, together with a relative scale (NUMBER) that never changes which banks are filled or with what sign. Each *base word* has one definition. Inflected and derived forms are a base word plus modifiers; synonyms are distinct base words, each with its own definition. A definition is not retrieved or estimated. It is *resolved*: each source and each rule removes alternatives, constructively and destructively, until one state remains per bank or the bank is left Null, and everything that was removed or left open carries a recorded reason. Grammar, at sentence scale, is the same kind of constraint, applied before and alongside definitions.

### 1.2 Closed artifact inside an open field

**Definition 1.1 (Closed artifact).** A *closed artifact* inside an *open field* is a bounded structure whose specification can be complete even though the field around it is unbounded.

Source: SSL1:64 — "most consequential domains contain a closed *artifact* inside an open *field*, and the artifact is what is specifiable [...] language is finite *by definition* — a bounded lexicon and a fixed, formal grammar — and *communicative meaning* is its closed artifact (NSM is one articulation of that basis; this work extends it with multi-scale grounding rather than resting on primes alone). The theory claims the artifact, not the field."

**Principle 1.2 (The artifact GSE claims).** GSE claims the *definitional* contribution of words to communicative meaning and no more. It does not claim world facts, referents, affect that is merely correlated with a thing, proper names, jargon or archaic forms (Principle 3.1b).

Status: ruling.

Source: F168.4 — "Proper nouns are an entirely different thing in GSE. We have an entirely different way of handling them. This is about resolving words as containing relational and grammatical meaning. Not specific jargon, which is handled with the jargon system. That's more handled on the sparse-wiki side of things, not here". F057 — "'Satan' and 'Dog' do not have definitional value judgements. They might be *correlated* with "bad" or "good", but that is not an inherent part of their literal definition." F115 — "NSM keeps pure correctness in representation, not vibes". AG (design constraint) — "World facts and world-affect belong to sparse-wiki, the orthogonal world leg."

Remark [synthesis]. Because the artifact is only the definition, `dog` and `cat` may have near-identical vectors and be correctly so. What distinguishes them is a different layer. The repository's AGENTS.md states this consequence ("`dog` and `cat` may be near-identical, correctly"); sentence_architecture.md:159 states the same from the sentence side ("`dog` and `cat` ARE pretty similar").

### 1.3 Determinism, auditability, abstention

**Principle 1.3 (Deterministic, auditable, abstaining).** Every value in the lexicon carries the rule or the source that warrants it. Where nothing warrants a value, the system states that and writes nothing. It does not guess.

Status: ruling.

Source: SSL1:34, 47–49 ("Every resolved reading carries the rule that produced it; the engine returns *not entailed* where nothing follows rather than fabricating."). F180 — "If some addition doesn't have a rule behind it or a direct warrant from the underlying NLP data sources we have, then it gets tossed." F176 — "LITERALLY the entire POINT of this process is to instantate a symbolic, deterministic process that establishes a clean lexicon build from symbolic rules that are explainable from the available sources we have." F179 — "The point of a symbolic process is that it's a script run by a computer instead of having a human being read a dictionary of the entire English language."

**Principle 1.4 (Abstention is a decided output, not a failure).** The residual that structure cannot resolve is the signal; it is reported, not hidden.

Status: ruling (his statement). The abstention primitive is proved in SSL as `certified_nonmembership` and `ssl_not_ibc_separation` (axiom-clean, v4.28; SSL1:263), over an abstract operator model; its use for the lexicon is transported.

Source: SSL1:49 — "**abstaining** = the system has a well-defined "I don't know," which is exactly where learning happens". F242.7 (Null, Definition 2.3).

### 1.4 Constraint propagation, not statistics

**Principle 1.5 (No threshold, vote or similarity decides a value).** A bank is not filled because a statistic crossed a line, because several sources voted, or because two vectors have a high cosine. A bank is filled only because an admitted constraint leaves one state. Principle 1.5b states the one bounded place where a metric may act.

Status: ruling.

Source: F225 — "You DESTROYED coherence and turned it into some FUCKING statistical threshold I SPECIFICALLY banned you from using." F182 — "this is a constraint propogation problem, not a statistics one where you mine a database for a rrandom match with a hand-tuned arbitrary filter". F124 — "The ruling to fix things should always be a symbolic rule, not hand-fitted/tuned to specific words." AG — "**No cosine resolver.** Meaning is discrete structure (IS-A genealogy, exact sign-match, resolved keys); GSE's own resolver is `grounding._select_by_coherence` with `_jaccard` over type threads. The HDC `sense_resonance` cosine is a guarded secondary re-ranker only." TLT:92–95 — "Agreement alone does not assign a value; supported constraints eliminate alternatives."

F183, in full: "Ah, yes, *constraint* propogation. When done right, it results in an overly BROAD set of admission rules. It's like, you know, how "bad" means "good"? When I speak of constraint propogation, it's only natural to see wide admission of spurious matches. That's how you know you're doing "constraint" right". [synthesis] Read as sarcasm (how "bad" means "good"), F183 says that a wide admission of spurious matches is the sign of constraint done wrongly. Constraint propagation must not produce a wide, spurious admission: a bank is filled only because an admitted constraint leaves one state (Principle 1.5).

**Principle 1.5b (A metric may resolve only a specific irreducible ambiguity).** The core decision logic is symbolic, deterministic and reasoned from first principles. Where an irreducible ambiguity remains, and a metric or threshold can specifically, and only, resolve that ambiguity, the metric may be used as a small contributing factor that is reasoned, appropriate and serves a specific, bounded purpose. It is never used in load-bearing logic, and it is not a license to leave the thesis unfollowed. A source may itself carry data that arose from statistics (human orderings of scalar adjectives, for NUMBER, Principle 2.15b): that is allowed, because the ban on statistics concerns how meaning is assigned.

Status: ruling.

Source: F252.9 — "There is room for nuance. When I say "no thresholds", I mean that the core decision logic is symbolic, deterministic, and reasoned from first principles, but if there is an irriducible ambiguity and some metric/threshold can *specifically*, JUST resolve that specific ambiguity, then it might be acceptable. You tend to REALLY go wild anytime I allow any kind of metric, I am NOT allowing it for any of the load-bearing logic of GSE...but it can be a *small* contributing factor when it is reasoned, appropriate, and it serves a specific, bounded purpose. It is NOT a license to get away with not following the thesis" (to the resolver's hand-set margin and its zero-attestation guard; the question is context). F251.8 — "Yes, I allow that, "no statistics" is for the core thesis of GSE and how meaning is assigned to perform NLP processing of text. It doesn't mean that no information that used a form of statistics at some point." (to scalar-adj human orderings for NUMBER only; the question is context).

Remark [synthesis]. The thesis uses a metric in two places and in neither does it decide a value. The resolver's margin only abstains (Principle 4.6b). The usage prior only picks among the senses that propagation leaves legal, and that use is the one flagged for audit (the box above Part 0; Principle 4.6).

**Principle 1.6 (A model's answer is never by itself the warrant for a value).** Whatever a model contributes stands only if a rule or a direct source warrant stands behind it; otherwise it is tossed. Bounded, inspectable use of a model (a small number of manual calls, or typed calls on the residual that symbolic propagation leaves) is not banned. What is rejected is *industrialised* model filling of the lexicon. Where a small model is used by design, it takes typed input and gives typed output at the tail; a tail candidate may enter, but it must pass the rules unless there is a specific reason that warrants an exception to a rule (F243.1).

Status: ruling (F176–F180); the tail placement is his (F078, F119, F148); the standing of a tail answer is his (F243.1).

Source: F180 — "The model SHOULDN'T write stuff "disguised as code". But even if it does, again, that's why symbolic stuff is so much better than LLM slop--it's inspectable. If some addition doesn't have a rule behind it or a direct warrant from the underlying NLP data sources we have, then it gets tossed." F176 — "A hand-authored pick here and there might be reasonable. But LITERALLY the entire POINT of this process is to instantate a symbolic, deterministic process that establishes a clean lexicon build from symbolic rules that are explainable from the available sources we have." F177 — "I did NOT tell you to remove every model made value from the build. Those number in the few hundred. We have over 400,000 banks assigned. This is not the problem. THe problem is that you were about to INDUSTRIALIZE this process that I authorized in a very small number of manual calls that I may or may not allow to persist." F178 — "ALL I wanted you to do was take this off my local usage--where I'm running a bit low--and set it up as a clean and mechanized process I can do EXACLY as you just did, cleanly and determinsitically, but with the free API credits I have available." F179 — "A script I can audit. Mass-spamming LLM inference I cannot." F175 — "Why is the *model* making decisions? Is this not...symbolic?" F235.1 — "the original lexicon laundered LLM slop into the banks, so don't do that again". F078 — "They should be handed a clear, typed decision with the relevant information [...] a set of categories and numbers". F119 — "the messy/hard tail is what the small model is FOR". F047 — "rules like these can absolutely *narrow* the decision space that the model selects between. It's WAY easier to pick from between two options rather than an unbounded search". F148 — "the model calls should be left for ONLY the long tail". F243.1 — "Candidate that can enter, but it must pass the rules UNLESS there's a specific reason that warrants an exception to a rule." F235.2 — "Dear God yes" (to deleting the model hub teaching; the question is context).

### 1.5 Consistency over accuracy

**Principle 1.7 (A consistent baseline: precision, not accuracy).** GSE does not claim that NSM, or the 56-bank basis, is perfectly *accurate*. It claims that, built against one self-consistent baseline, computation over the lexicon is perfectly *precise*.

Status: ruling. This is his only statement of exactness, with its own caveat (no claim of accuracy); nothing else in this document claims the construction is exact.

Source: F144 — "NSM literature is a foundation, it should all be aligned and non-contradictory across sources, but there's a hard tail that simply doesn't map to unambiguous and objective truth. Consistency is the only gaurd that prevents this lack of objective truth from becoming degenerate; if everything is built against a self-consistent baseline, then computation maintains perfect correctness. An imperfect measurement instrument can be made perfect by not treating it as an objective and perfect measure, but by taking two measurements and finding the *difference* between them. Accuracy vs precision. I don't claim GSE--or NSM even--is perfectly accurate. But with sparse Hadamard orthogonality in HDC banks and vector/matrix operations makes precision perfect."

### 1.6 What this thesis is not the whole of

**Principle 1.8 (Sentence architecture is the inspiration, not the thesis).** The sentence-scale idea dump pre-dates and inspired the project. It supplies the base-word-plus-modifier unit, the stack operations and the informational zero. It does not state the construction of the lexicon, the constraint propagation, the specification-complexity theory or the learning theory.

Status: ruling.

Source: F210 — "Sentence architecture is NOT the whole thesis. It was an idea dump that pre-dated and inspired the project". F239 — "it doesn't even include the constraint propagation/TrialLedger/SSL/specification complexity projects/theses that are core to this rebuild".

### 1.7 Parts of the thesis, in order

| Part | Question it answers |
|---|---|
| II | What is a definition, as data? |
| III | What is the unit that carries a definition, and what operates on it? |
| IV | How does grammar select among units, and what does a frequency prior do? |
| V | How do many source definitions become one concept vector? |
| VI | How is each bank's value established, and what keeps false values out? |
| VII | What supports the claims? Specification complexity, SSL, significance weighting, negative specification, ESL, each with its status. |
| VIII | What GSE is not. |
| IX | What any rebuild must satisfy. |
| X | What remains open. |

---

## Part II. The representation

### 2.1 The basis: seventy-two names, fifty-six banks, one operation

**Definition 2.1 (The primitive inventory).** The GSE inventory has 72 *names*, listed in `GSE/curation/schema.py` (`ALL_PRIMITIVES`, asserted at schema.py:131 to have length 72). Fourteen of the 72 form *opposite-pole pairs* (`BIPOLAR_PAIRS`, schema.py:157–178).

Status: measured (read from code).

Source: BASIS = `GSE/curation/schema.py:119–178`. F098 — "There isn't an "older"/"narrower" 72-prime design and a "newer" 73-bank architecture. Both are correct and true." F076 — "The opposite pole aliases are the most atomic, most simple and basic version of this idea [...] An assignment of "good" is definitionally an opposite-sign assignment of "bad". [...] they are the SAME word, just with a single sign-flip."

The fourteen pairs, as listed in the code:

| Pair (+, −) | Pair | Pair |
|---|---|---|
| SAME, OTHER | LONG_TIME, SHORT_TIME | FAR, NEAR |
| GOOD, BAD | BEFORE, AFTER | OUTSIDE, INSIDE |
| BIG, SMALL | THEN, NOW | TOWARD, AWAY |
| ALIVE, DEAD | START, END | WITH, WITHOUT |
| ABOVE, BELOW | | TRUE, FALSE |

**Definition 2.2 (The fifty-six banks).** A *bank* is one of the 56 names of `ALL_PRIMITIVES` that remain after (i) each negative pole of a pair is folded onto its positive pole as the *sign* of one bank, and (ii) the two hierarchy operators HIER_PLUS and HIER_MINUS are set aside as the modifier that keeps the hierarchy in balanced ternary (F243.2). The result is the tuple `BANKS` of `GSE/curation/lexicon_builder/cells.py:22–24`.

Status: ruling. The 72 → 58 step is the folding of antonym poles onto one signed ternary bank (F242.5, F242.8). The 58 → 56 step sets HIER_PLUS and HIER_MINUS aside as a way to keep the hierarchy in balanced ternary: asked whether they leave the 56 banks because they are operator metadata (the assistant's question, context), he answered "Yup" (F243.2).

Source: CELLS = `GSE/curation/lexicon_builder/cells.py:22–24`: `BANKS = tuple(p for p in ALL_PRIMITIVES if p not in NEGATIVE_POLES and p not in {"NUMBER", "HIER_PLUS", "HIER_MINUS"})`. F242.5 — "56, and the reason we picked 56 should be obvious when you consider ternary encoding." BC:5 — "the active `GSE/curation/lexicon_builder/` contract has 56 ordinary banks and separate hierarchy metadata."

**Arithmetic (derived from the files).**

```
72   names in ALL_PRIMITIVES                                       (schema.py:131)
−14  negative poles folded onto their positive pole as a sign      (schema.py:157–178; cells.py:21)
 58  canonical signed coordinates   — the "58" of F076, F148, and of the upstream constructor
−2   HIER_PLUS, HIER_MINUS set aside as operator metadata           (cells.py:23; laws.py:21)
 56  banks                          — the "56" of F242.5 and of cells.py BANKS

 NUMBER is not among the 72 (it is not in ALL_PRIMITIVES); excluding it in cells.py:23 removes nothing.
 The 73rd is the intensity multiplier, NUMBER (F242.8: "72 plus one for intensity, a multipler"; F243.6: "the "number" IS intensity"); it is an operation, not a bank in the 56.
```

The 56 banks are, by their families in `schema.py` (a family is shown with its banks; a **bold** bank is the positive pole of a pair, so it takes sign −1 for the folded pole):

| Family (schema bank no.) | Banks in the 56 |
|---|---|
| Substantives (0) | I, YOU, SOMEONE, SOMETHING, PEOPLE, BODY, KIND, PART, **SAME** |
| Quantity (1) | ONE, TWO, QUANTITY |
| Evaluators (2) | **GOOD**, **BIG** |
| Mental (3) | THINK, KNOW, WANT, FEEL, SEE, HEAR, INFER |
| Action (4) | SAY, WORDS, DO, HAPPEN, MOVE, BE, HAVE, EXIST, **ALIVE** |
| Temporal (5) | MOMENT, WHEN, **LONG_TIME**, **BEFORE**, **THEN**, **START** |
| Spatial (6) | WHERE, HERE, SIDE, TOUCH, **ABOVE**, **FAR**, **OUTSIDE**, **TOWARD**, **WITH** |
| Logical (7) | NOT, MAYBE, CAN, MUST, BECAUSE, CAUSE, IF, LIKE, **TRUE**, INTENSITY, CERTAINTY |

Count check: 9 + 3 + 2 + 7 + 9 + 6 + 9 + 11 = 56. There are 14 bold banks (bipolar) and 42 others (unipolar).

**Notes on the basis.**

1. *Counts.* The signed coordinates number 58 (72 − 14); the banks number 56 (58 − 2). The repository's `prime_profiles.json` still carries `basis_id: GSE_LEXICAL_72_SIGNED_58_V1` and decides 58 coordinates, including HIER_PLUS and HIER_MINUS; the registry `cells.py` has 56 banks. The thesis count is 56 (F242.5).
2. *The hierarchy modifier.* Asked whether HIER_PLUS and HIER_MINUS leave the 56 banks (58 → 56) because they are operator metadata (the assistant's question, context), he answered "Yup" (F243.2). HIER is "a "bank", but really it's just a way to keep it in balanced ternary while also encoding the actual meaning, preserving scale and scope"; it is the Newspeak "doubleplus" modifier: "this is precisely why the rigidly-fixed lexicon of Newspeak has arbitrary modifiers for intensity ("doubleplus good/bad")" (F243.2). HIER_PLUS and HIER_MINUS are "separate unpaired coordinates whose written +1 means respectively UP and DOWN on a **bound** QUANTITY, INTENSITY or CERTAINTY scale" (BC, "Hierarchy direction, degree and NUMBER"). Encoding the lexicon in reverse-polish notation is a future consideration of his, "not now" (F243.2).
3. *INTENSITY and CERTAINTY.* Both are banks among the 56 (cells.py:22–24). INTENSITY is a real bank (F244). The intensity multiplier is NUMBER, outside the banks (Section 2.6).
4. *The 72 are GSE's own names.* Some are NSM primes and some are GSE adaptations. BC:11 — "These GSE choices are not attributed to the NSM inventory." F144 — "NSM--as instantiated by this GSE project--makes language *computable*."

Remark [synthesis]. His reason for 56 is ternary encoding (F242.5: "the reason we picked 56 should be obvious when you consider ternary encoding"; F242.8: "it's less in practice, and again, with ternary encoding it should be obvious why"). A ternary cell has a sign, so an antonym pair does not need two banks: one bank at +1 is the positive pole and at −1 is the negative pole (F076, "the SAME word, just with a single sign-flip"). That gives 72 → 58. Keeping the hierarchy as a ternary modifier and not as banks (F243.2) gives 56. The 73rd name is the intensity multiplier (F243.6), an operation and not a bank.

### 2.2 The four values of a cell

**Definition 2.3 (Cell and its values).** A *cell* is one bank of one base word (Definition 3.1). A cell has exactly one of four **values**, or is not yet decided (2.3).

| Value | Meaning, in his words |
|---|---|
| **+1** | "this bank is directly applicable" |
| **−1** | "this bank is the exact OPPOSITE of this word" |
| **0** | "this bank is definitionally NOT relevant to this word, it is an information-theoretic channel that carries ~0 bits of information about the word. Knowing if it's more 1 or -1 in actuality in this bank tells you *nothing* about the word that can resolve it even slightly usefully" |
| **Null** | `¯\_(ツ)_/¯`, as in "this bank is neither relevant or not relevant, any confident assertion of meaning would be unhelpful, impossible to do properly, or actively misleading, as ternary encoding does not encode intensity of information-theoretic significance of information, so encoding anything would assign it more information-theoretic warrant than could possibly be applicable" |

Status: ruling.

Source: F242.7 (entire wording of all four rows). Related: F242.2 — "Silent is empty. Null. Not 0. It's why I had you parse the OTP paper--zeros are *informational* zeros". F118 — "empty is silence". F059 — "...can act as an active censor for possible assignment to leave a bank empty where the definition of the word is definitionally silent (not -/+1, not 0, but empty)". F140 — "what do you mean by "the gap is silence"? If we have confirmed something SHOULD be silent, then it is not uncertain or an unresolved degree of freedom".

**Principle 2.4 (Null is not 0).** The two values are not interchangeable and neither stands in for the other. The first is an assertion (an informational zero); the second is the *declined* assertion.

Status: ruling.

Source: F242.2, F242.7, F118 (above). The code that implements it keeps the two as separate bits: `ZERO` and `SILENT` in `cells.py:16` ("Zero and silence are separate bits, so neither can stand in for the other", cells.py:4–5).

**Principle 2.5 (Null is decided; unresolved is not Null).** A cell that has been decided to be Null is not an open degree of freedom. A cell whose state is not yet decided is *unresolved*. These are different.

Status: ruling.

Source: F140 (above). TLT:118 — "A genuine zero or orthogonality needs a warrant; not documented is not absence."

**Principle 2.6 (A barely-nonzero association is still not a definition).** Where a word is "barely but not perfectly" related to a bank, the criterion for 0 is *definitional* orthogonality to the word's core meaning, not the absence of any faint association.

Status: ruling (F242.7); the worked case is F243.3 (Principle 2.6b).

Source: F242.7 — "Not a contradiction. Some words are messy, can be said to be barely but not perfectly 0 in banks. If it's *definitionally* orthogonal to the core meaning of a word, it is scroed 0." F115 — "I don't think "furious" has to encode anger AND disgust. It often DOES encode disgust, but that's subjective and correlational, not definitional."

**Principle 2.6b (GOOD is Null on a noun whose definition is not evaluative).** GOOD is the bank of evaluative meaning. On a noun whose definition is not evaluative, the GOOD cell is Null; it is not 0. A sentence can assign GOOD to such a noun ("you're a good dog"); the noun's definition, in isolation, does not. The rule covers GOOD, the bank he ruled on; it is not extended to other banks. It is a rule for Null. It is not the mass law of zero that F234 declined (Principle 6.8).

Status: ruling.

Source: F243.3 — ""Good" for "dog" is none, not 0. Dog is not "good" as an inherent element of its encoding, but sentences *can* assign "good" to "dog" (see: "who's a good dog?"). It's not flat-out orthogonal to goodness, but it's not a core part of the definition of "dog"." It answers the question whether the GOOD cell of *dog* is 0 or Null (the assistant's question, context); "none, not 0" is Null (F242.2: "Silent is empty. Null. Not 0."). F251.5 — "Correct. "Good" is a bank that speaks to evaluative meaning, a dog is a dog. A dog CAN be good, if the sentence grammatical constraint architecture assigns that meaning (e.g. "you're a good dog"), but "dog" in isolation isn't good." (to the rule that evaluative banks are Null on nouns whose definition is not evaluative; the question is context).

Remark [synthesis]. The case divides the two values. 0 means the bank is definitionally orthogonal and its sign could not even give wrong information about the word (Principle 2.6c). Null means the bank is "not flat-out orthogonal" yet "not a core part of the definition".

**Principle 2.6c (When a bank is 0).** If the sign in a bank does not matter, does not contain information that resolves meaning, and flipping it does not change the amount of information present or give incorrect information, then the bank is orthogonal to the word: "confidently, definitionally, literally "0" in that bank."

Status: ruling.

Source: F243.5 — "If sign doesn't matter, doesn't actually contain information that resolves meaning, that flipping the sign literally doesn't change the amnount of information present, or even give you incorrect information, then that means it's orthogonal, as in definitionally not able to encode meaning about this word, so it's confidently, definitionally, literally "0" in that bank." F242.7 (Definition 2.3).

**Principle 2.6d (Values by bank type).** Null applies to every bank. A bank with an opposite pole (the 14 bipolar banks) can also take +1, −1 and 0: four values. A bank without one (the 42 unipolar banks) takes +1 or 0 (and Null): three values.

Status: ruling (F040, F242.7). [synthesis] −1, "the exact OPPOSITE of this word", is definable only where an opposite pole exists, which is why the unipolar banks have no −1.

Source: F040 — "Use only 0/+1 for unpaired primes (recommended)" (his selection; the assistant's question is context). F242.7 (Null, and −1: "the exact OPPOSITE of this word"). The code: `START = ALL if bank in BIPOLAR else POS | ZERO | SILENT` (cells.py:29).

### 2.3 Three statuses that are not values

**Definition 2.7 (Cell statuses).** At any moment of construction a cell is in exactly one of three statuses.

- **decided** — its set of still-legal values has one element (which may be +1, −1, 0 or Null).
- **unresolved** — its legal set has two or more elements ("a residual").
- **conflict** — its legal set is empty.

Status: measured (read from code; it is the code's own model of a cell).

Source: CELLS:1–6 — "A cell's mask holds the states still legal for it. One state is a decided cell; two or more are a residual; none is a conflict." The same three-way split is TrialLedger's `domain_state` (TLC:300–306): "resolved (one value), conflict (none), unresolved (several, narrowed or not)".

Remark [synthesis]. Keeping *value* and *status* apart prevents the commonest error: reading "unresolved" as "0" or as "Null". An unresolved cell has written nothing. A Null cell has written, by decision, that no assertion is warranted. A conflict cell has detected that two admitted constraints disagree, and records them.

### 2.4 Why ternary: the informational zero

**Definition 2.8 (Informational zero).** A zero in coordinate d of the encoding of symbol s is *informational* if observing that the coordinate is zero reduces uncertainty about s.

Status: asserted (OTP2 definition; the Lean ledger of the project does not cover OTP2).

Source: OTP2:204–207 — "**Definition 2.1 (Informational Zero)**: A zero in coordinate d of symbol s's encoding is informational if: I(s | Ed(s) = 0) > 0. That is, observing that the coordinate is zero **reduces uncertainty** about s."

**Principle 2.9 (Zeros are first-class and typed).** In the ternary alphabet {−1, 0, +1}, 0 "represents **transparency/orthogonality**" (OTP2:125), and "**Two zeros in different coordinates are not identical in meaning**—each refers to the absence of a *particular* attribute" (OTP2:165).

Status: asserted.

Source: OTP2:93–94 ("The zeros here are **not missing information**—they encode **orthogonality**."); OTP2:106–108 ("The **transparency is not a lack of measurement**—it's an **active assertion of non-applicability**."); OTP2:248–261, 273 (ternary is the minimal alphabet that expresses orthogonal decomposition, signed discrimination and transparency; "**Ternary is minimal**: We need exactly three states to express "match, anti-match, orthogonal."); OTP2:1326–1348 ("OTP zeros are **not-applicable** zeros [...] If s is G or C, the statement is **not false**, but **inapplicable** (returns 0)."); OTP2:2795–2811 ("**applicability is distinct from truth value**."). F242.2 asserts the connection: "It's why I had you parse the OTP paper--zeros are *informational* zeros".

**Principle 2.10 (OTP's zero types, and GSE's two values).** OTP's zero types are Type 1 "Absence Zero" (no information encoded; unused capacity), Type 2 "Structural Zero" and Type 3 "Orthogonality Zero (Informational Zero)". GSE's 0 is the Type 3 zero. GSE's Null is the declined assertion that OTP leaves inside the symbol 0 as Type 1 or as the Kleene "Unknown".

Status: asserted (OTP2 for the types; the identification of Null with the otherwise-unwritten Type 1 / Kleene reading is [synthesis]).

Source: OTP2:1263–1279 (three types of zero); OTP2:155–157 (Kleene/Jones, "Unknown"); OTP2:1326–1348 (not-applicable zeros). F242.2 gives GSE's two values.

Remark [synthesis]. OTP's text reads zero both as Unknown (OTP2:155) and as inapplicable (OTP2:1326). GSE splits the two into separate *values*: 0 for inapplicable-and-asserted, Null for neither-asserted-nor-denied (F242.2, F242.7).

**Principle 2.10c (The 0 is informational because the sign beneath it is not).** F242.7 says of a 0 bank that it "carries ~0 bits of information about the word", and OTP says that observing a zero reduces uncertainty (OTP2:216–219). Both are his. His rule for when a bank is 0 is Principle 2.6c: if flipping the sign gives no information and no incorrect information, the bank is orthogonal, and that makes the 0 a confident, definitional statement (F243.5: "That's the entire point here."). A Null cell is different: F242.7 says "any confident assertion of meaning would be unhelpful", so a Null cell asserts nothing and is not counted here as eliminating anything [synthesis].

Status: ruling (F242.7, F243.5); the last clause is [synthesis].

Source: F242.7; F243.5; OTP2:216–219.

**Principle 2.10b (Elimination via the informational zero).** An informational zero is a confident elimination, not missing data. Because it removes a whole family of alternatives at once, it turns an exhaustive search over combinations into a guided descent.

Status: asserted (HHA states it for ARC transformation search; SW §4 carries it to the rule graph); transported to the lexicon. The numbers in HHA (485 primitives; ~60 colour primitives eliminated by one zero; "99%+") are ARC-specific and are not carried.

Source: HHA:258 — "**The key insight: zeros are confident eliminations, not missing data.**" HHA:612 — "**Transform exhaustive O(n^k) search into O(k log n) guided descent.**" HHA:132 — "**Progressive revelation through elimination is more powerful than direct selection.**" SW:98–101 — "elimination via the informational zero [...] turns O(nᵏ) enumeration into O(k·log n) guided descent on a potential field." F058 — "Unertainty is exponentional with each open degree of freedom as the basis of the dimensional explosion."

Remark [synthesis]. HHA §8.2 says "**The empty banks ARE the signal.**" and uses *empty* and *silent* for the informational zero. In GSE the informational zero is 0 and *empty* is Null (F242.2: "Silent is empty. Null. Not 0."). HHA's claim, that a definitionally irrelevant bank eliminates alternatives, is about 0. A Null bank is one where, by F242.7, "any confident assertion of meaning would be unhelpful"; it asserts nothing and is not counted here as eliminating anything [synthesis].

### 2.5 Orthogonal banks; exclusion and meaning

**Principle 2.11 (Banks are orthogonal; relations between them are rules).** The 56 banks are orthogonal directions. That orthogonality is by construction and carries no relation between banks. Relations between banks are *rules*, which are a separate and smaller kind of object.

Status: ruling.

Source: F067 — "NSM explicitly is meant to encode all of language into a fixed set of orthogonal vectors. Orthogonal can mean uncorrelated, it can mean perfectly *anti*-correlated when you're talking about only some dimensions in a multi-dimensional probelm space." F088 — "The ACTUAL most primitive operation of the lexicon builder, how words are geometrically related to one another, how we are supposed to build this, is that the true atomic is a *sub*-prime symbolic rule of relation between banks. Like, "presence of any non-zero and non-empty input in <bank A> forces <bank b> to be [typed 0/empty/also filled/etc]"." F144 — "sparse Hadamard orthogonality in HDC banks". F148 — "the primes are matter, in its most degenerate and minimal representation (e.g. sub-atomic particles), while the "rules"/sub-prime relationships between banks are like the most degenerate and minimal representation of energy."

**Principle 2.12 (Exclusion alone does not encode meaning; exclusion does encode a great deal).** This has two halves and both are required.

*First half.* A definition cannot be assembled out of exclusions only. A thing is defined by what it is, not by what it is not. This half is not an information-theoretic claim. F184: "This isn't  information theory. It's basic object permanence."

*Second half.* Exclusion is nonetheless a large part of a definition: confident zeros are what make the remaining uncertainty small enough to resolve.

Status: ruling.

Source (first half): F242.1 — "Exclusion ALONE does not encode meaning." F184 — "You can't define a thing only by what it's not. There isn't such a thing as a negative definition through exclusion of the concept of object-ness. [...] A thing is a thing because its a thing, not because it's not not a thing". F204 — "a positive defition can never be assembled through pure exclusion or definition through negatives".
Source (second half): F242.1 — "But exclusion can and does encode a very significant amount of meaning." F195 — "the assignment of these confident zeros is the CORE part of this. It's *how* the information theoretic math of the learning theory actually works." F194 — "For the ones that are completely orthogonal to a valid definition of the word should be zeros." F058 — "Closing dimensions isn't a small efficiency, it's *astronomically* entropically suprieor". OTP2:93–94, 119 ("**the revealed empty door/dimension is not "no information"—it's confident exclusion that concentrates probability elsewhere.**"). NS Def. 4.1 (the three regions DOF⁺, DOF⁻, DOF⁰) and Prop. 2.2 (the negative sign is a second, non-redundant half of a teaching set).

Remark [synthesis]. The two halves are consistent because they refer to different parts of the work. The +1/−1 cells of a word are its *positive identity* and have to come from positive sources; the 0 cells are the *negative sign* of the same teaching set, and are non-redundant with it (NS Thm 5.2, Cor. 5.3). A word with only zeros and no positive cell is not defined. A word with positive cells and no zeros is defined but left with all its other banks open, and so is not yet distinguishable from a word that differs only on those banks. Part VII gives the information-theoretic form of the second half only.

### 2.6 NUMBER, the intensity scalar

**Definition 2.13 (NUMBER is intensity).** Degree-ranked words are distinct entries with identical bank encodings that differ only by NUMBER (F247.1, F248.1; Principle 2.15). NUMBER is intensity: a scalar multiplier applied to the word's encoding, and only on the banks in which words are rankable by hierarchy. It is an operation and not one of the 56 banks; it is the 73rd name of the inventory (72 names plus the multiplier). It does not change any bank's presence, absence or sign; it adds a *relative magnitude*, so that two words that share every bank and every sign can still be told apart by position on a scale.

Status: ruling.

Source: F248.1 and F247.1 (degree-ranked words, Principle 2.15). F243.6 — "the "number" IS intensity. Scalar multiplier on the banks of the word's encoding in each bank, so the scalar is only for the banks that are genuinely representative of the hierarchy of words in only the banks in which the words are rankable by hierarchy. "Huge" is a multiplier in size, not in count or any other bank (large in size, still one object)." F242.8 — "73 is the "full" count (72 plus one for intensity, a multipler, as I discussed in my prompts at SOME point)". F096 — "number is a scalar multiplier that allows for hierarchcial relationships between words that are not divisible with pure balanced ternary. Like many vs most vs all". F097 — "my addition to NSM". F098 — "There is not one for "number". It is wrong to describe it as a full "prime", because it has no inherent meaning in ANY bank. Its only purpose is hierarchical and combinatorial mathematics. [...] What "number" allows is for there to be a bundled vector representation that does not change ANY bank's encoding presence/absence or the sign of the encoding, but allows for synonyms with differing intensity to be representable as the same word but with hierarchical discrimination for words that are technically "synonyms" but genuinely carry different purposes/meanings entirely *because* of their relative position in intensity in the relevant bank(s)."

**Definition 2.14 (The INTENSITY bank).** INTENSITY is a real bank among the 56. A +1 on it marks that a measure of intensity is relevant to the word; NUMBER carries what the intensity is. His words state no further relation between the bank and the scalar.

Status: ruling.

Source: F244 — "On your opern question--the former" (his answer to whether INTENSITY is a real bank or only the multiplier stored somewhere; the question is context). CELLS:22–24. F125 — "INTENSITY marks degree-bearing content; NUMBER holds relative strength". F126 — "Yes, intensity encodes that there is a measure of intensity that is relevant. "Number" encodes what the intensity *is*". F243.6 (above).

**Principle 2.15 (Degree-ranked words are distinct entries that differ only by NUMBER).** "Tired" and "exhausted" are two entries, distinct words, with identical bank encodings (the same banks and signs) that differ only by NUMBER: "the same word" in meaning and "different" in intensity. NUMBER is a relative measure between otherwise-identical words, not an absolute one. Synonyms in general are different words, each its own base word (Principle 3.2).

Status: ruling.

Source: F248.1 — "Yes" (to the assistant's reading, context: tired and exhausted are two entries whose bank encodings are identical, same banks and signs, differing only by NUMBER). F247.1. F098 — "'Tired' and 'exhausted' are the same word, they mean the exact same thing. But they are also different." The scale example: "Exhausted (in French an idiom that means something similar is "Je suis crevé"), sleepy, tired, neutral, engaged, invested, enthusiastic, ecstatic, and "positively orgasmic". [...] NSM would encode ALL of these, essentially, as the "tired" vector with + or - scalar multiplier to the value judgement."

Remark [synthesis]. NUMBER encodes order on a scale, "Like many vs most vs all" (F096), and not a numerical magnitude: counts such as `HIER_PLUS:2` are not legal lexical states (BC, "Hierarchy direction, degree and NUMBER"). The numerical values for *very* of the sentence-scale idea dump (1.5 and 10, SA:24–33) are not used; the same message asks for a decomposition of intensity "without relying on arbitrary multipliers" (SA:12). This document assigns no numerical magnitude to NUMBER.

**Principle 2.15b (A source of human orderings may supply the order for NUMBER).** The order of degree-ranked words on a scale may be taken from a source of human orderings of scalar adjectives (scalar-adj, Cocos et al. 2018, as named in the question), and only for NUMBER. Such data may have arisen from statistics; it is allowed, and it never decides which banks a word fills or with what sign (Principle 1.5b).

Status: ruling.

Source: F251.8 — "Yes, I allow that, "no statistics" is for the core thesis of GSE and how meaning is assigned to perform NLP processing of text. It doesn't mean that no information that used a form of statistics at some point." (to whether scalar-adj human orderings may be used only for NUMBER; the question is context).

### 2.7 The size of the space: specification bits per word

**Proposition 2.16 (Open-reading entropy).** Let a reading begin with all of its banks open. With four legal values on each of the 14 bipolar banks and three on each of the 42 unipolar banks (Principle 2.6d), the specification entropy `H = Σ log₂(legal states)` of such a reading is 14·log₂4 + 42·log₂3 = 28 + 66.57 ≈ **94.57 bits**.

Status: asserted [synthesis]. The arithmetic is the code's own `bits()` (H is the sum over cells of log₂ of the number of legal states) with four values on bipolar banks and three on unipolar banks (Principle 2.6d); it counts banks as independent and treats a decided cell of any value as closed. It is not a measurement.

Source: CELLS:65–66 — "H = the sum over cells of log2 of the legal states (the marginal-domain specification bits)"; `START` at cells.py:29; Principle 2.6d. SSL1:79 — "H(N) = log₂|surviving candidate readings|" (the same quantity at the level of readings).

Remark [synthesis]. The number is the per-word budget that Parts V–VII act on. On the code's accounting a decided bipolar cell accounts for two bits and a decided unipolar cell for log₂3 ≈ 1.58 bits. The *joint* configuration space is exponential in the number of open banks, which is F058's point: "Unertainty is exponentional with each open degree of freedom as the basis of the dimensional explosion." This count treats banks as independent; rules between banks (Principle 2.11) shrink the joint space further. A reading is *complete* when every cell is decided.


---

## Part III. The base word, modifiers and stack operations

### 3.1 The unit of the lexicon

**Definition 3.1 (Base word; spelling).** A **base word** is a lexical unit with one unambiguous definition: a concept vector over the 56 banks, with its NUMBER scale position (Parts II and V). A **spelling** is a surface string. A spelling is not a lexical unit. One spelling may be related to several base words (the case usually called homonymy), and several spellings may be one base word with different modifiers (the cases usually called conjugation and derivation) or alternative spellings of one word (Principle 3.1c). Synonyms are not one base word: each distinct word is its own base word (F247.1).

Status: ruling (F242.3, F247.1, F251.4); the second sentence's wording is [synthesis] of F242.3, F247.1, F251.4 and F167.

Source: F242.3 — "Homynyms don't exist, because each base has one unambiguous definition. Conjugation doesn't exist, it's just the base word plus a few modifiers." F247.1 — "Synonyms SHOULDN'T fold into one base word. Homynym collapse is because the words are literally the same word with the same spelling, and we need to tease out what each seperate possible legitimate unique definition represents. A synonym is just the same concept in a different word, and we encode each distinct word, just the *base*, not every conjugated form of it. We literally, in some of the "vision"/"proof" packets, compute the similarity of words mathematically. Synonyms are DIFFERENT words, not something to be collapsed. How else would you be able to parse and understand written text, without a hand-built set of pointers that would degenerate into some insane and messy bundle of nonsense." F239 — "Ah, I see, you took the old lexicon's unit. The lexicon that I've repeatedly described as a worthless piece of crap that your ENTIRE job is to replace." F238 — "One of the EARLIEST elements of this was to make GSE be a system that encodes the definition of ideas, and relate conjugated forms to the root."

Remark [synthesis]. Sense identity is both equality and interference (F242.3: "Sense identity--both?"). Interference produces each candidate definition's vector (F167: "rules that constructively and destructively interfere with one another [...] to produce *meaning*"). Equality, tested across the load-bearing banks (Part V; F168.1: "They're the same sense of the word if they resolve to the same bank encodings across the ones that are of high salience"), decides which of a spelling's candidate definitions are the same base word. No base word has two definitions. One spelling, such as "lock", can still relate to several base words, and selecting among them is the work of Part IV.

**Principle 3.1b (A base word is a non-conjugated, unique, non-jargon word; archaic forms and jargon are elsewhere).** Base words are non-conjugated unique words. The vocabulary is a proper vocabulary of non-jargon diction. Jargon, meaning specific words that are better fit to sparse-wiki than to definition as a representation in the semantic banks, is not in the lexicon. Archaic forms are not part of a live English dictionary and its grammar and conjugation; they belong to a separate archaic "jargon" dictionary.

Status: ruling.

Source: F251.1 — "These are too many. "Base words" are non-conjugated unique words. I would be very surprised if WordNet is only made of base words. Think half Ogden's Basic, half Newspeak, but preserving the proper scope of non-jargon diction, a proper vocabulary. My assumption (check) is that Wordnet is filled with either Jargon (specific words, nouns/etc, that are better fit to Sparse-Wiki than definition as a representation in the semantic banks." F251.2 — "Archaic verbiage should be handled as a special type of "jargon" dictionary--it's not part of a live English dictionary and grammar/conjugation." F168.4 (jargon is "handled with the jargon system", on the sparse-wiki side). The questions in F251.1 and F251.2 are context.

Remark [synthesis]. This thesis does not assert how much of any source is jargon; that was his assumption, given with "(check)". The principle fixes what a base word is, and a source's entry is a base word only if it is one by this principle.

**Principle 3.1c (Alternative spellings are the same base word).** Two spellings of one word are one base word.

Status: ruling.

Source: F251.4 — "Yes. SymbolicSpellCheck was made for this, to some extent, but this is a plausible approach" (to whether alternative spellings are the same base word; the question is context).

**Principle 3.1d (Multiword and hyphenated words are a nested object; open).** A multiword or hyphenated word is a place for the word-scale and sentence-scale logic of GSE: a nested object in which two combined atomic words fit one hole. It is a genuine edge case to be handled and wired into that logic later. The thesis states no rule for it.

Status: open (Part X).

Source: F251.1 — "Multi-wordhyphenated ones are actually a good question. That seems like a good space for something in GSE's word/sentence-scale logic, a sort of nested object where two combined atomic words fit one hole. Genuine edge case worth handling, record it as something to figure out and wire into the logic, but that's for later".

**Principle 3.2 (Homonyms, inflected forms and derived forms are not separate entries; synonyms are).** Inflected forms and derived forms are a base word and a modifier. Homonym collapse applies to one spelling's several definitions, which are teased apart into separate base words. Synonyms are different words, each encoded as its own base word, and are not collapsed: each lemma of one WordNet synset is its own base word, and the lemmas of that synset have an identical encoding. Synonymy is measured as the similarity between the vectors of distinct base words.

Status: ruling (F247.1, F242.3, F252 c); that similarity is not a resolver of sense follows AG [synthesis].

Source: F247.1; F242.3 (above); F242 (line after item 5) — "Derivation--yes"; F242.9 — "Morphology--answered enough already?"; F238. F252 — "agree on b-f", of which c is that each lemma of one WordNet synset is its own base word with an identical encoding (the readings are the assistant's, context).

Remark [synthesis]. Synonymy is a relation between distinct base words, measured as the similarity of their vectors (F247.1: "we literally, in some of the "vision"/"proof" packets, compute the similarity of words mathematically"). That similarity measures a relation between words and does not resolve a sense (AG). *Tired* and *exhausted* are an instance (Principle 2.15).

### 3.2 Conjugation: the base word plus modifiers, at the sentence scale

**Principle 3.3 (Conjugation is transparent at the word scale).** Tense, number and other inflectional variation do not belong to the word-scale definition. The word-scale meaning of an inflected form is that of its base. The inflection is carried by modifier dimensions that are *transparent* at the word scale and active at the sentence scale.

Status: ruling (F238, F242.3: "Conjugation doesn't exist, it's just the base word plus a few modifiers"); the mechanism of the modifier dimensions is origin material (idea dump, F210).

Source: SA:52 — "The lexicon actively encodes only the primitive forms of each word, while variations of each word are simply encoded as "informational 0" optional dimensions that are transparent to the word scale. The word-scale semantic meaning of "ran" and "run" are identical--both are a verb that refers to the act of running. Tense only matters in higher-order systems that encode different semantic dimensions (i.e. sentences). Without context, this higher-order encoding is orthogonal to semantic processing of the input and can be safely discarded." SA:56–58 — "He ran fast-->[HE][RUN(past)] + [FAST]-->[HE][RUN(past)][FAST] (three atomics, past tense)"; "The tense modifier is ignored when providing semantic context of the words individually. "He runs fast" and "He ran fast" all use the same words with the same meaning." F167 (florbles) — "I used the plural form, then *conjugated* them to the singular, and I'll bet a thousand bucks you didn't even flinch at that. They have *conjugations*, without even being real words."

**Principle 3.3b (The inflection tags).** The inflections carried by modifiers are plural, past, participle, gerund, third person, comparative and superlative.

Status: ruling.

Source: F251.2 — "Yeah, those tags seem good." (to the list of tags that are inflections; the question is context).

**Principle 3.3c (A WordNet morphology link to a base is allowed only with care).** A spelling may be linked to its base word through WordNet morphology only with the care that WordNet does not launder slop into the lexicon. A link is admitted only behind a corroborating guard and is audited [synthesis: this is the form the care takes].

Status: ruling for the care; [synthesis] for the guard and the audit.

Source: F251.2 — "Wordnet *may* link to base, but we have to REALLY be careful about this, make sure we're not letting wordnet slop launder into the lexicon." (to whether WordNet morphology may link a spelling to its base when Wiktionary has no form-of; the question is context).

**Principle 3.3d (The Wiktionary-to-WordNet alignment is pending an audit).** The alignment of Wiktionary definitions to WordNet (`wiktionary_binding._align`, 46,559 definitions) is pending an audit; until it is done it is not relied on.

Status: ruling, provisional.

Source: F252.10 — "Check first, but I think that might be okau" (to whether the alignment is kept or removed; the question is context).

**Definition 3.4 (Informational zeros as pre-instantiated roles).** For every grammatical role a word can play, the dimensions of the sentence-scale primitives that role uses are instantiated in the word's entry with 0. The remaining dimensions are left blank.

Status: origin material (idea dump, F210; F247.2); the informational zero as a concept is F242.2.

Source: SA:66 — "Each sentence-scope primitive carries with it a set of significant dimensions, which we encode in the lexicon as informational 0's. [...] Each word in the lexicon is parsed for every possible grammatical roles they can play be used, and the combined set of dimensions encoded by those sentence-scale primitives are all instantiated in the lexicon with a 0 (the rest of the dimensions are left blank). Why bother doing this? Because instantiating the dimensions gives us a O(1) direct operation for building the sentence map for decomposing semantic structure of the sentence!!" SA:62 — "In the lexicon, "did" should contain dimensions transparent to the word lens that are instantiated with informational 0's but left empty when computing direct semantic identity."

Remark [synthesis]. This is the first place in his own text where "0" and "left blank" occur together as distinct things (SA:66). It anticipates the four-valued cell of Definition 2.3: a 0 is a decided "this dimension does not apply here, and that is information" and a blank is a dimension nothing was said about.

### 3.3 Modifiers: sign, hierarchy and operation

The modifier material of this section (Definition 3.5, Principle 3.6, Example 3.7) is origin material from the idea dump (F210; F247.2). In it the word "not" appears as a sign. The thesis position is Principle 3.8b: the bank NOT is negation and the sign is opposition.

**Principle 3.8b (Negation and opposition are different things).** This holds before any of the modifier material below. The bank NOT is the concept of negation. Opposition is the sign (−1) on a bank. Opposites can be very close in core meaning: *love* and *hate* are opposites and also very similar words in their core meaning.

Status: ruling.

Source: F243.12 — "The "not" bank is the concept of negation, not opposite. This is where the "love vs hate" thing comes into play--they are opposites, yet also very similar words in terms of their core meaning." SA:10 (*love* and *hate* are not perfect antonyms).

**Definition 3.5 (Sign, hierarchy, operation; origin material).** Modifiers are described by three systems. *Sign* is dimensionless direction (− or +): it is argument information, not an operator. *Hierarchy* is "the base modifier of intensity encoded as sign-aware doubling of the operation at each step". *Operation* is an argument in the modifier that dictates whether to scale up or down the hierarchy.

Status: origin material (idea dump, F210), coherent with the thesis and not binding: "Both can be true. It's just an idea dump, but the core idea should be relatively coherent across all the information I've shared with you." (F247.2). Its numerical magnitudes are not used (Remark after Example 3.7).

Source: SA:37 — "I'm essentially describing three systems here-- sign (-/+; dimensionless data encoding direction of movement--purely dimensionless argument information, not an operator), hierarchy (0.01-0.1-1-10-100; the base modifier of intensity encoded as sign-aware doubling of the operation at each step), and operation (an argument in the modifier that dictates if we scale up or down the hierarchy)."

**Principle 3.6 (Left-to-right resolution).** Modifier chains resolve in order. Each primitive is resolved as soon as it is encountered, and the resolved instantiation is the operand of the next operator.

Status: origin material (idea dump, F210), coherent with the thesis and not binding: "Both can be true. It's just an idea dump, but the core idea should be relatively coherent across all the information I've shared with you." (F247.2).

Source: F247.2; SA:35 — "Maybe the "stack" terminology isn't quite right, and I'm actually describing a state-based order of operations of a series of variables going from left to right. Each primitive is resolved as soon as it is encountered, and we proceed from state to state iteratively executing each operation as it appears. The resolved primitive instantiation serves as the new operand for the next operator."

**Worked example 3.7 (origin material: order matters in "not very good" and "very not good").** The two phrases contain the same three words and mean different things. In his notation:

> SA:39 — ""not very good"--> "not very" + "good"-->[-1](Hier(1)), [GOOD]--> Hier(-1)[GOOD]"
> SA:41 — "The "not" serves as an optional argument/variable in the "very" modifier, which is resolved, then goes on to act upon the "good" atomic"
> SA:43 — ""very not good"--> "very not' + "good"-->[Hier(1))[-1,[GOOD]-->[Hier(1)][-GOOD]"
> SA:45 — "The "very" modifier is looking for directional information, and, lacking this, seeks an atomic to act upon. The "not" is purely input for an argument field for whatever comes after it (i.e. does not participate in operations directly), so even though the first processing step sees only "very not", we cannot compute an operation on an argument, so we continue."

SA:27 gives the sign and hierarchy roles in one sentence: ""Not" is a discrete ternary value only denoting direction, NOT a specific operation, while "very" is an absolute value scalar denoting intensity of the modifier as a power function".

Status: origin material (idea dump, F210), coherent with the thesis and not binding: "Both can be true. It's just an idea dump, but the core idea should be relatively coherent across all the information I've shared with you." (F247.2). The numerical magnitudes are not used (next remark).

Source: F247.2; SA:27, 39–45 (quoted above); SA:13 ("[+][+][good]").

Remark [synthesis]. The thesis uses what is structural in this example: the order of resolution, the roles of sign, hierarchy and operation, and the principle that a stack of modifiers is a *relative position* and not a quantity. The idea dump's numbers for "very" (1.5 at SA:24–27, 10 at SA:29–33) are not used; the same message asks for a decomposition of intensity "without relying on arbitrary multipliers" (SA:12), and the amount of intensity is the job of NUMBER (F096, F098, F243.6). So "very very good" and "extremely good" are, in his words, "approximately the same thing: [+][+][good]!" (SA:13), and the amount by which they differ is not a number in a lexical cell.

**Definition 3.8 (Perfect antonym).** Two words are perfect antonyms when each is a "true primitive" (expressible as a single primitive) and the two are perfectly opposed through a scalar operation: +1 against −1 in that bank, with every other bank the same.

Status: origin material (idea dump, F210) for the definition; the sign-flip alias of the 14 pairs is F076.

Source: SA:12 — "By that, I think we mean words that are "true primitives" (i.e. expressible as a single primitive) and perfectly opposed through a scalar operation (i.e. +1 vs -1 in that specific bank). They should have all the same banks active, and in opposing directions in every one of those banks. True, perfectly exclusionary orthogonality in every encoded dimension." SA:10 — "love" and "hate" are actually not perfect antonyms--they're both intense relational words, just with a different valence."

Remark [synthesis]. The 14 pairs of Definition 2.1 are the perfect antonyms. Most word pairs that speakers call antonyms are not perfect in this sense: they share banks and differ on the sign of some, but others of their banks are unipolar and cannot be negated (Principle 2.6d). *Love* and *hate* are his example. *Happy* and *sad* are of the same kind: both have FEEL, which has no −1, and they differ on the sign of GOOD. The thesis assigns no vector to either.

### 3.4 Newspeak, doublespeak and the atom

**Principle 3.9 (The primes are the base words of a Newspeak; intensity is relative).** The design is explicitly modelled on the Newspeak of *Nineteen Eighty-Four* in two respects. The primes are the base words. Intensity is not a separate vocabulary but a modifier on a base word.

Status: ruling.

Source: F098 — "Orwell really dug into this super nicely. "Newspeak" was a language dedicated principlally (though not entirely) to a loving--if destructive--relationship with this concept of scalar intensity in the meaning of word. Why have more word when simple word do trick? You want intensity? Simply concatonate scalar intensity values, like some kind of fucked-up reverse polish notation. "Plusgood", "doubleplusgood", etc. But I'm not some damn commie, I'm an AMERICAN, damnit :p. So I designed it as a form of set theory, basic matrix operation, etc." F088 — "The atomic words, those 72 primes, are definitionally written by hand, since they're essentially the equivalent to amino acide, or letters of the alphabet, or the "base words" that made up newspeak in 1984." F083 — "Orwell was a linguist of sorts, certainly Tolkein was one [...] What does it mean to be good? If you know that, and all the other atomic words, then "doubleplus good" is a pretty obvious set theory operation." SA:83 — "I was inspired by 1984 and Newspeak!! Stack operations are a very aligned structural choice when you really dig into the theory, but even before that the "doubleplusgood" terminology and that conversation Winston has with his colleague about language can be instant, common-sense validation of the idea's validity." F242.3 — "Think about doublespeak."

**Principle 3.10 (Atom and sub-atom; the two are not in conflict).** The primes are the smallest *lexical* unit. The smallest *operation* is the rule between banks. A prime is "defined, not imputed", and a prime's definition is not a single +1 in a single bank.

Status: ruling.

Source: F088 — "You think the symbolic ruleset has as its deepest atomic the primes themselves. But that's not the case. You're falling for the same sort of "lie to children" [...] The smallest unit are the primes, that is correct. Single words that are basically vectors of either a bunch of zeros or empty banks, with ONE bank that has a "1" in it (or -1 for our definitional antonyms). That is both true and false." F148 — "The degenerate and wrong approach would be to just have a single +1 representation in a bank and write it off thus. "Good" the word is a completely empty vector aside from [GOOD: +1]. While each "prime" is a unique, structurally-atomic word that cannot be further subdivided without losing essential representational capacity--like a language loosing a letter--that doesn't mean it is a PERFECT 1:1 on bank architecture." F083 — "Words that are axiomatic are harder, because they're meant to be *defined*, not imputed." F148 — "The primes must exist stably, and no rule can violate them. But also, the rules are what *enable* the primes to exist. A sort of Oroboros of primacy, a "chicken and egg" problem that we can just leave unresolved."

Remark [synthesis]. F148's analogy is that Roman *V* was one letter encoding one atomic sound-concept, and that *U*, *V* and *W* split from it: each shares the original coordinate and each has additional constraints that make it a distinct unit. A prime is therefore a coordinate *plus* the rules that bind it to the other banks. The prime profile of the repository (`GSE/curation/lexicon_builder/prime_profiles.json`) is one attempt to write this; the thesis does not depend on its contents.

### 3.5 Derivation and morphology

**Principle 3.11 (Derivation is base plus modifier, and the modifier can write cells).** Derivational morphology is handled as modifiers on a base word, in the same way as inflection and intensity. A derivational modifier can write cells of its own: *-er* in *runner* (base *run* plus the agentive *-er*) writes SOMEONE as the head, beyond relating *runner* to *run*. For *-er* (provisional): agents, occupations and inhabitants write SOMEONE, and so does *-or*; instruments do not; the source of the agents is the Wiktionary "(agent noun)" category (provisional, F251.3). Derivational affixes are ruled in batches, drafted with their sources, and no affix writes a cell until it has been ruled (provisional, F251.3).

Status: ruling (F242, F245.1); provisional for the *-er* scope (F251.3); the generalisation beyond *-er* is [synthesis].

Source: F242 — "Derivation--yes". F245.1 — "Yes" (to whether *-er* in *runner* writes a cell of its own, SOMEONE as the head, or only relates *runner* to *run*; the assistant's question is context). F242.9 — "Morphology--answered enough already?" F238 (conjugated forms relate to the root). F251.3 — "Sure, rule on them in batches, you should be able to do much of that cleanly, but let's do it properly. Yes, provisional accept on your questions there" (to the assistant's proposal, context: derivational affixes ruled in batches; for *-er*, the Wiktionary "(agent noun)" category as the source, occupations, inhabitants and *-or* as SOMEONE, instruments out. He accepted that proposal provisionally, and the *-er* rule above and its source are provisional on that acceptance).

Remark [synthesis]. *Hatred* is a worked case. F057: a noun has no sentiment weight ("Can a noun have a sentiment weight to it? Of course not.") while *hate* as a verb does. F173: *hatred* carries negative valence (option (c): ""Hatred" is a negative emotion. [...] Even if the entire sentence is objective and neutral in tenor, it is expressing an idea that is inherently of negative valence."). Read as *hate* plus a nominalising modifier, the valence of the noun is the valence of its base, and the modifier writes the substantive head (a different bank profile from a predicate head). This agrees with F234 ("No law": no blanket zero of GOOD on non-feeling nouns).

### 3.6 Relation to the surface-spelling lexicon

The entries of the lexicon are base words and not spellings (F239: "you took the old lexicon's unit" is the error). In this document the term *lexicon* always means a set of base words (Definition 3.1).

---

## Part IV. Scales and grammar as the constraint harness

### 4.1 Scales

**Definition 4.1 (Scales and lenses).** The architecture has orthogonal scales, each with its own basis. The *word scale* holds base words (Parts II, III). The *sentence scale* holds grammatical roles and operations (subject, predicate, object, determiner, tense, aspect, the set-theory operators such as THAN). Further scales (clause, then paragraph and full text) exist in the design; the clause scale is a lift of the sentence scale; the paragraph and full-text scales are deferred.

Status: origin material (idea dump, F210; F247.2) for the scales as listed; the role of grammar as constraint is F167.

Source: SA:52 and SA:137 ("The sentence-scale system should contain ALL the possible grammatical features, tenses, etc to properly ground parsing of actual text into the analytical system."); SA:152 ("I'm ok leaving the paragraph/full-text systems for later."); CSA:13–18, 22–30 ("The single-clause engine is already the whole engine. A **clause is a "super-word"**"); CSA:42 ("Word-lens = tense-blind semantic identity (`ran`=`run`, sim 1.0); sentence-lens = grammatical roles + operations. A token is `<word vec> ⋅ <sentence vec>`."). SA:141–148 (THAN, HOW, JUST as sign-aware set operations; "we need the operators of the sentence lens to be a comprehensive articulation of set theory operations").

Remark [synthesis]. The thesis uses the structural claim that the word lens is blind to inflection (Principle 3.3) and not a cosine score for `ran` and `run`. The word-scale basis is the 72 names of Section 2.1. How the two lenses compose is Principle 4.1b.

**Principle 4.1b (Composition of the scales is part of the core thesis).** How the word-scale and sentence-scale encodings are composed into one token is part of the core thesis. The current runtime composes by bundling; that is a fact about the code and not his ruling on which operation is correct.

Status: ruling (that composition is part of the thesis, F243.8); the operation is a fact about the code.

Source: F243.8 — "It is part of the core thesis, but is this part not already built in the project?" Code: `GSE/api/encoder.py:565–578` — "Compose: word_full = bundle([word_vec, sent_vec])", with the comment "Using bundle() instead of bind() to preserve both signals (bind() destroys signal when word-scale and sent-scale are orthogonal)".

### 4.2 Grammar rigidly constrains meaning

**Principle 4.2 (Grammar is a constraint harness).** Grammar is a form of set theory that rigidly constrains the space of possible meanings of a word. It does this *before* the definition of the word is consulted.

Status: ruling.

Source: F167 — "Words aren't arbitrary things in multi-dimensional space. They have parts of speech that ground what their role in natural language is intended to be. The way this works in GSE is the work in the "sentence" part of the multi-level architecture of the project. Basically, it treats this as a form of set theory. Grammar is a constraint harness. It *rigidly* constrains the representation space of possible meanings of words." F015 — "If a word is a noun, or a verb, or whatever, then that ASTRONOMICALLY collapses the possible state space of unresolved degrees of freedom in category and value assignment in each dimension."

**Worked example 4.3 (the florbles).** The sentence is "The florbles are bigger than the blobbles". *Florble* and *blobble* are made-up words. In his words:

> F167: "For one, they are nouns, objects. Their abjectness is inherently defined by the fact that they are related to one another by size. Note that I didn't even have to connect them to a word that *does* mean anything. Two abstract and meaningless words are able to arrive pre-constrained with the concept of object hood and their grammatical role as nouns purely from the shape of the sentence grammar, the linking of their identity with the verb "are", the fact of their object-ness with "bigger" inherently requiring a physical instantiation."

The same example shows inflection: the plural and the singular *florble* are one base:

> F167: "And one additional sneaky thing I did? I used the plural form, then *conjugated* them to the singular, and I'll bet a thousand bucks you didn't even flinch at that. They have *conjugations*, without even being real words. This collapses so much of this open space entirely for free, before the actual definition of the words comes into play."

Status: ruling (it is his example and his reading of it).

Source: F167 (both quotations above).

Remark [synthesis]. The example shows the sentence typing words that do not exist. What the sentence has already settled for each unknown word is a *typed constraint set* and not a definition: each is a noun and an object, the two are comparands of a size comparison (a size relation applies *to them as arguments*, and BIG is a property of the construction and not a banked content of either), the inflection is separable (so the base is unchanged), and everything else is open. A candidate definition for *florble* that contradicted any of these would be eliminated without any source being read. This is the sense in which the constraint is *free* (F167). The example belongs to the sentence scale and the constraint propagation of GSE's core thesis. It is not a rule of the lexicon: it does not make the head of a noun one of the eight substantive banks, and no such rule is drawn from it (F251.6).

Source: F251.6 — "Hm? Not sure where "florbles" comes into this. I used that as an example of how words that *don't* exist can have a role assigned by the grammar of the sentence architecture and constraint propagation of GSE's core thesis." (to whether F167 warrants a rule that a noun's head is one of the eight substantive banks; the question is context).

**Principle 4.4 (Part of speech types the banks; it is a strong constraint but one of many).** A word's part of speech and head type decide which banks can apply to it as content at all. An adjective cannot carry a substantive head, because it is a modifier. A noun carries no sentiment as a noun-of-a-thing, though it may when the noun denotes a feeling. And part of speech is a *small* part of the information available.

Status: ruling.

Source: F057 — "Can a noun have a sentiment weight to it? Of course not. "Satan" and "Dog" do not have definitional value judgements. [...] Can an adjective or adverb carry a "THING: +1" score? Of course not. A "thing" can be positive, negative, or orthogonal. If adjectives could carry "thing"-ness, then "the small box" is a sentence with TWO semantically unbounded objects. [...] If I just shouted "box", people would look around in alarm for a box to see why the crazy man was yelling; [...] On the flip side, if I yelled "BIG", people wouldn't be looking for a "big". The natural question is "a big WHAT??". Adjectives do not have objective-ness, and thus anything that fits that specific part of speech definitionally cannot either." F014 — "the part of speech, for example, should absolutely be a STRONG conatraint on possible assignments". F018 — "Part of speech is TINY. It's just one TINY bit of information that we have available." F067 — "some are EXPLICITLY mutually exclusive (e.g. "evaluators"--and other non-substantive primes--and "descriptors"--which require objective-nes to describe. You can be "exceptional" (EVAL: <GOOD:+1, BAD:-1>, INTENSIFIER: <VERY:+1>", but you can't be "big good" (your capacity for "good"-ness is evaluated, not described)." F173 (hatred) and F234 ("No law") qualify the noun sentiment claim, as in 3.5.

### 4.3 Selecting the right base word

**Principle 4.5 (Sentence-side selection is the same constraint propagation, not a later stage).** The choice among the base words that one spelling can be is made by the grammatical constraint of the sentence. It is not a separate step run after the lexicon is built, and it is not a lookup by frequency; frequency enters only where Principle 4.6 puts it.

Status: ruling.

Source: F198 — "Sentence-side selection. You arbitrarily split it into a different step, when it isn't". F242.4 — "This is the whole point of the constraint propagation and connection to grammar, the "sentence scale grammatical constraint for resolving the correct homynym" that I laid out in my more recent prompts." F197 — "Where in there did I specify an arbitrary frequency-defined "main sense" that is singularly monotonic for every word?" SA:64 — "How can you know if the word "did" is a simple verb in the present tense or an auxiliary verb in the past tense? [...] But it does not! Why? Two simple reasons--(1) grammar and (2) (mostly) unidirectional, one-step temporal structure." SA:66 (grammar constrains each node to "roughly 2-3 possible arguments" over "roughly 2-3 possible states").

**Principle 4.6 (FLAGGED FOR AUDIT: the usage prior orders the check, and after propagation may pick among the legal senses).** A usage-frequency prior, from SUBTLEX, is attached to each *sense* of each word. It has two roles, in this order.

1. *Before the decision.* It orders the candidates to be tested, "ranking most probable matches to check first". A candidate is accepted only after it has been checked against the constraints; the prior is "NOT a gloss to just let those fly in without being checked for correctness".
2. *After the decision.* When symbolic constraint propagation through grammar and syntax has run and more than one legal sense remains, the most common legal sense by the prior may be picked. This is the rule of the box above Part 0. It is not the main decider: it comes after the propagation, and only among the senses the propagation leaves legal. It is allowed occasionally. Each pick is recorded as resting on the prior, so that it can be audited and removed. A sense that propagation removed is never picked, whatever its frequency.

A reading with no corpus attestation is allowed, and is audited for slop (Principle 4.6b). The prior "can be allowed to stand in for now", and a better version is to be worked on once there is a working lexicon (F243.9).

Status: ruling, flagged. The box above Part 0 states the flag; Principle 4.6b says how it sits with the resolver. The recording of each pick is [synthesis], the mechanism that makes the audit possible.

Source: F254 (the box above Part 0, in full). F242.4, in full — "We can introduce a zipf-based usage filter for each *sense* of each word as a sensible prior, so that most words are assumed to be the correct sense, but that's simply a recommendation engine-type way of ranking most probable matches to check first, NOT a gloss to just let those fly in without being checked for correctness". F251.7 — "Yup" (to whether SUBTLEX is the usage prior's source; the question is context). F243.9 — "We'll see, but I'm thinking that usage prior can be allowed to stand in for now. We can work on the better version when we have a working lexicon". F245.2 — "Ugh, let's just let it allow and audit to make sure it's not slop" (to whether a zero-corpus-attestation reading may override an attested primary; the question is context). F197 (above). F163 — "It should be following Zipf's law and an exponential decay of probability according to their relative positions across the exponential frequency distribution." (said of the spell checker, where the same law ranks candidates).

**Definition 4.7 (Check order, the legal set, and the prior's pick).** For a spelling w with candidate base words C(w), a *prior* π orders C(w). Selection examines the candidates in π-order. A candidate is *legal* if no admitted sentence-scale constraint removes it. Let L(w) be the legal candidates after propagation. If L(w) has one member, propagation has chosen it. If L(w) has more than one, the member with the highest π may be picked, and the pick is recorded as resting on the prior (Principle 4.6). [synthesis: this is the procedural content of "ranking most probable matches to check first" and of "pick the most common legal/possible sense".]

Status: [synthesis] of F242.4 and F254.

Source: F242.4 ("ranking most probable matches to check first"); F254 ("pick the most common legal/possible sense"); the procedure itself is the writer's.

**Principle 4.6b (The runtime resolver: symbolic evidence decides, the margin abstains, the prior may pick after propagation, the attestation guard is an audit flag).**

1. *The choice comes from symbolic evidence.* The resolver chooses among senses by the overlap of their type threads (the code's `grounding._select_by_coherence` with `_jaccard`; AG).
2. *The margin only abstains.* The code's hand-set margin, `_COHERENCE_MARGIN = 0.15`, acts only when two senses have nearly the same evidence. It does not assign meaning. It is a metric of the kind Principle 1.5b allows: it serves one bounded purpose and is not load-bearing.
3. *The prior picks where the evidence stays tied.* [synthesis] Symbolic type-thread evidence chooses where it separates the senses. Where the senses stay tied, the usage prior picks the most common legal sense after the symbolic constraint propagation through grammar and syntax, and the pick is recorded as `usage_prior` (Principle 4.6; flagged). Abstention remains only where no usage data exists for the candidates.
4. *The attestation guard is an audit flag, not a veto.* The code's SemCor zero-attestation guard, which vetoes a sense never tagged in the corpus outright, becomes an audit flag. A sense with no attestation is allowed and audited.

The order is: symbolic evidence first; where it leaves the senses tied, the prior's pick, last and flagged; abstention only where there is no usage data.

Status: ruling for points 1, 2 and 4 (F253) and for the prior's place after propagation (F254); point 3, and the limit of abstention to the case of no usage data, are [synthesis] of F253 and F254 together.

Source: F253 — "Correct" (to the assistant's reading of F252.9, context: the resolver's choice comes from symbolic evidence (type-thread overlap); the 0.15 margin acts only when two senses have nearly the same evidence, and then it abstains, never assigning meaning; the SemCor zero-attestation guard, which vetoes a never-tagged sense outright, becomes an audit flag, not a veto, F245.2). F254 (the box above Part 0), whose question — in a near-tie with almost the same symbolic evidence ("He went to the bank"), abstain (F253) or let the usage prior pick the more common sense, recorded as resting on the prior — is context. F252.9 (Principle 1.5b). F245.2 (Principle 4.6). AG ("GSE's own resolver is `grounding._select_by_coherence` with `_jaccard` over type threads"). Code: `GSE/symbolic/grounding.py`: `_COHERENCE_MARGIN = 0.15`, `_select_by_coherence`, the attestation guard (a sense with zero SemCor attestation against an attested primary).

Remark [synthesis]. Definition 4.7 is the writer's procedural reading of F242.4 and F254. Between two legal candidates the prior picks only after propagation, and the pick is the audited, flagged one.

### 4.4 What the sentence scale gets for free, and what it cannot

Remark [synthesis]. The sentence-scale constraint is what keeps the word-scale lexicon small: the lexicon records base words and does not record every use. The constraint cannot decide a word's *definition*, because grammar says only what kind of thing a word's role requires. Definitions are Parts V and VI.

---

## Part V. From definitions to the concept vector

### 5.1 The problem: many records, few meanings

**Principle 5.1 (The raw record set is not the lexicon).** A spelling arrives with many dictionary and source records. The number of records is not the number of meanings. There is "a sane core" and a much smaller set of *actual* definitions.

Status: ruling.

Source: F167 — "We have 44 definitions for "lock? Obviously we don't have 44 equal and completely unrelated and arbitrary definitions. There is a sane core that is the *real* and obvious meaning of the word." And: "After that, the definitions. 44 definitions for "lock". That's obviously absurd. There are not 44 completely different definitions for that word. There are a few that are core to the actual meaning, but are splintered from a much smaller set of *actual* definitions. How do you get the "real" definitions? By incorporating a few different sources of information and analyses off them:"

**Principle 5.2 (Three constraints on the collapse of records into definitions).** Records are collapsed into definitions by three things used together.

1. The lexicon-building rules. A collapsed definition "must cohere to the rules. This isn't a *rigid* and inviolate rule, it's a constraint used to measure coherence."
2. Part of speech. The collapse "has to include at least one for each part of speech the current set incudes"; a part of speech with no evidence still gets one base word (Principle 5.7b).
3. Coherence (Section 5.2 below).

Status: ruling.

Source: F167 — "1.The symbolic rules that we use to build the lexicon. Whatever we establish as the "definitions" for each word must cohere to the rules. This isn't a *rigid* and inviolate rule, it's a constraint used to measure coherence, which I'll address in point 3". "2.The part of speech. Sometimes words have multiple meanings for the same part of speech. As I'll address in the coherence part, the point is to find the definitions that are largely or functionally identical. But at the very LEAST, the definitions we collapse the raw set into has to include at least one for each part of speech the current set incudes as one of the possible definitions we have encoded". "3. Coherence. Essentially, the point is to de-duplicate the core meaning of a word down to the really obvious, central elements that are coherent with the actual meaning."

Remark [synthesis]. The first of the three is a *soft* constraint ("a constraint used to measure coherence"); the second is a *hard floor* on the number of base words per spelling (at least one per part of speech present among the records, evidenced or not); the third is the criterion that merges. None of them is a count or a frequency.

### 5.2 Coherence: when two records are the same sense

**Definition 5.3 (Same sense, by coherence).** Two definitions of a word are the same sense if they resolve to the same bank encodings across the banks of high salience, the banks that are definitional and are load-bearing under the symbolic rules.

Status: ruling.

Source: F168.1 — "Coherence. Math. They're the same sense of the word if they resolve to the same bank encodings across the ones that are of high salience, that are definitional across the load-bearing banks, the ones that are resolved cleanly and well according to the symbolic rules that we have established as part of the core SSL-driven lexicon building pass we've been done. That's what coherence means." (His pointer for further reading: SIGNIFICANCE_WEIGHTING.md.)

**Principle 5.4 (Coherence is neither a threshold nor a vote).** The definition of coherence contains no cut-off, no count of agreeing records and no frequency. That is not an omission.

Status: ruling.

Source: F225 (above). TLT:92–96 — "Agreement alone does not assign a value; supported constraints eliminate alternatives. Unresolved binding or disagreement stays unresolved rather than being filled by a phrase list or a majority vote." F182.

**Principle 5.5 (Within one word and one sense, the meaning is highly stable across the load-bearing banks).** This is the property that makes the collapse possible, and it is the same question TrialLedger answers for a clinical trial.

Status: ruling.

Source: F168.2 — "Across a single word and single sense of that word, the meaning should be highly stable across the load bearing banks. This is exactly the problem TrialLedger addressed, I thought you read into that project? "How do you know which elements of a clinical trial are load-bearing?" is the exact same problem, just *harder*."

**Definition 5.6 (Load-bearing premise).** A premise (a source assertion or a rule application) is *load-bearing* for a result if retracting that premise alone, with all constraints recomputed, changes the result. TrialLedger names six outcomes for an input in a closed vocabulary: `withheld`, `no_consumer`, `narrowed` (load-bearing), `guarded`, `redundant` and `inactive`. Duplicate representations of the same evidence count as redundant and not as independent support.

Status: asserted (the working TrialLedger instrument).

Source: F168.2 (above). TLX = `~/tools/TrialLedger/TrialLedger/layer2/coordinate_admission.py:154` — "Explain actual consumers and marginal retraction; this is not a unique proof or clinical causality." (The function finds each input's actual consumers, retracts that single input, recomputes every level and reports the values that input alone excluded or preserved: `_effects`, lines 153–226; duplicates, lines 143–151.) The six effect codes are `reasoning_explanations.py:36–54`.

**Definition 5.6b (Load-bearing bank; its standing).** A bank is load-bearing when it is decided and the same across the word's evidenced definitions, once a single coherence-breaking input is set aside. Its standing is *confirmed* when retracting any single evidenced member leaves it decided by another independent source, and *single* when one member alone carries it. No number of members is required. Confirmation must be spine-sourced, from independent stated sources and never from the builder's own derivations, and plurality must be retained. When a sense's evidenced members differ on a bank that is not load-bearing, the base word's cell is Null.

Status: ruling for the condition (F252 f); [synthesis] for the standing, from F235.4, F243.10 and F245.3, the TrialLedger retraction test and the Significance Weighting guard.

Source: F252 — "agree on b-f" (to the assistant's readings, context), of which f is: a bank is load-bearing when decided and the same across a word's evidenced definitions once a single coherence-breaking input is set aside. F235.4 — "Yes, but you should read the "significance weighting" paper before you decide on this. You have a habit of being too messy (allow any bank to be folded in regardless of any other context that would make it obviously incorrect/overruled), causing mass hallucination, or too brittle (forcing overly brittle rules that require *perfect* presentation of the rules, meaning over 99% of the banks are rendered empty even if we have a STONG set of avaialble information to resolve them. "significance weighting" has the answer, as does TrialLedger, you haven't been following them properly" (to whether a bank counts as load-bearing only when it is the same across a sense's evidenced members; the question is context). F245.3 — "IDK man, math answers it. "significance weighting" and the trialledger example". F243.10 — "Null". TLX:153–226; `reasoning_explanations.py:36–54`; TLX:143–151; SW:474–478 (§14, admissibility); SSL1:148–155.

Remark [synthesis]. The test avoids both extremes F235.4 names. TrialLedger's domain starts full, a relation fires only when its guards hold, and a failed guard does nothing, so the test is not messy (Section 6.6). A rule with a counter-instance is kept as a default with a veto and is not discarded, so the test is not brittle (Sections 6.6 and 7.6).

### 5.3 Out-of-variance exceptions

**Principle 5.7 (The whole set; a lone contradicting definition is noise; two contradicting definitions are homonyms).** Coherence is measured over the *whole set* of records, an expansive reading. An *out-of-variance exception* is a lone definition that contradicts a word's coherent core on a load-bearing bank. It is set aside as noise: it does not become a sense and does not shape the core. Two definitions that contradict on a load-bearing bank are two homonyms, not noise: each is its own base word (Principle 5.8).

Status: ruling (F173.2, F248.2, F252 d). The noise of F248.2 is the single input that breaks a coherent core of several definitions. Two definitions that contradict have no core to break, so neither is noise: they are two homonyms [synthesis: the division of the two rules].

Source: F248.2 — "Set aside as noise" (to whether a lone definition that contradicts a word's coherent core on a load-bearing bank becomes its own sense, stays attached as a flagged exception, or is set aside as noise; the question is context). F173.2 — "Ah yes, the point of "everything" was "the whole set". It's an expansive reading, not a limiting one. It's meant to express the idea of including a genuinely comprehensive set for coherence. If a single input completely destroys the coherence model, then that's an out-of-variance exception that breaks coherence and should be handled thus." F252 — "agree on b-f" (to the assistant's readings, context), of which d is: two contradicting definitions are two homonyms, not noise.

**Principle 5.7b (Evidence-free definitions join the core; a part of speech with no evidence still gets one base word).** A definition with no evidence joins the word's core. A part of speech whose definitions have no evidence still gets one base word.

Status: ruling.

Source: F252 — "agree on b-f" (to the assistant's readings, context), of which e is: evidence-free definitions join the word's core, and a part of speech with no evidence still gets one base word. F167 (at least one base word for each part of speech the set includes, Principle 5.2).


### 5.4 Plurality

**Principle 5.8 (Distinct senses stay distinct; plurality is lawful).** When the records of a spelling fall into classes that do not cohere on the load-bearing banks, the result is several base words, and none is averaged into the others. Plurality that survives constraint is lawful and countable; it is not noise.

Status: transported. SSL §5 argues plurality is "regime multiplicity", countable and lawful, and forbids a controller from suppressing it; the lexical use is the writer's.

Source: SSL1:166–172 ("This is not subjectivity; it is two lawful symmetry-breakings of the same conceptual space, each zero-entropy *within its own constraint frame*."); SSL1:148–155 (design law, retained-plurality budget; machine-checked `self_confirming_cannot_certify`, `falsifiability_pivot`); SW §14 (admissibility, "$\sigma_{\mathrm{sem}}(D \mid P \cup \{r\}) > 0$ — the corpus still admits plural lawful readings after promotion"). F167 — "each of the genuinely unique homynyms of each word, then the remaining definitions, one for each genuinely unique and independent meaning".

### 5.5 The output: a concept vector

**Definition 5.9 (Concept vector).** What a base word's records collapse into is not "a definition" but an encoded vector of the concept: a value (+1, −1, 0 or Null) or an unresolved domain on each of the 56 banks, guided by constraint propagation over ground truth and simple deterministic symbolic rules, together with the base word's relative scale position (NUMBER).

Status: ruling.

Source: F167 — "What's left after this isn't *a* definitions, it's an encoded vector of the concept of what the word represents, guided by constraint propagation across a set of ground truth and simple, deterministic, symbolic rules that constructively and destructively interfere with one another in high-dimensional representational space to produce *meaning*." The "platonic ideal": "should have a central, coherent, "platonic ideal" version that encapsulates the *meaning* of the idea over the noise of specific instantiations of it (the "platonic" ideal is more than a cute metaphor, it's a central motivating idea)." The same passage adds: "A different version of the same concept is also the core underlying concept of the "sparse-wiki" project—agreement and disagreement across orthogonal banks as the source of deterministic inference about the "common sense" intended meaning of a concept."

**Definition 5.10 (Completeness of a concept vector).** A concept vector is *complete* when no cell is unresolved. It is *incomplete* otherwise. An incomplete vector keeps its unresolved domains and fabricates no value for them.

Status: [synthesis] (the distinction between decided and unresolved is in CELLS:1–6; the naming is mine).

Source: CELLS:1–6; F167 ("an encoded vector of the concept"); F242.7 (Null is a value, not an incompleteness).

### 5.6 Worked example: *lock*

The statement of the problem is his: 44 records, a few real meanings, at least one per part of speech present, one platonic concept per real meaning. What the thesis predicts is structural.

1. The records of the spelling *lock* are candidate readings (Definition 6.1).
2. Constraints of Part VI narrow each reading's cells independently. Readings of different parts of speech differ on their head classification at once (Principle 4.4).
3. Readings are grouped by coherence on the load-bearing banks (Definition 5.3). *E.g.* [synthesis; illustration, not a count]: a fastening device (noun), the act of fastening (verb), a tress of hair (noun) and a canal chamber (noun) are unlikely to resolve to the same banks on SOMETHING, DO, TOUCH, PART, WHERE, BODY; so they remain separate base words. Many dictionary sub-senses of the fastening device (a bolt, a latch, a lock on a bicycle) resolve to the same load-bearing banks and collapse into one.
4. For each class, the platonic concept vector is the set of load-bearing cells (Definition 5.6) plus whatever other cells the constraints settle.
5. At sentence scale, one of the resulting base words is selected by grammar (Part IV).

The number of base words for *lock* is a *result* of this process, not an input.

---

## Part VI. How values are established

This part states how a bank comes to hold +1, −1, 0 or Null, and what keeps a wrong value out. It is the longest part because the construction is mostly a matter of what may be written into a cell and what may not.

### 6.1 Sources as lenses; what a typed assertion pins

**Definition 6.1 (Reading, typed assertion, pinned degree of freedom).** A *reading* is one candidate definition of a spelling, drawn from a source's record (Part V). A *typed assertion* is a categorical statement a source makes about a reading (a part-of-speech tag, a semantic category, a frame element, a sign on a sensory dimension). A typed assertion *pins* the degrees of freedom of the reading that its type states, and no others.

Status: ruling (for the demand); [synthesis] (for the wording).

Source: F056 — "Explain to me what every source communicates about each word encoded in its repository. What semantic degrees of freedom are pinned by every typed, categorical assertion in them". F017 — "Don't we have like 6 different independent sources of data that encode completely different things from each other, and thus when a word is found in both they can provide robust orthogonal decomposition of uncertainty?" F018 — "Part of speech is TINY. It's just one TINY bit of information that we have available. I had you collect a whole bunch of different sources, I don't know why you LLMs are so obsessed with WordNet, it's kinda shitty, to be honest". F115 — "I'm seeing the output from USAS. A lot of that is subjective. I don't think "furious" has to encode anger AND disgust. [...] NSM keeps pure correctness in representation, not vibes". F233 — USAS contracts "Yes, with FrameNet" (his answer to authoring USAS contracts on prime-aligned categories with FrameNet corroboration; the assistant's question is context). F080 — "I don't think we EVER need the raw gloss text, and if we do it would be for the top 0.001% of uncertain domains. I could resolve 99.8% of TRIAGE decisions without a model, simple definition work should be WAY easier".

**Principle 6.2 (Each source measures its own thing; the same evidence counted twice is not two witnesses).** Independence is established by the lineage of the evidence, not by its surface. Duplicate representations of the same evidence do not strengthen anything.

Status: ruling (for the demand, F116, F171); the machinery is TrialLedger's (asserted; implemented).

Source: F116 — "Check if that's a strong connection, or if it's degenerate/requires deduplication because they're essentially doing the same thing". F171 — "I do NOT want crap in the lexicon. That's why I killed the "clean lexicon"" (his reply to a pasted note, context, about loose source families committing values for *lock*). TLT:92–96 — "Each source measures its own thing. Encodings of the same evidence are not independent corroboration." TLC:13–16 — "Duplicate representations do not establish independent support." `coordinate_admission._domain_key` (TLX:143–151) implements it for domains: two accepted inputs with the same extensional identity are reported *redundant*, not added.

**Example 6.3 (Sally, Sam and Jake: valid inference nothing states).** "If Sally is taller than Sam and Sam is taller than Jake, then Sally is taller than Jake. QED. Nothing in any of those statements speaks to the height relationship between Sally and Jake. Yet the inference is valid as a superposition of two orthogonal/unconnected observations in an enclosed, conditional probability space."

Status: ruling (his example, his reading).

Source: F057. It is his model of how independent typed assertions combine: constructively, to a conclusion that neither makes.

**Definition 6.4 (Three effects a source or rule can have on a cell).** A typed assertion or a rule can *pin* a value (constructive), *eliminate* values (destructive), or act as an *active censor* that forbids any assertion on a bank, leaving it Null.

Status: ruling.

Source: F059 — "Show me how each source we have can constructively and destructively add information for a confident resolution in balanced ternary, or can act as an active censor for possible assignment to leave a bank empty where the definition of the word is definitionally silent (not -/+1, not 0, but empty). Construct a formal map for all of these relations, a rigorous symbolic map of warranted meaning from what the sources encode about the definition of each word".

### 6.2 Positive identity

**Principle 6.5 (A +1 or −1 needs a positive warrant).** A cell is signed because a source's typed assertion or a rule with satisfied guards states that the word's *own* definition has that sign on that bank. A forced obligation counts as a positive warrant for a signed value. An obligation is forced when a value must hold for at least one of a set of readings and only one reading can hold it (the semantic sudoku of Principle 6.9) [synthesis: the wording of the case, from F073]. A signed cell is never the residue of excluding everything else.

Status: ruling.

Source: F251.11 — "Yes, that's a core part of this" (to whether an obligation can count as the positive warrant for a signed value, F204; the question is context). F073 — "but you know that one of the numbers can't fit in the other two squares, so even if the square *techncially* can't be narrowed down further, the fact that one of the numbers can't fit in the other two spaces but HAS to fit SOMEWHERE in those three boxes." F204 — "Did I not already tell you in this conversation that a positive defition can never be assembled through pure exclusion or definition through negatives? I made that extremely clear, before pointing you to the exact sources of information that are explicitly provided for us to produce those positive reads." F184 (quoted in 2.12). F207 — "Encode this properly please. What it takes to encode positive meaning". F066 — "Really, for most words, especially those in the front-loaded part of the zipfian distribution, the encoding should be ROBUST".

**Principle 6.6 (Own meaning, not neighbouring meaning).** A cell records the word's own definitional content, not the content of words that appear in its definition or in its context of use. A feeling-word has FEEL; a word that merely *involves* feeling does not. The sign of a feeling noun is the sign of the feeling.

Status: ruling for the cases below; the general rule is [synthesis].

Source: F057 ("Hatred" as a noun "without value attached" in a clinical sentence, and "I hate you" as "literally the act of assigning a negative sentiment to a person"); F173.1 (option (c) for feeling nouns: "Be *very judicious about this, but yes, choose (c)"); F043 (approved narrow positives: "the target reading's own explicit affective-feeling denotatum warrant FEEL:+1, and its own explicit physical-change-of-place predicate warrant MOVE:+1. Participant, instrument, metaphorical, and unaligned class evidence remain excluded." — the assistant's question; his answer: "Approve both narrow positives (Recommended)"); F208 (his rejection of a build that took a noun's meaning from the head noun of "kind of" and "state of" definitions: "This is NOT what I authorized."). F234 — "No law" (to a mass zero of GOOD on non-feeling nouns).

### 6.3 Informational zeros and their derivation

**Principle 6.7 (A zero is warranted only by definitional orthogonality, and is derived, not defaulted).** A bank is 0 for a word when it is definitionally orthogonal to the word's core meaning. The set of banks that are plausibly valid for a word and the set that are definitionally not valid are separated by propagation of constraints, and the zeros are those of the second set. The rest are not filled with 0 by default.

Status: ruling.

Source: F194 — "There IS a way to fill default zeros that isn't slop. If you were paying attention during the whole homynym part of this build, the part informed by the TrialLedger project and constraint proprogation ideas in that project. The one that classifies all the dimensions that are plausibly sane and potentially valid encodings, and which are definitionally not valid or useful and propogating the correct constraints. For the ones that are completely orthogonal to a valid definition of the word should be zeros. Others should NOT be automatically filled in with zeros." F195 — "the assignment of these confident zeros is the CORE part of this. It's *how* the information theoretic math of the learning theory actually works." F242.7 (Definition 2.3). F193 (context) and F194 (his answer): a plan that zeroed every bank a category template leaves out is rejected: "Your mass-zero rule was a version of this."

**Principle 6.8 (No mass-zero law, no template zero).** A zero is not written for every word in a category because a category template does not mention the bank. It is not written for every noun, or for every word of a part of speech, by a blanket law; such laws are declined.

Status: ruling.

Source: F194 (above); F234 — "No law" (his answer to a law setting GOOD to 0 on "noun readings that are not feeling denotata" for about 155,000 nouns); F193 (context note that a template names slots "that each word fills with its own content", and F194's reply).

Remark [synthesis]. F057: a noun carries no value judgement; F234: no mass law writes that as a zero. The GOOD cell of *dog* is Null by the rule of Principle 2.6b (F243.3, F251.5): the noun's definition is not evaluative, so the cell is not 0, and a sentence can still assign it. A 0 on GOOD would need a derivation specific to what a word denotes.

**Remark [synthesis] — TrialLedger's "absence of a coordinate" and GSE's 0.** TrialLedger represents "this dimension is definitionally not valid for this item" by *absence of the coordinate*: an item's declared scope owns some coordinates and a coordinate no permitted pack owns "is absent" (TLC:324–330; `universes.py`). GSE represents the same notion by a written **0** (F194, F242.7), because every base word is a fixed-width vector over the 56 banks. A reader of TrialLedger must not map "absent" to GSE's Null. TrialLedger's *unnarrowed* and *unresolved scope* ("Unresolved scope grants nothing and is reported as unresolved, not as inapplicable") are the nearest correspondences to GSE's *unresolved*, and TrialLedger has no counterpart for Null.

### 6.4 Joint propagation: semantic sudoku

**Principle 6.9 (Banks constrain one another; propagation is additive and conjunctive).** A decided cell removes alternatives in other cells. Several decided cells remove alternatives *jointly*. A cell that cannot be narrowed by anything about itself can still be determined, because the other places it could be have been excluded.

Status: ruling.

Source: F073 — "Did we not just discuss how there IS cross-bank collapse from primitives? A primitive being encdoed SHOULD preclude some semantic degrees of freedom in other banks, if not completely silence those banks. [...] a non-atomic word has MULTIPLE primitives that can be encoded, and thus constraint propogation that is both addative between the two and *conjunctive* for constraint collapse from BOTH in combination. These are a lot of fancy words, but it's basically semantic sudoku. How do you solve harder sudoku problems? One of the most fun parts of sudoku is when you have, say three squares left in a 3x3 grid, and one of them is COMPLETELY unsolvable...but you know that one of the numbers can't fit in the other two squares, so even if the square *techncially* can't be narrowed down further, the fact that one of the numbers can't fit in the other two spaces but HAS to fit SOMEWHERE in those three boxes." F074 — "More squares, fewer numbers, more sources of information, but the same general idea". F069 — "Symbolic constraint, simple, typed query to the small local LLM, then processing the typed output it provides to promote the cascading resolution of uncertainty to every dimension to close out all the resolvable degrees of freedom we can symolically".

**Principle 6.10 (Bank-compatibility rules).** Some banks combine freely; some are mutually exclusive. The exclusive ones are typed by role: an evaluator cannot be also a descriptor.

Status: ruling.

Source: F067 — "NSM explicitly is meant to encode all of language into a fixed set of orthogonal vectors. Orthogonal can mean uncorrelated, it can mean perfectly *anti*-correlated when you're talking about only some dimensions in a multi-dimensional probelm space. [...] some banks are perfectly combinable together (e.g. "substantives" and "quantifiers"; a "flock" is "many" of the object "bird"), and some are EXPLICITLY mutually exclusive (e.g. "evaluators"--and other non-substantive primes--and "descriptors"--which require objective-nes to describe. You can be "exceptional" (EVAL: <GOOD:+1, BAD:-1>, INTENSIFIER: <VERY:+1>", but you can't be "big good" (your capacity for "good"-ness is evaluated, not described)." F066 — "take the full set of possible banks, remove the ones that have been assigned, remove the banks AND remove the balanced ternary assignments that are impossible (e.g. words with strong encoding of emotive valence are not "0", they are positive or negative. And the inverse), then have the model select from the EXPONENTIALLY limited set of remaining entropic degrees of freedom."

**Principle 6.11 (Tiers of rule).** Rules are of three standings. *Definitional* rules are perfect by definition, and complete in scope: the folding of an antonym onto the sign of its partner. *Reduction* rules are perfect in accuracy where they fire but are not complete in scope, and their correctness is conditional. Below them is a tail of local violations, handled as exceptions.

Status: ruling.

Source: F076 — "This is a tier 1, *reduction* operation. The first is perfect by definition. This one is perfect in *accuracy*, but not complete in *scope*, and its correctness is *conditional*, not definitional or universal". F148 — "So we basically have a hierarchy of (1) "true" rules, (2) conditionally-true rules, and (3) a long tail of local violations, for which "significance weighting" prescribes a rigorous mathematical approach to that." And: "A multi-hop composition rule that is usually good, but violates a "true" rule somewhere is a definable exception to an otherwise valid rule. A way of automating rule-promotion and stability to surprise/local violations. [...] A rule is valid even if its not perfect. Rules have exceptions. "Significance weighting" is my way of "curing" that element of brittleness in classical AI approaches, allowing for *conditionally*-valid rules while also ensuring that "real" rules are genuinely inviolate where they must be."

**Principle 6.12 (A rule is a symbolic rule, never a fit to words).** A wrong assignment is repaired by changing the symbolic rule or by adding a cleanup stage after assignment. It is not repaired by a correction hand-fitted to a word.

Status: ruling.

Source: F124 — "The ruling to fix things should always be a symbolic rule, not hand-fitted/tuned to specific words. If the assignment is wrong, we can either re-do the logic in the assignment, or add in a post-assignment cleanup stage *after*".

### 6.5 Null

**Principle 6.13 (Null is written when asserting would overstate warrant).** Null is the value of a bank for which neither relevance nor irrelevance is warranted, and where any confident statement would be unhelpful, impossible to do properly, or misleading. Null is a decision, taken with a reason. Absent evidence alone does not decide it; but nor does it default to 0.

Status: ruling.

Source: F242.7 (Null row of Definition 2.3). F059 (censor). F140 (decided, not unresolved). TLT:118 — "A genuine zero or orthogonality needs a warrant; not documented is not absence." TLC:3–4 — "silence never narrows".

Remark [synthesis]. TrialLedger's "silence never narrows" means that *absence of evidence* leaves a domain as wide as it was. That is the state GSE calls **unresolved**. GSE's **Null** is something TrialLedger's engine does not have: a decided, informational non-assertion. (A TrialLedger cell is a tuple of surviving values with a derived label, TLC:300–306; it has no value for a decided non-assertion.) The thesis keeps both: an unresolved cell is open, a Null cell is closed.

### 6.6 Constraint propagation, after TrialLedger

TrialLedger is the working example of the constraint propagation he means ("When it comes to constraint propogation, the TrialLedger project is an example of constraint propogation in a working project", F236). The following is TrialLedger's machinery, stated for a GSE cell.

**Definition 6.14 (Domain and closure).** A cell's *domain* is the set of values still legal for it. It starts as every value the bank can take (Principle 2.6d). A premise narrows it only where the premise's typed content states the cell's value. Closure intersects domains until a fixed point. Because intersection is monotone, the fixed point does not depend on the order in which relations are applied, and closure ends within (number of values + 1) passes. An empty domain is a *conflict*, named, with the causes that removed its values; nothing is chosen by vote.

Status: asserted (design; implemented in TrialLedger `coherence.close`; order independence pinned there by tests).

Source: TLC:1–16 (module docstring): "A domain starts as every value a coordinate can take. A premise narrows it only where its typed content states the coordinate's value; silence never narrows." TLC:260–280 (`close` docstring): "Intersection is monotone, so the fixed point does not depend on the order of `relation_ids`; and as each changing pass removes a value, closure ends within (number of values + 1) passes". TLC:13–16: "An empty domain is a named conflict with the causes that removed its values; nothing is selected by agreement or vote."

**Definition 6.15 (Kinds of relation; standing of a result).** A relation is **strict** (entailed by positive premises and explicit definitions), a **default** (assumed until overruled) or a **proposal** (shown separately, never built on). Approval is a separate property and never changes the kind. A conclusion's standing is **known** (a source fact or a strict conclusion from known premises), **interpolated** (a declared default, or a conclusion resting on one) or **proposed** (a candidate to weigh, not a premise). The three levels are computed separately; the weakest premise governs; a deterministic program never promotes a standing; a consumer declares the standings it accepts and a proposal is never accepted.

Status: asserted (design; implemented in TrialLedger `coherence.resolve`, `accepted_value`, `weakest`).

Source: TLC:7–11; TLT:97–102 — "Known is a source fact or a strict conclusion from known premises. Interpolated is a declared default or a conclusion resting on interpolation. Proposed is a candidate to weigh, not a premise. A user's choice remains a user's choice. Approval is not logical strictness, and a deterministic program does not promote status. Every conclusion retains premises, source and rule versions and its weakest support." TLC:402–413 (`accepted_value`): "A proposal is never built on".

**Principle 6.16 (A counterexample demotes a rule to a default and becomes its veto).** A relation with no qualifying counterexample is strict. A relation with a known counterexample is a default, and the counterexample is written as a `forbids` guard that blocks it. An ambiguous relation is a proposal.

Status: asserted (design and implemented in TrialLedger; the relation table there is domain-specific).

Source: TLC:89–97 (comment): "Approved is not strict (add-scoped-reasoning, Decision 8): each of the four excludes a qualifying design [...] so each is a default: its conclusion is interpolated, never known". TLT:105–107 (conflicting defaults are suspended and reported).

Remark [synthesis]. A rule is not thrown away when a counterexample appears; it is kept with a veto on exactly the counterexample's guard. This is the form significance weighting takes in a lexicon (Section 7.6): "A rule is valid even if its not perfect. Rules have exceptions." (F148). TrialLedger designs default suspension on joint conflict, declared defeater strata and user override ("their joint consequences are checked, implicated conflicts suspend them and trigger recomputation", `openspec/changes/add-design-synthesis/design.md:124–127`); its task list records them as not yet integrated (`tasks.md:39`). The code is the authority for what works there and the design for what he meant.

**Principle 6.17 (Applicability and load-bearing are computed by the same code that closes the domain).** Whether a relation applies is returned as a structured explanation from the function the engine uses, so that explanation and engine cannot diverge. Whether an input is load-bearing is measured by marginal retraction, with a closed vocabulary of outcomes.

Status: asserted (implemented in TrialLedger).

Source: TLC:207–226 (`relation_applicability`, "the actual closure guard"); `reasoning_explanations.py:36–54` (`coordinate_effect_code`: withheld, no_consumer, narrowed, guarded, redundant, inactive); TLX:154 (docstring: "Explain actual consumers and marginal retraction; this is not a unique proof or clinical causality.").

**Principle 6.18 (Resolve or abstain, with named reasons).** The output of a resolution is *identified*, *abstained* or *wrong*, reported separately; a missing witness cannot refute a candidate, and an unresolved binding cannot eliminate one.

Status: asserted.

Source: TLT:166–167 ("Identified, abstained and wrong are reported separately."); `design_bounds.py:87–88` ("A missing witness cannot refute a design. An unresolved binding or solver limit cannot eliminate it."); SSL1:49.

### 6.7 IS-A inheritance without spurious additions

**Principle 6.19 (Sub-kinds inherit by propagated rule, and that is the easiest tier).** The definitional content of a kind can reach its sub-kinds. The banks of a sub-kind are "implicitly decided and filled by other sources of information, like other banks". Inheritance is carried by constraint propagation, which is what stops it adding what is spurious.

Status: ruling.

Source: F219 — "one of the core points of this whole "SSL"/"symbolic"/"rule-based" lexicon build is to propogate rules that define how banks are implicitly decided and filled by other sources of information, like other banks. Sub-categories of word meaning are the *easiest* tier, and you've apparently never bothered to even try it once, despite my repeated insistence on it." F220 — "Constraint propogation. If you've been paying attention, TrialLedger's constraint propogation ideas are how we allow sub-kind inheritcance without introducing spurious and incorrect additions". F221 — "We've built in that constraint propogation. THat's what the openspec plan was trying to implement". F041 — his answer, to whether a verified broader class (for example dog → animal) should enter the narrower word's definition automatically: "Only through a reviewed lexical-inheritance rule (recommended)".

**Principle 6.20 (A hub carries what its own definition states; the carry is a default, vetoed by a member's own definition).** The IS-A hierarchy of an external lexicon is used as a *jump-start* and not as gold. A hub is a concept whose own gloss states a prime; that prime is carried to the hub's members as a default (interpolated) value. The zeros that a hub's own definition states are also carried, to every kind under the hub, as defaults ("assumed until overruled", Definition 6.15); a member's own evidence overrules a carried zero as it overrules a carried prime. A member whose own evidence contradicts the carry vetoes it. A hub that would put a prime on members that it does not belong to (for example, a prime on every person because a very general hub covers persons) is struck.

Status: ruling for the principle; [synthesis] for the standing "default, vetoed by member".

Source: F219 — "I've told you repeatedly not to focus on WordNet as if its the gold standard--it's shit and I hate it, I'm only using it to help jump-start a build of my own lexicon". F185 — his reaction to a root table in which "each root is a WordNet concept whose own gloss states a prime, carried by IS-A to every kind below it" (the recorder's note, context): "This is...correct. It did not require some esoteric knowledge of the human soul". F235.1, F236 ("Yes to both"), F237 — his approvals of rows of the table, including striking the rows that "put SOMETHING on every person" (the assistant's recommendation, context). F252 — "agree on b-f" (to the assistant's readings, context), of which b is: hub zeros carry to every kind under the hub. The standing of the carry as a default is that of the approved TrialLedger defaults (F237). F218 — "And there is no clear, unambiguous, and clear extension of the rationale and logical articulation of the reams of NSM content that can speak to this missing coverage with an expressible and defensible explanation?" F216 — "I thought it was obvious, the work done in these books should be extended in ways that are relevant and useful".

Remark [synthesis]. In TrialLedger terms the carry is a **default** relation (its conclusion is *interpolated*, never *known*), and a member's own contradicting assertion is its **forbids** veto. This is why "dog → animal" can be reviewed once and applied widely without making every dog an animal-as-a-whole: the carry is what the hub's own definition states, and nothing the hub merely co-occurs with. TrialLedger's own design line — "Inheritance by class remains interpolated with distance and assumptions" (design.md:386) — says the same, and says it is unbuilt there.

### 6.8 Near-misses and censors

**Definition 6.21 (Near-miss).** A *near-miss* is a non-example that differs from a positive example in one crucial respect, and therefore installs a hard MUST-NOT. In TrialLedger a pair is a near-miss only on known, equal, non-empty values with exactly one differing predicate known in both; "Missing never counts as equal."

Status: asserted (Winston 1970, cited; TrialLedger implementation).

Source: NS:247–255 (historical note 2.6: "The two labels are Winston's two structural-learning operators (1970): *generalize* from a positive example, and *specialize* from a **near-miss** — a non-example differing in one crucial respect, installing a MUST-NOT link."); SSL0:58–60 (negative learning); TrialLedger `nearmiss.py:1–9`.

**Definition 6.22 (Censor).** A *censor* is a learned exception that blocks a default *without retracting the rule*. A population-derived censor is *admissible* iff it is spine-sourced (carved from an observed near-miss, never authored a priori, structurally incapable of confirmation from the engine's own derived output) and it leaves the space plural (σ > 0 after adoption). A censor is `UNVERIFIED` until it is admissible, and "An LLM- or a-priori-authored constraint is an unverified assertion and must not gate."

Status: asserted (the definition and guard); the two admissibility conditions are machine-checked as `self_confirming_cannot_certify` (no axioms) and `falsifiability_pivot` (`[propext, Classical.choice, Quot.sound]`), NS §19.

Source: SSL1:145 (Minsky's censor); NS:631–660 (Definitions 9.1, 9.3, 9.5); NS:1180–1192 (Prop. 14.7); F059 (a source can "act as an active censor for possible assignment to leave a bank empty").

### 6.9 Coherence as the stability of a relation across datasets

**Definition 6.23 (A stable relation between banks).** Many words appear in more than one dataset, and all datasets are English. For such words the relation between two banks can be observed in each dataset independently. A relation that is stable across the tens of thousands of such words, where "stable" means that one bank's value always, or never, goes with another's, is a *candidate rule*. It is admitted as a rule only after it is validated by common sense, domain expertise or symbolic reasoning that explains the relationship.

Status: ruling; the mechanism is borrowed from the `harmonizing` project's Kuramoto-inspired rule imputation, which is not reproduced here.

Source: F101 — "I basically developed a metric for "coherence" between banks. Not "statistical similarity", but dynamic mechanism impute. Like, if one bank, one dimension, has one value vs another value, or if a bank being filled with SOME non-empty value means another is definitionally silent every time, then we can impute a rule--validated by "common sense"/domain expertise/symbolic reasoning--that explains the causal relationship between each and every bank. An empirical demonstration of the rule in *practice*, from which the general rule is derivable and buildable." F108 — "do some coherence math to pull out cross-dataset correlations that are stable. The relations between banks in single words, stable across the tens of thousands of words that exist in multiple datasets." F109 — "The thing that makes this possible is that every word is the same in every data set. It's all English--the same domain for every data set". F112 — "we create correct and coherent rules, and we investigate informational disagreemenf from the core rule!" F114 — "make sure this design document saves out HOW we got these rules through coherence and what/where the rules are/are saved out". F233 — "Yes, with FrameNet": USAS contracts on prime-aligned categories with FrameNet corroboration, to create more two-dataset words.

Remark [synthesis]. Coherence has two uses. Section 5.2's coherence decides whether two *records of one word* are one sense. This section's coherence discovers *rules between banks* across many words. Neither is a statistic with a cut-off (F101: "Not "statistical similarity"").

**Principle 6.24 (A disagreement with a core rule is information, and the rest is the tail).** Where the rules, the hand-built definitions and the sources disagree, the disagreement is localised to a word, a bank and the source or rule that caused it, and it is *information*, not noise. That residual is where a small bounded model may be used.

Status: ruling (the design); a model answer is a candidate that must pass the rules unless a specific reason warrants an exception (F243.1).

Source: F112 (above). F148 — "That informational disagreement is where we get strict "surprise" as a teaching signal, then we can plow it over the full 40-50K lexicon. Disagreements are identified per-word, per-bank, and per-source/rule that caused the disagreement, then resolving THESE disagreements is where the small model work comes into play!" F119 — "Yup, the messy/hard tail is what the small model is FOR". SSL0:58–60 ("The residual is the signal. The gap is informative, not empty.").

**Principle 6.24b (The two-dataset condition gates relations, not values).** The condition that a relation between banks be observed on words stated in two datasets decides which relations may be admitted to narrow cells. It never assigns a value by agreement. Values are decided by elimination, with independence established by lineage.

Status: [synthesis] of F233, F108 and the TrialLedger doctrine. His answer to the condition was "Not sure what this condition is, but I think you should be able to figure it out, no?" (F243.11).

Source: F233 (USAS and FrameNet contracts to create more two-dataset words). F108 — "cross-dataset correlations that are stable. The relations between banks in single words". TLT:93–95 — "Agreement alone does not assign a value; supported constraints eliminate alternatives." TrialLedger `design.md:131–134`. F243.11.

### 6.10 What writes each value: a summary

Remark [synthesis]. The table collects Part VI. It is the writer's.

| Value or status | Warranted by | Never by |
|---|---|---|
| **+1 / −1** | a positive typed assertion about the word's own definition; a hand-defined prime profile; a reviewed hub carry (default, interpolated); a rule whose guards hold; a forced obligation (F251.11) | the absence of anything else (F184, F204); neighbouring words' content; a mass law |
| **0** | definitional orthogonality derived by a scoped rule, a hand-defined prime profile, or a censor declared as orthogonal; its warrant recorded | a template listing slots the word was not shown to fill (F193–F194); a mass law over a part of speech (F234); the bare absence of evidence (TLT:118) |
| **Null** | an admissible censor, or a recorded decision that asserting would overstate warrant (F242.7, F059); GOOD on a noun whose definition is not evaluative (Principle 2.6b) | the bare absence of evidence (that is *unresolved*) |
| **unresolved** | no admitted constraint has narrowed the cell | — (a status, not a value) |
| **conflict** | two admitted constraints leave no legal value; the causes are named | a vote |

---

## Part VII. The information theory

Parts II–VI say what the construction does. This part says what supports the construction, how much of it is inferred for free and how much must be told, and what protects it from becoming a statistic. It rests on five papers of his: *Specification Complexity* (SC), *Semantic Specification Learning* (SSL), *Significance Weighting* (SW), *Negative Specification* (NS) and *Exact Specification Learning* (ESL). Each result is given with its status and with the domain it was proved or measured on. Part 0.4 lists the cautions that apply throughout.

### 7.1 Specification complexity σ

**Definition 7.1 (Mutation system, kill, specification complete).** A *mutation system* has input type D, output type R, a semantic function and a mutation operator μ that gives each program P a finite set Mut_μ(P) of variants. A test *kills* a mutant if their outputs differ on the test's input. A suite achieves *specification completeness* (SC = 1) for P under μ if it kills every non-equivalent mutant.

Status: definition (SC).

Source: SC:144–154.

**Definition 7.2 (Specification complexity).** σ(P, μ) = min{ |T| : T achieves SC = 1 for P under μ }.

Status: definition (SC).

Source: SC:156–159. SC:67–79 — "The central quantity of this paper is the *specification complexity* $\sigma(P, \mu)$: the minimum number of tests required to achieve complete specification of a program $P$ under a mutation policy $\mu$. Unlike the mutation score, which is a property of a test suite, $\sigma(P, \mu)$ is a property of the program itself."

**A surviving mutant is a degree of freedom.** "A surviving mutant is, in precise terms, a *behavioral degree of freedom* that the program's structure leaves unconstrained. The set of all surviving mutants is therefore a map of exactly those dimensions along which the program's behavior is unspecified." (SC:58–65.)

**Table 7.3 (Results used, with status and Lean name).** Source: SC (lines in the table). All are about programs over finite domains with faithful oracles (SC:785–795: "this transfer is exact for finite-domain programs with faithful oracles. Whether it extends to broader settings is an open question").

| Result | Statement (short) | Status; Lean name | Source |
|---|---|---|---|
| Finiteness | σ(P, μ) ≤ number of non-equivalent mutants | proved; `T5_1_spec_complexity_finite` | SC:180–185 |
| Representation independence | σ is a property of the computation up to the mutation structure | proved; `T5_2_representation_bound` | SC:187–196 |
| Independence from Kolmogorov complexity | describing and specifying are different quantities | proved; `T5_3_conditional_refactor` | SC:198–212 |
| σ is a teaching dimension | σ(P, μ) = teaching dimension of P's equivalence class in the concept space induced by μ | proved; `T5_17_teaching_dimension_lower_bound`, `…_upper_bound` | SC:331–343 |
| Entropy monotonicity | H_i = log₂\|S_i\| is non-increasing; H₀ = log₂ n, H_n = 0 | proved; `entropy_monotonicity`, `entropy_properties` | SC:495–500 |
| Information per test | each greedy test adds ≥ log₂(σ/(σ−1)) bits; total log₂ n | proved; `greedy_information_content`, `total_information_content` | SC:502–512 |
| Redundancy = zero information gain | a test is redundant iff it kills no survivor the suite has not already killed; greedy redundancy ratio is 0 | proved; `redundantIffZeroInformation`, `greedy_redundancy_ratio_zero`, `redundancy_ratio_limit_eq_one` | SC:547–557 |
| Exponential decay | \|S_i\| ≤ \|S₀\|(1 − 1/σ)^i | proved; `exponential_decay_of_survivors` | SC:405–416 |
| Bulk-to-tail transition | there is i* before which every kill increment is ≥ 2 | proved; `phase_transition`, `transition_step_properties` | SC:427–442 |
| Composition gap | σ(A∘B) ≤ σ(A) + σ(B) + γ(A,B), γ ≥ 0; γ = 0 if independent; γ ≤ number of interface mutants | proved; `compositionGap`, `gammaNonneg`, `gammaZeroIfIndependent`, `gammaLeInterfaceMutantsCard` | SC:601–622 |
| Symmetry determines regime | large mutation symmetry ⇒ polynomial σ; small ⇒ exponential | proved; `T6_15_symmetry_determines_regime` | SC:666–687 |
| Greedy is an exact learner | greedy mutation testing is an Angluin exact learner | proved; `T6_6_greedy_is_exact_learner` | SC:701–713 |

Candid limits stated by the paper: σ depends on μ and "no analogous robustness theorem exists for mutation policies" (SC:286–295); "What we do *not* provide is a canonical choice of μ" (SC:317–324); the decomposition prediction (below) has "evaluation [...] ongoing" (SC:833–850).

### 7.2 The homology to the lexicon

**Principle 7.4 (Specification complexity carried to meaning).** The proved homology of SSL translates the nouns of σ from programs to meaning and claims the theorems still hold. SSL says of this: "The homology is *argued*, not re-proved in conceptual space." (SSL1:273.)

Status: transported.

Source: SSL1:57–58, 186–197 (the homology table), 271–273 (what is proved against what is asserted). SSL0:30–32, 44–46 ("Testing is teaching. The minimum tests to specify a program equal the minimum examples to teach which program it is.").

**Table 7.5 (The noun-translation applied to a base word) [synthesis].** Source: the left column is SSL1:186–197 and SC:156–159, 331–343, 547–557, 601–622; the right column is the writer's. The left column is SC and SSL1:189–197. The right column is the writer's reading for a base word in the lexicon, and is not a measured or proved correspondence.

| Specification complexity (SC) | The lexicon |
|---|---|
| program identity | a base word's concept vector (Definition 5.9) |
| surviving mutant (unpinned behavioral degree of freedom) | an alternative value still legal for a cell |
| a test that kills a mutant | a constraint that removes alternatives: a typed source assertion, a rule application, a grammatical constraint |
| σ = fewest tests to SC = 1 | the fewest constraints that leave every cell decided |
| σ = teaching dimension | the minimum set of facts a teacher must state to make the vector the only one consistent with them |
| the mutation policy μ | the basis: the 56 banks and their legal values (Part II) |
| a redundant test (zero information gain) | a source assertion that removes nothing the others have not removed ("redundant", Principle 6.17; duplicate evidence, Principle 6.2) |
| composition gap γ | the interface cost of rules that couple banks (7.3) |

Remark [synthesis]. The row for μ matters. SC says σ is parameterised by μ and that "the choice of μ determines what "specification" means" (SC:307–315). In the lexicon the corresponding choice is the basis. That is the formal content of his statement that the lexicon is consistent rather than accurate: "WHAT it computes is something we determine ourselves. These primes are only "correct" because they map to our intuitive understanding of the meaning of language." (F144.) A different basis would give a different σ and the same structural theory.

### 7.3 Why zeros are worth recording, and what entropy cannot tell

**Proposition 7.6 (The code's accounting of a decided cell).** Under the independence assumption of Proposition 2.16, deciding a cell closes log₂(legal states) bits in the code's `H`, whatever value it is decided to. A decided 0 is an informational zero (Principle 2.10c); a Null cell asserts nothing and is not counted as an elimination.

Status: asserted [synthesis] (arithmetic from the definition `H = Σ log₂(legal states)`; CELLS:65–66).

Source: CELLS:65–66; SC:495–512 (the theorem forms: H_i = log₂|S_i|, total information log₂ n); F058 — "Closing dimensions isn't a small efficiency, it's *astronomically* entropically suprieor".

The accounting is the code's. It is compatible with the *second half* of Principle 2.12 because a decided 0 is an informational zero (F242.2, Principle 2.10c). It is also how F058's "uncertainty is exponential with each open degree of freedom" appears: the joint configuration count is the product of domain sizes, and a decided cell divides that product.

**Proposition 7.7 (Entropy is necessary for a definition, and not sufficient).** H = 0 says that every cell is decided. It does not say that the word has been *defined*. A vector decided entirely to 0 and Null has H = 0 in the code's accounting and has no positive identity.

Status: [synthesis].

Source: F242.1 (first half); F184; F204; NS Prop. 2.2 and Cor. 2.3 (an adequacy certificate over one sign is half of a two-sign teaching set).

Remark [synthesis]. Principle 2.12's two halves are two different requirements. H counts a cell as closed once it is decided, whatever the value; a decided 0 is an informational zero (Principle 2.10c), and a Null cell asserts nothing. The first half is *not* measured by H; it is a separate requirement (positive identity, Principle 6.5) that H = 0 cannot satisfy by itself. The first half of F242.1 is not information theory (F184: "This isn't  information theory. It's basic object permanence."). NS puts the same point in a code setting: "Teaching dimension over both labels additionally admits evidence of the form "no admissible concept labels $(x,y)$ positive", i.e. a bound on the concept *from above*" (NS:206–208) — the negative sign — and it is a *non-redundant* half, "not derivable from the positive one" (NS Cor. 5.3, transported).

### 7.4 Products and sums: orthogonal banks add; coupling costs

**Principle 7.8 (Independent dimensions add; entangled ones multiply).** The specification effort of independent dimensions is the sum of the parts; of entangled dimensions it is the product. Extracting independent concerns from a function with σ = k₁·k₂ into two with σ = k₁ and σ = k₂ should reduce the effort from O(k₁k₂ ln n) to O((k₁+k₂) ln n).

Status: the composition-gap theorem is proved (Table 7.3). The product/sum *prediction* for real decompositions is "ongoing" by the paper's own words (SC:833–850). SSL1:92 ("entangled sub-frames cost Θ(∏ nᵢ) constraints; independent (orthogonal) sub-frames cost Θ(∑ nᵢ)") is transported.

Source: SC:444–456; SC:824–826 ("the decomposition theory predicts that extracting independent concerns from a function with $\sigma = k_1 \cdot k_2$ into two functions with $\sigma = k_1$ and $\sigma = k_2$ should reduce the total specification effort from $O(k_1 k_2 \ln n)$ to $O((k_1 + k_2) \ln n)$."); SSL1:92.

Remark [synthesis]. The banks are orthogonal by construction (Principle 2.11), so a bank-by-bank specification is additive. Every rule between banks is an *interface* between components, and Theorem 3.16 bounds its cost: γ ≤ |interface mutants|. The thesis therefore has a reason for his preference of few, typed, reviewed relations between banks ("sub-atomic" rules, F088) over many loosely warranted ones: each relation can only add to γ, and the cost is bounded by the number of interfaces. The sudoku of Principle 6.9 is the same fact seen from the other side: coupling *saves* effort when it is true, because a decided cell then decides others. A true rule saves effort; an untrue one costs an error.

### 7.5 Semantic Specification Learning

**Definition 7.9 (Conceptual degree of freedom; conceptual entropy; σ_sem).** For a text T, GSE enumerates a neighbourhood N(T) of candidate readings. A *conceptual degree of freedom* is a reading the naive read leaves consistent. *Conceptual entropy* is H(N) = log₂|surviving candidate readings|. The *semantic teaching dimension* σ_sem(m) of a meaning m is the minimum size of a set S of context-constraints such that the readings consistent with S are exactly {m}; σ_sem(T) is the maximum over the meanings in N(T).

Status: definition (SSL); σ_sem's well-posedness (finiteness of N(T), invariance under paraphrase, sound-and-complete enumeration) is proved: `neighborhood_finite`, `sigma_sem_paraphrase_invariant`, `enumeration_sound_complete`; GSE's operators generate the paraphrase group: `gse_enumeration_complete`, `gse_paraphrase_complete` (axiom-clean, Lean/Mathlib v4.28; SSL1:273).

Source: SSL1:78–84, 273.

**Principle 7.10 (Understanding is the monotone descent of H under constraint).** Understanding is the resolution of conceptual degrees of freedom under constraint; surprise is the divergence between the naive and the context-constrained resolution; and the persisted shape of surprise across sub-readings is learning.

Status: ruling (his locked thesis).

Source: SSL1:44 (the locked thesis, verbatim).

**Proposition 7.11 (The Semantic Completeness Equation).** Teaching N facts per epoch and structural amplification C(H) resolve readings at the rate

dH/dt = −Σ_{v ∈ taught(t)} ( 1 + κ(v | S_t) ),   H(0) = H₀,

where κ(v | S) = |cover(v) \ cover(S)| is the marginal coverage of the taught fact v: how many still-unresolved readings its lineage discriminates. κ is a hub score (genealogy PageRank over the IS-A graph in SSL). For the lexicon κ is computed over both the IS-A genealogy and the relations between banks (F243.13, Principle 7.12b). Since the coverage function f(S) = |∪ cover(v)| is monotone submodular, κ is antitone and greedy max-κ ("hubs first") is (1 − 1/e)-optimal. In the bulk (correlated readings) C(H) = λH and H decays exponentially; in the tail (independent readings) C(H) → 0 and dH/dt = −N, linearly. From H₀ the map is Completeness(t) = 1 − H(t)/H₀, structural leverage L(D) = (∫C dt)/H₀ (resolved for free) and I_solve(D) = H₀ − ∫C dt (what must still be told).

Status: proved over a *static* coverage structure: `coverage_submodular`, `marginal_antitone`, `greedy_coverage_bound`, `resolution_bulk_bounded` (2·H* ≤ M), `resolution_greedy_decay` (axiom-clean, v4.28). Transported to the lexicon.

Source: SSL1:61, 96–110; SSL4 Parts 2–3 (SSL4:128–185 as extracted).

**Measured (SemCor word-sense disambiguation; not the 56-bank lexicon).**

| Quantity | Value | Measured on |
|---|---|---|
| L₀, the static structural prior | 43% of polysemous readings resolved by discrete IS-A structure, no teacher, zero over-certification floor | held-out SemCor WSD (SSL4:116–119, SSL1:109) |
| L(NLP), structural leverage | 0.528 ± 0.106 (≈ 53% resolved for free) | 1,857 held-out NLP-WSD tokens, N = 15 facts/epoch, H₀ = 3,793 bits, 8 reveal-orders (SSL1:110) |
| I_solve(NLP) | 876 ± 197 facts | same |
| Bulk amplification C | 2.44 ± 0.99 early → 0.03 ± 0.01 late; transition present in 8/8 orders | same |
| Knee H* | ≈ 3% of the greedy curriculum, ≈ 91% of H₀ resolved there, ≈ 28× bulk→tail drop, scale-stable over a 4× pool | SSL1:110 (`sigma_sem_knee.py`) |
| Mechanism of the knee | submodular saturation of dense overlapping coverage, **not** a scale-free hub hierarchy: hub scores are near-uniform (Gini 0.11, 0.08 at scale) | same |
| Enumeration fidelity | gold reading present in N(T): 100% of 7,494 gold content tokens; false-SC = 1 rate 0 under three ported guards; MFS-matching 73.3% with certified abstention | held-out SemCor (SSL1:277) |

Remark [synthesis]. These numbers are not statements about the 56-bank lexicon. SW §13 and §16.1a show that on a *sparse* graph the knee lands 3–12× later with a 3.5–8× softer drop: "Citing SSL's constants here would have been wrong by an order of magnitude in every field" (SW:500–501). The 73.3% MFS result is a *baseline matched with abstention*, not the design: the design's frequency pick comes only after propagation, among the legal senses, and is flagged (F197; Principle 4.6). What transfers is the *structure* of the result: there is a bulk resolved by structure and a tail that must be told, and the boundary between them is measurable.

**Principle 7.12 (Hubs first; no model hub-teaching).** Highest-reach hubs are determined first because greedy max-κ is the optimal order over a static structure. This is a statement about *order*. A model does not teach hub values: the model hub-teaching is deleted. A model's answer at a hub, if one is used at all, is a candidate under Principle 1.6.

Status: ruling for the hub order (SSL1:103); the deletion of model hub-teaching is his (F235.2).

Source: SSL1:103. F235.2 — "Dear God yes" (to whether to delete the model hub teaching, `teaching.py` and batch-001; the question is context). F235.1 — "The whole reason for this lexicon rebuild was that the original lexicon laundered LLM slop into the banks, so don't do that again". F148 — "the model calls should be left for ONLY the long tail". F243.1. F233 (USAS and FrameNet contracts).

**Principle 7.12b (The graph over which κ is computed).** κ for the lexicon is computed over both the IS-A genealogy and the relations between banks.

Status: ruling.

Source: F243.13 — "Both" (to whether κ is computed over the IS-A genealogy only, or the genealogy plus the relations between banks; the question is context). SSL1:103 (κ as genealogy PageRank over the IS-A graph); F148 (the rules between banks).

**Principle 7.13 (The three regions and who resolves each).** Within the closed artifact there are three kinds of unknown. *Known-knowns* are resolved by structure for free. *Known-unknowns* (I_solve) must be taught. *Unknown-knowns* are things the system knows without knowing it knows; a violated expectation is information, the surprise signal.

Status: asserted (SSL names the three regimes; SSL's equation prices two; SW §§11–12 supply the third term).

Source: SSL1:65; SW:318–381 (§11 "the self-teaching completeness equation": dH/dt = −(N_ext + N_ind(H) + C(H)); §12 "I_solve = I_ind + I_ext"; L_ind = I_ind / I_solve). SW's own honest note: reading "unknown-knowns" as cross-story latent structure "is THIS document's move, not SSL's claim" (SW:346–349).

### 7.6 Significance weighting

Significance weighting is, in his words, "my contribution to classical AI--Winston's Genesis, actually" (F148). It lets Regenesis tell "a *profound* multi-hop reading from an *elaborate coincidence*" (SW:4) and, in doing so, turns *exceptions to rules* into something a rule-based system can hold without brittleness or mess.

**Definition 7.14 (κ as the discount).** The significance of a chain is its improbability by coincidence *given how much the rule graph could have branched*. The measured discount is not a raw branching factor but κ, marginal coverage: a deep chain that collapses a cluster of readings (high κ, bulk) is worth proposing as a rule; a deep chain of independent hops (low κ, tail) is not, and abstains or goes to I_solve.

Status: asserted/measured on Regenesis rule graphs (not the lexicon).

Source: SW:33–118 (§§1–5); SW:103–118 (§5 "weight by κ, not by raw bᴺ").

**Proposition 7.15 (Promotion changes the structure κ is read from; submodularity fails at bridges).** Adding a rule adds an edge to the graph κ is read from; a bridge between previously disjoint clusters has the largest κ jump and is also a *complementarity*: diminishing returns fails. Monotonicity survives and submodularity holds within a connected component. The correct tractability object is bounded supermodular degree d; the greedy guarantee degrades in d and recovers (1−1/e) at d = 0.

Status: the bridge counterexample is constructive and *measured* on six real Regenesis pulls (d ≤ 14–25; 15–26 weakly connected components; Macbeth witness κ(give | ∅): 2 → 3). `bridge_curvature_bound` is **proved** in Lean (closed 2026-08-24, `sorries_remaining: 0`, `#print axioms` audited 2026-08-26 on `[propext, Classical.choice, Quot.sound]`), recorded in NS §14.6 and §19. `coverage_monotone_under_promotion` and `promotion_not_submodular` are asserted Lean targets in SW §15.

Source: SW:383–448 (§13); SW:608–651 (§16.1a); NS:1147–1178 (Theorem 14.4, Corollary 14.5, Definition 14.6); NS §19 (lines 1549–1600).

**Principle 7.16 (The self-confirmation guard is a well-definedness condition).** A rule is promoted only if (i) its confirmation is spine-sourced, from the stated input and not from the engine's own derivations, and (ii) σ_sem remains positive: the space still admits plural lawful readings. Without (i) the self-teaching quantity N_ind (and I_ind) is *undefined*, not merely unsafe: a rule confirmed by the engine's own derivations reduces H by construction while carrying no information, and L_ind → 1 vacuously.

Status: proved: `self_confirming_cannot_certify` (no axioms), `falsifiability_pivot` (mutual information > 0 ⇔ the answer channel is non-degenerate) (NS §19).

Source: SW:450–484 (§14); SSL1:148–155; NS:1180–1192 (Prop. 14.7).

**Principle 7.17 (What significance weighting is for in the lexicon).** The lexicon has rules of three standings (Principle 6.11). Significance weighting is the machinery for the third: a rule that is "usually good, but violates a 'true' rule somewhere" is a definable exception to an otherwise valid rule; its exception is an attached, retractable record, confirmed from the input and never from the builder's own output; its promotion is paced by κ; and it keeps working outside its exception.

Status: ruling (his design); the mechanics are the transported SW machinery.

Source: F148 (quoted in Principle 6.11). F187 — "the "significance weighting" paper I've had you read over and over [...] is *precisely* a paper that articulated the exact idea, and how a pile of unconnected one-off assertions does *not* lead to full understanding". F235.4 (messy against brittle). SW:799–800 (the honest risk: "this layer may be correct and not yet binding, because the spine — not the reasoning layer — has been the bottleneck every previous time").

### 7.7 Negative specification

**Definition 7.18 (Two signs; three regions).** A specification has a positive sign (what is the case) and a negative sign (what is not). The degrees of freedom of a function split into DOF⁺ (pinned by positive intent), DOF⁻ (pinned by the negative fence, "no correct implementation produces (x,y)") and DOF⁰, the mechanical residual on which no intent of either sign has a claim.

Status: definition (NS).

Source: NS:333–349 (Def. 4.1).

**Proposition 7.19 (The negative sign is non-redundant).** There exist constructs with the same positive behaviour and different negative behaviour, so the negative sign cannot be derived from the positive one.

Status: transported (NS §5, argued from cited priors; the May/Must-testing preorders, De Nicola–Hennessy 1984, are incomparable).

Source: NS:368–392 (Thm 5.2, Cor. 5.3, Rem. 5.3b); NS §19, lines 1549–1600 (status ledger).

**Proposition 7.20 (The automation boundary).** Specification of DOF⁰ is computable without an oracle. The specification of the two-sign teaching set is not, because σ = teaching dimension is *defined* by a teacher who knows the target: "Absent a teacher there is no target concept, hence no dimension — the quantity is undefined, not zero."

Status: transported (NS Theorem 6.2; no Lean name).

Source: NS:430–447.

**Definition 7.21 (Verdict vocabulary for censors).** A censor is `UNVERIFIED` until spine-sourced and passing; "An LLM- or a-priori-authored constraint is an unverified assertion and must not gate. Negative results occupy their own reporting channel and are never folded into the kill count".

Status: definition (NS).

Source: NS:658–666 (Def. 9.5).

Remark [synthesis]. Four consequences for the lexicon follow, each from the cited text and none from a source on the lexicon itself. (1) F195 sends the reader to this paper for why the zeros are "the CORE part of this": the zeros are the negative sign of the lexicon's teaching set. (2) The two halves of F242.1 line up with the two signs: positive identity with DOF⁺ and confident zeros with DOF⁻ (F195 sends the reader to this paper for the zeros); a Null cell asserts nothing and is in neither; and the negative sign does not replace the positive (Proposition 7.19). (3) The teaching set itself, in the lexicon, is what is *told*: the hand-defined primes and the reviewed rules (F088, F095, F148). Everything below it is mechanical (Proposition 7.20). That is a precise sense of F083's "Words that are axiomatic are harder, because they're meant to be *defined*, not imputed." (4) A model-authored constraint "must not gate" (Definition 7.21), which is the theory-level counterpart of F180 (an addition without a rule or a direct source warrant "gets tossed").

### 7.8 Exact specification learning and the tail

**Definition 7.22 (Ruler and reward are one object).** Because σ is *computed* by a theorem-checked engine rather than read from a hand-authored key, the distance of an agent from the provable optimum is at once a benchmark (read forward) and a training reward (descended backward).

Status: transported (NS Thm 13.3 from ESL). NS:1051–1052 records ESL's own status: "forward pass demonstrated on a running prototype 2026-07-17; backward pass designed, not run".

Source: ESL:35–36 ("The promise is that the ruler and the reward are the same object."), ESL:60–63, NS:1044–1110.

**Principle 7.23 (Agency is the bug; the model is a pure function from residual to candidate).** Where a learner is used, it is "a schema-constrained, injection-proof tail whose reward is a theorem, never a learned reward model": the *architecture* is the deterministic σ-engine, and the learner is invoked at exactly one branch.

Status: transported.

Source: NS:1079–1090 (Def. 13.4, quoting ESL §4.1).

Remark [synthesis]. This is the theory-level statement of the placement F078, F119 and F148 give a small model: typed in, typed out, only on the residual that propagation leaves. F243.1 gives the standing of its answer: a candidate that may enter but must pass the rules, unless there is a specific reason that warrants an exception to a rule; the symbolic engine admits or rejects it, and the model does not write the value. It also gives the tail model a measurable competence: the gap between what it adds and what the engine alone resolves (ESL:105–107 "coverage gap" and "efficiency gap").

### 7.9 Status ledger

| Claim | Status | Scope of the evidence |
|---|---|---|
| σ = teaching dimension; representation independence; redundancy = zero information gain; composition gap; bulk-to-tail | proved (Lean) | programs, finite domains, faithful oracles |
| Coverage submodular; κ antitone; greedy (1−1/e); bulk bounded; greedy decay | proved (Lean) | a static ground structure |
| `self_confirming_cannot_certify`, `falsifiability_pivot` | proved (Lean) | general |
| `bridge_curvature_bound` | proved (Lean; closed 2026-08-24, audited 2026-08-26) | bounded supermodular degree |
| `gse_enumeration_complete`, `gse_paraphrase_complete` | proved (Lean) | an abstract model of GSE's operators; three code-checkable compiler properties remain |
| Transport of σ, the homology and the completeness equation to meaning | transported (argued) | SSL §9.1: "argued, not re-proved" |
| Negative-sign non-redundancy; automation boundary; ruler = reward | transported | NS §19 |
| L₀ = 43%; L(NLP) = 0.528; ~3% knee; 28×; MFS 73.3%; 100% recall | measured | SemCor WSD, dense IS-A graph |
| Knee 0.10–0.38, bulk 47–71%, d ≤ 14–25 | measured | six Regenesis rule graphs (sparse) |
| The application of any of these to the 56-bank lexicon | asserted | none measured |

---

## Part VIII. What GSE is not

Each item here appears in his own earlier documents or in builds made under his direction. None is part of GSE. They are listed so that a reader of the older papers does not rebuild them.

| # | Not part of GSE | Where it appears | Why | Source |
|---|---|---|---|---|
| S1 | A **cosine / vector-similarity resolver**; "all semantics via vector similarity"; word similarity read as a score (`ran`/`run` "sim 1.0"; `happy`/`sad` "cosine ≈ 0 (unrelated)" as the problem to fix) | `geometric_frame_semantics_*_v2.md`; `GFS_IMPLEMENTATION_SPEC_v3.md:145–151, 238–240`; `GSE_vs_LLMs_Brief.md:97`; `sentence_architecture.md:52` | Meaning is discrete structure resolved by exact sign-match and constraint propagation; the cosine is at most a guarded secondary re-ranker. The idea dump's "1.0" says only that the word lens is blind to inflection. | AG ("**No cosine resolver.**"); SSL1:110 ("Discrete IS-A only, no cosine"); Principle 1.5; Principle 3.3 |
| S2 | **Weighted majority vote**; admitting a value because several sources agree (the "June rule": two independent source families agree and none disagrees) | the Nov 2026 build, reported in the note at F171 (context) | Agreement alone does not assign a value; supported constraints eliminate alternatives. His reaction to loose sources committing values (F171): "I do NOT want crap in the lexicon. That's why I killed the "clean lexicon"". | F171; F225; TLT:92–96; Principle 5.4 |
| S3 | An **LLM translation layer**: a model generating decompositions of all 72 primitives and external sources used only to flag disagreement | `sentence_architecture.md:84–117` (an assistant's status report in the file); the pre-rebuild lexicon | F235.1: "The whole reason for this lexicon rebuild was that the original lexicon laundered LLM slop into the banks, so don't do that again". Model-written values at scale are not a warrant; an addition needs a rule or a direct source warrant (F180). | F235.1; F176–F180; F175; Principle 1.6 |
| S4 | A **frequency "main sense"**, a single monotonic sense per word by corpus frequency | the idea of a first-sense default (MFS-matching in SSL1:277 is a baseline matched with abstention, not a design) | A usage prior orders what to check first and never admits a sense that propagation removed; only after propagation may it pick among the legal senses, flagged for audit | F197; F242.4; F254; Principle 4.6 |
| S5 | The **surface-spelling lexicon unit** (a lemma string with attached records) and counts of such entries (16,004; 15,975; 18,622; 67,173 lemma strings) | `GSE_vs_LLMs_Brief.md:22, 201`; `pronouns_numbers.md:18`; the release ledger of `07_GSE_LEXICON_NSM_WORKING_DRAFT.md:223` | The unit is the base word; spellings relate to base words | F239; F238; F242.3; Definition 3.1 |
| S6 | **Model-taught hub values**: a bounded model answering the hubs, stored as teaching premises | `teaching.py` and batch-001 | Model hub-teaching is deleted | F235.2 ("Dear God yes") |
| S7 | The **old GSE paper skeleton**, `GSE_PAPER_EXPERIMENTS/GSE_PAPER_SKELETON.md` | `sentence_architecture.md:168` (the instruction to update `GSE_PAPER_SKELETON.md`) | "old paper skeleton--yes, it's superseeded. Hence the "old" part" | F242.6 |
| S7b | The rest of `GSE_PAPER_EXPERIMENTS/*` and the folder's older papers (`geometric_frame_semantics_*_v2.md`, `GFS_IMPLEMENTATION_SPEC_v3.md`, `GSE_V2.md`, `GSE_Novel_Contributions.md`, `GSE_HDC_architecture.md`, `GSE_vs_LLMs_Brief.md`, `numerical_semantics_theory.md`, `pronouns_numbers.md`, `complex_sentence_architecture.md`) | the folder `Core Documents/GSE` | "Those papers are the OLD shit you've fucked up, it doesn't even include the constraint propagation/TrialLedger/SSL/specification complexity projects/theses that are core to this rebuild" | F239 |
| S8 | `docs/THEORY.md` of the GSE repository | the repository | "known-invalid — do not use it as a source" | AG |
| S9 | **Numeric magnitudes for intensity**: "1.5" and "10" for *very*; 11-position scales from −5 to +5; HIER counts such as `HIER_PLUS:3` | `sentence_architecture.md:24–33`; `pronouns_numbers.md:149–163` | Intensity is a *relative position* held by NUMBER; the idea dump itself asks for a decomposition "without relying on arbitrary multipliers"; counts such as `HIER_PLUS:2` are illegal lexical states | F096–F098; F125–F126; SA:12; BC |
| S10 | **Mass zeros**: zeroing every bank a category template leaves out; a blanket zero of GOOD on non-feeling nouns | the plan reported at F193; the law proposed at F234 | Zeros come only from definitional orthogonality, derived and scoped; "Others should NOT be automatically filled in with zeros" | F194; F234; Principle 6.8 |
| S11 | **WordNet as gold** | many of the earlier builds | "it's shit and I hate it, I'm only using it to help jump-start a build of my own lexicon" | F018; F019; F219; Principle 6.20 |
| S12 | **Statistical thresholds** standing for coherence or admission | the Nov 2026 build (F225) | "a statistical threshold I SPECIFICALLY banned you from using" | F225; Principle 1.5 |
| S13 | **Silence as zero**: "the empty banks ARE the signal" read as Null | `HDC_Holographic_Answer_Space.md:§8.2`; OTP2:1736–1742 ("Silence is informative") | In GSE silent is empty is Null, and is not 0 | F242.2; Principle 2.4 |
| S14 | **0 as "primitive ABSENT"**, "applies, but absent" | `GFS_IMPLEMENTATION_SPEC_v3.md:252–254`; the gloss of F118 at F156 (context) | 0 is "definitionally NOT relevant", an informational zero | F242.7; Definition 2.3 |
| S15 | **Word-specific hand-fits** and the head-noun-only meaning builder ("the first noun in a definition") | the Nov 2026 builds | "The ruling to fix things should always be a symbolic rule"; "This is NOT what I authorized" | F124; F208 |
| S16 | A **continuous quantisation threshold** for ternary values (`\|v\| < threshold → 0`) | `HDC_Holographic_Answer_Space.md:§3.4` (an ARC-solver design) | The lexicon's cells are warranted by constraints, not quantised from continuous scores | Principle 1.5 |
| S17 | **Composition by dot product / bind / bundle** details of the idea dump | `sentence_architecture.md:150, 164`; `GSE_HDC_architecture.md:15–21, 140–160`; `complex_sentence_architecture.md:149–150` | The runtime composes by bundling (`encoder.py:565–578`), not by dot product or bind. Composition is part of the thesis (F243.8); which operation is correct is not his ruling | F243.8; Principle 4.1b |
| S18 | The **release ledger** of the sparse lexicon as an account of the thesis | `07_GSE_LEXICON_NSM_WORKING_DRAFT.md` (AI register; its own note: "Corpus replay establishes reproducibility and consistency", line 705) | It is a results ledger over the old unit; it states no thesis of his | F239; Part 0.4 |

---

## Part IX. What a rebuild from scratch must satisfy

A rebuild is a program that, given the sources named in Part VI, produces the lexicon of Parts II–III by the process of Parts IV–VI. The requirements below are consequences of the theory. Each is traced to the Parts and F-numbers that give rise to it. They are requirements on a build, not a design for one.

| # | Requirement | Traces to |
|---|---|---|
| R1 | The basis is 72 names with 14 opposite-pole pairs folded to the sign of one bank (58 signed coordinates), and 56 banks (F242.5); HIER₊/HIER₋ are set aside as the ternary-preserving hierarchy modifier: "Yup. It's a "bank", but really it's just a way to keep it in balanced ternary" (F243.2, to whether they are operator metadata). The 73rd name is NUMBER, the intensity scalar multiplier, applied only on banks where words are rankable (F243.6); it is an operation and not a bank (F098). The INTENSITY bank is a real bank among the 56 (F244). | 2.1; 2.6; F076, F098, F125–F126, F242.5, F242.8 |
| R2 | A cell has one of four values (+1, −1, 0, Null) or is *unresolved* or in *conflict*; Null, 0 and unresolved are never conflated; a cell mask keeps zero and silence as separate states. | 2.2; 2.3; F118, F140, F242.2, F242.7 |
| R3 | Null applies to every bank (F242.7). A bank without an opposite pole takes +1 or 0 (F040); −1 is taken only where an opposite pole exists ([synthesis]). | 2.6d; F040; F242.7 |
| R4 | The lexical unit is the base word. Spellings are not entries. Inflected and derived forms are a base word plus modifiers (which may write cells); one spelling's several definitions are separate base words selected at the sentence scale. Synonyms are different words, each its own base word, and are not collapsed; their similarity is measured between distinct vectors. The lemmas of one WordNet synset are distinct base words with an identical encoding (F252 c). Degree-ranked words (*tired*, *exhausted*) are distinct entries with identical bank encodings that differ only by NUMBER (F098, F247.1, F248.1). Alternative spellings are one base word (F251.4). The *-er* of agents, occupations and inhabitants, and *-or*, write SOMEONE; instruments do not (provisional, F251.3). | 2.15; 3.1; 3.1c; 3.2; 3.11; F098, F238, F239, F242.3, F247.1, F248.1, F251.3, F251.4, F252 |
| R4b | A base word is a non-conjugated, unique, non-jargon word, "half Ogden's Basic, half Newspeak" (F251.1). Jargon belongs to sparse-wiki; archaic forms go to a separate archaic "jargon" dictionary (F251.1, F251.2). The inflection tags are plural, past, participle, gerund, third person, comparative, superlative (F251.2). A WordNet morphology link to a base is admitted only with care that WordNet slop does not launder into the lexicon: behind a corroborating guard, and audited (F251.2). Multiword and hyphenated words are a nested object, open (Part X). | 3.1b; 3.1d; 3.3b; 3.3c; F251.1, F251.2 |
| R5 | The word scale is blind to inflection (F238, F242.3); inflection is carried at the sentence scale. (Origin material, F210, F247.2: the dimensions are pre-instantiated with informational zeros.) | 3.3; 3.4; SA:52, SA:66 |
| R6 | Origin material, coherent with the thesis and not binding (F210, F247.2): modifier chains resolve left to right, and *not very good* ≠ *very not good*, with "not" as a sign in the chain and not the bank NOT (F243.12). The amount of intensity is a relative position (NUMBER) that changes no bank's presence or sign (F243.6). A source of human orderings of scalar adjectives may supply the order for NUMBER (F251.8). | 3.5–3.7; 2.13; 2.15b; F096–F098, F251.8 |
| R7 | Grammar constrains the space of meanings of a word before its definition is consulted; part of speech types which banks apply; an unknown word in a sentence arrives with a typed constraint set; this is sentence-scale typing of words that do not exist, and not a lexicon rule (F251.6). | 4.2–4.4; F015, F057, F167, F251.6 |
| R8 | **Flagged for audit (the box above Part 0).** Selection of the base word is made by sentence-scale constraint, as part of propagation. The usage prior (SUBTLEX) first orders the candidates to check and never admits one that propagation removed: "a recommendation engine-type way of ranking most probable matches to check first, NOT a gloss to just let those fly in without being checked for correctness" (F242.4). After propagation through grammar and syntax, when more than one legal sense remains, the most common legal sense may be picked; it is not the main decider, and each pick is recorded as resting on the prior so it can be audited and removed (F254). A reading with no corpus attestation is allowed and audited: "let's just let it allow and audit to make sure it's not slop" (F245.2). | 4.5; 4.6; 4.7; F198, F242.4, F243.9, F245.2, F251.7, F254 |
| R8b | The runtime resolver chooses among senses by symbolic evidence (type-thread overlap). Its margin acts only when two senses have nearly the same evidence, and then it does not assign meaning. Where the senses stay tied the usage prior picks the most common legal sense after propagation, recorded as `usage_prior` and flagged (R8); abstention only where there is no usage data. The zero-attestation guard is an audit flag, not a veto. | 4.6b; F252.9, F253, F254 |
| R9 | A spelling's records are collapsed into base words by coherence over the load-bearing banks, with at least one base word per part of speech present; no count, no threshold, no vote; a lone out-of-variance definition is set aside as noise (F248.2); two definitions that contradict on a load-bearing bank are homonyms (F252 d); evidence-free definitions join the word's core, and a part of speech with no evidence still gets one base word (F252 e). | 5.1–5.7b; F167, F168, F173.2, F248.2, F252 |
| R10 | The output for a base word is a concept vector; an incomplete vector keeps unresolved domains and fabricates no value. | 5.9; 5.10; F167 |
| R11 | Every value carries the rule or source that warrants it. An addition with neither is removed. | 1.3; F176, F180 |
| R12 | A model's answer is never by itself the warrant for a value: an addition stands only with a rule or a direct source warrant, else it is tossed. Bounded, inspectable model use is not banned; industrialised model filling is. Where a model is used by design it is typed in and typed out, at the tail; its answer is a candidate that must pass the rules unless a specific reason warrants an exception to a rule (F243.1). | 1.6; 7.23; F176–F180, F243.1, F078, F119, F148 |
| R13 | A +1 or −1 has a positive warrant; a forced obligation is a positive warrant (F251.11). A 0 is derived from definitional orthogonality by a scoped rule with a recorded warrant. There are no mass-zero laws and no template zeros. | 2.12; 6.5; 6.7; 6.8; F184, F194, F195, F204, F234, F251.11 |
| R14 | Null is written by decision (a censor, or a recorded judgement that asserting would overstate warrant), never by default. GOOD is Null on a noun whose definition is not evaluative; the sentence can assign it (F251.5). | 2.6b; 6.13; F059, F242.7, F251.5 |
| R15 | Domains start full and narrow only on typed statements; silence (absence of evidence) never narrows; closure is order-independent; an empty domain is a named conflict with its causes; no vote selects a value. | 6.14; TLC |
| R16 | Rules have kinds (strict, default, proposal) and results have standings (known, interpolated, proposed); the weakest premise governs; proposals are never built on; a program never promotes a standing. | 6.15; TLT |
| R17 | A counterexample demotes a rule to a default and becomes its veto; exceptions are records attached to the rule they break, can be retracted, and are confirmed from the input and never from the builder's own output. | 6.16; 7.16; 7.17; F148, F235.4 |
| R18 | Independence of evidence is by lineage; duplicate representations are redundant and not corroboration. | 6.2; F116; TLT:92–96 |
| R19 | Sub-kind inheritance carries what a hub's own definition states, as a default, through a reviewed rule, vetoed by a member's own evidence; WordNet is a jump-start only. The zeros a hub's definition states carry to every kind under the hub (F252 b). | 6.19; 6.20; F041, F185, F219–F221, F235–F237, F252 |
| R20 | Rules found by cross-dataset stability of a relation between banks are *candidates* and are admitted only after symbolic or common-sense validation; coherence is not a statistic. | 6.23; F101, F106, F108, F109, F112, F225 |
| R21 | A censor is admissible only if spine-sourced and plural-preserving; a constraint authored by a model or a priori must not gate. | 6.22; 7.21; NS §9 |
| R22 | Disagreements between sources, rules and hand definitions are localised per word, per bank and per source or rule; they are the teaching signal. | 6.24; F112, F148 |
| R23 | The lexicon holds the definitional contribution only. World facts, referents, proper names, jargon, archaic forms and world-affect are elsewhere. | 1.2; 3.1b; F057, F115, F168.4, F251.1, F251.2; AG |
| R24 | Everything is built against one self-consistent baseline; claims of accuracy are not made for the basis, claims of precision are. | 1.7; F144 |
| R25 | Whether a premise is load-bearing is a measured effect of its marginal retraction, reported in a closed vocabulary; a bank is load-bearing when it is decided and the same across the word's evidenced definitions, once a single coherence-breaking input is set aside, and its standing is *confirmed* or *single*, with no member count. | 5.6; 5.6b; 6.17; F168.2, F235.4, F245.3, F252 f |
| R26 | Every unresolved decision is reported with a named reason (identified, abstained, wrong separately). | 1.4; 6.18 |
| R27 | Repairs are symbolic rules or a post-assignment cleanup stage, never word-specific fits. | 6.12; F124 |
| R28 | Any measurement is reported with its domain; a replay shows consistency, not correctness; SemCor-measured constants are not cited as constants of the lexicon. | 0.4; 7.5; SW §13 |
| R28b | A metric or threshold may resolve only a specific irreducible ambiguity, as a small, bounded factor, never in load-bearing logic; it is not a license to leave the thesis unfollowed. A source's data that arose from statistics is allowed and never assigns meaning. | 1.5; 1.5b; 2.15b; F251.8, F252.9 |
| R29 | Hubs are determined in κ order; no model teaches hub values. | 7.12; 7.12b; F235.2, F243.13 |
| R30 | [synthesis] A positive identity is present in every defined word; a vector of zeros and Nulls is not a definition. | 7.7; F184, F204, F242.1 |

---

## Part X. Open questions

One item is open.

1. **Multiword and hyphenated words.** A nested object, in which two combined atomic words fit one hole, to be figured out and wired into the word-scale and sentence-scale logic, "but that's for later" (F251.1; Principle 3.1d).

---

## Appendix A. His words linked to the core elements

### A.1 Core element → his words

| Core element | Defined in | His words (F-numbers) |
|---|---|---|
| The thesis; constraint propagation; grammar as a constraint harness | 1.1; 4.2 | F167, F083, F098, F182–F183, F187 |
| Closed artifact; scope; world elsewhere | 1.2 | F168.4, F115, F057; AG |
| Determinism; bounded model use; the tail | 1.3–1.6 | F175–F180, F235.1, F078, F119, F148 |
| No thresholds, no votes, no cosine | 1.5 | F182–F183, F225; AG |
| Consistency, not accuracy | 1.7 | F144 |
| The basis; 56 banks; 73 | 2.1 | F076, F098, F148, F242.5, F242.8 |
| The four values; Null; informational zero | 2.2–2.4 | F059, F118, F140, F242.2, F242.7 |
| Orthogonal banks; sub-prime rules | 2.5 | F067, F088, F144, F148 |
| Exclusion alone / exclusion encodes much | 2.5; 7.3; 7.7 | F242.1, F184, F194, F195, F204, F058 |
| NUMBER; INTENSITY; a source of orderings for NUMBER | 2.6 | F096–F098, F125–F126, F242.8, F251.8 |
| Base word; conjugation and derivation as modifiers; synonyms are different words; the lemmas of a synset | 3.1–3.2 | F242.3, F247.1, F238, F239, F252 |
| Base words are non-conjugated, unique, non-jargon; archaic forms; alternative spellings | 3.1b–3.1c | F251.1, F251.2, F251.4 |
| Multiword and hyphenated words (open) | 3.1d; Part X | F251.1 |
| Inflection tags; the WordNet morphology link | 3.3b–3.3c | F251.2 |
| A metric resolves only a specific irreducible ambiguity | 1.5b | F252.9, F251.8 |
| GOOD is Null on a noun whose definition is not evaluative | 2.6b | F243.3, F251.5 |
| Informational zeros as pre-instantiated roles | 3.4 | SA:52, SA:62, SA:66 |
| Sign, hierarchy, operation; left to right | 3.5 | SA:35, SA:37 |
| Newspeak; atom and sub-atom | 3.9–3.10 | F083, F088, F098, F148, SA:83 |
| Negation and opposition (NOT bank and sign) | 3.3 (Principle 3.8b) | F243.12, F098 |
| Composition of the scales | 4.1 (Principle 4.1b) | F243.8 |
| Null where members differ; load-bearing bank and its standing | 5.2 (Definition 5.6b) | F243.10, F245.3, F235.4, F252 |
| Lone contradiction is noise; two contradictions are homonyms; evidence-free definitions | 5.3 (Principles 5.7, 5.7b) | F173.2, F248.2, F252 |
| The two-dataset condition | 6.9 (Principle 6.24b) | F233, F108, F243.11 |
| The graph for κ | 7.5 (Principle 7.12b) | F243.13 |
| Derivation, morphology; *-er* | 3.11 | F242 ("Derivation--yes"), F242.9, F245.1, F251.3 |
| Scales; sentence-scale constraint | 4.1–4.2 | SA:137, SA:152, F167, F015 |
| Part of speech types the banks | 4.4 | F014, F018, F057, F067 |
| Sense selection; the usage prior (FLAGGED FOR AUDIT) | 4.5–4.7; the box above Part 0 | F197, F198, F242.4, F163, F243.9, F245.2, F251.7, F254 |
| The runtime resolver: margin, prior, attestation flag | 4.6b | F252.9, F253, F254, F245.2 |
| The raw record set; three constraints | 5.1–5.2 | F167 |
| Coherence; load-bearing; exceptions | 5.3–5.7b | F168, F173.2, F225, F235.4, F252 |
| Concept vector; platonic ideal | 5.9 | F167 |
| Typed assertions; sources; independence | 6.1 | F017, F018, F056, F115, F116, F171, F233 |
| Positive identity; own meaning; a forced obligation | 6.5–6.6 | F184, F204, F207, F173, F043, F208, F251.11 |
| Derivation of zeros; no mass-zero | 6.7–6.8 | F194, F195, F193 (context), F234 |
| Semantic sudoku; bank-compatibility; rule tiers | 6.9–6.12 | F067, F066, F073, F074, F076, F124, F148 |
| Null by decision; censor | 6.13; 6.22 | F059, F140, F242.7 |
| Constraint propagation (TrialLedger); defaults; veto | 6.14–6.18 | F236; TLT, TLC |
| Inheritance; hub zeros | 6.19–6.20 | F041, F185, F216, F218–F221, F235–F237, F252 |
| Cross-dataset coherence; the tail | 6.23–6.24 | F101, F106, F108, F109, F112, F114, F119, F148, F233 |
| σ, SSL, SW, NS, ESL | Part VII | F110, F111, F182, F187–F189, F195, F225, F235.4, F240 |

### A.2 F-number → sections (generated from this document)

| F-number | Cited at |
|---|---|
| F001 | §0; §0.1 |
| F014 | Principle 4.4 |
| F015 | Principle 4.2; Part IX |
| F017 | Definition 6.1 |
| F018 | Principle 4.4; Definition 6.1; Part VIII |
| F019 | Part VIII |
| F040 | Principle 2.6d; Part IX |
| F041 | Principle 6.19; Part IX |
| F043 | Principle 6.6 |
| F047 | Principle 1.6 |
| F056 | Definition 6.1 |
| F057 | Principle 1.2; Principle 3.11; Principle 4.4; Example 6.3; Principle 6.6; Principle 6.8; Part IX |
| F058 | Principle 2.10b; Principle 2.12; Proposition 2.16; Proposition 7.6 |
| F059 | §0.3; Definition 2.3; Definition 6.4; Principle 6.13; Definition 6.22; §6.10; Part IX |
| F066 | Principle 6.5; Principle 6.10 |
| F067 | Principle 2.11; Principle 4.4; Principle 6.10 |
| F069 | Principle 6.9 |
| F073 | Principle 6.5; Principle 6.9 |
| F074 | Principle 6.9 |
| F076 | Definition 2.1; Definition 2.2; Definition 3.8; Principle 6.11; Part IX |
| F078 | Principle 1.6; Principle 7.23; Part IX |
| F080 | Definition 6.1 |
| F083 | §1.1; Principle 3.9; Principle 3.10; Definition 7.21 |
| F088 | Principle 2.11; Principle 3.9; Principle 3.10; Principle 7.8; Definition 7.21 |
| F095 | Definition 7.21 |
| F096 | Definition 2.13; Principle 2.15; Worked example 3.7; Part VIII; Part IX |
| F097 | Definition 2.13; Part VIII; Part IX |
| F098 | §1.1; Definition 2.1; Definition 2.13; Principle 2.15; Worked example 3.7; Principle 3.9; Part VIII; Part IX |
| F101 | §0.3; Definition 6.23; Part IX |
| F106 | Part IX |
| F108 | §0.3; Definition 6.23; Principle 6.24b; Part IX |
| F109 | Definition 6.23; Part IX |
| F112 | Definition 6.23; Principle 6.24; Part IX |
| F114 | Definition 6.23 |
| F115 | Principle 1.2; Principle 2.6; Definition 6.1; Part IX |
| F116 | Principle 6.2; Part IX |
| F118 | §0.3; Definition 2.3; Principle 2.4; Part VIII; Part IX |
| F119 | Principle 1.6; Principle 6.24; Principle 7.23; Part IX |
| F123 | §0.1 |
| F124 | Principle 1.5; Principle 6.12; Part VIII; Part IX |
| F125 | Definition 2.14; Part VIII; Part IX |
| F126 | Definition 2.14; Part VIII; Part IX |
| F128 | §0.1 |
| F130 | §0.1 |
| F131 | §0.1 |
| F132 | §0.1 |
| F135 | §0.1 |
| F136 | §0.1 |
| F140 | §0.3; Definition 2.3; Principle 2.5; Principle 6.13; Part IX |
| F144 | Principle 1.7; Definition 2.2; Principle 2.11; Principle 7.4; Part IX |
| F146 | §0.1 |
| F148 | Principle 1.6; Definition 2.2; Principle 2.11; Principle 3.10; Principle 6.11; Principle 6.16; Principle 6.24; Principle 7.12; Principle 7.12b; §7.6; Principle 7.17; Definition 7.21; Principle 7.23; Part IX |
| F151 | §0.1 |
| F155 | §0.1 |
| F156 | §0.1; Part VIII |
| F158 | §0.1 |
| F159 | §0.1 |
| F160 | §0.1 |
| F161 | §0.1 |
| F163 | Principle 4.6 |
| F167 | §1.1; Definition 3.1; Principle 3.3; Definition 4.1; Principle 4.2; Worked example 4.3; Principle 5.1; Principle 5.2; Principle 5.7b; Principle 5.8; Definition 5.9; Definition 5.10; Part IX |
| F167.3 | §0.3 |
| F168 | Part IX |
| F168.1 | §0.3; Definition 3.1; Definition 5.3 |
| F168.2 | Principle 5.5; Definition 5.6; Part IX |
| F168.4 | Principle 1.2; Principle 3.1b; Part IX |
| F171 | §0.1; Principle 6.2; Part VIII |
| F173 | Principle 3.11; Principle 4.4 |
| F173.1 | Principle 6.6 |
| F173.2 | Principle 5.7; Part IX |
| F175 | Principle 1.6; Part VIII |
| F176 | Principle 1.3; Principle 1.6; Part VIII; Part IX |
| F177 | Principle 1.6; Part VIII; Part IX |
| F178 | Principle 1.6; Part VIII; Part IX |
| F179 | Principle 1.3; Principle 1.6; Part VIII; Part IX |
| F180 | Principle 1.3; Principle 1.6; Definition 7.21; Part VIII; Part IX |
| F182 | Principle 1.5; Principle 5.4 |
| F183 | Principle 1.5 |
| F184 | Principle 2.12; Principle 6.5; §6.10; Proposition 7.7; Part IX |
| F185 | Principle 6.20; Part IX |
| F187 | Principle 7.17 |
| F193 | §0.1; Principle 6.7; Principle 6.8; §6.10; Part VIII |
| F194 | Principle 2.12; Principle 6.7; Principle 6.8; §6.10; Part VIII; Part IX |
| F195 | Principle 2.12; Principle 6.7; Definition 7.21; Part IX |
| F197 | Principle 4.5; Principle 4.6; Proposition 7.11; Part VIII |
| F198 | Principle 4.5; Part IX |
| F204 | Principle 2.12; Principle 6.5; §6.10; Proposition 7.7; Part IX |
| F206 | §0.1 |
| F207 | Principle 6.5 |
| F208 | §0.1; Principle 6.6; Part VIII |
| F210 | Principle 1.8; Principle 3.3; Definition 3.4; §3.3; Definition 3.5; Principle 3.6; Worked example 3.7; Definition 3.8; Definition 4.1; Part IX |
| F213 | §0.1 |
| F216 | §0.1; Principle 6.20 |
| F217 | §0.1 |
| F218 | Principle 6.20 |
| F219 | Principle 6.19; Principle 6.20; Part VIII; Part IX |
| F220 | Principle 6.19; Part IX |
| F221 | Principle 6.19; Part IX |
| F225 | §0.3; Principle 1.5; Principle 5.4; Part VIII; Part IX |
| F229 | §0.1 |
| F232 | §0.1 |
| F233 | §0.1; Definition 6.1; Definition 6.23; Principle 6.24b; Principle 7.12 |
| F234 | §0.1; Principle 2.6b; Principle 3.11; Principle 4.4; Principle 6.6; Principle 6.8; §6.10; Part VIII; Part IX |
| F235 | §0.1; Part IX |
| F235.1 | Principle 1.6; Principle 6.20; Principle 7.12; Part VIII |
| F235.2 | Principle 1.6; Principle 7.12; Part VIII; Part IX |
| F235.4 | Definition 5.6b; Principle 7.17; Part IX |
| F236 | §0.1; §6.6; Principle 6.20; Part IX |
| F237 | §0.1; Principle 6.20; Part IX |
| F238 | Definition 3.1; Principle 3.2; Principle 3.3; Principle 3.11; Part VIII; Part IX |
| F239 | §0; §0.3; Principle 1.8; Definition 3.1; §3.6; Part VIII; Part IX |
| F241 | the flag box |
| F242 | the flag box; §0.1; §1.1; Principle 3.2; Principle 3.11 |
| F242.1 | Principle 2.12; Proposition 7.7; Definition 7.21; Part IX |
| F242.2 | §0.3; Definition 2.3; Principle 2.4; Principle 2.6b; Principle 2.9; Principle 2.10; Principle 2.10b; Definition 3.4; Proposition 7.6; Part VIII; Part IX |
| F242.3 | Definition 3.1; Principle 3.2; Principle 3.3; Principle 3.9; Part VIII; Part IX |
| F242.4 | Principle 4.5; Principle 4.6; Definition 4.7; Principle 4.6b; Part VIII; Part IX |
| F242.5 | Definition 2.2; Part IX |
| F242.6 | §0; Part VIII |
| F242.7 | §0.1; §0.3; Principle 1.4; Definition 2.3; Principle 2.4; Principle 2.6; Principle 2.6c; Principle 2.6d; Principle 2.10; Principle 2.10c; Principle 2.10b; Definition 5.10; Principle 6.7; Principle 6.8; Principle 6.13; §6.10; Part VIII; Part IX |
| F242.8 | Definition 2.2; Definition 2.13; Part IX |
| F242.9 | Principle 3.2; Principle 3.11 |
| F243.1 | Principle 1.6; Principle 6.24; Principle 7.12; Principle 7.23; Part IX |
| F243.2 | Definition 2.2; Part IX |
| F243.3 | Principle 2.6; Principle 2.6b; Principle 6.8 |
| F243.5 | Principle 2.6c; Principle 2.10c |
| F243.6 | Definition 2.2; Definition 2.13; Definition 2.14; Worked example 3.7; Part IX |
| F243.8 | Principle 4.1b; Part VIII |
| F243.9 | Principle 4.6; Part IX |
| F243.10 | Definition 5.6b |
| F243.11 | Principle 6.24b |
| F243.12 | Principle 3.8b; Part IX |
| F243.13 | Proposition 7.11; Principle 7.12b; Part IX |
| F244 | Definition 2.2; Definition 2.14; Part IX |
| F245.1 | Principle 3.11 |
| F245.2 | Principle 4.6; Principle 4.6b; Part IX |
| F245.3 | Definition 5.6b; Part IX |
| F247.1 | Definition 2.13; Principle 2.15; Definition 3.1; Principle 3.2; Part IX |
| F247.2 | Definition 3.4; §3.3; Definition 3.5; Principle 3.6; Worked example 3.7; Definition 4.1; Part IX |
| F248.1 | Definition 2.13; Principle 2.15; Part IX |
| F248.2 | Principle 5.7; Part IX |
| F251.1 | Principle 3.1b; Principle 3.1d; Part IX; Part X |
| F251.2 | Principle 3.1b; Principle 3.3b; Principle 3.3c; Part IX |
| F251.3 | §0.2; Principle 3.11; Part IX |
| F251.4 | Definition 3.1; Principle 3.1c; Part IX |
| F251.5 | Principle 2.6b; Principle 6.8; Part IX |
| F251.6 | Worked example 4.3; Part IX |
| F251.7 | the flag box; Principle 4.6; Part IX |
| F251.8 | Principle 1.5b; Principle 2.15b; Part IX |
| F251.11 | Principle 6.5; §6.10; Part IX |
| F252 | Principle 3.2; Definition 5.6b; Principle 5.7; Principle 5.7b; Principle 6.20; Part IX |
| F252.9 | Principle 1.5b; Principle 4.6b; Part IX |
| F252.10 | Principle 3.3d |
| F253 | Principle 4.6b; Part IX |
| F254 | §0; the flag box; §0.1; Principle 4.6; Definition 4.7; Principle 4.6b; Part VIII; Part IX |

---

## Appendix B. Source ledger

The abbreviations below are used in Source lines. "Voice" says whose words the source holds.

| Abbreviation | Path | Voice | Used for | Status |
|---|---|---|---|---|
| **FW** (cited by F-number) | `/Users/rohanvinaik/Projects/GSE/docs/program/LEXICON_FOUNDER_WORDS_2026-10-24.md` | his, with marked pasted context | primary; F001–F254 | authoritative; the latest F-number governs |
| **AG** | `/Users/rohanvinaik/Projects/GSE/AGENTS.md` | his | design constraints; "Docs are not ground truth" | authoritative |
| **SA** | `…/rohan-vinaik.github.io/papers/Core Documents/GSE/sentence_architecture.md` | his (chat transcript); lines 84–117 an assistant's status report | base word + modifiers; stack operations; informational zero; Newspeak | his idea dump (F210): inspiration, not the whole thesis |
| **CSA** | `…/Core Documents/GSE/complex_sentence_architecture.md` | document voice | clause scale | context |
| **PN** | `…/Core Documents/GSE/pronouns_numbers.md` | document voice (AI-drafted) | only to mark superseded scales | superseded (F239; S9) |
| **HDCA** | `…/Core Documents/GSE/GSE_HDC_architecture.md` | document voice (AI-drafted) | only to mark superseded counts | superseded (F239; S17) |
| **GFS / GFS spec** | `…/Core Documents/GFS_IMPLEMENTATION_SPEC_v3.md`, `geometric_frame_semantics_*_v2.md` | AI-drafted | only to mark superseded (S1, S14) | superseded (F239) |
| **SW** | `…/Core Documents/SIGNIFICANCE_WEIGHTING.md` | his | significance, κ, bridges, the guard | his paper; Part I built and measured, Part II design and conjecture, constants scoped |
| **NS** | `/Users/rohanvinaik/tools/Detective/docs/theory/NEGATIVE_SPECIFICATION.md` (aliased in `…/Core Documents/NEGATIVE_SPECIFICATION.md alias`) | his | two signs; censors; automation boundary | his paper; ledger §19 |
| **OTP2** | `…/Core Documents/AI:HDC/ORTHOGONAL_TERNARY_PROJECTION_THEORY_PART2.md` | his | informational zero; ternary | his paper; internal conflicts C1, C9 |
| **HHA** | `…/Core Documents/ARC/HDC_Holographic_Answer_Space.md` | his | informational zero in the ARC setting; §8 elimination | his paper; ARC-specific parts not carried |
| **SSL1** | `…/Core Documents/Semantic_Specification_Learning/01_PAPER_SKELETON.md` | his | σ_sem; completeness equation; guards | his; transport argued, not re-proved |
| **SSL0** | `…/Semantic_Specification_Learning/00_CONCEPTUAL_FRAMING.md` | his | framing; negative learning | his |
| **SSL4** | `…/Semantic_Specification_Learning/04_SOCRATIC_SEPARATION.md` | his | measured dynamics | his |
| **ESL** | `…/Semantic_Specification_Learning/06_EXACT_SPECIFICATION_LEARNING.md` | his | ruler/reward; exact learning | his; backward pass designed, not run |
| **07 draft** | `…/Semantic_Specification_Learning/07_GSE_LEXICON_NSM_WORKING_DRAFT.md` | AI register | only to mark superseded (S18) | superseded |
| **SC** | `/Users/rohanvinaik/resume/Specification_Complexity_Paper/specification_complexity_paper.md` | his | σ and its Lean theorems | his; finite domains, faithful oracles |
| **TLT** | `/Users/rohanvinaik/tools/TrialLedger/docs/THEORY_OF_THE_CASE.md` | his design, in paraphrase | constraint propagation, standing, silence | its own Authority note: instructions govern, paraphrase does not amend |
| **TLC** | `/Users/rohanvinaik/tools/TrialLedger/TrialLedger/layer2/coherence.py` | code | domains, closure, kinds, standing | working code (small, domain-specific) |
| **TLX** | `…/TrialLedger/layer2/coordinate_admission.py` | code | load-bearing by marginal retraction | working code |
| **BASIS** | `/Users/rohanvinaik/Projects/GSE/GSE/curation/schema.py` | code | the 72 names; 14 pairs | code |
| **CELLS** | `/Users/rohanvinaik/Projects/GSE/GSE/curation/lexicon_builder/cells.py` | code | the 56 banks; four-bit mask; H | code |
| **BC** | `/Users/rohanvinaik/Projects/GSE/docs/program/LEXICON_BASIS_CONTRACT.md` | planning document | the 58/56 reconciliation; HIER; NUMBER | unverified planning document; cited only where code and F-numbers agree |
| (not quoted) | NSM reference texts under `data/external/references` | copyrighted | named by author and year only | not quoted anywhere in this document |

Goddard's and Wierzbicka's wording (F090, F091 in the record) is not reproduced; only his reaction to it is cited.
