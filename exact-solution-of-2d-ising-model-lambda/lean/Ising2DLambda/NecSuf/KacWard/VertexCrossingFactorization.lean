/-
「頂点ごとの横断数は水平直進数と垂直直進数の積である」
（`claim_vertex_crossing_number_factorization`）の必要十分版。

具体版 `Ising2DLambda.KacWard.vertex_crossing_number_factorization` と同じ手順
（直積 `H × V` の元の二添字を小さい順に並べる写像が、値の異なる順序なし対への全単射であること）を、
次の仮定だけで行う。
- 添字は線形順序を持つ有限集合 `s` の元であればよい。順序は二添字を小さい順に並べるのに要る。
- 「頂点 `v` で直進する」ことは任意の述語 `active` でよい。格子・閉歩道・頂点の構造は使わない。
- 軸は二値 `Bool`。値の異なる二添字の一方が `false`、他方が `true` であることに要る
  （軸が三値以上だと、値の異なる対は二つのファイバーの直積に収まらない）。
住処は有限集合の数え上げ（ℕ）であり、ℝ / ℂ は現れない。
-/
import Mathlib.Data.Finset.Prod
import Mathlib.Data.Finset.Card

namespace Ising2DLambda.NecSuf.KacWard

/-- 有限全順序集合の元を二値に分けると、値の異なる順序なし対の個数は
二つのファイバーの個数の積になる。 -/
theorem opposite_bool_unordered_pairs_card_necSuf {ι : Type} [LinearOrder ι]
    (s : Finset ι) (active : ι → Prop) [DecidablePred active] (axis : ι → Bool) :
    ((s ×ˢ s).filter fun p => p.1 < p.2 ∧ active p.1 ∧ active p.2 ∧ axis p.1 ≠ axis p.2).card
      = (s.filter fun k => active k ∧ axis k = false).card
        * (s.filter fun k => active k ∧ axis k = true).card := by
  let D := (s ×ˢ s).filter fun p => p.1 < p.2 ∧ active p.1 ∧ active p.2 ∧ axis p.1 ≠ axis p.2
  let H := s.filter fun k => active k ∧ axis k = false
  let V := s.filter fun k => active k ∧ axis k = true
  change D.card = H.card * V.card
  rw [← Finset.card_product]
  symm
  -- 直積 `H × V` の元の二添字を小さい順に並べる写像
  refine Finset.card_bij
    (fun p _ => if p.1 < p.2 then p else (p.2, p.1)) ?_ ?_ ?_
  · -- 像は値の異なる順序なし対である
    intro p hp
    simp only [H, V, Finset.mem_product, Finset.mem_filter] at hp
    obtain ⟨⟨hs₁, hv₁, ha₁⟩, ⟨hs₂, hv₂, ha₂⟩⟩ := hp
    by_cases hlt : p.1 < p.2
    · simp only [if_pos hlt, D, Finset.mem_filter, Finset.mem_product]
      exact ⟨⟨hs₁, hs₂⟩, hlt, hv₁, hv₂, by simp [ha₁, ha₂]⟩
    · have hne : p.1 ≠ p.2 := by
        intro heq
        have := congrArg axis heq
        simp [ha₁, ha₂] at this
      have hrev : p.2 < p.1 := lt_of_le_of_ne (not_lt.mp hlt) (Ne.symm hne)
      simp only [if_neg hlt, D, Finset.mem_filter, Finset.mem_product]
      exact ⟨⟨hs₂, hs₁⟩, hrev, hv₂, hv₁, by simp [ha₁, ha₂]⟩
  · -- 単射: 並べた対の第一成分の軸から、元の順を読み戻せる
    intro p hp q hq heq
    simp only [H, V, Finset.mem_product, Finset.mem_filter] at hp hq
    have hpaxis := hp.1.2.2
    have hqaxis := hq.1.2.2
    by_cases hporder : p.1 < p.2 <;> by_cases hqorder : q.1 < q.2
    · simpa [hporder, hqorder] using heq
    · simp only [if_pos hporder, if_neg hqorder] at heq
      have hfirst := congrArg (fun x : ι × ι => axis x.1) heq
      simp [hpaxis, hq.2.2.2] at hfirst
    · simp only [if_neg hporder, if_pos hqorder] at heq
      have hfirst := congrArg (fun x : ι × ι => axis x.1) heq
      simp [hp.2.2.2, hqaxis] at hfirst
    · have hswap : (p.2, p.1) = (q.2, q.1) := by
        simpa [hporder, hqorder] using heq
      exact Prod.ext (congrArg Prod.snd hswap) (congrArg Prod.fst hswap)
  · -- 全射: 値の異なる順序なし対から、軸 `false` の添字と軸 `true` の添字をこの順に取る
    intro q hq
    simp only [D, Finset.mem_filter, Finset.mem_product] at hq
    obtain ⟨⟨hs₁, hs₂⟩, horder, hv₁, hv₂, haxis⟩ := hq
    by_cases ha : axis q.1 = false
    · have hb : axis q.2 = true := by
        cases hbool : axis q.2 <;> simp_all
      refine ⟨q, ?_, ?_⟩
      · simp only [H, V, Finset.mem_product, Finset.mem_filter]
        exact ⟨⟨hs₁, hv₁, ha⟩, ⟨hs₂, hv₂, hb⟩⟩
      · simp [horder]
    · have ha' : axis q.1 = true := by
        cases hbool : axis q.1 <;> simp_all
      have hb : axis q.2 = false := by
        cases hbool : axis q.2 <;> simp_all
      refine ⟨(q.2, q.1), ?_, ?_⟩
      · simp only [H, V, Finset.mem_product, Finset.mem_filter]
        exact ⟨⟨hs₂, hv₂, hb⟩, ⟨hs₁, hv₁, ha'⟩⟩
      · simp [not_lt.mpr (le_of_lt horder)]

end Ising2DLambda.NecSuf.KacWard
