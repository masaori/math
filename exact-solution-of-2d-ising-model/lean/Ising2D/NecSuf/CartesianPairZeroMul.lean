/-
# 組の積で 0 の組を左から掛けると 0 の組になる（**必要十分版**）

具体版: `Ising2D/MathematicalTools/SetNotationAndComplexCartesianArithmetic/ClaimComplexZeroTimesIsZero.lean`
（人手 `complex_zero_times_is_zero`）。具体版をこのファイルの系として導くのは
`Ising2D/MathematicalTools/SetNotationAndComplexCartesianArithmetic/ClaimComplexZeroTimesIsZeroFromNecSuf.lean`。
組の積 `cartesianPairMul` は `CartesianPairMulZero.lean`（右から 0 を掛ける側）の定義を使う。

| 具体版の段 | 必要十分版 |
| --- | --- |
| 1 段目（`0_ℂ = (0, 0)`） | 主張の左辺を組 `(0, 0)` で書く |
| 2 段目（複素数の積の定義） | `calc` の 1 段目（`cartesianPairMul` の定義） |
| 3 段目（`0·x = 0` を 4 箇所へ） | 2 段目（`hmul`） |
| 4 段目（`0 − 0 = 0`） | 3 段目（`hsub`） |
| 5 段目（`0 + 0 = 0`） | 4 段目（`hadd`） |
| 6 段目（`(0, 0) = 0_ℂ`） | 主張の右辺を組 `(0, 0)` で書く |

## 何が効いているか / 効いていないか

- 効くのは、係数の積の式 `(a, b)(c, d) = (ac − bd, ad + bc)` と、係数での 3 つの等式 `0·x = 0`・`0 − 0 = 0`・`0 + 0 = 0` だけである。
- 係数が体・環であること（結合律・分配律・可換律・逆元）、`i² = −1`、実数であることは効いていない。
  とくに乗法の可換律は効いていないので、右から掛ける側（`cartesianPairMul_zero`）の `x·0 = 0` からは導けず、`0·x = 0` を別に仮定する。
- `hmul` はこのファイルの `calc` の 2 段目（具体版の 3 段目）に、`hsub` は 3 段目（具体版の 4 段目）に、`hadd` は 4 段目（具体版の 5 段目）に要る。どれも外すと具体版と同じ手順では閉じない。
-/
import Ising2D.NecSuf.CartesianPairMulZero

namespace Ising2D.NecSuf

/-- **`complex_zero_times_is_zero`** の必要十分版: 係数で `0·x = 0`・`0 − 0 = 0`・`0 + 0 = 0` なら、
組の積で `(0, 0) p = (0, 0)`。 -/
theorem cartesianPairZeroMul {R : Type*} [Mul R] [Add R] [Sub R] [Zero R]
    (hmul : ∀ x : R, 0 * x = 0) (hsub : (0 : R) - 0 = 0) (hadd : (0 : R) + 0 = 0) (p : R × R) :
    cartesianPairMul (0, 0) p = (0, 0) :=
  calc cartesianPairMul (0, 0) p
      = (0 * p.1 - 0 * p.2, 0 * p.2 + 0 * p.1) := rfl      -- 組の積の定義
    _ = ((0 : R) - 0, (0 : R) + 0) := by rw [hmul p.1, hmul p.2]   -- `0·x = 0` を 4 箇所へ
    _ = (0, (0 : R) + 0) := by rw [hsub]                    -- `0 − 0 = 0`
    _ = (0, 0) := by rw [hadd]                              -- `0 + 0 = 0`

end Ising2D.NecSuf
