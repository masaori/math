/-
「平滑化で分けた二本の横断数の和は真に減る」の必要十分版。
閉歩道や格子は使わず、分割等式、平滑化更新式、選んだ横断が
二軸の直進通過を一つずつ含むことだけから自然数の狭義減少を得る。
-/
import Mathlib.Data.Fintype.Card

namespace Ising2DLambda.NecSuf.KacWard

/-- 横断する二つの通過が軸の異なる直進通過なら、どちらの軸の直進通過数も一以上である。
軸の値域について使うのは「相異なる二元があれば、どの元もそのどちらかに等しい」ことだけ
（軸が三つ以上あると、選んだ二通過のどちらの軸でもない軸の直進通過数は零になりうる）。 -/
theorem crossing_straightVisitCount_pos_necSuf {ι V α : Type} [Fintype ι]
    (vertex : ι → V) (straight : ι → Prop) (axis : ι → α)
    [DecidableEq V] [DecidablePred straight] [DecidableEq α]
    (htwo : ∀ x y z : α, x ≠ y → z = x ∨ z = y)
    (k l : ι) (hv : vertex k = vertex l) (hk : straight k) (hl : straight l)
    (haxis : axis k ≠ axis l) (a : α) :
    1 ≤ (Finset.univ.filter fun r =>
      vertex r = vertex k ∧ straight r ∧ axis r = a).card := by
  rcases htwo _ _ a haxis with ha | ha
  · exact Finset.card_pos.mpr ⟨k, Finset.mem_filter.mpr ⟨Finset.mem_univ _, rfl, hk, ha.symm⟩⟩
  · exact Finset.card_pos.mpr ⟨l, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hv.symm, hl, ha.symm⟩⟩

/-- 分割等式と更新式で、二本の横断数の和は元の横断数より小さくなる。
具体版と同じく、まず横断の頂点の二軸の直進通過数が一以上であること
（`crossing_straightVisitCount_pos_necSuf`）を得て、分割等式・更新式と合わせて自然数の順序で結ぶ。
`hpartition` は `claim_smoothing_split_crossing_partition` の結論、`hupdate` は
`claim_smoothing_crossing_number_update` の結論で、どちらも他の主張から受ける。
`htwo`・`hv`・`hk`・`hl`・`haxis` は二軸の直進通過数が一以上であることを得るのに要る
（選んだ二通過が同じ頂点の軸の異なる直進通過でなければ、一方の軸の直進通過数は零になりうる）。 -/
theorem smoothing_split_crossing_descent_necSuf {ι V α : Type} [Fintype ι]
    (vertex : ι → V) (straight : ι → Prop) (axis : ι → α)
    [DecidableEq V] [DecidablePred straight] [DecidableEq α]
    (htwo : ∀ x y z : α, x ≠ y → z = x ∨ z = y)
    (k l : ι) (hv : vertex k = vertex l) (hk : straight k) (hl : straight l)
    (haxis : axis k ≠ axis l) (a₀ a₁ : α)
    (original smoothed split mutualCrossings : ℕ)
    (hpartition : split + mutualCrossings = smoothed)
    (hupdate : original + 1 = smoothed
      + (Finset.univ.filter fun r => vertex r = vertex k ∧ straight r ∧ axis r = a₀).card
      + (Finset.univ.filter fun r => vertex r = vertex k ∧ straight r ∧ axis r = a₁).card) :
    split < original := by
  -- 二軸の直進通過数は一以上
  have h₀ := crossing_straightVisitCount_pos_necSuf vertex straight axis htwo k l hv hk hl haxis a₀
  have h₁ := crossing_straightVisitCount_pos_necSuf vertex straight axis htwo k l hv hk hl haxis a₁
  -- 不等式の鎖と自然数の順序
  omega

end Ising2DLambda.NecSuf.KacWard
