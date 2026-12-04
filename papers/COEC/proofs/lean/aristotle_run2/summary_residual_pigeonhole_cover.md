# Summary of changes
Filled the sorry in `residual_pigeonhole_cover.lean`. The theorem `pigeonhole_cover` proving `r ≤ k * (r / k + 1)` is now proved using `Nat.div_add_mod` and `Nat.mod_lt` with `linarith`:

```lean
theorem pigeonhole_cover
    (r k : ℕ) (hk : 0 < k) :
    r ≤ k * (r / k + 1) := by
  linarith [ Nat.div_add_mod r k, Nat.mod_lt r hk ]
```

The proof builds successfully with no sorries remaining. I also fixed the `lakefile.toml` format to be compatible with Lake 5.0.0 (the `name` key must be top-level, not under `[package]`).