/-
「Pfaffian は標識付き完全マッチングの和へ展開する」の必要十分版。
本文の三段（成分を二寄与の差に書く、昇順対の有限集合についての帰納による積の展開、
完全マッチングの有限和への代入と符号因子の分配）を、次の一般の対象で行う。

* 完全マッチングの代わりに任意の有限型 M、昇順対集合の代わりに各 m の有限集合 P m、
  符号因子の代わりに任意の c : M → R を置く。完全マッチングであることも符号が ±1 であることも使わない。
* 成分 A は二寄与の差 long − short であることだけを仮定 hA で受ける。これは本文が引く成分の式
  （claim_gauged_terminal_matrix_entries を二つの条件で分配したもの）で、具体の行列の形に依る。
* 係数は可換環 R。帰納段の −short の符号に減法が要る。
-/
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Group.Finset.Powerset
import Mathlib.Tactic.Ring

namespace Ising2DLambda.NecSuf.KacWard

open Finset

/-- 本文の帰納による積の展開。短い寄与を選ぶ対の集合は昇順対の有限集合の部分集合である。 -/
theorem taggedProductExpansion {ι R : Type*} [DecidableEq ι] [CommRing R]
    (s : Finset ι) (long short : ι → R) :
    (∏ p ∈ s, (long p - short p)) =
      ∑ t ∈ s.powerset,
        (-1 : R) ^ t.card * (∏ p ∈ s \ t, long p) * (∏ p ∈ t, short p) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | @insert a s ha ih =>
    rw [Finset.prod_insert ha, Finset.sum_powerset_insert ha]
    have hnot (t : Finset ι) (ht : t ∈ s.powerset) : a ∉ t :=
      Finset.notMem_of_mem_powerset_of_notMem ht ha
    have hleft (t : Finset ι) (ht : t ∈ s.powerset) :
        (-1 : R) ^ t.card * (∏ p ∈ insert a s \ t, long p) * (∏ p ∈ t, short p) =
        long a * ((-1 : R) ^ t.card * (∏ p ∈ s \ t, long p) * (∏ p ∈ t, short p)) := by
      have hd : insert a s \ t = insert a (s \ t) := by
        ext x
        by_cases hx : x = a
        · simp [hx, hnot t ht]
        · simp [hx]
      rw [hd, Finset.prod_insert (by simp [ha])]
      ring
    have hright (t : Finset ι) (ht : t ∈ s.powerset) :
        (-1 : R) ^ (insert a t).card *
          (∏ p ∈ insert a s \ insert a t, long p) *
          (∏ p ∈ insert a t, short p) =
        -short a * ((-1 : R) ^ t.card * (∏ p ∈ s \ t, long p) * (∏ p ∈ t, short p)) := by
      have hd : insert a s \ insert a t = s \ t := by
        ext x
        by_cases hx : x = a
        · simp [hx, ha]
        · simp [hx]
      rw [hd, Finset.card_insert_of_notMem (hnot t ht), Finset.prod_insert (hnot t ht)]
      simp [pow_succ]
      ring
    rw [Finset.sum_congr rfl hleft, Finset.sum_congr rfl hright]
    rw [← Finset.mul_sum, ← Finset.mul_sum, ← ih]
    ring

/-- 本文の主張の式。各 m の積へ成分の式 hA と積の展開を代入し、内側の和へ c m を分配する。 -/
theorem tagged_matching_expansion_necSuf {M ι R : Type*} [Fintype M] [DecidableEq ι]
    [CommRing R] (P : M → Finset ι) (c : M → R) (A long short : ι → R)
    (hA : ∀ p, A p = long p - short p) :
    (∑ m, c m * ∏ p ∈ P m, A p) =
      ∑ m, ∑ t ∈ (P m).powerset,
        c m * ((-1 : R) ^ t.card * (∏ p ∈ P m \ t, long p) * (∏ p ∈ t, short p)) := by
  apply Finset.sum_congr rfl
  intro m _
  calc
    c m * ∏ p ∈ P m, A p = c m * ∏ p ∈ P m, (long p - short p) := by
      rw [Finset.prod_congr rfl (fun p _ => hA p)]
    _ = c m * ∑ t ∈ (P m).powerset,
          (-1 : R) ^ t.card * (∏ p ∈ P m \ t, long p) * (∏ p ∈ t, short p) := by
      rw [taggedProductExpansion]
    _ = ∑ t ∈ (P m).powerset,
          c m * ((-1 : R) ^ t.card * (∏ p ∈ P m \ t, long p) * (∏ p ∈ t, short p)) :=
      Finset.mul_sum _ _ _

end Ising2DLambda.NecSuf.KacWard
