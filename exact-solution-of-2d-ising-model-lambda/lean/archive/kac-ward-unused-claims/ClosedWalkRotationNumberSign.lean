/- 退避: 本文の主定理の閉包に入らない「閉歩道の回転位相積は回転数の符号である」を参照用ノート「不採用経路: 閉歩道の回転位相積の符号と横断のない反例」へ移したため退避した（元は Ising2DLambda/KacWard/ClosedWalkRotationNumberSign.lean）。ビルドの対象ではない。 -/
/-
「閉歩道の回転位相積は回転数の符号である」の具体版。
循環総回転数 `n`、回転数 `r` と等式 `n = 4*r` に固定し、人手証明の四段に対応させる。
-/
import Ising2DLambda.KacWard.ClosedWalkRotationPhase

namespace Ising2DLambda.KacWard

open Ising2DLambda.AlgebraicEigenvalue

theorem closed_walk_rotation_phase_sign {z : Qbar} (hz4 : z ^ 4 = -1)
    (turns : List Turn) (closing : Turn) (r : ℤ)
    (hr : (turns.map turnValue).sum + turnValue closing = 4 * r) :
    (turns.map (phaseOfTurn z)).prod * phaseOfTurn z closing = (-1 : Qbar) ^ r := by
  calc
    (turns.map (phaseOfTurn z)).prod * phaseOfTurn z closing =
        z ^ ((turns.map turnValue).sum + turnValue closing) :=
      closed_walk_rotation_phase hz4 turns closing
    _ = z ^ ((4 : ℤ) * r) := by rw [hr]
    _ = (z ^ (4 : ℤ)) ^ r := by rw [zpow_mul]
    _ = (-1 : Qbar) ^ r := by
      have hz4z : z ^ (4 : ℤ) = -1 := by
        change z ^ ((4 : ℕ) : ℤ) = -1
        rw [zpow_natCast, hz4]
      rw [hz4z]

end Ising2DLambda.KacWard
