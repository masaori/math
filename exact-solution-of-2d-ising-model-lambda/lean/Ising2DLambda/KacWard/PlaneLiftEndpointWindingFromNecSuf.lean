/-
具体版が必要十分版の特殊化として得られることの導出。

持ち上げを平面持ち上げ、変位を各辺の格子変位、二つの群を整数に取り、
成分ごとの変位の和を `claim_closed_walk_plane_displacement` の具体版で供給する。
-/
import Ising2DLambda.KacWard.PlaneLiftEndpointWinding
import Ising2DLambda.NecSuf.KacWard.PlaneLiftEndpointWinding

namespace Ising2DLambda.KacWard

/-- `claim_plane_lift_endpoint_winding` を必要十分版から導く。 -/
theorem planeLift_endpoint_winding_from_necSuf {L m : ℕ} [NeZero L]
    (γ : Fin (m + 1) → OrientedEdge L) (hγ : closedNonbacktrackingWalk γ) :
    planeLift γ (Fin.last (m + 1)) = planeLift γ 0 +
      ((L : ℤ) * verticalDirectedWindingNumber γ,
        (L : ℤ) * horizontalDirectedWindingNumber γ) := by
  have hw := closedWalk_planeDisplacement γ hγ
  exact NecSuf.KacWard.plane_lift_endpoint_winding_necSuf (m + 1) (planeLift γ)
    (fun k => orientedEdgeLatticeStep (γ k)) (planeLift_succ γ) _ hw.1 hw.2

end Ising2DLambda.KacWard
