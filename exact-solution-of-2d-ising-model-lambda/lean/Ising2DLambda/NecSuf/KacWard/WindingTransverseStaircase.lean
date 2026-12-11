/-
「横断階段の各歩は横断水準を増やす単位歩である」の必要十分版。

巻き付き数の住処 ℤ を線形順序可換環 `R` へ広げる。本文の証明が使うのは、符号 ε の三場合の定義、
横断座標の式、二段階階段の隣接差、整数の絶対値と順序だけである。
-/
import Mathlib.Tactic

namespace Ising2DLambda.NecSuf.KacWard

/-- 最初の `H` 歩を `firstStep`、続く歩を `secondStep` とする二段階の階段。 -/
def twoPhaseStaircase {G : Type*} [AddCommGroup G]
    (H : ℕ) (firstStep secondStep : G) (s : ℕ) : G :=
  if s ≤ H then s • firstStep else H • firstStep + (s - H) • secondStep

/-- 二段階の階段の隣接差は、その位置の歩に等しく、正の座標増分を持つ。 -/
theorem twoPhaseStaircase_step_necSuf
    {G A : Type*} [AddCommGroup G] [AddCommGroup A] [LinearOrder A] [IsOrderedAddMonoid A]
    (H V : ℕ) (firstStep secondStep : G) (coordinate : G →+ A)
    (hfirst : 0 < H → 0 < coordinate firstStep)
    (hsecond : 0 < V → 0 < coordinate secondStep)
    (s : ℕ) (hs : s < H + V) :
    (twoPhaseStaircase H firstStep secondStep (s + 1) -
        twoPhaseStaircase H firstStep secondStep s =
      if s < H then firstStep else secondStep) ∧
    coordinate (twoPhaseStaircase H firstStep secondStep s) <
      coordinate (twoPhaseStaircase H firstStep secondStep (s + 1)) := by
  by_cases hphase : s < H
  · have hsle : s ≤ H := Nat.le_of_lt hphase
    have hsuccle : s + 1 ≤ H := by omega
    have hH : 0 < H := by omega
    simp only [twoPhaseStaircase, if_pos hsle, if_pos hsuccle, if_pos hphase]
    constructor
    · simp [add_nsmul]
    · rw [map_nsmul, map_nsmul]
      simpa [add_nsmul] using add_lt_add_left (hfirst hH) (s • coordinate firstStep)
  · have hsge : H ≤ s := by omega
    have hsuccgt : ¬s + 1 ≤ H := by omega
    have hV : 0 < V := by omega
    simp only [twoPhaseStaircase, if_neg hsuccgt, if_neg hphase]
    by_cases heq : s = H
    · subst s
      simp only [le_refl, if_pos, Nat.add_sub_cancel_left]
      constructor
      · simp
      · rw [map_nsmul, map_add, map_nsmul]
        simp only [one_nsmul]
        exact lt_add_of_pos_right _ (hsecond hV)
    · have hsnotle : ¬s ≤ H := by omega
      simp only [if_neg hsnotle]
      have hsub : s + 1 - H = (s - H) + 1 := by omega
      constructor
      · rw [hsub, add_nsmul]
        simp
      · rw [map_add, map_add, map_nsmul, map_nsmul]
        rw [hsub, add_nsmul]
        simp only [map_add, map_nsmul, one_nsmul]
        simpa [add_assoc] using
          (lt_add_of_pos_right
            (H • coordinate firstStep + (s - H) • coordinate secondStep)
            (hsecond hV))

/-- 正の座標増分を持つ二段階の階段は、終点まで単射である。 -/
theorem twoPhaseStaircase_injOn_necSuf
    {G A : Type*} [AddCommGroup G] [AddCommGroup A] [LinearOrder A] [IsOrderedAddMonoid A]
    (H V : ℕ) (firstStep secondStep : G) (coordinate : G →+ A)
    (hfirst : 0 < H → 0 < coordinate firstStep)
    (hsecond : 0 < V → 0 < coordinate secondStep) :
    Set.InjOn (twoPhaseStaircase H firstStep secondStep) (Set.Iic (H + V)) := by
  have hstrict : StrictMonoOn
      (fun s => coordinate (twoPhaseStaircase H firstStep secondStep s))
      (Set.Iic (H + V)) := by
    apply strictMonoOn_of_lt_succ Set.ordConnected_Iic
    intro s _ _ hsnext
    exact (twoPhaseStaircase_step_necSuf H V firstStep secondStep coordinate
      hfirst hsecond s (Nat.lt_of_succ_le hsnext)).2
  intro s hs t ht heq
  apply hstrict.injOn hs ht
  exact congrArg coordinate heq

section Winding

/-- 本文の符号 `ε` の三場合の定義。 -/
def threeCaseSign {R : Type*} [Ring R] [LinearOrder R] (w : R) : R :=
  if 0 < w then 1 else if w < 0 then -1 else 0

/-- 本文の「`ε` の三場合の定義」の段: `w ε(w) = |w|`。 -/
theorem mul_threeCaseSign_necSuf {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (w : R) : w * threeCaseSign w = |w| := by
  unfold threeCaseSign
  rcases lt_trichotomy w 0 with h | h | h
  · simp [h, not_lt_of_gt h, abs_of_neg h]
  · simp [h]
  · simp [h, abs_of_pos h]

/-- 零でない `w` の `ε(w)` は `1` か `-1`（本文の「`ε(w)∈\{-1,1\}`」の段）。 -/
theorem threeCaseSign_eq_one_or_neg_one_necSuf {R : Type*} [Ring R] [LinearOrder R]
    (w : R) (hw : w ≠ 0) :
    threeCaseSign w = 1 ∨ threeCaseSign w = -1 := by
  unfold threeCaseSign
  rcases lt_or_gt_of_ne hw with h | h
  · right
    simp [h, not_lt_of_gt h]
  · left
    simp [h]

/-- `def_winding_transverse_coordinate`: `κ(x,y) = w_h x - w_v y`。 -/
def transverseCoordinateOf {R : Type*} [CommRing R] (wh wv : R) : R × R →+ R where
  toFun p := wh * p.1 - wv * p.2
  map_zero' := by simp
  map_add' := by
    intro p q
    simp only [Prod.fst_add, Prod.snd_add]
    ring

/-- `claim_winding_transverse_staircase_step_increase` の必要十分版。
本文の二場合（`s < H` と `H ≤ s`）で、隣接差を読み、横断座標の増分を `w ε(w) = |w| > 0` と求める。
`H`・`V` は本文の `H := |w_h|`・`V := |w_v|` である。一般の `R` では `|w|` が自然数とは限らないので、
自然数の歩数との関係を仮定 `hH`・`hV` で置く（本文の `H`・`V` の定義そのもの）。 -/
theorem windingTransverseStaircase_step_increase_necSuf {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R] (wh wv : R) (H V : ℕ)
    (hH : (H : R) = |wh|) (hV : (V : R) = |wv|) (s : ℕ) (hs : s < H + V) :
    let C := twoPhaseStaircase H (threeCaseSign wh, (0 : R)) (0, -threeCaseSign wv)
    let difference := C (s + 1) - C s
    (difference = (1, 0) ∨ difference = (-1, 0) ∨
      difference = (0, 1) ∨ difference = (0, -1)) ∧
    transverseCoordinateOf wh wv (C s) < transverseCoordinateOf wh wv (C (s + 1)) := by
  dsimp only
  -- 第一の場合の横断座標の増分: `κ(ε(w_h),0) = w_h ε(w_h) = |w_h| > 0`
  have hfirst : 0 < H → 0 < transverseCoordinateOf wh wv (threeCaseSign wh, 0) := by
    intro hH0
    have hvalue : transverseCoordinateOf wh wv (threeCaseSign wh, 0) =
        wh * threeCaseSign wh := by
      simp [transverseCoordinateOf]
    rw [hvalue, mul_threeCaseSign_necSuf, ← hH]
    exact_mod_cast hH0
  -- 第二の場合の横断座標の増分: `κ(0,-ε(w_v)) = w_v ε(w_v) = |w_v| > 0`
  have hsecond : 0 < V → 0 < transverseCoordinateOf wh wv (0, -threeCaseSign wv) := by
    intro hV0
    have hvalue : transverseCoordinateOf wh wv (0, -threeCaseSign wv) =
        wv * threeCaseSign wv := by
      simp [transverseCoordinateOf]
    rw [hvalue, mul_threeCaseSign_necSuf, ← hV]
    exact_mod_cast hV0
  have hstep := twoPhaseStaircase_step_necSuf H V (threeCaseSign wh, (0 : R))
    (0, -threeCaseSign wv) (transverseCoordinateOf wh wv) hfirst hsecond s hs
  refine ⟨?_, hstep.2⟩
  rw [hstep.1]
  by_cases hphase : s < H
  · -- `H > 0` なので `ε(w_h) ∈ {-1,1}`
    rw [if_pos hphase]
    have hne : wh ≠ 0 := by
      intro h0
      have : (H : R) = 0 := by rw [hH, h0, abs_zero]
      have hH0 : H = 0 := by exact_mod_cast this
      omega
    rcases threeCaseSign_eq_one_or_neg_one_necSuf wh hne with h | h
    · left; rw [h]
    · right; left; rw [h]
  · -- `V > 0` なので `ε(w_v) ∈ {-1,1}`
    rw [if_neg hphase]
    have hne : wv ≠ 0 := by
      intro h0
      have : (V : R) = 0 := by rw [hV, h0, abs_zero]
      have hV0 : V = 0 := by exact_mod_cast this
      omega
    rcases threeCaseSign_eq_one_or_neg_one_necSuf wv hne with h | h
    · right; right; right; rw [h]
    · right; right; left; rw [h, neg_neg]

end Winding

end Ising2DLambda.NecSuf.KacWard
