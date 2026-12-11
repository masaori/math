/-
「接触点分割の循環総回転数のずれは、交換した二接続の回転数差に等しい」
（`claim_contact_split_turning_update`）の必要十分版。

具体版（`contactSplitWalkA_cyclicTotalTurning`・`contactSplitWalkB_cyclicTotalTurning`・
`contact_split_walk_turning_update`）と同じ手順で示す。
- `cyclicStepSum_segment_necSuf`: 本文の二つの準備。区間の辺列の循環総回転数を、位置の和から
  添字の和へ移す（内部の位置では `ν(r) = σ(r)`、閉じる位置では `ν(l) = σ(k)` または `ν(k) = σ(l)`）。
  本文は `γ_B` の準備を `l < m` と `l = m` に分けるが、具体版と同じく、区間の各位置の次の添字が
  巡回後続であること `hstep` で二つの場合を一度に扱う。
- `two_point_sum_difference_necSuf`: 有限和から `k, l` の二項を分け、残りの項が一致することから差を得る段。
- `contact_split_turning_update_necSuf`: 二つの準備と、`A` と補集合への互いに素な有限和の分割を合わせる。

格子・向き付き辺・非後退性・閉性は使わない。残した構造と、その理由:
- 添字の集合 `ι` は有限で等号が決定可能（有限和と、`k, l` の二項を分ける操作に要る）。
- 辺 `e : ι → E`、巡回後続 `σ : ι → ι`、交換後の出辺 `f : ι → E` は、`f k = e (σ l)`、`f l = e (σ k)`、
  他の添字で `f r = e (σ r)` であることだけを使う。
- 一歩の回転数 `τ : E → E → ℤ` は任意の関数でよい（整数の加法と減法だけを使う）。
- 区間の位置から添字への写像は単射で、像が `A`（`γ_A` 側）と補集合（`γ_B` 側）である。単射性は
  位置の和を像の和へ移す段に、像は相手の端の添字が区間に現れないことと和の分割に要る。
-/
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic.Abel

namespace Ising2DLambda.NecSuf.KacWard

open scoped BigOperators
open Finset

/-- 辺列 `w` の循環総回転数（`def_total_turning` の和に、末辺から先頭辺への一歩を足したもの）。 -/
def cyclicStepSum {E : Type*} (τ : E → E → ℤ) {n : ℕ} (w : Fin (n + 1) → E) : ℤ :=
  (∑ j : Fin n, τ (w j.castSucc) (w j.succ)) + τ (w (Fin.last n)) (w 0)

/-- 本文の準備（`γ_A` と `γ_B` に共通）: 区間 `idx` の辺列の循環総回転数は、像 `S` の上の
`τ(e_r, f_r)` の和である。区間の末の添字を `p`、先頭の添字を `σ q` とし、`{p, q} = {k, l}` で、
`q` は区間に現れない。 -/
theorem cyclicStepSum_segment_necSuf {ι E : Type*} [DecidableEq ι]
    (e f : ι → E) (τ : E → E → ℤ) (σ : ι → ι) {k l : ι}
    (hf_k : f k = e (σ l)) (hf_l : f l = e (σ k))
    (hf_other : ∀ r, r ≠ k → r ≠ l → f r = e (σ r))
    {n : ℕ} (idx : Fin (n + 1) → ι) (hinj : Function.Injective idx)
    (hstep : ∀ j : Fin n, idx j.succ = σ (idx j.castSucc))
    (p q : ι) (hpq : (p = l ∧ q = k) ∨ (p = k ∧ q = l))
    (hlast : idx (Fin.last n) = p) (hfirst : idx 0 = σ q) (hq : ∀ j, idx j ≠ q)
    (S : Finset ι) (himage : univ.image idx = S) :
    cyclicStepSum τ (fun j => e (idx j)) = ∑ r ∈ S, τ (e r) (f r) := by
  -- 閉じる位置: `ν(p) = σ(q)`。
  have hfp : f p = e (σ q) := by
    rcases hpq with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    · exact hf_l
    · exact hf_k
  -- 内部の位置: 添字は `p` でも `q` でもないので `ν(r) = σ(r)` で、それが次の位置の添字である。
  have hinner : ∀ j : Fin n, τ (e (idx j.castSucc)) (e (idx j.succ)) =
      τ (e (idx j.castSucc)) (f (idx j.castSucc)) := by
    intro j
    have hp : idx j.castSucc ≠ p := by
      rw [← hlast]
      intro h
      exact Fin.castSucc_lt_last j |>.ne (hinj h)
    have hqj := hq j.castSucc
    have hother : f (idx j.castSucc) = e (σ (idx j.castSucc)) := by
      rcases hpq with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
      · exact hf_other _ hqj hp
      · exact hf_other _ hp hqj
    rw [hother, hstep j]
  have hclose : τ (e (idx (Fin.last n))) (e (idx 0)) =
      τ (e (idx (Fin.last n))) (f (idx (Fin.last n))) := by
    rw [hfirst, hlast, hfp]
  calc cyclicStepSum τ (fun j => e (idx j))
      = (∑ j : Fin n, τ (e (idx j.castSucc)) (f (idx j.castSucc)))
          + τ (e (idx (Fin.last n))) (f (idx (Fin.last n))) := by
        unfold cyclicStepSum
        rw [Finset.sum_congr rfl (fun j _ => hinner j), hclose]
    _ = ∑ j : Fin (n + 1), τ (e (idx j)) (f (idx j)) := by
        rw [Fin.sum_univ_castSucc]
    _ = ∑ r ∈ univ.image idx, τ (e r) (f r) := by
        rw [Finset.sum_image (fun x _ y _ h => hinj h)]
    _ = ∑ r ∈ S, τ (e r) (f r) := by
        rw [himage]

/-- 有限和の二項だけを更新したとき、全体の差は二項の和の差に等しい
（本文の「有限和から `k, l` の二項を分ける操作」と「`ℤ` の加法と減法」）。 -/
theorem two_point_sum_difference_necSuf {ι : Type*} [DecidableEq ι] (s : Finset ι)
    (old updated : ι → ℤ) {k l : ι} (hk : k ∈ s) (hl : l ∈ s) (hkl : k ≠ l)
    (hother : ∀ r ∈ s, r ≠ k → r ≠ l → updated r = old r) :
    (∑ r ∈ s, updated r) - (∑ r ∈ s, old r) =
      (updated k + updated l) - (old k + old l) := by
  have hlErase : l ∈ s.erase k := Finset.mem_erase.mpr ⟨Ne.symm hkl, hl⟩
  have hrest : ∑ r ∈ (s.erase k).erase l, updated r = ∑ r ∈ (s.erase k).erase l, old r := by
    apply Finset.sum_congr rfl
    intro r hr
    have hrEraseL : r ∈ s.erase k := Finset.mem_of_mem_erase hr
    exact hother r (Finset.mem_of_mem_erase hrEraseL)
      (Finset.ne_of_mem_erase hrEraseL) (Finset.ne_of_mem_erase hr)
  rw [← Finset.sum_erase_add _ updated hk, ← Finset.sum_erase_add _ updated hlErase,
    ← Finset.sum_erase_add _ old hk, ← Finset.sum_erase_add _ old hlErase, hrest]
  abel

/-- `t_∘(γ_A) + t_∘(γ_B) − t_∘(γ)` は、交換した二接続の回転数差に等しい。 -/
theorem contact_split_turning_update_necSuf {ι E : Type*} [Fintype ι] [DecidableEq ι]
    (e f : ι → E) (τ : E → E → ℤ) (σ : ι → ι) {k l : ι} (hkl : k ≠ l)
    (hf_k : f k = e (σ l)) (hf_l : f l = e (σ k))
    (hf_other : ∀ r, r ≠ k → r ≠ l → f r = e (σ r)) (A : Finset ι)
    {nA : ℕ} (idxA : Fin (nA + 1) → ι) (hinjA : Function.Injective idxA)
    (hstepA : ∀ j : Fin nA, idxA j.succ = σ (idxA j.castSucc))
    (hlastA : idxA (Fin.last nA) = l) (hfirstA : idxA 0 = σ k)
    (himageA : univ.image idxA = A)
    {nB : ℕ} (idxB : Fin (nB + 1) → ι) (hinjB : Function.Injective idxB)
    (hstepB : ∀ j : Fin nB, idxB j.succ = σ (idxB j.castSucc))
    (hlastB : idxB (Fin.last nB) = k) (hfirstB : idxB 0 = σ l)
    (himageB : univ.image idxB = Aᶜ) :
    cyclicStepSum τ (fun j => e (idxA j)) + cyclicStepSum τ (fun j => e (idxB j))
        - ∑ r, τ (e r) (e (σ r)) =
      (τ (e k) (e (σ l)) + τ (e l) (e (σ k))) - (τ (e k) (e (σ k)) + τ (e l) (e (σ l))) := by
  -- `l ∈ A`（`γ_A` の末の添字）と `k ∉ A`（`γ_B` の末の添字）。
  have hlA : l ∈ A := by
    rw [← himageA, ← hlastA]
    exact Finset.mem_image_of_mem _ (Finset.mem_univ _)
  have hkA : k ∉ A := by
    have h : k ∈ Aᶜ := by
      rw [← himageB, ← hlastB]
      exact Finset.mem_image_of_mem _ (Finset.mem_univ _)
    exact Finset.mem_compl.mp h
  -- 第一の準備: `t_∘(γ_A) = Σ_{r ∈ A} τ(e_r, f_r)`。
  have hA := cyclicStepSum_segment_necSuf e f τ σ hf_k hf_l hf_other idxA hinjA hstepA l k
    (Or.inl ⟨rfl, rfl⟩) hlastA hfirstA
    (fun j h => hkA (by rw [← himageA, ← h]; exact Finset.mem_image_of_mem _ (Finset.mem_univ _)))
    A himageA
  -- 第二の準備: `t_∘(γ_B) = Σ_{r ∈ B} τ(e_r, f_r)`。
  have hB := cyclicStepSum_segment_necSuf e f τ σ hf_k hf_l hf_other idxB hinjB hstepB k l
    (Or.inr ⟨rfl, rfl⟩) hlastB hfirstB
    (fun j h => Finset.mem_compl.mp
      (by rw [← himageB, ← h]; exact Finset.mem_image_of_mem _ (Finset.mem_univ _)) hlA)
    Aᶜ himageB
  calc cyclicStepSum τ (fun j => e (idxA j)) + cyclicStepSum τ (fun j => e (idxB j))
        - ∑ r, τ (e r) (e (σ r))
      = (∑ r ∈ A, τ (e r) (f r) + ∑ r ∈ Aᶜ, τ (e r) (f r)) - ∑ r, τ (e r) (e (σ r)) := by
        rw [hA, hB]
    _ = ∑ r, τ (e r) (f r) - ∑ r, τ (e r) (e (σ r)) := by
        rw [Finset.sum_add_sum_compl]
    _ = (τ (e k) (f k) + τ (e l) (f l)) - (τ (e k) (e (σ k)) + τ (e l) (e (σ l))) :=
        two_point_sum_difference_necSuf univ (fun r => τ (e r) (e (σ r))) (fun r => τ (e r) (f r))
          (Finset.mem_univ k) (Finset.mem_univ l) hkl
          (fun r _ hrk hrl => by simp only [hf_other r hrk hrl])
    _ = (τ (e k) (e (σ l)) + τ (e l) (e (σ k))) - (τ (e k) (e (σ k)) + τ (e l) (e (σ l))) := by
        rw [hf_k, hf_l]

end Ising2DLambda.NecSuf.KacWard
