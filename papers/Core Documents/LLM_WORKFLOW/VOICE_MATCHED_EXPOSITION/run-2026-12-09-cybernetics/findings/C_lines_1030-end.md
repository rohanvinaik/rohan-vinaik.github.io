# Fidelity reader C, chapter lines 1030-end (v1 line numbers)
1. L1062-1066: the fourth "sentence of the module" ("Every conclusion retains premises, source and rule versions and its
   weakest support.") is from TrialLedger docs/THEORY_OF_THE_CASE.md:102, not coherence.py. Attribute correctly.
2. L1067-1069 + Table "Coherence": the monotonicity reason is the FILE's own (coherence.py:272-274 `close` docstring:
   "Intersection is monotone, so the fixed point does not depend on the order"), not the account's; it is also TESTED
   (tests/test_coherence.py:437-441, over a declared set of 2n orders, not all n!). The SquishOS spec records Codex's
   finding that TrialLedger's own nonempty-domain guard can make removals order-dependent in a conflicting case
   (design.md:405). State all three.
3. L1079-1080: the spec drops TrialLedger's guard because it "can make removals order-dependent in a conflicting case"
   (design.md:405), not "because an empty domain here is the certified result". Give the spec's reason.
4. L1084-1090 constructed example: (a) the single-node result holds at the INTERPOLATED level; at the known level (strict
   premises only) the picture differs (two nodes; with the fourth premise, one node, known, not a conflict). Say
   "interpolated". (b) in close_nodes a premise carries one node (decisions.py:547, 563); "the job's capability removes
   two nodes" is two premise records → 4! and 5! not 3! and 4!. State the example as abstract with that caveat, or recount
   with one premise per node.
5. L1116-1118: "certified ⊥ ... distinct from abstention" is in NEW_IDEAS.md:954-957 under "Shapes worth keeping (Claude,
   in conversation; for the operator to take or leave)" — Claude's shape, not his words; and the log does not say
   `certified_none`. Cite design.md:402 for certified_none; attribute the log bullet to Claude.
6. L1142-1143 and §6.3 close: TriageGeist removed the per-bank PHASE-DEVIATION features (triagegeist/.claude/CLAUDE.md:59-63,
   75-78); the confidence-weighted coherence boost stays (Tier A, :59). Say "phase features removed; the variance-based boost retained".
7. L1166-1173 + table §6.4: add that coec-proofs-roadmap.md:376, 386-388 records "Proof 9, Sheaf-cohomology gluing: FULLY
   PROVEN (Wayfinder) ... zero sorry" — a Lean proof of `sheaf_gluing_lemma`, which is NOT the iff of Theorem 10.2. Each in its own setting.
8. L1251-1252: "Both are single measurements, and the project's text says so" — true for the bake-off
   (CONSTRAINED_OUTPUT_AND_REASONING.md:625, n = 1); no such statement for the 4 B shell counter-case (:497-499). Restrict.
9. L1367-1368: the sentence "Information is not a substance; it is a constraint on possible states at a receiver." is the
   Soviet document's own gloss, not Bateson's; the doc attributes only "a difference that makes a difference" to Bateson
   (soviet:185-187). Fix attribution.
10. L1175-1179: OBJ's "at least two families ... a family counts once" is stated for the structure's word "one cell"
    (what_an_object_is.md:1238-1239), not committees in general. Narrow.
11. L1329-1330: "coherence and generative power" is the Rubber Duck paper's criterion (soviet:133-135); "theoreticism" is
    named separately. Don't fuse.
