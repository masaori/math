/-
具体版が必要十分版の特殊化として得られることの導出。

閉路の各出発点が内側セルの境界頂点であること（`vertexSimpleWalk_liftPoint_mem_boundaryVertices`）を、
必要十分版 `departure_mem_edgeBoundaryVertices` に、境界辺の集合 `planeCellBoundary`、
辺の端点 `gridEdgeEndpoints`、出発点、各歩数で通る境界辺を代入して得る。
各歩数で通る辺が境界辺であり出発点をその端点に持つことは、具体版と同じく
`vertexSimpleWalk_step_mem_interiorBoundary` の四つの場合から読む。
-/
import Ising2DLambda.KacWard.WalkLiftPointBoundaryVertex
import Ising2DLambda.NecSuf.KacWard.WalkLiftPointBoundaryVertex

namespace Ising2DLambda.KacWard

theorem vertexSimpleWalk_liftPoint_mem_boundaryVertices_from_necSuf
    {L m : ℕ} [NeZero L]
    (γ : Fin (m + 1) → OrientedEdge L)
    (hγ : closedNonbacktrackingWalk γ)
    (hh : horizontalDirectedWindingNumber γ = 0)
    (hv : verticalDirectedWindingNumber γ = 0)
    (hdistinct : Function.Injective
      (fun i : Fin (m + 1) => planeLift γ i.castSucc))
    (j : Fin (m + 1)) :
    planeLift γ j.castSucc ∈ cellBoundaryVertices
      (oddRayInteriorCellsOfWalk_finite γ hγ hh hv).toFinset := by
  classical
  let cells := (oddRayInteriorCellsOfWalk_finite γ hγ hh hv).toFinset
  -- 各歩数で通る辺は境界辺であり、出発点をその端点に持つ。
  have hex : ∀ k : Fin (m + 1), ∃ e ∈ planeCellBoundary cells,
      planeLift γ k.castSucc ∈ gridEdgeEndpoints e := by
    intro k
    let row : ℕ → ℤ := fun i => (planeLift γ (Fin.ofNat (m + 2) i)).1
    let col : ℕ → ℤ := fun i => (planeLift γ (Fin.ofNat (m + 2) i)).2
    have hk : k.val < m + 1 := k.isLt
    have hstep := vertexSimpleWalk_step_mem_interiorBoundary
      γ hγ hh hv hdistinct k.val hk
    change (row (k.val + 1) = row k.val + 1 ∧ col (k.val + 1) = col k.val ∧
        (true, (row k.val, col k.val)) ∈ planeCellBoundary cells) ∨
      (row (k.val + 1) = row k.val - 1 ∧ col (k.val + 1) = col k.val ∧
        (true, (row k.val - 1, col k.val)) ∈ planeCellBoundary cells) ∨
      (row (k.val + 1) = row k.val ∧ col (k.val + 1) = col k.val + 1 ∧
        (false, (row k.val, col k.val)) ∈ planeCellBoundary cells) ∨
      (row (k.val + 1) = row k.val ∧ col (k.val + 1) = col k.val - 1 ∧
        (false, (row k.val, col k.val - 1)) ∈ planeCellBoundary cells) at hstep
    have hindex : Fin.ofNat (m + 2) k.val = k.castSucc := by
      apply Fin.ext
      simp
    have hpoint : ∃ e ∈ planeCellBoundary cells, (row k.val, col k.val) ∈ gridEdgeEndpoints e := by
      rcases hstep with h | h | h | h
      · exact ⟨_, h.2.2, by simp [gridEdgeEndpoints]⟩
      · exact ⟨_, h.2.2, by simp [gridEdgeEndpoints]⟩
      · exact ⟨_, h.2.2, by simp [gridEdgeEndpoints]⟩
      · exact ⟨_, h.2.2, by simp [gridEdgeEndpoints]⟩
    simpa only [row, col, hindex, Prod.mk.eta] using hpoint
  let stepEdge : Fin (m + 1) → GridEdge := fun k => Classical.choose (hex k)
  exact Ising2DLambda.NecSuf.KacWard.departure_mem_edgeBoundaryVertices
    (planeCellBoundary cells) gridEdgeEndpoints (fun k => planeLift γ k.castSucc) stepEdge
    (fun k => (Classical.choose_spec (hex k)).1)
    (fun k => (Classical.choose_spec (hex k)).2) j

end Ising2DLambda.KacWard
