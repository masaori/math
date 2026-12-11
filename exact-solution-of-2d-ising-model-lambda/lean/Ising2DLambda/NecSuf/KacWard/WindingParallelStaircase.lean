/-
「平行階段の各歩は平行座標を増やす単位歩である」の必要十分版。

巻き付き数の住処 ℤ を線形順序可換環 `R` へ広げる。本文の証明が使うのは、積の符号による歩の順序の
場合分け、符号 `ε` の三場合の定義、平行座標の式、二段階階段の隣接差、絶対値と順序だけである。
-/
import Ising2DLambda.NecSuf.KacWard.WindingTransverseStaircase

namespace Ising2DLambda.NecSuf.KacWard

/-- 二つの歩を、命題 `firstBeforeSecond` が真なら第一・第二、偽なら第二・第一の順に並べる。 -/
def orderedTwoPhaseStaircase {G : Type*} [AddCommGroup G]
    (firstBeforeSecond : Prop) [Decidable firstBeforeSecond]
    (H V : ℕ) (firstStep secondStep : G) (s : ℕ) : G :=
  if firstBeforeSecond then
    twoPhaseStaircase H firstStep secondStep s
  else
    twoPhaseStaircase V secondStep firstStep s

/-- 順序を場合分けした二段階階段でも、隣接差は該当する一歩で、座標は真に増える。 -/
theorem orderedTwoPhaseStaircase_step_necSuf
    {G A : Type*} [AddCommGroup G] [AddCommGroup A] [LinearOrder A] [IsOrderedAddMonoid A]
    (firstBeforeSecond : Prop) [Decidable firstBeforeSecond]
    (H V : ℕ) (firstStep secondStep : G) (coordinate : G →+ A)
    (hfirst : 0 < H → 0 < coordinate firstStep)
    (hsecond : 0 < V → 0 < coordinate secondStep)
    (s : ℕ) (hs : s < H + V) :
    (orderedTwoPhaseStaircase firstBeforeSecond H V firstStep secondStep (s + 1) -
        orderedTwoPhaseStaircase firstBeforeSecond H V firstStep secondStep s =
      if firstBeforeSecond then (if s < H then firstStep else secondStep)
      else (if s < V then secondStep else firstStep)) ∧
    coordinate (orderedTwoPhaseStaircase firstBeforeSecond H V firstStep secondStep s) <
      coordinate (orderedTwoPhaseStaircase firstBeforeSecond H V firstStep secondStep (s + 1)) := by
  by_cases horder : firstBeforeSecond
  · simpa [orderedTwoPhaseStaircase, horder] using
      (twoPhaseStaircase_step_necSuf H V firstStep secondStep coordinate
        hfirst hsecond s hs)
  · have hs' : s < V + H := by omega
    simpa [orderedTwoPhaseStaircase, horder] using
      (twoPhaseStaircase_step_necSuf V H secondStep firstStep coordinate
        hsecond hfirst s hs')

/-- 正の座標増分を持つ順序付き二段階階段は、終点まで単射である。 -/
theorem orderedTwoPhaseStaircase_injOn_necSuf
    {G A : Type*} [AddCommGroup G] [AddCommGroup A] [LinearOrder A] [IsOrderedAddMonoid A]
    (firstBeforeSecond : Prop) [Decidable firstBeforeSecond]
    (H V : ℕ) (firstStep secondStep : G) (coordinate : G →+ A)
    (hfirst : 0 < H → 0 < coordinate firstStep)
    (hsecond : 0 < V → 0 < coordinate secondStep) :
    Set.InjOn (orderedTwoPhaseStaircase firstBeforeSecond H V firstStep secondStep)
      (Set.Iic (H + V)) := by
  by_cases horder : firstBeforeSecond
  · intro s hs t ht heq
    apply (twoPhaseStaircase_injOn_necSuf H V firstStep secondStep coordinate
      hfirst hsecond) hs ht
    simpa [orderedTwoPhaseStaircase, horder] using heq
  · intro s hs t ht heq
    apply (twoPhaseStaircase_injOn_necSuf V H secondStep firstStep coordinate
      hsecond hfirst)
    · simpa [Nat.add_comm] using hs
    · simpa [Nat.add_comm] using ht
    · simpa [orderedTwoPhaseStaircase, horder] using heq

section Winding

/-- `def_winding_parallel_coordinate`: `par(x,y) = w_v x + w_h y`。 -/
def parallelCoordinateOf {R : Type*} [CommRing R] (wv wh : R) : R × R →+ R where
  toFun p := wv * p.1 + wh * p.2
  map_zero' := by simp
  map_add' := by
    intro p q
    simp only [Prod.fst_add, Prod.snd_add]
    ring

/-- `claim_winding_parallel_staircase_step_increase` の必要十分版。
本文と同じく、各連続差が縦方向の差 `(ε(w_v),0)` か横方向の差 `(0,ε(w_h))` であることを読み、
平行座標の増分を `w ε(w) = |w| > 0` と求め、差が単位歩であることを `ε(w) ∈ {-1,1}` から読む。
`H`・`V` は本文の `|w_h|`・`|w_v|`、`L * H`・`L * V` が二区間の歩数である。一般の `R` では `|w|` が
自然数とは限らないので、自然数との関係を仮定 `hH`・`hV` で置く（本文の `H`・`V` の定義そのもの）。 -/
theorem windingParallelStaircase_step_increase_necSuf {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R] (L H V : ℕ) (wh wv : R)
    (hH : (H : R) = |wh|) (hV : (V : R) = |wv|) (s : ℕ) (hs : s < L * H + L * V) :
    let G := orderedTwoPhaseStaircase (0 < wh * wv) (L * H) (L * V)
      ((0 : R), threeCaseSign wh) (threeCaseSign wv, (0 : R))
    let difference := G (s + 1) - G s
    (difference = (1, 0) ∨ difference = (-1, 0) ∨
      difference = (0, 1) ∨ difference = (0, -1)) ∧
    parallelCoordinateOf wv wh (G s) < parallelCoordinateOf wv wh (G (s + 1)) := by
  dsimp only
  -- 区間の歩数 `L * H` が正なら `H` も正
  have hpos : ∀ K : ℕ, 0 < L * K → 0 < K := fun K h => Nat.pos_of_mul_pos_left h
  have hne_h : 0 < L * H → wh ≠ 0 := by
    intro h h0
    have : (H : R) = 0 := by rw [hH, h0, abs_zero]
    have hH0 : H = 0 := by exact_mod_cast this
    have := hpos H h
    omega
  have hne_v : 0 < L * V → wv ≠ 0 := by
    intro h h0
    have : (V : R) = 0 := by rw [hV, h0, abs_zero]
    have hV0 : V = 0 := by exact_mod_cast this
    have := hpos V h
    omega
  -- 横方向の差の平行座標の増分: `par(0,ε(w_h)) = w_h ε(w_h) = |w_h| > 0`
  have hfirst : 0 < L * H → 0 < parallelCoordinateOf wv wh (0, threeCaseSign wh) := by
    intro h
    have hvalue : parallelCoordinateOf wv wh (0, threeCaseSign wh) = wh * threeCaseSign wh := by
      simp [parallelCoordinateOf]
    rw [hvalue, mul_threeCaseSign_necSuf]
    exact abs_pos.mpr (hne_h h)
  -- 縦方向の差の平行座標の増分: `par(ε(w_v),0) = w_v ε(w_v) = |w_v| > 0`
  have hsecond : 0 < L * V → 0 < parallelCoordinateOf wv wh (threeCaseSign wv, 0) := by
    intro h
    have hvalue : parallelCoordinateOf wv wh (threeCaseSign wv, 0) = wv * threeCaseSign wv := by
      simp [parallelCoordinateOf]
    rw [hvalue, mul_threeCaseSign_necSuf]
    exact abs_pos.mpr (hne_v h)
  -- 横方向・縦方向の差は単位歩
  have hhorizontal : 0 < L * H →
      ((0 : R), threeCaseSign wh) = (1, 0) ∨ ((0 : R), threeCaseSign wh) = (-1, 0) ∨
        ((0 : R), threeCaseSign wh) = (0, 1) ∨ ((0 : R), threeCaseSign wh) = (0, -1) := by
    intro h
    rcases threeCaseSign_eq_one_or_neg_one_necSuf wh (hne_h h) with hs | hs
    · right; right; left; rw [hs]
    · right; right; right; rw [hs]
  have hvertical : 0 < L * V →
      (threeCaseSign wv, (0 : R)) = (1, 0) ∨ (threeCaseSign wv, (0 : R)) = (-1, 0) ∨
        (threeCaseSign wv, (0 : R)) = (0, 1) ∨ (threeCaseSign wv, (0 : R)) = (0, -1) := by
    intro h
    rcases threeCaseSign_eq_one_or_neg_one_necSuf wv (hne_v h) with hs | hs
    · left; rw [hs]
    · right; left; rw [hs]
  have hstep := orderedTwoPhaseStaircase_step_necSuf (0 < wh * wv) (L * H) (L * V)
    ((0 : R), threeCaseSign wh) (threeCaseSign wv, (0 : R)) (parallelCoordinateOf wv wh)
    hfirst hsecond s hs
  refine ⟨?_, hstep.2⟩
  rw [hstep.1]
  by_cases horder : 0 < wh * wv
  · simp only [if_pos horder]
    by_cases hphase : s < L * H
    · rw [if_pos hphase]
      exact hhorizontal (by omega)
    · rw [if_neg hphase]
      exact hvertical (by omega)
  · simp only [if_neg horder]
    by_cases hphase : s < L * V
    · rw [if_pos hphase]
      exact hvertical (by omega)
    · rw [if_neg hphase]
      exact hhorizontal (by omega)

end Winding

end Ising2DLambda.NecSuf.KacWard
