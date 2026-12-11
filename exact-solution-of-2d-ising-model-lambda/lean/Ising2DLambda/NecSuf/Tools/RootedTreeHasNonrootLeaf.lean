import Ising2DLambda.NecSuf.Tools.NonemptyTreeEdgeSubsetLeaf
import Mathlib.Combinatorics.SimpleGraph.Acyclic
import Mathlib.Combinatorics.SimpleGraph.Paths
import Mathlib.Combinatorics.SimpleGraph.Finite

namespace Ising2DLambda.NecSuf.Tools

open SimpleGraph Walk

/-- A nontrivial finite tree has a leaf distinct from any prescribed root. -/
theorem rootedTree_has_nonrootLeaf {V : Type*} [Fintype V] [Nontrivial V]
    (G : SimpleGraph V) [DecidableRel G.Adj] (hG : G.IsTree) (root : V) :
    ∃ leaf parent : V, leaf ≠ root ∧ G.Adj leaf parent ∧
      ∀ w : V, G.Adj leaf w → w = parent := by
  classical
  obtain ⟨x, y, p, hp, hmax⟩ := Walk.exists_isPath_forall_isPath_length_le_length G
  obtain ⟨a, b, hab⟩ := exists_pair_ne V
  obtain ⟨q, hq⟩ := hG.connected.preconnected.exists_isPath a b
  have hqpos : 0 < q.length := by
    have hne : q.length ≠ 0 := by
      intro hz
      exact hab (Walk.exists_length_eq_zero_iff.mp ⟨q, hz⟩)
    exact Nat.pos_of_ne_zero hne
  have hpos : 0 < p.length := lt_of_lt_of_le hqpos (hmax a b q hq)
  have hnotnil : ¬ p.Nil := by simpa [not_nil_iff_lt_length] using hpos
  have hendpoint : ∀ (u v : V) (r : G.Walk u v), r.IsPath →
      r.length = p.length → ∀ w : V, G.Adj u w → w = r.snd := by
    intro u v r hr hlen w hw
    have hmem : w ∈ r.support := by
      by_contra hnot
      have hlong := hmax w v (.cons hw.symm r) (hr.cons hnot)
      simp [hlen] at hlong
    exact hG.isAcyclic.eq_snd_of_adj_start hr hw hmem
  have hstart := hendpoint x y p hp rfl
  have hend : ∀ w : V, G.Adj y w → w = p.penultimate := by
    simpa [Walk.snd_reverse] using hendpoint y x p.reverse hp.reverse (by simp)
  by_cases hxr : x = root
  · refine ⟨y, p.penultimate, ?_, (p.adj_penultimate hnotnil).symm, hend⟩
    intro hyr
    have hxy : x ≠ y := by
      intro hxy
      have hnil : p.Nil := hp.nil_iff_eq.mpr hxy
      exact (Walk.not_nil_iff_lt_length.mpr hpos) hnil
    exact hxy (hxr.trans hyr.symm)
  · exact ⟨x, p.snd, hxr, p.adj_snd hnotnil, hstart⟩

end Ising2DLambda.NecSuf.Tools

namespace Ising2DLambda.NecSuf.Tools

/-! Necessary-and-sufficient version of `claim_rooted_tree_nonroot_leaf` with the steps of the
concrete proof: the two ends of a longest path are leaves (by uniqueness of paths in an acyclic
edge set) and are distinct.  Of `Fin n` with `2 ≤ n`, the concrete proof uses finiteness,
decidable equality, and two distinct vertices; of connectedness it uses only one path between
those two vertices (`hpair`). -/

/-- The first vertex of a longest path of an acyclic loopless edge set has the second vertex
as its only neighbour. -/
theorem longestPath_start_leaf_necSuf {V : Type*} [DecidableEq V]
    (edges : Finset (Sym2 V)) (noLoops : ∀ v : V, s(v, v) ∉ edges)
    (hacyclic : ∀ u : V,
      ¬ ∃ (m : ℕ) (vertices : List V),
        VertexSimpleCycleList edges m vertices ∧ vertices.head? = some u)
    (x w : V) (rest : List V)
    (hchain : (x :: w :: rest).IsChain (fun a b => s(a, b) ∈ edges))
    (hnodup : (x :: w :: rest).Nodup)
    (hmax : ∀ L' : List V, L'.IsChain (fun a b => s(a, b) ∈ edges) → L'.Nodup →
      L'.length ≤ (x :: w :: rest).length) :
    ∀ u : V, s(x, u) ∈ edges → u = w := by
  intro u hxu
  have hu_mem : u ∈ x :: w :: rest := by
    by_contra hnot
    have hlong := hmax (u :: x :: w :: rest)
      (List.IsChain.cons hchain (by
        intro y hy
        simp only [List.head?_cons, Option.mem_def, Option.some.injEq] at hy
        subst hy
        rwa [Sym2.eq_swap]))
      (List.nodup_cons.mpr ⟨hnot, hnodup⟩)
    simp only [List.length_cons] at hlong
    omega
  have hux : u ≠ x := by
    intro h
    subst h
    exact noLoops u hxu
  obtain ⟨s, t, hsplit⟩ := List.append_of_mem hu_mem
  have hprefix_chain : (s ++ [u]).IsChain (fun a b => s(a, b) ∈ edges) := by
    have h : (s ++ [u] ++ t).IsChain (fun a b => s(a, b) ∈ edges) := by
      rw [List.append_assoc, List.singleton_append, ← hsplit]
      exact hchain
    exact h.left_of_append
  have hprefix_nodup : (s ++ [u]).Nodup := by
    have h : (s ++ [u] ++ t).Nodup := by
      rw [List.append_assoc, List.singleton_append, ← hsplit]
      exact hnodup
    exact h.sublist (List.sublist_append_left _ _)
  have hs_ne : s ≠ [] := by
    intro hs
    subst hs
    simp only [List.nil_append, List.cons.injEq] at hsplit
    exact hux hsplit.1.symm
  have hprefix_head : (s ++ [u]).head? = some x := by
    obtain ⟨y, s', rfl⟩ := List.exists_cons_of_ne_nil hs_ne
    simp only [List.cons_append, List.cons.injEq] at hsplit
    simp [hsplit.1]
  have huniq := acyclic_vertexPath_unique_necSuf edges hacyclic (s ++ [u]) [x, u] hprefix_chain
    hprefix_nodup (by simp [hxu]) (by simp [hux.symm]) (by simp [hprefix_head]) (by simp)
  have hs : s = [x] := by
    have h := congrArg List.dropLast huniq
    simpa using h
  subst hs
  simp only [List.singleton_append, List.cons.injEq] at hsplit
  exact hsplit.2.1.symm

/-- A finite acyclic loopless edge set with a path between two distinct vertices has, for any
root, a vertex `leaf ≠ root` with exactly one neighbour. -/
theorem rootedTreeEdgeData_has_nonrootLeaf {V : Type*} [Fintype V] [DecidableEq V]
    (edges : Finset (Sym2 V)) (noLoops : ∀ v : V, s(v, v) ∉ edges)
    (hacyclic : ∀ u : V,
      ¬ ∃ (m : ℕ) (vertices : List V),
        VertexSimpleCycleList edges m vertices ∧ vertices.head? = some u)
    (hpair : ∃ (a b : V) (Q : List V), a ≠ b ∧
      Q.IsChain (fun x y => s(x, y) ∈ edges) ∧ Q.Nodup ∧
        Q.head? = some a ∧ Q.getLast? = some b)
    (root : V) :
    ∃ leaf parent : V, leaf ≠ root ∧ s(leaf, parent) ∈ edges ∧
      ∀ w : V, s(leaf, w) ∈ edges → w = parent := by
  obtain ⟨a, b, Q, hab, hQchain, hQnodup, hQa, hQb⟩ := hpair
  have hQlen2 : 2 ≤ Q.length := by
    match Q, hQa, hQb with
    | [y], hQa, hQb =>
      simp only [List.head?_cons, List.getLast?_singleton, Option.some.injEq] at hQa hQb
      exact absurd (hQa.symm.trans hQb) hab
    | _ :: _ :: _, _, _ => simp
  obtain ⟨L, hLchain, hLnodup, hLlen, hmax⟩ :=
    exists_longest_nodup_chain_necSuf (fun x y => s(x, y) ∈ edges) Q hQchain hQnodup
  obtain ⟨x, w, rest, rfl⟩ : ∃ x w rest, L = x :: w :: rest := by
    have hL2 : 2 ≤ L.length := le_trans hQlen2 hLlen
    match L, hL2 with
    | x :: w :: rest, _ => exact ⟨x, w, rest, rfl⟩
  have hx_leaf :=
    longestPath_start_leaf_necSuf edges noLoops hacyclic x w rest hLchain hLnodup hmax
  have hrev_chain : (x :: w :: rest).reverse.IsChain (fun a b => s(a, b) ∈ edges) := by
    rw [List.isChain_reverse]
    exact hLchain.imp (fun a b h => by rwa [Sym2.eq_swap])
  have hrev_nodup : (x :: w :: rest).reverse.Nodup := List.nodup_reverse.mpr hLnodup
  obtain ⟨y, z, rest', hrev⟩ : ∃ y z rest', (x :: w :: rest).reverse = y :: z :: rest' := by
    match h : (x :: w :: rest).reverse with
    | [] => simp at h
    | [_] =>
      have := congrArg List.length h
      simp at this
    | y :: z :: rest' => exact ⟨y, z, rest', rfl⟩
  rw [hrev] at hrev_chain hrev_nodup
  have hy_leaf := longestPath_start_leaf_necSuf edges noLoops hacyclic y z rest' hrev_chain
    hrev_nodup (by
      intro L' h1 h2
      rw [← hrev, List.length_reverse]
      exact hmax L' h1 h2)
  have hxy : x ≠ y := by
    have hy_last : (x :: w :: rest).getLast? = some y := by
      rw [← List.head?_reverse, hrev]
      rfl
    intro hxy
    subst hxy
    have hx_tail : x ∈ w :: rest := by
      rw [List.getLast?_cons_cons] at hy_last
      exact List.mem_of_getLast? hy_last
    exact (List.nodup_cons.mp hLnodup).1 hx_tail
  rw [List.isChain_cons_cons] at hLchain
  have hyz : s(y, z) ∈ edges := (List.isChain_cons_cons.mp hrev_chain).1
  by_cases hxr : x = root
  · refine ⟨y, z, ?_, hyz, hy_leaf⟩
    intro hyr
    exact hxy (hxr.trans hyr.symm)
  · exact ⟨x, w, hxr, hLchain.1, hx_leaf⟩

end Ising2DLambda.NecSuf.Tools
