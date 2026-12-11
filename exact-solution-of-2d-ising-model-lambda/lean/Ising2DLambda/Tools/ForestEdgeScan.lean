import Ising2DLambda.Tools.ForestAddDisconnectedEdge
import Ising2DLambda.Tools.FiniteSpanningTreeEdgeData

namespace Ising2DLambda.Tools

/-- The graph `(V, ∅)` with which the edge selection starts. -/
def FiniteSimpleGraphEdgeData.emptyEdges (n : ℕ) : FiniteSimpleGraphEdgeData n where
  edges := ∅
  noLoops := fun _ h => Finset.notMem_empty _ h

/-- The paper's selection rule for one vertex pair `(a, b)`: add `{a, b}` exactly when it is
an edge of `G` whose ends are not joined by a path of the current graph. -/
noncomputable def forestEdgeScanStep {n : ℕ} (G F : FiniteSimpleGraphEdgeData n)
    (ab : Fin n × Fin n) : FiniteSimpleGraphEdgeData n := by
  classical
  exact
    if h : s(ab.1, ab.2) ∈ G.edges ∧ ¬ VertexPathJoined F ab.1 ab.2 then F.insertEdge G h.1
    else F

/-- `F_m` obtained from `F_0 = ∅` by applying the selection rule to the pairs in order. -/
noncomputable def forestEdgeScan {n : ℕ} (G : FiniteSimpleGraphEdgeData n)
    (pairs : List (Fin n × Fin n)) : FiniteSimpleGraphEdgeData n :=
  pairs.foldl (forestEdgeScanStep G) (FiniteSimpleGraphEdgeData.emptyEdges n)

/-- The paper's statement: every `F_i` is contained in `E` and `(V, F_i)` has no cycle. -/
theorem forestEdgeScan_invariant {n : ℕ} (G : FiniteSimpleGraphEdgeData n)
    (pairs : List (Fin n × Fin n)) :
    (forestEdgeScan G pairs).edges ⊆ G.edges ∧
      ∀ (m : ℕ) (vertices : List (Fin n)),
        ¬ VertexSimpleCycleSequence (forestEdgeScan G pairs) m vertices := by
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
    show (forestEdgeScanStep G (forestEdgeScan G prior) ab).edges ⊆ G.edges ∧
      ∀ (m : ℕ) (vertices : List (Fin n)),
        ¬ VertexSimpleCycleSequence (forestEdgeScanStep G (forestEdgeScan G prior) ab) m vertices
    unfold forestEdgeScanStep
    split_ifs with h
    -- First case of the rule: the added edge creates no cycle and stays in `E`.
    · have hd := forest_addDisconnectedEdge n G (forestEdgeScan G prior) ih.1 ih.2
        ab.1 ab.2 h.1 h.2
      exact ⟨hd.2, hd.1⟩
    -- Second case of the rule: `F_i = F_{i-1}`.
    · exact ih

/-- A path of a graph is a path of any graph with more edges. -/
theorem vertexPathJoined_mono {n : ℕ} {F F' : FiniteSimpleGraphEdgeData n}
    (hFF' : F.edges ⊆ F'.edges) {a b : Fin n} (h : VertexPathJoined F a b) :
    VertexPathJoined F' a b := by
  obtain ⟨m, vertices, ⟨hlen, hchain, hnodup⟩, ha, hb⟩ := h
  exact ⟨m, vertices, ⟨hlen, hchain.imp fun _ _ hxy => hFF' hxy, hnodup⟩, ha, hb⟩

/-- One step of the rule never removes an edge: `F_{k-1} ⊆ F_k`. -/
theorem forestEdgeScanStep_edges_mono {n : ℕ} (G F : FiniteSimpleGraphEdgeData n)
    (ab : Fin n × Fin n) : F.edges ⊆ (forestEdgeScanStep G F ab).edges := by
  classical
  unfold forestEdgeScanStep
  split_ifs with h
  · exact Finset.subset_insert _ _
  · exact subset_rfl

/-- After the pair `(a, b)` with `{a, b} ∈ E` is inspected, its ends are joined by a path. -/
theorem forestEdgeScanStep_joined {n : ℕ} (G F : FiniteSimpleGraphEdgeData n)
    (ab : Fin n × Fin n) (hab : s(ab.1, ab.2) ∈ G.edges) :
    VertexPathJoined (forestEdgeScanStep G F ab) ab.1 ab.2 := by
  classical
  unfold forestEdgeScanStep
  split_ifs with h
  -- The ends were not joined: the rule adds `{a, b}`, a path with one edge.
  · have hne : ab.1 ≠ ab.2 := by
      intro hEq
      exact G.noLoops ab.1 (hEq ▸ hab)
    refine ⟨1, [ab.1, ab.2], ⟨rfl, ?_, ?_⟩, rfl, rfl⟩
    · exact List.isChain_pair.mpr (Finset.mem_insert_self _ _)
    · simpa using hne
  -- The ends were already joined by a path of `F_{j-1}`.
  · have hj : VertexPathJoined F ab.1 ab.2 := by
      by_contra hn
      exact h ⟨hab, hn⟩
    exact hj

/-- The paper's statement: if every edge `{u, v}` of `G` appears as the ordered pair `(u, v)`,
its ends are joined by a path of `(V, F_m)`. -/
theorem forestEdgeScan_allEdges_reachable {n : ℕ} (G : FiniteSimpleGraphEdgeData n)
    (pairs : List (Fin n × Fin n))
    (hcover : ∀ u v, s(u, v) ∈ G.edges → (u, v) ∈ pairs)
    {u v : Fin n} (hadj : s(u, v) ∈ G.edges) :
    VertexPathJoined (forestEdgeScan G pairs) u v := by
  have hmem := hcover u v hadj
  clear hcover
  -- `F_j ⊆ F_m` for the position `j` of `(u, v)`, by repeating the rule.
  induction pairs using List.reverseRecOn with
  | nil => simp at hmem
  | append_singleton prior ab ih =>
    rw [forestEdgeScan, List.foldl_append, List.foldl_cons, List.foldl_nil]
    show VertexPathJoined (forestEdgeScanStep G (forestEdgeScan G prior) ab) u v
    rw [List.mem_append] at hmem
    by_cases hprior : (u, v) ∈ prior
    · exact vertexPathJoined_mono (forestEdgeScanStep_edges_mono G _ ab)
        (ih hprior)
    · have hlast : (u, v) = ab := by
        rcases hmem with h | h
        · exact absurd h hprior
        · simpa using h
      subst hlast
      exact forestEdgeScanStep_joined G _ (u, v) hadj

/-- A vertex list from `a` to `b` whose consecutive vertices form edges of `F`
(vertices may repeat). -/
def VertexWalkJoined {n : ℕ} (F : FiniteSimpleGraphEdgeData n) (a b : Fin n) : Prop :=
  ∃ vertices : List (Fin n), vertices.IsChain (fun x y => s(x, y) ∈ F.edges) ∧
    vertices.head? = some a ∧ vertices.getLast? = some b

/-- Joining the walks from `a` to `b` and from `b` to `c` at the common vertex `b`. -/
theorem vertexWalkJoined_trans {n : ℕ} {F : FiniteSimpleGraphEdgeData n} {a b c : Fin n}
    (h₁ : VertexWalkJoined F a b) (h₂ : VertexWalkJoined F b c) : VertexWalkJoined F a c := by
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
theorem vertexWalkJoined_toPath {n : ℕ} {F : FiniteSimpleGraphEdgeData n} :
    ∀ (vertices : List (Fin n)) (a b : Fin n),
      vertices.IsChain (fun x y => s(x, y) ∈ F.edges) → vertices.head? = some a →
        vertices.getLast? = some b → VertexPathJoined F a b := by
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
      exact ⟨0, [x], ⟨rfl, List.isChain_singleton _, List.nodup_singleton _⟩, rfl, rfl⟩
    | cons y rest' =>
      rw [List.isChain_cons_cons] at hchain
      have hb' : (y :: rest').getLast? = some b := by
        simpa [List.getLast?_cons_cons] using hb
      obtain ⟨m, P, ⟨hPlen, hPchain, hPnodup⟩, hPy, hPb⟩ := ih y b hchain.2 rfl hb'
      by_cases hx : x ∈ P
      -- `x` occurs again: delete the edges between its two occurrences.
      · obtain ⟨s, t, hst⟩ := List.append_of_mem hx
        subst hst
        have hchain' : (x :: t).IsChain (fun x y => s(x, y) ∈ F.edges) :=
          List.IsChain.right_of_append hPchain
        have hnodup' : (x :: t).Nodup := List.Nodup.of_append_right hPnodup
        refine ⟨t.length, x :: t, ⟨rfl, hchain', hnodup'⟩, rfl, ?_⟩
        rw [← hPb, List.getLast?_append_of_ne_nil _ (List.cons_ne_nil x t)]
      -- `x` does not occur again: prepend it to the path.
      · cases P with
        | nil => simp at hPy
        | cons p P' =>
          simp only [List.head?_cons, Option.some.injEq] at hPy
          subst hPy
          refine ⟨m + 1, x :: p :: P', ⟨?_, ?_, ?_⟩, rfl, ?_⟩
          · simp only [List.length_cons] at hPlen ⊢
            omega
          · exact List.isChain_cons_cons.mpr ⟨hchain.1, hPchain⟩
          · exact List.nodup_cons.mpr ⟨hx, hPnodup⟩
          · rw [List.getLast?_cons_cons]
            exact hPb

/-- The paper's statement: scanning every ordered vertex pair once produces a spanning tree
of a connected finite simple graph. -/
theorem finiteGraphConnected_has_spanningTree_edges {n : ℕ}
    (G : FiniteSimpleGraphEdgeData n)
    (hG : FiniteGraphConnectedEdgeData G) :
    ∃ T : FiniteSimpleGraphEdgeData n, FiniteSpanningTreeEdgeData G T := by
  classical
  let pairs : List (Fin n × Fin n) := (Finset.univ : Finset (Fin n × Fin n)).toList
  let T := forestEdgeScan G pairs
  have hcover : ∀ u v, s(u, v) ∈ G.edges → (u, v) ∈ pairs := by
    intro u v _
    simp [pairs]
  have hinvariant := forestEdgeScan_invariant G pairs
  -- Every edge of `G` has its ends joined by a path of `(V, F_m)`.
  have hedge : ∀ a b, s(a, b) ∈ G.edges → VertexWalkJoined T a b := by
    intro a b hab
    obtain ⟨m, P, ⟨_, hPchain, _⟩, hPa, hPb⟩ :=
      forestEdgeScan_allEdges_reachable G pairs hcover hab
    exact ⟨P, hPchain, hPa, hPb⟩
  -- Replacing each edge of a path of `G` by such a path gives a walk of `(V, F_m)`.
  have hwalk : ∀ (vertices : List (Fin n)) (a b : Fin n),
      vertices.IsChain (fun x y => s(x, y) ∈ G.edges) → vertices.head? = some a →
        vertices.getLast? = some b → VertexWalkJoined T a b := by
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
        exact vertexWalkJoined_trans (hedge x y hchain.1) (ih y b hchain.2 rfl hb')
  have hconnected : FiniteGraphConnectedEdgeData T := by
    refine ⟨hG.1, ?_⟩
    intro u v
    obtain ⟨m, vertices, ⟨_, hchain, _⟩, hu, hv⟩ := hG.2 u v
    obtain ⟨W, hWchain, hWu, hWv⟩ := hwalk vertices u v hchain hu hv
    exact vertexWalkJoined_toPath W u v hWchain hWu hWv
  refine ⟨T, ⟨hconnected, ?_⟩, hinvariant.1⟩
  rintro u ⟨m, vertices, hcycle, _⟩
  exact hinvariant.2 m vertices hcycle

/-- The same statement for a graph given by its adjacency relation. -/
theorem finiteGraphConnected_has_spanningTree {n : ℕ} (G : FiniteSimpleGraph n)
    (hG : FiniteGraphConnected G) :
    ∃ T : FiniteSimpleGraph n, FiniteSpanningTree G T := by
  classical
  let Gd := FiniteSimpleGraphEdgeData.ofSimpleGraph G
  have hGd : Gd.toSimpleGraph = G :=
    FiniteSimpleGraphEdgeData.toSimpleGraph_ofSimpleGraph G
  obtain ⟨Td, hTd⟩ := finiteGraphConnected_has_spanningTree_edges Gd
    ((finiteGraphConnectedEdgeData_iff Gd).mpr (hGd ▸ hG))
  refine ⟨Td.toSimpleGraph, ?_⟩
  have h := (finiteSpanningTreeEdgeData_iff Gd Td).mp hTd
  rw [hGd] at h
  exact h

end Ising2DLambda.Tools
