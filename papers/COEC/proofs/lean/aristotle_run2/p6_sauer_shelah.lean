import Mathlib

/-- The original statement is false without a lower bound on `class_size`.
    Counterexample: class_size = 1, vc_dim = 10, n_inputs = 0 satisfies
    `1 ≤ 1^10` but `10 ≤ Nat.log 2 1 + 1 = 1` fails.
    We add the hypothesis `2 ^ (vc_dim - 1) ≤ class_size` which captures
    that the hypothesis class shatters a set of size `vc_dim`, giving
    at least `2^(vc_dim-1)` distinct concepts (a weaker form suffices). -/
theorem sauer_shelah_bound
    (class_size : ℕ) (vc_dim : ℕ) (n_inputs : ℕ)
    (_h_sauer : class_size ≤ (n_inputs + 1) ^ vc_dim)
    (h_lower : 2 ^ (vc_dim - 1) ≤ class_size) :
    vc_dim ≤ Nat.log 2 class_size + 1 := by
  contrapose! h_lower
  exact Nat.lt_pow_of_log_lt (by norm_num) (Nat.lt_pred_iff.mpr h_lower)
