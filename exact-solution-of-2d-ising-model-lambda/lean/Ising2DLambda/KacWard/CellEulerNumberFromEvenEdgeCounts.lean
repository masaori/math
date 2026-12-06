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
  have hedges : (cellVertexGraph cells).edgeFinset.card = (cellEdges cells).card := by
    rw [cellVertexGraph_edgeFinset, Finset.card_image_of_injective]
    · exact Finset.card_attach
    · exact cellGraphEdge_injective cells
  have hpowers : 2 ^ cells.card =
      2 ^ ((cellEdges cells).card + 1 - (cellVertices cells).card) := by
    calc
      2 ^ cells.card = Nat.card {T : Finset GridCell // T ⊆ cells} := hsubsets.symm
      _ = Nat.card {B : Finset (cellVertexGraph cells).edgeFinset //
          IsEvenCellGraphEdgeSet cells B} := hboundary.symm
      _ = 2 ^ ((cellVertexGraph cells).edgeFinset.card + 1 -
            (cellVertices cells).card) := hgraph
      _ = 2 ^ ((cellEdges cells).card + 1 - (cellVertices cells).card) := by rw [hedges]
  have hG := edgeConnectedCellSet_actualVertexGraphConnected
    cells hnonempty hconnected
  -- Enumerate the actual cell-corner vertices before applying the finite-graph construction.
  let G := cellVertexGraph cells
  let n := Fintype.card (cellVertices cells)
  let e : cellVertices cells ≃ Fin n := Fintype.equivFin (cellVertices cells)
  let H : SimpleGraph (Fin n) := G.comap e.symm
  let iso : G ≃g H := (SimpleGraph.Iso.comap e.symm G).symm
  have hH : Ising2DLambda.Tools.FiniteGraphConnected H := by
    constructor
    · exact ⟨e (Classical.choice hG.nonempty)⟩
    · intro u v
      have hw := hG.preconnected (e.symm u) (e.symm v)
      have hwH : H.Reachable u v := by
        obtain ⟨w⟩ := hw
        have h := w.map iso.toHom
        simpa [iso, H] using h.reachable
      exact ⟨hwH.some.toPath, hwH.some.toPath.isPath⟩
  -- The paper's spanning-tree claim is stated for the edge set of the enumerated graph.
  let Hd := Ising2DLambda.Tools.FiniteSimpleGraphEdgeData.ofSimpleGraph H
  have hHd : Hd.toSimpleGraph = H :=
    Ising2DLambda.Tools.FiniteSimpleGraphEdgeData.toSimpleGraph_ofSimpleGraph H
  have hHdConnected : Ising2DLambda.Tools.FiniteGraphConnectedEdgeData Hd :=
    (Ising2DLambda.Tools.finiteGraphConnectedEdgeData_iff Hd).mpr (hHd ▸ hH)
  obtain ⟨Td, hTd⟩ :=
    Ising2DLambda.Tools.finiteGraphConnected_has_spanningTree_edges Hd hHdConnected
  let T := Td.toSimpleGraph
  have hT : Ising2DLambda.Tools.FiniteSpanningTree H T := by
    have h := (Ising2DLambda.Tools.finiteSpanningTreeEdgeData_iff Hd Td).mp hTd
    rw [hHd] at h
    exact h
  have hTree : T.IsTree := by
    refine { connected := ?_, isAcyclic := ?_ }
    · refine { preconnected := ?_, nonempty := hH.1 }
      intro u v
      exact (hT.1.1.2 u v).some.1.reachable
    · intro u p hp
      exact hT.1.2 u ⟨p, hp⟩
  have hTreeCount := Ising2DLambda.Tools.finiteTree_edge_count n T hTree
  -- The spanning tree has no more edges than the cell-corner graph.
  have hTreeSubset : T.edgeFinset ⊆ H.edgeFinset :=
    SimpleGraph.edgeFinset_mono hT.2
  have hTreeBound : n ≤ H.edgeFinset.card + 1 := by
    have hle := Finset.card_le_card hTreeSubset
    omega
  have hvertices : (cellVertices cells).card ≤ (cellEdges cells).card + 1 := by
    have hEdges : H.edgeFinset.card = (cellEdges cells).card := by
      rw [← iso.card_edgeFinset_eq]
      exact hedges
    simpa [n, Fintype.card_coe, hEdges] using hTreeBound
  -- 二つの数え上げが等しいことと頂点数の上界から、Euler 数が 1 であることを読む。
  exact cellEulerNumber_eq_one_of_even_edge_counts cells (2 ^ cells.card) rfl hpowers hvertices

end Ising2DLambda.KacWard
