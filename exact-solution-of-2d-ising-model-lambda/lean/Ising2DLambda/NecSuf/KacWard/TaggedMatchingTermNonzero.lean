/-
「局所対合から構成した標識付きマッチングの項全体は零でない」の必要十分版。
本文の四段（長い寄与 C(w) ≠ 0、短い寄与 x C(q) ≠ 0、符号因子 c ∈ {1, −1}、非零因子の積）を、
次の一般の対象で行う。

* 係数の環 K は非自明な環、多項式環の代わりに零因子の無い非自明な可換環 R、
  定数の埋め込みの代わりに単射な環準同型 C : K →+* R、変数の代わりに零でない元 x を置く。
* 寄与は C (if 長い条件 then a else 0) と x · C (if 短い条件 then b else 0) の形であることだけを使う。
* 仮定 hlongCond・hshortCond（標識ごとの条件）、ha・hb（重みと短い対の係数が零でないこと）、
  hσ（完全マッチングの符号が ±1 であること）は、本文が引く主張
  （claim_local_pairing_matching_label_support・claim_gauge_pair_weight_nonzero・
  claim_short_pair_coefficient_nonzero・claim_perfect_matching_sign_enumeration_independent）の結論である。
* R に零因子が無いことは x C(q) ≠ 0 と有限積の非零に要る。C の単射性は C(w) ≠ 0・C(q) ≠ 0・C(±1) ≠ 0 に要る。
-/
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Ring.Hom.Defs
import Mathlib.Algebra.GroupWithZero.Basic

namespace Ising2DLambda.NecSuf.KacWard

open Finset

theorem labelled_term_ne_zero {K R α : Type*} [Ring K] [Nontrivial K] [CommRing R]
    [Nontrivial R] [NoZeroDivisors R] [DecidableEq α]
    (C : K →+* R) (hC : Function.Injective C) (x : R) (hx : x ≠ 0)
    (pairs short : Finset α) (longAllowed shortAllowed : α → Prop)
    [DecidablePred longAllowed] [DecidablePred shortAllowed] (a b : α → K) (σ : ℤ)
    (hlongCond : ∀ p ∈ pairs \ short, longAllowed p)
    (hshortCond : ∀ p ∈ short, shortAllowed p)
    (ha : ∀ p, a p ≠ 0) (hb : ∀ p, shortAllowed p → b p ≠ 0)
    (hσ : σ = 1 ∨ σ = -1) :
    C (σ : K) * ((-1 : R) ^ short.card *
      (∏ p ∈ pairs \ short, C (if longAllowed p then a p else 0)) *
      (∏ p ∈ short, x * C (if shortAllowed p then b p else 0))) ≠ 0 := by
  have hCne : ∀ k : K, k ≠ 0 → C k ≠ 0 := fun k hk h0 =>
    hk (hC (h0.trans (map_zero C).symm))
  -- 長い寄与: L_p = C(w) ≠ 0。
  have hlong : ∀ p ∈ pairs \ short, C (if longAllowed p then a p else 0) ≠ 0 := by
    intro p hp
    rw [if_pos (hlongCond p hp)]
    exact hCne _ (ha p)
  -- 短い寄与: S_p = x C(q) ≠ 0。
  have hshort : ∀ p ∈ short, x * C (if shortAllowed p then b p else 0) ≠ 0 := by
    intro p hp
    rw [if_pos (hshortCond p hp)]
    exact mul_ne_zero hx (hCne _ (hb p (hshortCond p hp)))
  -- 符号因子: c = C(±1) ≠ 0。
  have hsign : C (σ : K) ≠ 0 := by
    apply hCne
    rcases hσ with rfl | rfl
    · simp
    · simp
  have hminus : (-1 : R) ^ short.card ≠ 0 :=
    pow_ne_zero _ (neg_ne_zero.mpr one_ne_zero)
  -- 非零因子の有限積は零でない。
  have hlongProd : (∏ p ∈ pairs \ short, C (if longAllowed p then a p else 0)) ≠ 0 :=
    Finset.prod_ne_zero_iff.mpr hlong
  have hshortProd : (∏ p ∈ short, x * C (if shortAllowed p then b p else 0)) ≠ 0 :=
    Finset.prod_ne_zero_iff.mpr hshort
  exact mul_ne_zero hsign (mul_ne_zero (mul_ne_zero hminus hlongProd) hshortProd)

end Ising2DLambda.NecSuf.KacWard
