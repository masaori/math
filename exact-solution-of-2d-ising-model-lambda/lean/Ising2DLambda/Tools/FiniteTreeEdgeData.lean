import Ising2DLambda.Tools.FiniteSimpleGraph

namespace Ising2DLambda.Tools

/-- The paper's tree condition on a finite vertex and edge set. -/
def FiniteTreeEdgeData {n : ℕ} (G : FiniteSimpleGraphEdgeData n) : Prop :=
  FiniteGraphConnectedEdgeData G ∧ ∀ u : Fin n,
    ¬ ∃ p : G.toSimpleGraph.Walk u u,
      VertexSimpleCycleSequence G.toSimpleGraph p.length p.support

theorem finiteTreeEdgeData_iff {n : ℕ} (G : FiniteSimpleGraphEdgeData n) :
    FiniteTreeEdgeData G ↔ FiniteTree G.toSimpleGraph := by
  constructor
  · rintro ⟨hconnected, hcycles⟩
    refine ⟨(finiteGraphConnectedEdgeData_iff G).mp hconnected, ?_⟩
    intro u hcycle
    obtain ⟨⟨p, hp⟩⟩ := hcycle
    exact hcycles u ⟨p, (vertexSimpleCycleSequence_iff_isCycle G.toSimpleGraph p).mpr hp⟩
  · rintro ⟨hconnected, hcycles⟩
    refine ⟨(finiteGraphConnectedEdgeData_iff G).mpr hconnected, ?_⟩
    intro u hcycle
    obtain ⟨p, hp⟩ := hcycle
    exact hcycles u ⟨⟨p, (vertexSimpleCycleSequence_iff_isCycle G.toSimpleGraph p).mp hp⟩⟩

end Ising2DLambda.Tools
