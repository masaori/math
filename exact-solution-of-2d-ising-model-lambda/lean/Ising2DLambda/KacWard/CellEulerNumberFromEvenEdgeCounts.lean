import Ising2DLambda.KacWard.CellSubsetGraphEvenEdgeCount
import Ising2DLambda.KacWard.CellGraphEvenEdgeCount
import Ising2DLambda.Tools.ForestEdgeScan
import Ising2DLambda.Tools.FiniteTreeEdgeCount
import Mathlib.Data.Finset.Powerset
import Mathlib.Tactic

namespace Ising2DLambda.KacWard

/-- The two counts of even edge sets determine the cell count and Euler number. -/
theorem cellEulerNumber_eq_one_of_even_edge_counts
    (cells : Finset GridCell) (evenEdgeCount : ℕ)
    (hboundary : evenEdgeCount = 2 ^ cells.card)
    (hgraph : evenEdgeCount =
      2 ^ ((cellEdges cells).card + 1 - (cellVertices cells).card))
    (hvertices : (cellVertices cells).card ≤ (cellEdges cells).card + 1) :
    cellEulerNumber cells = 1 := by
  have hpowers :
      2 ^ cells.card =
        2 ^ ((cellEdges cells).card + 1 - (cellVertices cells).card) := by
    calc
      2 ^ cells.card = evenEdgeCount := hboundary.symm
      _ = 2 ^ ((cellEdges cells).card + 1 - (cellVertices cells).card) := hgraph
  have hcells : cells.card =
      (cellEdges cells).card + 1 - (cellVertices cells).card :=
    Nat.pow_right_injective (by decide : 1 < 2) hpowers
  -- `E_S := |ℰ□(S)|` は符号化辺の個数に等しい（`claim_cell_vertex_graph_edge_image` と `θ_S`）。
  unfold cellEulerNumber
  rw [cellEdgeEndpointSets_card]
  omega

/-- The two counts of the actual graph's even edge sets give its cell Euler number. -/
theorem cellEulerNumber_eq_one_of_actual_even_edge_counts
    (cells : Finset GridCell) (hnonempty : cells.Nonempty)
    (hconnected : EdgeConnectedCellSet (cells : Set GridCell))
    (hexterior : EdgeConnectedCellSet (↑cells : Set GridCell)ᶜ) :
    cellEulerNumber cells = 1 := by
  classical
  letI : Fintype {T : Finset GridCell // T ∈ cells.powerset} :=
    cells.powerset.finite_toSet.fintype
  letI : Fintype {T : Finset GridCell // T ⊆ cells} :=
    Fintype.ofEquiv {T : Finset GridCell // T ∈ cells.powerset}
      (Equiv.subtypeEquiv (Equiv.refl _) (fun T => Finset.mem_powerset))
  have hsubsets : Nat.card {T : Finset GridCell // T ⊆ cells} = 2 ^ cells.card := by
    rw [Nat.card_eq_fintype_card]
    calc
      Fintype.card {T : Finset GridCell // T ⊆ cells} = cells.powerset.card := by
        simpa [Finset.mem_powerset] using (Fintype.card_coe cells.powerset)
      _ = 2 ^ cells.card := Finset.card_powerset cells
  have hboundary := cellSubset_graphEvenEdge_card cells hexterior
  have hgraph := cellVertexGraph_evenEdgeSubset_count cells hnonempty hconnected
  have hedges := cellVertexGraph_edges_card cells
  have hpowers : 2 ^ cells.card =
      2 ^ ((cellEdges cells).card + 1 - (cellVertices cells).card) := by
    calc
      2 ^ cells.card = Nat.card {T : Finset GridCell // T ⊆ cells} := hsubsets.symm
      _ = Nat.card {B : Finset (cellVertexGraph cells).edges //
          IsEvenCellGraphEdgeSet cells B} := hboundary.symm
      _ = 2 ^ ((cellVertexGraph cells).edges.card + 1 -
            (cellVertices cells).card) := hgraph
      _ = 2 ^ ((cellEdges cells).card + 1 - (cellVertices cells).card) := by rw [hedges]
  -- `G_S` は空でない連結グラフである（`claim_edge_connected_cell_set_vertex_graph_connected`）。
  have hG := edgeConnectedCellSet_actualVertexGraphConnected cells hnonempty hconnected
  -- `G_S` の全域木の辺集合 `F_S` を取る（`claim_finite_connected_graph_has_spanning_tree`）。
  obtain ⟨T, hTree, hTG⟩ :=
    Ising2DLambda.Tools.finiteGraphConnected_has_spanningTree_edges (cellVertexGraph cells) hG
  -- `V_S = |F_S| + 1`（`claim_finite_tree_edge_count`）。
  have hTreeCount : T.edges.card + 1 = (cellVertices cells).card :=
    Ising2DLambda.Tools.finiteTreeEdgeData_edge_count _ T hTree
  -- `|F_S| ≤ E_S`（`F_S ⊆ ℰ□(S)` と有限集合の個数の単調性）。
  have hle := Finset.card_le_card hTG
  have hvertices : (cellVertices cells).card ≤ (cellEdges cells).card + 1 := by
    omega
  -- 二つの数え上げが等しいことと頂点数の上界から、Euler 数が 1 であることを読む。
  exact cellEulerNumber_eq_one_of_even_edge_counts cells (2 ^ cells.card) rfl hpowers hvertices

end Ising2DLambda.KacWard
