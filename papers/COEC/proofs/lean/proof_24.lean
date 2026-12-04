import Lake
open Lake DSL

package coec where
  leanOptions := #[⟨`autoImplicit, false⟩]

require "leanprover-community" / "mathlib" @ git "v4.28.0"

@[default_target]
lean_lib proof_24 where
  globs := #[.one `proof_24]
