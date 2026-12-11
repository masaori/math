/-
具体版が必要十分版の特殊化として得られることの導出。

有限集合を内側セル集合の境界頂点、点の写像を一周期の持ち上げ点に取る。
持ち上げ点が境界頂点であること、境界頂点がどれかの持ち上げ点であること、
持ち上げ点が相異なることは、具体版の補題と仮定が与える。
-/
import Ising2DLambda.KacWard.WalkBoundaryVertexBijection
import Ising2DLambda.NecSuf.KacWard.BoundaryVertexBijection

namespace Ising2DLambda.KacWard

/-- 出発位置と境界頂点の全単射（`vertexSimpleWalk_departure_equiv_boundaryVertices`）を、
必要十分版 `boundary_vertices_equiv_positions` から作る。 -/
noncomputable def vertexSimpleWalk_departure_equiv_boundaryVertices_from_necSuf
    {L m : ℕ} [NeZero L]
    (γ : Fin (m + 1) → OrientedEdge L)
    (hγ : closedNonbacktrackingWalk γ)
    (hh : horizontalDirectedWindingNumber γ = 0)
    (hv : verticalDirectedWindingNumber γ = 0)
    (hdistinct : Function.Injective
      (fun i : Fin (m + 1) => planeLift γ i.castSucc)) :
    Fin (m + 1) ≃
      {v // v ∈ cellBoundaryVertices
        (oddRayInteriorCellsOfWalk_finite γ hγ hh hv).toFinset} :=
  Ising2DLambda.NecSuf.KacWard.boundary_vertices_equiv_positions
    (cellBoundaryVertices (oddRayInteriorCellsOfWalk_finite γ hγ hh hv).toFinset)
    (fun i : Fin (m + 1) => planeLift γ i.castSucc)
    (vertexSimpleWalk_liftPoint_mem_boundaryVertices γ hγ hh hv hdistinct)
    hdistinct
    (fun v hvtx => interiorCellsOfWalk_boundaryVertex_has_departure γ hγ hh hv v hvtx)

end Ising2DLambda.KacWard
