import Apollyon
import Aeneas

open Aeneas.Std Result Error
open apollyon

-- The main function always succeeds without errors.
theorem main_succeeds : ∃ (u : Unit), apollyon.main = .ok u := by
  simp [apollyon.main]
  -- The computation succeeds with unit value
  use ()
  rfl
