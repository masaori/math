import Ising2DLambda.KacWard.GridEdgeEndpointsInCellVertices
import Ising2DLambda.KacWard.GridEdgeEndpointsInjective
import Mathlib.Combinatorics.SimpleGraph.Finite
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

/-- The simple graph whose vertices are precisely the corners of the cells. -/
def cellVertexGraph (cells : Finset GridCell) : SimpleGraph (cellVertices cells) :=
  SimpleGraph.fromEdgeSet
    (↑((cellEdges cells).attach.image (cellGraphEdge cells)) : Set (Sym2 (cellVertices cells)))

theorem cellGraphEdge_not_diag (cells : Finset GridCell) (e : cellEdges cells) :
    ¬ (cellGraphEdge cells e).IsDiag := by
  rcases e with ⟨⟨b, r, c⟩, he⟩
  cases b <;> simp [cellGraphEdge, Sym2.mk_isDiag_iff]

noncomputable instance (cells : Finset GridCell) :
    Fintype (cellVertexGraph cells).edgeSet := Fintype.ofFinite _

/-- The graph edges are exactly the image of the coordinate encoded grid edges. -/
theorem cellVertexGraph_edgeFinset (cells : Finset GridCell) :
    (cellVertexGraph cells).edgeFinset =
      (cellEdges cells).attach.image (cellGraphEdge cells) := by
  ext e
  simp only [SimpleGraph.mem_edgeFinset, cellVertexGraph,
    SimpleGraph.edgeSet_fromEdgeSet, Set.mem_sdiff, Finset.mem_coe,
    Sym2.mem_diagSet]
  constructor
  · intro h
    exact h.1
  · intro h
    rcases Finset.mem_image.mp h with ⟨g, _, rfl⟩
    exact ⟨Finset.mem_image.mpr ⟨g, Finset.mem_attach _ _, rfl⟩,
      cellGraphEdge_not_diag cells g⟩

/-- Coordinate encoded cell edges and graph edges correspond one to one. -/
noncomputable def cellGraphEdgeEquiv (cells : Finset GridCell) :
    cellEdges cells ≃ (cellVertexGraph cells).edgeFinset :=
  Equiv.ofBijective
    (fun e => (⟨cellGraphEdge cells e,
      (cellVertexGraph_edgeFinset cells).symm ▸
        Finset.mem_image.mpr ⟨e, Finset.mem_attach _ _, rfl⟩⟩ :
        (cellVertexGraph cells).edgeFinset))
    (by
      constructor
      · intro e f h
        exact cellGraphEdge_injective cells (congrArg Subtype.val h)
      · intro edge
        obtain ⟨edge, hmem⟩ := edge
        rw [cellVertexGraph_edgeFinset] at hmem
        obtain ⟨e, _, he⟩ := Finset.mem_image.mp hmem
        exact ⟨e, Subtype.ext he⟩)

theorem cellVertexGraph_edge_endpoint_image (cells : Finset GridCell) :
    (cellVertexGraph cells).edgeFinset.image
      (fun edge => edge.toFinset.image Subtype.val) = cellEdgeEndpointSets cells := by
  rw [cellVertexGraph_edgeFinset]
  ext edge
  constructor
  · intro h
    obtain ⟨pair, hpair, rfl⟩ := Finset.mem_image.mp h
    obtain ⟨encoded, _, rfl⟩ := Finset.mem_image.mp hpair
    exact Finset.mem_image.mpr ⟨encoded.1, encoded.2,
      (cellGraphEdge_endpointSet cells encoded).symm⟩
  · intro h
    obtain ⟨encoded, hencoded, rfl⟩ := Finset.mem_image.mp h
    let e : cellEdges cells := ⟨encoded, hencoded⟩
    exact Finset.mem_image.mpr ⟨cellGraphEdge cells e,
      Finset.mem_image.mpr ⟨e, Finset.mem_attach _ _, rfl⟩,
      cellGraphEdge_endpointSet cells e⟩

/-- 端点集合で記した辺 `ℰ□(S)` の個数は、符号化辺の個数に等しい。
`claim_hole_free_cell_set_euler_number_one` の証明の `E_S := |ℰ□(S)|` を置く段で、
頂点辺グラフの辺が端点集合の像であること（`claim_cell_vertex_graph_edge_image`）と、
端点集合で記した辺を全単射 `θ_S`（`claim_cell_graph_edge_bijection`）で符号化辺へ戻すことを使う。 -/
theorem cellEdgeEndpointSets_card (cells : Finset GridCell) :
    (cellEdgeEndpointSets cells).card = (cellEdges cells).card := by
  classical
  rw [← cellVertexGraph_edge_endpoint_image, Finset.card_image_of_injOn]
  · rw [← Fintype.card_coe (cellVertexGraph cells).edgeFinset,
      ← Fintype.card_congr (cellGraphEdgeEquiv cells), Fintype.card_coe]
  · -- 二元集合の辺は、端点の集合から一意に戻る（頂点集合の部分型の値は単射）。
    intro x _ y _ hxy
    apply Sym2.ext
    intro v
    have hv := congrArg (fun A : Finset GridVertex => v.1 ∈ A) hxy
    simp only [Finset.mem_image, Sym2.mem_toFinset] at hv
    constructor
    · intro hx
      obtain ⟨w, hw, hwv⟩ := hv.mp ⟨v, hx, rfl⟩
      rwa [Subtype.ext hwv] at hw
    · intro hy
      obtain ⟨w, hw, hwv⟩ := hv.mpr ⟨v, hy, rfl⟩
      rwa [Subtype.ext hwv] at hw

/-- Restricting the edge correspondence to a selected set preserves each
vertex's incident-edge count and therefore its parity. -/
theorem cellGraphEdge_incident_card (cells : Finset GridCell)
    (A : Finset (cellEdges cells)) (v : cellVertices cells) :
    (A.filter (fun e => v.1 ∈ gridEdgeEndpoints e.1)).card =
      ((A.image (cellGraphEdgeEquiv cells)).filter
        (fun edge => v ∈ edge.1)).card := by
  classical
  rw [Finset.filter_image]
  have hfilter :
      (A.filter (fun e => v ∈ (cellGraphEdgeEquiv cells e).1)) =
        A.filter (fun e => v.1 ∈ gridEdgeEndpoints e.1) := by
    ext e
    simp only [Finset.mem_filter]
    have hinc : v ∈ (cellGraphEdgeEquiv cells e).1 ↔
        v.1 ∈ gridEdgeEndpoints e.1 :=
      cellGraphEdge_incident_iff cells e v
    simp [hinc]
  rw [hfilter, Finset.card_image_of_injective _ (cellGraphEdgeEquiv cells).injective]

theorem cellGraphEdge_incident_even_iff (cells : Finset GridCell)
    (A : Finset (cellEdges cells)) (v : cellVertices cells) :
    Even (A.filter (fun e => v.1 ∈ gridEdgeEndpoints e.1)).card ↔
      Even ((A.image (cellGraphEdgeEquiv cells)).filter
        (fun edge => v ∈ edge.1)).card := by
  rw [cellGraphEdge_incident_card]

end Ising2DLambda.KacWard
