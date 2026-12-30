import Mathoverflow21003

/-!
# Formal audit of `Mathoverflow21003.not_mathoverflow_21003`
-/

example : ¬ Mathoverflow21003.Mathoverflow21003Statement :=
  Mathoverflow21003.not_mathoverflow_21003

/--
info: 'Mathoverflow21003.not_mathoverflow_21003' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Mathoverflow21003.not_mathoverflow_21003
