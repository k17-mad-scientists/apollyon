import Lake
open Lake DSL

package «apollyon-proofs» where
  -- add package configuration options here

require aeneas from ".lake"/"aeneas"/"backends"/"lean"

@[default_target]
lean_lib «Proofs» where
  -- add library configuration options here
