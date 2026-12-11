/-
具体版が必要十分版の特殊化として得られることの導出。

平面持ち上げの座標列を `row`・`col`、内側セル集合の補集合を `S`、歩道沿いの外側帯を `O`、交差数と
縦辺の通過回数を具体版の `rightRayCrossingCount`・`verticalEdgeTraversalCount` にとる。
外接長方形の四端と最大値を取る添字は具体版 `exteriorCellOfWalk_boundingRectangle_endpoints`、
内側セルの有界性は具体版 `outsideBoundingRectangle_subset_exteriorCellsOfWalk`、外側帯の定義式は
`walkSideExteriorBandFromWalk_eq_coordinateBand`、外側帯の辺連結性は
`walkSideExteriorBandFromWalk_nonempty_edgeConnected`、隣接差は `rightRayCrossingCount_adjacent` が与える。
-/
import Ising2DLambda.KacWard.ExteriorCellReachesOuterCoreFromWalk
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
      EdgeConnectedCellSet (oddRayInteriorCellsOfWalk γ hγ hh hv)ᶜ := by
  let row : ℕ → ℤ := fun j => (planeLift γ (Fin.ofNat (m + 2) j)).1
  let col : ℕ → ℤ := fun j => (planeLift γ (Fin.ofNat (m + 2) j)).2
  obtain ⟨rMin, rMax, cMin, cMax, hrow, hcol, hmax⟩ :=
    exteriorCellOfWalk_boundingRectangle_endpoints γ hγ hh hv
  have hinsideEq : oddRayInteriorCellsOfWalk γ hγ hh hv =
      oddRayInteriorCells (m + 1) row col := by
    ext p
    simp only [oddRayInteriorCellsOfWalk, oddRayInteriorCells, Set.mem_setOf_eq]
    rw [rightRayVerticalCrossingCount_eq_coordinateSum]
  have hS : ∀ p, p ∈ (oddRayInteriorCellsOfWalk γ hγ hh hv)ᶜ ↔
      ¬ Odd (rightRayCrossingCount (m + 1) row col p.1 p.2) := by
    intro p
    rw [hinsideEq]
    rfl
  have hO : ∀ p, p ∈ walkSideExteriorBandFromWalk γ hγ hh hv ↔
      p ∈ (oddRayInteriorCellsOfWalk γ hγ hh hv)ᶜ ∧ ∃ k < m + 1,
        p = (row k - 1, col k - 1) ∨ p = (row k - 1, col k) ∨
        p = (row k, col k) ∨ p = (row k, col k - 1) := by
    intro p
    rw [walkSideExteriorBandFromWalk_eq_coordinateBand γ hγ hh hv, hinsideEq]
    constructor
    · rintro ⟨k, hk, hcorner, hout⟩
      exact ⟨hout, k, hk, hcorner⟩
    · rintro ⟨hout, k, hk, hcorner⟩
      exact ⟨k, hk, hcorner, hout⟩
  have hU := outsideBoundingRectangle_subset_exteriorCellsOfWalk
    γ hγ hh hv rMin rMax cMin cMax hrow hcol
  have hbounded : ∀ r c, Odd (rightRayCrossingCount (m + 1) row col r c) →
      (rMin ≤ r ∧ r < rMax) ∧ (cMin ≤ c ∧ c < cMax) := by
    intro r c hodd
    by_contra hout
    have hmem : (r, c) ∈ outsideBoundingRectangle rMin rMax cMin cMax := by
      change r < rMin ∨ rMax ≤ r ∨ c < cMin ∨ cMax ≤ c
      omega
    exact ((hS (r, c)).mp (hU hmem)) hodd
  exact Ising2DLambda.NecSuf.KacWard.exterior_cell_set_edge_connected_necSuf
    (m + 1) row col (oddRayInteriorCellsOfWalk γ hγ hh hv)ᶜ
    (walkSideExteriorBandFromWalk γ hγ hh hv)
    (fun r c => rightRayCrossingCount (m + 1) row col r c)
    (fun r g => verticalEdgeTraversalCount (m + 1) row col r g)
    rMin rMax cMin cMax hS
    (fun r g => by unfold verticalEdgeTraversalCount; rfl)
    hO
    (walkSideExteriorBandFromWalk_nonempty_edgeConnected γ hγ hh hv hdistinct).2
    hbounded hmax
    (fun r c => rightRayCrossingCount_adjacent (m + 1) row col r c)

end Ising2DLambda.KacWard
