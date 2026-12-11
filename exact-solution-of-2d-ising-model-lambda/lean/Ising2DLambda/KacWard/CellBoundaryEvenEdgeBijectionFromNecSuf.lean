/-
具体版が必要十分版の特殊化として得られることの導出。

セルを格子セル、各セルの辺を `edgesOfCell`、境界を `planeCellBoundary`、頂点と辺の接続を
端点集合 `gridEdgeEndpoints` への所属、四辺の和を格子頂点の四辺の指示値の和に取る。
引用する主張の結論は具体版（`boundary_fourEdge_even`・`gridIncidentEven_iff`・
`planeCellBoundary_injective`・`evenEdgeSet_cell_boundary`）で供給する。
必要十分版の偶辺集合と本文の偶辺集合 `IsEvenCellEdgeSubset` は、格子頂点を行と列の組で
量化するかの違いだけなので、値の集合の間の全単射で写す。
-/
import Ising2DLambda.KacWard.CellBoundaryEvenEdgeBijection
import Ising2DLambda.NecSuf.KacWard.CellBoundaryEvenEdgeBijection

namespace Ising2DLambda.KacWard

/-- `claim_cell_boundary_even_edge_bijection` を必要十分版から導く。 -/
theorem cellBoundary_evenEdge_bijective_from_necSuf (cells : Finset GridCell)
    (hconnected : EdgeConnectedCellSet (↑cells : Set GridCell)ᶜ) :
    Function.Bijective (cellBoundaryEvenEdgeMap cells) := by
  let incident : GridVertex → GridEdge → Prop := fun v e => v ∈ gridEdgeEndpoints e
  let fourSum : Finset GridEdge → GridVertex → ZMod 2 := fun A v =>
    (if (false, (v.1, v.2)) ∈ A then (1 : ZMod 2) else 0) +
      (if (false, (v.1, v.2 - 1)) ∈ A then 1 else 0) +
      (if (true, (v.1, v.2)) ∈ A then 1 else 0) +
      (if (true, (v.1 - 1, v.2)) ∈ A then 1 else 0)
  have hadm : ∀ E, Ising2DLambda.NecSuf.KacWard.IsEvenEdgeSubsetNecSuf edgesOfCell incident
      cells E ↔ IsEvenCellEdgeSubset cells E := by
    intro E
    simp only [Ising2DLambda.NecSuf.KacWard.IsEvenEdgeSubsetNecSuf, IsEvenCellEdgeSubset,
      cellEdges, incident, Prod.forall]
  have hbij := Ising2DLambda.NecSuf.KacWard.boundary_even_edge_bijective_necSuf
    edgesOfCell planeCellBoundary incident fourSum cells
    (fun A => Finset.filter_subset _ _)
    (fun A v => boundary_fourEdge_even A v.1 v.2)
    (fun E v h => (gridIncidentEven_iff E v.1 v.2).mp h)
    planeCellBoundary_injective
    (fun E hE => evenEdgeSet_cell_boundary cells E
      (fun r c => (gridIncidentEven_iff E r c).mpr (hE.2 (r, c))) hE.1 hconnected)
  have hcomp : cellBoundaryEvenEdgeMap cells =
      (Equiv.subtypeEquivRight hadm) ∘
        Ising2DLambda.NecSuf.KacWard.boundaryEvenEdgeMapNecSuf edgesOfCell planeCellBoundary
          incident fourSum cells (fun A => Finset.filter_subset _ _)
          (fun A v => boundary_fourEdge_even A v.1 v.2)
          (fun E v h => (gridIncidentEven_iff E v.1 v.2).mp h) := by
    funext A
    rfl
  rw [hcomp]
  exact (Equiv.subtypeEquivRight hadm).bijective.comp hbij

end Ising2DLambda.KacWard
