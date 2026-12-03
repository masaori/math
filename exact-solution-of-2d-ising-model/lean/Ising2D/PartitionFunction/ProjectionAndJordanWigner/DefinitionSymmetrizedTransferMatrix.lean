/-
# 対称化転送行列 `W := V₁^{1/2} V₂ V₁^{1/2}` と `(Z(K_1,K_2))_ℂ = tr(W^{N_row})`

正本: `structured-latex/content/partition_function_projection_and_jordan_wigner.ts`

* `maxeig_001_definition_transfer_matrix_square_root`（ラベル **`def_transfer_matrix_square_root`**）
* `maxeig_001a_definition_symmetrized_transfer_matrix`（ラベル **`def_symmetrized_transfer_matrix`**）

正本: `structured-latex/content/thermodynamic_limit_row_limit_and_max_eigenvalue.ts`

* `maxeig_002_claim_Z_equals_trace_of_W`（ラベル **`Z_equals_trace_of_W`**）

## 他のファイルにある主張

`(Z(K_1,K_2))_ℂ = tr((V₁V₂)^{N_row})`（章 001 の `partition_function_via_transfer_matrix`）を仮定に取る Lean の定理は無い。
具体的な `Z` については `ThermodynamicLimit/RowLimitAndMaxEigenvalue/PhysicalPartitionFunctionSandwich.lean` が Lean の
`partition_function_via_transfer_matrix` を引く。`W` の正定値性・成分の正値性の具体版は、具体的な `W` について
`PhysicalPartitionFunctionSandwich.lean` の `physicalSymTransferC_posDef` と
`ThermodynamicLimit/ColumnLimitAndClosedForm/ClaimPhysicalWHasPositiveEntries.lean` の `W_has_positive_entries` にある。
-/
import Ising2D.ThermodynamicLimit.RowLimitAndMaxEigenvalue.ClaimOperatorBound
import Mathlib.Analysis.Normed.Algebra.MatrixExponential
import Ising2D.MathematicalTools.TraceConjugateTransposeAndPositiveDefiniteness.DefinitionTrace
import Ising2D.MathematicalTools.TraceConjugateTransposeAndPositiveDefiniteness.ClaimTensorPowTraceIsCyclic
import Ising2D.MathematicalTools.FiniteMatricesPauliMatricesAndCommutators.ClaimTensorPowMatMultAssociative
import Ising2D.MathematicalTools.FiniteMatricesPauliMatricesAndCommutators.ClaimIdentityAndScalarMultipleInTensorPowProduct

set_option linter.unusedSectionVars false

namespace Ising2D

open Matrix
open scoped NormedSpace

variable {n : Type*} [Fintype n] [DecidableEq n]

/-! ## `W := B V₂ B` -/

/-- 人手証明の `W := V₁^{1/2} V₂ V₁^{1/2}`（`B = V₁^{1/2}`）。 -/
def symTransfer (B V2 : Matrix n n ℝ) : Matrix n n ℝ := B * V2 * B

/-! ## `Z_ℂ = tr(W^{N_row})`（人手 `Z_equals_trace_of_W`）

人手は `B, V_1, V_2 ∈ Mat(2^{M_col}, ℂ)` で述べるので、具体版も係数が `ℂ` の行列について、人手の準備 2・準備 3・本体の鎖と
同じ段の calc で置く（準備 1 の `BB = V_1`・`W = (BV_2)B` は仮定 `hBB`・`hW` として受け取る）。「とくに」の
`(Z(K_1,K_2))_ℂ = tr(W^{N_row})` は、具体的な `V_1`・`V_2`・`V_1^{1/2}` について
`ThermodynamicLimit/RowLimitAndMaxEigenvalue/PhysicalPartitionFunctionSandwich.lean` の `partition_function_eq_trace_physicalSymTransferC` に置く。
人手の `X^0 := I`、`X^{m+1} := X^m X`（`def_matrix_power`）は mathlib の `pow_zero`・`pow_succ` と同じ定め方である。
準備 2・準備 3 も人手どおり `Mat(2^{M_col}, ℂ)`（Lean の `TensorPow M`）の行列で述べ、`mat_mult_associative` は
`Mat(2^M, ℂ)` の場合の具体版 `mat_mult_associative_tensorPow` を 1 段に 1 回ずつ引く。単位行列の左右の単位律
（`identity_matrix_is_left_unit_of_mat_mult`・`_right_unit_`）は `Mat(2^M, ℂ)` の場合の具体版
`identity_matrix_mul_tensorPow`・`mul_identity_matrix_tensorPow` を引く。跡の巡回性（`trace_basic_properties` (2)）は `Mat(2^M, ℂ)` の場合の具体版 `tensorPow_trace_cyclic`。
必要十分版は `NecSuf/OpenProductPowAndCyclicTrace.lean`（モノイドと巡回的な写像）で、具体版とその特殊化の一致は
同じフォルダの `ClaimZEqualsTraceOfWFromNecSuf.lean` にある。 -/

/-- 人手 `Z_equals_trace_of_W` の準備 2: `(X(YX)^k)Y = (XY)^{k+1}`（`k` の帰納法。`k = 0` の 5 行と帰納段階の 6 行）。 -/
theorem open_product_pow {M : ℕ} (X Y : TensorPow M) (k : ℕ) :
    (X * (Y * X) ^ k) * Y = (X * Y) ^ (k + 1) := by
  induction k with
  | zero =>
    calc (X * (Y * X) ^ 0) * Y
        = (X * 1) * Y := by rw [pow_zero]                      -- `def_matrix_power` の `(YX)^0 := I`
      _ = X * Y := by rw [mul_identity_matrix_tensorPow]       -- `identity_matrix_is_right_unit_of_mat_mult`
      _ = 1 * (X * Y) := (identity_matrix_mul_tensorPow _).symm -- `identity_matrix_is_left_unit_of_mat_mult`
      _ = (X * Y) ^ 0 * (X * Y) := by rw [pow_zero]            -- `def_matrix_power` の `(XY)^0 := I`
      _ = (X * Y) ^ (0 + 1) := (pow_succ _ _).symm             -- `def_matrix_power` の `(XY)^{0+1} := (XY)^0(XY)`
  | succ k ih =>
    calc (X * (Y * X) ^ (k + 1)) * Y
        = (X * ((Y * X) ^ k * (Y * X))) * Y := by rw [pow_succ] -- `def_matrix_power` の `(YX)^{k+1} := (YX)^k(YX)`
      _ = ((X * (Y * X) ^ k) * (Y * X)) * Y := by
          rw [← mat_mult_associative_tensorPow X ((Y * X) ^ k) (Y * X)] -- `mat_mult_associative`
      _ = (((X * (Y * X) ^ k) * Y) * X) * Y := by
          rw [← mat_mult_associative_tensorPow (X * (Y * X) ^ k) Y X] -- `mat_mult_associative`
      _ = ((X * Y) ^ (k + 1) * X) * Y := by rw [ih]            -- 帰納法の仮定
      _ = (X * Y) ^ (k + 1) * (X * Y) := mat_mult_associative_tensorPow _ _ _ -- `mat_mult_associative`
      _ = (X * Y) ^ (k + 1 + 1) := (pow_succ _ _).symm         -- `def_matrix_power` の `(XY)^{(k+1)+1} := (XY)^{k+1}(XY)`

/-- 人手 `Z_equals_trace_of_W` の準備 3: `B B = V_1`（準備 1）のもとで `W^{k+1} = ((B(V_2V_1)^k)V_2)B`
（`k` の帰納法。`k = 0` の 6 行と帰納段階の 12 行。帰納段階の `C := B(V_2V_1)^k` は等式 `hC` を持つ変数として置く）。
準備 1 の `W = (BV_2)B`（`def_symmetrized_transfer_matrix`）は仮定 `hW` として受け取る。 -/
theorem symmetrized_pow_succ {M : ℕ} {B V1 V2 W : TensorPow M} (hBB : B * B = V1)
    (hW : W = (B * V2) * B) (k : ℕ) :
    W ^ (k + 1) = ((B * (V2 * V1) ^ k) * V2) * B := by
  induction k with
  | zero =>
    calc W ^ (0 + 1)
        = W ^ 0 * W := pow_succ _ _                            -- `def_matrix_power` の `W^{0+1} := W^0W`
      _ = 1 * W := by rw [pow_zero]                            -- `def_matrix_power` の `W^0 := I`
      _ = W := identity_matrix_mul_tensorPow _                 -- `identity_matrix_is_left_unit_of_mat_mult`
      _ = (B * V2) * B := hW                                   -- 準備 1（`def_symmetrized_transfer_matrix`）
      _ = ((B * 1) * V2) * B := by rw [mul_identity_matrix_tensorPow] -- `identity_matrix_is_right_unit_of_mat_mult`
      _ = ((B * (V2 * V1) ^ 0) * V2) * B := by rw [pow_zero]   -- `def_matrix_power` の `(V_2V_1)^0 := I`
  | succ k ih =>
    obtain ⟨C, hC⟩ : ∃ C : TensorPow M, C = B * (V2 * V1) ^ k := ⟨_, rfl⟩
    calc W ^ (k + 1 + 1)
        = W ^ (k + 1) * W := pow_succ _ _                      -- `def_matrix_power` の `W^{(k+1)+1} := W^{k+1}W`
      _ = (((B * (V2 * V1) ^ k) * V2) * B) * W := by rw [ih]   -- 帰納法の仮定
      _ = ((C * V2) * B) * W := by rw [hC]                     -- `C` の置き方
      _ = ((C * V2) * B) * ((B * V2) * B) := by rw [hW]        -- 準備 1（`def_symmetrized_transfer_matrix`）
      _ = (((C * V2) * B) * (B * V2)) * B :=
          (mat_mult_associative_tensorPow _ _ _).symm          -- `mat_mult_associative`
      _ = ((((C * V2) * B) * B) * V2) * B := by
          rw [← mat_mult_associative_tensorPow ((C * V2) * B) B V2] -- `mat_mult_associative`
      _ = (((C * V2) * (B * B)) * V2) * B := by
          rw [mat_mult_associative_tensorPow (C * V2) B B]     -- `mat_mult_associative`
      _ = (((C * V2) * V1) * V2) * B := by rw [hBB]            -- 準備 1（`def_transfer_matrix_square_root`）
      _ = ((C * (V2 * V1)) * V2) * B := by
          rw [mat_mult_associative_tensorPow C V2 V1]          -- `mat_mult_associative`
      _ = (((B * (V2 * V1) ^ k) * (V2 * V1)) * V2) * B := by rw [hC] -- `C` の置き方
      _ = ((B * ((V2 * V1) ^ k * (V2 * V1))) * V2) * B := by
          rw [mat_mult_associative_tensorPow B ((V2 * V1) ^ k) (V2 * V1)] -- `mat_mult_associative`
      _ = ((B * (V2 * V1) ^ (k + 1)) * V2) * B := by rw [← pow_succ] -- `def_matrix_power` の `(V_2V_1)^{k+1} := (V_2V_1)^k(V_2V_1)`

/-- **人手 `Z_equals_trace_of_W` の本体**（`Mat(2^{M_col}, ℂ)`（Lean の `TensorPow M`）の任意の `B, V_1, V_2, W` についての形。本文の `V_1, V_2, W` について全ての `n` で述べた版は無い）: `n ∈ ℤ_{≥1}` について `tr((V_1V_2)^n) = tr(W^n)`。
`k := n - 1` と置いて（`k + 1 = n`）、人手の 6 行と同じ段の calc で示す。`B * B = V₁`（準備 1）だけを仮定する。 -/
theorem trace_mul_pow_eq_trace_symmetrized_pow {M : ℕ} {B V1 V2 W : TensorPow M} (hBB : B * B = V1)
    (hW : W = (B * V2) * B) (N : ℕ) (hN : 1 ≤ N) :
    ((V1 * V2) ^ N).trace = (W ^ N).trace := by
  obtain ⟨k, rfl⟩ : ∃ k, N = k + 1 := ⟨N - 1, by omega⟩
  calc ((V1 * V2) ^ (k + 1)).trace
      = ((V1 * (V2 * V1) ^ k) * V2).trace := by
        rw [open_product_pow]                                  -- 準備 2 を `X := V_1`、`Y := V_2` に適用
    _ = (((B * B) * (V2 * V1) ^ k) * V2).trace := by rw [hBB]  -- 準備 1
    _ = ((B * (B * (V2 * V1) ^ k)) * V2).trace := by
        rw [mat_mult_associative_tensorPow B B]                -- `mat_mult_associative`
    _ = (B * ((B * (V2 * V1) ^ k) * V2)).trace := by
        rw [mat_mult_associative_tensorPow B (B * (V2 * V1) ^ k) V2] -- `mat_mult_associative`
    _ = (((B * (V2 * V1) ^ k) * V2) * B).trace :=
        tensorPow_trace_cyclic _ _                             -- `trace_basic_properties` (2)（左の因子 `B`、右の因子 `(B(V_2V_1)^k)V_2`）
    _ = (W ^ (k + 1)).trace := by
        rw [symmetrized_pow_succ hBB hW]                          -- 準備 3

end Ising2D
