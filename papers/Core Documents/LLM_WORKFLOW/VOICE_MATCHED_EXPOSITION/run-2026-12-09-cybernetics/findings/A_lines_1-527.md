# Fidelity reader A, chapter lines 1-527 (line numbers of the v1 draft)
1. L260-264: the "Second-order means ... made workable by the designer's second loop ..." sentence is the OPTION TEXT he
   chose, not words he wrote; "second loop" is the lead's/Claude's wording (NEW_IDEAS.md:958, Claude block). Fix: "he
   chose 'Both, joined', the option worded: ..." and keep his own word to "Both, joined"; his developmental "Yes" is
   rulings.md:946-948.
2. L392, L394: Homeostat glossed as "an engine for diagnosing mechanisms". Source README:15-21: it reads "the single
   coupled mechanism underneath a set of symptoms" and "produces hypotheses to interrogate, not diagnoses". Fix the gloss.
3. L399: Mac Pro decides "when the Captain cannot be reached at all" — too strong. Source rulings.md:617-619 "until and
   unless it's not active". Fix: "when the Captain is not active" (his gloss of not active, rulings ~:621, may be quoted).
4. L417-419: implies he approved the equations with "Yes, but also quickly get codex to work on the actual math". He
   approved the MAPPING and asked for Codex's math (rulings.md:923-925); then the lead's readings of the seven choices of
   Codex's math got "Good. Agreed" (:926-933); the revised spec "Yes please, looks good" (:939). Equations are Codex's.
5. L432-433: the quote "because resetting it would erase the effect the controller is meant to see" is the spec's/Codex's
   (design.md R-DYN-9; dynamics-codex.out:41), placed beside "the designer's integral". Attribute it to the
   specification, or quote his own "I'm being literal with the 'integral' thing" (rulings.md:911-912).
6. L439-440: "small and not zero, by the designer's correction" — it is a reading the lead made of Codex's choice (0) that
   he approved ("Good. Agreed"). Fix: "by a reading the designer approved".
7. L458-469 Figure 3: "W and D, re-anchored from what the nodes report" contradicts R-DYN-9 (D is never overwritten by an
   observation; only advanced by the law or replayed from a checkpoint). Fix: "W re-anchored from what the nodes report;
   D carried and advanced by its law".
8. L342-346: COEC's ΔI(S,C) = H(S) − H(S|C) said to be "the quantity OBJ calls structure's information". OBJ
   (what_an_object_is.md:473-483) defines structure's information differently (H0(X) − H(X) ...). Merged papers. State each
   in its own setting, or mark as "the account here reads these as the same idea".
9. L350-352: Monty Hall "moves the chance from the door you hold to the door you do not (OBJ §1.5)" — OBJ :516-524 says
   the pair's two chances in three stay where they were and rest on the one door left. Fix the paraphrase.
11. L342-343, L359-363: ΔI ≥ 0 called stated with a Jensen proof; coec-proofs-roadmap.md:165, 246-248 lists "Proof 4:
    Information Gain Non-Negativity" PRE-PROVED in Lean with its OWN conditionalEntropy definition. Keep "stated" for the
    Foundations text and add one clause naming the Lean-checked version in its separate setting; do not reconcile.
12. L493-499: quoted "self-certification becomes self-control" does not exist; sources write "self-certification →
    self-control" (PAPER_SKELETON.md:51,146; RESULTS.md:361). Fix the quotation.
13. L522-523: "has not yet identified a law from real data" is the thesis-wide status (14-kami.md:766), joined to the wear
    row (:776 "designed ... not yet measured"). Separate the two.
14. L475-482 status block: where it says profiling of the five nodes was run, add that the swap-knee sweep did not complete
    (README 10.1: "swap knee not obtained (sweep failed live on all five)"). Task 12.3 is committed (9bcbdede, verified by
    the lead) though README still says pending: state "removed (commit 9bcbdede)".
