import Mathlib

open scoped BigOperators Matrix.Norms.L2Operator

def wishpool_target_prop : Prop :=
  let Exponent := Option {r : ℝ // 0 < r}
  ∀ p q : Exponent,
    ∃ lower upper : ℝ, 0 < lower ∧ 0 < upper ∧
      ∀ N n : ℕ, 0 < N → 1 ≤ n → n ≤ N ^ 2 →
        let M := Matrix (Fin N) (Fin N) ℝ
        let gauge : Exponent → M → ℝ := fun exponent A =>
          match exponent with
          | none => ‖A‖
          | some r =>
            (∑ j ∈ Finset.range N,
              ((Matrix.toEuclideanCLM (n := Fin N) (𝕜 := ℝ) A).toLinearMap.singularValues j : ℝ)
                ^ r.val) ^ (1 / r.val)
        let approximation : ℝ :=
          ⨅ R : {R : M →ₗ[ℝ] M // Module.finrank ℝ R.range < n},
            ⨆ A : {A : M // gauge p A ≤ 1}, gauge q (A.1 - R.1 A.1)
        let gelfand : ℝ :=
          ⨅ F : {F : Submodule ℝ M // Module.finrank ℝ (M ⧸ F) < n},
            ⨆ A : {A : M // A ∈ F.1 ∧ gauge p A ≤ 1}, gauge q A.1
        let kolmogorov : ℝ :=
          ⨅ E : {E : Submodule ℝ M // Module.finrank ℝ E < n},
            ⨆ A : {A : M // gauge p A ≤ 1},
              ⨅ B : E.1, gauge q (A.1 - (B : M))
        let width := max gelfand kolmogorov
        lower * width ≤ approximation ∧ approximation ≤ upper * width
