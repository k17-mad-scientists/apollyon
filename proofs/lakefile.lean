import Lake
open Lake DSL

package «apollyon-proofs» where
  -- add package configuration options here

-- Reference Aeneas from GitHub
-- Note: Using a specific commit for reproducibility
require aeneas from git
  "https://github.com/AeneasVerif/aeneas" @ "ed02ce975430aa2d45f61e38514adf14f8548599"
  / "backends" / "lean"

@[default_target]
lean_lib «Proofs» where
  -- add library configuration options here
