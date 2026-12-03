/-
# 組の積で `(1, 0)` は単位元（**必要十分版**）

具体版: `Ising2D/MathematicalTools/SetNotationAndComplexCartesianArithmetic/ClaimComplexOneIsMultiplicativeIdentity.lean`
（人手 `complex_one_is_multiplicative_identity`）。具体版をこのファイルの系として導くのは
`Ising2D/MathematicalTools/SetNotationAndComplexCartesianArithmetic/ClaimComplexOneIsMultiplicativeIdentityFromNecSuf.lean`。

| 具体版の段 | 必要十分版 |
| --- | --- |
| `complex_one_is_multiplicative_identity_right` の 1 段目（`1_ℂ = (1, 0)`） | 主張の左辺を組 `(1, 0)` で書く |
| 2 段目（複素数の積の定義） | `cartesianPairMul_one` の `calc` の 1 段目 |
| 3 段目（`x·1 = x` を 2 箇所へ） | 2 段目（`hone`） |
| 4 段目（`x·0 = 0` を 2 箇所へ） | 3 段目（`hzero`） |
| 5 段目（`a − 0 = a`） | 4 段目（`hsub`） |
| 6 段目（`0 + x = x`） | 5 段目（`hadd`） |
| `complex_one_is_multiplicative_identity_left` の 1 段目（積の可換律） | `cartesianPairOne_mul` の 1 段目（`cartesianPairMul_comm`） |
| 2 段目（上の鎖） | 2 段目（`cartesianPairMul_one`） |

## 何が効いているか / 効いていないか

- 右から掛ける式 `p (1, 0) = p` に効くのは、組の積の式と、係数での `x·1 = x`・`x·0 = 0`・`x − 0 = x`・`0 + x = x` だけである。
- 左から掛ける式 `(1, 0) p = p` には、加えて組の積の可換律（係数の積と和の可換律 `hmul`・`hcomm`）が効く。人手は可換律を経て右の式へ帰着するので、
  左の単位元 `1·x = x` は仮定しない。
- 係数の結合律・分配律・逆元、係数が実数であることは効いていない。
- どの仮定も外すと具体版と同じ手順では閉じない（`hone`・`hzero`・`hsub`・`hadd` は右の鎖の 2〜5 段目、`hmul`・`hcomm` は左の鎖の 1 段目に要る）。
-/
import Ising2D.NecSuf.CartesianPairMulComm

namespace Ising2D.NecSuf

/-- **`complex_one_is_multiplicative_identity`** の一つ目の式の必要十分版: 組の積で `p (1, 0) = p`。 -/
theorem cartesianPairMul_one {R : Type*} [Mul R] [Add R] [Sub R] [Zero R] [One R]
    (hone : ∀ x : R, x * 1 = x) (hzero : ∀ x : R, x * 0 = 0) (hsub : ∀ x : R, x - 0 = x)
    (hadd : ∀ x : R, 0 + x = x) (p : R × R) :
    cartesianPairMul p (1, 0) = p :=
  calc cartesianPairMul p (1, 0)
      = (p.1 * 1 - p.2 * 0, p.1 * 0 + p.2 * 1) := rfl                  -- 組の積の定義
    _ = (p.1 - p.2 * 0, p.1 * 0 + p.2) := by rw [hone p.1, hone p.2]    -- `x·1 = x` を 2 箇所へ
    _ = (p.1 - 0, 0 + p.2) := by rw [hzero p.2, hzero p.1]              -- `x·0 = 0` を 2 箇所へ
    _ = (p.1, 0 + p.2) := by rw [hsub p.1]                              -- `x − 0 = x`
    _ = (p.1, p.2) := by rw [hadd p.2]                                  -- `0 + x = x`

/-- **`complex_one_is_multiplicative_identity`** の二つ目の式の必要十分版: 組の積で `(1, 0) p = p`。 -/
theorem cartesianPairOne_mul {R : Type*} [Mul R] [Add R] [Sub R] [Zero R] [One R]
    (hone : ∀ x : R, x * 1 = x) (hzero : ∀ x : R, x * 0 = 0) (hsub : ∀ x : R, x - 0 = x)
    (hadd : ∀ x : R, 0 + x = x) (hmul : ∀ x y : R, x * y = y * x) (hcomm : ∀ x y : R, x + y = y + x)
    (p : R × R) :
    cartesianPairMul (1, 0) p = p :=
  calc cartesianPairMul (1, 0) p
      = cartesianPairMul p (1, 0) := cartesianPairMul_comm hmul hcomm p (1, 0)   -- 組の積の可換律
    _ = p := cartesianPairMul_one hone hzero hsub hadd p                         -- 上の鎖

end Ising2D.NecSuf
