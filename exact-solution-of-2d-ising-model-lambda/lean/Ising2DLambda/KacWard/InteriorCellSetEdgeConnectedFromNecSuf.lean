/-
具体版が必要十分版の特殊化として得られることの導出。

平面持ち上げの座標列を `row`・`col`、内側セル集合を `S`、歩道沿いの内側帯を `B`、縦辺の通過回数を
具体版の `verticalEdgeTraversalCount` にとる。帯の定義式は具体版の座標表示
`walkSideInteriorBandFromWalk_eq_coordinateBand` から、帯の連結性は具体版
`walkSideInteriorBandFromWalk_nonempty_edgeConnected` から、行に沿った到達は具体版
`oddRayInteriorCellsOfWalk_reachOddVerticalEdge` から供給する。
-/
import Ising2DLambda.KacWard.InteriorCellSetEdgeConnected
import Ising2DLambda.NecSuf.KacWard.InteriorCellSetEdgeConnected

namespace Ising2DLambda.KacWard

/-- `claim_interior_cell_set_edge_connected` を必要十分版から導く。 -/
theorem interiorCellSet_nonempty_edgeConnected_from_necSuf {L m : ℕ} [NeZero L]
    (γ : Fin (m + 1) → OrientedEdge L)
    (hγ : closedNonbacktrackingWalk γ)
    (hh : horizontalDirectedWindingNumber γ = 0)
    (hv : verticalDirectedWindingNumber γ = 0)
    (hdistinct : Function.Injective
      (fun i : Fin (m + 1) => planeLift γ i.castSucc)) :
    (oddRayInteriorCellsOfWalk γ hγ hh hv).Nonempty ∧
      EdgeConnectedCellSet (oddRayInteriorCellsOfWalk γ hγ hh hv) := by
  let row : ℕ → ℤ := fun j => (planeLift γ (Fin.ofNat (m + 2) j)).1
  let col : ℕ → ℤ := fun j => (planeLift γ (Fin.ofNat (m + 2) j)).2
  have hinsideEq : oddRayInteriorCellsOfWalk γ hγ hh hv =
      oddRayInteriorCells (m + 1) row col := by
    ext p
    simp only [oddRayInteriorCellsOfWalk, oddRayInteriorCells, Set.mem_setOf_eq]
    rw [rightRayVerticalCrossingCount_eq_coordinateSum]
  have hB : ∀ p, p ∈ walkSideInteriorBandFromWalk γ hγ hh hv ↔
      p ∈ oddRayInteriorCellsOfWalk γ hγ hh hv ∧ ∃ k < m + 1,
        p = (row k - 1, col k - 1) ∨ p = (row k - 1, col k) ∨
        p = (row k, col k) ∨ p = (row k, col k - 1) := by
    intro p
    rw [walkSideInteriorBandFromWalk_eq_coordinateBand γ hγ hh hv, hinsideEq]
    constructor
    · rintro ⟨k, hk, hcorner, hodd⟩
      exact ⟨hodd, k, hk, hcorner⟩
    · rintro ⟨hodd, k, hk, hcorner⟩
      exact ⟨k, hk, hcorner, hodd⟩
  exact Ising2DLambda.NecSuf.KacWard.interior_cell_set_edge_connected_necSuf
    (m + 1) row col (oddRayInteriorCellsOfWalk γ hγ hh hv)
    (walkSideInteriorBandFromWalk γ hγ hh hv)
    (fun r g => verticalEdgeTraversalCount (m + 1) row col r g)
    (fun r g => by unfold verticalEdgeTraversalCount; rfl)
    hB
    (walkSideInteriorBandFromWalk_nonempty_edgeConnected γ hγ hh hv hdistinct)
    (fun r c hinside => by
      obtain ⟨g, hcg, hrow, -, -, hpos⟩ :=
        oddRayInteriorCellsOfWalk_reachOddVerticalEdge γ hγ hh hv r c hinside
      exact ⟨g, hcg, hrow, hpos⟩)

end Ising2DLambda.KacWard
