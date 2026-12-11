/- 具体版 `closedWalk_smoothing_crossing_number_update` が、一つの項だけが変わる有限和の更新
（必要十分版 `single_fiber_update_sum_necSuf`）の特殊化として得られることの導出。
具体版の証明と同じ部品（頂点ごとの分解、横断の頂点での平滑化前後の積表示、各軸の直進通過数の更新、
他の頂点の不変性）を作り、必要十分版の仮定へ渡す。 -/
import Ising2DLambda.KacWard.SmoothingCrossingNumberUpdate
import Ising2DLambda.KacWard.EdgeDistinctSmoothingCrossingParity
import Ising2DLambda.NecSuf.KacWard.SmoothingCrossingNumberUpdate

namespace Ising2DLambda.KacWard

open Ising2DLambda.NecSuf.KacWard Ising2DLambda.PartitionPolynomial

variable {L m : ℕ} [NeZero L]

/-- `claim_smoothing_crossing_number_update` を必要十分版から導く:
`c(γ) + 1 = c_sm(γ; k, l) + n_{v,0}(γ) + n_{v,1}(γ)`（`v` は横断の頂点）。 -/
theorem smoothing_crossing_number_update_from_necSuf (γ : Fin (m + 1) → OrientedEdge L)
    (hγ : closedNonbacktrackingWalk γ) {k l : Fin (m + 1)} (hcross : indexPairCrossing γ hγ k l) :
    closedWalkCrossingNumber γ hγ + 1 =
      smoothedCrossingNumber γ hγ k l
        + vertexAxisStraightVisitCount γ hγ (orientedTarget (γ k)) 0
        + vertexAxisStraightVisitCount γ hγ (orientedTarget (γ k)) 1 := by
  classical
  have hIndex : IndexCrossing (fun r => orientedTarget (γ r))
      (closedWalkLocalVisit γ fun r => γ (closedWalkSuccessor r)) k l := by
    obtain ⟨-, -, -, hv, hs1, hs2, hax⟩ := hcross
    refine ⟨hv, ?_, ?_, ?_⟩
    · exact (closedWalkLocalVisit_straight_iff _ _ _).mpr hs1
    · exact (closedWalkLocalVisit_straight_iff _ _ _).mpr hs2
    · exact (closedWalkLocalVisit_vertical_ne_iff _ _ _ _ _).mpr hax
  have hother : ∀ r, r ≠ k → r ≠ l →
      closedWalkLocalVisit γ (smoothedExitEdge γ k l) r =
        closedWalkLocalVisit γ (fun r => γ (closedWalkSuccessor r)) r := by
    intro r hrk hrl
    simp only [closedWalkLocalVisit, smoothedExitEdge, if_neg hrk, if_neg hrl]
  have ha : (closedWalkLocalVisit γ (smoothedExitEdge γ k l) k).turn ≠ .straight := by
    rw [Ne, closedWalkLocalVisit_straight_iff]
    exact smoothedExit_not_straight_left γ hγ hcross
  have hb : (closedWalkLocalVisit γ (smoothedExitEdge γ k l) l).turn ≠ .straight := by
    rw [Ne, closedWalkLocalVisit_straight_iff]
    exact smoothedExit_not_straight_right γ hγ hcross
  have h0 : decide ((0 : ZMod 2) = 1) = false := by decide
  have h1 : decide ((1 : ZMod 2) = 1) = true := by decide
  -- 平滑化の前後の横断数の頂点ごとの分解（`claim_crossing_number_vertex_decomposition`）
  have hdecomp : closedWalkCrossingNumber γ hγ =
      ∑ w : Vertex L, vertexwiseCrossingNumber γ hγ w := by
    rw [closedWalkCrossingNumber_eq_localVisit, crossing_number_vertex_decomposition]
    exact Finset.sum_congr rfl fun w _ => (vertexwiseCrossingNumber_eq_localVisit γ hγ w).symm
  have hdecomp' : smoothedCrossingNumber γ hγ k l =
      ∑ w : Vertex L, smoothedVertexwiseCrossingNumber γ hγ k l w := by
    rw [smoothedCrossingNumber_eq_localVisit, crossing_number_vertex_decomposition]
    exact Finset.sum_congr rfl fun w _ =>
      (smoothedVertexwiseCrossingNumber_eq_localVisit γ hγ k l w).symm
  -- 横断の頂点の各軸の直進通過数は平滑化で一つ減る（`claim_smoothing_straight_visit_count_update`）
  have hstraight (a : ZMod 2) (ax : Bool) (hax : decide (a = 1) = ax) :
      vertexAxisStraightVisitCount γ hγ (orientedTarget (γ k)) a =
        smoothedStraightVisitCount γ hγ k l (orientedTarget (γ k)) a + 1 := by
    rw [vertexAxisStraightVisitCount_eq_localVisit, smoothedStraightVisitCount_eq_localVisit, hax,
      smoothing_straight_visit_count_update (fun r => orientedTarget (γ r))
        (closedWalkLocalVisit γ fun r => γ (closedWalkSuccessor r))
        (closedWalkLocalVisit γ (smoothedExitEdge γ k l)) k l hIndex hother ha hb
        (orientedTarget (γ k)) ax, if_pos rfl]
  -- 横断の頂点での平滑化前の横断数（`claim_vertex_crossing_number_factorization`）
  have hbefore : vertexwiseCrossingNumber γ hγ (orientedTarget (γ k)) =
      vertexAxisStraightVisitCount γ hγ (orientedTarget (γ k)) 0 *
        vertexAxisStraightVisitCount γ hγ (orientedTarget (γ k)) 1 := by
    rw [vertexwiseCrossingNumber_eq_localVisit, vertexAxisStraightVisitCount_eq_localVisit,
      vertexAxisStraightVisitCount_eq_localVisit, h0, h1]
    exact vertex_crossing_number_factorization _ _ _
  -- 横断の頂点での平滑化後の横断数（`claim_smoothing_vertex_crossing_number_update`）
  have hafter : smoothedVertexwiseCrossingNumber γ hγ k l (orientedTarget (γ k)) =
      (vertexAxisStraightVisitCount γ hγ (orientedTarget (γ k)) 0 - 1) *
        (vertexAxisStraightVisitCount γ hγ (orientedTarget (γ k)) 1 - 1) := by
    rw [smoothedVertexwiseCrossingNumber_eq_localVisit, vertexAxisStraightVisitCount_eq_localVisit,
      vertexAxisStraightVisitCount_eq_localVisit, h0, h1]
    exact smoothing_vertex_crossing_number_update _ _ _ k l hIndex hother ha hb
  -- 他の頂点では変わらない（`claim_smoothing_other_vertex_crossing_invariance`）
  have hinv : ∀ w, w ≠ orientedTarget (γ k) →
      smoothedVertexwiseCrossingNumber γ hγ k l w = vertexwiseCrossingNumber γ hγ w := by
    intro w hw
    rw [smoothedVertexwiseCrossingNumber_eq_localVisit, vertexwiseCrossingNumber_eq_localVisit]
    exact smoothing_other_vertex_crossing_invariance _ _ _ k l hIndex hother ha hb w (Ne.symm hw)
  -- 各軸の直進通過数は一以上（`claim_smoothing_straight_visit_count_update` の結論から）
  have hzero := hstraight 0 false h0
  have hone := hstraight 1 true h1
  exact single_fiber_update_sum_necSuf (closedWalkCrossingNumber γ hγ)
    (smoothedCrossingNumber γ hγ k l) (vertexwiseCrossingNumber γ hγ)
    (smoothedVertexwiseCrossingNumber γ hγ k l) (orientedTarget (γ k))
    (vertexAxisStraightVisitCount γ hγ (orientedTarget (γ k)) 0)
    (vertexAxisStraightVisitCount γ hγ (orientedTarget (γ k)) 1)
    hdecomp hdecomp' hbefore hafter (by omega) (by omega) hinv

end Ising2DLambda.KacWard
