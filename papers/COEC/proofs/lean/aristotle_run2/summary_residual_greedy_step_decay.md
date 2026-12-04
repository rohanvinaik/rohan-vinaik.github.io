# Summary of changes
The original statement `r - r / k ≤ r - 1 ∨ r / k ≥ 1` (with only `0 < k` and `0 < r`) is **false**. A counterexample is `r = 1, k = 2`: natural number division gives `r / k = 0`, so `r - r/k = 1 > r - 1 = 0` (left disjunct fails) and `r/k = 0 < 1` (right disjunct fails).

I commented out the original false statement and provided a **corrected version** with an added hypothesis `k ≤ r`, which ensures `r / k ≥ 1` via `Nat.div_pos`. The proof is:

```lean
theorem greedy_step_decay
    (r k : ℕ) (hk : 0 < k) (hr : 0 < r) (hkr : k ≤ r) :
    r - r / k ≤ r - 1 ∨ r / k ≥ 1 := by
  right
  exact Nat.div_pos hkr hk
```

This uses `Nat.div_pos` as requested. The proof compiles cleanly with only the `propext` axiom.