/-
「横断の平滑化は横断の頂点で各軸の直進通過数を一つ減らす」
（`claim_smoothing_straight_visit_count_update`）の必要十分版。

人手証明の第一段（選んだ二添字は平滑化後に直進でない）は方向の一致と軸の相異だけを、
第二段は、数え上げの述語がただ一つの元で真から偽へ変わり、他の元では変わらないとき、
個数がちょうど一つ減ることと、軸の値が二つしかないことだけを使う。
格子・閉歩道の構造は使わない。住処は有限集合の数え上げ（ℕ）であり、ℝ / ℂ は現れない。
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

/-- 人手証明の第一段「選んだ添字は平滑化後に直進でない」の必要十分版。具体版
`smoothedExit_not_straight_left`・`smoothedExit_not_straight_right` と同じ手順で、`k` の側を述べる
（`l` の側は `k` と `l` を入れ替えて同じ定理を使う）: 直進なら接続 `e_k → f_k` に方向の前進を適用して
`dir(f_k) = dir(e_k)`、`f_k = e_{σ(l)}` と `τ(e_l, e_{σ(l)}) = 0` に同じ主張を適用して `dir(f_k) = dir(e_l)`、
軸を取ると横断の軸の相異に反する。

仮定の内訳:
- `hadv`: 接続する二辺で直進なら方向が等しい（`claim_step_advances_direction` を回転零に適用したもの）。
  これを外すと、直進から方向の一致が出ず、軸の相異と矛盾させられない。
- `hmem`: 平滑化後の接続 `e_k → f_k` が接続である（`claim_smoothed_exit_nonbacktracking`）。
- `hfk`: 平滑化後の出辺は `e_{σ(l)}` である（平滑化の定義）。
- `hl`・`hsl`・`haxis`: 横断の定義（元の接続 `e_l → e_{σ(l)}`、その直進、二つの入辺の軸の相異）。
方向の集合 `D` と軸の集合 `A` には何の構造も使わない。 -/
theorem smoothedExit_not_straight_necSuf {E D A : Type*}
    (next straight : E → E → Prop) (dir : E → D) (axisOf : D → A)
    (hadv : ∀ e f, next e f → straight e f → dir f = dir e)
    {ek el fk sl : E} (hmem : next ek fk) (hfk : fk = sl)
    (hl : next el sl) (hsl : straight el sl) (haxis : axisOf (dir ek) ≠ axisOf (dir el)) :
    ¬ straight ek fk := by
  intro h
  -- dir(f_k) = dir(e_k)
  have hfk' := hadv _ _ hmem h
  -- f_k = e_{σ(l)}
  rw [hfk] at hfk'
  -- dir(e_{σ(l)}) = dir(e_l)
  have hel := hadv _ _ hl hsl
  exact haxis (by rw [← hfk', hel])

/-- 「横断の平滑化は横断の頂点で各軸の直進通過数を一つ減らす」の必要十分版。
具体版 `smoothing_straight_visit_count_update` と同じ手順（選んだ二添字が平滑化後に直進でないことを
受けて、`w = v` なら軸 `ax` に属する側の添字 `a` か `b` がちょうど一つ除かれ
（`flip_single_membership_card_necSuf`）、`w ≠ v` ならどの添字の帰属も変わらない）で示す。

仮定の内訳:
- `hvtx`・`hsa`・`hsb`・`haxne`: 横断の定義（`def_index_pair_crossing`・`def_transverse_crossing`）。
- `hother`: 選んだ二添字以外の通過の局所データ（直進か否かと軸）は平滑化で変わらない。
- `ha`・`hb`: 選んだ二添字は平滑化後に直進でない（人手証明の第一段。`smoothedExit_not_straight_necSuf`）。
- `htwo`: 軸の値の集合は二元しか持たない（任意の軸は相異なる二軸の一方に等しい）。`a` の軸が `ax` でないとき
  `b` の軸が `ax` であることに要る。軸が三値以上だと、どちらの軸でもない `ax` の数え上げは減らない。
頂点の集合 `V` には相等の判定以外の構造を使わない。 -/
theorem smoothing_straight_visit_count_update_necSuf {ι V A : Type}
    [Fintype ι] [DecidableEq ι] [DecidableEq V] [DecidableEq A]
    (vertex : ι → V) (straight straight' : ι → Prop)
    [DecidablePred straight] [DecidablePred straight']
    (axis axis' : ι → A) (a b : ι)
    (hvtx : vertex a = vertex b) (hsa : straight a) (hsb : straight b)
    (haxne : axis a ≠ axis b)
    (hother : ∀ r, r ≠ a → r ≠ b → (straight' r ↔ straight r) ∧ axis' r = axis r)
    (ha : ¬ straight' a) (hb : ¬ straight' b)
    (htwo : ∀ x y z : A, x ≠ y → z = x ∨ z = y)
    (w : V) (ax : A) :
    (Finset.univ.filter fun r => vertex r = w ∧ straight r ∧ axis r = ax).card
      = (Finset.univ.filter fun r => vertex r = w ∧ straight' r ∧ axis' r = ax).card
        + (if vertex a = w then 1 else 0) := by
  by_cases hw : vertex a = w
  · -- 人手証明の「w = v の場合」: 軸 ax に属する側の添字がちょうど一つ除かれる
    rw [if_pos hw]
    by_cases hax : axis a = ax
    · -- 除かれる一元は a
      refine flip_single_membership_card_necSuf Finset.univ _ _ a (Finset.mem_univ a)
        ⟨hw, hsa, hax⟩ (fun hQ => ha hQ.2.1) ?_
      intro y _ hya
      by_cases hyb : y = b
      · subst hyb
        constructor
        · rintro ⟨_, _, hbx⟩
          exact absurd (hbx.trans hax.symm) (Ne.symm haxne)
        · rintro ⟨_, hbt, _⟩
          exact absurd hbt hb
      · rw [(hother y hya hyb).1, (hother y hya hyb).2]
    · -- 除かれる一元は b（軸は二値なので b の軸が ax に一致する）
      have hbx : axis b = ax :=
        ((htwo _ _ ax haxne).resolve_left (fun h => hax h.symm)).symm
      have hbw : vertex b = w := hvtx.symm.trans hw
      refine flip_single_membership_card_necSuf Finset.univ _ _ b (Finset.mem_univ b)
        ⟨hbw, hsb, hbx⟩ (fun hQ => hb hQ.2.1) ?_
      intro y _ hyb
      by_cases hya : y = a
      · subst hya
        constructor
        · rintro ⟨_, _, hax'⟩
          exact absurd hax' hax
        · rintro ⟨_, hat, _⟩
          exact absurd hat ha
      · rw [(hother y hya hyb).1, (hother y hya hyb).2]
  · -- 人手証明の「w ≠ v の場合」: どの添字の帰属も変わらない
    rw [if_neg hw, Nat.add_zero]
    have hbw : vertex b ≠ w := by
      rw [← hvtx]
      exact hw
    congr 1
    refine Finset.filter_congr fun y _ => ?_
    by_cases hya : y = a
    · subst hya
      exact ⟨fun h => absurd h.1 hw, fun h => absurd h.1 hw⟩
    · by_cases hyb : y = b
      · subst hyb
        exact ⟨fun h => absurd h.1 hbw, fun h => absurd h.1 hbw⟩
      · rw [(hother y hya hyb).1, (hother y hya hyb).2]

/-- 「横断の平滑化後の頂点横断数は減少後の二軸の直進通過数の積である」
（`claim_smoothing_vertex_crossing_number_update`）の必要十分版。具体版
`smoothing_vertex_crossing_number_update` と同じ手順（平滑化後の横断数を平滑化後の二因子の積で書き、
各因子を平滑化前の因子から一つ引いたものへ書き換える）で示す。

仮定の内訳:
- `hc`: 平滑化後の横断数は平滑化後の二軸の直進通過数の積（`claim_vertex_crossing_number_factorization`）。
- `h₀`・`h₁`: 各軸の直進通過数は平滑化で一つ減る（`claim_smoothing_straight_visit_count_update`）。
値は ℕ に置く。`n - 1` は ℕ の切り捨ての差であり、`h₀` から `n₀' = n₀ - 1` を出すのに使う。 -/
theorem two_factor_after_single_decrement_necSuf
    (n₀ n₁ n₀' n₁' c' : ℕ)
    (h₀ : n₀ = n₀' + 1) (h₁ : n₁ = n₁' + 1) (hc : c' = n₀' * n₁') :
    c' = (n₀ - 1) * (n₁ - 1) := by
  have h₀' : n₀' = n₀ - 1 := by omega
  have h₁' : n₁' = n₁ - 1 := by omega
  calc
    c' = n₀' * n₁' := hc
    _ = (n₀ - 1) * n₁' := by rw [h₀']
    _ = (n₀ - 1) * (n₁ - 1) := by rw [h₁']

end Ising2DLambda.NecSuf.KacWard
