/-
# 成分ごとの絶対値を取ると偶セクターへ移る（具体版。形式化の記録）

対応する人手の主張は、本文から参照用ノート `structured-latex/notes/minus_sector_not_adopted.ts` へ
退避した次のものである（`(−)` セクターを本文から外したため。もとは最大固有値の所在を述べる章にあった）。

* もと `sector_002_claim_abs_vector_moves_to_even_sector`（ラベル `abs_vector_moves_to_even_sector`）

本ファイルはその形式化の記録として残し、ビルドは通し続ける。本文の主張の Lean は本ファイルに依存しない。

必要十分版は `Ising2D/NecSuf/PermSector.lean`（同じラベル）。本ファイルはそれを import しない。
(2) と (3) の `uᵀWu ≥ xᵀWx` は、本文の具体版 `norm_of_vector_of_absolute_values_equals_norm` と同じ段
（`square_of_real_absolute_value` を各項へ）と、本文の具体版 `real_bilinear_value_at_most_value_at_absolute_vector`
（`ThermodynamicLimit/RowLimitAndMaxEigenvalue/`）で示す。

## 人手証明との対応

| 人手証明 | 本ファイル |
| --- | --- |
| `u_k := |x_k|` | `fun k => |x k|`（本文の具体版と同じ書き方） |
| (1) `x_{π(k)} = (εx)_k = (−x)_k = −x_k`、`(εu)_k = u_{π(k)} = |x_{π(k)}| = |−x_k| = |x_k| = u_k` | `epsilonR_mulVec_absVec` |
| (2) `‖u‖² = Σu_k² = Σ|x_k|² = Σx_k² = ‖x‖²` | `vecNormSq_absVec_eq` |
| (3) `uᵀWu ≥ |xᵀWx|` | `abs_quad_le_quad_absVec_epsilonR`（ノートの二重和への三角不等式 1 回ではなく、本文の具体版 `real_bilinear_value_at_most_value_at_absolute_vector` と同じ並び `x_kW_klx_l` で、外側・内側の和へ三角不等式を 1 回ずつ当てる） |
| (3) `uᵀWu ≥ xᵀWx` | `quad_le_quad_absVec_epsilonR`（本文 `real_bilinear_value_at_most_value_at_absolute_vector`） |

## 人手証明の仮定の過剰さ

人手証明 (3) は `W_has_positive_entries`（`W_{kl} > 0`）を引くが、
三角不等式に必要なのは **`0 ≤ W_{kl}` だけ**である（ノート自身もそう書く）。本ファイルでは人手証明どおり
`0 < W_{kl}` を仮定した版（`quad_le_quad_absVec_epsilonR`）と、
非負だけを仮定した版（`quad_le_quad_absVec_epsilonR_of_nonneg`）の両方を置く。

Perron–Frobenius の定理・スペクトル定理・行列の対角化可能性は使っていない。
-/
import Ising2D.RoutesNotAdopted.MinusSector.ClaimEpsilonIsSignFlipPermutation
import Ising2D.ThermodynamicLimit.RowLimitAndMaxEigenvalue.ClaimRealBilinearValueAtMostValueAtAbsoluteVector
import Ising2D.MathematicalTools.TrigonometricEstimatesFiniteSumsAndIntegrals.ClaimSquareOfRealAbsoluteValueAndOfRealSum

set_option linter.unusedSectionVars false

namespace Ising2D

open Matrix

variable {M : ℕ}

/-- **人手証明 (1) `εu = u`**（`x ∈ 𝓕^{(-)} ⇒ u = (|x_k|)_k ∈ 𝓕^{(+)}`）。 -/
theorem epsilonR_mulVec_absVec {x : Conf M → ℝ}
    (hx : epsilonR M *ᵥ x = (-1 : ℝ) • x) :
    epsilonR M *ᵥ (fun k => |x k|) = (1 : ℝ) • (fun k => |x k|) := by
  funext k
  have hcomp : x (flipConf k) = -x k :=
    calc x (flipConf k)
        = (epsilonR M *ᵥ x) k := (epsilonR_mulVec_apply x k).symm   -- `epsilon_is_sign_flip_permutation` の (3)
      _ = ((-1 : ℝ) • x) k := by rw [hx]                             -- `εx = -x`
      _ = -x k := by rw [Pi.smul_apply, smul_eq_mul, neg_one_mul]    -- スカラー倍の成分表示
  calc (epsilonR M *ᵥ (fun k => |x k|)) k
      = |x (flipConf k)| := epsilonR_mulVec_apply _ k                -- `epsilon_is_sign_flip_permutation` の (3) と `u` の定義
    _ = |-x k| := by rw [hcomp]                                      -- 直前の `x_{π(k)} = -x_k`
    _ = |x k| := abs_neg (x k)                                       -- 実数の絶対値は符号を落とす
    _ = ((1 : ℝ) • (fun k => |x k|)) k := by
        rw [Pi.smul_apply, smul_eq_mul, one_mul]                     -- `u` の定義

/-- **人手証明 (2) `‖u‖ = ‖x‖`**（`‖·‖²` の形）。 -/
theorem vecNormSq_absVec_eq (x : Conf M → ℝ) :
    vecNormSq (fun k => |x k|) = vecNormSq x :=
  calc vecNormSq (fun k => |x k|)
      = ∑ k, (fun k => |x k|) k ^ 2 := vecNormSq_eq_sum _            -- ノルムの定義
    _ = ∑ k, |x k| ^ 2 := rfl                                         -- `u` の定義
    _ = ∑ k, x k ^ 2 :=
        Finset.sum_congr rfl fun k _ => square_of_real_absolute_value (x k)  -- `|a|² = a²` を各項へ
    _ = vecNormSq x := (vecNormSq_eq_sum x).symm                      -- ノルムの定義

/-- **人手証明 (3) の第 1 の不等号** `uᵀWu ≥ |xᵀWx|`（本文の具体版
`real_bilinear_value_at_most_value_at_absolute_vector` と同じ段を同じ順に使う。`real_abs_of_product` の 2 段は 1 つの `rw` にまとめた）。 -/
theorem abs_quad_le_quad_absVec_epsilonR {W : Matrix (Conf M) (Conf M) ℝ}
    (hW : ∀ k l, 0 < W k l) (x : Conf M → ℝ) :
    |x ⬝ᵥ W *ᵥ x| ≤ (fun k => |x k|) ⬝ᵥ W *ᵥ (fun k => |x k|) :=
  calc |x ⬝ᵥ W *ᵥ x|
      = |∑ k, ∑ l, x k * W k l * x l| := by
        rw [dotProduct_mulVec_eq_real_bilinear_value]               -- `def_real_bilinear_value`
    _ ≤ ∑ k, |∑ l, x k * W k l * x l| :=
        finite_sum_of_real_numbers_triangle_inequality_fintype _    -- 外側の和の三角不等式
    _ ≤ ∑ k, ∑ l, |x k * W k l * x l| :=
        finite_sum_of_real_numbers_is_monotone_fintype _ _
          (abs_real_bilinear_row_le_row_abs_sum W x)                -- 内側の和の三角不等式を各 `k` へ
    _ = ∑ k, ∑ l, |x k| * |W k l| * |x l| :=
        Finset.sum_congr rfl fun k _ => Finset.sum_congr rfl fun l _ => by
          rw [real_abs_of_product (x k * W k l) (x l), real_abs_of_product (x k) (W k l)]  -- `real_abs_of_product` を 2 回
    _ = ∑ k, ∑ l, |x k| * W k l * |x l| :=
        Finset.sum_congr rfl fun k _ => Finset.sum_congr rfl fun l _ => by
          rw [abs_of_nonneg (hW k l).le]                          -- `W_kl ≥ 0` なので `|W_kl| = W_kl`
    _ = (fun k => |x k|) ⬝ᵥ W *ᵥ (fun k => |x k|) :=
        (dotProduct_mulVec_eq_real_bilinear_value _ _ W).symm       -- `u_k := |x_k|` と `def_real_bilinear_value`

/-- **人手証明 (3)** `uᵀWu ≥ xᵀWx`（人手証明どおり `W_{kl} > 0` を仮定した版）。 -/
theorem quad_le_quad_absVec_epsilonR {W : Matrix (Conf M) (Conf M) ℝ}
    (hW : ∀ k l, 0 < W k l) (x : Conf M → ℝ) :
    x ⬝ᵥ W *ᵥ x ≤ (fun k => |x k|) ⬝ᵥ W *ᵥ (fun k => |x k|) :=
  real_bilinear_value_at_most_value_at_absolute_vector W (fun k l => (hW k l).le) x

/-- 上の**非負版**（本当に効いている仮定）。 -/
theorem quad_le_quad_absVec_epsilonR_of_nonneg {W : Matrix (Conf M) (Conf M) ℝ}
    (hW : ∀ k l, 0 ≤ W k l) (x : Conf M → ℝ) :
    x ⬝ᵥ W *ᵥ x ≤ (fun k => |x k|) ⬝ᵥ W *ᵥ (fun k => |x k|) :=
  real_bilinear_value_at_most_value_at_absolute_vector W hW x

/-- **人手証明 (1)(2)(3) をまとめた形**: 奇セクターの単位ベクトル `x` に対し、
偶セクターの単位ベクトル `u` で `xᵀWx ≤ uᵀWu` を満たすものが存在する。 -/
theorem exists_even_sector_unit_ge {W : Matrix (Conf M) (Conf M) ℝ}
    (hW : ∀ k l, 0 < W k l) {x : Conf M → ℝ}
    (hx : epsilonR M *ᵥ x = (-1 : ℝ) • x) (hx1 : vecNormSq x = 1) :
    ∃ u : Conf M → ℝ, epsilonR M *ᵥ u = (1 : ℝ) • u ∧ vecNormSq u = 1 ∧
      x ⬝ᵥ W *ᵥ x ≤ u ⬝ᵥ W *ᵥ u :=
  ⟨fun k => |x k|, epsilonR_mulVec_absVec hx,
    by rw [vecNormSq_absVec_eq, hx1], quad_le_quad_absVec_epsilonR hW x⟩

/-- 上の**非負版**。 -/
theorem exists_even_sector_unit_ge_of_nonneg {W : Matrix (Conf M) (Conf M) ℝ}
    (hW : ∀ k l, 0 ≤ W k l) {x : Conf M → ℝ}
    (hx : epsilonR M *ᵥ x = (-1 : ℝ) • x) (hx1 : vecNormSq x = 1) :
    ∃ u : Conf M → ℝ, epsilonR M *ᵥ u = (1 : ℝ) • u ∧ vecNormSq u = 1 ∧
      x ⬝ᵥ W *ᵥ x ≤ u ⬝ᵥ W *ᵥ u :=
  ⟨fun k => |x k|, epsilonR_mulVec_absVec hx,
    by rw [vecNormSq_absVec_eq, hx1], quad_le_quad_absVec_epsilonR_of_nonneg hW x⟩

end Ising2D
