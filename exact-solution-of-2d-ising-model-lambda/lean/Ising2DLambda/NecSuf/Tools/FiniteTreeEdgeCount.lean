import Mathlib.Combinatorics.SimpleGraph.Acyclic
import Mathlib.Combinatorics.SimpleGraph.Finite
import Mathlib.Tactic

namespace Ising2DLambda.NecSuf.Tools

open SimpleGraph Walk

/-- The edge count only needs a finite vertex type and the tree property. -/
theorem finiteTree_edge_count {V : Type*} [Fintype V] (G : SimpleGraph V)
    [DecidableRel G.Adj] (h : G.IsTree) :
    G.edgeFinset.card + 1 = Fintype.card V := by
  classical
  haveI : Nonempty V := h.connected.nonempty
  let o : V := Classical.choice inferInstance
  have hcard : ({o}ᶜ : Finset V).card + 1 = Fintype.card V := by
    rw [Finset.card_compl, Finset.card_singleton, Nat.sub_add_cancel Fintype.card_pos]
  rw [← hcard, add_left_inj]
  choose p hp hp_unique using (h.existsUnique_path · o)
  refine Eq.symm <| Finset.card_bij
    (fun v hv => ((p v).firstDart <| ?notNil).edge)
    (fun e he => ?memEdges) ?inj ?surj
  case notNil => exact not_nil_of_ne (by simpa using hv)
  case memEdges => simp
  case inj =>
    intro a ha b hb hab
    wlog hlength : (p a).length ≤ (p b).length generalizing a b
    · exact Eq.symm (this _ hb _ ha hab.symm (le_of_not_ge hlength))
    rw [dart_edge_eq_iff] at hab
    obtain (hsame | hreverse) := hab
    · exact congrArg (·.fst) hsame
    · have hstart : ((p a).firstDart <| not_nil_of_ne (by simpa using ha)).snd = b :=
        congrArg (·.snd) hreverse
      have hshort := congrArg length
        (hp_unique _ ((p a).tail.copy hstart rfl) (by
          simpa only [isPath_copy] using (hp _).tail))
      rw [length_copy, ← add_left_inj 1,
        length_tail_add_one (not_nil_of_ne (by simpa using ha))] at hshort
      omega
  case surj =>
    simp only [mem_edgeFinset, Finset.mem_compl, Finset.mem_singleton,
      Sym2.forall, SimpleGraph.mem_edgeSet]
    intro x y hxy
    wlog hlength : (p x).length ≤ (p y).length generalizing x y
    · rw [Sym2.eq_swap]
      exact this y x hxy.symm (le_of_not_ge hlength)
    refine ⟨y, ?_, dart_edge_eq_mk'_iff.2 <| Or.inr ?_⟩
    · rintro rfl
      rw [← hp_unique _ nil IsPath.nil,
        length_nil,
        ← hp_unique _ (.cons hxy .nil) (IsPath.nil.cons <| by
          simpa using hxy.ne),
        length_cons, length_nil] at hlength
      simp at hlength
    rw [← hp_unique _ (.cons hxy.symm (p x))
      ((cons_isPath_iff _ _).2 ⟨hp _, fun hy => ?contra⟩)]
    · simp
    case contra =>
      suffices (p x).takeUntil y hy = .cons hxy .nil by
        rw [← take_spec _ hy] at hlength
        simp [this, hp_unique _ _ ((hp _).dropUntil hy)] at hlength
      refine (h.existsUnique_path _ _).unique ((hp _).takeUntil _) ?_
      simp [hxy.ne]

/-! Necessary-and-sufficient version of the edge count of a nonempty finite tree.  The
concrete proof uses, of the finite vertex set `Fin n`, only decidable equality of vertices and
finiteness; of the tree, only an edge set without loops, a path from every vertex to one base
point, and the absence of cycles.  The steps are those of the concrete proof. -/

/-- The cycle condition on a list of `m + 1` vertices, for an arbitrary vertex type. -/
def VertexSimpleCycleList {V : Type*} (edges : Finset (Sym2 V)) (m : ℕ)
    (vertices : List V) : Prop :=
  3 ≤ m ∧ vertices.length = m + 1 ∧ vertices.IsChain (fun a b => s(a, b) ∈ edges) ∧
    vertices.dropLast.Nodup ∧ vertices.head? = vertices.reverse.head?

/-- A list that meets a property somewhere splits at the first element with that property. -/
theorem list_split_at_first_mem_necSuf {α : Type*} (p : α → Prop) [DecidablePred p] :
    ∀ (P : List α), (∃ x ∈ P, p x) →
      ∃ (s : List α) (r : α) (t : List α), P = s ++ r :: t ∧ p r ∧ ∀ x ∈ s, ¬ p x := by
  intro P
  induction P with
  | nil => rintro ⟨x, hx, _⟩; simp at hx
  | cons y rest ih =>
    rintro ⟨x, hx, hpx⟩
    by_cases hy : p y
    · exact ⟨[], y, rest, rfl, hy, by simp⟩
    · have hrest : ∃ x ∈ rest, p x := by
        rcases List.mem_cons.mp hx with h | h
        · exact absurd (h ▸ hpx) hy
        · exact ⟨x, h, hpx⟩
      obtain ⟨s, r, t, hst, hr, hs⟩ := ih hrest
      refine ⟨y :: s, r, t, by rw [hst]; rfl, hr, ?_⟩
      intro z hz
      rcases List.mem_cons.mp hz with h | h
      · exact h ▸ hy
      · exact hs z h

/-- Proof step "相異なる二路があれば両者の分岐点から再合流点までが閉路になる": two paths
leave the branch point `a` through the distinct edges `{a, b}` and `{a, c}` and meet again.
Going from `a` along the first path to its first vertex `r` on the second path and back along
the second path to `a` is a cycle. -/
theorem branch_rejoin_cycle_necSuf {V : Type*} [DecidableEq V] (edges : Finset (Sym2 V)) (a b c : V)
    (P Q : List (V)) (hPb : P.head? = some b) (hQc : Q.head? = some c) (hbc : b ≠ c)
    (hab : s(a, b) ∈ edges) (hac : s(a, c) ∈ edges)
    (hPchain : P.IsChain (fun x y => s(x, y) ∈ edges))
    (hQchain : Q.IsChain (fun x y => s(x, y) ∈ edges))
    (hPnodup : P.Nodup) (hQnodup : Q.Nodup) (haP : a ∉ P) (haQ : a ∉ Q)
    (hmeet : ∃ x ∈ P, x ∈ Q) :
    ∃ (m : ℕ) (cyc : List (V)), VertexSimpleCycleList edges m cyc ∧ cyc.head? = some a := by
  classical
  -- The rejoining point `r`: the first vertex of the first path lying on the second path.
  obtain ⟨s, r, t, hP, hrQ, hsQ⟩ := list_split_at_first_mem_necSuf (fun x => x ∈ Q) P hmeet
  obtain ⟨u, w, hQ⟩ := List.append_of_mem hrQ
  subst hP
  subst hQ
  -- The part of the cycle between the two visits of `a`.
  set core := s ++ r :: u.reverse with hcore
  have hcore_head : core.head? = some b := by
    rw [hcore, ← hPb]
    cases s <;> rfl
  have hcore_last : core.getLast? = some c := by
    rw [hcore, List.getLast?_append_of_ne_nil _ (List.cons_ne_nil _ _)]
    cases u with
    | nil =>
      simp only [List.nil_append, List.head?_cons, Option.some.injEq] at hQc
      simp [hQc]
    | cons y u' =>
      simp only [List.cons_append, List.head?_cons, Option.some.injEq] at hQc
      subst hQc
      rw [List.reverse_cons, show r :: (u'.reverse ++ [y]) = (r :: u'.reverse) ++ [y] from rfl,
        List.getLast?_concat]
  have hcore_chain : core.IsChain (fun x y => s(x, y) ∈ edges) := by
    have hsr : (s ++ [r]).IsChain (fun x y => s(x, y) ∈ edges) := by
      have h : (s ++ [r] ++ t).IsChain (fun x y => s(x, y) ∈ edges) := by
        simpa using hPchain
      exact h.left_of_append
    have hur : (u ++ [r]).IsChain (fun x y => s(x, y) ∈ edges) := by
      have h : (u ++ [r] ++ w).IsChain (fun x y => s(x, y) ∈ edges) := by
        simpa using hQchain
      exact h.left_of_append
    have hru : (r :: u.reverse).IsChain (fun x y => s(x, y) ∈ edges) := by
      have h := List.isChain_reverse.mpr hur
      simp only [List.reverse_append, List.reverse_singleton, List.singleton_append] at h
      exact h.imp fun x y hxy => by rwa [Sym2.eq_swap]
    rw [hcore, List.isChain_append]
    refine ⟨hsr.left_of_append, hru, ?_⟩
    intro x hx y hy
    simp only [List.head?_cons, Option.mem_def, Option.some.injEq] at hy
    subst hy
    rw [List.isChain_append] at hsr
    exact hsr.2.2 x hx r rfl
  have hcore_nodup : core.Nodup := by
    have hs : s.Nodup := (List.nodup_append.mp hPnodup).1
    have hrw : (r :: w).Nodup := (List.nodup_append.mp hQnodup).2.1
    have hru : (u ++ [r]).Nodup := by
      have h : (u ++ [r] ++ w).Nodup := by simpa using hQnodup
      exact h.of_append_left
    have hru' : (r :: u.reverse).Nodup := by
      have h := List.nodup_reverse.mpr hru
      simpa using h
    rw [hcore, List.nodup_append]
    refine ⟨hs, hru', ?_⟩
    intro x hx y hy hxy
    subst hxy
    have hxQ : x ∈ u ++ r :: w := by
      rcases List.mem_cons.mp hy with h | h
      · rw [h]; simp
      · exact List.mem_append_left _ (List.mem_reverse.mp h)
    exact hsQ x hx hxQ
  have ha_core : a ∉ core := by
    intro ha
    rw [hcore] at ha
    rcases List.mem_append.mp ha with h | h
    · exact haP (List.mem_append_left _ h)
    · rcases List.mem_cons.mp h with h' | h'
      · exact haP (by rw [h']; simp)
      · exact haQ (List.mem_append_left _ (List.mem_reverse.mp h'))
  -- The cycle has at least three edges because `b ≠ c` forces `s` or `u` to be nonempty.
  have hcore_len : 2 ≤ core.length := by
    rw [hcore]
    simp only [List.length_append, List.length_cons, List.length_reverse]
    by_contra hlt
    have hs0 : s = [] := List.eq_nil_of_length_eq_zero (by omega)
    have hu0 : u = [] := List.eq_nil_of_length_eq_zero (by omega)
    subst hs0
    subst hu0
    simp only [List.nil_append, List.head?_cons, Option.some.injEq] at hPb hQc
    exact hbc (hPb.symm.trans hQc)
  refine ⟨core.length + 1, a :: core ++ [a], ⟨by omega, by simp, ?_, ?_, ?_⟩, rfl⟩
  · rw [List.isChain_append]
    refine ⟨?_, List.isChain_singleton _, ?_⟩
    · cases hc : core with
      | nil => rw [hc] at hcore_head; simp at hcore_head
      | cons y core' =>
        rw [hc] at hcore_head hcore_chain
        simp only [List.head?_cons, Option.some.injEq] at hcore_head
        subst hcore_head
        exact List.isChain_cons_cons.mpr ⟨hab, hcore_chain⟩
    · intro x hx y hy
      simp only [List.head?_cons, Option.mem_def, Option.some.injEq] at hy
      subst hy
      have hx' : (a :: core).getLast? = some c := by
        cases hc : core with
        | nil => rw [hc] at hcore_head; simp at hcore_head
        | cons y core' =>
          rw [hc] at hcore_last
          rw [List.getLast?_cons_cons]
          exact hcore_last
      rw [hx'] at hx
      simp only [Option.mem_def, Option.some.injEq] at hx
      subst hx
      rwa [Sym2.eq_swap]
  · rw [List.dropLast_concat]
    exact List.nodup_cons.mpr ⟨ha_core, hcore_nodup⟩
  · simp

/-- Proof step "閉路が無いので … 路は一意である": in a graph without cycles, two paths with
the same first vertex and the same last vertex are the same vertex list.  Where the two
paths first separate is the branch point of `branch_rejoin_cycle`. -/
theorem acyclic_vertexPath_unique_necSuf {V : Type*} [DecidableEq V] (edges : Finset (Sym2 V))
    (hacyclic : ∀ u : V,
      ¬ ∃ (m : ℕ) (vertices : List (V)),
        VertexSimpleCycleList edges m vertices ∧ vertices.head? = some u) :
    ∀ (P Q : List (V)),
      P.IsChain (fun x y => s(x, y) ∈ edges) → P.Nodup →
      Q.IsChain (fun x y => s(x, y) ∈ edges) → Q.Nodup →
      P.head? = Q.head? → P.getLast? = Q.getLast? → P = Q := by
  intro P
  induction P with
  | nil =>
    intro Q _ _ _ _ hhead _
    cases Q with
    | nil => rfl
    | cons y Q' => simp at hhead
  | cons x P1 ih =>
    intro Q hPchain hPnodup hQchain hQnodup hhead hlast
    cases Q with
    | nil => simp at hhead
    | cons y Q1 =>
      simp only [List.head?_cons, Option.some.injEq] at hhead
      subst hhead
      have hxP1 : x ∉ P1 := (List.nodup_cons.mp hPnodup).1
      have hxQ1 : x ∉ Q1 := (List.nodup_cons.mp hQnodup).1
      cases P1 with
      | nil =>
        cases Q1 with
        | nil => rfl
        | cons c Q2 =>
          exfalso
          rw [List.getLast?_singleton, List.getLast?_cons_cons] at hlast
          exact hxQ1 (List.mem_of_getLast? hlast.symm)
      | cons b P2 =>
        cases Q1 with
        | nil =>
          exfalso
          rw [List.getLast?_singleton, List.getLast?_cons_cons] at hlast
          exact hxP1 (List.mem_of_getLast? hlast)
        | cons c Q2 =>
          rw [List.isChain_cons_cons] at hPchain hQchain
          rw [List.getLast?_cons_cons, List.getLast?_cons_cons] at hlast
          by_cases hbc : b = c
          · subst hbc
            rw [ih (b :: Q2) hPchain.2 (List.nodup_cons.mp hPnodup).2 hQchain.2
              (List.nodup_cons.mp hQnodup).2 rfl hlast]
          · exfalso
            -- The two paths separate at `x` and meet again at their common last vertex.
            obtain ⟨z, hz⟩ : ∃ z, (b :: P2).getLast? = some z := by
              cases h : (b :: P2).getLast? with
              | none => simp at h
              | some z => exact ⟨z, rfl⟩
            have hmeet : ∃ z ∈ b :: P2, z ∈ c :: Q2 :=
              ⟨z, List.mem_of_getLast? hz, List.mem_of_getLast? (hlast ▸ hz)⟩
            exact hacyclic x (branch_rejoin_cycle_necSuf edges x b c (b :: P2) (c :: Q2) rfl rfl hbc
              hPchain.1 hQchain.1 hPchain.2 hQchain.2 (List.nodup_cons.mp hPnodup).2
              (List.nodup_cons.mp hQnodup).2 hxP1 hxQ1 hmeet)

/-- The edge count with the hypotheses the concrete proof actually uses.  `noLoops` is needed:
the two ends `x`, `y` of an edge must differ in the surjectivity step.  The vertex type needs
decidable equality (removing the base point) and finiteness (counting); `hpath` replaces
connectedness, which the concrete proof uses only for paths to the base point `o`, and
`hacyclic` is the absence of cycles. -/
theorem finiteTreeEdgeData_edge_count {V : Type*} [Fintype V] [DecidableEq V]
    (edges : Finset (Sym2 V)) (noLoops : ∀ v : V, s(v, v) ∉ edges) (o : V)
    (hpath : ∀ v : V, ∃ L : List V,
      L.IsChain (fun x y => s(x, y) ∈ edges) ∧ L.Nodup ∧
        L.head? = some v ∧ L.getLast? = some o)
    (hacyclic : ∀ u : V,
      ¬ ∃ (m : ℕ) (vertices : List V),
        VertexSimpleCycleList edges m vertices ∧ vertices.head? = some u) :
    edges.card + 1 = Fintype.card V := by
  choose path hpchain hpnodup hphead hplast using hpath
  -- The path to `o` is unique (no cycle).
  have huniq : ∀ (v : V) (L : List V),
      L.IsChain (fun x y => s(x, y) ∈ edges) → L.Nodup →
        L.head? = some v → L.getLast? = some o → L = path v := by
    intro v L hchain hnodup hv ho
    exact acyclic_vertexPath_unique_necSuf edges hacyclic L (path v) hchain hnodup (hpchain v) (hpnodup v)
      (hv.trans (hphead v).symm) (ho.trans (hplast v).symm)
  -- `o` lies on every path to `o`.
  have ho_mem : ∀ v, o ∈ path v := fun v => List.mem_of_getLast? (hplast v)
  -- For `v ≠ o`, the path starts with an edge `{v, w}`.
  have hshape : ∀ v, v ≠ o → ∃ w rest, path v = v :: w :: rest := by
    intro v hv
    have hhead := hphead v
    cases hp : path v with
    | nil => rw [hp] at hhead; simp at hhead
    | cons x rest0 =>
      rw [hp] at hhead
      simp only [List.head?_cons, Option.some.injEq] at hhead
      subst hhead
      cases rest0 with
      | nil =>
        have hlast := hplast x
        rw [hp, List.getLast?_singleton, Option.some.injEq] at hlast
        exact absurd hlast hv
      | cons w rest => exact ⟨w, rest, rfl⟩
  -- The first edge of the path from `v` to `o`.
  let firstEdge : V → Sym2 (V) := fun v => s(v, (path v).getD 1 v)
  have hfirst : ∀ v w rest, path v = v :: w :: rest → firstEdge v = s(v, w) := by
    intro v w rest hp
    simp only [firstEdge, hp, List.getD_cons_succ, List.getD_cons_zero]
  have hmaps : ∀ v ∈ ({o}ᶜ : Finset V), firstEdge v ∈ edges := by
    intro v hv
    obtain ⟨w, rest, hp⟩ := hshape v (by simpa using hv)
    rw [hfirst v w rest hp]
    have hchain := hpchain v
    rw [hp, List.isChain_cons_cons] at hchain
    exact hchain.1
  -- Injective: two vertices with the same first edge would each go to `o` through the
  -- other, so the unique path would go in both directions along that edge.
  have hinj : ∀ v ∈ ({o}ᶜ : Finset V), ∀ v' ∈ ({o}ᶜ : Finset V),
      firstEdge v = firstEdge v' → v = v' := by
    intro v hv v' hv' heq
    obtain ⟨w, rest, hp⟩ := hshape v (by simpa using hv)
    obtain ⟨w', rest', hp'⟩ := hshape v' (by simpa using hv')
    rw [hfirst v w rest hp, hfirst v' w' rest' hp', Sym2.eq_iff] at heq
    rcases heq with ⟨hvv, _⟩ | ⟨hvw', hwv'⟩
    · exact hvv
    · exfalso
      subst hvw'
      subst hwv'
      -- The rest of the path from `v` is a path from `w` to `o`, hence the path from `w`,
      -- which goes back to `v`.
      have hchain := hpchain v
      have hnodup := hpnodup v
      rw [hp, List.isChain_cons_cons] at hchain
      rw [hp] at hnodup
      have hlast : (w :: rest).getLast? = some o := by
        have h := hplast v
        rwa [hp, List.getLast?_cons_cons] at h
      have hsame := huniq w (w :: rest) hchain.2 (List.nodup_cons.mp hnodup).2 rfl hlast
      rw [hp'] at hsame
      have hvrest : v ∈ w :: rest := by rw [hsame]; simp
      exact (List.nodup_cons.mp hnodup).1 hvrest
  -- Surjective: for an edge `{x, y}`, whichever of the two ends does not lie on the other's
  -- path starts its own path with the edge.
  have hsurj : ∀ e ∈ edges, ∃ v ∈ ({o}ᶜ : Finset V), firstEdge v = e := by
    intro e he
    induction e using Sym2.inductionOn with
    | _ x y =>
    have hxy : x ≠ y := by
      rintro rfl
      exact noLoops x he
    -- If the path from `x` avoids `y`, prepending `y` gives the path from `y`.
    have hprepend : ∀ a b, s(a, b) ∈ edges → b ∉ path a →
        ∃ v ∈ ({o}ᶜ : Finset V), firstEdge v = s(a, b) := by
      intro a b hab hb
      have hshape_a : ∃ rest, path a = a :: rest := by
        have hhead := hphead a
        cases hp : path a with
        | nil => rw [hp] at hhead; simp at hhead
        | cons z rest =>
          rw [hp] at hhead
          simp only [List.head?_cons, Option.some.injEq] at hhead
          exact ⟨rest, by rw [hhead]⟩
      obtain ⟨rest, hpa⟩ := hshape_a
      have hchain : (b :: path a).IsChain (fun x y => s(x, y) ∈ edges) := by
        rw [hpa, List.isChain_cons_cons]
        refine ⟨by rwa [Sym2.eq_swap], ?_⟩
        rw [← hpa]
        exact hpchain a
      have hnodup : (b :: path a).Nodup := List.nodup_cons.mpr ⟨hb, hpnodup a⟩
      have hlast : (b :: path a).getLast? = some o := by
        rw [hpa, List.getLast?_cons_cons, ← hpa]
        exact hplast a
      have hsame := huniq b (b :: path a) hchain hnodup rfl hlast
      have hbo : b ≠ o := fun hbo => hb (hbo ▸ ho_mem a)
      refine ⟨b, by simpa using hbo, ?_⟩
      rw [hfirst b a rest (by rw [← hsame, hpa]), Sym2.eq_swap]
    by_cases hy : y ∈ path x
    · -- The part of the path from `x` after `y` is the path from `y`; it avoids `x`.
      obtain ⟨s₁, t, hst⟩ := List.append_of_mem hy
      have hchain : (y :: t).IsChain (fun x y => s(x, y) ∈ edges) := by
        have h := hpchain x
        rw [hst] at h
        exact h.right_of_append
      have hnodup : (y :: t).Nodup := by
        have h := hpnodup x
        rw [hst] at h
        exact h.of_append_right
      have hlast : (y :: t).getLast? = some o := by
        have h := hplast x
        rwa [hst, List.getLast?_append_of_ne_nil _ (List.cons_ne_nil _ _)] at h
      have hsame := huniq y (y :: t) hchain hnodup rfl hlast
      have hx : x ∉ path y := by
        rw [← hsame]
        intro hxyt
        have hhead := hphead x
        rw [hst] at hhead
        cases s₁ with
        | nil =>
          simp only [List.nil_append, List.head?_cons, Option.some.injEq] at hhead
          exact hxy hhead.symm
        | cons z s₂ =>
          simp only [List.cons_append, List.head?_cons, Option.some.injEq] at hhead
          subst hhead
          have h := hpnodup z
          rw [hst] at h
          exact List.disjoint_of_nodup_append h (List.mem_cons_self) hxyt
      obtain ⟨v, hv, hfv⟩ := hprepend y x (by rwa [Sym2.eq_swap]) hx
      exact ⟨v, hv, by rw [hfv, Sym2.eq_swap]⟩
    · exact hprepend x y he hy
  -- The bijection `V \ {o} → E`.
  have hbij : ({o}ᶜ : Finset V).card = edges.card :=
    Finset.card_bij (fun v _ => firstEdge v) hmaps hinj (fun e he => by
      obtain ⟨v, hv, hfv⟩ := hsurj e he
      exact ⟨v, hv, hfv⟩)
  calc edges.card + 1
      = ({o}ᶜ : Finset V).card + 1 := by rw [hbij]
    _ = Fintype.card V := by
      rw [Finset.card_compl, Finset.card_singleton]
      have hpos : 0 < Fintype.card V := Fintype.card_pos_iff.mpr ⟨o⟩
      omega

end Ising2DLambda.NecSuf.Tools
