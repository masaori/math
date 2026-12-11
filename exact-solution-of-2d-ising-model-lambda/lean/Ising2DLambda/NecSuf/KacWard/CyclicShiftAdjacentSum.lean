/-
「巡回移動は隣接二項の整数の和を変えない」（`claim_cyclic_shift_adjacent_integer_sum`）の必要十分版。

本文と同じ手順で示す: `k` だけの移動は `-k` だけの移動を逆写像に持つので全単射であり、
次の添字へ進む移動（具体版では `+1`）と可換であり、全単射による添字の付け替えは有限和を変えない。
添字は有限の加法可換群、値は加法可換モノイドであればよい。
-/
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Group.Basic

namespace Ising2DLambda.NecSuf.KacWard

theorem permutedAdjacentSum_necSuf {ι M : Type*} [Fintype ι] [AddCommMonoid M]
    (next : ι → ι) (shift : Equiv.Perm ι)
    (hnext : ∀ j, shift (next j) = next (shift j)) (a : ι → ι → M) :
    (∑ j, a (shift j) (shift (next j))) = ∑ j, a j (next j) := by
  calc
    (∑ j, a (shift j) (shift (next j)))
        = ∑ j, a (shift j) (next (shift j)) := by
          apply Finset.sum_congr rfl
          intro j _
          rw [hnext j]
    _ = ∑ j, a j (next j) := Equiv.sum_comp shift (fun j => a j (next j))

/-- 本文の全体の手順: `k` だけの移動を、`-k` だけの移動を逆写像とする全単射として立て、
次の添字へ進む移動 `+step` との可換性と添字の付け替えへ渡す。 -/
theorem cyclicShiftAdjacentSum_necSuf {ι M : Type*} [Fintype ι] [AddCommGroup ι]
    [AddCommMonoid M] (step k : ι) (a : ι → ι → M) :
    (∑ j, a (j + k) ((j + step) + k)) = ∑ j, a j (j + step) := by
  -- `-k` だけの移動は `k` だけの移動の逆写像
  let shift : Equiv.Perm ι :=
    { toFun := fun j => j + k
      invFun := fun j => j + -k
      left_inv := fun j => by simp only [add_neg_cancel_right]
      right_inv := fun j => by simp only [neg_add_cancel_right] }
  -- 次の添字へ進む移動との可換性
  have hnext : ∀ j, shift (j + step) = shift j + step := fun j => add_right_comm j step k
  exact permutedAdjacentSum_necSuf (fun j => j + step) shift hnext a

end Ising2DLambda.NecSuf.KacWard
