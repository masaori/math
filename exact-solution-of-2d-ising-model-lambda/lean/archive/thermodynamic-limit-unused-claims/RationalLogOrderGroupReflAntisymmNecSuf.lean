import Ising2DLambda.NecSuf.ThermodynamicLimit.RationalLogOrderGroupLinearOrder

namespace Ising2DLambda.NecSuf.ThermodynamicLimit

variable {I X Y : Type*}

/-- 反射律。使うのは、元自身に良い添字と証人が在ることと、`le` の反射律だけ。 -/
theorem indexedLE_refl_necSuf (Rep : I → X → Y → Prop) (Good : I → Prop) (le : Y → Y → Prop)
    (hex : ∀ x : X, ∃ (i : I) (w : Y), Good i ∧ Rep i x w)
    (hrefl : ∀ a : Y, le a a) (x : X) : indexedLE Rep Good le x x := by
  obtain ⟨i, w, hi, hw⟩ := hex x
  exact ⟨i, w, w, hi, hw, hw, hrefl w⟩

/-- 反対称律。共通の良い添字で `le` の反対称律から証人の一致を得て、証人の一致から元の一致へ戻す。 -/
theorem indexedLE_antisymm_necSuf (Rep : I → X → Y → Prop) (Good : I → Prop) (le : Y → Y → Prop)
    (hex2 : ∀ x y : X, ∃ (i : I) (wx wy : Y), Good i ∧ Rep i x wx ∧ Rep i y wy)
    (hind : ∀ (i j : I) (x y : X) (wx wy wx' wy' : Y), Good i → Good j →
      Rep i x wx → Rep i y wy → Rep j x wx' → Rep j y wy' → (le wx wy ↔ le wx' wy'))
    (hanti : ∀ a b : Y, le a b → le b a → a = b)
    (hinj : ∀ (i : I) (x y : X) (w : Y), Good i → Rep i x w → Rep i y w → x = y)
    {x y : X} (h1 : indexedLE Rep Good le x y) (h2 : indexedLE Rep Good le y x) : x = y := by
  obtain ⟨i, wx, wy, hi, hx, hy⟩ := hex2 x y
  obtain ⟨j, ux, uy, hj, hux, huy, hle1⟩ := h1
  obtain ⟨k, vy, vx, hk, hvy, hvx, hle2⟩ := h2
  have e1 : le wx wy := (hind j i x y ux uy wx wy hj hi hux huy hx hy).mp hle1   -- 独立性
  have e2 : le wy wx := (hind k i y x vy vx wy wx hk hi hvy hvx hy hx).mp hle2   -- 独立性
  have hw : wx = wy := hanti wx wy e1 e2                                          -- 証人の一致
  rw [hw] at hx
  exact hinj i x y wy hi hx hy                                                    -- 元の一致

end Ising2DLambda.NecSuf.ThermodynamicLimit
