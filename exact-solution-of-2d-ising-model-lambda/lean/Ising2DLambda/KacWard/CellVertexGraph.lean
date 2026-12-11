import Ising2DLambda.KacWard.GridEdgeEndpointsInCellVertices
import Ising2DLambda.KacWard.GridEdgeEndpointsInjective
import Ising2DLambda.Tools.FiniteSimpleGraph
import Mathlib.Tactic

namespace Ising2DLambda.KacWard

/-- The cell edges as two-point subsets of the integer lattice. -/
def cellEdgeEndpointSets (cells : Finset GridCell) : Finset (Finset GridVertex) :=
  (cellEdges cells).image gridEdgeEndpoints

/-- 有限セル集合の Euler 数 `χ□(S) = |𝒱□(S)| - |ℰ□(S)| + |S|`（`def_cell_euler_number`）。
辺の個数は端点集合で記した辺集合 `cellEdgeEndpointSets` で数える。 -/
def cellEulerNumber (cells : Finset GridCell) : ℤ :=
  ((cellVertices cells).card : ℤ) - ((cellEdgeEndpointSets cells).card : ℤ) + (cells.card : ℤ)

/-- The two endpoints of a cell edge, regarded as vertices of the cell graph. -/
def cellGraphEdge (cells : Finset GridCell) (e : cellEdges cells) :
    Sym2 (cellVertices cells) := by
  have h := gridEdgeEndpoints_subset_cellVertices cells e.1 e.2
  rcases e with ⟨⟨b, r, c⟩, he⟩
  cases b
  · exact s(⟨(r, c), h (by simp [gridEdgeEndpoints])⟩,
      ⟨(r, c + 1), h (by simp [gridEdgeEndpoints])⟩)
  · exact s(⟨(r, c), h (by simp [gridEdgeEndpoints])⟩,
      ⟨(r + 1, c), h (by simp [gridEdgeEndpoints])⟩)

theorem cellGraphEdge_endpointSet (cells : Finset GridCell) (e : cellEdges cells) :
    (cellGraphEdge cells e).toFinset.image Subtype.val = gridEdgeEndpoints e.1 := by
  rcases e with ⟨⟨b, r, c⟩, he⟩
  cases b <;> simp [cellGraphEdge, Sym2.toFinset_mk_eq, gridEdgeEndpoints]

/-- The encoded edge and its graph edge meet the same grid vertex. -/
theorem cellGraphEdge_incident_iff (cells : Finset GridCell)
    (e : cellEdges cells) (v : cellVertices cells) :
    v ∈ cellGraphEdge cells e ↔ v.1 ∈ gridEdgeEndpoints e.1 := by
  constructor
  · intro hv
    rw [← cellGraphEdge_endpointSet]
    exact Finset.mem_image.mpr ⟨v, by simpa using hv, rfl⟩
  · intro hv
    rw [← cellGraphEdge_endpointSet] at hv
    obtain ⟨w, hw, heq⟩ := Finset.mem_image.mp hv
    have h : w = v := Subtype.ext heq
    subst w
    simpa using hw

/-- Distinct coordinate encoded grid edges remain distinct as graph edges. -/
theorem cellGraphEdge_injective (cells : Finset GridCell) :
    Function.Injective (cellGraphEdge cells) := by
  intro e f h
  have hsets := congrArg (fun edge : Sym2 (cellVertices cells) =>
    edge.toFinset.image Subtype.val) h
  rw [cellGraphEdge_endpointSet, cellGraphEdge_endpointSet] at hsets
  exact Subtype.ext (gridEdgeEndpoints_injective hsets)

theorem cellGraphEdge_not_diag (cells : Finset GridCell) (e : cellEdges cells) :
    ¬ (cellGraphEdge cells e).IsDiag := by
  rcases e with ⟨⟨b, r, c⟩, he⟩
  cases b <;> simp [cellGraphEdge, Sym2.mk_isDiag_iff]

/-- 頂点集合 `𝒱□(S)` の番号付け。本文の有限単純グラフ `G_S` は、頂点を `Fin |𝒱□(S)|` で
番号付けした写しとして持つ（道具の章の有限単純グラフは番号付きの頂点集合の上で述べる）。 -/
noncomputable def cellVertexIndex (cells : Finset GridCell) :
    cellVertices cells ≃ Fin (cellVertices cells).card :=
  (cellVertices cells).equivFin

/-- 符号化辺 `e` の像 `θ_S(e)` を、番号付けした頂点の二元集合として書いたもの。 -/
noncomputable def cellGraphEdgeIndex (cells : Finset GridCell) (e : cellEdges cells) :
    Sym2 (Fin (cellVertices cells).card) :=
  Sym2.map (cellVertexIndex cells) (cellGraphEdge cells e)

theorem cellGraphEdgeIndex_not_diag (cells : Finset GridCell) (e : cellEdges cells) :
    ¬ (cellGraphEdgeIndex cells e).IsDiag := by
  rw [cellGraphEdgeIndex, Sym2.isDiag_map (cellVertexIndex cells).injective]
  exact cellGraphEdge_not_diag cells e

/-- `def_cell_vertex_graph`: 頂点集合 `𝒱□(S)`（番号付けした写し）と、隣接条件
`{u,v} ∈ ℰ□(S)` を与える辺の集合からなる有限単純グラフ `G_S`。辺は符号化辺の端点集合
`θ_S(e)` の全体で、各辺は相異なる二点の集合なのでループは無い。 -/
noncomputable def cellVertexGraph (cells : Finset GridCell) :
    Ising2DLambda.Tools.FiniteSimpleGraphEdgeData (cellVertices cells).card where
  edges := (cellEdges cells).attach.image (cellGraphEdgeIndex cells)
  noLoops := by
    intro v hv
    obtain ⟨e, _, he⟩ := Finset.mem_image.mp hv
    apply cellGraphEdgeIndex_not_diag cells e
    rw [he]
    exact Sym2.mk_isDiag_iff.mpr rfl

/-- 番号付けした頂点の二元集合を、整数座標の格子頂点の集合へ戻したもの。 -/
noncomputable def cellGraphEdgeEndpointSet (cells : Finset GridCell)
    (g : Sym2 (Fin (cellVertices cells).card)) : Finset GridVertex :=
  g.toFinset.image (fun i => ((cellVertexIndex cells).symm i).1)

theorem cellGraphEdgeIndex_endpointSet (cells : Finset GridCell) (e : cellEdges cells) :
    cellGraphEdgeEndpointSet cells (cellGraphEdgeIndex cells e) = gridEdgeEndpoints e.1 := by
  rw [← cellGraphEdge_endpointSet]
  unfold cellGraphEdgeEndpointSet cellGraphEdgeIndex
  induction cellGraphEdge cells e using Sym2.ind with
  | _ a b =>
    simp [Sym2.toFinset_mk_eq, Finset.image_insert]

/-- 番号付けした頂点と、それを格子頂点へ戻した点について、辺への接続は一致する。 -/
theorem cellGraphEdgeIndex_incident_iff (cells : Finset GridCell)
    (e : cellEdges cells) (v : cellVertices cells) :
    cellVertexIndex cells v ∈ cellGraphEdgeIndex cells e ↔ v.1 ∈ gridEdgeEndpoints e.1 := by
  rw [← cellGraphEdge_incident_iff, cellGraphEdgeIndex, Sym2.mem_map]
  constructor
  · rintro ⟨w, hw, hwv⟩
    rwa [(cellVertexIndex cells).injective hwv] at hw
  · intro hv
    exact ⟨v, hv, rfl⟩

/-- Distinct encoded edges remain distinct as numbered graph edges. -/
theorem cellGraphEdgeIndex_injective (cells : Finset GridCell) :
    Function.Injective (cellGraphEdgeIndex cells) := by
  intro e f h
  exact cellGraphEdge_injective cells
    (Sym2.map.injective (cellVertexIndex cells).injective h)

/-- 番号付けした辺の二元集合は、格子頂点の集合へ戻した端点集合から一意に決まる。 -/
theorem cellGraphEdgeEndpointSet_injective (cells : Finset GridCell) :
    Function.Injective (cellGraphEdgeEndpointSet cells) := by
  intro x y hxy
  apply Sym2.ext
  intro i
  have hv := congrArg (fun A : Finset GridVertex =>
    ((cellVertexIndex cells).symm i).1 ∈ A) hxy
  simp only [cellGraphEdgeEndpointSet, Finset.mem_image, Sym2.mem_toFinset] at hv
  constructor
  · intro hx
    obtain ⟨j, hj, hji⟩ := hv.mp ⟨i, hx, rfl⟩
    have h : j = i := (cellVertexIndex cells).symm.injective (Subtype.ext hji)
    rwa [h] at hj
  · intro hy
    obtain ⟨j, hj, hji⟩ := hv.mpr ⟨i, hy, rfl⟩
    have h : j = i := (cellVertexIndex cells).symm.injective (Subtype.ext hji)
    rwa [h] at hj

/-- `claim_cell_vertex_graph_edge_image`: `E(G_S)` を格子頂点の集合へ戻すと、符号化辺の
端点集合の像 `ℰ□(S)` に等しい。 -/
theorem cellVertexGraph_edge_endpoint_image (cells : Finset GridCell) :
    (cellVertexGraph cells).edges.image (cellGraphEdgeEndpointSet cells) =
      cellEdgeEndpointSets cells := by
  ext edge
  constructor
  · intro h
    obtain ⟨pair, hpair, rfl⟩ := Finset.mem_image.mp h
    obtain ⟨encoded, _, rfl⟩ := Finset.mem_image.mp hpair
    exact Finset.mem_image.mpr ⟨encoded.1, encoded.2,
      (cellGraphEdgeIndex_endpointSet cells encoded).symm⟩
  · intro h
    obtain ⟨encoded, hencoded, rfl⟩ := Finset.mem_image.mp h
    let e : cellEdges cells := ⟨encoded, hencoded⟩
    exact Finset.mem_image.mpr ⟨cellGraphEdgeIndex cells e,
      Finset.mem_image.mpr ⟨e, Finset.mem_attach _ _, rfl⟩,
      cellGraphEdgeIndex_endpointSet cells e⟩

/-- Coordinate encoded cell edges and graph edges correspond one to one
（`claim_cell_graph_edge_bijection` の写像 `θ_S`）。 -/
noncomputable def cellGraphEdgeEquiv (cells : Finset GridCell) :
    cellEdges cells ≃ (cellVertexGraph cells).edges :=
  Equiv.ofBijective
    (fun e => (⟨cellGraphEdgeIndex cells e,
        Finset.mem_image.mpr ⟨e, Finset.mem_attach _ _, rfl⟩⟩ :
        (cellVertexGraph cells).edges))
    (by
      constructor
      · intro e f h
        exact cellGraphEdgeIndex_injective cells (congrArg Subtype.val h)
      · intro edge
        obtain ⟨edge, hmem⟩ := edge
        have himage : (cellVertexGraph cells).edges.image (cellGraphEdgeEndpointSet cells) =
            (cellEdges cells).image gridEdgeEndpoints :=
          cellVertexGraph_edge_endpoint_image cells
        have himg : cellGraphEdgeEndpointSet cells edge ∈ (cellEdges cells).image gridEdgeEndpoints := by
          rw [← himage]
          exact Finset.mem_image_of_mem _ hmem
        obtain ⟨encoded, hencoded, hend⟩ := Finset.mem_image.mp himg
        refine ⟨⟨encoded, hencoded⟩, Subtype.ext ?_⟩
        apply cellGraphEdgeEndpointSet_injective cells
        rw [cellGraphEdgeIndex_endpointSet]
        exact hend)

/-- `G_S` の辺の個数は符号化辺の個数に等しい（`θ_S` は全単射）。 -/
theorem cellVertexGraph_edges_card (cells : Finset GridCell) :
    (cellVertexGraph cells).edges.card = (cellEdges cells).card := by
  rw [← Fintype.card_coe (cellVertexGraph cells).edges,
    ← Fintype.card_congr (cellGraphEdgeEquiv cells), Fintype.card_coe]

/-- 端点集合で記した辺 `ℰ□(S)` の個数は、符号化辺の個数に等しい。
`claim_hole_free_cell_set_euler_number_one` の証明の `E_S := |ℰ□(S)|` を置く段で、
頂点辺グラフの辺が端点集合の像であること（`claim_cell_vertex_graph_edge_image`）と、
端点集合で記した辺を全単射 `θ_S`（`claim_cell_graph_edge_bijection`）で符号化辺へ戻すことを使う。 -/
theorem cellEdgeEndpointSets_card (cells : Finset GridCell) :
    (cellEdgeEndpointSets cells).card = (cellEdges cells).card := by
  rw [← cellVertexGraph_edge_endpoint_image,
    Finset.card_image_of_injective _ (cellGraphEdgeEndpointSet_injective cells),
    cellVertexGraph_edges_card]

/-- Restricting the edge correspondence to a selected set preserves each
vertex's incident-edge count and therefore its parity. -/
theorem cellGraphEdge_incident_card (cells : Finset GridCell)
    (A : Finset (cellEdges cells)) (v : cellVertices cells) :
    (A.filter (fun e => v.1 ∈ gridEdgeEndpoints e.1)).card =
      ((A.image (cellGraphEdgeEquiv cells)).filter
        (fun edge => cellVertexIndex cells v ∈ edge.1)).card := by
  classical
  rw [Finset.filter_image]
  have hfilter :
      (A.filter (fun e => cellVertexIndex cells v ∈ (cellGraphEdgeEquiv cells e).1)) =
        A.filter (fun e => v.1 ∈ gridEdgeEndpoints e.1) := by
    ext e
    simp only [Finset.mem_filter]
    have hinc : cellVertexIndex cells v ∈ (cellGraphEdgeEquiv cells e).1 ↔
        v.1 ∈ gridEdgeEndpoints e.1 :=
      cellGraphEdgeIndex_incident_iff cells e v
    simp [hinc]
  rw [hfilter, Finset.card_image_of_injective _ (cellGraphEdgeEquiv cells).injective]

theorem cellGraphEdge_incident_even_iff (cells : Finset GridCell)
    (A : Finset (cellEdges cells)) (v : cellVertices cells) :
    Even (A.filter (fun e => v.1 ∈ gridEdgeEndpoints e.1)).card ↔
      Even ((A.image (cellGraphEdgeEquiv cells)).filter
        (fun edge => cellVertexIndex cells v ∈ edge.1)).card := by
  rw [cellGraphEdge_incident_card]

end Ising2DLambda.KacWard
