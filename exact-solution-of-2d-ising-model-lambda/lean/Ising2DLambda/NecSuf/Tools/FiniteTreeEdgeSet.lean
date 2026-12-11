import Ising2DLambda.NecSuf.Tools.FiniteTreeEdgeCount

namespace Ising2DLambda.NecSuf.Tools

/-! Necessary-and-sufficient versions of the tree condition and the induced graph used by the
leaf induction.  The concrete versions number the vertices by `Fin n` and renumber the induced
graph by `Fintype.equivFin`; here the vertices are any type and the induced graph lives on the
subtype of its vertex set, so no renumbering occurs.  Of the concrete tree condition only the
paths between any two vertices and the absence of cycles are used: the length index of a path
and the nonemptiness of the vertex set are not. -/

/-- The tree condition on an edge set: any two vertices are the first and last vertex of a
vertex list without repetition whose consecutive vertices form edges, and no vertex is the
first vertex of a vertex list satisfying the cycle condition. -/
def IsTreeEdgeSet {V : Type*} (edges : Finset (Sym2 V)) : Prop :=
  (∀ u v : V, ∃ L : List V, L.IsChain (fun x y => s(x, y) ∈ edges) ∧ L.Nodup ∧
      L.head? = some u ∧ L.getLast? = some v) ∧
    ∀ u : V, ¬ ∃ (m : ℕ) (vertices : List V),
      VertexSimpleCycleList edges m vertices ∧ vertices.head? = some u

/-- The edges of the graph induced on `U`: the edges between elements of `U` whose images in
`V` form an edge. -/
def inducedEdgeSet {V : Type*} [DecidableEq V] (edges : Finset (Sym2 V)) (U : Finset V) :
    Finset (Sym2 {w : V // w ∈ U}) :=
  Finset.univ.filter (fun p => Sym2.map Subtype.val p ∈ edges)

theorem mem_inducedEdgeSet {V : Type*} [DecidableEq V] (edges : Finset (Sym2 V))
    (U : Finset V) (i j : {w : V // w ∈ U}) :
    s(i, j) ∈ inducedEdgeSet edges U ↔ s(i.1, j.1) ∈ edges := by
  simp [inducedEdgeSet]

/-- The cycle condition is carried along an injective map that matches the edges. -/
theorem vertexSimpleCycleList_map {V W : Type*} (E : Finset (Sym2 V)) (F : Finset (Sym2 W))
    (f : V → W) (hf : Function.Injective f)
    (hedge : ∀ i j : V, s(i, j) ∈ E ↔ s(f i, f j) ∈ F) (m : ℕ) (l : List V) :
    VertexSimpleCycleList E m l ↔ VertexSimpleCycleList F m (l.map f) := by
  unfold VertexSimpleCycleList
  rw [List.length_map, List.isChain_map, ← List.map_dropLast, List.nodup_map_iff hf,
    ← List.map_reverse, List.head?_map, List.head?_map,
    (Option.map_injective hf).eq_iff]
  simp only [← hedge]

/-- A list whose entries all lie in the image of `f` is the image of a list. -/
theorem list_exists_map_preimage_necSuf {α β : Type*} (f : α → β) (l : List β)
    (hl : ∀ y ∈ l, ∃ x, f x = y) : ∃ l' : List α, l'.map f = l := by
  induction l with
  | nil => exact ⟨[], rfl⟩
  | cons y rest ih =>
    obtain ⟨x, hx⟩ := hl y (by simp)
    obtain ⟨rest', hrest'⟩ := ih (fun z hz => hl z (by simp [hz]))
    exact ⟨x :: rest', by simp [hx, hrest']⟩

/-- The tree condition is carried along a bijection of vertices matching the edges. -/
theorem isTreeEdgeSet_of_equiv {V W : Type*} (E : Finset (Sym2 V)) (F : Finset (Sym2 W))
    (φ : V ≃ W) (hedge : ∀ i j : V, s(i, j) ∈ E ↔ s(φ i, φ j) ∈ F)
    (hE : IsTreeEdgeSet E) : IsTreeEdgeSet F := by
  have hedge' : ∀ i j : W, s(i, j) ∈ F ↔ s(φ.symm i, φ.symm j) ∈ E := by
    intro i j
    rw [hedge, Equiv.apply_symm_apply, Equiv.apply_symm_apply]
  obtain ⟨hpaths, hcycles⟩ := hE
  refine ⟨?_, ?_⟩
  · intro u v
    obtain ⟨l, hchain, hnodup, hu, hv⟩ := hpaths (φ.symm u) (φ.symm v)
    refine ⟨l.map φ, ?_, (List.nodup_map_iff φ.injective).mpr hnodup, ?_, ?_⟩
    · rw [List.isChain_map]
      exact hchain.imp (fun a b h => (hedge a b).mp h)
    · rw [List.head?_map, hu]
      simp
    · rw [List.getLast?_map, hv]
      simp
  · rintro u ⟨m, l, hcycle, hu⟩
    refine hcycles (φ.symm u) ⟨m, l.map φ.symm,
      (vertexSimpleCycleList_map F E φ.symm φ.symm.injective hedge' m l).mp hcycle, ?_⟩
    rw [List.head?_map, hu]
    rfl

/-- On the whole vertex set the induced graph is the graph itself, on the subtype of all
vertices. -/
theorem isTreeEdgeSet_inducedEdgeSet_univ {V : Type*} [Fintype V] [DecidableEq V]
    (T : Finset (Sym2 V)) (hT : IsTreeEdgeSet T) :
    IsTreeEdgeSet (inducedEdgeSet T Finset.univ) := by
  let ψ : V ≃ {w : V // w ∈ (Finset.univ : Finset V)} :=
    (Equiv.subtypeUnivEquiv (fun v => Finset.mem_univ v)).symm
  refine isTreeEdgeSet_of_equiv T _ ψ ?_ hT
  intro i j
  rw [mem_inducedEdgeSet]
  rfl

end Ising2DLambda.NecSuf.Tools
