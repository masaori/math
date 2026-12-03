/-
# 組の積の可換律（**必要十分版**）

具体版: `Ising2D/MathematicalTools/SetNotationAndComplexCartesianArithmetic/ClaimComplexMultiplicationIsCommutative.lean`
（人手 `complex_multiplication_is_commutative`）。具体版をこのファイルの系として導くのは
`Ising2D/MathematicalTools/SetNotationAndComplexCartesianArithmetic/ClaimComplexMultiplicationIsCommutativeFromNecSuf.lean`。

| 具体版の段 | 必要十分版 |
| --- | --- |
| 1 段目（複素数の積の定義） | `calc` の 1 段目（`cartesianPairMul` の定義） |
| 2 段目（積の可換律を 2 箇所へ） | 2 段目（`hmul`） |
| 3 段目（積の可換律を 2 箇所へ） | 3 段目（`hmul`） |
| 4 段目（和の可換律） | 4 段目（`hadd`） |
| 5 段目（複素数の積の定義を右辺から左辺へ） | 5 段目（`cartesianPairMul` の定義） |

## 何が効いているか / 効いていないか

- 効くのは、組の積の式 `(a, b)(c, d) = (ac − bd, ad + bc)` と、係数の積の可換律 `xy = yx` と和の可換律 `x + y = y + x` だけである。
- 係数の結合律・分配律・単位元・逆元、差がどう定まるか、係数が実数であることは効いていない。
- `hmul` はこのファイルの `calc` の 2・3 段目（具体版の 2・3 段目）に、`hadd` は 4 段目（具体版の 4 段目）に要る。どちらも外すと具体版と同じ手順では閉じない。
-/
import Ising2D.NecSuf.CartesianPairMulZero

namespace Ising2D.NecSuf

/-- **`complex_multiplication_is_commutative`** の必要十分版: 係数で積と和が可換なら、組の積で `q p = p q`。 -/
theorem cartesianPairMul_comm {R : Type*} [Mul R] [Add R] [Sub R]
    (hmul : ∀ x y : R, x * y = y * x) (hadd : ∀ x y : R, x + y = y + x) (p q : R × R) :
    cartesianPairMul q p = cartesianPairMul p q :=
  calc cartesianPairMul q p
      = (q.1 * p.1 - q.2 * p.2, q.1 * p.2 + q.2 * p.1) := rfl                 -- 組の積の定義
    _ = (p.1 * q.1 - p.2 * q.2, q.1 * p.2 + q.2 * p.1) := by
        rw [hmul q.1 p.1, hmul q.2 p.2]                                       -- 積の可換律を 2 箇所へ
    _ = (p.1 * q.1 - p.2 * q.2, p.2 * q.1 + p.1 * q.2) := by
        rw [hmul q.1 p.2, hmul q.2 p.1]                                       -- 積の可換律を 2 箇所へ
    _ = (p.1 * q.1 - p.2 * q.2, p.1 * q.2 + p.2 * q.1) := by
        rw [hadd (p.2 * q.1) (p.1 * q.2)]                                     -- 和の可換律
    _ = cartesianPairMul p q := rfl                                           -- 組の積の定義

end Ising2D.NecSuf
