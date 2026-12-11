/-
「横断の平滑化は横断の頂点で各軸の直進通過数を一つ減らす」
（`claim_smoothing_straight_visit_count_update`）の必要十分版。

人手証明が使うのは、数え上げの述語がただ一つの元で真から偽へ変わり、
他の元では変わらないとき、個数がちょうど一つ減ることだけである。
格子・軸・閉歩道の構造は使わない。住処は有限集合の数え上げ（ℕ）であり、
ℝ / ℂ は現れない。
-/
import Mathlib.Data.Finset.Card
import Mathlib.Data.Fintype.Basic
import Ising2DLambda.NecSuf.KacWard.ClosedWalkPasses

namespace Ising2DLambda.NecSuf.KacWard

/-- The outgoing edge after exchanging the successors at two indices. -/
def smoothedSuccessorEdge {E : Type*} {m : ℕ}
    (γ : Fin (m + 1) → E) (k l r : Fin (m + 1)) : E :=
  if r = k then γ (cyclicSuccessor l)
  else if r = l then γ (cyclicSuccessor k)
  else γ (cyclicSuccessor r)

/-- The number of smoothed passes through a vertex that go straight along an axis. -/
noncomputable def smoothedStraightVisitCount {E V A : Type*} {m : ℕ}
    (γ : Fin (m + 1) → E) (target : E → V)
    (straight : E → E → Prop) (axis : E → A)
    (k l : Fin (m + 1)) (w : V) (a : A) : ℕ := by
  classical
  exact (Finset.univ.filter fun r : Fin (m + 1) =>
    target (γ r) = w ∧ straight (γ r) (smoothedSuccessorEdge γ k l r) ∧
      axis (γ r) = a).card

/-- 述語がただ一つの元 `x` で真から偽へ変わり、他の元では変わらないとき、
数え上げは一つ減る。`DecidableEq ι` は `erase` による一元除去に、
`x ∈ s`・`P x`・`¬ Q x` は除かれる一元の実在に必要である。 -/
theorem flip_single_membership_card_necSuf {ι : Type} [DecidableEq ι]
    (s : Finset ι) (P Q : ι → Prop) [DecidablePred P] [DecidablePred Q]
    (x : ι) (hx : x ∈ s) (hP : P x) (hQ : ¬ Q x)
    (hagree : ∀ y ∈ s, y ≠ x → (P y ↔ Q y)) :
    (s.filter fun y => P y).card = (s.filter fun y => Q y).card + 1 := by
  -- 人手証明の第二段: 平滑化後の集合は元の集合から一元を除いたものである
  have hxmem : x ∈ s.filter fun y => P y := Finset.mem_filter.mpr ⟨hx, hP⟩
  have hset : (s.filter fun y => Q y) = (s.filter fun y => P y).erase x := by
    ext y
    simp only [Finset.mem_erase, Finset.mem_filter]
    constructor
    · rintro ⟨hys, hQy⟩
      have hyx : y ≠ x := by
        rintro rfl
        exact hQ hQy
      exact ⟨hyx, hys, (hagree y hys hyx).mpr hQy⟩
    · rintro ⟨hyx, hys, hPy⟩
      exact ⟨hys, (hagree y hys hyx).mp hPy⟩
  -- 人手証明の第三段: 属する一元を除いた有限集合の個数は一つ少ない
  have hpos : 0 < (s.filter fun y => P y).card := Finset.card_pos.mpr ⟨x, hxmem⟩
  rw [hset, Finset.card_erase_of_mem hxmem]
  omega

/-- 「横断の平滑化は横断の頂点で各軸の直進通過数を一つ減らす」の必要十分版。
人手証明と同じく、(一) 選んだ二添字が平滑化後に直進でないことを方向の一致から背理で示し、
(二) 選んだ二添字以外では直進の判定が変わらないことと合わせて、数え上げの集合が
一元だけ減る（`w = v`）か変わらない（`w ≠ v`）ことを示す。

仮定の内訳:
- `hvtx`・`hsk`・`hsl`・`haxne`: 横断の定義（`def_index_pair_crossing`・`def_transverse_crossing`）。
- `hfk`・`hfl`・`hother`: 平滑化の定義（出辺の交換。他の添字の出辺は変わらない）。
- `hadvk`・`hadvl`・`hadv'k`・`hadv'l`: `claim_step_advances_direction` を、元の接続と
  平滑化後の接続（`claim_smoothed_exit_nonbacktracking` により非後退）に適用した結論。
- `htwo`: 軸の値の集合 `ℤ/2ℤ` は二元しか持たない（任意の軸は相異なる二軸の一方に等しい）。
方向の集合 `D` と頂点の集合 `V` には相等の判定以外の構造を使わない。 -/
theorem smoothing_straight_visit_count_update_necSuf {ι V D A : Type}
    [Fintype ι] [DecidableEq ι] [DecidableEq V] [DecidableEq A]
    (vertex : ι → V) (straight straight' : ι → Prop)
    [DecidablePred straight] [DecidablePred straight']
    (dir dirNext dirExit : ι → D) (axisOf : D → A) (k l : ι)
    (hvtx : vertex k = vertex l) (hsk : straight k) (hsl : straight l)
    (haxne : axisOf (dir k) ≠ axisOf (dir l))
    (hfk : dirExit k = dirNext l) (hfl : dirExit l = dirNext k)
    (hother : ∀ r, r ≠ k → r ≠ l → (straight' r ↔ straight r))
    (hadvk : straight k → dirNext k = dir k) (hadvl : straight l → dirNext l = dir l)
    (hadv'k : straight' k → dirExit k = dir k) (hadv'l : straight' l → dirExit l = dir l)
    (htwo : ∀ x y z : A, x ≠ y → z = x ∨ z = y)
    (w : V) (ax : A) :
    (Finset.univ.filter fun r => vertex r = w ∧ straight r ∧ axisOf (dir r) = ax).card
      = (Finset.univ.filter fun r => vertex r = w ∧ straight' r ∧ axisOf (dir r) = ax).card
        + (if vertex k = w then 1 else 0) := by
  -- 人手証明の第一段: 選んだ二添字は平滑化後に直進でない
  have hk : ¬ straight' k := fun h =>
    haxne (congrArg axisOf ((hadv'k h).symm.trans (hfk.trans (hadvl hsl))))
  have hl : ¬ straight' l := fun h =>
    haxne (congrArg axisOf ((hadvk hsk).symm.trans (hfl.symm.trans (hadv'l h))))
  by_cases hw : vertex k = w
  · -- 人手証明の「w = v の場合」: k と l のちょうど一方が除かれる
    rw [if_pos hw]
    by_cases hax : axisOf (dir k) = ax
    · -- 除かれる一元は k
      refine flip_single_membership_card_necSuf Finset.univ _ _ k (Finset.mem_univ k)
        ⟨hw, hsk, hax⟩ (fun hQ => hk hQ.2.1) ?_
      intro y _ hyk
      by_cases hyl : y = l
      · subst hyl
        constructor
        · rintro ⟨_, _, hlx⟩
          exact absurd (hax.trans hlx.symm) haxne
        · rintro ⟨_, hlt, _⟩
          exact absurd hlt hl
      · simp only [hother y hyk hyl]
    · -- 除かれる一元は l（軸は二値なので l の軸が ax に一致する）
      have hlx : axisOf (dir l) = ax :=
        ((htwo _ _ ax haxne).resolve_left (fun h => hax h.symm)).symm
      have hlw : vertex l = w := hvtx.symm.trans hw
      refine flip_single_membership_card_necSuf Finset.univ _ _ l (Finset.mem_univ l)
        ⟨hlw, hsl, hlx⟩ (fun hQ => hl hQ.2.1) ?_
      intro y _ hyl
      by_cases hyk : y = k
      · subst hyk
        constructor
        · rintro ⟨_, _, hkx⟩
          exact absurd hkx hax
        · rintro ⟨_, hkt, _⟩
          exact absurd hkt hk
      · simp only [hother y hyk hyl]
  · -- 人手証明の「w ≠ v の場合」: k も l も数え上げの集合に属さない
    rw [if_neg hw, Nat.add_zero]
    have hlw : vertex l ≠ w := by
      rw [← hvtx]
      exact hw
    congr 1
    refine Finset.filter_congr fun y _ => ?_
    by_cases hyk : y = k
    · subst hyk
      exact ⟨fun h => absurd h.1 hw, fun h => absurd h.1 hw⟩
    · by_cases hyl : y = l
      · subst hyl
        exact ⟨fun h => absurd h.1 hlw, fun h => absurd h.1 hlw⟩
      · simp only [hother y hyk hyl]

/-- 二つの因子がそれぞれ一つ減り、更新後の量が更新後の二因子の積なら、
更新後の量は更新前の各因子から一つ引いた積である。必要なのは三つの等式だけである。 -/
theorem two_factor_after_single_decrement_necSuf
    (n₀ n₁ n₀' n₁' c' : ℕ)
    (h₀ : n₀ = n₀' + 1) (h₁ : n₁ = n₁' + 1) (hc : c' = n₀' * n₁') :
    c' = (n₀ - 1) * (n₁ - 1) := by
  rw [hc, h₀, h₁, Nat.add_sub_cancel, Nat.add_sub_cancel]

end Ising2DLambda.NecSuf.KacWard
