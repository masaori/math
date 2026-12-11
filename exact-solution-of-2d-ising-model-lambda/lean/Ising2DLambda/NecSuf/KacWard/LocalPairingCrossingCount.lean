import Mathlib
import Ising2DLambda.NecSuf.KacWard.LocalPairingChoiceCount

/-!
`claim_local_pairing_signed_sum` の二つ目の等式のうち、横断数の一致 `t(D,T) = t_P(κ)` の段の必要十分版。

具体版 `Ising2DLambda.KacWard.shortPairCrossingNumber_eq_localPairingCrossingCount` と同じ手順
（横断する順序のない対を頂点ごとの束に分ける → `c_v = 0` の頂点では束が空 → `c_v = 1` の頂点では
頂点の対が二つ `a`・`b` だけで、束は `{(a,b),(b,a)}` のうち第一成分の順に並ぶ一つ）を、次の仮定だけで行う。

* 半辺の型 `H` は線形順序を持てばよい（順序のない対を第一成分の小さい側で代表するため）。
  格子・方向番号の個数・直進・方向軸は使わない。
* 対の集合 `t` と、各対の頂点 `vtx`、対どうしの横断の関係 `R`。`R` は対称で（`(b,a)` を束に入れるため）、
  横断する二つの対は同じ頂点を持つ（束に分けるため）。
* 頂点の数 `c v` は零か一。零の頂点を持つ対はどれとも横断しない。一の頂点では、その頂点の対は横断する
  二つの対 `a`・`b`（第一成分が異なる）のどちらかである。具体版では、この二つが方向番号 `Fin 4` の
  上の有限の確認（四方向が全て選ばれ、`κ_v = {{0,2},{1,3}}`）から出る。

頂点ごとのこの二つの段は、下の節「頂点ごとの段」で具体版と同じ手順で導き、
`port_crossing_pair_count_eq_indicator_sum` が数え上げと合わせる（導出が適用するのはこちら）。
-/

namespace Ising2DLambda.NecSuf.KacWard

section CrossingPairCount

open Finset
open scoped Classical

theorem crossing_pair_count_eq_vertex_sum {H V : Type*} [LinearOrder H] [Fintype V]
    (t : Finset (H × H)) (vtx : H × H → V) (R : H × H → H × H → Prop) (c : V → ℕ)
    (hsymm : ∀ p q, R p q → R q p)
    (hloc : ∀ p q, R p q → vtx p = vtx q)
    (hc : ∀ v, c v = 0 ∨ c v = 1)
    (hzero : ∀ v, c v = 0 → ∀ p ∈ t, ∀ q ∈ t, vtx p = v → ¬ R p q)
    (hone : ∀ v, c v = 1 → ∃ a ∈ t, ∃ b ∈ t, vtx a = v ∧ vtx b = v ∧ R a b ∧ a.1 ≠ b.1 ∧
      ∀ p ∈ t, vtx p = v → p = a ∨ p = b) :
    ((t ×ˢ t).filter fun pq => pq.1.1 < pq.2.1 ∧ R pq.1 pq.2).card = ∑ v, c v := by
  rw [Finset.card_eq_sum_card_fiberwise (f := fun pq => vtx pq.1)
    (t := Finset.univ) (fun _ _ => Finset.mem_univ _)]
  apply Finset.sum_congr rfl
  intro v _
  rcases hc v with h0 | h1
  · -- `c v = 0`: 束は空
    rw [h0, Finset.card_eq_zero]
    apply Finset.eq_empty_iff_forall_notMem.mpr
    rintro ⟨p, q⟩ hpq
    obtain ⟨hpq, hv⟩ := Finset.mem_filter.mp hpq
    obtain ⟨hmem, _, hR⟩ := Finset.mem_filter.mp hpq
    obtain ⟨hp, hq⟩ := Finset.mem_product.mp hmem
    exact hzero v h0 p hp q hq hv hR
  · -- `c v = 1`: 束は `{(a,b),(b,a)}` のうち第一成分の順に並ぶ一つ
    obtain ⟨a, ha, b, hb, hva, hvb, hab, hne, hcover⟩ := hone v h1
    have hfiber : ((t ×ˢ t).filter fun pq => pq.1.1 < pq.2.1 ∧ R pq.1 pq.2).filter
        (fun pq => vtx pq.1 = v) =
        ({(a, b), (b, a)} : Finset _).filter fun pq => pq.1.1 < pq.2.1 := by
      ext ⟨p, q⟩
      simp only [Finset.mem_filter, Finset.mem_product, Finset.mem_insert,
        Finset.mem_singleton, Prod.mk.injEq]
      constructor
      · rintro ⟨⟨⟨hp, hq⟩, hlt, hR⟩, hv⟩
        have hvq : vtx q = v := (hloc p q hR).symm.trans hv
        refine ⟨?_, hlt⟩
        rcases hcover p hp hv with rfl | rfl <;> rcases hcover q hq hvq with rfl | rfl
        · exact absurd hlt (lt_irrefl _)
        · exact Or.inl ⟨rfl, rfl⟩
        · exact Or.inr ⟨rfl, rfl⟩
        · exact absurd hlt (lt_irrefl _)
      · rintro ⟨⟨rfl, rfl⟩ | ⟨rfl, rfl⟩, hlt⟩
        · exact ⟨⟨⟨ha, hb⟩, hlt, hab⟩, hva⟩
        · exact ⟨⟨⟨hb, ha⟩, hlt, hsymm _ _ hab⟩, hvb⟩
    rw [hfiber, h1]
    rcases lt_or_gt_of_ne hne with h | h
    · simp [Finset.filter_insert, Finset.filter_singleton, h, not_lt.mpr h.le]
    · simp [Finset.filter_insert, Finset.filter_singleton, h, not_lt.mpr h.le]

end CrossingPairCount
open Finset

section Ports

/-! ### 頂点ごとの段

上の数え上げの二つの仮定（`c_v = 0` の頂点の対は横断しない、`c_v = 1` の頂点の対は横断する二つだけ）を、
具体版と同じ手順（横断を「始点の一致・両方の直進・方向軸の違い」へ書き直す → 短い対を方向番号で書く →
方向番号 `Fin 4` の上の有限の確認 → 頂点ごとの結論）で導く。格子は使わず、使うのは次だけである。

* 半辺の型 `H` は線形順序を持ち、全単射 `port : H ≃ V × Fin 4` で始点と方向番号に分かれる
  （`claim_vertex_port_bijection`）。方向は `Fin 4` を `ZMod 4` へ送ったもので、方向軸はその偶奇。
* 反転 `rev` と終点 `tgt`、一歩の回転数 `turn`。反転の終点は元の始点（`def_edge_reversal`）、
  反転は対合（`claim_reversal_is_involution`）、反転の方向は二つ進む（`claim_reversal_direction_shift`）、
  非後退な接続では回転数が零であることと方向が等しいことは同値（`stepTurning_eq_zero_iff`）。
  どれも横断を方向番号の条件へ書き直すのに要る。
* 相手の写像 `mate`。短い対は相手の組で（`hpair`）、第一成分の方向番号は選ばれている（`hsel`）。
  選んだ方向番号の半辺の相手は `κ_v` の指す半辺（`hmate`、`claim_local_pairing_matching_local_mate_recovery`）。
  短い対の二点は同じ始点の異なる半辺（`hShort`、`claim_tagged_matching_nonzero_term_support`）。
  選んだ半辺を含む短い対は一つだけ（`huniq`、`claim_tagged_matching_local_pairs`）。
-/

/-- 方向番号 `Fin 4` を `ZMod 4` へ送った方向。 -/
def portDirection {H V : Type*} (port : H ≃ V × Fin 4) (h : H) : ZMod 4 :=
  ZMod.finEquiv 4 (port h).2

/-- 方向軸（`def_direction_axis`）。 -/
def portAxis (d : ZMod 4) : ZMod 2 := (d.val : ZMod 2)

/-- 反転して二つ進んだ方向の方向軸は元の方向軸である（`def_direction_axis` の四つの値の表）。 -/
theorem portAxis_add_two (d : ZMod 4) : portAxis (d + 2) = portAxis d :=
  match d with
  | 0 => rfl
  | 1 => rfl
  | 2 => rfl
  | 3 => rfl

/-- 二つの短い対 `p`・`q` の横断（`def_transverse_crossing` を通過 `(ι(p₁), p₂)`・`(ι(q₁), q₂)` に適用したもの）。 -/
def portTransverse {H V : Type*} (port : H ≃ V × Fin 4) (rev : H → H) (tgt : H → V)
    (turn : H → H → ℤ) (p q : H × H) : Prop :=
  (tgt (rev p.1) = (port p.2).1 ∧ p.2 ≠ rev (rev p.1)) ∧
    (tgt (rev q.1) = (port q.2).1 ∧ q.2 ≠ rev (rev q.1)) ∧
    tgt (rev p.1) = tgt (rev q.1) ∧ turn (rev p.1) p.2 = 0 ∧ turn (rev q.1) q.2 = 0 ∧
    portAxis (portDirection port (rev p.1)) ≠ portAxis (portDirection port (rev q.1))

/-- 頂点の数 `c_v(κ_v)`（`def_local_pairing_crossing_count`）。 -/
def portCrossingIndicator (S : Finset (Fin 4)) (κ : Fin 4 → Fin 4) : ℕ :=
  if S = Finset.univ ∧ κ 0 = 2 ∧ κ 1 = 3 then 1 else 0

variable {H V : Type*} (port : H ≃ V × Fin 4) (rev : H → H) (tgt : H → V) (turn : H → H → ℤ)

/-- 同じ始点の相異なる二つの半辺の対どうしの横断は、始点の一致・両方の直進・方向軸の違いである。 -/
theorem portTransverse_iff_straight
    (htgtRev : ∀ h, tgt (rev h) = (port h).1)
    (hrevInv : ∀ h, rev (rev h) = h)
    (hdirRev : ∀ h, portDirection port (rev h) = portDirection port h + 2)
    (hturn : ∀ e f, tgt e = (port f).1 → f ≠ rev e →
      (turn e f = 0 ↔ portDirection port f = portDirection port e))
    (p q : H × H) (hp : (port p.2).1 = (port p.1).1) (hpne : p.2 ≠ p.1)
    (hq : (port q.2).1 = (port q.1).1) (hqne : q.2 ≠ q.1) :
    portTransverse port rev tgt turn p q ↔
      (port p.1).1 = (port q.1).1 ∧
        portDirection port p.2 = portDirection port p.1 + 2 ∧
        portDirection port q.2 = portDirection port q.1 + 2 ∧
        portAxis (portDirection port p.1) ≠ portAxis (portDirection port q.1) := by
  have hsucc : ∀ r : H × H, (port r.2).1 = (port r.1).1 → r.2 ≠ r.1 →
      tgt (rev r.1) = (port r.2).1 ∧ r.2 ≠ rev (rev r.1) := by
    -- 本文: tgt(ι(e)) = src(e) = src(f)、f ≠ ι(ι(e)) なので f ∈ Next(ι(e))。
    intro r hr hrne
    refine ⟨?_, ?_⟩
    · rw [htgtRev, hr]
    · rw [hrevInv]
      exact hrne
  -- 本文: 横断を開き、回転数零を方向の一致へ、反転の方向を `+2` へ書き直し、
  -- 方向軸の表で反転した半辺の方向軸を元の半辺の方向軸に戻す。
  unfold portTransverse
  rw [hturn _ _ (hsucc p hp hpne).1 (hsucc p hp hpne).2,
    hturn _ _ (hsucc q hq hqne).1 (hsucc q hq hqne).2,
    htgtRev, htgtRev, hdirRev, hdirRev, portAxis_add_two, portAxis_add_two]
  constructor
  · rintro ⟨_, _, hv, h1, h2, h3⟩
    exact ⟨hv, h1, h2, h3⟩
  · rintro ⟨hv, h1, h2, h3⟩
    exact ⟨⟨hp.symm, (hsucc p hp hpne).2⟩, ⟨hq.symm, (hsucc q hq hqne).2⟩, hv, h1, h2, h3⟩

/-- 異なる方向軸の二本の直進通過があるのは、四つの方向が全て選ばれ、`κ(0)=2, κ(1)=3` のときだけである
（方向番号 `Fin 4` の上の有限の確認）。 -/
theorem port_straight_pair_crossing (S : Finset (Fin 4)) (κ : Fin 4 → Fin 4)
    (hκ : κ ∈ localPairingChoices S) (i j : Fin 4) (hi : i ∈ S) (hj : j ∈ S)
    (hsi : ZMod.finEquiv 4 (κ i) = ZMod.finEquiv 4 i + 2)
    (hsj : ZMod.finEquiv 4 (κ j) = ZMod.finEquiv 4 j + 2)
    (hax : portAxis (ZMod.finEquiv 4 i) ≠ portAxis (ZMod.finEquiv 4 j)) :
    S = Finset.univ ∧ κ 0 = 2 ∧ κ 1 = 3 := by
  revert S κ i j
  decide +kernel

/-- `κ(0)=2, κ(1)=3` の対合では、四つの方向番号は全て直進の対に入る（有限の確認）。 -/
theorem port_crossing_straight (κ : Fin 4 → Fin 4)
    (hκ : κ ∈ localPairingChoices Finset.univ) (h0 : κ 0 = 2) (h1 : κ 1 = 3) (i : Fin 4) :
    ZMod.finEquiv 4 (κ i) = ZMod.finEquiv 4 i + 2 := by
  revert κ i
  decide +kernel

variable (t : Finset (H × H)) (S : V → Finset (Fin 4)) (κ : V → Fin 4 → Fin 4) (mate : H → H)

/-- 短い対は、始点の選んだ方向番号 `i` の半辺と、`κ_v(i)` の半辺の組である。 -/
theorem port_shortPair_form
    (hpair : ∀ p ∈ t, mate p.1 = p.2)
    (hsel : ∀ p ∈ t, (port p.1).2 ∈ S (port p.1).1)
    (hmate : ∀ v i, i ∈ S v → mate (port.symm (v, i)) = port.symm (v, κ v i))
    (p : H × H) (hp : p ∈ t) :
    (port p.1).2 ∈ S (port p.1).1 ∧ p.1 = port.symm ((port p.1).1, (port p.1).2) ∧
      p.2 = port.symm ((port p.1).1, κ (port p.1).1 (port p.1).2) := by
  have h1 : p.1 = port.symm ((port p.1).1, (port p.1).2) :=
    (Equiv.symm_apply_apply port p.1).symm
  refine ⟨hsel p hp, h1, ?_⟩
  rw [← hpair p hp, ← hmate (port p.1).1 (port p.1).2 (hsel p hp)]
  exact congrArg _ h1

/-- 短い対の二つの半辺の方向。 -/
theorem port_shortPair_directions
    (hpair : ∀ p ∈ t, mate p.1 = p.2)
    (hsel : ∀ p ∈ t, (port p.1).2 ∈ S (port p.1).1)
    (hmate : ∀ v i, i ∈ S v → mate (port.symm (v, i)) = port.symm (v, κ v i))
    (p : H × H) (hp : p ∈ t) :
    portDirection port p.1 = ZMod.finEquiv 4 (port p.1).2 ∧
      portDirection port p.2 = ZMod.finEquiv 4 (κ (port p.1).1 (port p.1).2) := by
  refine ⟨rfl, ?_⟩
  unfold portDirection
  rw [(port_shortPair_form port t S κ mate hpair hsel hmate p hp).2.2, Equiv.apply_symm_apply]

/-- `c_v(κ_v) = 0` なら、頂点 `v` を始点とする短い対はどれとも横断しない。 -/
theorem port_not_transverse_of_noncrossing
    (htgtRev : ∀ h, tgt (rev h) = (port h).1)
    (hrevInv : ∀ h, rev (rev h) = h)
    (hdirRev : ∀ h, portDirection port (rev h) = portDirection port h + 2)
    (hturn : ∀ e f, tgt e = (port f).1 → f ≠ rev e →
      (turn e f = 0 ↔ portDirection port f = portDirection port e))
    (hκ : ∀ v, κ v ∈ localPairingChoices (S v))
    (hpair : ∀ p ∈ t, mate p.1 = p.2)
    (hsel : ∀ p ∈ t, (port p.1).2 ∈ S (port p.1).1)
    (hmate : ∀ v i, i ∈ S v → mate (port.symm (v, i)) = port.symm (v, κ v i))
    (hShort : ∀ p ∈ t, (port p.2).1 = (port p.1).1 ∧ p.2 ≠ p.1)
    (v : V) (hc : ¬ (S v = Finset.univ ∧ κ v 0 = 2 ∧ κ v 1 = 3))
    (p : H × H) (hp : p ∈ t) (q : H × H) (hq : q ∈ t) (hv : (port p.1).1 = v) :
    ¬ portTransverse port rev tgt turn p q := by
  intro htr
  obtain ⟨hsrc, hsp, hsq, hax⟩ :=
    (portTransverse_iff_straight port rev tgt turn htgtRev hrevInv hdirRev hturn p q
      (hShort p hp).1 (hShort p hp).2 (hShort q hq).1 (hShort q hq).2).mp htr
  obtain ⟨hdp1, hdp2⟩ := port_shortPair_directions port t S κ mate hpair hsel hmate p hp
  obtain ⟨hdq1, hdq2⟩ := port_shortPair_directions port t S κ mate hpair hsel hmate q hq
  have hip := (port_shortPair_form port t S κ mate hpair hsel hmate p hp).1
  have hiq := (port_shortPair_form port t S κ mate hpair hsel hmate q hq).1
  rw [hv] at hdp2 hip
  rw [← hsrc, hv] at hdq2 hiq
  rw [hdp1, hdp2] at hsp
  rw [hdq1, hdq2] at hsq
  rw [hdp1, hdq1] at hax
  exact hc (port_straight_pair_crossing _ (κ v) (hκ v) _ _ hip hiq hsp hsq hax)

/-- `c_v(κ_v) = 1` なら、頂点 `v` を始点とする短い対は、横断する二つの対 `a`・`b` のどちらかである。 -/
theorem port_vertexShortPairs_of_crossing
    (htgtRev : ∀ h, tgt (rev h) = (port h).1)
    (hrevInv : ∀ h, rev (rev h) = h)
    (hdirRev : ∀ h, portDirection port (rev h) = portDirection port h + 2)
    (hturn : ∀ e f, tgt e = (port f).1 → f ≠ rev e →
      (turn e f = 0 ↔ portDirection port f = portDirection port e))
    (hκ : ∀ v, κ v ∈ localPairingChoices (S v))
    (hpair : ∀ p ∈ t, mate p.1 = p.2)
    (hsel : ∀ p ∈ t, (port p.1).2 ∈ S (port p.1).1)
    (hmate : ∀ v i, i ∈ S v → mate (port.symm (v, i)) = port.symm (v, κ v i))
    (hShort : ∀ p ∈ t, (port p.2).1 = (port p.1).1 ∧ p.2 ≠ p.1)
    (huniq : ∀ v i, i ∈ S v → ∃! p : H × H,
      p ∈ t ∧ (port p.1).1 = v ∧ (port.symm (v, i) = p.1 ∨ port.symm (v, i) = p.2))
    (v : V) (hc : S v = Finset.univ ∧ κ v 0 = 2 ∧ κ v 1 = 3) :
    ∃ a ∈ t, ∃ b ∈ t, (port a.1).1 = v ∧ (port b.1).1 = v ∧
      portTransverse port rev tgt turn a b ∧ a.1 ≠ b.1 ∧
      ∀ p ∈ t, (port p.1).1 = v → p = a ∨ p = b := by
  obtain ⟨hS, h0, h1⟩ := hc
  have hκv := hκ v
  rw [hS] at hκv
  have hinv := (Finset.mem_filter.mp hκv).2.2.2
  have h2 : κ v 2 = 0 := by rw [← h0, hinv]
  have h3 : κ v 3 = 1 := by rw [← h1, hinv]
  -- 方向番号 0 と 1 の半辺を含む短い対 `a`・`b`
  have hall : ∀ k : Fin 4, k ∈ S v := by
    intro k
    rw [hS]
    exact Finset.mem_univ k
  obtain ⟨a, ⟨ha, hva, hka⟩, hua⟩ := huniq v 0 (hall 0)
  obtain ⟨b, ⟨hb, hvb, hkb⟩, hub⟩ := huniq v 1 (hall 1)
  -- 短い対が `v` の方向番号 `k` の半辺を含むなら、第一成分の方向番号は `k` か `κ_v` で `k` に移る
  have hportOf : ∀ p ∈ t, (port p.1).1 = v → ∀ k : Fin 4,
      (port.symm (v, k) = p.1 ∨ port.symm (v, k) = p.2) →
        (port p.1).2 = k ∨ κ v (port p.1).2 = k := by
    intro p hp hv k hk
    obtain ⟨_, _, hp2⟩ := port_shortPair_form port t S κ mate hpair hsel hmate p hp
    rw [hv] at hp2
    rcases hk with hk | hk
    · left
      rw [← hk, Equiv.apply_symm_apply]
    · right
      rw [hp2] at hk
      exact (Prod.mk.inj (port.symm.injective hk)).2.symm
  -- 頂点 `v` を始点とする短い対は `a` か `b` である
  have hab : ∀ p ∈ t, (port p.1).1 = v → p = a ∨ p = b := by
    intro p hp hv
    obtain ⟨_, hp1, hp2⟩ := port_shortPair_form port t S κ mate hpair hsel hmate p hp
    rw [hv] at hp1 hp2
    generalize (port p.1).2 = i at hp1 hp2
    fin_cases i
    · exact Or.inl (hua p ⟨hp, hv, Or.inl hp1.symm⟩)
    · exact Or.inr (hub p ⟨hp, hv, Or.inl hp1.symm⟩)
    · exact Or.inl (hua p ⟨hp, hv, Or.inr (hp2.trans (by rw [← h2]; rfl)).symm⟩)
    · exact Or.inr (hub p ⟨hp, hv, Or.inr (hp2.trans (by rw [← h3]; rfl)).symm⟩)
  -- `a` と `b` は横断する
  have haxis : ∀ p ∈ t, (port p.1).1 = v → ∀ k : Fin 4,
      (port.symm (v, k) = p.1 ∨ port.symm (v, k) = p.2) →
        portAxis (portDirection port p.1) = portAxis (ZMod.finEquiv 4 k) := by
    intro p hp hv k hk
    unfold portDirection
    rcases hportOf p hp hv k hk with hi | hi
    · rw [hi]
    · rw [← hi, port_crossing_straight (κ v) hκv h0 h1, portAxis_add_two]
  have htrab : portTransverse port rev tgt turn a b := by
    apply (portTransverse_iff_straight port rev tgt turn htgtRev hrevInv hdirRev hturn a b
      (hShort a ha).1 (hShort a ha).2 (hShort b hb).1 (hShort b hb).2).mpr
    obtain ⟨hda1, hda2⟩ := port_shortPair_directions port t S κ mate hpair hsel hmate a ha
    obtain ⟨hdb1, hdb2⟩ := port_shortPair_directions port t S κ mate hpair hsel hmate b hb
    rw [hva] at hda2
    rw [hvb] at hdb2
    refine ⟨hva.trans hvb.symm, ?_, ?_, ?_⟩
    · rw [hda1, hda2, port_crossing_straight (κ v) hκv h0 h1]
    · rw [hdb1, hdb2, port_crossing_straight (κ v) hκv h0 h1]
    · rw [haxis a ha hva 0 hka, haxis b hb hvb 1 hkb]
      decide
  have hne : a.1 ≠ b.1 := by
    intro heq
    have hax := ((portTransverse_iff_straight port rev tgt turn htgtRev hrevInv hdirRev hturn a b
      (hShort a ha).1 (hShort a ha).2 (hShort b hb).1 (hShort b hb).2).mp htrab).2.2.2
    exact hax (by rw [heq])
  exact ⟨a, ha, b, hb, hva, hvb, htrab, hne, hab⟩

open scoped Classical in
/-- 頂点ごとに数え直して `t(D,T) = t_P(κ)`（必要十分版）。横断の対称性と、横断する二つの対が同じ始点を
持つことは横断の定義から、頂点ごとの二つの段は上の二つの主張から得て、`crossing_pair_count_eq_vertex_sum`
で数える。 -/
theorem port_crossing_pair_count_eq_indicator_sum [LinearOrder H] [Fintype V]
    (htgtRev : ∀ h, tgt (rev h) = (port h).1)
    (hrevInv : ∀ h, rev (rev h) = h)
    (hdirRev : ∀ h, portDirection port (rev h) = portDirection port h + 2)
    (hturn : ∀ e f, tgt e = (port f).1 → f ≠ rev e →
      (turn e f = 0 ↔ portDirection port f = portDirection port e))
    (hκ : ∀ v, κ v ∈ localPairingChoices (S v))
    (hpair : ∀ p ∈ t, mate p.1 = p.2)
    (hsel : ∀ p ∈ t, (port p.1).2 ∈ S (port p.1).1)
    (hmate : ∀ v i, i ∈ S v → mate (port.symm (v, i)) = port.symm (v, κ v i))
    (hShort : ∀ p ∈ t, (port p.2).1 = (port p.1).1 ∧ p.2 ≠ p.1)
    (huniq : ∀ v i, i ∈ S v → ∃! p : H × H,
      p ∈ t ∧ (port p.1).1 = v ∧ (port.symm (v, i) = p.1 ∨ port.symm (v, i) = p.2)) :
    ((t ×ˢ t).filter fun pq => pq.1.1 < pq.2.1 ∧ portTransverse port rev tgt turn pq.1 pq.2).card =
      ∑ v, portCrossingIndicator (S v) (κ v) := by
  refine crossing_pair_count_eq_vertex_sum t (fun p => (port p.1).1)
    (portTransverse port rev tgt turn) (fun v => portCrossingIndicator (S v) (κ v))
    (fun p q h => ⟨h.2.1, h.1, h.2.2.1.symm, h.2.2.2.2.1, h.2.2.2.1, Ne.symm h.2.2.2.2.2⟩)
    (fun p q h => by
      have h₃ := h.2.2.1
      rw [htgtRev, htgtRev] at h₃
      exact h₃)
    (fun v => by
      unfold portCrossingIndicator
      split_ifs <;> simp)
    (fun v hv p hp q hq hpv => port_not_transverse_of_noncrossing port rev tgt turn t S κ mate
      htgtRev hrevInv hdirRev hturn hκ hpair hsel hmate hShort v
      (by
        intro hc
        simp [portCrossingIndicator, hc] at hv) p hp q hq hpv)
    (fun v hv => port_vertexShortPairs_of_crossing port rev tgt turn t S κ mate
      htgtRev hrevInv hdirRev hturn hκ hpair hsel hmate hShort huniq v
      (by
        unfold portCrossingIndicator at hv
        split_ifs at hv with hc
        · exact hc))

end Ports

end Ising2DLambda.NecSuf.KacWard
