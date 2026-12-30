import Mathlib

/-!
# Target statement: MathOverflow 21003 (negation of polynomial bijection `ℚ² → ℚ`)

Matches `FormalConjectures/Mathoverflow/21003.lean` (`Mathoverflow21003.mathoverflow_21003`)
verbatim using only `Mathlib`.
-/

namespace Mathoverflow21003

/-- Exact proposition type of `Mathoverflow21003.mathoverflow_21003` in `formal-conjectures`. -/
abbrev Mathoverflow21003Statement : Prop :=
  ∃ f : MvPolynomial (Fin 2) ℚ, Function.Bijective fun x ↦ f.eval x

end Mathoverflow21003
