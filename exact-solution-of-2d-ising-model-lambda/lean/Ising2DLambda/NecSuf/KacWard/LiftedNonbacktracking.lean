/-
「持ち上げた隣接二歩は引き返さない」（`claim_lifted_steps_do_not_reverse`）の必要十分版。

本文と同じ手順で示す: 逆ベクトルなら単位ベクトルの `-u(q) = u(q+2)` と単射性から方向が二つ進み、
後続辺の始点は前の辺の終点すなわち反転辺の始点で、反転辺の方向も二つ進む（`claim_reversal_direction_shift`）
ので、始点と方向の単射性（`claim_source_direction_bijection`）から後続辺は反転辺に等しく、直ちに引き返さない
後続辺であることに反する。辺・頂点の型は任意、方向は `ZMod 4`、変位は加法群であればよい。
-/
import Mathlib.Data.ZMod.Basic

namespace Ising2DLambda.NecSuf.KacWard

theorem adjacentSteps_not_opposite {G : Type*} [AddGroup G]
    (u : ZMod 4 → G)
    (hinj : Function.Injective u)
    (hneg : ∀ d, u (d + 2) = -u d)
    (a b : ZMod 4) (hnotreverse : b ≠ a + 2) :
    u b ≠ -u a := by
  intro hopposite
  have heq : u b = u (a + 2) := hopposite.trans (hneg a).symm
  exact hnotreverse (hinj heq)

/-- 本文の全体の手順。 -/
theorem lifted_steps_do_not_reverse_necSuf {E V G : Type*} [AddGroup G]
    (src tgt : E → V) (dir : E → ZMod 4) (rev : E → E) (u : ZMod 4 → G)
    (hinj : Function.Injective u) (hneg : ∀ d, u (d + 2) = -u d)
    (hrevSource : ∀ e, src (rev e) = tgt e) (hrevDir : ∀ e, dir (rev e) = dir e + 2)
    (hsd : ∀ e f, src e = src f → dir e = dir f → e = f)
    (e f : E) (hsucc : tgt e = src f) (hnotrev : f ≠ rev e) :
    u (dir f) ≠ -u (dir e) := by
  apply adjacentSteps_not_opposite u hinj hneg
  intro hdir
  exact hnotrev (hsd f (rev e) (by rw [hrevSource]; exact hsucc.symm)
    (by rw [hrevDir]; exact hdir))

end Ising2DLambda.NecSuf.KacWard
