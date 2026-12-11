import Ising2DLambda.NecSuf.KacWard.LocalPairingChoiceCount

/-!
`claim_local_pairing_signed_sum` の一つ目の等式の必要十分版。

具体版 `Ising2DLambda.KacWard.localPairingFamilies_signed_sum_eq_one` と同じ手順
（選択数が零・二・四であること → 頂点ごとの計算 → 冪の法則 → 直積への分配 → 乗法単位元）を、
次の仮定だけで行う。

* 頂点の集合 `V` は有限集合であればよい。格子の形・トーラス・辺は使わない。
* 偶部分グラフであることは、各頂点の選択数が偶数であることとしてだけ使う。
* 値は可換環 `R`。`-1` を書くために加法の逆元が要り、頂点ごとの和の積を直積上の和へ
  分配する段で乗法の可換性が要る。
-/

namespace Ising2DLambda.NecSuf.KacWard

open Finset

/-- 選択集合が四点全てで、`mate 0 = 2, mate 1 = 3` のときだけ一。 -/
def localPairingCrossingIndicator (S : Finset (Fin 4)) (mate : Fin 4 → Fin 4) : ℕ :=
  if S = Finset.univ ∧ mate 0 = 2 ∧ mate 1 = 3 then 1 else 0

/-- 四点の部分集合の個数は四以下なので、偶数なら零・二・四のいずれかである。 -/
theorem localPairing_card_cases_of_even (S : Finset (Fin 4)) (heven : Even S.card) :
    S.card = 0 ∨ S.card = 2 ∨ S.card = 4 := by
  have hle : S.card ≤ 4 := by
    simpa using Finset.card_le_univ S
  obtain ⟨k, hk⟩ := heven
  omega

/-- 頂点ごとの計算: `|S|=0,2` なら一通りで交差指示は零、`|S|=4` なら `1+1-1`。 -/
theorem localPairing_signed_sum_eq_one {R : Type*} [CommRing R] (S : Finset (Fin 4))
    (hcard : S.card = 0 ∨ S.card = 2 ∨ S.card = 4) :
    ∑ mate ∈ localPairingChoices S, (-1 : R) ^ localPairingCrossingIndicator S mate = 1 := by
  by_cases h4 : S.card = 4
  · -- `|S|=4` なら `S` は四点全てで、三つの対合のうち `{{0,2},{1,3}}` だけが交差する。
    have hS : S = Finset.univ := Finset.eq_univ_of_card S (by simpa using h4)
    subst hS
    -- 四点全てを選ぶ対合は三つ（`claim_local_pairing_four_ports_count`）
    have hC : (localPairingChoices (Finset.univ : Finset (Fin 4))).card = 3 :=
      (localPairingChoices_card _ hcard).1 h4
    -- 交差するのは `{{0,2},{1,3}}` だけ
    let mc : Fin 4 → Fin 4 := ![2, 3, 0, 1]
    have hX : (localPairingChoices (Finset.univ : Finset (Fin 4))).filter
        (fun mate => mate 0 = 2 ∧ mate 1 = 3) = {mc} := by
      ext mate
      simp only [Finset.mem_filter, Finset.mem_singleton, localPairingChoices,
        Finset.mem_univ, true_and]
      constructor
      · rintro ⟨⟨_, _, hinv⟩, h0, h1⟩
        have h2 : mate 2 = 0 := by simpa [h0] using hinv 0
        have h3 : mate 3 = 1 := by simpa [h1] using hinv 1
        funext i
        fin_cases i
        · simpa [mc] using h0
        · simpa [mc] using h1
        · simpa [mc] using h2
        · simpa [mc] using h3
      · rintro rfl
        exact ⟨by decide, rfl, rfl⟩
    have hXc : ((localPairingChoices (Finset.univ : Finset (Fin 4))).filter
        (fun mate => ¬(mate 0 = 2 ∧ mate 1 = 3))).card = 2 := by
      have h := Finset.filter_card_add_filter_neg_card_eq_card
        (s := localPairingChoices (Finset.univ : Finset (Fin 4)))
        (fun mate : Fin 4 → Fin 4 => mate 0 = 2 ∧ mate 1 = 3)
      rw [hX, hC, Finset.card_singleton] at h
      omega
    calc
      ∑ mate ∈ localPairingChoices Finset.univ,
          (-1 : R) ^ localPairingCrossingIndicator Finset.univ mate
          = ∑ mate ∈ localPairingChoices Finset.univ,
              (if mate 0 = 2 ∧ mate 1 = 3 then (-1 : R) else 1) := by
            apply Finset.sum_congr rfl
            intro mate _
            by_cases h : mate 0 = 2 ∧ mate 1 = 3 <;>
              simp [localPairingCrossingIndicator, h]
      _ = ∑ _mate ∈ (localPairingChoices Finset.univ).filter
              (fun mate => mate 0 = 2 ∧ mate 1 = 3), (-1 : R) +
            ∑ _mate ∈ (localPairingChoices Finset.univ).filter
              (fun mate => ¬(mate 0 = 2 ∧ mate 1 = 3)), (1 : R) := Finset.sum_ite _ _
      _ = 1 + 1 - 1 := by
            rw [hX, Finset.sum_singleton, Finset.sum_const, hXc]
            simp only [nsmul_eq_mul, Nat.cast_ofNat, mul_one]
            ring
      _ = 1 := by ring
  · -- `|S|=0,2` なら `S` は四点全てでないので交差指示は零、選択は一通り。
    have hS : S ≠ Finset.univ := by
      intro hS
      apply h4
      simp [hS]
    have hc : ∀ mate, localPairingCrossingIndicator S mate = 0 := by
      intro mate
      simp [localPairingCrossingIndicator, hS]
    calc
      ∑ mate ∈ localPairingChoices S, (-1 : R) ^ localPairingCrossingIndicator S mate
          = ∑ _mate ∈ localPairingChoices S, (1 : R) := by
            apply Finset.sum_congr rfl
            intro mate _
            simp [hc mate]
      _ = ((localPairingChoices S).card : R) := by simp
      _ = 1 := by
            rw [(localPairingChoices_card S hcard).2 h4]
            norm_num

/-- 頂点ごとの選択数が偶数なら、局所対合族の符号付き和は一である。 -/
theorem localPairingFamilies_signed_sum_eq_one {V R : Type*} [Fintype V] [DecidableEq V]
    [CommRing R] (S : V → Finset (Fin 4))
    -- 偶部分グラフであること（`|S_v(P)|` は頂点 `v` での端点数に等しく、それが偶数）。
    -- 主張の前提を、頂点ごとの選択数の言葉で受ける。
    (heven : ∀ v, Even (S v).card) :
    ∑ mate ∈ Fintype.piFinset (fun v => localPairingChoices (S v)),
      (-1 : R) ^ (∑ v, localPairingCrossingIndicator (S v) (mate v)) = 1 := by
  calc
    ∑ mate ∈ Fintype.piFinset (fun v => localPairingChoices (S v)),
        (-1 : R) ^ (∑ v, localPairingCrossingIndicator (S v) (mate v))
        = ∑ mate ∈ Fintype.piFinset (fun v => localPairingChoices (S v)),
            ∏ v, (-1 : R) ^ localPairingCrossingIndicator (S v) (mate v) := by
          -- 冪の法則
          apply Finset.sum_congr rfl
          intro mate _
          rw [Finset.prod_pow_eq_pow_sum]
    _ = ∏ v, ∑ m ∈ localPairingChoices (S v),
          (-1 : R) ^ localPairingCrossingIndicator (S v) m := by
          -- 直積と有限和の分配律
          rw [Finset.prod_univ_sum]
    _ = ∏ _v : V, (1 : R) := by
          -- 頂点ごとの計算
          apply Finset.prod_congr rfl
          intro v _
          exact localPairing_signed_sum_eq_one (S v)
            (localPairing_card_cases_of_even (S v) (heven v))
    _ = 1 := by simp

end Ising2DLambda.NecSuf.KacWard
