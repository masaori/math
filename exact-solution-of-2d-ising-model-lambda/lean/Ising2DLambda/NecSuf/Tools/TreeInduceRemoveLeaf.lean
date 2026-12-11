import Ising2DLambda.NecSuf.Tools.FiniteTreeEdgeSet

namespace Ising2DLambda.NecSuf.Tools

/-- The steps of the concrete proof on any finite vertex type: a path between two remaining
vertices does not pass through the leaf, since its two neighbours on the path would be two
distinct vertices adjacent to the leaf; a cycle of the induced graph is a cycle of the tree.
The leaf only needs at most one neighbour: that the neighbour is adjacent is not used. -/
theorem tree_induce_remove_leaf {V : Type*} [Fintype V] [DecidableEq V]
    (T : Finset (Sym2 V)) (hT : IsTreeEdgeSet T) (root leaf parent : V) (hroot : root ≠ leaf)
    (hleaf : ∀ w : V, s(leaf, w) ∈ T → w = parent) :
    root ∈ Finset.univ.erase leaf ∧
      IsTreeEdgeSet (inducedEdgeSet T (Finset.univ.erase leaf)) := by
  classical
  have hrootU : root ∈ Finset.univ.erase leaf :=
    Finset.mem_erase.mpr ⟨hroot, Finset.mem_univ _⟩
  refine ⟨hrootU, ?_⟩
  let U : Finset V := Finset.univ.erase leaf
  let φ : {w : V // w ∈ U} → V := Subtype.val
  have hφ : Function.Injective φ := Subtype.val_injective
  have hφU : ∀ i, φ i ≠ leaf := fun i => (Finset.mem_erase.mp i.2).1
  have hedge : ∀ i j : {w : V // w ∈ U},
      s(i, j) ∈ inducedEdgeSet T U ↔ s(φ i, φ j) ∈ T :=
    mem_inducedEdgeSet T U
  obtain ⟨hpaths, hcycles⟩ := hT
  refine ⟨?_, ?_⟩
  · intro x y
    obtain ⟨l, hchain, hnodup, hx, hy⟩ := hpaths (φ x) (φ y)
    have hnot : leaf ∉ l := by
      intro hmem
      obtain ⟨s, t, rfl⟩ := List.mem_iff_append.mp hmem
      -- the leaf is neither the first nor the last vertex of the path
      have hs : s ≠ [] := by
        rintro rfl
        simp at hx
        exact hφU x hx.symm
      have ht : t ≠ [] := by
        rintro rfl
        simp at hy
        exact hφU y hy.symm
      -- its two neighbours on the path are adjacent to the leaf
      have hchain' := List.isChain_append.mp hchain
      have hprev : s(s.getLast hs, leaf) ∈ T :=
        hchain'.2.2 _ (List.getLast?_eq_some_getLast hs) _ (by simp)
      obtain ⟨q, t', rfl⟩ := List.exists_cons_of_ne_nil ht
      have hnext : s(leaf, q) ∈ T := (List.isChain_cons_cons.mp hchain'.2.1).1
      have hp : s.getLast hs = parent := hleaf _ (by rw [Sym2.eq_swap]; exact hprev)
      have hq : q = parent := hleaf _ hnext
      -- and they are distinct vertices of the path, which is a contradiction
      have hdisj := (List.nodup_append.mp hnodup).2.2 (s.getLast hs) (List.getLast_mem hs) q
        (by simp)
      exact hdisj (hp.trans hq.symm)
    have hpre : ∀ w ∈ l, ∃ i, φ i = w := by
      intro w hw
      have hwU : w ∈ U := Finset.mem_erase.mpr ⟨fun h => hnot (h ▸ hw), Finset.mem_univ _⟩
      exact ⟨⟨w, hwU⟩, rfl⟩
    obtain ⟨l', rfl⟩ := list_exists_map_preimage_necSuf φ l hpre
    refine ⟨l', ?_, (List.nodup_map_iff hφ).mp hnodup, ?_, ?_⟩
    · rw [List.isChain_map] at hchain
      exact hchain.imp (fun a b h => (hedge a b).mpr h)
    · rw [List.head?_map] at hx
      exact Option.map_injective hφ (hx.trans rfl)
    · rw [List.getLast?_map] at hy
      exact Option.map_injective hφ (hy.trans rfl)
  · rintro u ⟨k, l', hcycle, hu⟩
    refine hcycles (φ u) ⟨k, l'.map φ,
      (vertexSimpleCycleList_map _ T φ hφ hedge k l').mp hcycle, ?_⟩
    rw [List.head?_map, hu]
    rfl

end Ising2DLambda.NecSuf.Tools
