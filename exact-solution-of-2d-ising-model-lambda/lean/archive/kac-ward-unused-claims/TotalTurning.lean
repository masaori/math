/- 退避: 本文から参照用ノートへ移した主張の形式化で、どの主定理の具体版の依存にも入らないので退避した（元は Ising2DLambda/KacWard/TotalTurning.lean）。ビルドの対象ではない。 -/
/-
章「離散 Whitney 系: トーラス上の閉歩道の回転数」の「回転位相は一歩の回転数の冪である」
（`claim_rotation_phase_as_turning_power`）と「回転位相の積は総回転数の冪である」
（`claim_walk_rotation_phase_total_turning`）の具体版。

一歩の等式は人手証明と同じ三場合の照合で示す。積の等式は末尾の回転を
分離する帰納法で示し、整数指数の加法則に必要な非零性を `z ^ 4 = -1` から得る。
-/
import Ising2DLambda.KacWard.Turn

namespace Ising2DLambda.KacWard

open Ising2DLambda.AlgebraicEigenvalue

/-- 回転位相の表（`def_rotation_phase`）。直進 1・左回転 `z`・右回転 `z⁻¹`。
本文は `z` に `ζ₈^4 = -1` を満たす代数的数を取る（退避の前は Turn.lean に置いていた）。 -/
noncomputable def phaseOfTurn (z : Qbar) : Turn → Qbar
  | .straight => 1
  | .left => z
  | .right => z⁻¹

/-- 回転位相は一歩の回転数の整数冪である（代数的数の体に固定した具体版）。 -/
theorem phaseOfTurn_eq_zpow (z : Qbar) (turn : Turn) :
    phaseOfTurn z turn = z ^ turnValue turn := by
  cases turn
  · simp [phaseOfTurn, turnValue]
  · simp [phaseOfTurn, turnValue]
  · simp [phaseOfTurn, turnValue]

/-- 回転位相の積は総回転数の冪である（`z ^ 4 = -1` の原始 8 乗根の設定）。 -/
theorem walk_rotation_phase_total_turning {z : Qbar} (hz4 : z ^ 4 = -1)
    (turns : List Turn) :
    (turns.map (phaseOfTurn z)).prod = z ^ (turns.map turnValue).sum := by
  have hz : z ≠ 0 := by
    intro hzero
    have hpow : z ^ 4 = 0 := by simp [hzero]
    rw [hpow] at hz4
    norm_num at hz4
  induction turns using List.reverseRecOn with
  | nil =>
      -- 空積・空和・零乗。
      simp
  | append_singleton turns closing ih =>
      -- 本文と同じく末尾の因子を分離し、帰納法の仮定と一歩の位相を順に代入する。
      calc
        ((turns ++ [closing]).map (phaseOfTurn z)).prod =
            (turns.map (phaseOfTurn z)).prod * phaseOfTurn z closing := by simp
        _ = z ^ (turns.map turnValue).sum * phaseOfTurn z closing := by rw [ih]
        _ = z ^ (turns.map turnValue).sum * z ^ turnValue closing := by
          rw [phaseOfTurn_eq_zpow]
        _ = z ^ ((turns.map turnValue).sum + turnValue closing) := by
          rw [zpow_add₀ hz]
        _ = z ^ ((turns ++ [closing]).map turnValue).sum := by simp

end Ising2DLambda.KacWard
