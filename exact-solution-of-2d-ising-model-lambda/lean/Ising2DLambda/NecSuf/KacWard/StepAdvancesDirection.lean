import Mathlib.Data.ZMod.Basic

/-
必要十分版。有向辺の型 `E`、頂点の型 `V`、始点・終点 `src tgt : E → V`、方向番号
`dir : E → ZMod 4`、反転 `rev : E → E` だけを置く。仮定は次の三つと、後続辺の条件である。

- `hsrcRev`: `src (rev e) = tgt e`（反転と有向辺の端点の定義から従う基本の性質）。
- `hdirRev`: `dir (rev e) = dir e + 2`（本文が引く `claim_reversal_direction_shift`）。
- `hinj`: 始点と方向番号の組を取る写像は単射（本文が引く `claim_source_direction_bijection`）。
- `hsrc`・`hne`: `f` が `e` の後続辺であること（`def_nonbacktracking_successors` の定義式）。

本文の証明の第一段「`dir f ≠ dir e + 2`」（背理法）は、これらから証明の中で示す。
-/

namespace Ising2DLambda.NecSuf.KacWard

/-- 本文の背理法の段: 後続辺の方向番号は、元の辺の方向番号に 2 を足したものではない。 -/
theorem successor_direction_ne_add_two_necSuf {E V : Type*}
    (src tgt : E → V) (dir : E → ZMod 4) (rev : E → E)
    (hsrcRev : ∀ e, src (rev e) = tgt e)
    (hdirRev : ∀ e, dir (rev e) = dir e + 2)
    (hinj : Function.Injective (fun e => (src e, dir e)))
    (e f : E) (hsrc : src f = tgt e) (hne : f ≠ rev e) :
    dir f ≠ dir e + 2 := by
  intro h
  -- src(f) = tgt(e) = src(ι(e))、dir(f) = dir(e) + 2 = dir(ι(e))
  have hs : src f = src (rev e) := hsrc.trans (hsrcRev e).symm
  have hd : dir f = dir (rev e) := h.trans (hdirRev e).symm
  exact hne (hinj (Prod.ext hs hd))

/-- `claim_step_advances_direction` の必要十分版。後続辺 `f` の方向番号は、
三値の回転数表の値だけ `e` の方向番号から進む。 -/
theorem step_advances_direction_necSuf {E V : Type*}
    (src tgt : E → V) (dir : E → ZMod 4) (rev : E → E)
    (hsrcRev : ∀ e, src (rev e) = tgt e)
    (hdirRev : ∀ e, dir (rev e) = dir e + 2)
    (hinj : Function.Injective (fun e => (src e, dir e)))
    (e f : E) (hsrc : src f = tgt e) (hne : f ≠ rev e) :
    dir f = dir e + ((if dir f = dir e then (0 : ℤ)
      else if dir f = dir e + 1 then 1
      else if dir f = dir e - 1 then -1 else 0) : ZMod 4) := by
  have hreverse : dir f ≠ dir e + 2 :=
    successor_direction_ne_add_two_necSuf src tgt dir rev hsrcRev hdirRev hinj e f hsrc hne
  -- ZMod 4 の元は a, a+1, a-1, a+2 の四つで尽くされる。
  have hcases : ∀ a b : ZMod 4, b = a ∨ b = a + 1 ∨ b = a - 1 ∨ b = a + 2 := by decide
  rcases hcases (dir e) (dir f) with h | h | h | h
  · simp [h]
  · simp [h]
  · simp [h, sub_eq_add_neg] <;> decide
  · exact (hreverse h).elim

/-- 逆向きに巡った隣接二歩 `(ι(f), ι(e))` の回転数表の値は、`(e, f)` の値の符号を変えたもの。
方向番号の差は `claim_reversal_direction_shift` で `+2` が打ち消し合う。 -/
theorem reversed_pair_turn_sign_necSuf {E V : Type*}
    (src tgt : E → V) (dir : E → ZMod 4) (rev : E → E)
    (hsrcRev : ∀ e, src (rev e) = tgt e)
    (hdirRev : ∀ e, dir (rev e) = dir e + 2)
    (hinj : Function.Injective (fun e => (src e, dir e)))
    (e f : E) (hsrc : src f = tgt e) (hne : f ≠ rev e) :
    (if dir (rev e) = dir (rev f) then (0 : ℤ)
      else if dir (rev e) = dir (rev f) + 1 then 1
      else if dir (rev e) = dir (rev f) - 1 then -1 else 0) =
    -(if dir f = dir e then (0 : ℤ)
      else if dir f = dir e + 1 then 1
      else if dir f = dir e - 1 then -1 else 0) := by
  have hreverse : dir f ≠ dir e + 2 :=
    successor_direction_ne_add_two_necSuf src tgt dir rev hsrcRev hdirRev hinj e f hsrc hne
  rw [hdirRev e, hdirRev f]
  generalize dir e = a at *
  generalize dir f = b at *
  fin_cases a <;> fin_cases b <;> simp_all <;> decide

end Ising2DLambda.NecSuf.KacWard
