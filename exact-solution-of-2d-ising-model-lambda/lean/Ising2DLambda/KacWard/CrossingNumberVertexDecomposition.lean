/-
「横断数は頂点ごとの横断数の和である」
（`claim_crossing_number_vertex_decomposition`）の具体版。
閉歩道の添字を `Fin m`、横断関係を `IndexCrossing`、頂点の有限集合を `Fintype V` に固定し、
横断対の頂点を第一添字の通過の頂点 `vertex p.1` で読む
（横断対では `vertex p.1 = vertex p.2` なのでどちらで読んでも同じ）。
-/
import Mathlib.Data.Fintype.Basic
import Ising2DLambda.KacWard.CrossingNumberDouble
import Ising2DLambda.KacWard.ClosedWalkCrossingNumber
import Ising2DLambda.KacWard.VertexwiseCrossingNumber

namespace Ising2DLambda.KacWard

/-- 横断数（`k < l` の横断対の個数）は、頂点ごとの横断数
（頂点 `v` を通る横断対の個数）のすべての頂点にわたる和である（具体版）。
人手証明と同じ二段: 各横断対の頂点は `V` の元（被覆）、一つの対の頂点は一つに定まる（互いに素）。 -/
theorem crossing_number_vertex_decomposition {m : ℕ} {V : Type} [DecidableEq V] [Fintype V]
    (vertex : Fin m → V) (visit : Fin m → LocalVisit) :
    ((Finset.univ ×ˢ Finset.univ).filter fun p : Fin m × Fin m =>
        p.1 < p.2 ∧ IndexCrossing vertex visit p.1 p.2).card
      = ∑ v : V, (((Finset.univ ×ˢ Finset.univ).filter fun p : Fin m × Fin m =>
          p.1 < p.2 ∧ IndexCrossing vertex visit p.1 p.2).filter
            fun p => vertex p.1 = v).card := by
  let C := (Finset.univ ×ˢ Finset.univ).filter fun p : Fin m × Fin m =>
    p.1 < p.2 ∧ IndexCrossing vertex visit p.1 p.2
  let Cᵥ (v : V) := C.filter fun p => vertex p.1 = v
  have hcover : (Finset.univ.biUnion Cᵥ) = C := by
    ext p
    simp only [Finset.mem_biUnion, Finset.mem_univ, true_and, Cᵥ, Finset.mem_filter]
    constructor
    · rintro ⟨v, hp, _⟩
      exact hp
    · intro hp
      exact ⟨vertex p.1, hp, rfl⟩
  have hdisj : ∀ v ∈ (Finset.univ : Finset V), ∀ w ∈ Finset.univ, v ≠ w →
      Disjoint (Cᵥ v) (Cᵥ w) := by
    intro v _ w _ hvw
    apply Finset.disjoint_left.mpr
    intro p hpv hpw
    exact hvw ((Finset.mem_filter.mp hpv).2.symm.trans (Finset.mem_filter.mp hpw).2)
  change C.card = ∑ v : V, (Cᵥ v).card
  calc
    C.card = (Finset.univ.biUnion Cᵥ).card := by rw [hcover]
    _ = ∑ v : V, (Cᵥ v).card := Finset.card_biUnion hdisj

open Ising2DLambda.PartitionPolynomial in
/-- 閉じた非後退辺列 `γ` の横断数（`def_closed_walk_crossing_number`）は、
頂点ごとの横断数（`def_vertexwise_crossing_number`）の `V_L` 上の和である。
人手証明の二段: 横断対の頂点は通過の頂点（`def_closed_walk_passes`）として `V_L` の元に一つ定まり、
頂点ごとの横断対の集合は互いに交わらず横断対の集合を覆う。 -/
theorem closedWalkCrossingNumber_eq_sum_vertexwise {L m : ℕ} [NeZero L]
    (γ : Fin (m + 1) → OrientedEdge L) (hγ : closedNonbacktrackingWalk γ) :
    closedWalkCrossingNumber γ hγ = ∑ v : Vertex L, vertexwiseCrossingNumber γ hγ v := by
  classical
  let C := (Finset.univ ×ˢ Finset.univ).filter fun p : Fin (m + 1) × Fin (m + 1) =>
    p.1 < p.2 ∧ indexPairCrossing γ hγ p.1 p.2
  let Cᵥ (v : Vertex L) := C.filter fun p => closedWalkPassVertex γ hγ p.1 = v
  have hC : closedWalkCrossingNumber γ hγ = C.card := by
    unfold closedWalkCrossingNumber
    congr 1
  have hCᵥ (v : Vertex L) : vertexwiseCrossingNumber γ hγ v = (Cᵥ v).card := by
    unfold vertexwiseCrossingNumber
    congr 1
    ext p
    simp only [Cᵥ, C, Finset.mem_filter, and_assoc]
  have hcover : (Finset.univ.biUnion Cᵥ) = C := by
    ext p
    simp only [Finset.mem_biUnion, Finset.mem_univ, true_and, Cᵥ, Finset.mem_filter]
    constructor
    · rintro ⟨v, hp, _⟩
      exact hp
    · intro hp
      exact ⟨closedWalkPassVertex γ hγ p.1, hp, rfl⟩
  have hdisj : ∀ v ∈ (Finset.univ : Finset (Vertex L)), ∀ w ∈ Finset.univ, v ≠ w →
      Disjoint (Cᵥ v) (Cᵥ w) := by
    intro v _ w _ hvw
    apply Finset.disjoint_left.mpr
    intro p hpv hpw
    exact hvw ((Finset.mem_filter.mp hpv).2.symm.trans (Finset.mem_filter.mp hpw).2)
  calc
    closedWalkCrossingNumber γ hγ = C.card := hC
    _ = (Finset.univ.biUnion Cᵥ).card := by rw [hcover]
    _ = ∑ v : Vertex L, (Cᵥ v).card := Finset.card_biUnion hdisj
    _ = ∑ v : Vertex L, vertexwiseCrossingNumber γ hγ v :=
      Finset.sum_congr rfl fun v _ => (hCᵥ v).symm

end Ising2DLambda.KacWard
