/-
具体版が必要十分版の特殊化として得られることの導出。

一歩の回転数の二つの主張（`step_advances_direction`・`stepTurning_reversed_pair`）を、
有向辺・頂点・始点・終点・方向番号・反転に必要十分版
`step_advances_direction_necSuf`・`reversed_pair_turn_sign_necSuf` を適用して得る。
必要十分版の仮定は、反転の始点 `src(ι(e)) = tgt(e)`（定義から）、
`directionNumber_reversal`（`claim_reversal_direction_shift`）、
`sourceDirection_bijective` の単射性（`claim_source_direction_bijection`）、
後続辺の定義 `nonbacktrackingSuccessors` が与える。
-/
import Ising2DLambda.KacWard.StepTurning
import Ising2DLambda.NecSuf.KacWard.StepAdvancesDirection

namespace Ising2DLambda.KacWard

/-- 反転した有向辺の始点は、元の有向辺の終点である（反転と端点の定義）。 -/
theorem orientedSource_reversal_eq_orientedTarget {L : ℕ} (e : OrientedEdge L) :
    orientedSource (reversal e) = orientedTarget e := by
  rcases e with ⟨edge, false | true⟩ <;> rfl

/-- 後続辺の方向番号は、元の辺の方向番号に 2 を足したものではない
（必要十分版 `successor_direction_ne_add_two_necSuf` の適用）。 -/
theorem directionNumber_successor_ne_add_two {L : ℕ} [NeZero L]
    (e f : OrientedEdge L) (hf : f ∈ nonbacktrackingSuccessors e) :
    directionNumber f ≠ directionNumber e + 2 :=
  Ising2DLambda.NecSuf.KacWard.successor_direction_ne_add_two_necSuf
    orientedSource orientedTarget directionNumber reversal
    orientedSource_reversal_eq_orientedTarget directionNumber_reversal
    sourceDirection_bijective.1 e f
    (Finset.mem_filter.mp hf).2.1.symm (Finset.mem_filter.mp hf).2.2

/-- `claim_step_advances_direction`: 必要十分版 `step_advances_direction_necSuf` を適用する。 -/
theorem step_advances_direction_from_necSuf {L : ℕ} [NeZero L]
    (e f : OrientedEdge L) (hf : f ∈ nonbacktrackingSuccessors e) :
    directionNumber f = directionNumber e + directionResidueProjection (stepTurning e f) := by
  have h := Ising2DLambda.NecSuf.KacWard.step_advances_direction_necSuf
    orientedSource orientedTarget directionNumber reversal
    orientedSource_reversal_eq_orientedTarget directionNumber_reversal
    sourceDirection_bijective.1 e f
    (Finset.mem_filter.mp hf).2.1.symm (Finset.mem_filter.mp hf).2.2
  simp only [stepTurning, if_pos hf, directionResidueProjection]
  convert h using 2
  split_ifs <;> simp

/-- 逆向きに巡った隣接二歩の回転数の符号反転を、必要十分版
`reversed_pair_turn_sign_necSuf` を適用して得る。 -/
theorem stepTurning_reversed_pair_from_necSuf {L : ℕ} [NeZero L] (e f : OrientedEdge L)
    (hf : f ∈ nonbacktrackingSuccessors e) :
    stepTurning (reversal f) (reversal e) = -stepTurning e f := by
  have hrev : reversal e ∈ nonbacktrackingSuccessors (reversal f) :=
    reversal_mem_nonbacktrackingSuccessors_reversal e f hf
  simp only [stepTurning, if_pos hf, if_pos hrev]
  exact Ising2DLambda.NecSuf.KacWard.reversed_pair_turn_sign_necSuf
    orientedSource orientedTarget directionNumber reversal
    orientedSource_reversal_eq_orientedTarget directionNumber_reversal
    sourceDirection_bijective.1 e f
    (Finset.mem_filter.mp hf).2.1.symm (Finset.mem_filter.mp hf).2.2

end Ising2DLambda.KacWard
