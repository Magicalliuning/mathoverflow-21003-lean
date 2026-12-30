# Disproof of MathOverflow 21003: No Polynomial Bijection `ℚ² → ℚ` (Lean 4)

A complete, unconditional, axiom-clean Lean 4 (`v4.36.0`) disproof of **MathOverflow 21003**, matching verbatim the target statement `Mathoverflow21003.mathoverflow_21003` from [`google-deepmind/formal-conjectures`](https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/Mathoverflow/21003.lean):

```lean
theorem not_mathoverflow_21003 :
    ¬ ∃ f : MvPolynomial (Fin 2) ℚ, Function.Bijective fun x ↦ f.eval x
```

## Proof Architecture

Builds unconditionally on [`lsernau/abc-lean`](https://github.com/lsernau/abc-lean) (commit `6b1a33c1a32933e35fb9584b09ac00f74f4eea16`, MIT license, Lean `v4.36.0`, independently verified at [`https://math.mit.edu/~drew/abc-lean/`](https://math.mit.edu/~drew/abc-lean/)) via `Theorems.not_bijective_eval_rat` (Bresciani's deduction from the Bombieri–Lang conjecture):

1. **[`Mathoverflow21003/Statement.lean`](Mathoverflow21003/Statement.lean)** — Verbatim reproduction of `Mathoverflow21003Statement` using only `Mathlib`.
2. **[`Mathoverflow21003.lean`](Mathoverflow21003.lean)** — Explicit equivalence `pairToFinTwo : ℚ × ℚ ≃ (Fin 2 → ℚ)` transporting `Theorems.not_bijective_eval_rat` directly to `¬ ∃ f : MvPolynomial (Fin 2) ℚ, Function.Bijective fun x ↦ f.eval x`.
3. **[`Audit.lean`](Audit.lean)** — Exact type-match check and `#guard_msgs` `#print axioms` audit confirming strictly `[propext, Classical.choice, Quot.sound]`.

## Verification

- **Toolchain**: `leanprover/lean4:v4.36.0` (Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`)
- **Forbidden tokens**: Zero `sorry`, zero `admit`, zero `native_decide`, zero custom `axiom`
- **Axioms (`Audit.lean`)**: Strictly `[propext, Classical.choice, Quot.sound]`

Run `./replay.sh` to reproduce the full clean build and axiom audit.

## License

MIT License (see [`LICENSE`](LICENSE)).
