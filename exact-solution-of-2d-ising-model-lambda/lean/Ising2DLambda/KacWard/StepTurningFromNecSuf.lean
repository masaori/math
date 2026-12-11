/-
具体版が必要十分版の特殊化として得られることの導出。

一歩の回転数の二つの主張（`step_advances_direction`・`stepTurning_reversed_pair`）を、
方向番号の対 `(directionNumber e, directionNumber f)` に必要十分版
`step_advances_direction_necSuf`・`reversed_pair_turn_sign_necSuf` を適用して得る。
必要十分版が要求する「後退でない」こと `b ≠ a + 2` は、後続辺の定義と
始点・方向の組の単射性 `sourceDirection_bijective` が与える。
-/
import Ising2DLambda.KacWard.StepTurning
import Ising2DLambda.NecSuf.KacWard.StepAdvancesDirection

namespace Ising2DLambda.KacWard

/-- 後続辺の方向番号は、元の辺の方向番号に 2 を足したものではない。 -/
theorem directionNumber_successor_ne_add_two {L : ℕ} [NeZero L]
    (e f : OrientedEdge L) (hf : f ∈ nonbacktrackingSuccessors e) :
    directionNumber f ≠ directionNumber e + 2 := by
  intro h
  have hs : orientedSource f = orientedTarget e := (Finset.mem_filter.mp hf).2.1.symm
  have hr : orientedSource (reversal e) = orientedTarget e := by
    rcases e with ⟨edge, false | true⟩ <;> rfl
  have heq : f = reversal e := sourceDirection_bijective.1
    (Prod.ext (hs.trans hr.symm) (h.trans (directionNumber_reversal e).symm))
  exact (Finset.mem_filter.mp hf).2.2 heq

/-- `claim_step_advances_direction`: 方向番号の対に必要十分版 `step_advances_direction_necSuf`
を適用する。 -/
theorem step_advances_direction_from_necSuf {L : ℕ} [NeZero L]
    (e f : OrientedEdge L) (hf : f ∈ nonbacktrackingSuccessors e) :
    directionNumber f = directionNumber e + directionResidueProjection (stepTurning e f) := by
  have h := Ising2DLambda.NecSuf.KacWard.step_advances_direction_necSuf
    (directionNumber e) (directionNumber f) (directionNumber_successor_ne_add_two e f hf)
  simp only [stepTurning, if_pos hf, directionResidueProjection]
  convert h using 2
  split_ifs <;> simp

/-- 逆向きに巡った隣接二歩の回転数の符号反転を、方向番号の対に必要十分版
`reversed_pair_turn_sign_necSuf` を適用して得る。 -/
theorem stepTurning_reversed_pair_from_necSuf {L : ℕ} [NeZero L] (e f : OrientedEdge L)
    (hf : f ∈ nonbacktrackingSuccessors e) :
    stepTurning (reversal f) (reversal e) = -stepTurning e f := by
  have hrev : reversal e ∈ nonbacktrackingSuccessors (reversal f) :=
    reversal_mem_nonbacktrackingSuccessors_reversal e f hf
  simp only [stepTurning, if_pos hf, if_pos hrev]
  rw [directionNumber_reversal, directionNumber_reversal]
  exact Ising2DLambda.NecSuf.KacWard.reversed_pair_turn_sign_necSuf
    (directionNumber e) (directionNumber f) (directionNumber_successor_ne_add_two e f hf)

end Ising2DLambda.KacWard
