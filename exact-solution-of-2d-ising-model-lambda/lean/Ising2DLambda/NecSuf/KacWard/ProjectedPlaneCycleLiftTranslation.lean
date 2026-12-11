/-
「射影の平面持ち上げは元の平面閉路の平行移動で巻き付きは零である」
（`claim_projected_plane_cycle_lift_translation`）の必要十分版。

本文の証明の段（各歩の変位の四つの場合・持ち上げの帰納法・終点の一致・巻き付き数を零へ戻す段）を
そのまま辿る。点は零因子を持たない環 `R` の組 `R × R`、射影辺の型 `P` は任意である。仮定は次のとおり。

- `hunit`: 元の路の各歩は四つの単位歩のいずれか（主張の仮定「閉単位格子路」）。
- `hδ₀`〜`hδ₃`: 単位歩 `u` で射影した辺の平面変位は `u`（`def_plane_unit_path_torus_projection` と
  `def_plane_displacement` の定義式をそれぞれの場合で合わせたもの）。
- `hlift`: 持ち上げの漸化式（`def_plane_lift` の定義式）。
- `hclosed`: 元の路が閉じること（主張の仮定）。
- `hendpoint`: 持ち上げの終点は始点に `(L w_v, L w_h)` を足したもの（本文が引く `claim_plane_lift_endpoint_winding`）。
- `hL`: `L ≠ 0`（`L ≥ 1` という具体の対象の性質）。
-/
import Mathlib.Tactic

namespace Ising2DLambda.NecSuf.KacWard

/-- 射影の平面持ち上げは元の閉路の平行移動であり、二つの巻き付き数は零である。 -/
theorem projected_cycle_lift_translation_necSuf
    {R P : Type*} [Ring R] [NoZeroDivisors R]
    (n : ℕ) (W : ℕ → R × R) (edgeOf : R × R → R × R → P) (δ : P → R × R)
    (lift : Fin (n + 1) → R × R) (L wv wh : R)
    (hunit : ∀ j < n, W (j + 1) - W j = (0, 1) ∨ W (j + 1) - W j = (1, 0) ∨
      W (j + 1) - W j = (0, -1) ∨ W (j + 1) - W j = (-1, 0))
    (hδ₀ : ∀ x, δ (edgeOf x (0, 1)) = (0, 1))
    (hδ₁ : ∀ x, δ (edgeOf x (1, 0)) = (1, 0))
    (hδ₂ : ∀ x, δ (edgeOf x (0, -1)) = (0, -1))
    (hδ₃ : ∀ x, δ (edgeOf x (-1, 0)) = (-1, 0))
    (hlift : ∀ i : Fin n, lift i.succ =
      lift i.castSucc + δ (edgeOf (W i.val) (W (i.val + 1) - W i.val)))
    (hclosed : W n = W 0)
    (hendpoint : lift (Fin.last n) = lift 0 + (L * wv, L * wh))
    (hL : L ≠ 0) :
    (∀ k : Fin (n + 1), lift k = lift 0 + W k.val - W 0) ∧
      lift (Fin.last n) = lift 0 ∧ wv = 0 ∧ wh = 0 := by
  -- 各歩の変位（射影の定義と平面変位の定義の四つの場合）
  have hdisplacement (i : Fin n) :
      δ (edgeOf (W i.val) (W (i.val + 1) - W i.val)) = W (i.val + 1) - W i.val := by
    rcases hunit i.val i.isLt with h | h | h | h <;> rw [h]
    · exact hδ₀ _
    · exact hδ₁ _
    · exact hδ₂ _
    · exact hδ₃ _
  -- 持ち上げの等式（k についての帰納法）
  have htranslation : ∀ k : Fin (n + 1), lift k = lift 0 + W k.val - W 0 := by
    intro k
    induction k using Fin.induction with
    | zero => simp
    | succ i ih =>
        rw [hlift i, hdisplacement i, ih]
        simp only [Fin.val_castSucc, Fin.val_succ]
        abel
  -- 終点の一致
  have hliftClosed : lift (Fin.last n) = lift 0 := by
    rw [htranslation (Fin.last n), Fin.val_last, hclosed]
    abel
  -- 巻き付き終点公式と終点の一致から (L w_v, L w_h) = 0
  have hpair : ((L * wv, L * wh) : R × R) = 0 := by
    have h := congrArg (fun p => p - lift 0) (hendpoint.symm.trans hliftClosed)
    simpa using h
  -- L ≠ 0 と零因子が無いことから二成分を零へ戻す
  have hv : wv = 0 := (mul_eq_zero.mp (congrArg Prod.fst hpair)).resolve_left hL
  have hh : wh = 0 := (mul_eq_zero.mp (congrArg Prod.snd hpair)).resolve_left hL
  exact ⟨htranslation, hliftClosed, hv, hh⟩

end Ising2DLambda.NecSuf.KacWard
