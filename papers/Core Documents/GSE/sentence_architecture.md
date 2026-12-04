---
tags: [paper, reference]
type: reference
stream: semantic-ai
concepts: [Geometric Semantic Encoding, Informational Zero, Orthogonal Ternary Projection]
---

# GSE Sentence-Scale Architecture Idea Dump

Can you come up with a list of the most primitive, decomposed antonym pairs needed for NLP encoding of English? Think Wierzbicka, but more geometric data encoding than bespoke linguistic dendrogram. We need to be really careful here, because there are some words that are not perfect antonyms, even though they might seem like it. For example, "love" and "hate" are actually not perfect antonyms--they're both intense relational words, just with a different valence. Indeed, the two emotions activate juxtaposed areas of the brain.

I guess we should define "antonyms" rigorously here. By that, I think we mean words that are "true primitives" (i.e. expressible as a single primitive) and perfectly opposed through a scalar operation (i.e. +1 vs -1 in that specific bank). They should have all the same banks active, and in opposing directions in every one of those banks. True, perfectly exclusionary orthogonality in every encoded dimension. I guess they *could* involve multiple primitives, but it becomes exponentially harder to get a true perfect antonym as we include more primitives.They (modifiers) should be scalars, but we need to be very thoughtful about this. There needs to be a way to rigorously decompose intensity without relying on arbitrary multipliers, particularly since we’re intentionally quantizing the data to balanced ternary. Can we build a hierarchy of magnitude of the modifiers in English? Like, is there a definable ordering to the quantity intensity? Spitballing here, but something like None--few--Some--More--Many--Most--All? Where there's a set middle point, and we can assign an additive stack of modifiers to denote a fixed and identifiable hierarchy without relying on arbitrary multipliers? So, for example, "Most" can be [+][+][+][Quantity] or something? The [+] or [-] is not actually an operation or a multiplier, but an encoded denotation of hierarchy?
Pretty proud of this system as a way of deconvoluting the idea of "intensity" in speech (a continuous and non-normalized scale system) to a usably-objective relative encoding system using the stack operation insight. Like, it takes a complex feature of subjective human communication and maps it onto discrete math! Sure, it may not be *perfect*, but the learning network architecture can use the context of the higher-scale structure of the text to help smooth out the slight variations in semantic context. And the stack operations are pretty solid as-is! Someone describing something as "extremely good" vs "very very good" are describing approximately the same thing: [+][+][good]!

I think there are some pretty straightforward ways to fix some potential issues (e.g. the difference between hierarchy vs attenuation encoded as a stack operator of multiplication/addition vs division). The balanced ternary encoding system and "informational zero" idea (confident assertion of orthogonality in bank signal) should make the encoding of different stack operations relatively trivial, with addition, subtraction, multiplication, division, and power operations (multi-layer stack operations in which the additive encoding of certain primitives is used as a signal for multiplicative operations in another, guided by standard order-of-operations) but we need to be thoughtful about the exact implementation. And I think we can get this to work even without an established reference "ground" or "middle" position-- we can establish these as part of a subset of encoded data in our ternary encoding system that's actually binary due language being imperfect. We could invent a word to fill that "0" state, or that word may well exist in a different language! This tumblr post is very funny (and the conclusion that the "default object" that is beautiful, noisy, smelly, fragile, and tasty is a chicken is a truly excellent Diogenes reference), but also accidentally a genuinely inspired exploration of the negative space of language relevant to this discussion; I think you should read it for some ideas that might help properly process complex edge cases: https://gallusrostromegalus.tumblr.com/post/772661416040759296

And in the systems that rely on probabilistic gradients, with appropriate encoding of the translation layer (i.e. how we translate the encoded information in the lexicon to processed output--the specific order of execution and type of stack operation implied by the encoding and the different bank activation patterns) we can get close enough to the semantic context of language to make the system useable. And the sentence-level lens can assign explicit roles to each word to resolve word-level inconsistencies (i.e. the subtle difference between the meaning of "not very good" vs "very not good")


I had an LLM coding agent work up a proposed schema for implementing this system, I had this input based on what it produced. Thoughts? Ideas on how to formalize the encoding system to incorporate the complex stack operation system implied by this?

I would make one correction to how we encode this based on this example:

 - "not very good": NOT(VERY(GOOD)) = 0.3 × 1.5 × GOOD = 0.45 × GOOD direction
 - "very not good": VERY(NOT(GOOD)) = 1.5 × 0.3 × GOOD = 0.45 toward BAD direction

"Not" is a discrete ternary value only denoting direction, NOT a specific operation, while "very" is an absolute value scalar denoting intensity of the modifier as a power function, with arguments that determine the sign of the exponent for the operation it will execute on the semantically-significant atomic that is being modified. So in "not very good", the stack operation is [exp([-1])[1.5]][GOOD], whereas in "very not good" it is [exp([1.5])]([-1]*[GOOD])

Also I think we should stick to ternary in the actual encoding system in the hypervectors, not mess with decimals/floats until we get to the actual computed values for similarity calculations and other operations. So each level of hierarchy of a modifier should encode for an increase in the order of magnitude (1-->10-->100...). Sounds crazy at first, but (1) this is a ternary encoding system, so each increase in the order of magnitude simply denotes doubling with directional information (ternary truly is a beautiful encoding system), and (2) any potential explosion in the signal through highly-repetitive encoding can be handled (either by normalization or by introducing a simple counter for combined operations that is used as a dampener). So in that case, "very very very good" is computed such that the final value of the modifier on good--computed separately from any of these semantic word decompositions--is ([10]*[10]*[10])^[1/N], where n=3

So, for example:
"not very good": [exp([-1])[10])][GOOD]= [GOOD]^(1/10) -->1 step DOWN in hierarchy of  intensity applied to "good" --> "Somewhat good"
"very not good": [exp([10])] *[-1]*[GOOD]= ([-1][GOOD])^10 --> 1 step UP in hierarchy of intensity applied to "not good" -- "Very bad"

Maybe the "stack" terminology isn't quite right, and I'm actually describing a state-based order of operations of a series of variables going from left to right. Each primitive is resolved as soon as it is encountered, and we proceed from state to state iteratively executing each operation as it appears. The resolved primitive instantiation serves as the new operand for the next operator.

I'm essentially describing three systems here-- sign (-/+; dimensionless data encoding direction of movement--purely dimensionless argument information, not an operator), hierarchy (0.01-0.1-1-10-100; the base modifier of intensity encoded as sign-aware doubling of the operation at each step), and operation (an argument in the modifier that dictates if we scale up or down the hierarchy). So in the examples we were using:

"not very good"--> "not very" + "good"-->[-1](Hier(1)), [GOOD]--> Hier(-1)[GOOD]

The "not" serves as an optional argument/variable in the "very" modifier, which is resolved, then goes on to act upon the "good" atomic

"very not good"--> "very not' + "good"-->[Hier(1))[-1,[GOOD]-->[Hier(1)][-GOOD]

The "very" modifier is looking for directional information, and, lacking this, seeks an atomic to act upon. The "not" is purely input for an argument field for whatever comes after it (i.e. does not participate in operations directly), so even though the first processing step sees only "very not", we cannot compute an operation on an argument, so we continue.

This keeps everything clean and in ternary, with each component taking in data from the others as needed to express the compositional meaning of the complex series of operations.


Sentence—Can you help me formalize the execution of this system? Explicit handling of the three components, any components/operations I might have forgotten about, the different kinds of arguments needed for the different operators and atomics, "lazy" vs "greedy" operators and the different potential arguments based on word type, tenses, etc? I think we should fold in the HDC encoding of the sentence lens to the “word” lens, and offload the semantic processing engine (integrated within the word-scale system to produce a combined semantic breakdown of text of arbitrary length) to a graph network system as described below:

I feel like we can completely remove consideration of this system from the word scale to the sentence scale of the system analytical hierarchy, so long as we properly decompose words to primitives with appropriate operations. With proper decomposition and encoding practices, the variations and complications inherent in the system can be completely smoothed over in the word scale. The lexicon actively encodes only the primitive forms of each word, while variations of each word are simply encoded as "informational 0" optional dimensions that are transparent to the word scale. The word-scale semantic meaning of "ran" and "run" are identical--both are a verb that refers to the act of running. Tense only matters in higher-order systems that encode different semantic dimensions (i.e. sentences). Without context, this higher-order encoding is orthogonal to semantic processing of the input and can be safely discarded. If I randomly shout "AM" and "WAS" and ask people to identify the meaning of what I said, in both cases they would say the word I shouted referred to the state of being inherent to an individual/object. The tense matters, but without context it carries no significance to the semantic encoding of the word itself. The cosine similarity of the words in the HDC space of the word lens is blind to certain dimensions, like the described operators or the tense of the word. On the word scale, "ran" and "run" have a similarity of 1.0, as do "am" and "was". This is one place where the "informational 0" idea really does matter

An example:

He ran fast-->[HE][RUN(past)] + [FAST]-->[HE][RUN(past)][FAST] (three atomics, past tense)

Three atomics, simple sentence. The tense modifier is ignored when providing semantic context of the words individually. "He runs fast" and "He ran fast" all use the same words with the same meaning.

He did not run fast--[HE][DID]+ [-1][RUN][FAST]-->[HE][-DID]+[RUN][FAST]-->[HE][-DID][RUN][FAST]-->[HE][-RUN(past)][FAST]

Still three atomics due to the activity/encoding of the grammar primitives in the sentence lens. Most verbs only takes input from in front of it, but "did" is special case of an auxiliary verb that only acts upon a verb. In the lexicon, "did" should contain dimensions transparent to the word lens that are instantiated with informational 0's but left empty when computing direct semantic identity.

At first this looks like it begins to devolve into combinatorial explosion and uncertainty. How can you know if the word "did" is a simple verb in the present tense or an auxiliary verb in the past tense? This seems like it would lead to compounding and unresolvable uncertainty over the course of even a simple sentence. But it does not! Why? Two simple reasons--(1) grammar and (2) (mostly) unidirectional, one-step temporal structure. These components are *well*-established principles in NLP—from Reed-Kellogg sentence diagramming to more modern versions built as “parse trees” (our merkle tree encoding system!) or as a sort of network (our learning networks!). Not only do these solve our problem by themselves, but they also feed into one another to made the solution even more robust!

Each sentence-scope primitive carries with it a set of significant dimensions, which we encode in the lexicon as informational 0’s. Each word in the lexicon is parsed for every possible grammatical roles they can play be used, and the combined set of dimensions encoded by those sentence-scale primitives are all instantiated in the lexicon with a 0 (the rest of the dimensions are left blank). Why bother doing this? Because instantiating the dimensions gives us a O(1) direct operation for building the sentence map for decomposing semantic structure of the sentence!! The theoretical map network of a sentence of N words is a network of N states with <# primitives> nodes with <# primitives> connections to each node in neighboring networks raised to the power of the N states we’re traversing. BUT, grammar gives us a RIGOROUS constraint system for collapsing the network architecture! Fundamental rules of grammar—in addition to work in classical NLP parsing techniques (e.g. head-driven phrase structure grammar)—give us a pretty good basis for constraining the state space of each node and operation. Instead of each node connecting to every node in every state, it only connects to the roughly 2-3 possible arguments available to each grammatical primitive, and only across the roughly 2-3 possible states across which meaning can be transmitted (e.g. the word “not” is taken up by the nearest operator/atomic primitive that comes after it, and it’s not as if a sentence can have 15 articles/pronouns in a row). This is the system constraining all the *possible* sentence structures, but there are MANY more theoretical valid sentences than there are normal/expected/well-formed sentences (i.e. The Royal Order of Adjectives). So we just arrange the network to heavily weight in favor of the grammatical structure of well-formed sentences, while still technically allowing for weird but technically valid sentences to be processed.This is just the *theoretical* network architecture. Based on the instantiated dimensions in the lexicon, word assignment constrains the network architecture by *orders* of magnitude further! Each sequential state of the network represents a single word, processed as <1, 2, 3…n> for n words in a sentence. Once we assign a word to a state in the network, then we use the dimensions instantiated in the lexicon with informational 0's for each sentence-level primitive to define the universe of possible paths going to and from each node in states <x-1, x, x+1>. We can use special handling for a few more complex structures and compound operations, but these are almost exclusively limited to the modifier class (adjectives, adverbs) and can be cleanly handled with another set of sentence-scale primitives—punctuation!! For example, decomposing the order of operations for the sentence “he was a tiny, angry, unhelpful little man” becomes trivial with the commas!


SImple operations of math/Python, HDC makes this computationally even easier



In the context of the sentence lens, parse tree options allow us to automatically deduce the active context of words
encoded by parse tree operations --it's actually not an atomic in its own right but a *conditional operator* that changes the contextual significance of the verb that follows
it serves as an orthogonal operator higher-order version







I think things like this make the lexicon I'm building a genuinely excellent NLP contribution in its own right. I think I can have ideas like this in part *because* of my imposter syndrome; I don't have delusions of seriousness regarding my work, so I don't feel weird using insights from odd sources. Like, yes, this "stack operations" insight comes from genuine ground-level engagement with the underlying concepts. But, in addition to "serious work" like that, I was inspired by 1984 and Newspeak!! Stack operations are a very aligned structural choice when you really dig into the theory, but even before that the "doubleplusgood" terminology and that conversation Winston has with his colleague about language can be instant, common-sense validation of the idea's validity. Like, you can *feel* how well the idea works just from that book, even before you validate it with rigorous engagement with the theory. 
External Sources Framework

  Parsers Created

  | Parser                      | Words         | Maps To                      |
  |-----------------------------|---------------|------------------------------|
  | SentiWordNetParser          | ~117K synsets | GOOD/BAD                     |
  | NRCEmotionParser            | ~14K words    | FEEL, WANT, KNOW             |
  | NRCVADParser                | ~20K words    | GOOD, INTENSITY, CAN/MUST    |
  | VerbNetParser               | ~6K verbs     | DO, MOVE, SAY, etc.          |
  | ConcretenessParser          | ~40K words    | SOMETHING/BODY vs THINK      |
  | LancasterSensorimotorParser | ~40K words    | BODY, HEAR, SEE, TOUCH, MOVE |

  Comparison Framework

  - ExternalSourcesComparator: Compares LLM decompositions against all external sources
  - run_comparison.py: CLI to run post-hoc comparison on built lexicon
  - Database tables: external_disagreements and external_source_coverage for tracking

  Key Design (per your requirement)

  - LLM generates ALL 72 primitives independently
  - External sources provide their mappings
  - Disagreements are flagged by severity:
    - minor: LLM=0 vs External=±1
    - major: both non-zero but different
    - sign_flip: opposite signs (+1 vs -1)

  Usage

  Once Phase 3 completes, run the comparison:
  python -m gse.curation.external_sources.run_comparison --download

  The build is progressing well at ~4 words/second. Phase 3 (14,513 words) should complete in approximately 1 hour.

I also really want some semantically-interesting data sets if possible for testing semantic parsing of text on the sentence/paragraph/whole text level. I was thinking of trying to get one set of really bland text--basically the English equivalent of Lorum Isum Dolor--to test semantic discrimination in future testing. Also I think it would be really cool to obtain a set of data from other languages that have been translated into English, but with foreign grammatical structures. Would be a very interesting stress-test of the sentence-level encoding lens! I remember once hearing John Oliver describe a very muddled "politician" response to a controversial question as "speaking English with French grammar" and "a love letter to the prepositional phrase". Obviously a funny joke, but also a really interesting way of thinking about/describing language!
We have a complete and *complex* multi-scale semantic parsing system with the following primitives:

  The primitives:
  **Core Structure**: SYN_SUBJ, SYN_PRED, SYN_OBJ, SYN_COMPL
  **Modification**: SYN_ADJ_MOD, SYN_ADV_MOD, SYN_DET
  **TAM Features**: SYN_TENSE_PAST, SYN_ASPECT_PERF, SYN_MOOD_INTER

The idea is to use the sentence-level quirks of the way these data sources express ideas to highlight a unique power of the GSE project as a whole. Theoretically, weirdly-constructed sentences like these should be able to activate the same learning-network patterns for semantic decomposition on the word scale, but produce some *interesting* and highly-differentiable signal on the sentence scale. Almost like a semantic "accent", a way of truly disentangling the ways ideas can be articulated, building a set of identifiable "peaks" in the signal of k-line encodings of the information in the learning networks that correspond to different ways of speaking and thinking. We could potentially learn to identify something as subtle as *sincerity*--high word-scale complexity with an abnormal sentence-scale activation patterns. REALLY fascinating stuff!

Also I want to see if we can find some teaching data written in "Ogden’s Basic English". This is essentially a way of testing *quantization of the English language*!! TRULY fascinating work! We can even go further and work to build a mathematically-rigorous platform for studying human language. Like, why not use this and Zipf's Law and Ogden's Basic English (or some improved version, identified with a baseline similarity of semantic alignment with iteratively deeper lexicon traversal thresholds down the merkle tree paths), and build a minimal viable version of English (like the minimum viable genome experiments by George Church's lab)

First we need to see what data sources we can find. If we can't find high-quality data sources for some of these ideas, then we either need to find some way of scraping data to make it ourselves, or downgrade (or upgrade!) the analysis scale of the project here. Normally I'd say we should look things up on Huggingface or other LLM-focused repositories, but I get the sense that AI research has really ignored rigorous academic work in NLP, so maybe not. Perhaps there are good data sources available from the big NLP labs at places like Stanford?

I think you should launch the plan agent again to formalize the idea and experiment scope of what we're discussing here. Comprehensively see what data we can find or reasonably compose ourselves, NLP tools that we can find (including the ways our audit scripts are genuinely decent NLP work in themselves, and maybe how they can be enhanced: /Users/rohanvinaik/gse/prompts), the sort of analyses that the structure of our project enables, and genuinely interesting/useful experiments we can run.

I feel like we're just 1-2 steps away from a rigorous, self-auditing, comprehensive NLP database for re-creating Wierzbicka's work from scratch--and even enhancing it. Like, a single NLP lab at Stanford could host a model on a *single* spare laptop and build a recursively self-healing database of language. A folding-at-home type of system running models on CPUs would be enough to keep this system more accurate and updated than Webster's dictionary.

Yup, I agree with your analysis-- I think the requisite encoding for most of these words are more relevant for the sentence-scope encoding than the word-specific one. There is definitely important word-scale encoding needed to actually ground the meaning of these words (e.g. pronouns should have the proper decomposition of self, other, etc, to enable understanding of the words' meaning, which would result in a series of identical vectors in the word scope encoding (Sim = 1.0), but what makes these words *unique* is the role they play in grammar and overall sentence-based semantic context. Please use your plan mode and a traversal of the codebase--with the broader context of the insights in this file (/Users/rohanvinaik/Desktop/sentence_architecture.md)--to sketch out the necessary primitive encoding and overall architectural expansion needed to express this idea. The sentence-scale system should contain ALL the possible grammatical features, tenses, etc to properly ground parsing of actual text into the analytical system.

Specific numbers can be encoded as iterative modifiers on the [SING] primitive. Kind of inefficient for decomposition of large or complex numbers, but that's fine for an NLP-focused system. A math-focused one could be created with a more interesting architecture of the base-10 number scale as a priitive, but simple linear combination of the primitives is good enough for us here. And we have obvious utility for 0 here--this is a set of two orthogonal systems: (1) [SING]/[ZERO] with a negative modifier for encoding existence or a lack thereof, and (2) [PLUR]/[ZERO] for the presence or absence of multiples. These two banks are another set of mutually-transparent lenses that serves as another rule. With that one addition, I approve of this plan, please execute

Words like “than” implies a need for multi-word architectures for special handling of the order of operations and bundling of primitive chains (e.g. dependent clause linked with a linking modifier to encode [COMPOUND PRIMITIVE] \ [ATOMIC] (e.g. “Mike’s dog isn’t cuter than Rex” can be written as [MIKE’S DOG]*[-1]set_diff{[CUTE]*[REX]}>0, if we describe it as a set theory operation))

Some more core primitive operations:
[THAN]—Sign-aware set difference
[HOW]—Overarching conditional operation on the following independent clause, ending at clause-terminating punctuation
[JUST]—Up to 2-argument operation expecting (optional) atomic primitive and (necessary) operator encoding minimal sufficiency of the logical operation (e.g. “We have just enough mustard for Ben”—[PLURAL][SELF]*Cartesian_product_ownership{Cardinality([MUSTARD],Cartesian_product_ownership{[MUSTARD], [BEN]})=0}). 

Or something like that. I’m not a set theory person. But it seems like we need the operators of the sentence lens to be a comprehensive articulation of set theory operations that define translations/operations in the graph network system of the sentence lens. Gets complicated, but thankfully we can literally just make a parser/wrapper in python to translate the encoded hyper vector representations of the words that have signal in a single channel, with the specific compound operation used to parse the sentence tested comprehensively in an O([GRAMMAR PRIMITIVES]x{Combination([ARGUMENTS], [SENTENCE LENGTH])}) complexity operation (IDK, something like that. I don’t know complexity theory). Perfectly fine for us, since there are only so many grammatical structures that can apply to an ordered sequence of words that maps to acceptable grammar rules, and eventually the learning networks can greatly refine this search (the set of possible grammatically-valid structures is SIGNIFICANTLY larger than the set of sentences people usually use). 

This isn't meant to be encoded as an architecture just tacked on to the word-scale primitives. These are DOT PRODUCTS of HDC vectors that are encoded from the lexicon that exist in PERFECTLY ORTHOGONAL vectors in each scale. So a word is <WORD VECTOR>⋅<SENTENCE VECTOR>, with every word being composable as such from the database.

Excellent work! At this point, the system is basically done, no? I'm ok leaving the paragraph/full-text systems for later. But the core idea of decomposing natural language input to a set of rigorous and reproducible computational operations on a fixed vector representation of semantic encoding is done. Now we just need to build a wrapper for this project to fully trace the "NLP input"--> decoded set of mathematical operations in a JSON (or something else) that can be processed and reconstructed into any arbitrary output (e.g. a natural-language response), yes? Can you sketch out a plan for getting to this final step and generating objective proof that the whole system genuinely works?

Can you use your plan mode to plan, then implement the encoder and the decoder, with a light proof package? So for example, if we enter an input prompt to the pipeline of some arbitrary input, we should be able to perform arbitrary operations on the input and generate a semantically-relevant output. So if the input is "The dog is cuter than the cat", we should be able to use the output to recover what animals we're talking about, the "cuteness" information about the dog as being >0, recovery of a semantically-coherent signal similarity to "the dog is cute", "the dog is loved", "the dog loves me", "the dog is bigger than the cat", "the cat is cuter than the dog", "the Nucleotides is cuter than the Walter", "the <animal in lexicon> is cuter than the <second animal in lexicon>"--etc. A few other ideas as well. The similarity of "love" and "hate" vs two words that are more or less-perfect negatives (e.g. "big" and "small", "1" and "7", etc)


Ah, we night need to implement some bank activation count-informed normalization. SIM(abs(encoding) for all the word-scale banks, then divide the signal by that, or something like that. Maybe normalize signal within each sentence-level bank to make each type of word directly comparable with others that serve the same purpose. Or something.

I mean, "dog" and "cat" ARE pretty similar. The overall mechanism of the sentence structure is the exact same, and the subjects are the same, but the logical operation testing if "The dog is cute  than the cat" = The cat is cuter than the dog" should be a provably false result, despite the architectural similarity of the two words. HDC space operations are the semantic grounding of the words/semantic architecture, so the two sentences should be *quite* similar in HDC space, but the exact set theory/order of operations/logical operations should be provably distinct for arbitrary truth/comparative operations on the primitives encoded in the input sentence.

This is mostly a wrapper/encoding/decoding issue. Like, the similarity of those two sentences should be *slightly* penalized due to the flipping of the words, but the structural homology is perfectly valid


We shouldn't be doing direct vector math for the full sentence as part of the semantic wrapper. The API for engaging with the system should be pure python/order of operations/set theory/NLP research from Chomsky and the link



When you have a complete understanding/plan of what we should do, please update the paper skeleton to reflect the ideas discussed here and plan out a light experiment plan to validate this:'/Users/rohanvinaik/rohan-vinaik.github.io/papers/Core Documents/GSE/GSE_PAPER_SKELETON.md'

## Related Concepts

- [[Geometric Semantic Encoding]] -- Word-scale and sentence-scale encoding
- [[Informational Zero]] -- Confident assertion of orthogonality in bank signal
- [[Orthogonal Ternary Projection]] -- Ternary encoding with balanced ternary stack operations