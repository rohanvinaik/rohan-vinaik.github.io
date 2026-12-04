# Summary of changes
Filled the `sorry` in `sheaf_gluing_global_kill` in `residual_sheaf_gluing_global_kill.lean`. The proof uses `Finset.Subset.trans` with `Finset.biUnion_mono`, exactly as suggested:

```lean
exact hCover.trans (Finset.biUnion_mono fun _ _ => hLocalSC _)
```

This chains the hypothesis `hCover : globalMutants ⊆ univ.biUnion localMutants` with `biUnion_mono` applied to `hLocalSC` (each `localMutants i ⊆ localSuite i`) to conclude `globalMutants ⊆ univ.biUnion localSuite`. The file builds successfully with no sorries remaining.