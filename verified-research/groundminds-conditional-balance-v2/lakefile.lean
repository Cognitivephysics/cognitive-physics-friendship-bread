import Lake
open Lake DSL

package «GROUNDMINDS_Conditional_Balance_V2»

require mathlib from git
  "https://github.com/leanprover-community/mathlib4.git" @ "v4.24.0"

@[default_target]
lean_lib «GROUNDMINDS_Conditional_Balance_V2» where
  roots := #[`GROUNDMINDS_Conditional_Balance_V2]