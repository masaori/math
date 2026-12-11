import Ising2DLambda.NecSuf.Tools.FiniteTreeEdgeSet

namespace Ising2DLambda.NecSuf.Tools

/-! Necessary-and-sufficient version of adding an edge between two vertices not joined by a
path, with the steps of the concrete proof.  The concrete proof uses, of the numbered vertices
`Fin n`, only decidable equality (to add an edge to an edge set); the graphs enter only through their edge sets, and
`noLoops` is not used.  The vertex type may be infinite. -/

/-- The two vertices are the first and last vertex of a vertex list without repetition whose
consecutive vertices form edges. -/
def VertexPathJoinedList {V : Type*} (edges : Finset (Sym2 V)) (u v : V) : Prop :=
  ∃ vertices : List V, vertices.IsChain (fun x y => s(x, y) ∈ edges) ∧ vertices.Nodup ∧
    vertices.head? = some u ∧ vertices.getLast? = some v

/-- Reading a path backwards gives a path between the same two vertices in the other order. -/
theorem vertexPathList_reverse {V : Type*} {edges : Finset (Sym2 V)} {vertices : List V}
    (hchain : vertices.IsChain (fun x y => s(x, y) ∈ edges)) :
    vertices.reverse.IsChain (fun x y => s(x, y) ∈ edges) := by
  rw [List.isChain_reverse]
  exact hchain.imp fun a b hab => by rwa [Sym2.eq_swap]

/-- If a cycle of `(V, F ∪ {e})` passes through `e = {u, v}`, the remaining edges of the
cycle form a path of `(V, F)` from `u` to `v`. -/
theorem cycle_through_added_edge_path {V : Type*} [DecidableEq V] (F : Finset (Sym2 V))
    {u v : V} {m : ℕ} {c : List V}
    (hcycle : VertexSimpleCycleList (insert s(u, v) F) m c)
    {i : ℕ} (hi : i < m) (he : s(c.getD i u, c.getD (i + 1) u) = s(u, v)) :
    VertexPathJoinedList F u v := by
  obtain ⟨hm3, hlen, hchain, hnodup, hclosed⟩ := hcycle
  -- The vertex at position `j` of the closed list.
  obtain ⟨cv, hcvdef⟩ : ∃ f : ℕ → V, f = fun j => c.getD j u := ⟨_, rfl⟩
  have hcv : ∀ j (hj : j < c.length), cv j = c[j] := by
    intro j hj
    rw [hcvdef]
    dsimp only
    rw [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hj, Option.getD_some]
  have he' : s(cv i, cv (i + 1)) = s(u, v) := by
    rw [hcvdef]
    exact he
  -- The closed list returns to its first vertex.
  have hcm : cv m = cv 0 := by
    have hne : c ≠ [] := by
      intro hc
      rw [hc] at hlen
      simp at hlen
    have h0 : c.head? = some (cv 0) := by
      rw [List.head?_eq_getElem?, hcv 0 (by omega), List.getElem?_eq_getElem]
    have hlast : c.reverse.head? = some (cv m) := by
      rw [List.head?_reverse, List.getLast?_eq_getElem?, hlen, Nat.add_sub_cancel,
        List.getElem?_eq_getElem (by omega), ← hcv m (by omega)]
    rw [hclosed, hlast] at h0
    exact Option.some.inj h0
  -- Consecutive vertices of the closed list form edges of `(V, F ∪ {e})`.
  have hstep : ∀ j, j < m → s(cv j, cv (j + 1)) ∈ insert s(u, v) F := by
    intro j hj
    rw [hcv j (by omega), hcv (j + 1) (by omega)]
    exact List.isChain_iff_getElem.mp hchain j (by omega)
  -- The first `m` vertices are distinct.
  have hinj : ∀ j k, j < m → k < m → cv j = cv k → j = k := by
    intro j k hj hk hjk
    have hd : c.dropLast.length = m := by rw [List.length_dropLast, hlen]; rfl
    have hj' : c.dropLast[j]'(by omega) = cv j := by
      rw [List.getElem_dropLast, hcv j (by omega)]
    have hk' : c.dropLast[k]'(by omega) = cv k := by
      rw [List.getElem_dropLast, hcv k (by omega)]
    exact (List.Nodup.getElem_inj_iff hnodup).mp (hj'.trans (hjk.trans hk'.symm))
  -- The position after `j` on the cycle, read below `m`.
  let next : ℕ → ℕ := fun j => if j + 1 < m then j + 1 else 0
  have hnext : ∀ j, j < m → cv (j + 1) = cv (next j) := by
    intro j hj
    by_cases h : j + 1 < m
    · simp only [next, h, if_true]
    · simp only [next, h, if_false]
      have hjm : j + 1 = m := by omega
      rw [hjm, hcm]
  -- The remaining positions, starting after `i` and ending at `i`.
  let idx : ℕ → ℕ := fun k => if i + 1 + k < m then i + 1 + k else i + 1 + k - m
  have hidx : ∀ k, k < m → idx k < m := by
    intro k hk
    simp only [idx]
    split_ifs <;> omega
  have hidx_succ : ∀ k, k + 1 < m → idx (k + 1) = next (idx k) := by
    intro k hk
    simp only [idx, next]
    split_ifs <;> omega
  let P : List (V) := List.ofFn fun k : Fin m => cv (idx k)
  have hPlen : P.length = m := List.length_ofFn
  have hPget : ∀ k (hk : k < P.length), P[k] = cv (idx k) := by
    intro k hk
    simp [P]
  -- Every consecutive pair of the remaining list is an edge other than `e`, hence in `F`.
  have hPchain : P.IsChain (fun a b => s(a, b) ∈ F) := by
    rw [List.isChain_iff_getElem]
    intro k hk
    rw [hPget k (by omega), hPget (k + 1) hk, hidx_succ k (by omega)]
    have hk' : idx k < m := hidx k (by omega)
    have hmem := hstep (idx k) hk'
    rw [hnext (idx k) hk'] at hmem
    rcases Finset.mem_insert.mp hmem with heq | hF
    · exfalso
      rw [← he', hnext i hi] at heq
      rcases Sym2.eq_iff.mp heq with ⟨h1, h2⟩ | ⟨h1, h2⟩
      · have := hinj _ _ hk' hi h1
        simp only [idx] at this
        split_ifs at this <;> omega
      · have hi' : next i < m := by simp only [next]; split_ifs <;> omega
        have hn' : next (idx k) < m := by simp only [next]; split_ifs <;> omega
        have h1' := hinj _ _ hk' hi' h1
        have h2' := hinj _ _ hn' hi h2
        simp only [next] at h1' h2'
        split_ifs at h1' h2' <;> omega
    · exact hF
  have hPnodup : P.Nodup := by
    rw [List.nodup_ofFn]
    intro k l hkl
    have h := hinj _ _ (hidx k k.2) (hidx l l.2) hkl
    simp only [idx] at h
    apply Fin.ext
    split_ifs at h <;> omega
  have h0idx : idx 0 = next i := by
    simp only [idx, next]
    split_ifs <;> omega
  have hPhead : P.head? = some (cv (i + 1)) := by
    rw [hnext i hi, ← h0idx, List.head?_eq_getElem?, List.getElem?_eq_getElem (by omega),
      hPget 0 (by omega)]
  have hPlast : P.getLast? = some (cv i) := by
    have hlidx : idx (m - 1) = i := by
      simp only [idx]
      split_ifs <;> omega
    rw [← hlidx, List.getLast?_eq_getElem?, hPlen, List.getElem?_eq_getElem (by omega),
      hPget (m - 1) (by omega)]
  -- The two ends of the remaining list are the two ends of `e`, in one of the two orders.
  rcases Sym2.eq_iff.mp he' with ⟨h1, h2⟩ | ⟨h1, h2⟩
  · refine ⟨P.reverse, vertexPathList_reverse hPchain, List.nodup_reverse.mpr hPnodup, ?_, ?_⟩
    · rw [List.head?_reverse, hPlast]
      exact congrArg some h1
    · rw [List.getLast?_reverse, hPhead]
      exact congrArg some h2
  · refine ⟨P, hPchain, hPnodup, ?_, ?_⟩
    · rw [hPhead]
      exact congrArg some h2
    · rw [hPlast]
      exact congrArg some h1

/-- The steps of the concrete proof: a cycle through the added edge leaves a path between its
ends, and a cycle avoiding it is already a cycle of `F`. -/
theorem forest_addDisconnectedEdge {V : Type*} [DecidableEq V] (G F : Finset (Sym2 V))
    (hFG : F ⊆ G)
    (hforest : ∀ (m : ℕ) (vertices : List V), ¬ VertexSimpleCycleList F m vertices)
    (u v : V) (huv : s(u, v) ∈ G) (hnot : ¬ VertexPathJoinedList F u v) :
    (∀ (m : ℕ) (vertices : List V),
        ¬ VertexSimpleCycleList (insert s(u, v) F) m vertices) ∧
      insert s(u, v) F ⊆ G := by
  constructor
  · intro m c hcycle
    by_cases huse : ∃ i, i < m ∧ s(c.getD i u, c.getD (i + 1) u) = s(u, v)
    -- A cycle through the added edge leaves a path of `(V, F)` between its ends.
    · obtain ⟨i, hi, he⟩ := huse
      exact hnot (cycle_through_added_edge_path F hcycle hi he)
    -- A cycle avoiding the added edge already is a cycle of `(V, F)`.
    · push Not at huse
      obtain ⟨hm3, hlen, hchain, hnodup, hclosed⟩ := hcycle
      refine hforest m c ⟨hm3, hlen, ?_, hnodup, hclosed⟩
      rw [List.isChain_iff_getElem] at hchain ⊢
      intro j hj
      have hmem := hchain j hj
      rcases Finset.mem_insert.mp hmem with heq | hF
      · exfalso
        apply huse j (by omega)
        rw [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem (by omega), Option.getD_some,
          List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hj, Option.getD_some]
        exact heq
      · exact hF
  · intro e he
    rcases Finset.mem_insert.mp he with h | h
    · exact h ▸ huv
    · exact hFG h

end Ising2DLambda.NecSuf.Tools
