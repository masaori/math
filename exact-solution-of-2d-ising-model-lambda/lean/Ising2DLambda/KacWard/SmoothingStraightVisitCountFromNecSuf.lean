/- 具体版が必要十分版の特殊化として得られることの導出。 -/
import Ising2DLambda.KacWard.SmoothingStraightVisitCount
import Ising2DLambda.NecSuf.KacWard.SmoothingStraightVisitCount
import Ising2DLambda.KacWard.ClosedWalkPassesFromNecSuf
import Ising2DLambda.KacWard.EdgeDistinctSmoothingCrossingParity
import Ising2DLambda.KacWard.SmoothedSplitClosedWalks

namespace Ising2DLambda.KacWard

open Ising2DLambda.NecSuf.KacWard
open Ising2DLambda.PartitionPolynomial

theorem smoothedStraightVisitCount_from_necSuf {L m : ℕ}
    (γ : Fin (m + 1) → OrientedEdge L)
    (hγ : closedNonbacktrackingWalk γ) (k l : Fin (m + 1))
    (w : Vertex L) (a : ZMod 2) :
    smoothedStraightVisitCount γ hγ k l w a =
      Ising2DLambda.NecSuf.KacWard.smoothedStraightVisitCount γ orientedTarget
        (fun e f => stepTurning e f = 0)
        (fun e => directionAxis (directionNumber e)) k l w a := by
  simp only [smoothedStraightVisitCount,
    Ising2DLambda.NecSuf.KacWard.smoothedStraightVisitCount,
    smoothedExitEdge, Ising2DLambda.NecSuf.KacWard.smoothedSuccessorEdge,
    closedWalkSuccessor_from_necSuf]

/-- `claim_smoothing_straight_visit_count_update` を、必要十分版
`smoothing_straight_visit_count_update_necSuf` を実際の閉じた非後退辺列へ適用して導く。
通過の頂点を終点、直進を一歩の回転の零、方向を方向番号、軸を `directionAxis` に取る。
横断の定義は `indexPairCrossing` から、平滑化の定義は `smoothedExitEdge` の展開から、
`claim_step_advances_direction` の結論は `direction_eq_of_stepTurning_eq_zero` から、
平滑化後の接続の非後退性（`claim_smoothed_exit_nonbacktracking`）は
`smoothedExitEdge_mem_nonbacktrackingSuccessors` から、`ℤ/2ℤ` が二元しか持たないことは
有限の判定から供給する。 -/
theorem smoothing_straight_visit_count_update_from_necSuf {L m : ℕ} [NeZero L]
    (γ : Fin (m + 1) → OrientedEdge L) (hγ : closedNonbacktrackingWalk γ)
    {k l : Fin (m + 1)} (hcross : indexPairCrossing γ hγ k l)
    (w : Vertex L) (a : ZMod 2) :
    vertexAxisStraightVisitCount γ hγ w a =
      smoothedStraightVisitCount γ hγ k l w a +
        (if orientedTarget (γ k) = w then 1 else 0) := by
  classical
  have hmk := smoothedExitEdge_mem_nonbacktrackingSuccessors γ hγ hcross k
  have hml := smoothedExitEdge_mem_nonbacktrackingSuccessors γ hγ hcross l
  obtain ⟨hkl, hk, hl, hv, hsk, hsl, hax⟩ := hcross
  have hfk : smoothedExitEdge γ k l k = γ (closedWalkSuccessor l) := by
    unfold Ising2DLambda.KacWard.smoothedExitEdge
    rw [if_pos rfl]
  have hfl : smoothedExitEdge γ k l l = γ (closedWalkSuccessor k) := by
    unfold Ising2DLambda.KacWard.smoothedExitEdge
    rw [if_neg (Ne.symm hkl), if_pos rfl]
  have hother : ∀ r, r ≠ k → r ≠ l →
      (stepTurning (γ r) (smoothedExitEdge γ k l r) = 0 ↔
        stepTurning (γ r) (γ (closedWalkSuccessor r)) = 0) := by
    intro r hrk hrl
    unfold Ising2DLambda.KacWard.smoothedExitEdge
    rw [if_neg hrk, if_neg hrl]
  have htwo : ∀ x y z : ZMod 2, x ≠ y → z = x ∨ z = y := by decide
  unfold vertexAxisStraightVisitCount smoothedStraightVisitCount
  simp only [closedWalkPassVertex, closedWalkPass]
  convert smoothing_straight_visit_count_update_necSuf
    (fun r => orientedTarget (γ r))
    (fun r => stepTurning (γ r) (γ (closedWalkSuccessor r)) = 0)
    (fun r => stepTurning (γ r) (smoothedExitEdge γ k l r) = 0)
    (fun r => directionNumber (γ r))
    (fun r => directionNumber (γ (closedWalkSuccessor r)))
    (fun r => directionNumber (smoothedExitEdge γ k l r))
    directionAxis k l hv hsk hsl hax
    (congrArg directionNumber hfk) (congrArg directionNumber hfl) hother
    (direction_eq_of_stepTurning_eq_zero _ _ hk)
    (direction_eq_of_stepTurning_eq_zero _ _ hl)
    (direction_eq_of_stepTurning_eq_zero _ _ hmk)
    (direction_eq_of_stepTurning_eq_zero _ _ hml)
    htwo w a using 2

end Ising2DLambda.KacWard
