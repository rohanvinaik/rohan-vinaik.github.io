import Mathlib

theorem pigeonhole_cover
    (r k : ℕ) (hk : 0 < k) :
    r ≤ k * (r / k + 1) := by
  linarith [ Nat.div_add_mod r k, Nat.mod_lt r hk ]