/-
# 行列の積の結合律（必要十分版）

具体版: `Ising2D/MathematicalTools/FiniteMatricesPauliMatricesAndCommutators/ClaimMatMultAssociative.lean`（人手 `mat_mult_associative`）。
具体版をこのファイルの系として導くのは `Ising2D/MathematicalTools/FiniteMatricesPauliMatricesAndCommutators/ClaimMatMultAssociativeFromNecSuf.lean`。

| 具体版の段 | 必要十分版 |
| --- | --- |
| `mat_mult_associative_apply`（積の定義 → 積の定義を `(AB)_{il}` へ → 分配律を各項へ → 積の結合律 → 和の順序の入れ替え → 分配律を各項へ → 積の定義を `(BC)_{jk}` へ → 積の定義） | `mat_mult_associative_apply'`（同じ並び） |
| `mat_mult_associative`（全ての成分が一致する） | `mat_mult_associative'` |

## 何が効いているか / 効いていないか

- 分配律を有限和の各項へ当てる 2 段で効いているのは、係数の**右分配律**（`(Σ_j x_j) c`）と**左分配律**（`a (Σ_l y_l)`）である。
  有限和は `Finset.sum` なので、空の和に対して `0 · c = 0`・`a · 0 = 0` も効く（`NonUnitalNonAssocSemiring`）。
- 積の結合律の段で効いているのは、係数の**乗法の結合律**だけである（`Semigroup`）。上と合わせて `NonUnitalSemiring` を仮定した。
- 和の順序の入れ替えの段で効いているのは、**加法の結合律と交換律**だけである（`AddCommMonoid`）。
- **乗法の単位元・可換律、加法の逆元は効いていない。** 複素数であること、体であることは効いていない。
- 縮める添字（`m`・`n`）は有限であること（`Fintype`）だけが効く。外側の添字 `l`・`o` には何も仮定しない。
-/
import Mathlib.Data.Matrix.Mul

namespace Ising2D.NecSuf

open Matrix

variable {R : Type*} [NonUnitalSemiring R]

/-- **`mat_mult_associative` の成分の鎖**（具体版 `mat_mult_associative_apply`）: `((AB)C)_{ik} = (A(BC))_{ik}`。 -/
theorem mat_mult_associative_apply' {l m n o : Type*} [Fintype m] [Fintype n]
    (A : Matrix l m R) (B : Matrix m n R) (C : Matrix n o R) (i : l) (k : o) :
    ((A * B) * C) i k = (A * (B * C)) i k :=
  calc ((A * B) * C) i k
      = ∑ c, (A * B) i c * C c k := Matrix.mul_apply                          -- 積の定義
    _ = ∑ c, (∑ j, A i j * B j c) * C c k := by
        simp only [Matrix.mul_apply]                                          -- 積の定義を `(AB)_{ic}` へ
    _ = ∑ c, ∑ j, (A i j * B j c) * C c k :=
        Finset.sum_congr rfl fun _ _ => Finset.sum_mul _ _ _                  -- 右分配律を有限和の各項へ
    _ = ∑ c, ∑ j, A i j * (B j c * C c k) := by
        simp only [mul_assoc]                                                 -- 積の結合律
    _ = ∑ j, ∑ c, A i j * (B j c * C c k) := Finset.sum_comm                  -- 和の順序の入れ替え
    _ = ∑ j, A i j * ∑ c, B j c * C c k :=
        Finset.sum_congr rfl fun _ _ => (Finset.mul_sum _ _ _).symm           -- 左分配律を有限和の各項へ
    _ = ∑ j, A i j * (B * C) j k := by
        simp only [Matrix.mul_apply]                                          -- 積の定義を `(BC)_{jk}` へ
    _ = (A * (B * C)) i k := Matrix.mul_apply.symm                            -- 積の定義

/-- **`mat_mult_associative`**（具体版 `mat_mult_associative`）: `(AB)C = A(BC)`。 -/
theorem mat_mult_associative' {l m n o : Type*} [Fintype m] [Fintype n]
    (A : Matrix l m R) (B : Matrix m n R) (C : Matrix n o R) :
    (A * B) * C = A * (B * C) :=
  Matrix.ext (mat_mult_associative_apply' A B C)   -- 全ての成分が一致する

end Ising2D.NecSuf
