import Ising2DLambda.Tools.FiniteSimpleGraph

namespace Ising2DLambda.Tools

/-- The paper's tree condition on a finite vertex and edge set: the graph is connected
and no vertex is the first vertex of a vertex list satisfying the cycle condition. -/
def FiniteTreeEdgeData {n : ℕ} (G : FiniteSimpleGraphEdgeData n) : Prop :=
  FiniteGraphConnectedEdgeData G ∧ ∀ u : Fin n,
    ¬ ∃ (m : ℕ) (vertices : List (Fin n)),
      VertexSimpleCycleSequence G m vertices ∧ vertices.head? = some u

theorem finiteTreeEdgeData_iff {n : ℕ} (G : FiniteSimpleGraphEdgeData n) :
    FiniteTreeEdgeData G ↔ FiniteTree G.toSimpleGraph := by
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
  · rintro ⟨hconnected, hcycles⟩
    refine ⟨(finiteGraphConnectedEdgeData_iff G).mp hconnected, ?_⟩
    rintro u ⟨⟨p, hp⟩⟩
    refine hcycles u ⟨p.length, p.support,
      (vertexSimpleCycleSequence_iff_isCycle G p).mpr hp, ?_⟩
    rw [← p.cons_tail_support]
    rfl
  · rintro ⟨hconnected, hcycles⟩
    refine ⟨(finiteGraphConnectedEdgeData_iff G).mpr hconnected, ?_⟩
    rintro u ⟨m, vertices, hcycle, hu⟩
    have hlast : vertices.getLast? = some u := by
      rw [← List.head?_reverse, ← hcycle.2.2.2.2, hu]
    obtain ⟨p, hp⟩ := toWalk vertices u u hcycle.2.2.1 hu hlast
    have hlen : p.length = m := by
      have h := p.length_support
      rw [hp, hcycle.2.1] at h
      omega
    have hseq : VertexSimpleCycleSequence G p.length p.support := by
      rw [hp, hlen]
      exact hcycle
    exact hcycles u ⟨⟨p, (vertexSimpleCycleSequence_iff_isCycle G p).mp hseq⟩⟩

end Ising2DLambda.Tools
