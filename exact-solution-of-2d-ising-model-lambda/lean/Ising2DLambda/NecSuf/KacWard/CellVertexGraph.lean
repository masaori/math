import Mathlib.Data.Finset.Image
import Mathlib.Data.Sym.Sym2
import Mathlib.Tactic

namespace Ising2DLambda.NecSuf.KacWard

/-- Restricting an endpoint pair to a vertex subset preserves incidence. -/
theorem endpoint_incidence_iff_of_subtype
    {V : Type*} [DecidableEq V] {vertices : Finset V}
    (edge : Sym2 vertices) (v : vertices) :
    v ∈ edge ↔ v.1 ∈ edge.toFinset.image Subtype.val := by
  constructor
  · intro hv
    exact Finset.mem_image.mpr ⟨v, by simpa using hv, rfl⟩
  · intro hv
    obtain ⟨w, hw, heq⟩ := Finset.mem_image.mp hv
    have h : w = v := Subtype.ext heq
    subst w
    simpa using hw

/-- The graph edges are the images of the edge indices; reading each graph edge back as an
endpoint set gives the image of the endpoint sets of the indices. Only the agreement of the two
endpoint sets on each index is used. -/
theorem edge_endpoint_image
    {E G X : Type*} [DecidableEq G] [DecidableEq X]
    (edges : Finset E) (graphEdge : edges → G) (endpointSet : G → Finset X)
    (indexEndpoints : E → Finset X)
    (hend : ∀ e : edges, endpointSet (graphEdge e) = indexEndpoints e.1) :
    (edges.attach.image graphEdge).image endpointSet = edges.image indexEndpoints := by
  ext edge
  constructor
  · intro h
    obtain ⟨pair, hpair, rfl⟩ := Finset.mem_image.mp h
    obtain ⟨index, _, rfl⟩ := Finset.mem_image.mp hpair
    exact Finset.mem_image.mpr ⟨index.1, index.2, (hend index).symm⟩
  · intro h
    obtain ⟨index, hindex, rfl⟩ := Finset.mem_image.mp h
    let e : edges := ⟨index, hindex⟩
    exact Finset.mem_image.mpr ⟨graphEdge e,
      Finset.mem_image.mpr ⟨e, Finset.mem_attach _ _, rfl⟩, hend e⟩

/-- An injective map from the edge indices identifies them with its image. -/
noncomputable def edgeEquiv_of_injective
    {E G : Type*} [DecidableEq G]
    (edges : Finset E) (graphEdge : edges → G)
    (hinj : Function.Injective graphEdge) :
    edges ≃ (edges.attach.image graphEdge) :=
  Equiv.ofBijective
    (fun e => (⟨graphEdge e, Finset.mem_image.mpr ⟨e, Finset.mem_attach _ _, rfl⟩⟩ :
      (edges.attach.image graphEdge)))
    (by
      constructor
      · intro e f h
        exact hinj (congrArg Subtype.val h)
      · intro edge
        obtain ⟨edge, hmem⟩ := edge
        obtain ⟨e, _, he⟩ := Finset.mem_image.mp hmem
        exact ⟨e, Subtype.ext he⟩)

/-- An edge equivalence preserving incidence preserves the number of selected
edges incident to each vertex. -/
theorem incident_edge_card_of_equiv
    {E F V : Type*} [DecidableEq E] [DecidableEq F]
    (edgeEquiv : E ≃ F) (A : Finset E) (v : V)
    (sourceIncident : V → E → Prop) (targetIncident : V → F → Prop)
    [DecidablePred (sourceIncident v)] [DecidablePred (targetIncident v)]
    (hinc : ∀ e, sourceIncident v e ↔ targetIncident v (edgeEquiv e)) :
    (A.filter (sourceIncident v)).card =
      ((A.image edgeEquiv).filter (targetIncident v)).card := by
  rw [Finset.filter_image]
  have hfilter :
      (A.filter fun e => targetIncident v (edgeEquiv e)) =
        A.filter (sourceIncident v) := by
    ext e
    simp [hinc e]
  rw [hfilter, Finset.card_image_of_injective _ edgeEquiv.injective]

end Ising2DLambda.NecSuf.KacWard
