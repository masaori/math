/-
「歩道沿いの内側帯は空でなく辺連結である」の必要十分版。

格子から切り離すと、必要なのは有限個の非空な連結集合が順に交わることだけである。
各集合内の道と、隣り合う集合の共通元を順につなぐ。
-/
import Mathlib

namespace Ising2DLambda.NecSuf.KacWard

/-- Adjacency obtained from the two coordinate directions. -/
def cellEdgeAdjacent {α : Type*}
    (alongFirst alongSecond : α → α → Prop) (p q : α) : Prop :=
  alongFirst p q ∨ alongSecond p q

/-- 関係 `adj` の辺だけを使って集合 `S` の中で二点を結べること。 -/
def ConnectedBy {α : Type*} (adj : α → α → Prop) (S : Set α) : Prop :=
  ∀ ⦃x⦄, x ∈ S → ∀ ⦃y⦄, y ∈ S →
    Relation.ReflTransGen (fun a b => a ∈ S ∧ b ∈ S ∧ adj a b) x y

/-- 有限個の訪問点に接する、指定された側のセルの集合。 -/
def walkSideBand {ι α : Type*} (visits : Finset ι)
    (interior : Set α) (touches : ι → α → Prop) : Set α :=
  {x | x ∈ interior ∧ ∃ i ∈ visits, touches i x}

/-- 有限鎖をなす非空な連結集合の合併は非空で連結である。 -/
theorem finite_chain_union_connected_necSuf
    {α : Type*} (adj : α → α → Prop)
    (hAdjSymm : ∀ ⦃a b⦄, adj a b → adj b a)
    (n : ℕ) (A : ℕ → Set α) (hn : 0 < n)
    (hnonempty : ∀ k < n, (A k).Nonempty)
    (hconnected : ∀ k < n, ConnectedBy adj (A k))
    (hoverlap : ∀ k, k + 1 < n → ∃ z, z ∈ A k ∧ z ∈ A (k + 1)) :
    let band : Set α := {x | ∃ k < n, x ∈ A k}
    band.Nonempty ∧ ConnectedBy adj band := by
  let band : Set α := {x | ∃ k < n, x ∈ A k}
  have hsubset (k : ℕ) (hk : k < n) : A k ⊆ band := by
    intro x hx
    exact ⟨k, hk, hx⟩
  obtain ⟨base, hbase⟩ := hnonempty 0 hn
  have hbaseBand : base ∈ band := hsubset 0 hn hbase
  have htoBase : ∀ k < n, ∀ ⦃x⦄, x ∈ A k →
      Relation.ReflTransGen
        (fun a b => a ∈ band ∧ b ∈ band ∧ adj a b) x base := by
    intro k
    induction k with
    | zero =>
        intro hk x hx
        exact (Relation.ReflTransGen.mono
          (r := fun a b => a ∈ A 0 ∧ b ∈ A 0 ∧ adj a b)
          (fun (a b : α) h =>
            ⟨hsubset 0 hk h.1, hsubset 0 hk h.2.1, h.2.2⟩) x base)
          (hconnected 0 hk hx hbase)
    | succ k ih =>
        intro hk x hx
        obtain ⟨z, hzPrev, hzNext⟩ := hoverlap k hk
        have hlift :
            (fun a b => a ∈ A (k + 1) ∧ b ∈ A (k + 1) ∧ adj a b) ≤
              (fun a b => a ∈ band ∧ b ∈ band ∧ adj a b) := by
          intro a b h
          exact ⟨hsubset (k + 1) hk h.1, hsubset (k + 1) hk h.2.1, h.2.2⟩
        have hxz := (Relation.ReflTransGen.mono
          (r := fun a b => a ∈ A (k + 1) ∧ b ∈ A (k + 1) ∧ adj a b)
          hlift x z)
          (hconnected (k + 1) hk hx hzNext)
        exact hxz.trans (ih (Nat.lt_of_succ_lt hk) hzPrev)
  refine ⟨⟨base, hbaseBand⟩, ?_⟩
  intro x hx y hy
  obtain ⟨i, hi, hxi⟩ := hx
  obtain ⟨j, hj, hyj⟩ := hy
  have hxb := htoBase i hi hxi
  have hyb := htoBase j hj hyj
  let step := fun a b => a ∈ band ∧ b ∈ band ∧ adj a b
  have hybSwap : Relation.ReflTransGen (Function.swap step) base y :=
    (Relation.ReflTransGen.swap (r := step) base y) hyb
  have hstepSwap : Function.swap step ≤ step := by
    intro a b hab
    exact ⟨hab.2.1, hab.1, hAdjSymm hab.2.2⟩
  have hby : Relation.ReflTransGen step base y :=
    (Relation.ReflTransGen.mono (r := Function.swap step) hstepSwap base y) hybSwap
  exact hxb.trans hby

/-- 巡回順に隣接する四元のうち、奇偶が弧をなすとき、奇の元の集合は空でなく連結である
（本文の「各 `A_j` は空でなく、弧に沿って結ばれる」の段）。 -/
theorem four_cycle_parity_arc_nonempty_connected_necSuf
    {α : Type*} (adj : α → α → Prop)
    (hAdjSymm : ∀ ⦃a b⦄, adj a b → adj b a)
    (par : α → ℕ) (a b c d : α)
    (hab : adj a b) (hbc : adj b c) (hcd : adj c d) (hda : adj d a)
    (harc : (par a % 2 + par b % 2) % 2 + (par b % 2 + par c % 2) % 2 +
        (par c % 2 + par d % 2) % 2 + (par d % 2 + par a % 2) % 2 = 2 ∧
      0 < par a % 2 + par b % 2 + par c % 2 + par d % 2 ∧
      par a % 2 + par b % 2 + par c % 2 + par d % 2 < 4) :
    let S : Set α := {x | (x = a ∨ x = b ∨ x = c ∨ x = d) ∧ par x % 2 = 1}
    S.Nonempty ∧ ConnectedBy adj S := by
  intro S
  have hle (x : α) : par x % 2 ≤ 1 := Nat.le_of_lt_succ (Nat.mod_lt _ (by omega))
  have ha := hle a
  have hb := hle b
  have hc := hle c
  have hd := hle d
  have memA : par a % 2 = 1 → a ∈ S := fun h => ⟨Or.inl rfl, h⟩
  have memB : par b % 2 = 1 → b ∈ S := fun h => ⟨Or.inr (Or.inl rfl), h⟩
  have memC : par c % 2 = 1 → c ∈ S := fun h => ⟨Or.inr (Or.inr (Or.inl rfl)), h⟩
  have memD : par d % 2 = 1 → d ∈ S := fun h => ⟨Or.inr (Or.inr (Or.inr rfl)), h⟩
  refine ⟨?_, ?_⟩
  · by_cases h0 : par a % 2 = 1
    · exact ⟨a, memA h0⟩
    by_cases h1 : par b % 2 = 1
    · exact ⟨b, memB h1⟩
    by_cases h2 : par c % 2 = 1
    · exact ⟨c, memC h2⟩
    exact ⟨d, memD (by omega)⟩
  -- 弧が二つの対角の元を含むなら、その間の元も含む。
  have hac : par a % 2 = 1 → par c % 2 = 1 → par b % 2 = 1 ∨ par d % 2 = 1 := by
    intro h0 h2
    omega
  have hbd : par b % 2 = 1 → par d % 2 = 1 → par a % 2 = 1 ∨ par c % 2 = 1 := by
    intro h1 h3
    omega
  let step := fun x y => x ∈ S ∧ y ∈ S ∧ adj x y
  have hstep : ∀ x y, x ∈ S → y ∈ S → adj x y → Relation.ReflTransGen step x y :=
    fun x y hx hy h => Relation.ReflTransGen.single ⟨hx, hy, h⟩
  have hstep' : ∀ x y, x ∈ S → y ∈ S → adj y x → Relation.ReflTransGen step x y :=
    fun x y hx hy h => hstep x y hx hy (hAdjSymm h)
  intro x hx y hy
  rcases hx with ⟨hxe | hxe | hxe | hxe, hxp⟩ <;>
    rcases hy with ⟨hye | hye | hye | hye, hyp⟩ <;>
    rw [hxe] at hxp <;> rw [hye] at hyp <;> rw [hxe, hye]
  all_goals
    first
    | exact Relation.ReflTransGen.refl
    | exact hstep _ _ (memA hxp) (memB hyp) hab
    | exact hstep' _ _ (memB hxp) (memA hyp) hab
    | exact hstep _ _ (memB hxp) (memC hyp) hbc
    | exact hstep' _ _ (memC hxp) (memB hyp) hbc
    | exact hstep _ _ (memC hxp) (memD hyp) hcd
    | exact hstep' _ _ (memD hxp) (memC hyp) hcd
    | exact hstep _ _ (memD hxp) (memA hyp) hda
    | exact hstep' _ _ (memA hxp) (memD hyp) hda
    | (rcases hac hxp hyp with hm | hm
       · exact (hstep _ _ (memA hxp) (memB hm) hab).trans (hstep _ _ (memB hm) (memC hyp) hbc)
       · exact (hstep' _ _ (memA hxp) (memD hm) hda).trans (hstep' _ _ (memD hm) (memC hyp) hcd))
    | (rcases hbd hxp hyp with hm | hm
       · exact (hstep' _ _ (memB hxp) (memA hm) hab).trans (hstep' _ _ (memA hm) (memD hyp) hda)
       · exact (hstep _ _ (memB hxp) (memC hm) hbc).trans (hstep _ _ (memC hm) (memD hyp) hcd))
    | (rcases hac hyp hxp with hm | hm
       · exact (hstep' _ _ (memC hxp) (memB hm) hbc).trans (hstep' _ _ (memB hm) (memA hyp) hab)
       · exact (hstep _ _ (memC hxp) (memD hm) hcd).trans (hstep _ _ (memD hm) (memA hyp) hda))
    | (rcases hbd hyp hxp with hm | hm
       · exact (hstep _ _ (memD hxp) (memA hm) hda).trans (hstep _ _ (memA hm) (memB hyp) hab)
       · exact (hstep' _ _ (memD hxp) (memC hm) hcd).trans (hstep' _ _ (memC hm) (memB hyp) hbc))

/-- 「歩道沿いの内側帯は空でなく辺連結である」の必要十分版。本文の証明の段をそのまま辿る。

仮定の分類:
* `hAdjSymm`・`hadj`: 辺隣接の定義と、各頂点に接する四セルが巡回順に辺隣接であること（具体の対象の基本的な性質）。
* `harc`: 各頂点に接する四セルの交差数の奇偶が弧をなすこと（本文が引用する「頂点を囲む四セルは奇偶の弧をなす」の結論）。
* `hbridge`: 歩の単位辺を共有する二セル `d`・`e` が両端点の四セルに含まれること（具体の対象の基本的な性質）、
  その通過回数 `t` が 1 以上であること（通過回数の定義）・1 以下であること（引用する主張）、二セルの交差数の和の奇偶が
  `t` の奇偶に等しいこと（引用する「隣り合うセルの交差数の差」）。
各 `A_j` が空でなく連結であること、`t = 1` から内側の橋 `D_j ∈ A_j ∩ A_{j+1}` を取ること、有限鎖の合成は中で示す。 -/
theorem walkSideBand_nonempty_connected_necSuf
    {α : Type*} (adj : α → α → Prop)
    (hAdjSymm : ∀ ⦃a b⦄, adj a b → adj b a)
    (par : α → ℕ) (n : ℕ) (hn : 0 < n)
    (c0 c1 c2 c3 : ℕ → α)
    (hadj : ∀ k < n, adj (c0 k) (c1 k) ∧ adj (c1 k) (c2 k) ∧
      adj (c2 k) (c3 k) ∧ adj (c3 k) (c0 k))
    (harc : ∀ k < n,
      (par (c0 k) % 2 + par (c1 k) % 2) % 2 + (par (c1 k) % 2 + par (c2 k) % 2) % 2 +
        (par (c2 k) % 2 + par (c3 k) % 2) % 2 + (par (c3 k) % 2 + par (c0 k) % 2) % 2 = 2 ∧
      0 < par (c0 k) % 2 + par (c1 k) % 2 + par (c2 k) % 2 + par (c3 k) % 2 ∧
      par (c0 k) % 2 + par (c1 k) % 2 + par (c2 k) % 2 + par (c3 k) % 2 < 4)
    (hbridge : ∀ k, k + 1 < n → ∃ d e : α, ∃ t : ℕ,
      (d = c0 k ∨ d = c1 k ∨ d = c2 k ∨ d = c3 k) ∧
      (d = c0 (k + 1) ∨ d = c1 (k + 1) ∨ d = c2 (k + 1) ∨ d = c3 (k + 1)) ∧
      (e = c0 k ∨ e = c1 k ∨ e = c2 k ∨ e = c3 k) ∧
      (e = c0 (k + 1) ∨ e = c1 (k + 1) ∨ e = c2 (k + 1) ∨ e = c3 (k + 1)) ∧
      1 ≤ t ∧ t ≤ 1 ∧ (par d + par e) % 2 = t % 2) :
    let A : ℕ → Set α := fun k =>
      {x | (x = c0 k ∨ x = c1 k ∨ x = c2 k ∨ x = c3 k) ∧ par x % 2 = 1}
    let band : Set α := {x | ∃ k < n, x ∈ A k}
    band.Nonempty ∧ ConnectedBy adj band := by
  intro A band
  have hlocal : ∀ k < n, (A k).Nonempty ∧ ConnectedBy adj (A k) := by
    intro k hk
    obtain ⟨h01, h12, h23, h30⟩ := hadj k hk
    exact four_cycle_parity_arc_nonempty_connected_necSuf adj hAdjSymm par
      (c0 k) (c1 k) (c2 k) (c3 k) h01 h12 h23 h30 (harc k hk)
  have hoverlap : ∀ k, k + 1 < n → ∃ z, z ∈ A k ∧ z ∈ A (k + 1) := by
    intro k hk
    obtain ⟨d, e, t, hdk, hdk1, hek, hek1, ht1, ht2, hpar⟩ := hbridge k hk
    -- 通過回数は 1 なので、二セルの交差数の和は奇数で、ちょうど一方が内側である。
    have ht : t = 1 := by omega
    rw [ht] at hpar
    by_cases hd : par d % 2 = 1
    · exact ⟨d, ⟨hdk, hd⟩, ⟨hdk1, hd⟩⟩
    · have he : par e % 2 = 1 := by omega
      exact ⟨e, ⟨hek, he⟩, ⟨hek1, he⟩⟩
  exact finite_chain_union_connected_necSuf adj hAdjSymm n A hn
    (fun k hk => (hlocal k hk).1) (fun k hk => (hlocal k hk).2) hoverlap

end Ising2DLambda.NecSuf.KacWard
