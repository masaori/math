import Mathlib.Combinatorics.SimpleGraph.Paths

namespace Ising2DLambda.Tools

/-! The paper specifies a graph by its finite vertex set and a set of unordered
distinct pairs.  `Fin n` is the numbered copy of that vertex set. -/
structure FiniteSimpleGraphEdgeData (n : ℕ) where
  edges : Finset (Sym2 (Fin n))
  noLoops : ∀ v : Fin n, s(v, v) ∉ edges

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

/-- A finite simple graph with numbered vertices; any finite vertex set can be enumerated. -/
abbrev FiniteSimpleGraph (n : ℕ) := SimpleGraph (Fin n)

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

/-- The paper's path condition on a list of `m + 1` vertices: consecutive vertices
form an edge of `G` and no vertex is repeated. -/
def VertexSimplePathSequence {n : ℕ} (G : FiniteSimpleGraphEdgeData n)
    (m : ℕ) (vertices : List (Fin n)) : Prop :=
  vertices.length = m + 1 ∧ vertices.IsChain (fun a b => s(a, b) ∈ G.edges) ∧
    vertices.Nodup

/-- A walk satisfies the vertex-list definition exactly when it is a simple path. -/
theorem vertexSimplePathSequence_iff_isPath {n : ℕ} (G : FiniteSimpleGraphEdgeData n)
    {u v : Fin n} (p : G.toSimpleGraph.Walk u v) :
    VertexSimplePathSequence G p.length p.support ↔ p.IsPath := by
  rw [p.isPath_def]
  exact ⟨fun h => h.2.2, fun h => ⟨p.length_support, p.isChain_adj_support, h⟩⟩

/-- A nonempty vertex walk with no repeated vertices; a singleton is allowed. -/
abbrev FiniteSimplePath {n : ℕ} (G : FiniteSimpleGraph n) (u v : Fin n) :=
  {p : G.Walk u v // p.IsPath}

/-- The paper's cycle condition on a list of `m + 1` vertices: `m ≥ 3`, the first and
last vertices agree, consecutive vertices form an edge, and the first `m` are distinct. -/
def VertexSimpleCycleSequence {n : ℕ} (G : FiniteSimpleGraphEdgeData n)
    (m : ℕ) (vertices : List (Fin n)) : Prop :=
  3 ≤ m ∧ vertices.length = m + 1 ∧ vertices.IsChain (fun a b => s(a, b) ∈ G.edges) ∧
    vertices.dropLast.Nodup ∧ vertices.head? = vertices.reverse.head?

/-- A closed walk satisfies the vertex-list definition exactly when it is a cycle. -/
theorem vertexSimpleCycleSequence_iff_isCycle {n : ℕ} (G : FiniteSimpleGraphEdgeData n)
    {u : Fin n} (p : G.toSimpleGraph.Walk u u) :
    VertexSimpleCycleSequence G p.length p.support ↔ p.IsCycle := by
  have hchain : p.support.IsChain (fun a b => s(a, b) ∈ G.edges) := p.isChain_adj_support
  simp only [VertexSimpleCycleSequence, p.length_support, true_and, hchain]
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

/-- The paper's connectedness: the vertex set is nonempty and any two vertices `u, v`
are the first and last vertex of a vertex list satisfying the path condition. -/
def FiniteGraphConnectedEdgeData {n : ℕ} (G : FiniteSimpleGraphEdgeData n) : Prop :=
  Nonempty (Fin n) ∧ ∀ u v : Fin n, ∃ (m : ℕ) (vertices : List (Fin n)),
    VertexSimplePathSequence G m vertices ∧ vertices.head? = some u ∧
      vertices.getLast? = some v

theorem finiteGraphConnectedEdgeData_iff {n : ℕ} (G : FiniteSimpleGraphEdgeData n) :
    FiniteGraphConnectedEdgeData G ↔ FiniteGraphConnected G.toSimpleGraph := by
  -- A vertex list whose consecutive vertices form edges is the support of a walk.
  have toWalk : ∀ (vertices : List (Fin n)) (a b : Fin n),
      vertices.IsChain (fun x y => s(x, y) ∈ G.edges) → vertices.head? = some a →
        vertices.getLast? = some b →
          ∃ p : G.toSimpleGraph.Walk a b, p.support = vertices := by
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
        exact ⟨SimpleGraph.Walk.nil, rfl⟩
      | cons y rest' =>
        rw [List.isChain_cons_cons] at hchain
        have hb' : (y :: rest').getLast? = some b := by
          simpa [List.getLast?_cons_cons] using hb
        obtain ⟨q, hq⟩ := ih y b hchain.2 rfl hb'
        exact ⟨SimpleGraph.Walk.cons hchain.1 q, by simp [hq]⟩
  constructor
  · rintro ⟨hne, hpaths⟩
    refine ⟨hne, ?_⟩
    intro u v
    obtain ⟨m, vertices, hpath, hu, hv⟩ := hpaths u v
    obtain ⟨p, hp⟩ := toWalk vertices u v hpath.2.1 hu hv
    have hlen : p.length = m := by
      have h := p.length_support
      rw [hp, hpath.1] at h
      omega
    have hseq : VertexSimplePathSequence G p.length p.support := by
      rw [hp, hlen]
      exact hpath
    exact ⟨⟨p, (vertexSimplePathSequence_iff_isPath G p).mp hseq⟩⟩
  · rintro ⟨hne, hpaths⟩
    refine ⟨hne, ?_⟩
    intro u v
    obtain ⟨⟨p, hp⟩⟩ := hpaths u v
    refine ⟨p.length, p.support, (vertexSimplePathSequence_iff_isPath G p).mpr hp, ?_, ?_⟩
    · rw [← p.cons_tail_support]
      rfl
    · rw [List.getLast?_eq_getLast_of_ne_nil (by simp), p.getLast_support]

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
