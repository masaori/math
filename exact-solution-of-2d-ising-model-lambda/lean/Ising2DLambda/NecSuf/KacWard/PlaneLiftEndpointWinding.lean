/-
「持ち上げの終点は始点と巻き付きベクトルの L 倍だけ違う」（`claim_plane_lift_endpoint_winding`）の
必要十分版。

本文の証明の段を、二つの加法可換群の直積に値をとる持ち上げについて同じ順に辿る。
1. 行の成分: 持ち上げの漸化式を足し合わせ、変位の和を引用する等式（`hrow`）で置き換える。
2. 列の成分: 同じ。
3. 二つの成分の等式から、組としての等式を得る。
整数であること・`L` 倍の形は使わない。変位の成分ごとの和の値は、本文が引く
`claim_closed_walk_plane_displacement` の結論なので仮定（`hrow`・`hcol`）で受ける。
-/
import Mathlib

namespace Ising2DLambda.NecSuf.KacWard

open BigOperators

/- 二つの成分で同じ漸化式の和（`htelescope`）を使うため、二つの群を同じ宇宙に置く。 -/
universe u

/-- `claim_plane_lift_endpoint_winding` の必要十分版。 -/
theorem plane_lift_endpoint_winding_necSuf {G H : Type u} [AddCommGroup G] [AddCommGroup H]
    (n : ℕ) (p : Fin (n + 1) → G × H) (d : Fin n → G × H)
    (hstep : ∀ k : Fin n, p k.succ = p k.castSucc + d k)
    (W : G × H)
    (hrow : ∑ k : Fin n, (d k).1 = W.1) (hcol : ∑ k : Fin n, (d k).2 = W.2) :
    p (Fin.last n) = p 0 + W := by
  -- 漸化式の有限個の和: 一つの成分 `q` について `q (last) = q 0 + Σ e k`
  have htelescope : ∀ {A : Type u} [AddCommGroup A] (q : Fin (n + 1) → A) (e : Fin n → A),
      (∀ k : Fin n, q k.succ = q k.castSucc + e k) →
      q (Fin.last n) = q 0 + ∑ k : Fin n, e k := by
    intro A _ q e hq
    have hsum : (∑ k : Fin n, e k) = q (Fin.last n) - q 0 := by
      calc
        _ = ∑ k : Fin n, (q k.succ - q k.castSucc) := by
          apply Finset.sum_congr rfl
          intro k _
          rw [hq k, add_sub_cancel_left]
        _ = ∑ k ∈ Finset.range n,
            (q (Fin.ofNat (n + 1) (k + 1)) - q (Fin.ofNat (n + 1) k)) := by
          rw [← Fin.sum_univ_eq_sum_range]
          apply Finset.sum_congr rfl
          intro k _
          congr 1 <;> apply congrArg q <;> apply Fin.ext <;>
            simp [Fin.ofNat, Nat.mod_eq_of_lt, k.isLt, Nat.lt_succ_of_lt k.isLt]
        _ = q (Fin.last n) - q 0 := by
          have ht := Finset.sum_range_sub (fun k : ℕ => q (Fin.ofNat (n + 1) k)) n
          have hlast : Fin.ofNat (n + 1) n = Fin.last n := by
            apply Fin.ext
            simp [Fin.ofNat]
          have hzero : Fin.ofNat (n + 1) 0 = 0 := by
            apply Fin.ext
            simp [Fin.ofNat]
          simpa only [hlast, hzero] using ht
    rw [hsum, add_sub_cancel]
  -- 段 1: 行の成分
  have hfst : (p (Fin.last n)).1 = (p 0).1 + W.1 := by
    rw [htelescope (fun k => (p k).1) (fun k => (d k).1)
      (fun k => congrArg Prod.fst (hstep k)), hrow]
  -- 段 2: 列の成分
  have hsnd : (p (Fin.last n)).2 = (p 0).2 + W.2 := by
    rw [htelescope (fun k => (p k).2) (fun k => (d k).2)
      (fun k => congrArg Prod.snd (hstep k)), hcol]
  -- 段 3: 成分ごとの加法
  exact Prod.ext hfst hsnd

end Ising2DLambda.NecSuf.KacWard
