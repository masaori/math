import Ising2DLambda.NecSuf.Tools.EvenEdgeTreeComplementBijection
import Ising2DLambda.NecSuf.Tools.FiniteTreeEdgeCount
import Ising2DLambda.NecSuf.Tools.ForestEdgeScan
import Mathlib.Data.Finset.Powerset
import Mathlib.Tactic

namespace Ising2DLambda.NecSuf.Tools

/-- The steps of the concrete proof on any finite vertex type: a spanning tree chosen by
scanning the vertex pairs, its edge count, the bijection onto the subsets of the edges outside
it, and the number of those subsets.  Of the connectedness of `G` only a walk between any two
vertices and one vertex `root` are used; `noLoops` of `E` is used by the scan, the bijection
and the edge count. -/
theorem evenEdgeSet_count {V : Type*} [Fintype V] [DecidableEq V]
    (G : Finset (Sym2 V)) (noLoops : ∀ v : V, s(v, v) ∉ G)
    (hconnected : ∀ u v : V, ∃ vertices : List V,
      vertices.IsChain (fun x y => s(x, y) ∈ G) ∧
        vertices.head? = some u ∧ vertices.getLast? = some v)
    (root : V) :
    Nat.card {A : Finset (Sym2 V) //
      A ⊆ G ∧ IsEvenIncidence (fun v e => v ∈ e) A} =
      2 ^ (G.card + 1 - Fintype.card V) := by
  classical
  -- The spanning tree `F ⊆ E` chosen by scanning every ordered vertex pair.
  let pairs : List (V × V) := (Finset.univ : Finset (V × V)).toList
  have hcover : ∀ u v, s(u, v) ∈ G → (u, v) ∈ pairs := by
    intro u v _
    simp [pairs]
  obtain ⟨hTree, hTG⟩ := forestEdgeScan_spanningTree G noLoops pairs hcover hconnected
  generalize forestEdgeScan G pairs = T at hTree hTG
  have hnoLoopsT : ∀ v : V, s(v, v) ∉ T := fun v hv => noLoops v (hTG hv)
  -- The edge count of the tree: `|F| + 1 = |V|`.
  have hcount : T.card + 1 = Fintype.card V :=
    finiteTreeEdgeData_edge_count T hnoLoopsT root (fun v => hTree.1 v root) hTree.2
  have hle := Finset.card_le_card hTG
  have hout : (G \ T).card = G.card + 1 - Fintype.card V := by
    rw [Finset.card_sdiff_of_subset hTG]
    omega
  -- The bijection onto the subsets of `E \ F`.
  have hbij := evenEdge_treeComplementBijection G T noLoops hTG hTree root
  have hcard := Fintype.card_congr (Equiv.ofBijective _ hbij)
  -- The number of subsets of `E \ F`.
  have hpowerset :
      Fintype.card {C : Finset (Sym2 V) // C ⊆ G \ T} = 2 ^ (G \ T).card := by
    rw [Fintype.card_subtype]
    convert (Finset.card_powerset (G \ T)) using 1
    congr 1
    ext C
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_powerset]
  rw [Nat.card_eq_fintype_card, hcard, hpowerset, hout]

end Ising2DLambda.NecSuf.Tools
