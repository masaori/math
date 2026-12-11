import Mathlib

/- 低温変数での有限トーラス公式の必要十分版。本文の証明の段（符号係数の四項和、
有限和の順序交換と分配則、自明な類の表示の代入）をこの中で辿る。仮定は次だけである。
- 符号係数の定義式 `(-1)^{(1+a)c+(1+b)d+cd}`。
- 本文が引く他の主張の結論: 符号付き偶部分グラフ多項式の類別和の表示と、自明な類による分配多項式の表示。
値の環には可換環を使う（`-1` の冪と `1 + (-1) = 0` を使う）。 -/

namespace Ising2DLambda.NecSuf.KacWard

open Finset

/-- 本文の `∑_{a=0}^1 (-1)^{ac} = 2[c=0]`。 -/
theorem sum_neg_one_pow_mul_sector_necSuf {R : Type*} [CommRing R] (c : Fin 2) :
    (∑ a : Fin 2, (-1 : R) ^ (a.val * c.val)) = if c = 0 then 2 else 0 := by
  rw [Fin.sum_univ_two]
  fin_cases c <;> norm_num

/-- 本文の符号係数の四項和 `∑_{(a,b)} (-1)^{(1+a)c+(1+b)d+cd} = 4[c=0][d=0]`。 -/
theorem coefficient_sum_necSuf {R : Type*} [CommRing R]
    (coefficient : (Fin 2 × Fin 2) → (Fin 2 × Fin 2) → R)
    (hcoef : ∀ spin sector, coefficient spin sector =
      (-1 : R) ^ ((1 + spin.1.val) * sector.1.val + (1 + spin.2.val) * sector.2.val +
        sector.1.val * sector.2.val))
    (sector : Fin 2 × Fin 2) :
    (∑ spin, coefficient spin sector) = if sector = (0, 0) then 4 else 0 := by
  rcases sector with ⟨c, d⟩
  have hsplit (a b : Fin 2) : coefficient (a, b) (c, d) =
      (-1 : R) ^ (c.val + d.val + c.val * d.val) *
        ((-1 : R) ^ (a.val * c.val) * (-1 : R) ^ (b.val * d.val)) := by
    rw [hcoef, ← pow_add, ← pow_add]
    congr 1
    simp only
    ring
  calc
    (∑ spin : Fin 2 × Fin 2, coefficient spin (c, d))
        = (-1 : R) ^ (c.val + d.val + c.val * d.val) *
            ((∑ a : Fin 2, (-1 : R) ^ (a.val * c.val)) *
              (∑ b : Fin 2, (-1 : R) ^ (b.val * d.val))) := by
          -- 整数の指数法則と有限和の分配則
          rw [Fintype.sum_prod_type, Finset.sum_mul_sum, Finset.mul_sum]
          refine Finset.sum_congr rfl (fun a _ => ?_)
          rw [Finset.mul_sum]
          exact Finset.sum_congr rfl (fun b _ => hsplit a b)
    _ = (-1 : R) ^ (c.val + d.val + c.val * d.val) *
          ((if c = 0 then 2 else 0) * (if d = 0 then 2 else 0)) := by
          rw [sum_neg_one_pow_mul_sector_necSuf c, sum_neg_one_pow_mul_sector_necSuf d]
    _ = if (c, d) = (0, 0) then 4 else 0 := by
          -- `[c=0][d=0] ≠ 0` なら `c=d=0` で符号は一
          by_cases hc : c = 0 <;> by_cases hd : d = 0 <;> simp [hc, hd]
          norm_num

/-- 本文の主張。四項和を中で示し、本体の六等号を辿る。 -/
theorem finiteTorusPolynomial
    {R : Type*} [CommRing R]
    (coefficient : (Fin 2 × Fin 2) → (Fin 2 × Fin 2) → R)
    (hcoef : ∀ spin sector, coefficient spin sector =
      (-1 : R) ^ ((1 + spin.1.val) * sector.1.val + (1 + spin.2.val) * sector.2.val +
        sector.1.val * sector.2.val))
    (Q G : (Fin 2 × Fin 2) → R) (Z : R)
    (hQ : ∀ spin, Q spin = ∑ sector, coefficient spin sector * G sector)
    (hZ : Z = 2 * G (0, 0)) :
    (∑ spin, Q spin) = 2 * Z := by
  classical
  calc
    (∑ spin, Q spin)
        = ∑ spin, ∑ sector, coefficient spin sector * G sector := by
            apply Finset.sum_congr rfl
            intro spin _
            exact hQ spin
    _ = ∑ sector, ∑ spin, coefficient spin sector * G sector := Finset.sum_comm
    _ = ∑ sector, (∑ spin, coefficient spin sector) * G sector := by
          apply Finset.sum_congr rfl
          intro sector _
          rw [Finset.sum_mul]
    _ = 4 * G (0, 0) := by simp [coefficient_sum_necSuf coefficient hcoef]
    _ = 2 * Z := by rw [hZ]; ring

end Ising2DLambda.NecSuf.KacWard
