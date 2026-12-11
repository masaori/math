/-
「頂点単純閉路の一周期の持ち上げ点は相異なる」の必要十分版。

格子とトーラスから切り離し、本文の段をそのまま運ぶ。剰余類の集合 `R` と、`0` 以上 `L` 未満の値を取る
単射な代表写像 `s : R → ℤ` を置く。持ち上げ点 `P r` が `(s(i_r) + L a_r, s(j_r) + L b_r)` と書けること
（持ち上げ点の座標表示）と、通過の頂点が相異なること（零接触と通過の頂点の相異の同値）は、引用する主張の
結論として受け取る。時点 `r` の頂点 `v r` は通過の添字 `σ r` の通過の頂点 `w (σ r)` であり、`σ` は単射である。
-/
import Mathlib

namespace Ising2DLambda.NecSuf.KacWard

/-- 一成分の等式 `s(x)+L a = s(y)+L b` から `x = y`。差は `L` の倍数で絶対値が `L` 未満なので零になり、
代表写像の単射性で結ぶ。 -/
theorem representative_eq_of_add_mul_eq_necSuf {R : Type*} (L : ℤ) (s : R → ℤ)
    (hs_nonneg : ∀ x, 0 ≤ s x) (hs_lt : ∀ x, s x < L) (hs_inj : Function.Injective s)
    (x y : R) (a b : ℤ) (h : s x + L * a = s y + L * b) : x = y := by
  have hdiff : s x - s y = L * (b - a) := by rw [mul_sub]; linarith
  have hx0 := hs_nonneg x
  have hy0 := hs_nonneg y
  have hxL := hs_lt x
  have hyL := hs_lt y
  have hzero : s x - s y = 0 :=
    Int.eq_zero_of_abs_lt_dvd ⟨b - a, hdiff⟩ (abs_sub_lt_iff.mpr ⟨by omega, by omega⟩)
  exact hs_inj (by omega)

/-- 持ち上げ点の各成分から時点の頂点の一致を得て、時点の頂点を通過の頂点へ読み替え、
通過の頂点の相異と添字の対応の単射性で、持ち上げ点の相異を結ぶ。 -/
theorem lift_points_injective_necSuf {I J R : Type*} (L : ℤ) (s : R → ℤ)
    (hs_nonneg : ∀ x, 0 ≤ s x) (hs_lt : ∀ x, s x < L) (hs_inj : Function.Injective s)
    (P : I → ℤ × ℤ) (v : I → R × R) (a b : I → ℤ)
    (hcoord : ∀ r, P r = (s (v r).1 + L * a r, s (v r).2 + L * b r))
    (w : J → R × R) (σ : I → J) (hvw : ∀ r, v r = w (σ r))
    (hσ : Function.Injective σ) (hw : Function.Injective w) :
    Function.Injective P := by
  intro j k hjk
  rw [hcoord j, hcoord k, Prod.mk.injEq] at hjk
  have hv : v j = v k := Prod.ext
    (representative_eq_of_add_mul_eq_necSuf L s hs_nonneg hs_lt hs_inj _ _ _ _ hjk.1)
    (representative_eq_of_add_mul_eq_necSuf L s hs_nonneg hs_lt hs_inj _ _ _ _ hjk.2)
  rw [hvw j, hvw k] at hv
  exact hσ (hw hv)

end Ising2DLambda.NecSuf.KacWard
