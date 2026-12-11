import Ising2DLambda.NecSuf.Tools.FiniteTreeEdgeCount

namespace Ising2DLambda.NecSuf.Tools

/-! Necessary-and-sufficient version of `claim_nonempty_tree_edge_subset_has_leaf` with the
steps of the concrete proof (a longest path through edges of `A`).  The concrete proof uses,
of the vertex set `Fin n`, only finiteness (a longest path exists) and decidable equality
(the cycle of `branch_rejoin_cycle`); of the tree, only that the edges have no loops and that
there is no cycle.  Connectedness is not used. -/

/-- Proof step "有限性により … 辺数が最大のものを一つ取り" for a finite vertex type. -/
theorem exists_longest_nodup_chain_necSuf {V : Type*} [Fintype V] (R : V → V → Prop)
    (L₀ : List V) (hL₀chain : L₀.IsChain R) (hL₀nodup : L₀.Nodup) :
    ∃ L : List V, L.IsChain R ∧ L.Nodup ∧ L₀.length ≤ L.length ∧
      ∀ L' : List V, L'.IsChain R → L'.Nodup → L'.length ≤ L.length := by
  classical
  let P : ℕ → Prop := fun k => ∃ L : List V, L.IsChain R ∧ L.Nodup ∧ L.length = k
  have hP₀ : P L₀.length := ⟨L₀, hL₀chain, hL₀nodup, rfl⟩
  obtain ⟨L, hchain, hnodup, hlen⟩ :=
    Nat.findGreatest_spec (P := P) hL₀nodup.length_le_card hP₀
  refine ⟨L, hchain, hnodup, ?_, ?_⟩
  · rw [hlen]
    exact Nat.le_findGreatest hL₀nodup.length_le_card hP₀
  · intro L' hL'chain hL'nodup
    rw [hlen]
    exact Nat.le_findGreatest hL'nodup.length_le_card ⟨L', hL'chain, hL'nodup, rfl⟩

/-- A nonempty edge subset of an acyclic loopless edge set has a vertex on exactly one of
its edges: the first vertex of a longest path through edges of `A`. -/
theorem nonemptyTreeEdgeData_has_leaf {V : Type*} [Fintype V] [DecidableEq V]
    (edges : Finset (Sym2 V)) (noLoops : ∀ v : V, s(v, v) ∉ edges)
    (hacyclic : ∀ u : V,
      ¬ ∃ (m : ℕ) (vertices : List V),
        VertexSimpleCycleList edges m vertices ∧ vertices.head? = some u)
    (A : Finset (Sym2 V)) (hA : A ⊆ edges) (hne : A.Nonempty) :
    ∃ v w : V, s(v, w) ∈ A ∧ ∀ u : V, s(v, u) ∈ A → u = w := by
  obtain ⟨a, b, hab⟩ : ∃ a b : V, s(a, b) ∈ A := by
    obtain ⟨e, he⟩ := hne
    induction e using Sym2.ind with
    | _ a b => exact ⟨a, b, he⟩
  have hab_ne : a ≠ b := by
    intro h
    subst h
    exact noLoops a (hA hab)
  have hab_chain : [a, b].IsChain (fun x y => s(x, y) ∈ A) := by
    simp [hab]
  have hab_nodup : [a, b].Nodup := by
    simp [hab_ne]
  obtain ⟨L, hLchain, hLnodup, hLlen, hmax⟩ :=
    exists_longest_nodup_chain_necSuf (fun x y => s(x, y) ∈ A) [a, b] hab_chain hab_nodup
  obtain ⟨v, w, rest, rfl⟩ : ∃ v w rest, L = v :: w :: rest := by
    match L, hLlen with
    | v :: w :: rest, _ => exact ⟨v, w, rest, rfl⟩
  rw [List.isChain_cons_cons] at hLchain
  refine ⟨v, w, hLchain.1, ?_⟩
  intro u hvu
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
    exact noLoops u (hA hvu)
  have hu_tail : u ∈ w :: rest := by
    rcases List.mem_cons.mp hu_mem with h | h
    · exact absurd h huv
    · exact h
  by_contra huw
  have hv_tail : v ∉ w :: rest := (List.nodup_cons.mp hLnodup).1
  have hcycle := branch_rejoin_cycle_necSuf edges v w u (w :: rest) [u] rfl rfl (Ne.symm huw)
    (hA hLchain.1) (hA hvu) (hLchain.2.imp (fun _ _ h => hA h)) (by simp)
    (List.nodup_cons.mp hLnodup).2 (by simp) hv_tail
    (by simpa using huv.symm) ⟨u, hu_tail, by simp⟩
  exact hacyclic v hcycle

end Ising2DLambda.NecSuf.Tools
