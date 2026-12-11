import Ising2DLambda.Tools.FiniteTreeEdgeData

namespace Ising2DLambda.Tools

/-- The edges of the induced graph are precisely the ambient edges with both endpoints in `U`. -/
noncomputable def FiniteInducedSubgraphEdgeData {n : ℕ}
    (G : FiniteSimpleGraphEdgeData n) (U : Finset (Fin n)) :
    FiniteSimpleGraphEdgeData (Fintype.card U) := by
  classical
  let e : U ≃ Fin (Fintype.card U) := Fintype.equivFin U
  let edges : Finset (Sym2 (Fin (Fintype.card U))) :=
    Finset.univ.filter (fun p =>
      Sym2.map (fun v : Fin (Fintype.card U) => (e.symm v).val) p ∈ G.edges)
  refine ⟨edges, ?_⟩
  intro v hv
  have h : s((e.symm v).val, (e.symm v).val) ∈ G.edges := by
    simpa [edges] using hv
  exact G.noLoops _ h

/-- An edge of the induced graph on `U` is an edge of `G` between the corresponding vertices of `U`. -/
theorem finiteInducedSubgraphEdgeData_mem_edges {n : ℕ}
    (G : FiniteSimpleGraphEdgeData n) (U : Finset (Fin n))
    (i j : Fin (Fintype.card U)) :
    s(i, j) ∈ (FiniteInducedSubgraphEdgeData G U).edges ↔
      s(((Fintype.equivFin U).symm i).1, ((Fintype.equivFin U).symm j).1) ∈ G.edges := by
  classical
  simp [FiniteInducedSubgraphEdgeData]

/-- A vertex list satisfies the path condition exactly when its image along an injective
map that matches the edges does. -/
theorem vertexSimplePathSequence_map {a b : ℕ}
    (G : FiniteSimpleGraphEdgeData a) (H : FiniteSimpleGraphEdgeData b)
    (f : Fin a → Fin b) (hf : Function.Injective f)
    (hedge : ∀ i j : Fin a, s(i, j) ∈ G.edges ↔ s(f i, f j) ∈ H.edges)
    (m : ℕ) (l : List (Fin a)) :
    VertexSimplePathSequence G m l ↔ VertexSimplePathSequence H m (l.map f) := by
  unfold VertexSimplePathSequence
  rw [List.length_map, List.isChain_map, List.nodup_map_iff hf]
  simp only [← hedge]

/-- A vertex list satisfies the cycle condition exactly when its image along an injective
map that matches the edges does. -/
theorem vertexSimpleCycleSequence_map {a b : ℕ}
    (G : FiniteSimpleGraphEdgeData a) (H : FiniteSimpleGraphEdgeData b)
    (f : Fin a → Fin b) (hf : Function.Injective f)
    (hedge : ∀ i j : Fin a, s(i, j) ∈ G.edges ↔ s(f i, f j) ∈ H.edges)
    (m : ℕ) (l : List (Fin a)) :
    VertexSimpleCycleSequence G m l ↔ VertexSimpleCycleSequence H m (l.map f) := by
  unfold VertexSimpleCycleSequence
  rw [List.length_map, List.isChain_map, ← List.map_dropLast, List.nodup_map_iff hf,
    ← List.map_reverse, List.head?_map, List.head?_map,
    (Option.map_injective hf).eq_iff]
  simp only [← hedge]

/-- A list whose entries all lie in the image of `f` is the image of a list. -/
theorem list_exists_map_preimage {α β : Type*} (f : α → β) (l : List β)
    (hl : ∀ y ∈ l, ∃ x, f x = y) : ∃ l' : List α, l'.map f = l := by
  induction l with
  | nil => exact ⟨[], rfl⟩
  | cons y rest ih =>
    obtain ⟨x, hx⟩ := hl y (by simp)
    obtain ⟨rest', hrest'⟩ := ih (fun z hz => hl z (by simp [hz]))
    exact ⟨x :: rest', by simp [hx, hrest']⟩

/-- The tree condition is carried along a bijection of numbered vertices matching the edges. -/
theorem finiteTreeEdgeData_of_equiv {a b : ℕ}
    (G : FiniteSimpleGraphEdgeData a) (H : FiniteSimpleGraphEdgeData b)
    (φ : Fin a ≃ Fin b)
    (hedge : ∀ i j : Fin a, s(i, j) ∈ G.edges ↔ s(φ i, φ j) ∈ H.edges)
    (hG : FiniteTreeEdgeData G) : FiniteTreeEdgeData H := by
  have hedge' : ∀ i j : Fin b, s(i, j) ∈ H.edges ↔ s(φ.symm i, φ.symm j) ∈ G.edges := by
    intro i j
    rw [hedge, Equiv.apply_symm_apply, Equiv.apply_symm_apply]
  obtain ⟨⟨hne, hpaths⟩, hcycles⟩ := hG
  refine ⟨⟨⟨φ hne.some⟩, ?_⟩, ?_⟩
  · intro u v
    obtain ⟨m, l, hpath, hu, hv⟩ := hpaths (φ.symm u) (φ.symm v)
    refine ⟨m, l.map φ, (vertexSimplePathSequence_map G H φ φ.injective hedge m l).mp hpath,
      ?_, ?_⟩
    · rw [List.head?_map, hu]
      simp
    · rw [List.getLast?_map, hv]
      simp
  · rintro u ⟨m, l, hcycle, hu⟩
    refine hcycles (φ.symm u) ⟨m, l.map φ.symm,
      (vertexSimpleCycleSequence_map H G φ.symm φ.symm.injective hedge' m l).mp hcycle, ?_⟩
    rw [List.head?_map, hu]
    rfl

end Ising2DLambda.Tools
