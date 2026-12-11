import Ising2DLambda.KacWard.CellVertexGraph
import Ising2DLambda.KacWard.ConnectedCellCorners
import Ising2DLambda.Tools.ForestEdgeScan
import Mathlib.Tactic

namespace Ising2DLambda.KacWard

open Ising2DLambda.Tools

/-- A grid-edge step between two cell corners is an edge of `G_S`: the step is a cell edge
`e ∈ ℰ□(S)` with `end□(e) = {u, v}`, and `θ_S(e)` is that pair of vertices. -/
theorem cellVertexStep_graphAdj (S : Finset GridCell)
    (u v : cellVertices S) (h : CellVertexStep S u.1 v.1) :
    s(cellVertexIndex S u, cellVertexIndex S v) ∈ (cellVertexGraph S).edges := by
  obtain ⟨e, he, hend⟩ := h
  let edge : cellEdges S := ⟨e, he⟩
  have hpair : cellGraphEdge S edge = s(u, v) := by
    apply Sym2.ext
    intro x
    have hset : (cellGraphEdge S edge).toFinset = (s(u, v)).toFinset := by
      apply Finset.image_injective Subtype.val_injective
      rw [cellGraphEdge_endpointSet]
      change gridEdgeEndpoints e = _
      rw [hend]
      simp [Sym2.toFinset_mk_eq]
    rw [← Sym2.mem_toFinset, ← Sym2.mem_toFinset, hset]
  have hindex : cellGraphEdgeIndex S edge = s(cellVertexIndex S u, cellVertexIndex S v) := by
    rw [cellGraphEdgeIndex, hpair, Sym2.map_pair_eq]
  exact Finset.mem_image.mpr ⟨edge, Finset.mem_attach _ _, hindex⟩

/-- 格子辺の一歩の列で結ばれた二つの隅は、`G_S` の頂点重複のない路で結ばれる
（歩道をつなぎ、重複する頂点の間の閉部分を除く）。 -/
theorem cellVertexStep_eqvGen_pathJoined (S : Finset GridCell) :
    ∀ a b : GridVertex, Relation.EqvGen (CellVertexStep S) a b →
      (ha : a ∈ cellVertices S) → (hb : b ∈ cellVertices S) →
        VertexPathJoined (cellVertexGraph S) (cellVertexIndex S ⟨a, ha⟩)
          (cellVertexIndex S ⟨b, hb⟩) := by
  have hclosed : ∀ a b : GridVertex,
      Relation.EqvGen (CellVertexStep S) a b →
        (a ∈ cellVertices S ↔ b ∈ cellVertices S) := by
    intro a b h
    induction h with
    | rel a b hab =>
        obtain ⟨e, he, hend⟩ := hab
        have hs := gridEdgeEndpoints_subset_cellVertices S e he
        have ha : a ∈ cellVertices S := hs (by simp [hend])
        have hb : b ∈ cellVertices S := hs (by simp [hend])
        exact iff_of_true ha hb
    | refl => rfl
    | symm a b _ ih => exact ih.symm
    | trans a b c _ _ hab hbc => exact hab.trans hbc
  -- A path read as a vertex list whose consecutive vertices form edges.
  have toWalk : ∀ {x y : Fin (cellVertices S).card},
      VertexPathJoined (cellVertexGraph S) x y → VertexWalkJoined (cellVertexGraph S) x y := by
    rintro x y ⟨m, vertices, hpath, hx, hy⟩
    exact ⟨vertices, hpath.2.1, hx, hy⟩
  intro a b h
  induction h with
  | rel a b hab =>
      intro ha hb
      -- the walk `(a, b)` of one edge
      apply vertexWalkJoined_toPath [cellVertexIndex S ⟨a, ha⟩, cellVertexIndex S ⟨b, hb⟩]
      · exact List.isChain_pair.mpr (cellVertexStep_graphAdj S ⟨a, ha⟩ ⟨b, hb⟩ hab)
      · rfl
      · rfl
  | refl a =>
      intro ha hb
      exact ⟨0, [cellVertexIndex S ⟨a, ha⟩],
        ⟨rfl, List.isChain_singleton _, List.nodup_singleton _⟩, rfl, rfl⟩
  | symm a b _ ih =>
      intro ha hb
      obtain ⟨m, vertices, hpath, hx, hy⟩ := ih hb ha
      refine ⟨m, vertices.reverse, vertexSimplePathSequence_reverse _ hpath, ?_, ?_⟩
      · rw [List.head?_reverse]
        exact hy
      · rw [List.getLast?_reverse]
        exact hx
  | trans a b c hab _ ihab ihbc =>
      intro ha hc
      have hb := (hclosed a b hab).mp ha
      obtain ⟨vertices, hchain, hx, hy⟩ :=
        vertexWalkJoined_trans (toWalk (ihab ha hb)) (toWalk (ihbc hb hc))
      exact vertexWalkJoined_toPath vertices _ _ hchain hx hy

/-- `G_S` is connected when its vertex set is nonempty and any two corners are joined by grid
edge steps. -/
theorem cellVertexStep_eqvGen_graphConnected (S : Finset GridCell)
    (hV : (cellVertices S).Nonempty)
    (hpath : ∀ u ∈ cellVertices S, ∀ v ∈ cellVertices S,
      Relation.EqvGen (CellVertexStep S) u v) :
    FiniteGraphConnectedEdgeData (cellVertexGraph S) := by
  constructor
  · obtain ⟨v, hv⟩ := hV
    exact ⟨cellVertexIndex S ⟨v, hv⟩⟩
  · intro x y
    have h := cellVertexStep_eqvGen_pathJoined S _ _
      (hpath _ ((cellVertexIndex S).symm x).2 _ ((cellVertexIndex S).symm y).2)
      ((cellVertexIndex S).symm x).2 ((cellVertexIndex S).symm y).2
    simp only [Subtype.coe_eta, Equiv.apply_symm_apply] at h
    exact h

/-- Edge-connected cells give a connected graph on their actual corners
（`claim_edge_connected_cell_set_vertex_graph_connected`）。 -/
theorem edgeConnectedCellSet_actualVertexGraphConnected (S : Finset GridCell)
    (hS : S.Nonempty) (hconn : EdgeConnectedCellSet (S : Set GridCell)) :
    FiniteGraphConnectedEdgeData (cellVertexGraph S) := by
  obtain ⟨hV, hpath⟩ := edgeConnectedCellSet_vertexGraphConnected S hS hconn
  exact cellVertexStep_eqvGen_graphConnected S hV hpath

end Ising2DLambda.KacWard
