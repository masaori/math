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

/-- `claim_smoothing_straight_visit_count_update` の具体版 `smoothing_straight_visit_count_update` を、
必要十分版 `smoothing_straight_visit_count_update_necSuf` を通過の局所データへ適用して得る。
直進を局所データの回転が直進であること、軸を縦か否かの二値に取る。選んだ二添字以外の局所データが
変わらないことは仮定 `hother` から、二値 `Bool` が二元しか持たないことは有限の判定から供給する。 -/
theorem smoothing_straight_visit_count_update_from_necSuf {m : ℕ} {V : Type} [DecidableEq V]
    (vertex : Fin m → V) (visit visit' : Fin m → LocalVisit) (a b : Fin m)
    (hcross : IndexCrossing vertex visit a b)
    (hother : ∀ r, r ≠ a → r ≠ b → visit' r = visit r)
    (ha : (visit' a).turn ≠ .straight) (hb : (visit' b).turn ≠ .straight)
    (w : V) (ax : Bool) :
    (Finset.univ.filter fun k : Fin m => vertex k = w ∧
        (visit k).turn = .straight ∧ (visit k).vertical = ax).card
      = (Finset.univ.filter fun k : Fin m => vertex k = w ∧
          (visit' k).turn = .straight ∧ (visit' k).vertical = ax).card
        + (if vertex a = w then 1 else 0) := by
  classical
  obtain ⟨hvtx, hsa, hsb, haxne⟩ := hcross
  have htwo : ∀ x y z : Bool, x ≠ y → z = x ∨ z = y := by decide
  exact smoothing_straight_visit_count_update_necSuf vertex
    (fun r => (visit r).turn = .straight) (fun r => (visit' r).turn = .straight)
    (fun r => (visit r).vertical) (fun r => (visit' r).vertical) a b
    hvtx hsa hsb haxne
    (fun r hra hrb => by rw [hother r hra hrb]; exact ⟨Iff.rfl, rfl⟩)
    ha hb htwo w ax

section NotStraight

variable {L m : ℕ} [NeZero L]

/-- 人手証明の第一段の `k` の側（`smoothedExit_not_straight_left`）を、必要十分版
`smoothedExit_not_straight_necSuf` を接続 `e_k → f_k` と元の接続 `e_l → e_{σ(l)}` に適用して得る。
方向の前進の回転零の場合は `direction_eq_of_stepTurning_eq_zero`、平滑化後の接続の非後退性は
`smoothedExitEdge_mem_nonbacktrackingSuccessors`、`f_k = e_{σ(l)}` は `smoothedExitEdge` の展開から供給する。 -/
theorem smoothedExit_not_straight_left_from_necSuf (γ : Fin (m + 1) → OrientedEdge L)
    (hγ : closedNonbacktrackingWalk γ) {k l : Fin (m + 1)} (hcross : indexPairCrossing γ hγ k l) :
    stepTurning (γ k) (smoothedExitEdge γ k l k) ≠ 0 := by
  have hmem := smoothedExitEdge_mem_nonbacktrackingSuccessors γ hγ hcross k
  have hfk : smoothedExitEdge γ k l k = γ (closedWalkSuccessor l) := by
    unfold Ising2DLambda.KacWard.smoothedExitEdge
    rw [if_pos rfl]
  obtain ⟨-, -, hl, -, -, hsl, haxis⟩ := hcross
  exact smoothedExit_not_straight_necSuf (fun e f => f ∈ nonbacktrackingSuccessors e)
    (fun e f => stepTurning e f = 0) directionNumber directionAxis
    (fun e f hf h => direction_eq_of_stepTurning_eq_zero e f hf h) hmem hfk hl hsl haxis

/-- 人手証明の第一段の `l` の側（`smoothedExit_not_straight_right`）を、同じ必要十分版を `k` と `l` を
入れ替えて適用して得る。 -/
theorem smoothedExit_not_straight_right_from_necSuf (γ : Fin (m + 1) → OrientedEdge L)
    (hγ : closedNonbacktrackingWalk γ) {k l : Fin (m + 1)} (hcross : indexPairCrossing γ hγ k l) :
    stepTurning (γ l) (smoothedExitEdge γ k l l) ≠ 0 := by
  have hmem := smoothedExitEdge_mem_nonbacktrackingSuccessors γ hγ hcross l
  have hfl : smoothedExitEdge γ k l l = γ (closedWalkSuccessor k) := by
    unfold Ising2DLambda.KacWard.smoothedExitEdge
    rw [if_neg (Ne.symm hcross.1), if_pos rfl]
  obtain ⟨-, hk, -, -, hsk, -, haxis⟩ := hcross
  exact smoothedExit_not_straight_necSuf (fun e f => f ∈ nonbacktrackingSuccessors e)
    (fun e f => stepTurning e f = 0) directionNumber directionAxis
    (fun e f hf h => direction_eq_of_stepTurning_eq_zero e f hf h) hmem hfl hk hsk
    (Ne.symm haxis)

end NotStraight

end Ising2DLambda.KacWard
