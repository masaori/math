/-
# 2 次元 Ising 模型の厳密解と臨界点: 具体的な分配関数から閉形式と臨界点の主張までの通しの定理

正本: `structured-latex/content/critical_point_and_log_divergence.ts`
（`critical_point_claim_sinh_K_c_and_second_derivative_log_divergence`、ラベル
**`critical_point_sinh_K_c_and_second_derivative_log_divergence`**。本文の到達点）

`scripts/check-end-to-end.sh` が固定する主張の型をそのまま持つ定理である。型は `partitionFunction`
（人手 `def_partition_function_2d_ising`）、`Kstar`（人手 `def_second_dual_coupling_constant`）と mathlib の関数だけで書かれている。

人手の臨界点の主張は、`c_plus_value_c_sandwich_and_double_limit_of_log_Z` (3) の右辺（`(1/(M_col N_row)) log Z` の
2 重極限が等しい閉形式）を `K_1 = K_2 = K` で取ったものを `f(K)` と書き、`K_c` と `f''` について述べる。
本ファイルの定理は、その (3)（全ての `K_1, K_2 > 0` で）と、臨界点の主張の (1)・(2) を、`f` を閉形式そのもので書いて一つに述べる。

## 人手証明との対応

| 人手証明 | 本ファイル |
| --- | --- |
| `c_plus_value_c_sandwich_and_double_limit_of_log_Z` (3)（`f` を定める 2 重極限） | 一つ目の成分。`c_plus_value_c_sandwich_and_double_limit_of_log_Z` の (3) |
| `γ(θ) = arccosh(cosh 2K_1 cosh 2K_2^* - sinh 2K_1 sinh 2K_2^* cos θ)`（人手 `def_gamma_theta`） | `gammaFn_eq_arcosh_Kstar`。閉形式の被積分関数を `gammaFn` を経ない形へ書き直す |
| 臨界点の主張 (1) | 二つ目の成分。`K_c` を `Real.log (1 + Real.sqrt 2) / 2` と書く |
| 臨界点の主張 (2) の前の `f(K) = (1/2)log(2 sinh 2K) + G(κ(K))` | `F` と `fFun` が `K > 0` で等しいこと |
| 臨界点の主張 (2) | 三つ目の成分。`K > 0` の近くで `F = fFun` なので、`F'`・`F''` は `fFun` のものに等しい |

必要十分版は置かない。本ファイルは証明済みの具体版を並べ、`f` を定義どおりに書き直して、`F` と `fFun` が `K > 0` の近くで等しいことから
微分係数を移すだけで、本文の主張に無い評価を含まないからである。
-/
import Ising2D.CriticalPoint.CriticalPointAndLogDivergence.ClaimCriticalPointSinhKcAndSecondDerivativeLogDivergence
import Ising2D.ThermodynamicLimit.ColumnLimitAndClosedForm.ClaimCPlusValueCSandwichAndDoubleLimitOfLogZ

namespace Ising2D

open Filter
open scoped Topology

/-- `γ(θ)` を `gammaFn` を経ずに書いた形（`gammaFn_eq` と `IsingParam.K2star := Kstar K2` から）。 -/
theorem gammaFn_eq_arcosh_Kstar (K1 K2 : ℝ) (hK1 : 0 < K1) (hK2 : 0 < K2) (θ : ℝ) :
    gammaFn ⟨K1, K2, hK1, hK2⟩ θ
      = Real.arcosh (Real.cosh (2 * K1) * Real.cosh (2 * Kstar K2)
          - Real.sinh (2 * K1) * Real.sinh (2 * Kstar K2) * Real.cos θ) := by
  rw [gammaFn_eq]
  rfl

/-- **人手 `critical_point_sinh_K_c_and_second_derivative_log_divergence` の通しの形**（2 次元 Ising 模型の厳密解と臨界点）:

1. 結合定数 `K_1, K_2 > 0` について、`f(M) := (1/M) log c(M)` とおくと
   `lim_{N_row→∞} (1/(M N_row)) log Z(K_1,K_2) = f(M)`（`M ≥ 2`）、
   `lim_{M→∞} f(M) = (1/2) log(2 sinh 2K_2) + (1/4π) ∫₀^{2π} arccosh(cosh 2K_1 cosh 2K_2^* - sinh 2K_1 sinh 2K_2^* cos θ) dθ`
   （人手 `c_plus_value_c_sandwich_and_double_limit_of_log_Z` (3)）。
2. `K_c := (1/2)log(1+√2)` は正で `sinh 2K_c = 1` を満たし、`sinh 2K = 1` を満たす正の `K` は `K_c` だけ。
3. 1 の閉形式を `K_1 = K_2 = K` で取った `F(K)` について、`K > 0`、`0 < |K-K_c| ≤ 1/10` なら、
   `F` は `K` のまわりの開区間の各点で微分可能で、導関数 `F'` は `K` で微分可能で（2 回微分可能）、
   `|F''(K) - (8/π)log(1/|K-K_c|)| ≤ 49`。

`Z` は具体的な分配関数 `partitionFunction N M K1 K2`、`K_2^*` は `Kstar K2` である。
結合定数の正値性のほかに仮定を取らない。 -/
theorem onsager_exact_solution_end_to_end :
    (∀ K1 K2 : ℝ, 0 < K1 → 0 < K2 →
      ∃ f : ℕ → ℝ,
        (∀ M : ℕ, 2 ≤ M →
          Tendsto (fun N : ℕ => 1 / ((M : ℝ) * N) * Real.log (partitionFunction N M K1 K2))
            atTop (𝓝 (f M)))
        ∧ Tendsto f atTop
            (𝓝 (1 / 2 * Real.log (2 * Real.sinh (2 * K2))
              + 1 / (4 * Real.pi) * ∫ θ in (0 : ℝ)..(2 * Real.pi),
                  Real.arcosh (Real.cosh (2 * K1) * Real.cosh (2 * Kstar K2)
                    - Real.sinh (2 * K1) * Real.sinh (2 * Kstar K2) * Real.cos θ))))
    ∧ (0 < Real.log (1 + Real.sqrt 2) / 2
        ∧ Real.sinh (2 * (Real.log (1 + Real.sqrt 2) / 2)) = 1
        ∧ ∀ K : ℝ, 0 < K → Real.sinh (2 * K) = 1 → K = Real.log (1 + Real.sqrt 2) / 2)
    ∧ (let F : ℝ → ℝ := fun K =>
          1 / 2 * Real.log (2 * Real.sinh (2 * K))
            + 1 / (4 * Real.pi) * ∫ θ in (0 : ℝ)..(2 * Real.pi),
                Real.arcosh (Real.cosh (2 * K) * Real.cosh (2 * Kstar K)
                  - Real.sinh (2 * K) * Real.sinh (2 * Kstar K) * Real.cos θ)
        ∀ K : ℝ, 0 < K → 0 < |K - Real.log (1 + Real.sqrt 2) / 2|
          → |K - Real.log (1 + Real.sqrt 2) / 2| ≤ 1 / 10 →
          (∃ ε : ℝ, 0 < ε ∧ ∀ y : ℝ, |y - K| < ε → HasDerivAt F (deriv F y) y)
          ∧ HasDerivAt (deriv F) (deriv (deriv F) K) K
          ∧ |deriv (deriv F) K - (8 / Real.pi) * Real.log (1 / |K - Real.log (1 + Real.sqrt 2) / 2|)|
              ≤ 49) := by
  obtain ⟨⟨hKc, hKc_pos, hsinh, huniq⟩, hf, hder⟩ :=
    critical_point_sinh_K_c_and_second_derivative_log_divergence
  refine ⟨fun K1 K2 hK1 hK2 => ?_, ?_, ?_⟩
  · -- 人手 c_plus_value_c_sandwich_and_double_limit_of_log_Z (3) と def_gamma_theta
    obtain ⟨-, -, hN, hM⟩ := c_plus_value_c_sandwich_and_double_limit_of_log_Z ⟨K1, K2, hK1, hK2⟩
    refine ⟨fun M => 1 / (M : ℝ) * Real.log (rayleighSup (physicalSymTransferR M K1 K2)), hN, ?_⟩
    simpa only [gammaFn_eq_arcosh_Kstar K1 K2 hK1 hK2] using hM
  · -- 臨界点の主張 (1)（K_c = (1/2)log(1+√2)）
    rw [← hKc]
    exact ⟨hKc_pos, hsinh, huniq⟩
  · intro F K hK h0 h1
    rw [← hKc] at h0 h1 ⊢
    -- 臨界点の主張 (2) の前の式変形: y > 0 なら F(y) = fFun(y)（def_gamma_theta）
    have hFf : ∀ y : ℝ, 0 < y → F y = fFun y := by
      intro y hy
      rw [← hf y hy]
      simp only [F, isoParam, gammaFn_eq_arcosh_Kstar y y hy hy]
    -- y > 0 の近くで F と fFun は等しいので、F'・F'' は fFun のものに等しい
    have hloc : ∀ y : ℝ, 0 < y → F =ᶠ[𝓝 y] fFun := fun y hy =>
      Filter.eventually_of_mem ((isOpen_lt continuous_const continuous_id).mem_nhds hy)
        fun z hz => hFf z hz
    have hdloc : deriv F =ᶠ[𝓝 K] deriv fFun := (hloc K hK).deriv
    obtain ⟨⟨ε, hε, hball⟩, h2, hbound⟩ := hder K hK h0 h1
    have h2eq : deriv (deriv F) K = deriv (deriv fFun) K := hdloc.deriv_eq
    refine ⟨⟨min ε K, lt_min hε hK, fun y hy => ?_⟩, ?_, ?_⟩
    · have hyε : |y - K| < ε := lt_of_lt_of_le hy (min_le_left ε K)
      have hyK : |y - K| < K := lt_of_lt_of_le hy (min_le_right ε K)
      have hy0 : 0 < y := by
        have := neg_abs_le (y - K)
        linarith
      rw [(hloc y hy0).deriv_eq]
      exact (hball y hyε).congr_of_eventuallyEq (hloc y hy0)
    · rw [h2eq]
      exact h2.congr_of_eventuallyEq hdloc
    · rw [h2eq]
      exact hbound

end Ising2D
