/-
具体版が必要十分版の特殊化として得られることの導出。

点の列を持ち上げ点の座標、歩が辺を通る関係を `crossesRowLevel`・`crossesColLevel`、辺の端点を
`gridEdgeEndpoints`、境界辺の集合を内部セルの境界辺集合にとって必要十分版を適用する。
境界辺の通過回数が奇数であることは `interiorCellsOfWalk_boundaryEdge_odd_traversal` から受け取る。
-/
import Ising2DLambda.KacWard.WalkLiftPointBoundaryVertex
import Ising2DLambda.NecSuf.KacWard.WalkBoundaryVertexCoverage

namespace Ising2DLambda.KacWard

/-- `interiorCellsOfWalk_boundaryVertex_has_departure` を必要十分版から導く。 -/
theorem interiorCellsOfWalk_boundaryVertex_has_departure_from_necSuf
    {L m : ℕ} [NeZero L]
    (γ : Fin (m + 1) → OrientedEdge L)
    (hγ : closedNonbacktrackingWalk γ)
    (hh : horizontalDirectedWindingNumber γ = 0)
    (hv : verticalDirectedWindingNumber γ = 0)
    (v : ℤ × ℤ)
    (hvtx : v ∈ cellBoundaryVertices
      (oddRayInteriorCellsOfWalk_finite γ hγ hh hv).toFinset) :
    ∃ j : Fin (m + 1), planeLift γ j.castSucc = v := by
  classical
  let row : ℕ → ℤ := fun k => (planeLift γ (Fin.ofNat (m + 2) k)).1
  let col : ℕ → ℤ := fun k => (planeLift γ (Fin.ofNat (m + 2) k)).2
  let cells := (oddRayInteriorCellsOfWalk_finite γ hγ hh hv).toFinset
  have hunit : IsUnitGridWalk (m + 1) row col := liftedWalkCoordinates_unit γ
  have hclosed := liftedWalkCoordinates_closed γ hγ hh hv
  change row (m + 1) = row 0 ∧ col (m + 1) = col 0 at hclosed
  let T : ℕ → GridEdge → Prop := fun k e =>
    if e.1 then crossesRowLevel row e.2.1 k ∧ col k = e.2.2
    else crossesColLevel col e.2.2 k ∧ row k = e.2.1
  change v ∈ (planeCellBoundary cells).biUnion gridEdgeEndpoints at hvtx
  obtain ⟨k, hk, hkv⟩ := Ising2DLambda.NecSuf.KacWard.boundary_vertices_covered (m + 1)
    (fun k => (row k, col k)) T (planeCellBoundary cells) gridEdgeEndpoints
    (by
      intro e he
      have hodd := interiorCellsOfWalk_boundaryEdge_odd_traversal γ hγ hh hv e he
      obtain ⟨b, r, c⟩ := e
      cases b
      · change Odd (horizontalEdgeTraversalCount (m + 1) row col r c) at hodd
        unfold horizontalEdgeTraversalCount at hodd
        convert hodd using 3 with k
        simp [T]
      · change Odd (verticalEdgeTraversalCount (m + 1) row col r c) at hodd
        unfold verticalEdgeTraversalCount at hodd
        convert hodd using 3 with k
        simp [T])
    (by
      intro k hk e hTk
      obtain ⟨b, r, c⟩ := e
      cases b
      · simp only [T, Bool.false_eq_true, if_false, crossesColLevel] at hTk
        rcases hunit k hk with h | h | h | h <;>
          rcases hTk.1 with hc | hc <;> simp [gridEdgeEndpoints] <;> omega
      · simp only [T, if_true, crossesRowLevel] at hTk
        rcases hunit k hk with h | h | h | h <;>
          rcases hTk.1 with hc | hc <;> simp [gridEdgeEndpoints] <;> omega)
    (by
      intro e _
      obtain ⟨b, r, c⟩ := e
      cases b <;> simp [gridEdgeEndpoints])
    (by
      intro k hk h
      have h1 := congrArg Prod.fst h
      have h2 := congrArg Prod.snd h
      simp only at h1 h2
      rcases hunit k hk with h | h | h | h <;> omega)
    (Prod.ext hclosed.1 hclosed.2) v hvtx
  refine ⟨⟨k, hk⟩, ?_⟩
  have hindex : Fin.ofNat (m + 2) k = (⟨k, hk⟩ : Fin (m + 1)).castSucc := by
    apply Fin.ext
    simp [Fin.ofNat, Nat.mod_eq_of_lt (by omega : k < m + 2)]
  rw [← hindex]
  exact hkv

end Ising2DLambda.KacWard
