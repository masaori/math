import Ising2DLambda.Tools.FiniteInducedSubgraphEdgeData

namespace Ising2DLambda.Tools

/-- The paper's statement `claim_tree_induce_remove_leaf`: in a tree `T` with root `o`, removing
a leaf `v ≠ o` leaves a tree on `V \ {v}` that contains the root.  A simple path of `T` between
two remaining vertices does not pass through `v`, since its two neighbours on the path would be
two distinct vertices adjacent to the leaf; a cycle of the induced graph is a cycle of `T`. -/
theorem tree_induce_remove_leaf (m : ℕ) (T : FiniteSimpleGraphEdgeData m)
    (hT : FiniteTreeEdgeData T) (root leaf parent : Fin m) (hroot : root ≠ leaf)
    (_hparent : s(leaf, parent) ∈ T.edges)
    (hleaf : ∀ w : Fin m, s(leaf, w) ∈ T.edges → w = parent) :
    root ∈ Finset.univ.erase leaf ∧
      FiniteTreeEdgeData (FiniteInducedSubgraphEdgeData T (Finset.univ.erase leaf)) := by
  classical
  -- "o ∈ V \ {v}（∵ o ∈ V かつ o ≠ v）".
  have hrootU : root ∈ Finset.univ.erase leaf := Finset.mem_erase.mpr ⟨hroot, Finset.mem_univ _⟩
  refine ⟨hrootU, ?_⟩
  let U : Finset (Fin m) := Finset.univ.erase leaf
  let e : U ≃ Fin (Fintype.card U) := Fintype.equivFin U
  let φ : Fin (Fintype.card U) → Fin m := fun i => (e.symm i).1
  have hφ : Function.Injective φ := by
    intro i j h
    exact e.symm.injective (Subtype.ext h)
  have hφU : ∀ i, φ i ≠ leaf := fun i => (Finset.mem_erase.mp (e.symm i).2).1
  have hedge : ∀ i j : Fin (Fintype.card U),
      s(i, j) ∈ (FiniteInducedSubgraphEdgeData T U).edges ↔ s(φ i, φ j) ∈ T.edges :=
    finiteInducedSubgraphEdgeData_mem_edges T U
  obtain ⟨⟨_, hpaths⟩, hcycles⟩ := hT
  refine ⟨⟨⟨e ⟨root, hrootU⟩⟩, ?_⟩, ?_⟩
  · -- "木 T の x から y への単純路が v を内部頂点として通るなら ... 葉に反する".
    intro x y
    obtain ⟨k, l, hpath, hx, hy⟩ := hpaths (φ x) (φ y)
    have hnot : leaf ∉ l := by
      intro hmem
      obtain ⟨s, t, rfl⟩ := List.mem_iff_append.mp hmem
      obtain ⟨_, hchain, hnodup⟩ := hpath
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
      have hprev : s(s.getLast hs, leaf) ∈ T.edges :=
        hchain'.2.2 _ (List.getLast?_eq_some_getLast hs) _ (by simp)
      obtain ⟨q, t', rfl⟩ := List.exists_cons_of_ne_nil ht
      have hnext : s(leaf, q) ∈ T.edges := (List.isChain_cons_cons.mp hchain'.2.1).1
      have hp : s.getLast hs = parent := hleaf _ (by rw [Sym2.eq_swap]; exact hprev)
      have hq : q = parent := hleaf _ hnext
      -- and they are distinct vertices of the path, which is a contradiction
      have hdisj := (List.nodup_append.mp hnodup).2.2 (s.getLast hs) (List.getLast_mem hs) q
        (by simp)
      exact hdisj (hp.trans hq.symm)
    have hpre : ∀ w ∈ l, ∃ i, φ i = w := by
      intro w hw
      have hwU : w ∈ U := Finset.mem_erase.mpr ⟨fun h => hnot (h ▸ hw), Finset.mem_univ _⟩
      exact ⟨e ⟨w, hwU⟩, by simp [φ]⟩
    obtain ⟨l', rfl⟩ := list_exists_map_preimage φ l hpre
    refine ⟨k, l', (vertexSimplePathSequence_map _ T φ hφ hedge k l').mpr hpath, ?_, ?_⟩
    · rw [List.head?_map] at hx
      exact Option.map_injective hφ (hx.trans rfl)
    · rw [List.getLast?_map] at hy
      exact Option.map_injective hφ (hy.trans rfl)
  · -- "誘導部分グラフの閉路は元の木の閉路にもなるので存在しない".
    rintro u ⟨k, l', hcycle, hu⟩
    refine hcycles (φ u) ⟨k, l'.map φ,
      (vertexSimpleCycleSequence_map _ T φ hφ hedge k l').mp hcycle, ?_⟩
    rw [List.head?_map, hu]
    rfl

end Ising2DLambda.Tools
