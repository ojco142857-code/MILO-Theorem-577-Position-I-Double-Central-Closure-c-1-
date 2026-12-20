import Lake
open Lake DSL

package «Teorema577CierrePosIDobleCentral» where
  leanOptions := #[
    ⟨`autoImplicit, false⟩
  ]

require mathlib from git
  "https://github.com/leanprover-community/mathlib4.git" @ "v4.36.0"

@[default_target]
lean_lib «Teorema577CierrePosIDobleCentral» where
  roots := #[`Teorema577CierrePosIDobleCentral, `Teorema577CierrePosIDobleCentralVerificado]
