import Lake
open Lake DSL

package coec where
  leanOptions := #[⟨`autoImplicit, false⟩]

@[default_target]
lean_lib «COEC» where
  roots := #[`proof_20]
  srcDir := "."

require mathlib from git
  "https://github.com/leanprover-community/mathlib4" @ "v4.28.0"
