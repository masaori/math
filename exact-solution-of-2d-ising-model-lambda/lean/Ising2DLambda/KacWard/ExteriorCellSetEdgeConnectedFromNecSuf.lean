/-
具体版が必要十分版の特殊化として得られることの導出。

外接長方形の外側と歩道沿いの外側帯を二つの核として必要十分版
`connected_of_two_connected_cores_and_reaches_necSuf` へ渡す。隣接は辺隣接 `CellEdgeAdjacent`、
その対称性は `cellEdgeAdjacent_symmetric`、二つの核の連結・包含・交わり・全点の到達は
具体版の補題が与える。
-/
import Ising2DLambda.KacWard.ExteriorCellReachesOuterCoreFromWalk
import Ising2DLambda.NecSuf.KacWard.WalkSideInteriorBandConnected
import Ising2DLambda.NecSuf.KacWard.ExteriorCellSetEdgeConnected

namespace Ising2DLambda.KacWard

/-- `claim_exterior_cell_set_edge_connected` を必要十分版から導く。 -/
theorem exteriorCellSet_nonempty_edgeConnected_from_necSuf {L m : ℕ} [NeZero L]
    (γ : Fin (m + 1) → OrientedEdge L)
    (hγ : closedNonbacktrackingWalk γ)
    (hh : horizontalDirectedWindingNumber γ = 0)
    (hv : verticalDirectedWindingNumber γ = 0)
    (hdistinct : Function.Injective
      (fun i : Fin (m + 1) => planeLift γ i.castSucc)) :
    ((oddRayInteriorCellsOfWalk γ hγ hh hv)ᶜ).Nonempty ∧
      Ising2DLambda.NecSuf.KacWard.ConnectedBy CellEdgeAdjacent
        (oddRayInteriorCellsOfWalk γ hγ hh hv)ᶜ := by
  obtain ⟨rMin, rMax, cMin, cMax, hrow, hcol, hmax⟩ :=
    exteriorCellOfWalk_boundingRectangle_endpoints γ hγ hh hv
  have hbandConnected :=
    (walkSideExteriorBandFromWalk_nonempty_edgeConnected γ hγ hh hv hdistinct).2
  let S := (oddRayInteriorCellsOfWalk γ hγ hh hv)ᶜ
  let U := outsideBoundingRectangle rMin rMax cMin cMax
  let B := walkSideExteriorBandFromWalk γ hγ hh hv
  have hU : U ⊆ S := outsideBoundingRectangle_subset_exteriorCellsOfWalk
    γ hγ hh hv rMin rMax cMin cMax hrow hcol
  have hB : B ⊆ S := by
    intro p hp
    exact hp.1
  have hoverlap : ∃ p, p ∈ U ∧ p ∈ B :=
    outsideBoundingRectangle_inter_walkSideExteriorBandFromWalk
      γ hγ hh hv rMin rMax cMin cMax hrow hcol hmax
  have hreach : ∀ x ∈ S, ∃ b ∈ U ∪ B,
      Relation.ReflTransGen
        (fun a b => a ∈ S ∧ b ∈ S ∧ CellEdgeAdjacent a b) x b := by
    rintro ⟨r, c⟩ hx
    by_cases hbelow : c < cMax
    · exact exteriorCellOfWalk_reaches_outer_core
        γ hγ hh hv rMin rMax cMin cMax r c hbelow hx
    · refine ⟨(r, c), Or.inl ?_, Relation.ReflTransGen.refl⟩
      change r < rMin ∨ rMax ≤ r ∨ c < cMin ∨ cMax ≤ c
      exact Or.inr (Or.inr (Or.inr (by omega)))
  exact Ising2DLambda.NecSuf.KacWard.connected_of_two_connected_cores_and_reaches_necSuf
    CellEdgeAdjacent cellEdgeAdjacent_symmetric S U B hU hB
    (outsideBoundingRectangle_edgeConnected rMin rMax cMin cMax)
    hbandConnected hoverlap hreach

end Ising2DLambda.KacWard
