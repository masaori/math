/-
「標識付き完全マッチングの非零項には許される対だけが現れる」の必要十分版。
本文の段（項が零でないので二つの有限積が零でない、各因子が零でない、
寄与の定義の場合分けで条件が偽なら寄与は零）を、次の一般の対象で行う。

* 寄与は、半環 K から可換半環 R への環準同型 C と元 x について
  長い寄与 C (if 長い条件 then a else 0)、短い寄与 x · C (if 短い条件 then b else 0) の形であることだけを使う。
  C が零を保つことが「C(0) = 0」「x C(0) = 0」の段に要る。
* 積が零でなければ各因子が零でないことは、零の因子を含む有限積が零であることだけで従う。
  零因子が無いことも整域であることも要らない。
-/
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Ring.Hom.Defs

namespace Ising2DLambda.NecSuf.KacWard

open Finset

/-- 本文の段。二つの有限積の積が零でなければ、長い標識の対は長い条件を、短い標識の対は短い条件を満たす。 -/
theorem taggedProduct_nonzero_support {ι K R : Type*} [DecidableEq ι] [Semiring K] [CommSemiring R]
    (C : K →+* R) (x : R) (s t : Finset ι) (longAllowed shortAllowed : ι → Prop)
    [DecidablePred longAllowed] [DecidablePred shortAllowed] (a b : ι → K)
    (hterm : (∏ p ∈ s \ t, C (if longAllowed p then a p else 0)) *
      (∏ p ∈ t, x * C (if shortAllowed p then b p else 0)) ≠ 0) :
    (∀ p ∈ s \ t, longAllowed p) ∧ (∀ p ∈ t, shortAllowed p) := by
  -- 項が零でないので二つの有限積はどちらも零でない。
  have hlong : (∏ p ∈ s \ t, C (if longAllowed p then a p else 0)) ≠ 0 :=
    fun h => hterm (by rw [h, zero_mul])
  have hshort : (∏ p ∈ t, x * C (if shortAllowed p then b p else 0)) ≠ 0 :=
    fun h => hterm (by rw [h, mul_zero])
  constructor
  · intro p hp
    -- 有限積の因子は零でない。
    have hp0 : C (if longAllowed p then a p else 0) ≠ 0 :=
      fun h0 => hlong (Finset.prod_eq_zero hp h0)
    -- 長い条件が偽なら C(0) = 0。
    by_contra hc
    exact hp0 (by rw [if_neg hc, map_zero])
  · intro p hp
    have hp0 : x * C (if shortAllowed p then b p else 0) ≠ 0 :=
      fun h0 => hshort (Finset.prod_eq_zero hp h0)
    -- 短い条件が偽なら x C(0) = 0。
    by_contra hc
    exact hp0 (by rw [if_neg hc, map_zero, mul_zero])

/-- 本文の主張の形。符号因子 c と (−1)^{|T|} を掛けた項が零でないなら、同じ結論が成り立つ。 -/
theorem taggedTerm_nonzero_support {ι K R : Type*} [DecidableEq ι] [Semiring K] [CommSemiring R]
    (C : K →+* R) (x c u : R) (s t : Finset ι) (longAllowed shortAllowed : ι → Prop)
    [DecidablePred longAllowed] [DecidablePred shortAllowed] (a b : ι → K)
    (hterm : c * (u * (∏ p ∈ s \ t, C (if longAllowed p then a p else 0)) *
      (∏ p ∈ t, x * C (if shortAllowed p then b p else 0))) ≠ 0) :
    (∀ p ∈ s \ t, longAllowed p) ∧ (∀ p ∈ t, shortAllowed p) := by
  refine taggedProduct_nonzero_support C x s t longAllowed shortAllowed a b ?_
  intro h
  apply hterm
  rw [mul_assoc u, h, mul_zero, mul_zero]

end Ising2DLambda.NecSuf.KacWard
