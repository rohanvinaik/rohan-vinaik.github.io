# Semantic construction through teaching, coherence, and surprise

Reproducible workflow, version 1.7. Written and implementation-audited 2026-11-11 from Rohan's lexicon construction instructions, Semantic Specification Learning, significance-weighting, and inspection of the GSE and Regenesis implementations. The implementation inventory was updated on 2026-11-17 during the continued lexicon build; proof reuse and explicit representation-convention admission were clarified on 2026-11-18. The basis-wide checkpoint handoff and experiment accounting were clarified on 2026-11-23.

The procedure below specifies the complete operating loop. The implementation inventory records which parts already exist and which require integration. The reference scheduling and record contracts are proposed engineering choices for this workflow.

## Purpose and outcome

Build a finite semantic artifact by teaching informative uncertainties, learning reusable relationships from that teaching, applying those relationships across the population, and recursively interpreting their exceptions. Preserve the evidence that justifies every assignment and the uncertainty that remains.

Careful direct work supplies a curriculum. The curriculum teaches a growing universe of rules. Those rules provisionally encode broad populations. Contradictions, scope failures, and unresolved cases become the next curriculum. The process continues until the artifact meets its declared completion and validation contract.

GSE's instance is a dictionary with one entry per definition, represented over a fixed balanced-ternary basis. Other instances can use different entities, coordinates, value alphabets, evidence sources, and application priorities. The transferable structure is the sequence of teaching, propagation, induction, surprise, revision, and replay.

```mermaid
flowchart TD
    A[Versioned population, representation, and evidence] --> B[Symbolic closure]
    B --> C[Choose informative unresolved questions]
    C --> D[Direct teaching and bounded typed decisions]
    D --> B
    D --> E[Propose and explain reusable rules]
    E --> F[Stage rules jointly across the population]
    F --> G[Independent audits and typed surprises]
    G --> H[Refine scope, correct evidence, or review residuals]
    H --> E
    G --> I[Admit a justified rule revision]
    I --> B
    B --> J[Measure residual and validate artifact]
    J --> C
    J --> K[Publish when the declared contract passes]
```

## What the GSE conversation requires

The original instructions describe a connected learning process. This table preserves their operational consequences for future sessions.

| Instruction or correction | Required behavior |
| --- | --- |
| Founder F057 asks for conditional logic over every available encoding source | Project each source within its competence, then combine its constraints through the shared resolver |
| F066–F069 require constrained residual decisions followed by cascading resolution | Reclose after each accepted answer and cancel questions that become resolved |
| F073 requires additive and conjunctive cross-bank collapse | Support joint constraints and multi-premise reasoning, including deductions that require several constraints together |
| F088 identifies relations between banks as the construction primitives | Learn the relations that produce bank assignments, alongside the reviewed prime encodings |
| F101 asks for stable mechanisms inferred from cross-corpus coherence | Use observed regularities to propose a definitional explanation, retain its counterexamples, and test its scope |
| F118 says “0 is explicit absence; empty is silence” | Store unknown separately from every semantic value, including zero |
| F124 asks for symbolic corrections | Turn recurrent corrections into reusable conditions and repair faulty source logic at its origin |
| F148 distinguishes foundational rules, conditional rules, and local violations | Give each tier explicit authority and revision behavior, with surprise feeding the conditional tier |
| Later clarification requires justification for every remaining prime bank | Carry a source, convention, rule derivation, or accepted typed ruling for each assigned coordinate |
| The model must answer only the specific missing banks | Enforce bounded input and output schemas, exact definition identity, and per-question replay |
| Zipf work should generate patterns that can go wide | Alternate teaching with population propagation and rule refinement during construction |
| The lexicon stores geometry while different objects may share it | Preserve dictionary identity independently of vector equality |
| A validated sparse lexicon can replace the existing lexicon and advance after each validated round | Freeze the target cohort, preserve open domains, audit the committed values and runtime behavior, and activate atomically |

The chronology matters. Early small-model filling established a working residual mechanism. The later clarification assigns that mechanism a recurring role in teaching and auditing the rule universe. Source-backed rules, such as the monetary-unit and internal-organ rules, demonstrate part of the path. The first joint coherence stage demonstrates population staging. The next integration obligation is to connect these pieces into a persistent learning cycle. The original prompts and current construction contract remain the sources for GSE-specific decisions. [Founder instructions](../../../../gse/docs/program/LEXICON_FOUNDER_WORDS_2026-10-24.md), [GSE construction design](../../../../gse/docs/program/LEXICON_CONSTRUCTION_DESIGN.md)

## 1. Declare the artifact and its domain adapter

Begin with a versioned manifest. Its fields define what the run is trying to construct and make a later restart unambiguous.

| Manifest field | General contract | GSE instance |
| --- | --- | --- |
| Population | Stable identities for all requested objects | Requested spellings and complete definition IDs |
| Representation | Ordered coordinates, allowed values, meanings, applicability, schema fingerprint | The build's fixed 56 ordinary word coordinates, signed values, and separate component hierarchy |
| Identity | Rules for linking sources, aliases, and distinct objects | One entry per definition, exact native references, verified abbreviation and derived-form identities |
| Evidence | Sources, versions, competence, relevant coordinates, lineage | Native dictionary and NLP records, NSM material, reviewed anchors and rulings |
| Context boundary | Which facts belong in the artifact and which belong to other scales | Definitional word meaning, with grammar and reference binding supplied by sentence machinery and world facts supplied by the world leg |
| Foundations | Explicit stable conventions and inviolable constraints for this version | Approved prime links, bank meanings, category laws, and reviewed GSE conventions |
| Conditional rules | Versioned rules, guards, exceptions, and dependencies | Current admitted bank relations and definition-scoped defaults |
| Curriculum | Priority data, strata, deterministic ordering, work budgets | SUBTLEX frequency, anchors, contrasts, source coverage, and unresolved bank questions |
| Validation | Replay obligations, independent review material, consumer checks | Whole-candidate replay, semantic audit covering the basis, grammatical/runtime checks |
| Completion | Required population and fields, permitted terminal outcomes | Complete valid replacement of the declared lexicon cohort |

The adapter owns the meaning of each coordinate. A collecting database may define a coordinate relative to a market reference. GSE defines WANT as -1 for NOT WANT, 0 for orthogonality to wanting, and +1 for WANT. It defines BIG defaults through explicit evidence conditions. Importing an older workflow's modal-zero convention would change this representation and requires a separate design decision.

Source integration uses the domain's existing parser and evidence pipeline. In GSE this means a parser exposing `to_primitives`, registration through `integrator.load_all_sources()`, and competence in `SOURCE_PRIMITIVE_SCOPE`. Native evidence retains its actual family and origin. Shared upstream data and aliases remain visible as shared evidence.

Spelling repair uses SymbolicSpellCheck. Definition identity, abbreviation expansion, and derived-form identity use their existing exact-reference mechanisms. An ambiguous link becomes an identity question before its evidence can supply a bank value. DeepNSM remains a silver anchor/evaluation source under the current GSE policy.

The target population stays explicit throughout construction. Counts distinguish spellings, definitions, and bank cells. Progress on a common spelling does not imply that every definition of that spelling is complete. [GSE construction design](../../../../gse/docs/program/LEXICON_CONSTRUCTION_DESIGN.md)

## 2. Represent uncertainty and authority explicitly

For object x and coordinate b, store a domain D(x,b) of still-admissible values. For GSE, each nonempty domain is a subset of {-1, 0, +1}.

| State | Meaning and action |
| --- | --- |
| Three admissible values | The coordinate is unresolved |
| Two admissible values | Some alternatives have been ruled out, and a decision remains |
| One admissible value | The coordinate has an assignment with a recorded justification |
| Empty domain | The active constraints conflict, requiring diagnosis |
| Search limit | Computation stopped before completing its support check, requiring further work |

A singleton zero carries the same provenance obligation as either signed value. Missing evidence preserves uncertainty. A source that establishes objectness supplies only the consequences licensed by the representation's rules.

Assignment state and evidence authority are separate fields. A provisional rule may yield one candidate value while semantic admission remains pending. Record the value, the rule version that produced it, its review status, and every supporting dependency. A consistent candidate still requires semantic validation.

Preserve the admitted domain and the staged conclusions as distinct records. An unknown bank can therefore have a provisional prediction awaiting audit. That prediction becomes an admitted assignment through its reviewed rule or direct evidence. Population reach reports can count provisional fills while release reports count only assignments supported by admitted evidence.

Use three rule authorities.

1. **Foundational constraints** express the approved representation and conventions for the current version. A violation identifies an incompatible premise, rule, or proposed assignment. Changing a foundational convention requires an explicit versioned revision.
2. **Conditional rules** express a justified relationship within a typed scope. Their conclusions are defeasible when evidence establishes a local exception. Each exception has its own evidence and disposition.
3. **Local rulings** resolve a bounded case when current reusable structure is insufficient. Recurrent local rulings supply material for the next rule proposal.

Native observations can contain errors. Correcting a source projection is a versioned evidence repair that preserves the original record and replays its dependents. The foundation/evidence distinction keeps an incorrect imported assertion from becoming an untouchable linguistic convention.

For a declared absence default, evaluate its eligibility against the appropriate pre-default evidence state. GSE's evaluative BIG=0 rule is eligible exactly when its positive antecedent holds and no admitted or potentially applicable size-relevant evidence is present. Explicit size evidence, ambiguous size evidence, or unclassified relevant material blocks this default. Defaults share the same eligibility baseline so they cannot manufacture one another's absence evidence. [GSE evidence-conditioned absence contract](../../../../gse/docs/program/LEXICON_CONSTRUCTION_DESIGN.md)

## 3. Measure learning in the units the implementation can establish

Let V_t(x) be the set of complete representations for x consistent with the versioned evidence and rules at step t. Conceptual uncertainty can be measured by log2 |V_t(x)| when the candidate set is faithfully represented and counted. Joint bank constraints make the shape of V_t(x) important even when each individual coordinate still has several possible values.

**Mandatory GSE execution contract (2026-11-23):** `gse.ssl-construction/2`, SSL-01–SSL-11, in the [formal lexicon design](../../../../gse/docs/program/LEXICON_CONSTRUCTION_DESIGN.md#mandatory-ssl-execution-and-measurement-contract), governs the production loop. Singleton-only ranking or admission does not implement this workflow. GSE's `measure` command reports the whole persisted joint space by factoring exhaustive solver witness counts, preserves unavailability under solver limits, and reports all senses in pinned spelling-frequency buckets 1–500, 501–1500, 1501–5000, 5001+ and unranked. Each epoch records baseline, post-teaching and post-revision measurements and keeps direct teaching separate from rule propagation. An exact joint exclusion must count even when every marginal domain remains unchanged. The declared lexicon measure σ_GSE is log2 of the feasible assignment count; it does not silently replace the program papers' minimum distinguishing-test σ. Synthetic regression tests establish mechanics; real scoped teaching, counterexample refinement, independent audits and whole-corpus replay remain necessary for semantic learning claims.

The mechanical measurements are as follows.

| Quantity | Computation | Interpretation |
| --- | --- | --- |
| Unknown cells | Count domains of size greater than one | Outstanding coordinate decisions |
| Newly assigned cells | Count transitions from multiple values to a justified singleton | Assignment progress, counted once per cell |
| Domain potential | P = sum over cells of log2 of the domain size | Computable marginal uncertainty measure |
| Potential reduction | P_before - P_after for nonempty domains under a fixed revision | Reduction of that marginal measure |
| Joint support reduction | Change in the count of admissible assignments in an exactly solved component | Constraint information that marginal domains can miss |
| Marginal reach κ | New identified cells or eliminated alternatives added by a question/rule against the current closure | Structural amplification in the declared unit |
| Weighted reach | The same new set weighted by declared application importance | Practical benefit within the domain |
| Joint gain | Gain of a rule set compared with the union of its isolated gains | Complementarity and overlap |
| Review outcomes | Identified, abstained, wrong, and conflicted per audit class | Semantic performance and residual location |

The sum of marginal domain logs is an upper bound on a correlated joint candidate-space log-size. Report it as domain potential. Claim joint entropy only when the counting method and factorization justify that quantity. An empty domain is a conflict and receives a conflict record, without a numerical completeness reward.

Keep direct teaching, propagation under existing rules, and additional effects of a newly learned rule distinguishable through replay. An epoch records a baseline, closure after teaching under the old rules, and closure after the rule revision. Report gross new assignments, reopened assignments, and the net change. When several rules jointly justify a cell, retain all supports and count the cell once. These measurements instantiate SSL's direct-teaching and structural-amplification terms and the significance paper's corpus-induction extension in declared units. [SSL dynamics](../Semantic_Specification_Learning/04_SOCRATIC_SEPARATION.md), [significance-weighting §§11–13](../SIGNIFICANCE_WEIGHTING.md)

Within a fixed coverage system, marginal gains can exhibit the diminishing returns formalized in SSL. A newly learned bridge changes the system and can increase other rules' gains. Recompute reach after admission, specialization, and retraction. The lexicon's own measured curve supplies its bulk-to-tail transition and cost forecast. The proof hypotheses and the empirical constants from other domains remain attached to their original settings. [Coverage proof](../Semantic_Specification_Learning/proofs/coverage_submodular.lean), [marginal coverage proof](../Semantic_Specification_Learning/proofs/marginal_antitone.lean), [significance-weighting §13](../SIGNIFICANCE_WEIGHTING.md)

A valid joint constraint can eliminate complete representations while every marginal domain remains unchanged. Preserve such constraint-only gains in the proposal ledger and measure exact supported components where the existing solver can count them completely. An unfinished count is an unavailable measurement, not zero gain. A scheduler using singleton reach is a declared proxy for part of SSL's structural amplification; its output cannot establish that no further information was learned.

Account separately for already available source knowledge whose projection was missing, newly authored representation conventions, direct bounded teaching, newly audited generalizations, and their propagated consequences. Literature-derived structure is supplied information even when it costs no model call. A convention is a specification decision, and its convention-derived controls are not independent empirical confirmations. Keep actual review effort beside typed-question budgets. Declare a changed curriculum, hypothesis language or measurement method before its next measured phase; preserve the historical phase and its original denominators.

## 4. Run a teaching curriculum that exposes reusable structure

Each teaching question identifies one unresolved coordinate on one exact object, along with the evidence and current cross-coordinate constraints that bear on it. Generate questions after symbolic closure. Cases with bad source identity, malformed records, or resource failures first enter the corresponding repair route.

Use four persistent curriculum strata.

| Stratum | Purpose | GSE examples |
| --- | --- | --- |
| Foundation | Establish and test stable representation | Prime definitions, grammatical anchors, approved contrasts |
| High use | Apply careful work where the artifact is used most | Common definitions of frequent English words |
| Rule boundary | Distinguish competing explanations and exception conditions | Perception as occurrence versus capacity, own stative content versus entity reference |
| Coverage | Expose underrepresented coordinates, sources, and populations | Mid-frequency words, sparse banks, different dictionary families, residual specialties |

The proposed reference scheduler takes one eligible question from each nonempty stratum in that order and repeats until the batch budget is filled. Persist visited object-coordinate questions and rotate across objects before returning to later definitions of the same spelling. A changed source, rule, or dependency version can make a previously attempted question informative again. Budget exhaustion leaves resumable work.

Within a stratum, retain separate measures of use frequency, unresolved alternatives, direct evidence relevance, potential propagation, and discrimination between proposed rules. Simulate each admissible answer through the resolver and record its consequences. When answer probabilities lack a justified calibration, retain the per-answer gain vector and its bounds. A question that distinguishes two competing rule scopes can be valuable even when its immediate assignment gain is small.

For deterministic ordering, the reference policy first keeps the Pareto frontier of these declared measures, then uses the stratum's purpose as a tie-break. Foundation questions use the versioned anchor catalog order. High-use questions use descending attested frequency. Rule-boundary questions use scope discrimination and minimum supported branch gain. Coverage questions prioritize the least-reviewed eligible bank/source class. Stable object and bank IDs break remaining ties. Pin the exact policy and feature versions in the manifest. Uncomputable metrics remain named unavailable inputs.

SUBTLEX supplies spelling-frequency ordering for GSE. The source identity and exact definition still determine the question. A common spelling can share letters with an uncommon acronym, and spelling counts alone do not establish a definition's frequency. The curriculum therefore keeps senses and their evidence explicit. Domain adapters can substitute workload frequency, practical importance, or other justified use measures while retaining the same mechanism.

The current GSE scheduler already supplies resumable frequency ordering, spelling rounds, evidence relevance, and constraint connectivity. The branch simulation, strata, and rule-discrimination policy above are integration work.

## 5. Teach through bounded, replayable decisions

Direct teaching can come from an exact source, a reviewed human ruling, or the bounded model interface authorized for the domain. GSE's model receives a typed bank-assignment problem. Its record carries the exact definition, structured source evidence, current admissible signs, known other banks, and the relevant symbolic constraints and proofs. Native definition text remains source evidence within that typed record.

The response schema permits only the requested bank's admissible sign or an explicit abstention. Batch transport may carry several independently identified questions. Every answer is validated and recorded separately. An answer for an unrequested or already-resolved coordinate is invalid. Definition identity, selected bank, source versions, rule version, protocol, model identity, and full request determine the replay identity.

After an accepted answer, apply closure before preparing dependent questions. Concurrent work on independent definitions can be batched. Responses prepared against older state require replay against the current dependencies before admission. Schema failure, stale context, model abstention, semantic contradiction, and resource failure have separate outcomes and remedies.

Every reviewed teaching event records the decision, its source references, its semantic rationale, and the uncertainty it resolved. A model receipt remains model evidence through subsequent review. A symbolic premise or conclusion already supported by native evidence, anchors, and previously admitted rules can enter discovery with its replayed proof. Carry the exact definition, baseline version and proof trace. An open baseline conclusion remains unknown, including when the proposed sign is zero. Discovery must not require a fresh model answer for a conclusion the system can already justify.

A model abstention ends that question without supplying a sign. It need not end a rule-learning round when independent justified examples already support the proposed structure. Preserve the abstaining receipt, freeze an explicit continuation manifest linking the earlier attempt, and seed discovery from disjoint existing proofs. Charge all earlier and new model questions to the round's budget. Keep the proposed rule absent from the baseline. Direct audits still require open targets on independent definitions. If the rule is later admitted, its own proof may resolve a previously abstained cell; the original model result stays null. GSE's qualified-stative transfer round exercises this path through the existing reviewed exporter, guarded discovery, typed audits and migration, with no new grounding route.

For a rule audit, reconstruct a baseline that withholds the proposed rule, the target answer, and all descendants of those withheld supports. Preserve independently justified context. A target already forced by independent baseline evidence is a symbolic check. A directly questioned target must retain the alternatives that make the audit informative. The falsifiability test concerns the answer channel and its evidence. Successful independent resolution may legitimately leave a singleton. [SSL §§3–4](../Semantic_Specification_Learning/01_PAPER_SKELETON.md), [self-confirmation theorem](../Semantic_Specification_Learning/proofs/self_confirming_cannot_certify.lean)

## 6. Construct an explicit rule universe

Run rule proposal after every teaching batch and after every material cluster of surprises. Inputs include reviewed assignments, native source constraints, prime signatures, recurrent proof chains, and counterexamples. Source counts and observed bank tables identify opportunities. Their definitional explanation supplies the warrant for application.

The proposal pass performs a reproducible enumeration over the declared rule language.

1. Group independent evidence roots by exact definition, coordinate, source competence, and typed context. Retain all three signs, unresolved domains, and disagreements.
2. Construct joint observation tables for compatible bank sets. Record the observed denominator and missingness for each source and scope. A single observed sign in a bank supplies no measurement of variation in that bank.
3. Generate candidate implications and conjunctions from these tables and from grounded derivation chains. Retain the counterexamples alongside each candidate. The search budget and permitted forms bound this pass explicitly.
4. Merge candidates with the same mechanism and equivalent predicates while unioning their evidence roots. Shared ancestry and copied records preserve their common lineage.
5. Attach an existing definitional warrant or send the proposed mechanism for focused semantic review. A missing warrant becomes named work on the rule, with its measured reach and exact examples available to the reviewer.
6. Stage the warranted candidates and feed their surprises back into the same family ledger. New reviewed distinctions extend the typed predicate vocabulary through a versioned source/parser contract.

Observed association, conditional information gain, and chain significance can rank these investigations. Applicable rule consequences require the recorded semantic warrant. Orthogonal representational axes can participate in conditional relationships, so bank independence is never inferred merely from the geometry's orthogonality.

The proposal language must express the relationships the representation needs.

- Single-premise cross-bank consequences.
- Conjunctions and compositions of premises.
- Allowed joint sign combinations whose interaction eliminates alternatives.
- Typed conditions on an object's own definition, grammatical class, and verified source structure.
- Evidence-conditioned absence rules.
- Conditional exceptions and specializations of an existing rule family.

A useful relation can constrain several banks jointly before any premise becomes a singleton. Use the exact support checks already available in the resolver where their semantics license that inference. Reserve ordinary forward execution for explicitly directional priors. Declare the direction of each rule. Contraposition requires a separately justified total relational constraint.

Each proposal has the following record.

| Field | Required content |
| --- | --- |
| Identity | Stable rule ID, family ID, version, and parent revision |
| Semantics | Premises, consequent or allowed joint tuples, execution direction, and authority |
| Scope | Typed applicability predicate and the evidence that establishes it |
| Warrant | Definitional mechanism or approved convention, with source references |
| Discovery | Reviewed examples and their independent evidence roots |
| Challenges | Counterexamples, missing-premise cases, ambiguous definitions, and known exceptions |
| Falsifier | A concrete observation that would defeat this conclusion within its claimed scope |
| Dependencies | Rule, source, ontology, and representation versions |
| Audit plan | Held-out identities, boundary cases, source strata, and withheld dependencies |
| Population effect | Isolated and joint gains, affected scope, and contradictions |
| Decision | Proposed, staged, admitted, specialized, suspended, or superseded, with reason |

Grouping follows the mechanism and typed applicability. Aliases and copied source records share their provenance roots. They do not increase the number of independent semantic observations. A valid rare-scope rule may have little data. Its limited evidence remains explicit and can be resolved by a justified convention or direct source reasoning appropriate to that scope.

GSE's source-based discovery and reviewed-pattern paths should contribute to the same proposal ledger while preserving their respective authorities. Existing Regenesis grounded chain proposals and strengthening logic provide reusable mechanisms for retaining roots and generalizing a common pattern. Their narrative entities and type threads require an adapter to GSE definition evidence. The GSE resolver remains the implementation that computes bank consequences.

## 7. Stage broad effects and collect typed surprises

Pin a candidate snapshot and apply each proposal separately and the selected proposals jointly across the full population. Use the same rule semantics that eventual migration and replay will use. Count every eligible definition, including aliases, rare senses, existing assignments, and unresolved cells. Report distinct evidence roots alongside entry counts.

For every changed assignment retain its previous domain, new domain, applicable guards, evidence roots, complete rule dependencies, and candidate version. For every collision retain the competing signs or incompatible domains and their proof paths. Scopes with missing applicability evidence remain unresolved. Provisional assignments elsewhere retain their justifications and can proceed through audit.

Report three distinct denominators for each rule family. The applicability population measures where its premises and guards hold. The independently checkable population measures where separate evidence can assess its conclusion. The unresolved-target population measures its provisional reach. An unresolved target supplies a possible fill and contributes no confirmation of the rule. Each source and frequency stratum retains these counts.

Use named surprise types with explicit remedies.

| Outcome | Evidence required | Next action |
| --- | --- | --- |
| `CONFIRMED` | Independent evidence supports the proposed conclusion within scope | Retain confirmation and provenance |
| `SOURCE_IDENTITY_ERROR` | Evidence belongs to another definition, expansion, or derived form | Repair identity linkage and replay its dependents |
| `SOURCE_PROJECTION_ERROR` | The source feature fails to warrant the imported bank assertion | Correct the projector or scoped evidence and replay |
| `SCOPE_CHALLENGE` | A definition permits a case outside the rule's claimed mechanism | Find a distinguishing condition or ask a focused question |
| `DEFINITION_AMBIGUITY` | One source definition supports multiple materially different interpretations | Use other exact sources or retain the unresolved alternatives |
| `HARD_CONTRADICTION` | An applicable conditional conclusion conflicts with a justified foundation or reviewed fact | Record a local exception and trace the offending dependencies |
| `CONDITIONAL_CONFLICT` | Applicable conditional paths produce incompatible assignments | Withdraw contested support locally and review the discriminating context |
| `MODEL_DISAGREEMENT` | A withheld-answer model ruling differs from the proposal | Review the definition and both evidence paths |
| `ABSTENTION` | Available evidence leaves several alternatives | Acquire an informative constraint or retain the question |
| `SOLVER_LIMIT` | Search ended before support was decided | Continue or improve the exact computation |
| `STALE_DEPENDENCY` | Source, rule, protocol, or state differs from the audited version | Regenerate the affected request or replay |

These outcome names are the proposed shared workflow contract. Adapters map existing local codes to them and retain the original receipt.

A scope challenge with an unknown target has no opposing assignment yet. It is still informative because it identifies a missing condition. A model disagreement has the authority of that model review. Multiple paths derived from one rule retain their common dependency. Significance can prioritize the affected mechanism, branching chain, and downstream reach. The conflict record supplies the evidence on which revision acts.

## 8. Interpret exceptions and recurse

For each rule family, compare the definition features of independently confirming cases, actual contradicting cases, and unresolved scope challenges. Search the existing typed vocabulary for a condition that explains the distinction. For positive atomic type guards, intersect the witnessed types of the confirming cases and test every result against the contrary cases with comparable membership evidence. Regenesis's `impute_guard_candidates` returns all separators in this language. Its ordering carries no claim of semantic specificity. GSE's adapter uses exact WordNet identity and ancestry and records cases with unknown membership separately.

1. Trace the failure to identity, source projection, applicability, premise, rule composition, or consequent.
2. Correct an erroneous input at its source when the evidence establishes that error.
3. When a typed condition explains a local exception, produce a specialized rule or explicit censor with a new version and retained parent history.
4. Verify the condition on the entire population for which it can be evaluated, including held-out near counterexamples.
5. Re-audit the revised rule and its interaction with the rest of the admitted set.
6. Reapply the admitted revision across the full population, then recalculate the residual and proposal priorities.

A guard must describe a semantic distinction with an evidential witness. An unknown guard value preserves uncertainty about applicability. A list of troublesome IDs is a record of local cases. Its conversion into a general exception requires an articulated condition. Where a case has a justified direct answer but no reusable condition yet, retain the local ruling and its exception receipt as material for future induction.

A null audit is an unresolved case, not a signed counterexample. A reviewed local reservation can withhold its exact identity from a population prior while preserving the open domain. Record the complete null request and reply, exact native source digest, parent proposal and explicit reservation review. Keep reservations separate from opposing-value exceptions. They establish no general semantic separator. After adapting a scope from these cases, freeze fresh audit identities and charge both the earlier questions and the new audits to the round. A later independently justified ruling may resolve a reserved coordinate without rewriting its historical null answer.

Distinguish exhaustion of the declared atomic vocabulary from exhaustion of conjunctions, absence conditions, or other guard languages. When a search stops at its budget, retain the unsearched work and its limit outcome. For repeated specialization, require a strict reduction of applicability on the pinned population and record the parent and child scopes. A different spelling of the same condition does not advance the search. A verified exclusion belongs to the particular source and scope that establish it. Missing source evidence supplies neither exclusion nor an explicit bank zero.

A domain screen over stored marginal domains can count forward fills and exact opposing domains across the whole population. Its gains are provisional. Joint closure can prune other banks, discover a conditional component conflict, or reopen cells after model receipts are retired. Use the shared resolver and candidate migration to establish those effects before treating the refinement as installed.

The first GSE challenges give concrete exercises for this loop.

| Definition | Observed issue | Reusable question to investigate |
| --- | --- | --- |
| `bridle.v.03`, responding to reins | Imported SAY premise lacks own speech content | Which native evidence establishes an act of expression? |
| `rent.v.04`, holding under a lease | A continuing relation has inherited speech ancestry | How does the source projection distinguish a relation from an act? |
| `summarize.v.02`, being a summary of | Textual relation and performed summarization have different implications | Which condition identifies the performed action? |
| `find.v.05`, belief from emotion or intuition | THINK alone leaves the method of belief formation open | What additional evidence warrants INFER? |
| `universalize.v.01`, making universal | The result leaves the method unspecified | Which definition features establish reasoning as the method? |
| `see.v.01`, perception or the power to perceive | The same definition contains occurrence and capacity alternatives | What evidence resolves the occurrence/capacity distinction? |

These are candidate research questions for rule refinement. Their targets remain unknown until the relevant evidence or rule supplies a value. The recorded first stage contains 35 such entries and zero formal contradictions within its narrowed proposal scopes. [First-stage hand review](../../../../gse/docs/readings/2026-11-01-lexicon-alias-identity/coherence-stage-001-hand-review.md)

## 9. Audit, admit, and migrate a rule revision

Audit on definitions outside the discovery identities and their alias groups. Cover the proposed mechanism, its scope boundary, available source families, explicit zeros, and relevant application strata. Preserve the selection procedure and the actual sample. Every audit answer must be capable of disagreeing with the proposal.

Admission is a decision about a rule together with its scope and exception account. Require an explicit warrant, reproducible applicability, supported evidence roots, reviewed challenges, and recorded independent audit outcomes. A local exception can coexist with admission of the justified general rule when the exception is represented and replayable. A material unresolved challenge leaves the affected scope provisional. The required audit breadth depends on the stated mechanism and population. Record the reason for that breadth.

Keep empirical rule admission distinct from explicit specification of the representation. An operator may resolve a missing coordinate convention directly. Record the exact question, answer, actor, decision code, coordinate, premises, operational guards and source warrant. Replay and retain earlier model disagreements and abstentions as diagnostic history. Do not change their values or call them empirical confirmation. In GSE, admission version 2 gives an explicitly approved representation convention foundational authority within its witnessed scope; ordinary empirical admission still requires its existing audit agreement. Both paths use the same source identity checks, staged corpus delta, versioned migration and complete replay. A convention cannot bypass a retained source contradiction or an invalid scope witness.

A new justified convention can resolve a previously abstained coordinate without rewriting its null receipt. Exact reservations are no longer required where the new convention establishes the value. Keep out-of-scope domains open. Count human specification decisions separately from model teaching, model audits and calibration diagnostics, and identify convention-derived release controls separately from independent semantic gold. The state-denotation BE round supplies the worked example. [Approval](../../../../gse/docs/readings/2026-11-13-ssl-explicit-genera/019-approved-be-convention.json) · [Admission contracts](../../../../gse/tests/test_lexicon_builder_convention_admission.py)

Admission operates on a rule or a jointly reviewed rule family. An individually weak pair of rules may have a useful combined effect, so joint staging and combined audits matter. Significant reach directs review effort and does not override contradictory evidence.

Create a new candidate version with the revised rules, evidence, exceptions, and dependency history. Recompute affected conclusions from retained evidence. A retracted rule may reopen previously assigned cells. A cell with another valid support can retain its assignment. Reassess model receipts whose inputs depended on the changed structure, preserving their original requests and historical validity.

In the GSE revision path, the review packet pins the starting rule version, separately audited additions, authorized retirements, and exact definition exceptions. An exception carries an exact source fingerprint and a reviewed set of bank values that the proposed relation would exclude. Verify that the definition meets the positive scope and that its source and opposing values survive the transition. The exception blocks that relation for the exact definition. It supplies no assignment by itself. An applicable model or native proof may retain a value there. If no such proof survives, the domain stays open. A warrant can name required exception IDs, in which case the package must carry their reviews before migration.

Reclose with all revised rules together. Reject an unreviewed conditional contradiction, an incomplete support search, or a change to a value still supported by retained evidence. Archive model chains touched by either the old or new scope, preserving their original version for replay. A history event identifies its predecessor separately from its rule version, so a reviewed withdrawal can restore a previous rule set without discarding intervening evidence.

An exact exception review can also pin a conflicting accepted model receipt for reconsideration. When the definition's applicable rule set is unchanged, retire that receipt and its dependent suffix, preserving earlier answers and replaying them as the historical prefix. This is a separate decision from the scope exclusion. Neither operation determines the replacement value of an unsupported bank.

The reference execution path replays the whole population. An incremental implementation can skip an object only with a sound dependency test that accounts for derived premises and newly reachable chains. Equivalence to a full replay is a required optimization check. The current Regenesis corpus loop deliberately performs full rereads because its key-based filter does not establish sound matching for variable antecedents.

Order independence is checked at the final fixed point. Rule revisions and retractions need explicit version history. A generation cap, execution budget, or repeated oscillating state produces its own outcome and a resume record. Convergence requires a pass under the final rule version that yields no further applicable changes.

## 10. The mechanical epoch

The following is orchestration pseudocode. Its operation names specify responsibilities for the controller and adapters.

```text
resume the manifest and last validated candidate
verify representation, source, rule, and schedule identities

repeat within the declared execution budget
    resolve the candidate through the shared symbolic engine
    route operational defects and exact identity failures
    record the baseline domains, dependencies, and residual measures

    collect reusable justified examples with replayed baseline proofs
    select a bounded curriculum for uncertainties those proofs do not settle
    obtain typed teaching decisions when informative questions remain
    validate each decision and reclose its dependent state
    retain abstentions without discarding independent discovery evidence

    propose mechanisms from reviewed evidence and recurrent proof chains
    combine proposals with the retained rule-family challenges
    stage isolated proposals and interacting families across the corpus
    collect exact contradictions, scope challenges, and provisional gains

    resolve source errors and derive justified conditional refinements
    rescreen each revised scope and retain the parent counterexamples
    execute independent audits on informative held-out questions for the revision
    record admission decisions and unresolved semantic questions

    if a rule or evidence revision is admitted
        create its versioned candidate transition
        replay the complete population under that transition
        validate the changed assignments, exceptions, and receipt history

    record direct gain, propagation, reopened cells, and remaining uncertainty
    persist the candidate, ledger, reports, and exact next eligible work

    if release validation passes
        activate the completed candidate atomically
        finish with the release receipt
    if useful rules await semantic review
        present their bounded decisions and continue independent work
    if the declared rule search has reached a fixed point
        continue with informative residual teaching
    if no useful question has available evidence or an authorized solver
        report the exact missing information and checkpoint
```

Every successful teaching step becomes input to rule discovery even during residual cleanup. A newly discovered condition can restore broad propagation late in the run. The tail is relative to the current representation, evidence, and searched rule language.

Only questions with unchanged inputs and no new diagnostic purpose are suppressed as duplicate work. A changed dependency can reopen a question. Durable visit state and exact request receipts make interruptions resumable without silently discarding earlier unfinished entries.

## 11. Persist enough state to reproduce each transition

Use existing storage and replay machinery where its contracts match. The following records can live in files or transactional tables, with content hashes and a manifest joining them.

| Record | Minimum contents |
| --- | --- |
| Run manifest | Population, basis, source hashes, rules, curriculum, budgets, validation contract, parent candidate |
| Evidence ledger | Full native record identity, competence, scope, review, and lineage |
| Teaching ledger | Exact question, admissible alternatives, response, evidence, model/protocol identity when applicable, dependency versions, disposition |
| Rule ledger | Mechanism, warrant, direction, guard, versions, evidence roots, counterexamples, audit and admission history |
| Surprise ledger | Exact object and bank, expectation, observation, competing proofs, type, proposed remedy, final disposition |
| Stage report | Eligible population, isolated and joint deltas, provisional gains, collisions, and complete-search status |
| Transition receipt | Added, specialized, suspended, or corrected rules/evidence, archived receipts, changed cells, and hashes |
| Validation receipt | Replay, cohort preservation, semantic outcomes by class/bank, and runtime compatibility |
| Resume state | Finished and unfinished work, unresolved decisions, dependency invalidations, and the next executable operation |

Bulk propagation can produce many cell receipts from one admitted rule and its per-cell applicability witnesses. Human review attaches to the mechanism, boundaries, and unresolved cases. The resulting assignments remain individually traceable.

The hand-review packet for a semantic question should fit the decision. It contains the exact definition, target bank and alternatives, relevant source context, current other-bank values, the competing derivations, the proposed discriminating condition, and its measured population impact. A broad change to the representation goes to the domain owner. Routine execution follows the already authorized contract.

## 12. Determine when to continue, pause, or publish

Every epoch reports the fixed population denominator, assigned and unknown cells, explicit zeros, contradictions, unreviewed provisional assignments, solver limits, and semantic audit outcomes per bank and class. Report application-weighted coverage beside ordinary coverage. Review work and model calls remain separately costed.

Use the observed sequence of marginal gains to decide the next kind of work. High propagation yield supports another rule-discovery round. Repeated exceptions with a shared feature support specialization. Low gains after the declared proposal search support direct residual teaching. A model failure rate or input-identity problem calls for repairing that mechanism. These decisions follow measured records.

"Complete enough" must have a declared meaning in the domain adapter. It can describe a useful construction checkpoint, a sparse release, or a fully encoded artifact. GSE's sparse release contract requires the complete declared definition cohort and permits open bank domains. Each published round preserves its remaining lexical uncertainty for subsequent construction.

A usability checkpoint is a frozen measurement boundary inside this same construction process. Declare the intended language operations and their required distinctions, test their complete consumer paths, and retain lexical ambiguity and unassigned coordinates as explicit outcomes. Grounding, grammatical composition, reference resolution and lexical assignments have separate contracts; a feature represented at another scale need not be duplicated in the word signature. A correct stored assignment that no production consumer can select remains a runtime integration obligation. Keep the active artifact and one rollback under the existing retention policy; a capability manifest does not require another full database copy.

For the checkpoint foundation pass, inventory the full representation basis and every prime/unit correspondence. Each row identifies its exact source meaning, lexical identity, word/sentence/hierarchy target, own-coordinate claims, cross-bank derivations and unresolved projection questions. Apply what an exact source or justified semantic derivation actually establishes. A combinatorial frame does not supply all the head word's banks, and a proposed coordinate correspondence is not a complete signature. Review unseeded coordinates explicitly: observed-pair discovery cannot propose an entirely unobserved consequent merely from its absence. Prioritize this basis coverage alongside frequent senses and high-leverage rule boundaries, then feed the resulting specification into the same propagation, challenge, refinement and replay loop.

Checkpoint diagnostic cases used to select the next work are discovery/development data. Retain them as regression controls, and reserve fresh identities, source lineages or language cases for the next independent semantic test. Do not retrospectively call a successful diagnostic a held-out confirmation. Record whether an audit withholds the proposed answer, whether its model is shared with the teacher, and which evidence roots it shares. The next phase starts from the actual validated artifact; historical results are not re-labelled under the revised method.

The GSE release checks cover the following obligations.

- Every requested word and definition is accounted for. Assigned coordinates have justifications, and open domains retain their alternatives. Complete publication also requires every lexical coordinate to be assigned.
- Prime encodings and component hierarchy satisfy the approved representation.
- Contradictions and conditional exceptions have their recorded dispositions, with complete support searches where required.
- Source, rule, and model evidence replay under their respective versions.
- Independent semantic checks report identified, abstained, and wrong outcomes on the supplied controls. Complete publication requires audit coverage across the basis.
- The ordinary runtime consumers accept the candidate and preserve the required grammatical operations.
- The candidate is activated atomically with a rollback identity after validation succeeds.

The final report names remaining uncertainty or limitations in the validation evidence. A semantic audit establishes its measured scope. Exact structural replay establishes reproducibility and consistency under the recorded evidence and rules.

## 13. GSE implementation inventory and integration order

**Current engineering authority, reconciled 2026-11-23.** The executable GSE-01 sequence is
[CP-01–CP-08 in the existing construction design](../../../../GSE/docs/program/LEXICON_CONSTRUCTION_DESIGN.md#engineering-execution-one-checkpoint-and-a-continuing-learner),
with implementation tasks in the existing
[lexicon-symbolic-foundation change](../../../../GSE/openspec/changes/lexicon-symbolic-foundation/tasks.md).
The production state/learning package is `GSE/curation/lexicon_builder/`; the upstream
`GSE/lexicon_builder/` constructor has a distinct 58-coordinate authored-silence contract, not an
alternate default for the active 56 ordinary banks. Reuse compatible mechanisms through explicit
adapters. The inventory below preserves the earlier component audit; it is not a second build plan.

The connected controller still needs discoveries and reviewed challenges to become subsequent
work automatically, exception refinement to enter renewed audit/replay, joint-space measurements
to reach the equal-budget acceptance decision, and resume to work with one bounded working head.
The usable checkpoint adds a frozen common-word NLP workload to the existing full replay and sparse
publication gates. Once that workload passes, the same learner continues from the installed sparse
release. These integration requirements are not established by successful fixed-family epochs.

Paths in this section are relative to the named repository root. The inventory comes from source inspection on 2026-11-11 and the saved construction receipts.

| Capability | Existing implementation | Work needed for this procedure |
| --- | --- | --- |
| Native evidence and definition identity | GSE `external_sources`, `lexicon_builder/evidence.py`, `wordnet_identity.py`, `source_enrichment.py` | Continue integrating exact source features through these contracts |
| Joint constraint resolution | GSE `lexicon_builder/engine.py` and `resolution.py` | Reuse for all teaching, staging, migration, and replay |
| Typed model completion and durable scheduling | GSE `completion.py`, `model_protocol.py`, `model_batch.py`, `scheduling.py` | Add the curriculum strata and measured branch consequences |
| Reviewed evidence export | GSE `reviewed_export.py`, version 2 input with legacy replay | Native/anchor evidence is available directly; keep its proof and the model review distinct |
| Proposals and held-out direct audits | GSE `reviewed_patterns.py` and `grounded_rules.py`, including native-premise pairs, grounded chains, and explicit conjunctions | Expand the declared proposal vocabulary from reviewed challenges and retain each new warrant |
| Corpus staging | GSE `scripts/stage_lexicon_coherence.py` and the epoch controller's migration forecast | Align the general staging path with the epoch forecast's explicit model-receipt retirement simulation |
| Local conditional exception handling | GSE `resolution._resolve_ordinary` and exact source reviews in `rule_revisions.py` | Generalize recurring exact cases into warranted conditions and link them to the persistent surprise ledger |
| Admission | GSE `rule_admission.admit_records` and joint `rule_revisions.py` packages | Add combined audits for proposals that need each other's premises |
| Versioned migration | GSE `rule_migration.py` and `rule_history.py` replay additions, retirements, and reviewed exceptions together | Add source corrections to the same transition contract |
| Grounded chain proposals | GSE `grounded_rules.py` and `epoch.mine_scope_chains`, alongside Regenesis `significance.propose_rules_grounded` | Expand audited transfer beyond the witnessed typed scopes |
| Guard induction | Regenesis `promotion_ledger.impute_guard_candidates` and GSE `scripts/refine_lexicon_pattern.py` | Expand the searchable guard language and add other verified source predicates with explicit membership semantics |
| Corpus iteration | GSE `epoch.run_arm` and `scripts/run_lexicon_epochs.py`, alongside Regenesis `promotion_ledger.corpus_fixpoint` | Broaden automatic family discovery and exception scheduling beyond the declared epoch plans |
| Release validation | GSE `validation.py`, `evaluation.py`, `publication.py` | Retain the full-population contract and extend replay to the new revision history |

The implementation audit distinguishes completed repairs from the remaining integration work.

The persistent GSE epoch controller selects an eligible question under a pinned curriculum, commits a bounded ruling, derives a reviewed proposal, audits disjoint senses, migrates the admitted rule, and selects again from the resulting domains. Its forecasts simulate retirement of affected model assertions and are checked against the committed domain delta. Equal-budget comparisons retain the shared plan, model, source inventory, and question budget. Each plan still declares its hypothesis language and semantic warrants. The controller supplies a reproducible learning loop within that declaration. [Epoch controller](../../../../gse/gse/curation/lexicon_builder/epoch.py) · [Controller entry point](../../../../gse/scripts/run_lexicon_epochs.py)

Native scope predicates pass through the same definition identity, source evidence, resolver context, and replay path. The Wiktionary anatomy extension reuses the existing genus and attachment witness, with a separate BODY premise, for a candidate WANT rule. Its regression fixture exercises teaching, audit, migration, and replay while retaining unresolved mental-content and unsupported-source controls. New predicates therefore extend the existing rule language through its normal consumers. [Scope and replay tests](../../../../gse/tests/test_lexicon_epoch.py)

**Source-backed premises now enter discovery.** Version 2 of the reviewed-pattern input lets `guarded_patterns` use a replayed native/anchor baseline for a missing discovery premise. Automatic pair discovery also combines an existing baseline singleton with a reviewed target ruling. The report retains the baseline proof, rule fingerprint, and model review separately. It emits an unapproved observation; the rule's semantic warrant remains an admission obligation. Version 1 inputs retain their historical discovery semantics so old admission receipts can still be reproduced. The real CLI fixtures verify that the model is asked only about the unresolved target. [Premise-discovery tests](../../../../gse/tests/test_lexicon_builder_discovery_premises.py)

Guarded discovery can also reuse a baseline conclusion already justified by native evidence, anchors and admitted rules. Its `consequent_witness` retains the proof and baseline rule digest without inventing a model ruling. Unknown conclusions, explicit zeros, conflicts and contrary signs remain distinct. The qualified-stative source round composes this path with the existing exporter and audit entry points; the general epoch scheduler still needs automatic selection of such seeded continuations. [Source-proof discovery tests](../../../../gse/tests/test_lexicon_builder_reviewed_source_guards.py)

**Population staging now declares its inference semantics.** Version 2 requires `FORWARD_PRIOR` or `RELATIONAL_CONSTRAINT`. The relational path considers every definition and uses the same allowed-row solver as migration, including deductions that constrain an unknown antecedent. It loads full source evidence in bounded cohorts through the existing completion context index. The report retains exact conditional-conflict receipts and supported gains outside the withdrawn component. A forward-only stage explicitly requires a separate relational audit before relational installation. [Staging contract tests](../../../../gse/tests/test_lexicon_coherence_relational_stage.py)

The model-context transition has its own verification obligation. Migration archives active model receipts within a new rule's typed scope before reclosure. The general population stage evaluates current assertions, while the epoch forecast simulates the affected model-assertion retirements. The epoch migration then checks the exact resulting domain delta against that forecast. Extending this retirement-aware contract to the general population stage remains integration work.

**Review exceptions explicitly.** `admit_records` still checks positive discovery and held-out audits. `rule_revisions.py` compiles reviewed in-scope WordNet definition exceptions into exact applicability exclusions, including any that the warrant requires. The revision event retains the counterexample and source proof. Migration runs the full revised set together and refuses remaining unexplained conditional conflicts. The current exception adapter requires exact WordNet identity. A broader reusable exception condition needs a separately justified rule.

Revision format 2 additionally supports unresolved audit reservations through `rule_reservations.py`. It reuses exact native WordNet or Wiktionary identity witnesses, requires a valid null audit on an open target, and retains the source-backed review. A warranted child can require named reservations, which must be supplied in its atomic revision. Migration verifies preservation of each reserved domain, and replay preserves the historical evidence after later independent teaching. Signed counterexamples continue through the existing exception contract. [Reservation and replay tests](../../../../gse/tests/test_lexicon_builder_rule_reservations.py)

**Connect teaching and specialization back into execution.** Completion, reviewed export, refinement, audit, admission, and migration expose separately resumable stages. The atomic refinement command re-exports teaching from the pinned candidate, requires a reviewed observed pair, and uses the Regenesis learner on exact typed witnesses. Its report carries the rejected parent, opposing domains, candidate guards, and population counts. A reviewed guard can become a warranted child in the existing audit and migration path. Regenesis's narrative `corpus_fixpoint` returns `specialized` proposals from its finishing step. GSE's persistent epoch controller repeats teaching, audit, and propagation across declared families. Automatic scheduling of newly imputed revisions and reconsideration of reopened residuals across broader guard languages remain integration work.

**Make curriculum breadth measurable.** An epoch must report retained teaching by bank, sign, independent definition family, and reviewed status. Repeated correct zeros can still leave the bank interactions and boundary conditions underdetermined. Keep native constraints and archived decisions in their own counts. Use this census together with branch consequences and rule-scope discrimination to choose the next high-use, boundary, and coverage questions. The census diagnoses what the teaching can support; it is never a target distribution that licenses inventing signs.

Implement these contracts before treating a broad second stage as an admitted population migration. Use one end-to-end fixture that teaches a coordinate, derives a useful rule, encounters a genuine local contradiction, learns a typed refinement, reapplies it across several independent definitions, and reproduces the final candidate from the original evidence. Add adversarial cases for unknown versus zero, incorrect source identity, alias leakage, cyclic support, stale model context, rule-order changes, interrupted writes, and an unseen near counterexample. The expected artifact includes both the correct assignments and the preserved unresolved cases.

## 14. Existing commands and the first continuation

The existing entry points can be composed while the remaining contracts are implemented. Each stage uses a fresh output path and a manifest identifying its inputs. Run temporary workers through the local owned-process wrapper when operating on Rohan's machine.

| Operation | Existing entry point |
| --- | --- |
| Build or complete a bounded residual | `python -m gse.curation.cli.commands` with `build` or `complete` |
| Export explicitly reviewed candidate evidence | `python -m scripts.export_lexicon_patterns --candidate … --selection … --input … --report …` |
| Audit reviewed proposals through bounded questions | `python -m scripts.audit_lexicon_patterns --input … --report … --model … --max-model-calls …` |
| Stage coherence proposals with explicitly declared forward or relational semantics | `python -m scripts.stage_lexicon_coherence --candidate … --manifest … --report …` |
| Impute and screen atomic guards for a reviewed pair | `PYTHONPATH=<Regenesis checkout> python -m scripts.refine_lexicon_pattern screen --candidate … --selection … --antecedent BANK SIGN --consequent BANK SIGN --output …` |
| Prepare a disjoint withheld audit for a reviewed guard | `python -m scripts.refine_lexicon_pattern prepare-audit --candidate … --selection … --refinement … --review … --output …` |
| Admit and migrate one rule under the existing additive contract | `python -m scripts.migrate_lexicon_rule --candidate … --output … --input … --audit … --review … --report …` |
| Apply a joint revision with exact reviewed exceptions | `python -m scripts.migrate_lexicon_revision --candidate … --output … --plan … --report …` |
| Validate and assess release readiness | `validate_build`, `evaluate_build`, and `publication_readiness` through their existing consumers |

The saved first-stage report is a reproducible starting example. It scanned 401,596 definitions and 22,489,376 bank cells. Fourteen narrowed proposals yielded 284 provisional singleton assignments across 259 definitions, including 226 provisional WANT zeros. It recorded 450.13 bits of marginal domain-potential reduction, zero formal contradictions within those staged scopes, and 35 scope-challenge entries. Its authority is `UNADMITTED_READ_ONLY_STAGE`. These are measurements from that saved report. [Stage report](../../../../gse/docs/readings/2026-11-01-lexicon-alias-identity/coherence-stage-001-report.json), [verification receipt](../../../../gse/docs/readings/2026-11-01-lexicon-alias-identity/coherence-stage-001-verification.json)

The [implementation audit](../../../../gse/docs/readings/2026-11-11-lexicon-learning-loop/LEARNING_LOOP_AUDIT.md), [relational stage](../../../../gse/docs/readings/2026-11-11-lexicon-learning-loop/relational-stage-report.json), [computed comparison and teaching census](../../../../gse/docs/readings/2026-11-11-lexicon-learning-loop/corpus-comparison.json), and [review queue](../../../../gse/docs/readings/2026-11-11-lexicon-learning-loop/surprise-ledger.json) record the subsequent work. The review queue preserves exact definition IDs and distinguishes source-premise repair from a missing rule condition. Its hypotheses remain unadjudicated.

The ALIVE cycle uses the monetary senses of dollar, cent, and euro as a bounded discovery cohort. The teaching requests are exact definition–bank questions on a copy of the candidate, ordered by the pinned Zipf schedule. Explicit reviews admit those receipts to discovery. The population screen rejects the unguarded GOOD implication on the supported opposing domains and emits four atomic ancestry candidates. The source review selects the native monetary-unit scope, and `prepare-audit` translates that exact guard into one withheld audit input, checking distinct WordNet synsets across teaching and audit. The original parent and its counterexamples stay in the refinement report. [Teaching report](../../../../gse/docs/readings/2026-11-11-lexicon-learning-loop/alive-teaching.json), [refinement report](../../../../gse/docs/readings/2026-11-11-lexicon-learning-loop/alive-refinement.json), [scope review](../../../../gse/docs/readings/2026-11-11-lexicon-learning-loop/alive-refinement-review.json)

If the local transport refuses an audit request for context length, preserve the failure receipt and retry the same request ID and output schema with a sufficient context window. Revalidate retained answers by replaying their original request, schema, raw response, and transport identity. A resource refusal supplies no semantic counterexample. Admission consumes the resulting complete audit alongside the explicit scope warrant.

In the executed cycle, 14,825 definitions opposed the unguarded parent. All six held-out audits agreed with the child, including two requests retried at 65,536 tokens. The additive migration reclosed 401,596 definitions and validated both preflight and postflight with complete support search. It retired the three teaching receipts and derived ALIVE=0 symbolically across 226 definitions, adding 223 assignments beyond the teaching stage. The checkpoint still has 22,085,312 unresolved cells and zero conflicted cells. Its release gate remains closed. [Initial audit](../../../../gse/docs/readings/2026-11-11-lexicon-learning-loop/alive-refined-audit.json), [completed audit](../../../../gse/docs/readings/2026-11-11-lexicon-learning-loop/alive-refined-audit-retry.json), [migration receipt](../../../../gse/docs/readings/2026-11-11-lexicon-learning-loop/alive-migration.json)

The comparison with the pre-teaching candidate verified 226 changes, each from the open ALIVE domain to the singleton zero in the reviewed scope. All opposing domains were preserved, no retired receipt left a reopened cell, and the active pointer retained its initial hash. This comparison records 358.20 bits of marginal domain-potential reduction. [Cycle verification](../../../../gse/docs/readings/2026-11-11-lexicon-learning-loop/alive-cycle-verification.json)

The joint BODY cycle used a Zipf-ordered teaching cohort across exact native linear and monetary units. Five teaching answers committed before interruption. Four source-supported zeros entered discovery, and the fifth was reconsidered because the exact length sense of *head* defines its magnitude using a body part. Eight disjoint held-out answers agreed. The British-pound request timed out without a ruling, so the audit recorded an operational substitution with the former-drachma sense. The two-rule packet required ten exact linear-unit exceptions with constitutive bodily standards. Full preflight and postflight replay passed across 401,596 definitions. The BODY cell for *head* reopened, and the candidate's coverage reports 22,084,997 unresolved cells and zero conflicted cells. [Teaching checkpoint](../../../../gse/docs/readings/2026-11-11-lexicon-learning-loop/joint-teaching-checkpoint.json), [joint revision plan](../../../../gse/docs/readings/2026-11-11-lexicon-learning-loop/joint-body-revision-plan.json), [migration receipt](../../../../gse/docs/readings/2026-11-11-lexicon-learning-loop/joint-body-migration.json)

The full comparison found 315 new BODY zeros in the reviewed scopes. These were the only changes relative to the pre-teaching candidate. The active pointer and parent candidate matched their starting hashes. [Joint cycle verification](../../../../gse/docs/readings/2026-11-11-lexicon-learning-loop/joint-body-verification.json)

The resumed BODY worklist first checked the sixteen original questions against the joint candidate. Twelve already had supported zeros. The four still open belonged to the ten reviewed anatomical-standard exceptions. A bounded, Zipf-ordered typed probe obtained ten positive BODY answers. Each answer was checked against the exact exception source before the completion writer regenerated its request and consumed the saved answer. This separates a disputed model ruling from the independently reviewed definition that warrants a replacement. [Resumption plan](../../../../gse/docs/readings/2026-11-11-lexicon-learning-loop/unit-banks-probe-plan.json), [exception reviews](../../../../gse/docs/readings/2026-11-11-lexicon-learning-loop/body-exception-model-review.json)

The measurement-unit audit tested QUANTITY=+1 and a scoped implication from QUANTITY=+1 to WANT=0. The full population stage found 367 QUANTITY fills and 227 standalone WANT fills, plus 367 additional WANT fills from applying both rules together. Six withheld QUANTITY answers agreed. The primary WANT audit agreed twice and returned +1 in four cases. A second local model returned 0 on all four identical requests. The audit retains these disagreements separately from solver contradictions, of which the stage found none. Its QUANTITY scope review includes two native information-unit senses and separately identifies their derived spellings outside the native guard. Both rules remain provisional. [Population stage](../../../../gse/docs/readings/2026-11-11-lexicon-learning-loop/unit-banks-stage-report.json), [typed audit](../../../../gse/docs/readings/2026-11-11-lexicon-learning-loop/unit-banks-audit.json)

All four WANT disagreements occurred with QUANTITY still open. The paired probe on the liquid-unit sense of *cup* held the model and request format fixed and supplied QUANTITY=+1 only in the audit condition. The model returned WANT=+1 in both conditions. This case shows that supplying the premise alone does not resolve the disagreement. Its exact definition gives a conventional capacity, and the two models' answers remain separate evidence in the audit. [Premise probe](../../../../gse/docs/readings/2026-11-11-lexicon-learning-loop/want-quantity-premise-probe.json)

The resumed candidate replayed all 401,596 definitions with complete support search. Its only domain changes were the ten reviewed BODY assignments from open to +1. It still has 22,084,987 unresolved cells, and the active pointer matched its starting hash. [Resumption verification](../../../../gse/docs/readings/2026-11-11-lexicon-learning-loop/body-exception-resumption-verification.json)

The remaining first-stage proposals can consume their evidence in this order.

1. Consume the six challenge groups in the surprise ledger, checking the upstream premise before asking about its downstream target.
2. Use the repaired native-premise discovery path and complete independent audits for the justified first-stage rules.
3. Express broader families as mechanism proposals, including the extra conditions exposed by those challenges.
4. Stage those families jointly with the same inference semantics that their candidate migration will use.
5. Review actual contradictions and audit the boundary conditions, preserving the useful justified scopes.
6. Admit the supported revisions through the versioned exception-aware path, then replay and measure the population.
7. Select the next Zipf/contrast/coverage teaching batch from the resulting residual.

This sequence can be resumed from its receipts. It provides concrete work for each epoch while exposing the semantic decisions that still require domain judgment.

### Publishing successive sparse GSE rounds

Sparse release is an explicit artifact contract. GSE keeps its fixed definition cohort, representation, evidence lineage, and exact prime links. A release may carry open coordinate domains. The release audit checks complete replay, conflicts, model scope, and the supplied semantic controls. It reports abstentions distinctly from explicit zero and refuses wrong known labels. Runtime checks exercise grounded definition selection, ambiguity, and grammar. Exact WordNet evidence supplies a token's definition only when contextual witnesses support it. [GSE storage and runtime contract](../../../../gse/docs/program/LEXICON_CONSTRUCTION_DESIGN.md#storage-runtime-and-verification)

Use the active artifact and pointer digests as the next plan's baseline. Run the epoch controller's `run` phase with `--publish-sparse-to <new-snapshot>` and `--release-gold <audit-labels>`. A changed round passes through the runtime audit and sparse publisher. Both the candidate digest and starting pointer are pinned through promotion. Record the release receipt and use the published artifact as the next baseline. Comparison runs retain their candidate snapshots through replay and verification. Their frozen inputs, audit records, and results remain the reproduction record. [Epoch runner](../../../../gse/scripts/run_lexicon_epochs.py)

Keep the active sparse lexicon, its immediate predecessor for rollback, and the evidence receipts. After verifying the new active artifact and rollback, retire older generated checkpoints once their standalone and database-only audit records are preserved. Newly created production epoch runs retire their teaching and candidate databases after publication verifies the active successor. The source revision command also accepts `--publish-sparse-to` and `--release-gold` during `apply`, using a temporary working database. An explicitly requested `--output` remains a persistent candidate for separate inspection. Keep source corpora and typed receipts when retiring historical databases. Use the recorded inputs and replay commands to reconstruct a retired candidate's semantic state. Byte-for-byte inspection requires a retained copy. [Source revision command](../../../../gse/scripts/revise_lexicon_wiktionary_anatomy.py)

## References and adaptation notes

The theoretical instrument is SSL's constraint-resolution and teaching-dynamics account, extended by significance-weighting's corpus induction, exception specialization, and recomputed marginal coverage. GSE supplies the first worked domain and implementation. The proposed controller, scheduling tie-breaks, shared outcome vocabulary, and cross-project adapter contracts in this document are engineering specifications derived from that application.

- [Semantic Specification Learning](../Semantic_Specification_Learning/01_PAPER_SKELETON.md), especially §§2.5, 3, 4, and 7.
- [Semantic Completeness Equation companion](../Semantic_Specification_Learning/04_SOCRATIC_SEPARATION.md).
- [Significance-weighting](../SIGNIFICANCE_WEIGHTING.md), especially §§7b and 10–16.7.
- [Exact Specification Learning](../Semantic_Specification_Learning/06_EXACT_SPECIFICATION_LEARNING.md), for typed residuals and the distinction between an instrument's specification and its measured execution.
- [Structured Web Knowledge Extraction](STRUCTURED_WEB_KNOWLEDGE_EXTRACTION.md), for typed evidence acquisition and bounded model roles.
- [Persistent Knowledge Grounded Databases](PERSISTENT_KNOWLEDGE_GROUNDED_DATABASES.md), for evidence lineage, correction history, and reproducible derivation.
- [GSE founder instructions](../../../../gse/docs/program/LEXICON_FOUNDER_WORDS_2026-10-24.md) and [construction design](../../../../gse/docs/program/LEXICON_CONSTRUCTION_DESIGN.md).
- [GSE reviewed-rule admission](../../../../gse/gse/curation/lexicon_builder/rule_admission.py), [migration](../../../../gse/gse/curation/lexicon_builder/rule_migration.py), and [conditional resolver](../../../../gse/gse/curation/lexicon_builder/resolution.py).
- [Regenesis promotion ledger](../../../../Regenesis/regenesis/promotion_ledger.py) and [significance implementation](../../../../Regenesis/regenesis/significance.py).

Cross-repository links resolve within the local Projects directory. An exported copy should carry a repository-root map or substitute accessible repository URLs. Each new domain supplies its own adapter and evidence policy, including the semantics of zero, the role permitted to model decisions, and the completion contract.
