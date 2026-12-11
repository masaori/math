import Ising2DLambda.Tools.NonemptyTreeEdgeSubsetLeaf

namespace Ising2DLambda.Tools

/-- Proof step "端点 x の隣接頂点が路の外にあれば … 路上の隣接頂点は、木の路の一意性から p の
二番目の頂点に限られる": the first vertex `x` of a longest path `x :: w :: rest` of a tree has
`w` as its only neighbour.  A neighbour `u` on the path gives two paths from `x` to `u`: the
edge `{x, u}` and the part of the longest path up to `u`. -/
theorem longestPath_start_leaf {n : ℕ} (G : FiniteSimpleGraphEdgeData n)
    (hG : FiniteTreeEdgeData G) (x w : Fin n) (rest : List (Fin n))
    (hchain : (x :: w :: rest).IsChain (fun a b => s(a, b) ∈ G.edges))
    (hnodup : (x :: w :: rest).Nodup)
    (hmax : ∀ L' : List (Fin n), L'.IsChain (fun a b => s(a, b) ∈ G.edges) → L'.Nodup →
      L'.length ≤ (x :: w :: rest).length) :
    ∀ u : Fin n, s(x, u) ∈ G.edges → u = w := by
  classical
  intro u hxu
  -- A neighbour outside the path would give a longer path.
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
    exact G.noLoops u hxu
  -- The part of the longest path from `x` to `u`.
  obtain ⟨s, t, hsplit⟩ := List.append_of_mem hu_mem
  have hprefix_chain : (s ++ [u]).IsChain (fun a b => s(a, b) ∈ G.edges) := by
    have h : (s ++ [u] ++ t).IsChain (fun a b => s(a, b) ∈ G.edges) := by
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
  -- "木の路の一意性": the part up to `u` is the path `x, u` of the edge `{x, u}`.
  have huniq := acyclic_vertexPath_unique G hG.2 (s ++ [u]) [x, u] hprefix_chain
    hprefix_nodup (by simp [hxu]) (by simp [hux.symm]) (by simp [hprefix_head]) (by simp)
  have hs : s = [x] := by
    have h := congrArg List.dropLast huniq
    simpa using h
  subst hs
  simp only [List.singleton_append, List.cons.injEq] at hsplit
  exact hsplit.2.1.symm

/-- The paper's statement `claim_rooted_tree_nonroot_leaf`: a tree on at least two vertices
with a root `o` has a leaf `v ≠ o`.  The two ends `x, y` of a longest path are leaves and
are distinct. -/
theorem rootedTree_has_nonrootLeaf (n : ℕ) (hn : 2 ≤ n) (G : FiniteSimpleGraphEdgeData n)
    (hG : FiniteTreeEdgeData G) (root : Fin n) :
    ∃ leaf parent : Fin n, leaf ≠ root ∧ s(leaf, parent) ∈ G.edges ∧
      ∀ w : Fin n, s(leaf, w) ∈ G.edges → w = parent := by
  classical
  -- "木は連結で |V| ≥ 2 なので、p の長さは正": a path between two distinct vertices.
  let a : Fin n := ⟨0, by omega⟩
  let b : Fin n := ⟨1, by omega⟩
  have hab : a ≠ b := by
    intro h
    have := congrArg Fin.val h
    simp [a, b] at this
  obtain ⟨m, Q, ⟨hQlen, hQchain, hQnodup⟩, hQa, hQb⟩ := hG.1.2 a b
  have hQlen2 : 2 ≤ Q.length := by
    match Q, hQa, hQb with
    | [y], hQa, hQb =>
      simp only [List.head?_cons, List.getLast?_singleton, Option.some.injEq] at hQa hQb
      exact absurd (hQa.symm.trans hQb) hab
    | _ :: _ :: _, _, _ => simp
  -- "木の単純路のうち長さが最大のものを p とし".
  obtain ⟨L, hLchain, hLnodup, hLlen, hmax⟩ :=
    exists_longest_nodup_chain (fun x y => s(x, y) ∈ G.edges) Q hQchain hQnodup
  obtain ⟨x, w, rest, rfl⟩ : ∃ x w rest, L = x :: w :: rest := by
    have hL2 : 2 ≤ L.length := le_trans hQlen2 hLlen
    match L, hL2 with
    | x :: w :: rest, _ => exact ⟨x, w, rest, rfl⟩
  -- "従って x は葉である".
  have hx_leaf := longestPath_start_leaf G hG x w rest hLchain hLnodup hmax
  -- "路を逆にして同じ議論を y に適用すると、y も葉である".
  have hrev_chain : (x :: w :: rest).reverse.IsChain (fun a b => s(a, b) ∈ G.edges) := by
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
  have hy_leaf := longestPath_start_leaf G hG y z rest' hrev_chain hrev_nodup (by
    intro L' h1 h2
    rw [← hrev, List.length_reverse]
    exact hmax L' h1 h2)
  -- "x ≠ y だから、この二つの葉の少なくとも一方は根と異なる".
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
  have hyz : s(y, z) ∈ G.edges := (List.isChain_cons_cons.mp hrev_chain).1
  by_cases hxr : x = root
  · refine ⟨y, z, ?_, hyz, hy_leaf⟩
    intro hyr
    exact hxy (hxr.trans hyr.symm)
  · exact ⟨x, w, hxr, hLchain.1, hx_leaf⟩

end Ising2DLambda.Tools
