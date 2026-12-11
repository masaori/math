/-
必要十分版: 体の元 `z` が `z⁴ = -1` を満たせば `z⁸ = 1` であることを、体の四則だけから示す。
ゲージ変換した端末行列の行列式（`claim_gauged_terminal_matrix_determinant`）の導出が、
ゲージのスカラー `z²` の冪を消すのに使う。
-/
import Mathlib.Algebra.Order.Field.Basic

namespace Ising2DLambda.NecSuf.KacWard

/-- `z⁴ = -1` ならば `z⁸ = 1`。 -/
theorem pow_eight_of_pow_four_neg_one {K : Type} [Field K]
    {z : K} (hz : z ^ 4 = -1) : z ^ 8 = 1 := by
  calc z ^ 8
      = (z ^ 4) ^ 2 := by rw [← pow_mul]      -- 指数法則 y⁸ = (y⁴)²。
    _ = (-1 : K) ^ 2 := by rw [hz]            -- 約束 z⁴ = -1 の代入。
    _ = 1 := neg_one_sq                       -- (-1)·(-1) = 1。

end Ising2DLambda.NecSuf.KacWard
