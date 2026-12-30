import Theorems.PolynomialMaps
import Mathoverflow21003.Statement

/-!
# Disproof of MathOverflow 21003

There is no polynomial `f : MvPolynomial (Fin 2) ℚ` such that `fun x => f.eval x` is a
bijection `(Fin 2 → ℚ) → ℚ`.

Proved unconditionally from `Theorems.not_bijective_eval_rat` in `lsernau/abc-lean`
(commit `6b1a33c1a32933e35fb9584b09ac00f74f4eea16`, Lean `v4.36.0`).
-/

namespace Mathoverflow21003

private def pairToFinTwo : ℚ × ℚ ≃ (Fin 2 → ℚ) where
  toFun z := ![z.1, z.2]
  invFun x := (x 0, x 1)
  left_inv _ := rfl
  right_inv x := by
    funext i
    fin_cases i <;> rfl

/-- Disproof of `Mathoverflow21003.mathoverflow_21003`: no polynomial `f ∈ ℚ[X, Y]` induces a
bijection `ℚ² → ℚ`. -/
theorem not_mathoverflow_21003 :
    ¬ ∃ f : MvPolynomial (Fin 2) ℚ, Function.Bijective fun x ↦ f.eval x := by
  rintro ⟨f, hf⟩
  exact Theorems.not_bijective_eval_rat f (hf.comp pairToFinTwo.bijective)

end Mathoverflow21003
