import Mathlib.Combinatorics.SimpleGraph.Paths

namespace Ising2DLambda.Tools

/-! The paper specifies a graph by its finite vertex set and a set of unordered
distinct pairs.  `Fin n` is the numbered copy of that vertex set. -/
structure FiniteSimpleGraphEdgeData (n : ℕ) where
  edges : Finset (Sym2 (Fin n))
  noLoops : ∀ v : Fin n, s(v, v) ∉ edges

@[ext] theorem FiniteSimpleGraphEdgeData.ext {n : ℕ}
    {G H : FiniteSimpleGraphEdgeData n} (h : G.edges = H.edges) : G = H := by
  cases G with
  | mk eG _ =>
    cases H with
    | mk eH _ =>
      cases h
      rfl

def FiniteSimpleGraphEdgeData.toSimpleGraph {n : ℕ}
    (G : FiniteSimpleGraphEdgeData n) : SimpleGraph (Fin n) where
  Adj u v := s(u, v) ∈ G.edges
  symm := by
    constructor
    intro u v h
    simpa only [Sym2.eq_swap] using h
  loopless := by
    constructor
    intro v
    exact G.noLoops v

def FiniteSimpleGraphEdgeData.ofSimpleGraph {n : ℕ}
    (G : SimpleGraph (Fin n)) [DecidableRel G.Adj] :
    FiniteSimpleGraphEdgeData n where
  edges := G.edgeFinset
  noLoops := by
    intro v hv
    rcases G.loopless with ⟨hloopless⟩
    exact hloopless v (SimpleGraph.mem_edgeFinset.mp hv)

theorem FiniteSimpleGraphEdgeData.toSimpleGraph_ofSimpleGraph {n : ℕ}
    (G : SimpleGraph (Fin n)) [DecidableRel G.Adj] :
    (FiniteSimpleGraphEdgeData.ofSimpleGraph G).toSimpleGraph = G := by
  ext u v
  exact SimpleGraph.mem_edgeFinset

theorem FiniteSimpleGraphEdgeData.ofSimpleGraph_toSimpleGraph {n : ℕ}
    (G : FiniteSimpleGraphEdgeData n) [DecidableRel G.toSimpleGraph.Adj] :
    FiniteSimpleGraphEdgeData.ofSimpleGraph G.toSimpleGraph = G := by
  apply FiniteSimpleGraphEdgeData.ext
  ext e
  induction e using Sym2.inductionOn with
  | _ u v =>
    simp only [FiniteSimpleGraphEdgeData.ofSimpleGraph, SimpleGraph.mem_edgeFinset,
      SimpleGraph.mem_edgeSet]
    rfl

/-- A finite simple graph with numbered vertices; any finite vertex set can be enumerated. -/
abbrev FiniteSimpleGraph (n : ℕ) := SimpleGraph (Fin n)

noncomputable def finiteSimpleGraphEdgeEquiv (n : ℕ) :
    FiniteSimpleGraphEdgeData n ≃ FiniteSimpleGraph n where
  toFun := FiniteSimpleGraphEdgeData.toSimpleGraph
  invFun := by
    intro G
    classical
    exact FiniteSimpleGraphEdgeData.ofSimpleGraph G
  left_inv := by
    intro G
    classical
    exact FiniteSimpleGraphEdgeData.ofSimpleGraph_toSimpleGraph G
  right_inv := by
    intro G
    classical
    exact FiniteSimpleGraphEdgeData.toSimpleGraph_ofSimpleGraph G

instance FiniteSimpleGraphEdgeData.instDecidableRelToSimpleGraph {n : ℕ}
    (G : FiniteSimpleGraphEdgeData n) : DecidableRel G.toSimpleGraph.Adj :=
  fun u v => inferInstanceAs (Decidable (s(u, v) ∈ G.edges))

theorem FiniteSimpleGraphEdgeData.edgeFinset_toSimpleGraph {n : ℕ}
    (G : FiniteSimpleGraphEdgeData n) : G.toSimpleGraph.edgeFinset = G.edges := by
  classical
  ext e
  induction e using Sym2.inductionOn with
  | _ u v =>
    simp only [SimpleGraph.mem_edgeFinset, SimpleGraph.mem_edgeSet]
    rfl

theorem FiniteSimpleGraphEdgeData.toSimpleGraph_le_iff {n : ℕ}
    (G H : FiniteSimpleGraphEdgeData n) :
    G.toSimpleGraph ≤ H.toSimpleGraph ↔ G.edges ⊆ H.edges := by
  classical
  constructor
  · intro h e he
    rw [← G.edgeFinset_toSimpleGraph] at he
    exact H.edgeFinset_toSimpleGraph ▸ SimpleGraph.edgeFinset_mono h he
  · intro h u v huv
    exact h huv

/-- The paper's path condition on a list of `m + 1` vertices. -/
def VertexSimplePathSequence {n : ℕ} (G : FiniteSimpleGraph n)
    (m : ℕ) (vertices : List (Fin n)) : Prop :=
  vertices.length = m + 1 ∧ vertices.IsChain G.Adj ∧ vertices.Nodup

/-- A walk satisfies the vertex-list definition exactly when it is a simple path. -/
theorem vertexSimplePathSequence_iff_isPath {n : ℕ} (G : FiniteSimpleGraph n)
    {u v : Fin n} (p : G.Walk u v) :
    VertexSimplePathSequence G p.length p.support ↔ p.IsPath := by
  simp only [VertexSimplePathSequence, p.length_support, p.isChain_adj_support,
    true_and, p.isPath_def]

/-- Every vertex list satisfying the paper's condition gives a simple walk. -/
theorem vertexSimplePathSequence_exists_walk {n m : ℕ} (G : FiniteSimpleGraph n)
    (vertices : List (Fin n)) (h : VertexSimplePathSequence G m vertices) :
    ∃ (u v : Fin n) (p : G.Walk u v),
      p.length = m ∧ p.support = vertices ∧ p.IsPath := by
  have hne : vertices ≠ [] := by
    intro he
    simp [VertexSimplePathSequence, he] at h
  let p := SimpleGraph.Walk.ofSupport vertices hne h.2.1
  refine ⟨vertices.head hne, vertices.getLast hne, p, ?_, ?_, ?_⟩
  · simp [p, SimpleGraph.Walk.length_ofSupport, h.1]
  · exact SimpleGraph.Walk.support_ofSupport hne h.2.1
  · apply p.isPath_def.mpr
    simpa [p] using h.2.2

/-- A nonempty vertex walk with no repeated vertices; a singleton is allowed. -/
abbrev FiniteSimplePath {n : ℕ} (G : FiniteSimpleGraph n) (u v : Fin n) :=
  {p : G.Walk u v // p.IsPath}

/-- The paper's cycle condition on a list of `m + 1` vertices. -/
def VertexSimpleCycleSequence {n : ℕ} (G : FiniteSimpleGraph n)
    (m : ℕ) (vertices : List (Fin n)) : Prop :=
  3 ≤ m ∧ vertices.length = m + 1 ∧ vertices.IsChain G.Adj ∧
    vertices.dropLast.Nodup ∧ vertices.head? = vertices.reverse.head?

/-- A closed walk satisfies the vertex-list definition exactly when it is a cycle. -/
theorem vertexSimpleCycleSequence_iff_isCycle {n : ℕ} (G : FiniteSimpleGraph n)
    {u : Fin n} (p : G.Walk u u) :
    VertexSimpleCycleSequence G p.length p.support ↔ p.IsCycle := by
  simp only [VertexSimpleCycleSequence, p.length_support, p.isChain_adj_support,
    true_and]
  have hclosed : p.support.head? = p.support.reverse.head? := by
    rw [List.head?_reverse]
    simp [List.head?_eq_some_head, List.getLast?_eq_getLast_of_ne_nil,
      p.head_support, p.getLast_support]
  simp only [p.isCycle_iff_isPath_tail_and_le_length]
  constructor
  · rintro ⟨hlen, hnodup, _⟩
    exact ⟨SimpleGraph.Walk.IsPath.mk' (by
      rw [p.support_tail_of_not_nil (by
        intro hnil
        have : p.length = 0 := by simpa [hnil]
        omega)]
      exact p.tail_support_perm_dropLast_support.nodup_iff.mpr hnodup), hlen⟩
  · rintro ⟨hpath, hlen⟩
    exact ⟨hlen, by
      have ht := hpath.support_nodup
      exact p.tail_support_perm_dropLast_support.nodup_iff.mp (by
        rwa [p.support_tail_of_not_nil (by
          intro hnil
          have : p.length = 0 := by simpa [hnil]
          omega)] at ht), hclosed⟩

/-- A graph is connected when it has a vertex and every ordered pair has a simple path. -/
def FiniteGraphConnected {n : ℕ} (G : FiniteSimpleGraph n) : Prop :=
  Nonempty (Fin n) ∧ ∀ u v : Fin n, Nonempty (FiniteSimplePath G u v)

/-- Connectedness on the paper's finite edge set, using its vertex-sequence path condition. -/
def FiniteGraphConnectedEdgeData {n : ℕ} (G : FiniteSimpleGraphEdgeData n) : Prop :=
  Nonempty (Fin n) ∧ ∀ u v : Fin n,
    ∃ p : G.toSimpleGraph.Walk u v,
      VertexSimplePathSequence G.toSimpleGraph p.length p.support

theorem finiteGraphConnectedEdgeData_iff {n : ℕ} (G : FiniteSimpleGraphEdgeData n) :
    FiniteGraphConnectedEdgeData G ↔ FiniteGraphConnected G.toSimpleGraph := by
  constructor
  · rintro ⟨hne, hpaths⟩
    refine ⟨hne, ?_⟩
    intro u v
    obtain ⟨p, hp⟩ := hpaths u v
    exact ⟨⟨p, (vertexSimplePathSequence_iff_isPath G.toSimpleGraph p).mp hp⟩⟩
  · rintro ⟨hne, hpaths⟩
    refine ⟨hne, ?_⟩
    intro u v
    obtain ⟨⟨p, hp⟩⟩ := hpaths u v
    exact ⟨p, (vertexSimplePathSequence_iff_isPath G.toSimpleGraph p).mpr hp⟩

/-- A closed walk with distinct vertices except for its common start and end. -/
abbrev FiniteSimpleCycle {n : ℕ} (G : FiniteSimpleGraph n) (u : Fin n) :=
  {p : G.Walk u u // p.IsCycle}

/-- A connected finite simple graph without a simple cycle. -/
def FiniteTree {n : ℕ} (G : FiniteSimpleGraph n) : Prop :=
  FiniteGraphConnected G ∧ ∀ u : Fin n, ¬ Nonempty (FiniteSimpleCycle G u)

/-- A spanning tree has the same vertex type and only edges from the ambient graph. -/
def FiniteSpanningTree {n : ℕ} (G T : FiniteSimpleGraph n) : Prop :=
  FiniteTree T ∧ T ≤ G

/-- Keep exactly the edges whose two endpoints lie in the chosen vertex set. -/
abbrev FiniteInducedSubgraph {n : ℕ} (G : FiniteSimpleGraph n) (U : Set (Fin n)) :=
  G.induce U

end Ising2DLambda.Tools
