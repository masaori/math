/- 退避: 本文から参照用ノートへ移した主張の形式化で、どの主定理の具体版の依存にも入らないので退避した（元は Ising2DLambda/NecSuf/KacWard/ReversalRotationPhase.lean）。ビルドの対象ではない。 -/
/-
必要十分版: 三つの非後退回転の場合と、その回転位相。
位相は任意の体の元で与え、辺、トーラス、加法構造は必要ない。
-/
import Mathlib.Algebra.Field.Basic

namespace Ising2DLambda.NecSuf.KacWard

inductive Turn
  | straight
  | left
  | right
  deriving DecidableEq

/-- 三つの非後退回転へ与える位相。 -/
def phaseOfTurn {K : Type*} [Field K] (z : K) : Turn → K
  | .straight => 1
  | .left => z
  | .right => z⁻¹

end Ising2DLambda.NecSuf.KacWard
