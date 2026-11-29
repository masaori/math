/-
# `V` の正定値性と `tr(V) > 0`（**具体版**。整数運動量の経路の形式化の記録）

対応する人手証明のラベル: `V_is_positive_definite`
（`structured-latex/notes/integer_momentum_route_not_adopted.ts` の
`note_evenEigen_008_claim_V_plus_is_positive_definite_integer_route_eigenvalues_of_V_015_claim_V_is_positive_definite`。
本文から参照用ノートへ退避した整数運動量の経路の主張で、この Lean は形式化の記録として残す）。

`Vmat` は `V := (V_1^{(±)})^{1/2} V_2 (V_1^{(±)})^{1/2}`、`Vmat_posDef` は Step 3、`trace_Vmat_pos` は Step 5 である。
使う補題（エルミート行列の `exp` が正定値 `posDef_exp_of_isHermitian`、`S_1`・`S_2` のエルミート性 `S1_isHermitian`・
`S2_isHermitian_by_anticommutation`）は `MathematicalTools/TraceConjugateTransposeAndPositiveDefiniteness/ClaimPositiveDefinite.lean` にある。
-/
import Ising2D.MathematicalTools.TraceConjugateTransposeAndPositiveDefiniteness.ClaimPositiveDefinite
import Ising2D.MathematicalTools.TraceConjugateTransposeAndPositiveDefiniteness.ClaimTensorPowPositiveDefiniteCongruenceRealMultipleAndTrace
import Ising2D.MathematicalTools.TraceConjugateTransposeAndPositiveDefiniteness.DefinitionConjugateTransposeAndHermitian
import Ising2D.MathematicalTools.MatrixExponentialAndCommutators.ClaimTensorPowExpOfNegativeIsLeftInverse
import Ising2D.MathematicalTools.FiniteMatricesPauliMatricesAndCommutators.ClaimIdentityAndScalarMultipleInTensorPowProduct

namespace Ising2D

open Matrix
open scoped ComplexOrder

/-! ## `V` の正定値性（原文 `V_is_positive_definite`） -/

section Vpos

variable {M : ℕ}

/-- **原文 `V_is_positive_definite` の `V := (V_1^{(±)})^{1/2} V_2 (V_1^{(±)})^{1/2}`**。 -/
noncomputable def Vmat (M : ℕ) (K1 η : ℂ) (s2 : ℝ) (K2star : ℂ) : TensorPow M :=
  V1pmHalf M K1 η * V2H2Form M s2 K2star * V1pmHalf M K1 η

/-- **原文 `V_is_positive_definite` Step 3**: `V` は正定値（本文の定義の正定値 `IsPositiveDefiniteTensorPow`）。
手順は本文 `V_plus_is_positive_definite` の Step 2〜3（具体版 `VPlus_posDef`）と同じである。
ノートの Step 2 は「`B` はエルミートかつ正定値、とくに可逆」とだけ書くが、Lean は本文の章の Step 2 に合わせて
`B'B = I`（`exp_of_negative_is_left_inverse`）を置く。この 1 点はノートと一対一でない。 -/
theorem Vmat_posDef {K1 η K2star : ℂ} {s2 : ℝ}
    (hK1 : star K1 = K1) (hη : star η = η)
    (hK2 : star K2star = K2star) (hs2 : 0 < s2) :
    IsPositiveDefiniteTensorPow (Vmat M K1 η s2 K2star) := by
  set X : TensorPow M := ((1 / 2 : ℂ) * Complex.I * K1) • H1 M η with hX
  -- `½(iK_1H)` はエルミート（`iH_is_real_symmetric` と実係数倍。`S1_isHermitian`）
  have hS1 : X.IsHermitian := by
    have h : Xᴴ = X := by
      rw [hX, mul_assoc, ← smul_smul, Matrix.conjTranspose_smul,
        (matrix_conf_isHermitian_iff _).1 (S1_isHermitian hK1 hη)]  -- `def_hermitian_positive_definite` のエルミート
      norm_num
    exact (matrix_conf_isHermitian_iff _).2 h               -- `def_hermitian_positive_definite` のエルミート
  -- `B := V_1^{1/2} = exp(½(iK_1H))` はエルミート（`exp_hermitian_is_positive_definite`）
  have hB : (V1pmHalf M K1 η).IsHermitian := by
    rw [V1pmHalf, matExp]
    -- `exp_hermitian_is_positive_definite`（`S → ½(iK_1H)`）で正定値、`def_hermitian_positive_definite` よりとくにエルミート
    exact (posDef_exp_of_isHermitian hS1).1
  -- `B' := exp(-½(iK_1H))` は `B'B = I` を満たす（`exp_of_negative_is_left_inverse`、`A → ½(iK_1H)`）
  have hBinv : matExp (-X) * V1pmHalf M K1 η = 1 := by
    rw [V1pmHalf]
    exact matExp_neg_mul_matExp_tensorPow _
  -- `A := exp(iK_2^* H_2)` は正定値（`exp_hermitian_is_positive_definite`）
  have hA : IsPositiveDefiniteTensorPow (matExp ((Complex.I * K2star) • H2 M)) := by
    rw [matExp]
    exact posDef_exp_of_isHermitian (S2_isHermitian_by_anticommutation hK2)
  -- `B^*(AB)` は正定値（`congruence_preserves_positive_definite` の `Mat(2^M, ℂ)` の場合の具体版
  -- `congruence_preserves_positive_definite_tensorPow`）、`(B^*A)B = B^*(AB)`（`mat_mult_associative`）、`B^* = B`
  have hBAB : IsPositiveDefiniteTensorPow
      ((V1pmHalf M K1 η)ᴴ * matExp ((Complex.I * K2star) • H2 M) * V1pmHalf M K1 η) := by
    rw [Matrix.mul_assoc]                                                         -- `mat_mult_associative`
    exact congruence_preserves_positive_definite_tensorPow hA hBinv               -- `congruence_preserves_positive_definite`
  rw [(matrix_conf_isHermitian_iff _).1 hB] at hBAB
  -- `V = (2s_2)^{M/2} (B A B)`（`V2H2Form` の定義と、`scalar_multiple_factors_out_of_right_factor`・
  -- `scalar_multiple_factors_out_of_left_factor`。ノートの Step 1 は `scalar_identity_commutes` を引く）
  have hV : Vmat M K1 η s2 K2star
      = (((((2 * s2) ^ ((M : ℝ) / 2) : ℝ)) : ℂ))
        • (V1pmHalf M K1 η * matExp ((Complex.I * K2star) • H2 M) * V1pmHalf M K1 η) := by
    rw [Vmat, V2H2Form, mul_smul_matrix_tensorPow, smul_mul_matrix_tensorPow]
  rw [hV]
  -- `(2s_2)^{M/2} > 0` 倍も正定値（`positive_real_multiple_preserves_positive_definite`）
  refine positive_real_multiple_preserves_positive_definite_tensorPow hBAB ?_
  have : (0 : ℝ) < 2 * s2 := by linarith
  exact Real.rpow_pos_of_pos this _

/-- **原文 `V_is_positive_definite` Step 5**: `tr(V) > 0`（`trace_of_positive_definite_is_positive` の
`Mat(2^M, ℂ)` の場合の具体版 `trace_of_positive_definite_is_positive_tensorPow` を `A = V` へ）。 -/
theorem trace_Vmat_pos {K1 η K2star : ℂ} {s2 : ℝ}
    (hK1 : star K1 = K1) (hη : star η = η)
    (hK2 : star K2star = K2star) (hs2 : 0 < s2) :
    0 < (Vmat M K1 η s2 K2star).trace := by
  obtain ⟨r, hr, htr⟩ :=
    trace_of_positive_definite_is_positive_tensorPow _ (Vmat_posDef hK1 hη hK2 hs2)
  rw [htr]
  exact_mod_cast hr

end Vpos

end Ising2D
