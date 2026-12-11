/-
置換の符号（転倒数の符号）について、互換と、互いに素な台を持つ置換の族の合成を扱う必要十分版の部品。

* `transpositionPerm`・`sign_transposition`: 有限線型順序集合の相異なる二点の互換の符号は `-1`
  （`claim_transposition_sign_on_finite_ordered_set` の導出と、行列式の乗法性・単射でない置換の和の
  必要十分版が使う）。
* `sign_noncommProd`: 互いに可換な置換の有限族の合成の符号は各置換の符号の積である。
  有限集合についての帰納法で、`sign_one`（恒等置換の符号は 1）と `sign_comp`（符号の乗法性）だけを使う。
* `commute_of_disjoint_supports`・`noncommProd_eq_of_disjoint_supports`: 互いに素な台を保つ置換は可換であり、
  その合成は各台の上で元の置換と一致する。
  反転置換行列の行列式（`claim_reversal_matrix_determinant_one`）の必要十分版が、反転置換を
  二点の互換の族の合成として読むのに使う。

  使っている性質                     なぜ削れないか
  `Fintype α`・`DecidableRel lt`     符号（転倒数）の定義に要る（`PermutationSign.lean` と同じ）。
  三分律 `htri`                      `sign_one` と `sign_comp` が要求する。
  族の可換性 `comm`                  合成を `Finset.noncommProd` として書き下すのに要る。
                                     族の並べ順を選んで合成する書き方では、どの順序を
                                     選んだかが主張に無い情報として入るので、
                                     可換性を仮定して順序へ依存しない合成を使う。

住処: ここに ℝ / ℂ は現れない（符号は ℤ）。
-/
import Ising2DLambda.NecSuf.AlgebraicEigenvalue.PermutationSign
import Ising2DLambda.NecSuf.AlgebraicEigenvalue.OrbitTranspositionSign
import Mathlib.Data.Finset.NoncommProd

namespace Ising2DLambda.NecSuf.KacWard

open Finset
open Ising2DLambda.NecSuf.AlgebraicEigenvalue

variable {α : Type*} [Fintype α] (lt : α → α → Prop) [DecidableRel lt]

omit [Fintype α] in
/-- 全体集合上の互換。二回適用すると恒等写像へ戻る。 -/
def transpositionPerm [DecidableEq α] (a b : α) : Equiv.Perm α where
  toFun := transpositionOn a b
  invFun := transpositionOn a b
  left_inv := transpositionOn_involutive a b
  right_inv := transpositionOn_involutive a b

/-- 有限線型順序集合の相異なる二点の互換の符号は `-1` である。
人手証明の転倒対の分割を一般の有限台で行った `signOn_transposition` を、全体集合へ適用する。 -/
theorem sign_transposition [LinearOrder α] (a b : α) (hab : a ≠ b) :
    sign (fun x y : α => x < y) (transpositionPerm a b) = -1 := by
  classical
  have sign_eq_signOn (x y : α) :
      sign (fun u v : α => u < v) (transpositionPerm x y) =
        signOn (fun u v : α => u < v)
          (orderedPairsOn (fun u v : α => u < v) Finset.univ) (transpositionOn x y) := by
    rfl
  rcases lt_or_gt_of_ne hab with hablt | hbalt
  · rw [sign_eq_signOn]
    exact signOn_transposition (fun x y : α => x < y) (fun _ _ => LT.lt.asymm)
      (fun _ _ _ => LT.lt.trans) (Finset.mem_univ a) (Finset.mem_univ b) hablt
  · have hswap : transpositionPerm a b = transpositionPerm b a := by
      ext x
      simp only [transpositionPerm, transpositionOn, Equiv.coe_fn_mk]
      by_cases hxa : x = a <;> by_cases hxb : x = b <;> simp [hxa, hxb, hab]
    rw [hswap, sign_eq_signOn]
    exact signOn_transposition (fun x y : α => x < y) (fun _ _ => LT.lt.asymm)
      (fun _ _ _ => LT.lt.trans) (Finset.mem_univ b) (Finset.mem_univ a) hbalt

/-- 互いに可換な置換の有限族の合成の符号は、各置換の符号の積である。
符号の乗法性を族の元の数だけ繰り返し適用する。 -/
theorem sign_noncommProd (htri : Trichotomous lt) {β : Type*}
    (s : Finset β) (f : β → Equiv.Perm α)
    (comm : (s : Set β).Pairwise fun b c => Commute (f b) (f c)) :
    sign lt (s.noncommProd f comm) = ∏ b ∈ s, sign lt (f b) := by
  classical
  induction s using Finset.induction_on with
  | empty =>
    -- 空の族の合成は恒等置換で、符号は 1（`sign_one`）。空の積も 1。
    simp [Finset.noncommProd_empty, sign_one lt htri]
  | insert a t ha ih =>
    -- 1 元ずつ族へ足す。足した元との合成へ `sign_comp` を 1 回適用する。
    rw [Finset.noncommProd_insert_of_notMem t a f _ ha, sign_comp lt htri,
      Finset.prod_insert ha, ih (comm.mono (Finset.subset_insert a t))]

omit [Fintype α] in
/-- 互換の左の点の行き先。`t_{a,b}(a) = b`。 -/
theorem transpositionPerm_apply_left [DecidableEq α] (a b : α) :
    transpositionPerm a b a = b := by
  simp [transpositionPerm, transpositionOn]

omit [Fintype α] in
/-- 互換の右の点の行き先。`t_{a,b}(b) = a`。 -/
theorem transpositionPerm_apply_right [DecidableEq α] (a b : α) :
    transpositionPerm a b b = a := by
  by_cases hba : b = a
  · simp [transpositionPerm, transpositionOn, hba]
  · simp [transpositionPerm, transpositionOn, hba]

omit [Fintype α] in
/-- 互換は二点以外を動かさない。 -/
theorem transpositionPerm_apply_of_ne [DecidableEq α] (a b : α) {x : α}
    (hxa : x ≠ a) (hxb : x ≠ b) : transpositionPerm a b x = x := by
  simp [transpositionPerm, transpositionOn, hxa, hxb]

omit [Fintype α] in
/-- 線型順序の狭義順序は三分律を満たす。`sign_one` と `sign_comp` へ渡すための橋である。 -/
theorem trichotomous_of_linearOrder [LinearOrder α] :
    Trichotomous (fun x y : α => x < y) := by
  intro a b
  rcases lt_trichotomy a b with h | h | h
  · exact Or.inl ⟨h, ne_of_lt h, h.asymm⟩
  · subst h
    exact Or.inr (Or.inl ⟨lt_irrefl a, rfl, lt_irrefl a⟩)
  · exact Or.inr (Or.inr ⟨h.asymm, (ne_of_lt h).symm, h⟩)

/-- 互いに素な台の外を動かさず、それぞれの台を保つ置換は互いに可換である。
台が互いに素であることを、合成の可換性に書き下す。 -/
theorem commute_of_disjoint_supports { β : Type* } [DecidableEq α] [DecidableEq β]
    (support : β → Finset α) (f : β → Equiv.Perm α)
    {b c : β} (hdisj : Disjoint (support b) (support c))
    (hstay : ∀ d ∈ ({b, c} : Finset β), ∀ x, x ∈ support d → f d x ∈ support d)
    (hout : ∀ d ∈ ({b, c} : Finset β), ∀ x, x ∉ support d → f d x = x) :
    Commute (f b) (f c) := by
  classical
  apply Equiv.ext
  intro x
  simp only [Equiv.Perm.mul_apply]
  by_cases hxb : x ∈ support b
  · have hxc : x ∉ support c := fun h => Finset.disjoint_left.mp hdisj hxb h
    have hfb : f b x ∈ support b := hstay b (by simp) x hxb
    have hfbc : f b x ∉ support c := fun h => Finset.disjoint_left.mp hdisj hfb h
    rw [hout c (by simp) x hxc, hout c (by simp) (f b x) hfbc]
  · by_cases hxc : x ∈ support c
    · have hfc : f c x ∈ support c := hstay c (by simp) x hxc
      have hfcb : f c x ∉ support b := fun h => Finset.disjoint_left.mp hdisj h hfc
      rw [hout b (by simp) x hxb, hout b (by simp) (f c x) hfcb]
    · simp only [hout b (by simp) x hxb, hout c (by simp) x hxc]

/-- 互いに素な台上の局所置換の合成は、各台上で元の置換と一致し、
すべての台の外では恒等置換である。したがって、台の合併が元の置換の
動く点を覆えば、合成は元の置換に戻る。 -/
theorem noncommProd_eq_of_disjoint_supports { β : Type* } [DecidableEq α] [DecidableEq β]
    (s : Finset β) (support : β → Finset α) (f : β → Equiv.Perm α)
    (comm : (s : Set β).Pairwise fun b c => Commute (f b) (f c))
    (hdisj : ∀ b ∈ s, ∀ c ∈ s, b ≠ c → Disjoint (support b) (support c))
    (hlocal : ∀ b ∈ s, ∀ x, x ∈ support b → f b x = σ x)
    (hout : ∀ b ∈ s, ∀ x, x ∉ support b → f b x = x)
    (hcover : ∀ x, σ x ≠ x ↔ ∃ b ∈ s, x ∈ support b) :
    s.noncommProd f comm = σ := by
  classical
  apply Equiv.ext
  intro x
  by_cases hx : σ x = x
  · have hfix : ∀ b ∈ s, f b x = x := by
      intro b hb
      apply hout b hb x
      intro hxb
      exact ((hcover x).mpr ⟨b, hb, hxb⟩) hx
    exact Finset.noncommProd_induction s f comm
      (fun g => g x = x)
      (fun g h hg hh => by simp only [Equiv.Perm.mul_apply, hh, hg])
      rfl hfix |>.trans hx.symm
  · obtain ⟨b, hb, hxb⟩ := (hcover x).mp hx
    let commErase : ((s.erase b : Finset β) : Set β).Pairwise
        (Function.onFun Commute f) :=
      fun _ hy _ hz hne => comm (s.mem_of_mem_erase hy) (s.mem_of_mem_erase hz) hne
    have herase : ((s.erase b).noncommProd f commErase) x = x := by
      apply Finset.noncommProd_induction (s.erase b) f commErase (fun g => g x = x)
      · intro g h hg hh
        simp only [Equiv.Perm.mul_apply, hh, hg]
      · rfl
      · intro c hc
        apply hout c (s.mem_of_mem_erase hc) x
        intro hxc
        have hcb : c ≠ b := (Finset.mem_erase.mp hc).1
        exact Finset.disjoint_left.mp (hdisj c (s.mem_of_mem_erase hc) b hb hcb) hxc hxb
    rw [← Finset.mul_noncommProd_erase s hb f comm]
    simp only [Equiv.Perm.mul_apply, herase]
    exact hlocal b hb x hxb

end Ising2DLambda.NecSuf.KacWard
