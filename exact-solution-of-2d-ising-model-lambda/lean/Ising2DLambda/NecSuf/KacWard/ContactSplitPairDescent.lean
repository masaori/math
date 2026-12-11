/-
「接触点で分けた二本の閉歩道の接触対の個数の和は元より真に小さい」
（`claim_contact_split_pair_descent`）の必要十分版。

辺と閉歩道から切り離し、本文の段をそのまま運ぶ。元の添字の線形順序集合 `ι` 上の通過の頂点 `tgt`、
添字の読み替え `text` で書いた区間 `A = {r | text k < text r ≤ text l}` とその補集合 `B`、
二本の子の添字から元の添字への単射 `idxA`・`idxB`（像がそれぞれ `A`・`B`）を置く。
子の接触対を `S_A`・`S_B` へ 1 対 1 に送る段（`pair_count_reindex_necSuf`）、排他的な二述語による三分割
（`three_way_filter_card_necSuf`）、選んだ接触対 `(k, l)` が残りに属する段を示す。
-/
import Ising2DLambda.NecSuf.KacWard.SmoothingSplitCrossingPartition
import Mathlib.Data.Fintype.Prod

namespace Ising2DLambda.NecSuf.KacWard

/-- 排他的な二述語の三分割で、どちらも満たさない証人があれば、
二つの filter の個数の和は全体より真に小さい。 -/
theorem exclusive_split_witness_descent_necSuf {α : Type} (S : Finset α)
    (p q : α → Prop) [DecidablePred p] [DecidablePred q]
    (hpq : ∀ a ∈ S, ¬(p a ∧ q a))
    (w : α) (hw : w ∈ S) (hwp : ¬ p w) (hwq : ¬ q w) :
    (S.filter p).card + (S.filter q).card < S.card := by
  -- 人手証明の「三分割の個数の和」と「混合部分に (k,l) が属するので 1 以上」を結ぶ。
  have hsplit := three_way_filter_card_necSuf S p q hpq
  have hwMixed : w ∈ S.filter (fun a => ¬ p a ∧ ¬ q a) :=
    Finset.mem_filter.mpr ⟨hw, hwp, hwq⟩
  have hpos : 0 < (S.filter fun a => ¬ p a ∧ ¬ q a).card :=
    Finset.card_pos.mpr ⟨w, hwMixed⟩
  omega

/-- 子の位置から元の添字への単射 `idx` の像が `P` なら、子の接触対の個数は、元の接触対のうち両方の添字が
`P` に属するものの個数に等しい。位置の対を小さい添字から並べ直して送る。 -/
theorem pair_count_reindex_necSuf {ι κ V : Type*} [Fintype ι] [LinearOrder ι]
    [Fintype κ] [LinearOrder κ] [DecidableEq V]
    (tgt : ι → V) (tgtδ : κ → V) (idx : κ → ι) (hidx : Function.Injective idx)
    (happ : ∀ j, tgtδ j = tgt (idx j)) (P : ι → Prop) [DecidablePred P]
    (hP : ∀ r, P r ↔ ∃ j, idx j = r) :
    ((Finset.univ ×ˢ Finset.univ).filter fun p : κ × κ =>
        p.1 < p.2 ∧ tgtδ p.1 = tgtδ p.2).card =
      (((Finset.univ ×ˢ Finset.univ).filter fun p : ι × ι =>
          p.1 < p.2 ∧ tgt p.1 = tgt p.2).filter fun p => P p.1 ∧ P p.2).card := by
  classical
  let ord : ι → ι → ι × ι := fun a b => if a < b then (a, b) else (b, a)
  refine Finset.card_bij (fun p _ => ord (idx p.1) (idx p.2)) ?_ ?_ ?_
  · -- 子の接触対は、両方の添字が `P` に属する元の接触対へ送られる。
    rintro ⟨i, j⟩ hp
    simp only [Finset.mem_filter, Finset.mem_product, Finset.mem_univ, true_and] at hp
    obtain ⟨hij, htgt⟩ := hp
    rw [happ, happ] at htgt
    have hne : idx i ≠ idx j := fun h => (ne_of_lt hij) (hidx h)
    have hPi : P (idx i) := (hP _).2 ⟨i, rfl⟩
    have hPj : P (idx j) := (hP _).2 ⟨j, rfl⟩
    simp only [ord]
    split_ifs with hlt
    · simp only [Finset.mem_filter, Finset.mem_product, Finset.mem_univ, true_and]
      exact ⟨⟨hlt, htgt⟩, hPi, hPj⟩
    · simp only [Finset.mem_filter, Finset.mem_product, Finset.mem_univ, true_and]
      exact ⟨⟨lt_of_le_of_ne (not_lt.mp hlt) (Ne.symm hne), htgt.symm⟩, hPj, hPi⟩
  · -- 送り方は単射である（位置の対は小さい方から並んでいる）。
    rintro ⟨i, j⟩ hp ⟨i', j'⟩ hp' heq
    simp only [Finset.mem_filter, Finset.mem_product, Finset.mem_univ, true_and] at hp hp'
    have hij := hp.1
    have hij' := hp'.1
    simp only [ord] at heq
    split_ifs at heq with h1 h2 h2
    · obtain ⟨ha, hb⟩ := Prod.mk.inj heq
      rw [hidx ha, hidx hb]
    · obtain ⟨ha, hb⟩ := Prod.mk.inj heq
      have hi := hidx ha
      have hj := hidx hb
      subst hi hj
      exact absurd (lt_trans hij hij') (lt_irrefl _)
    · obtain ⟨ha, hb⟩ := Prod.mk.inj heq
      have hi := hidx ha
      have hj := hidx hb
      subst hi hj
      exact absurd (lt_trans hij hij') (lt_irrefl _)
    · obtain ⟨ha, hb⟩ := Prod.mk.inj heq
      rw [hidx ha, hidx hb]
  · -- 送り方は全射である（両方の添字が `P` に属する元の接触対は、子の位置の対から来る）。
    rintro ⟨a, b⟩ hab
    simp only [Finset.mem_filter, Finset.mem_product, Finset.mem_univ, true_and] at hab
    obtain ⟨⟨hlt, htgt⟩, hPa, hPb⟩ := hab
    obtain ⟨i, rfl⟩ := (hP a).1 hPa
    obtain ⟨j, rfl⟩ := (hP b).1 hPb
    have hne : i ≠ j := fun h => (ne_of_lt hlt) (congrArg idx h)
    rcases lt_or_gt_of_ne hne with hij | hji
    · refine ⟨(i, j), ?_, ?_⟩
      · simp only [Finset.mem_filter, Finset.mem_product, Finset.mem_univ, true_and]
        exact ⟨hij, by rw [happ, happ]; exact htgt⟩
      · simp [ord, hlt]
    · refine ⟨(j, i), ?_, ?_⟩
      · simp only [Finset.mem_filter, Finset.mem_product, Finset.mem_univ, true_and]
        exact ⟨hji, by rw [happ, happ]; exact htgt.symm⟩
      · simp [ord, not_lt.mpr (le_of_lt hlt)]

/-- 接触点で分けた二本の子の接触対の個数の和は、元の接触対の個数より真に小さい。
子の接触対を `S_A`・`S_B` へ送り、`(k, l)` が `S_A` にも `S_B` にも属さない証人であることから三分割で結ぶ。 -/
theorem contact_split_pair_descent_necSuf {ι κA κB V : Type} [Fintype ι] [LinearOrder ι]
    [Fintype κA] [LinearOrder κA] [Fintype κB] [LinearOrder κB] [DecidableEq V]
    (tgt : ι → V) (text : ι → ℕ) (k l : ι) (hkl : k < l) (htext : text k < text l)
    (hcontact : tgt k = tgt l)
    (tgtA : κA → V) (idxA : κA → ι) (hidxA : Function.Injective idxA)
    (happA : ∀ j, tgtA j = tgt (idxA j))
    (hrangeA : ∀ r, (text k < text r ∧ text r ≤ text l) ↔ ∃ j, idxA j = r)
    (tgtB : κB → V) (idxB : κB → ι) (hidxB : Function.Injective idxB)
    (happB : ∀ j, tgtB j = tgt (idxB j))
    (hrangeB : ∀ r, ¬(text k < text r ∧ text r ≤ text l) ↔ ∃ j, idxB j = r) :
    ((Finset.univ ×ˢ Finset.univ).filter fun p : κA × κA =>
        p.1 < p.2 ∧ tgtA p.1 = tgtA p.2).card +
      ((Finset.univ ×ˢ Finset.univ).filter fun p : κB × κB =>
        p.1 < p.2 ∧ tgtB p.1 = tgtB p.2).card <
      ((Finset.univ ×ˢ Finset.univ).filter fun p : ι × ι =>
        p.1 < p.2 ∧ tgt p.1 = tgt p.2).card := by
  classical
  let A : ι → Prop := fun r => text k < text r ∧ text r ≤ text l
  rw [pair_count_reindex_necSuf tgt tgtA idxA hidxA happA A hrangeA,
    pair_count_reindex_necSuf tgt tgtB idxB hidxB happB (fun r => ¬ A r) hrangeB]
  -- `k ∉ A`（`text k < text k` は成り立たない）、`l ∈ A`（`text k < text l ≤ text l`）。
  have hkA : ¬ A k := fun h => lt_irrefl _ h.1
  have hlA : A l := ⟨htext, le_refl _⟩
  apply exclusive_split_witness_descent_necSuf _ _ _
    (fun p _ h => h.2.1 h.1.1) (k, l)
  · simp only [Finset.mem_filter, Finset.mem_product, Finset.mem_univ, true_and]
    exact ⟨hkl, hcontact⟩
  · exact fun h => hkA h.1
  · exact fun h => h.2 hlA

end Ising2DLambda.NecSuf.KacWard
