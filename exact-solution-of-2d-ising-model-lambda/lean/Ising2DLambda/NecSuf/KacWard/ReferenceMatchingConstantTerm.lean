/-
「基準マッチングの符号と長い寄与は一である」の必要十分版。
本文の証明の段を同じ順に、次の一般の対象で行う。

* 昇順対の段: 型 E と二値の組 E × Bool。組の上の比較 r は「E の比較 s を先に、向きを後に比べる」
  ことだけを仮定し、反転 ι は第一成分を保って向きだけを替えることだけを仮定する。
  s の非反射性は、同じ辺の二向きの昇順対で向きが 0 から 1 へ進むことを読むのに要る。
  E に順序の公理は要らない。
* 端点列の段: s について狭義増加な E の列を各辺の二向きに展開した列は、r について狭義増加である。
* 符号の段: 任意の有限線型順序 J。全元を含む狭義増加列は昇順の全元列に一致し、
  それが定める置換は恒等置換で、その符号は一である。完全マッチングは使わない。
* 重みの段: 可換な零付き群 G、z ≠ 0、指数 p q : X → ℤ と二元 e f。
  仮定は q f = q e と p f = p e − 2 だけで、z⁴ = −1 も反転の対合性も使わない。
  z ≠ 0 は整数冪の加法則 `zpow_add₀` に要る。p f = p e − 2 を外すと指数 2 − p e + p f が零にならない。
* 長い寄与の段: 半体 K から半環 R への環準同型 C と、成り立つ反転対の条件。
  C が一を保つことだけを使う。
-/
import Ising2DLambda.NecSuf.KacWard.PermutationSignOrbitProduct
import Ising2DLambda.NecSuf.AlgebraicEigenvalue.PerfectMatchingSign
import Mathlib.Data.List.Sort
import Mathlib.Data.Finset.Sort
import Mathlib.Algebra.Group.Basic
import Mathlib.Algebra.GroupWithZero.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Ring.Hom.Defs
import Mathlib.Algebra.Field.Defs
import Mathlib.Tactic.Ring

namespace Ising2DLambda.NecSuf.KacWard

open Finset Ising2DLambda.NecSuf.AlgebraicEigenvalue

/-- 本文の昇順対の段。反転対 {f, ι f} を昇順に向けた対は ((e,0),(e,1)) の形に限り、
逆にこの形の対は昇順の反転対である。 -/
theorem reference_oriented_pairs_necSuf {E : Type*} (s : E → E → Prop)
    (r : E × Bool → E × Bool → Prop)
    (hlt : ∀ x y : E × Bool, r x y ↔ s x.1 y.1 ∨ x.1 = y.1 ∧ x.2 < y.2)
    (hirr : ∀ e, ¬ s e e)
    (ι : E × Bool → E × Bool) (hι : ∀ x, ι x = (x.1, !x.2))
    (p : (E × Bool) × (E × Bool)) :
    (r p.1 p.2 ∧ ∃ f, ({p.1, p.2} : Set (E × Bool)) = {f, ι f}) ↔
      ∃ e : E, ((e, false), (e, true)) = p := by
  -- 本文の「反転は対合である」: 向きを二度替えると元に戻る。
  have hinv : ∀ x, ι (ι x) = x := by
    intro x
    rw [hι, hι]
    simp
  constructor
  · rintro ⟨hlt12, f, hf⟩
    -- 昇順対の第二成分は第一成分の反転である（二つの場合）。
    have hrev : p.2 = ι p.1 := by
      rcases Set.pair_eq_pair_iff.mp hf with h | h
      · rw [h.1, h.2]
      · rw [h.1, h.2, hinv]
    -- 反転は辺を保つので、辞書式順序の比較は向きの比較になり、第一成分の向きは 0 である。
    have hdir : p.1.2 = false := by
      rw [hrev, hι] at hlt12
      rcases (hlt _ _).mp hlt12 with h | h
      · exact absurd h (hirr _)
      · revert h
        cases p.1.2 <;> simp
    refine ⟨p.1.1, ?_⟩
    rcases p with ⟨⟨e, d⟩, q⟩
    simp only at hdir hrev
    subst hdir
    rw [hrev, hι]
    rfl
  · rintro ⟨e, rfl⟩
    refine ⟨(hlt _ _).mpr (Or.inr ⟨rfl, Bool.false_lt_true⟩), (e, false), ?_⟩
    rw [hι]
    rfl

/-- 本文の端点列の段。辺を狭義増加に並べ、各辺の二向きを (e,0), (e,1) の順に展開した列は、
辞書式順序で狭義増加である。 -/
theorem reference_pair_word_sortedLT_necSuf {E : Type*} (s : E → E → Prop)
    (r : E × Bool → E × Bool → Prop)
    (hlt : ∀ x y : E × Bool, r x y ↔ s x.1 y.1 ∨ x.1 = y.1 ∧ x.2 < y.2)
    (es : List E) (hes : es.Pairwise s) :
    (es.flatMap fun e => [((e, false) : E × Bool), (e, true)]).Pairwise r := by
  rw [List.pairwise_flatMap]
  refine ⟨fun e _ => ?_, ?_⟩
  · simp only [List.pairwise_cons, List.mem_cons, List.not_mem_nil, or_false, forall_eq,
      List.Pairwise.nil, and_true]
    exact ⟨(hlt (e, false) (e, true)).mpr (Or.inr ⟨rfl, Bool.false_lt_true⟩),
      fun _ h => h.elim⟩
  · refine hes.imp ?_
    intro e f hef x hx y hy
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hx hy
    refine (hlt x y).mpr (Or.inl ?_)
    rcases hx with rfl | rfl <;> rcases hy with rfl | rfl <;> exact hef

/-- 全元を含む狭義増加列は、順序だけで定まる昇順の全元列である。 -/
theorem sorted_complete_word_eq_base {J : Type*} [Fintype J] [LinearOrder J]
    (w : List J) (hs : w.SortedLT) (hc : ∀ x : J, x ∈ w) :
    w = Finset.univ.sort (· ≤ ·) := by
  exact hs.eq_of_mem_iff (Finset.sortedLT_sort univ)
    (fun x => iff_of_true (hc x) (by simp))

/-- 本文の符号の段。全元を含む狭義増加列は昇順の全元列に一致し、
それが定める置換は恒等置換なので、符号は sgn(id) = 1 である。 -/
theorem reference_word_sign_necSuf {J : Type*} [Fintype J] [LinearOrder J]
    (w : List J) (hs : w.SortedLT) (hw : IsCompleteWord w)
    (hb : IsCompleteWord (Finset.univ.sort (· ≤ ·) : List J)) :
    sign (fun x y : J => x < y)
      (completeWordPermutation (Finset.univ.sort (· ≤ ·)) w hb hw) = 1 := by
  classical
  have hbase : w = Finset.univ.sort (· ≤ ·) := sorted_complete_word_eq_base w hs hw.2
  subst hbase
  have hid : completeWordPermutation (Finset.univ.sort (· ≤ ·) : List J)
      (Finset.univ.sort (· ≤ ·)) hb hw = 1 := by
    ext x
    obtain ⟨k, hk⟩ := List.mem_iff_get.mp (hb.2 x)
    rw [← hk]
    simp [completeWordPermutation, List.Nodup.getEquivOfForallMemList, finCongr, hb.1]
  rw [hid]
  exact sign_one _ trichotomous_of_linearOrder

/-- 本文の重みの段。z² (z^{-q e} z^{-p e}) (z^{p f} z^{q f}) = z^{2 - p e + p f} = z⁰ = 1。 -/
theorem reference_pair_weight_necSuf {G E : Type*} [CommGroupWithZero G]
    (z : G) (hz : z ≠ 0) (p q : E → ℤ) (e f : E)
    (hq : q f = q e) (hp : p f = p e - 2) :
    z ^ (2 : ℕ) * ((z ^ (-q e) * z ^ (-p e)) * (z ^ p f * z ^ q f)) = 1 := by
  calc
    z ^ (2 : ℕ) * ((z ^ (-q e) * z ^ (-p e)) * (z ^ p f * z ^ q f)) =
        z ^ (2 : ℕ) * ((z ^ (-q e) * z ^ (-p e)) * (z ^ p f * z ^ q e)) := by rw [hq]
    _ = z ^ ((2 : ℤ) - p e + p f) := by
      rw [← zpow_natCast z 2, ← zpow_add₀ hz (-q e), ← zpow_add₀ hz (p f), ← zpow_add₀ hz,
        ← zpow_add₀ hz]
      congr 1
      push_cast
      ring
    _ = z ^ (0 : ℤ) := by
      congr 1
      rw [hp]
      ring
    _ = 1 := zpow_zero z

/-- 本文の長い寄与の段。𝖫 = C(w) = C(1) = 1。
反転対の条件 rev が成り立つので場合分けは重みの側に落ち、重みは上の段で一である。 -/
theorem reference_long_contribution_necSuf {K R E : Type*} [Semifield K] [Semiring R]
    (C : K →+* R) (z : K) (hz : z ≠ 0) (p q : E → ℤ) (e f : E)
    (hq : q f = q e) (hp : p f = p e - 2) (rev : Prop) [Decidable rev] (hrev : rev) :
    C (if rev then z ^ (2 : ℕ) * ((z ^ (-q e) * z ^ (-p e)) * (z ^ p f * z ^ q f)) else 0) =
      1 := by
  calc
    C (if rev then z ^ (2 : ℕ) * ((z ^ (-q e) * z ^ (-p e)) * (z ^ p f * z ^ q f)) else 0) =
        C (z ^ (2 : ℕ) * ((z ^ (-q e) * z ^ (-p e)) * (z ^ p f * z ^ q f))) := by
      rw [if_pos hrev]
    _ = C 1 := by rw [reference_pair_weight_necSuf z hz p q e f hq hp]
    _ = 1 := map_one C

end Ising2DLambda.NecSuf.KacWard
