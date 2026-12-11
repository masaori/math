import Ising2DLambda.Tools.FiniteTreeEdgeCount

namespace Ising2DLambda.Tools

/-- Proof step "有限性により、そのような路のうち辺数が最大のものを一つ取り": a vertex list
without repeated vertices has at most `n` entries, so among the lists whose consecutive vertices
are related by `R` and that are at least as long as a given one, there is a longest one. -/
theorem exists_longest_nodup_chain {n : ℕ} (R : Fin n → Fin n → Prop)
    (L₀ : List (Fin n)) (hL₀chain : L₀.IsChain R) (hL₀nodup : L₀.Nodup) :
    ∃ L : List (Fin n), L.IsChain R ∧ L.Nodup ∧ L₀.length ≤ L.length ∧
      ∀ L' : List (Fin n), L'.IsChain R → L'.Nodup → L'.length ≤ L.length := by
  classical
  let P : ℕ → Prop := fun k => ∃ L : List (Fin n), L.IsChain R ∧ L.Nodup ∧ L.length = k
  have hbound : ∀ L : List (Fin n), L.Nodup → L.length ≤ n := by
    intro L hL
    simpa only [Fintype.card_fin] using hL.length_le_card
  have hP₀ : P L₀.length := ⟨L₀, hL₀chain, hL₀nodup, rfl⟩
  obtain ⟨L, hchain, hnodup, hlen⟩ := Nat.findGreatest_spec (hbound L₀ hL₀nodup) hP₀
  refine ⟨L, hchain, hnodup, ?_, ?_⟩
  · rw [hlen]
    exact Nat.le_findGreatest (hbound L₀ hL₀nodup) hP₀
  · intro L' hL'chain hL'nodup
    rw [hlen]
    exact Nat.le_findGreatest (hbound L' hL'nodup) ⟨L', hL'chain, hL'nodup, rfl⟩

/-- The paper's statement `claim_nonempty_tree_edge_subset_has_leaf`: if `(V, E)` is connected
and has no cycle and `∅ ≠ A ⊆ E`, then some vertex `v` lies on exactly one edge of `A`.
The proof takes a longest path through edges of `A`, with first vertex `v` and second vertex
`w`. -/
theorem nonemptyTreeEdgeSubset_has_leaf (n : ℕ) (G : FiniteSimpleGraphEdgeData n)
    (hG : FiniteTreeEdgeData G) (A : Finset (Sym2 (Fin n))) (hA : A ⊆ G.edges)
    (hne : A.Nonempty) :
    ∃ v w : Fin n, s(v, w) ∈ A ∧ ∀ u : Fin n, s(v, u) ∈ A → u = w := by
  classical
  -- "A が非空なので、A の辺だけを通る、路の長さが正の路がある": an edge `{a, b}` of `A`.
  obtain ⟨a, b, hab⟩ : ∃ a b : Fin n, s(a, b) ∈ A := by
    obtain ⟨e, he⟩ := hne
    induction e using Sym2.ind with
    | _ a b => exact ⟨a, b, he⟩
  have hab_ne : a ≠ b := by
    intro h
    subst h
    exact G.noLoops a (hA hab)
  have hab_chain : [a, b].IsChain (fun x y => s(x, y) ∈ A) := by
    simp [hab]
  have hab_nodup : [a, b].Nodup := by
    simp [hab_ne]
  -- "そのような路のうち辺数が最大のものを一つ取り".
  obtain ⟨L, hLchain, hLnodup, hLlen, hmax⟩ :=
    exists_longest_nodup_chain (fun x y => s(x, y) ∈ A) [a, b] hab_chain hab_nodup
  -- "始点を v、次の頂点を w とする".
  obtain ⟨v, w, rest, rfl⟩ : ∃ v w rest, L = v :: w :: rest := by
    match L, hLlen with
    | v :: w :: rest, _ => exact ⟨v, w, rest, rfl⟩
  rw [List.isChain_cons_cons] at hLchain
  refine ⟨v, w, hLchain.1, ?_⟩
  -- "始点 v に接する A の辺 {v,u} を取る".
  intro u hvu
  -- "もし u が路に現れなければ、その辺を始めに付けて路を延長でき、最大性に反する".
  have hu_mem : u ∈ v :: w :: rest := by
    by_contra hnot
    have hlong := hmax (u :: v :: w :: rest)
      (List.IsChain.cons (List.isChain_cons_cons.mpr hLchain) (by
        intro y hy
        simp only [List.head?_cons, Option.mem_def, Option.some.injEq] at hy
        subst hy
        rwa [Sym2.eq_swap]))
      (List.nodup_cons.mpr ⟨hnot, hLnodup⟩)
    simp only [List.length_cons] at hlong
    omega
  have huv : u ≠ v := by
    intro h
    subst h
    exact G.noLoops u (hA hvu)
  have hu_tail : u ∈ w :: rest := by
    rcases List.mem_cons.mp hu_mem with h | h
    · exact absurd h huv
    · exact h
  -- "もし u ≠ w なら、路の v から u までの部分と辺 {v,u} が閉路を作り、木が閉路を持たないことに反する".
  by_contra huw
  have hv_tail : v ∉ w :: rest := (List.nodup_cons.mp hLnodup).1
  have hcycle := branch_rejoin_cycle G v w u (w :: rest) [u] rfl rfl (Ne.symm huw)
    (hA hLchain.1) (hA hvu) (hLchain.2.imp (fun _ _ h => hA h)) (by simp)
    (List.nodup_cons.mp hLnodup).2 (by simp) hv_tail
    (by simpa using huv.symm) ⟨u, hu_tail, by simp⟩
  exact hG.2 v hcycle

end Ising2DLambda.Tools
