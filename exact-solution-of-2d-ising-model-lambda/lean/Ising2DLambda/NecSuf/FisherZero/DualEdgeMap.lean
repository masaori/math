/-
「双対辺写像は全単射である」の必要十分版。

具体版と同じ手順（横向き辺 `(i,j)` を縦向き辺 `(i,j+c)` へ、縦向き辺 `(i,j)` を横向き辺 `(i+c,j)` へ送り、
逆向きの写像を `-c` で作って四つの往復を座標の加減で確かめ、両側逆写像から全単射を得る）を、次の構造だけで行う。
- 座標の型 `G` は加法群で、ずらす量 `c : G`。四つの往復は `(j + c) - c = j`、`(i - c) + c = i` だけを使う。
  `ℤ/Lℤ` であること、`c = 1` であること、有限性は使わない。
- 辺の型 `E` と、座標の対から辺への番号付け `enc` と、その逆 `dec`（二つの往復律）。
-/
import Mathlib.Algebra.Group.Basic
import Mathlib.Logic.Function.Basic

namespace Ising2DLambda.NecSuf.FisherZero

/-- 双対辺の座標: 横向き `(i,j)` を縦向き `(i,j+c)` へ、縦向き `(i,j)` を横向き `(i+c,j)` へ送る。 -/
def dualCoord {G : Type*} [AddGroup G] (c : G) : (G × G) ⊕ (G × G) → (G × G) ⊕ (G × G)
  | Sum.inl (i, j) => Sum.inr (i, j + c)
  | Sum.inr (i, j) => Sum.inl (i + c, j)

/-- 逆向きの座標: 横向き `(i,j)` を縦向き `(i-c,j)` へ、縦向き `(i,j)` を横向き `(i,j-c)` へ送る。 -/
def dualCoordInv {G : Type*} [AddGroup G] (c : G) : (G × G) ⊕ (G × G) → (G × G) ⊕ (G × G)
  | Sum.inl (i, j) => Sum.inr (i - c, j)
  | Sum.inr (i, j) => Sum.inl (i, j - c)

theorem dual_edge_map_bijective_necSuf {G E : Type*} [AddGroup G] (c : G)
    (enc : (G × G) ⊕ (G × G) → E) (dec : E → (G × G) ⊕ (G × G))
    (hdec_enc : ∀ p, dec (enc p) = p) (henc_dec : ∀ e, enc (dec e) = e) :
    Function.Bijective (fun e => enc (dualCoord c (dec e))) := by
  let δ : E → E := fun e => enc (dualCoord c (dec e))
  let η : E → E := fun e => enc (dualCoordInv c (dec e))
  -- 座標での往復（横向き辺・縦向き辺の二つずつ）。
  have hcoord_left : ∀ p, dualCoordInv c (dualCoord c p) = p := by
    rintro (⟨i, j⟩ | ⟨i, j⟩)
    · calc dualCoordInv c (dualCoord c (Sum.inl (i, j)))
          = dualCoordInv c (Sum.inr (i, j + c)) := rfl
        _ = Sum.inl (i, (j + c) - c) := rfl
        _ = Sum.inl (i, j) := by rw [add_sub_cancel_right]
    · calc dualCoordInv c (dualCoord c (Sum.inr (i, j)))
          = dualCoordInv c (Sum.inl (i + c, j)) := rfl
        _ = Sum.inr ((i + c) - c, j) := rfl
        _ = Sum.inr (i, j) := by rw [add_sub_cancel_right]
  have hcoord_right : ∀ p, dualCoord c (dualCoordInv c p) = p := by
    rintro (⟨i, j⟩ | ⟨i, j⟩)
    · calc dualCoord c (dualCoordInv c (Sum.inl (i, j)))
          = dualCoord c (Sum.inr (i - c, j)) := rfl
        _ = Sum.inl ((i - c) + c, j) := rfl
        _ = Sum.inl (i, j) := by rw [sub_add_cancel]
    · calc dualCoord c (dualCoordInv c (Sum.inr (i, j)))
          = dualCoord c (Sum.inl (i, j - c)) := rfl
        _ = Sum.inr (i, (j - c) + c) := rfl
        _ = Sum.inr (i, j) := by rw [sub_add_cancel]
  -- 辺での往復。
  have hleft : ∀ e, η (δ e) = e := by
    intro e
    calc η (δ e) = enc (dualCoordInv c (dec (enc (dualCoord c (dec e))))) := rfl
      _ = enc (dualCoordInv c (dualCoord c (dec e))) := by rw [hdec_enc]
      _ = enc (dec e) := by rw [hcoord_left]
      _ = e := henc_dec e
  have hright : ∀ e, δ (η e) = e := by
    intro e
    calc δ (η e) = enc (dualCoord c (dec (enc (dualCoordInv c (dec e))))) := rfl
      _ = enc (dualCoord c (dualCoordInv c (dec e))) := by rw [hdec_enc]
      _ = enc (dec e) := by rw [hcoord_right]
      _ = e := henc_dec e
  -- 両側逆写像から全単射。
  constructor
  · intro x x' h
    calc
      x = η (δ x) := (hleft x).symm
      _ = η (δ x') := congrArg η h
      _ = x' := hleft x'
  · intro y
    exact ⟨η y, hright y⟩

end Ising2DLambda.NecSuf.FisherZero
