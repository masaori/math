/-
# 組の和で 0 の組を左から足しても変わらない（**必要十分版**）

具体版: `Ising2D/MathematicalTools/SetNotationAndComplexCartesianArithmetic/ClaimComplexZeroPlusIsOriginal.lean`
（人手 `complex_zero_plus_is_original`）。具体版をこのファイルの系として導くのは
`Ising2D/MathematicalTools/SetNotationAndComplexCartesianArithmetic/ClaimComplexZeroPlusIsOriginalFromNecSuf.lean`。

| 具体版の段 | 必要十分版 |
| --- | --- |
| 1 段目（`0_ℂ = (0, 0)`） | 主張の左辺を組 `(0, 0)` で書く |
| 2 段目（複素数の和の定義） | `calc` の 1 段目（`cartesianPairAdd` の定義） |
| 3 段目（`0 + x = x` を 2 箇所へ） | 2 段目（`hadd`） |
| 4 段目（`(a, b) = z`） | 3 段目（組の等式） |

## 何が効いているか / 効いていないか

- 効くのは、成分ごとの和の式 `(a, b) + (c, d) = (a + c, b + d)` と、係数での左からの単位元 `0 + x = x` だけである。
- 係数の乗法・差、加法の結合律・可換律・逆元、係数が実数であることは効いていない。
  とくに加法の可換律は効いていないので、右から足す形 `x + 0 = x` からは導けず、`0 + x = x` を仮定する。
- `hadd` はこのファイルの `calc` の 2 段目（具体版の 3 段目）に要る。外すと具体版と同じ手順では閉じない。
-/
import Mathlib.Algebra.Group.Defs

namespace Ising2D.NecSuf

/-- 組の和 `(a, b) + (c, d) := (a + c, b + d)`（人手 `definition_of_cc` の和の式を係数 `R` で書いたもの）。 -/
def cartesianPairAdd {R : Type*} [Add R] (p q : R × R) : R × R :=
  (p.1 + q.1, p.2 + q.2)

/-- **`complex_zero_plus_is_original`** の必要十分版: 係数で `0 + x = x` なら、組の和で `(0, 0) + p = p`。 -/
theorem cartesianPairZeroAdd {R : Type*} [Add R] [Zero R]
    (hadd : ∀ x : R, 0 + x = x) (p : R × R) :
    cartesianPairAdd (0, 0) p = p :=
  calc cartesianPairAdd (0, 0) p
      = (0 + p.1, 0 + p.2) := rfl                            -- 組の和の定義
    _ = (p.1, p.2) := by rw [hadd p.1, hadd p.2]             -- `0 + x = x` を 2 箇所へ
    _ = p := rfl                                             -- 組の等式

end Ising2D.NecSuf
