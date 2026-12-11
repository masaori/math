/-
「短い対に現れる回転位相は零でない」（`claim_short_pair_rotation_phase_nonzero`）の必要十分版。

本文と同じ手順で示す: 始点と方向が辺を一意に定めること（`claim_source_direction_bijection`）から
同じ始点の相異なる辺の方向は異なり、反転は方向を二つ進める（`claim_reversal_direction_shift`）ので、
反転辺の方向との差は `ℤ/4ℤ` の四元から一つを除いた `0, 1, -1` に限る。回転位相の定義の三つの場合で
値は `1, z, z⁻¹` で、`z⁴ = -1` から `z ≠ 0`、体の非零元の逆元も非零である。
辺・始点の型は任意でよく、方向は四元の `ZMod 4`、値は体であればよい。
-/
import Mathlib

namespace Ising2DLambda.NecSuf.KacWard

/-- 三値の位相は、根が零でなければ零でない。 -/
theorem three_value_phase_ne_zero {F : Type*} [Field F] (z r : F)
    (hz : z ≠ 0) (hr : r = 1 ∨ r = z ∨ r = z⁻¹) : r ≠ 0 := by
  rcases hr with h | h | h
  · rw [h]
    exact one_ne_zero
  · rw [h]
    exact hz
  · rw [h]
    exact inv_ne_zero hz

/-- 本文の全体の手順。 -/
theorem short_pair_rotation_phase_necSuf {E S F : Type*} [Field F]
    (src : E → S) (dir : E → ZMod 4) (rev : E → E) (phase : E → E → F) (z : F)
    (hinj : ∀ e f : E, src e = src f → dir e = dir f → e = f)
    (hrev : ∀ e : E, dir (rev e) = dir e + 2)
    (hphase : ∀ a b : E, phase a b =
      if dir b = dir a then 1
      else if dir b = dir a + 1 then z
      else if dir b = dir a - 1 then z⁻¹
      else 0)
    (hz : z ^ 4 = -1) (e f : E) (hsrc : src e = src f) (hne : e ≠ f) :
    (phase (rev e) f = 1 ∨ phase (rev e) f = z ∨ phase (rev e) f = z⁻¹) ∧
      phase (rev e) f ≠ 0 := by
  -- 同じ始点の相異なる辺の方向は異なる
  have hdir : dir f ≠ dir e := fun h => hne (hinj e f hsrc h.symm)
  -- 反転辺の方向との差は 0, 1, -1 のいずれか
  have hcases : ∀ a b : ZMod 4, b ≠ a →
      b = a + 2 ∨ b = a + 2 + 1 ∨ b = a + 2 - 1 := by decide
  have hsep1 : ∀ a : ZMod 4, a + 2 + 1 ≠ a + 2 := by decide
  have hsep2 : ∀ a : ZMod 4, a + 2 - 1 ≠ a + 2 := by decide
  have hsep3 : ∀ a : ZMod 4, a + 2 - 1 ≠ a + 2 + 1 := by decide
  have hthree : phase (rev e) f = 1 ∨ phase (rev e) f = z ∨ phase (rev e) f = z⁻¹ := by
    rw [hphase, hrev]
    rcases hcases (dir e) (dir f) hdir with h | h | h
    · left
      rw [if_pos h]
    · right; left
      have h0 : dir f ≠ dir e + 2 := by rw [h]; exact hsep1 _
      rw [if_neg h0, if_pos h]
    · right; right
      have h0 : dir f ≠ dir e + 2 := by rw [h]; exact hsep2 _
      have h1 : dir f ≠ dir e + 2 + 1 := by rw [h]; exact hsep3 _
      rw [if_neg h0, if_neg h1, if_pos h]
  -- `z⁴ = -1` から `z ≠ 0`
  have hz0 : z ≠ 0 := by
    intro h
    rw [h] at hz
    norm_num at hz
  exact ⟨hthree, three_value_phase_ne_zero z _ hz0 hthree⟩

end Ising2DLambda.NecSuf.KacWard
