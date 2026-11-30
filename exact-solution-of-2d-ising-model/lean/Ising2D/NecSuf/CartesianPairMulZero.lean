/-
# 組の積で 0 の組を右から掛けると 0 の組になる（**必要十分版**）

具体版: `Ising2D/MathematicalTools/SetNotationAndComplexCartesianArithmetic/ClaimComplexTimesZeroIsZero.lean`
（人手 `complex_times_zero_is_zero`）。具体版をこのファイルの系として導くのは
`Ising2D/MathematicalTools/SetNotationAndComplexCartesianArithmetic/ClaimComplexTimesZeroIsZeroFromNecSuf.lean`。

| 具体版の段 | 必要十分版 |
| --- | --- |
| 1 段目（`0_ℂ = (0, 0)`） | 主張の左辺を組 `(0, 0)` で書く |
| 2 段目（複素数の積の定義） | `calc` の 1 段目（`cartesianPairMul` の定義） |
| 3 段目（`x·0 = 0` を 4 箇所へ） | 2 段目（`hmul`） |
| 4 段目（`0 − 0 = 0`） | 3 段目（`hsub`） |
| 5 段目（`0 + 0 = 0`） | 4 段目（`hadd`） |
| 6 段目（`(0, 0) = 0_ℂ`） | 主張の右辺を組 `(0, 0)` で書く |

## 何が効いているか / 効いていないか

- 効くのは、係数の積の式 `(a, b)(c, d) = (ac − bd, ad + bc)` と、係数での 3 つの等式 `x·0 = 0`・`0 − 0 = 0`・`0 + 0 = 0` だけである。
- 係数が体・環であること（結合律・分配律・可換律・逆元）、`i² = −1`、実数であることは効いていない。
- `hmul` はこのファイルの `calc` の 2 段目（具体版の 3 段目）に、`hsub` は 3 段目（具体版の 4 段目）に、`hadd` は 4 段目（具体版の 5 段目）に要る。どれも外すと具体版と同じ手順では閉じない。
-/
import Mathlib.Data.Prod.Basic
import Mathlib.Algebra.Group.Defs

namespace Ising2D.NecSuf

/-- 組の積 `(a, b)(c, d) := (ac − bd, ad + bc)`（人手 `definition_of_cc` の積の式を係数 `R` で書いたもの）。 -/
def cartesianPairMul {R : Type*} [Mul R] [Add R] [Sub R] (p q : R × R) : R × R :=
  (p.1 * q.1 - p.2 * q.2, p.1 * q.2 + p.2 * q.1)

/-- **`complex_times_zero_is_zero`** の必要十分版: 係数で `x·0 = 0`・`0 − 0 = 0`・`0 + 0 = 0` なら、
組の積で `p (0, 0) = (0, 0)`。 -/
theorem cartesianPairMul_zero {R : Type*} [Mul R] [Add R] [Sub R] [Zero R]
    (hmul : ∀ x : R, x * 0 = 0) (hsub : (0 : R) - 0 = 0) (hadd : (0 : R) + 0 = 0) (p : R × R) :
    cartesianPairMul p (0, 0) = (0, 0) :=
  calc cartesianPairMul p (0, 0)
      = (p.1 * 0 - p.2 * 0, p.1 * 0 + p.2 * 0) := rfl      -- 組の積の定義
    _ = ((0 : R) - 0, (0 : R) + 0) := by rw [hmul p.1, hmul p.2]   -- `x·0 = 0` を 4 箇所へ
    _ = (0, (0 : R) + 0) := by rw [hsub]                    -- `0 − 0 = 0`
    _ = (0, 0) := by rw [hadd]                              -- `0 + 0 = 0`

end Ising2D.NecSuf
