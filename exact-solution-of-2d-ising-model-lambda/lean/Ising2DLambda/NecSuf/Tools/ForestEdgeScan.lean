import Ising2DLambda.NecSuf.Tools.ForestAddDisconnectedEdge

namespace Ising2DLambda.NecSuf.Tools

/-! Necessary-and-sufficient version of the spanning tree by scanning vertex pairs, with the
steps of the concrete proof.  The graphs enter only through their edge sets; the vertex type
needs decidable equality (to add an edge) and may be infinite, since only a finite list of
inspected pairs covering the edges of `G` is used.  `noLoops` of `G` is used once: the two
ends of an inspected edge are distinct, so the added edge is a path with one edge. -/

/-- The selection rule for one vertex pair `(a, b)`: add `{a, b}` exactly when it is an edge
of `G` whose ends are not joined by a path of the current edge set. -/
noncomputable def forestEdgeScanStep {V : Type*} [DecidableEq V] (G F : Finset (Sym2 V))
    (ab : V × V) : Finset (Sym2 V) := by
  classical
  exact
    if s(ab.1, ab.2) ∈ G ∧ ¬ VertexPathJoinedList F ab.1 ab.2 then insert s(ab.1, ab.2) F
    else F

/-- The edge set obtained from `∅` by applying the selection rule to the pairs in order. -/
noncomputable def forestEdgeScan {V : Type*} [DecidableEq V] (G : Finset (Sym2 V))
    (pairs : List (V × V)) : Finset (Sym2 V) :=
  pairs.foldl (forestEdgeScanStep G) ∅

/-- Every scanned edge set is contained in `E` and has no cycle. -/
theorem forestEdgeScan_invariant {V : Type*} [DecidableEq V] (G : Finset (Sym2 V))
    (pairs : List (V × V)) :
    forestEdgeScan G pairs ⊆ G ∧
      ∀ (m : ℕ) (vertices : List V),
        ¬ VertexSimpleCycleList (forestEdgeScan G pairs) m vertices := by
  classical
  induction pairs using List.reverseRecOn with
  | nil =>
    -- `F_0 = ∅` is contained in `E`, and a cycle would need an edge.
    refine ⟨fun e he => absurd he (Finset.notMem_empty e), ?_⟩
    rintro m c ⟨hm3, hlen, hchain, _, _⟩
    have h := List.isChain_iff_getElem.mp hchain 0 (by omega)
    exact Finset.notMem_empty _ h
  | append_singleton prior ab ih =>
    rw [forestEdgeScan, List.foldl_append, List.foldl_cons, List.foldl_nil]
    show forestEdgeScanStep G (forestEdgeScan G prior) ab ⊆ G ∧
      ∀ (m : ℕ) (vertices : List V),
        ¬ VertexSimpleCycleList (forestEdgeScanStep G (forestEdgeScan G prior) ab) m vertices
    unfold forestEdgeScanStep
    split_ifs with h
    -- First case of the rule: the added edge creates no cycle and stays in `E`.
    · have hd := forest_addDisconnectedEdge G (forestEdgeScan G prior) ih.1 ih.2
        ab.1 ab.2 h.1 h.2
      exact ⟨hd.2, hd.1⟩
    -- Second case of the rule: `F_i = F_{i-1}`.
    · exact ih

/-- A path of an edge set is a path of any larger edge set. -/
theorem vertexPathJoinedList_mono {V : Type*} {F F' : Finset (Sym2 V)}
    (hFF' : F ⊆ F') {a b : V} (h : VertexPathJoinedList F a b) :
    VertexPathJoinedList F' a b := by
  obtain ⟨vertices, hchain, hnodup, ha, hb⟩ := h
  exact ⟨vertices, hchain.imp fun _ _ hxy => hFF' hxy, hnodup, ha, hb⟩

/-- One step of the rule never removes an edge: `F_{k-1} ⊆ F_k`. -/
theorem forestEdgeScanStep_edges_mono {V : Type*} [DecidableEq V] (G F : Finset (Sym2 V))
    (ab : V × V) : F ⊆ forestEdgeScanStep G F ab := by
  classical
  unfold forestEdgeScanStep
  split_ifs with h
  · exact Finset.subset_insert _ _
  · exact subset_rfl

/-- After the pair `(a, b)` with `{a, b} ∈ E` is inspected, its ends are joined by a path.
`noLoops` gives `a ≠ b`. -/
theorem forestEdgeScanStep_joined {V : Type*} [DecidableEq V] (G F : Finset (Sym2 V))
    (noLoops : ∀ v : V, s(v, v) ∉ G)
    (ab : V × V) (hab : s(ab.1, ab.2) ∈ G) :
    VertexPathJoinedList (forestEdgeScanStep G F ab) ab.1 ab.2 := by
  classical
  unfold forestEdgeScanStep
  split_ifs with h
  -- The ends were not joined: the rule adds `{a, b}`, a path with one edge.
  · have hne : ab.1 ≠ ab.2 := by
      intro hEq
      exact noLoops ab.1 (hEq ▸ hab)
    refine ⟨[ab.1, ab.2], ?_, ?_, rfl, rfl⟩
    · exact List.isChain_pair.mpr (Finset.mem_insert_self _ _)
    · simpa using hne
  -- The ends were already joined by a path of `F_{j-1}`.
  · have hj : VertexPathJoinedList F ab.1 ab.2 := by
      by_contra hn
      exact h ⟨hab, hn⟩
    exact hj

/-- If every edge `{u, v}` of `G` appears as the ordered pair `(u, v)`, its ends are joined by
a path of the scanned edge set. -/
theorem forestEdgeScan_allEdges_reachable {V : Type*} [DecidableEq V] (G : Finset (Sym2 V))
    (noLoops : ∀ v : V, s(v, v) ∉ G) (pairs : List (V × V))
    (hcover : ∀ u v, s(u, v) ∈ G → (u, v) ∈ pairs)
    {u v : V} (hadj : s(u, v) ∈ G) :
    VertexPathJoinedList (forestEdgeScan G pairs) u v := by
  have hmem := hcover u v hadj
  clear hcover
  -- `F_j ⊆ F_m` for the position `j` of `(u, v)`, by repeating the rule.
  induction pairs using List.reverseRecOn with
  | nil => simp at hmem
  | append_singleton prior ab ih =>
    rw [forestEdgeScan, List.foldl_append, List.foldl_cons, List.foldl_nil]
    show VertexPathJoinedList (forestEdgeScanStep G (forestEdgeScan G prior) ab) u v
    rw [List.mem_append] at hmem
    by_cases hprior : (u, v) ∈ prior
    · exact vertexPathJoinedList_mono (forestEdgeScanStep_edges_mono G _ ab)
        (ih hprior)
    · have hlast : (u, v) = ab := by
        rcases hmem with h | h
        · exact absurd h hprior
        · simpa using h
      subst hlast
      exact forestEdgeScanStep_joined G _ noLoops (u, v) hadj

/-- A vertex list from `a` to `b` whose consecutive vertices form edges of `F`
(vertices may repeat). -/
def VertexWalkJoinedList {V : Type*} (F : Finset (Sym2 V)) (a b : V) : Prop :=
  ∃ vertices : List V, vertices.IsChain (fun x y => s(x, y) ∈ F) ∧
    vertices.head? = some a ∧ vertices.getLast? = some b

/-- Joining the walks from `a` to `b` and from `b` to `c` at the common vertex `b`. -/
theorem vertexWalkJoinedList_trans {V : Type*} {F : Finset (Sym2 V)} {a b c : V}
    (h₁ : VertexWalkJoinedList F a b) (h₂ : VertexWalkJoinedList F b c) : VertexWalkJoinedList F a c := by
  obtain ⟨l₁, hc₁, ha₁, hb₁⟩ := h₁
  obtain ⟨l₂, hc₂, hb₂, hc₂'⟩ := h₂
  cases l₂ with
  | nil => simp at hb₂
  | cons x rest =>
    simp only [List.head?_cons, Option.some.injEq] at hb₂
    subst hb₂
    have hne₁ : l₁ ≠ [] := by
      intro h
      simp [h] at ha₁
    refine ⟨l₁ ++ rest, ?_, ?_, ?_⟩
    · cases rest with
      | nil => simpa using hc₁
      | cons y rest' =>
        rw [List.isChain_append]
        refine ⟨hc₁, List.IsChain.tail hc₂, ?_⟩
        intro p hp q hq
        rw [hb₁] at hp
        simp only [Option.mem_def, Option.some.injEq] at hp
        simp only [List.head?_cons, Option.mem_def, Option.some.injEq] at hq
        subst hp
        subst hq
        exact (List.isChain_cons_cons.mp hc₂).1
    · rw [List.head?_append, ha₁]
      rfl
    · cases rest with
      | nil =>
        simp only [List.append_nil]
        simpa using hb₁.trans (by simpa using hc₂')
      | cons y rest' =>
        rw [List.getLast?_append, ← hc₂']
        simp [List.getLast?_cons]

/-- Deleting the edges between the two occurrences of each repeated vertex, a walk from `a`
to `b` becomes a path from `a` to `b`. -/
theorem vertexWalkJoinedList_toPath {V : Type*} [DecidableEq V] {F : Finset (Sym2 V)} :
    ∀ (vertices : List (V)) (a b : V),
      vertices.IsChain (fun x y => s(x, y) ∈ F) → vertices.head? = some a →
        vertices.getLast? = some b → VertexPathJoinedList F a b := by
  intro vertices
  induction vertices with
  | nil => intro a b _ ha; simp at ha
  | cons x rest ih =>
    intro a b hchain ha hb
    simp only [List.head?_cons, Option.some.injEq] at ha
    subst ha
    cases rest with
    | nil =>
      simp only [List.getLast?_singleton, Option.some.injEq] at hb
      subst hb
      exact ⟨[x], List.isChain_singleton _, List.nodup_singleton _, rfl, rfl⟩
    | cons y rest' =>
      rw [List.isChain_cons_cons] at hchain
      have hb' : (y :: rest').getLast? = some b := by
        simpa [List.getLast?_cons_cons] using hb
      obtain ⟨P, hPchain, hPnodup, hPy, hPb⟩ := ih y b hchain.2 rfl hb'
      by_cases hx : x ∈ P
      -- `x` occurs again: delete the edges between its two occurrences.
      · obtain ⟨s, t, hst⟩ := List.append_of_mem hx
        subst hst
        have hchain' : (x :: t).IsChain (fun x y => s(x, y) ∈ F) :=
          List.IsChain.right_of_append hPchain
        have hnodup' : (x :: t).Nodup := List.Nodup.of_append_right hPnodup
        refine ⟨x :: t, hchain', hnodup', rfl, ?_⟩
        rw [← hPb, List.getLast?_append_of_ne_nil _ (List.cons_ne_nil x t)]
      -- `x` does not occur again: prepend it to the path.
      · cases P with
        | nil => simp at hPy
        | cons p P' =>
          simp only [List.head?_cons, Option.some.injEq] at hPy
          subst hPy
          refine ⟨x :: p :: P', ?_, ?_, rfl, ?_⟩
          · exact List.isChain_cons_cons.mpr ⟨hchain.1, hPchain⟩
          · exact List.nodup_cons.mpr ⟨hx, hPnodup⟩
          · rw [List.getLast?_cons_cons]
            exact hPb

/-- The steps of the concrete proof: every edge of `G` has its ends joined by a path of the
scanned edge set, replacing each edge of a walk of `G` by such a path gives a walk, and a walk
shortens to a path; the scan has no cycle.  Of the connectedness of `G` only a walk between
any two vertices is used, and of the list of pairs only that it covers the edges of `G`. -/
theorem forestEdgeScan_spanningTree {V : Type*} [DecidableEq V]
    (G : Finset (Sym2 V)) (noLoops : ∀ v : V, s(v, v) ∉ G)
    (pairs : List (V × V)) (hcover : ∀ u v, s(u, v) ∈ G → (u, v) ∈ pairs)
    (hconnected : ∀ u v : V, ∃ vertices : List V,
      vertices.IsChain (fun x y => s(x, y) ∈ G) ∧
        vertices.head? = some u ∧ vertices.getLast? = some v) :
    IsTreeEdgeSet (forestEdgeScan G pairs) ∧ forestEdgeScan G pairs ⊆ G := by
  classical
  let T := forestEdgeScan G pairs
  have hinvariant := forestEdgeScan_invariant G pairs
  -- Every edge of `G` has its ends joined by a path of the scanned edge set.
  have hedge : ∀ a b, s(a, b) ∈ G → VertexWalkJoinedList T a b := by
    intro a b hab
    obtain ⟨P, hPchain, _, hPa, hPb⟩ :=
      forestEdgeScan_allEdges_reachable G noLoops pairs hcover hab
    exact ⟨P, hPchain, hPa, hPb⟩
  -- Replacing each edge of a walk of `G` by such a path gives a walk of the scanned edge set.
  have hwalk : ∀ (vertices : List V) (a b : V),
      vertices.IsChain (fun x y => s(x, y) ∈ G) → vertices.head? = some a →
        vertices.getLast? = some b → VertexWalkJoinedList T a b := by
    intro vertices
    induction vertices with
    | nil => intro a b _ ha; simp at ha
    | cons x rest ih =>
      intro a b hchain ha hb
      simp only [List.head?_cons, Option.some.injEq] at ha
      subst ha
      cases rest with
      | nil =>
        simp only [List.getLast?_singleton, Option.some.injEq] at hb
        subst hb
        exact ⟨[x], List.isChain_singleton _, rfl, rfl⟩
      | cons y rest' =>
        rw [List.isChain_cons_cons] at hchain
        have hb' : (y :: rest').getLast? = some b := by
          simpa [List.getLast?_cons_cons] using hb
        exact vertexWalkJoinedList_trans (hedge x y hchain.1) (ih y b hchain.2 rfl hb')
  refine ⟨⟨?_, ?_⟩, hinvariant.1⟩
  · intro u v
    obtain ⟨vertices, hchain, hu, hv⟩ := hconnected u v
    obtain ⟨W, hWchain, hWu, hWv⟩ := hwalk vertices u v hchain hu hv
    exact vertexWalkJoinedList_toPath W u v hWchain hWu hWv
  · rintro u ⟨m, vertices, hcycle, _⟩
    exact hinvariant.2 m vertices hcycle

end Ising2DLambda.NecSuf.Tools
