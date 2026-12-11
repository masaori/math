/- 具体版が必要十分版の特殊化として得られることの導出。 -/
import Ising2DLambda.KacWard.CellVertexGraph
import Ising2DLambda.NecSuf.KacWard.CellVertexGraph

namespace Ising2DLambda.KacWard

theorem cellGraphEdge_incident_iff_from_necSuf (cells : Finset GridCell)
    (e : cellEdges cells) (v : cellVertices cells) :
    v ∈ cellGraphEdge cells e ↔ v.1 ∈ gridEdgeEndpoints e.1 := by
  rw [← cellGraphEdge_endpointSet]
  exact Ising2DLambda.NecSuf.KacWard.endpoint_incidence_iff_of_subtype
    (cellGraphEdge cells e) v

theorem cellVertexGraph_edge_endpoint_image_from_necSuf (cells : Finset GridCell) :
    (cellVertexGraph cells).edges.image (cellGraphEdgeEndpointSet cells) =
      cellEdgeEndpointSets cells :=
  Ising2DLambda.NecSuf.KacWard.edge_endpoint_image (cellEdges cells)
    (cellGraphEdgeIndex cells) (cellGraphEdgeEndpointSet cells) gridEdgeEndpoints
    (cellGraphEdgeIndex_endpointSet cells)

/-- `θ_S` as the identification of the edge indices with their image, from the injectivity. -/
noncomputable def cellGraphEdgeEquiv_from_necSuf (cells : Finset GridCell) :
    cellEdges cells ≃ (cellVertexGraph cells).edges :=
  Ising2DLambda.NecSuf.KacWard.edgeEquiv_of_injective (cellEdges cells)
    (cellGraphEdgeIndex cells) (cellGraphEdgeIndex_injective cells)

theorem cellGraphEdge_incident_card_from_necSuf (cells : Finset GridCell)
    (A : Finset (cellEdges cells)) (v : cellVertices cells) :
    (A.filter (fun e => v.1 ∈ gridEdgeEndpoints e.1)).card =
      ((A.image (cellGraphEdgeEquiv cells)).filter
        (fun edge => cellVertexIndex cells v ∈ edge.1)).card := by
  classical
  exact Ising2DLambda.NecSuf.KacWard.incident_edge_card_of_equiv
    (cellGraphEdgeEquiv cells) A v
    (fun w e => w.1 ∈ gridEdgeEndpoints e.1)
    (fun w edge => cellVertexIndex cells w ∈ edge.1)
    (fun e => (cellGraphEdgeIndex_incident_iff cells e v).symm)

end Ising2DLambda.KacWard
