/-
「符号付き偶部分グラフ多項式の自己双対変換は符号を除いて一致する」の必要十分版。

格子・行列式・分散多項式から切り離し、本文の段をそのまま運ぶ。体 `K` 上の多項式 `q`（次数 `2n` 以下）、
分母を払った多項式 `f = Σ_{j ≤ 2n} c_j (1-x)^j (1+x)^{2n-j}`、多項式 `d` と、`n` 個の添字で並ぶ多項式 `disp` を置く。
`d = q^2`（行列式と符号付き偶部分グラフ多項式の平方）、`d = ∏ disp`（分散のモード積）、添字の個数 `n`
（ねじれモードの集合の個数）、`(1+x)^4 disp(KW(x)) = 4 disp(x)`（分散の KW 双対）は、引用する主張の結論として受け取る。
式鎖は有理関数体 `K(x)` で辿り、多項式環から有理関数体への埋め込みの単射性で `K[x]` の等式へ戻す。
最後に、多項式環の零因子の無さ（`claim_qbar_polynomial_zero_product`）で符号を取り出す。
-/
import Ising2DLambda.NecSuf.AlgebraicEigenvalue.QbarPolynomialZeroProduct
import Mathlib.FieldTheory.RatFunc.AsPolynomial

namespace Ising2DLambda.NecSuf.KacWard

/-- 本文の一つ目の式鎖: 分母を払った多項式を有理関数体へ送ると `(1+x)^n p(KW(x))` である。 -/
theorem denominatorCleared_ratFunc_necSuf {K : Type*} [Field K] (n : ℕ) (p : Polynomial K)
    (hn : p.natDegree ≤ n) :
    algebraMap (Polynomial K) (RatFunc K)
        (∑ j ∈ Finset.range (n + 1), Polynomial.C (p.coeff j) *
          (1 - Polynomial.X) ^ j * (1 + Polynomial.X) ^ (n - j)) =
      (1 + RatFunc.X) ^ n *
        p.eval₂ RatFunc.C ((1 - RatFunc.X) / (1 + RatFunc.X) : RatFunc K) := by
  have hX : (1 + RatFunc.X : RatFunc K) ≠ 0 := by
    have h : (1 + Polynomial.X : Polynomial K) ≠ 0 := by
      intro h
      have := congrArg (fun p : Polynomial K => p.coeff 1) h
      simp [Polynomial.coeff_one] at this
    rw [← RatFunc.algebraMap_X, ← map_one (algebraMap (Polynomial K) (RatFunc K)), ← map_add]
    exact (map_ne_zero_iff _ (RatFunc.algebraMap_injective K)).mpr h
  rw [map_sum, Polynomial.eval₂_eq_sum_range' RatFunc.C (Nat.lt_succ_of_le hn), Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j hj
  have hjle : j ≤ n := Nat.le_of_lt_succ (Finset.mem_range.mp hj)
  have hpow : (1 + RatFunc.X : RatFunc K) ^ n =
      (1 + RatFunc.X) ^ (n - j) * (1 + RatFunc.X) ^ j := by
    rw [← pow_add, Nat.sub_add_cancel hjle]
  simp only [map_mul, map_pow, map_sub, map_add, map_one, RatFunc.algebraMap_X,
    RatFunc.algebraMap_C]
  rw [hpow, div_pow]
  field_simp

/-- 自己双対変換は符号を除いて一致する。平方の式鎖を有理関数体で辿って `f^2 = (2^n q)^2` を得て、
差と和の積が零であることから零因子の無さで符号を取り出す。 -/
theorem duality_up_to_sign_necSuf {K : Type*} [Field K] {ι : Type*} [Fintype ι]
    (n : ℕ) (q f d : Polynomial K) (disp : ι → Polynomial K)
    (hqdeg : q.natDegree ≤ 2 * n)
    (hfdef : f = ∑ j ∈ Finset.range (2 * n + 1), Polynomial.C (q.coeff j) *
      (1 - Polynomial.X) ^ j * (1 + Polynomial.X) ^ (2 * n - j))
    (hsq : d = q ^ 2)
    (hmode : d = ∏ m, disp m)
    (hcard : Fintype.card ι = n)
    (hfac : ∀ m, (1 + RatFunc.X) ^ 4 *
        (disp m).eval₂ RatFunc.C ((1 - RatFunc.X) / (1 + RatFunc.X) : RatFunc K) =
      4 * algebraMap (Polynomial K) (RatFunc K) (disp m)) :
    f = 2 ^ n * q ∨ f = -(2 ^ n * q) := by
  let ιR := algebraMap (Polynomial K) (RatFunc K)
  let KW : RatFunc K := (1 - RatFunc.X) / (1 + RatFunc.X)
  -- 本文: `F ∈ K[x]` の式鎖。
  have hF : ιR f = (1 + RatFunc.X) ^ (2 * n) * q.eval₂ RatFunc.C KW := by
    rw [hfdef]
    exact denominatorCleared_ratFunc_necSuf (2 * n) q hqdeg
  -- 本文: 平方の式鎖。
  have hsquares : f ^ 2 = (2 ^ n * q) ^ 2 := by
    apply RatFunc.algebraMap_injective K
    change ιR (f ^ 2) = ιR ((2 ^ n * q) ^ 2)
    calc
      ιR (f ^ 2) = ((1 + RatFunc.X) ^ (2 * n) * q.eval₂ RatFunc.C KW) ^ 2 := by
            rw [map_pow, hF]
      _ = (1 + RatFunc.X) ^ (4 * n) * d.eval₂ RatFunc.C KW := by
            rw [hsq, Polynomial.eval₂_pow]
            ring
      _ = (1 + RatFunc.X) ^ (4 * n) * ∏ m, (disp m).eval₂ RatFunc.C KW := by
            rw [hmode, Polynomial.eval₂_finset_prod]
      _ = ∏ m, (1 + RatFunc.X) ^ 4 * (disp m).eval₂ RatFunc.C KW := by
            rw [Finset.prod_mul_distrib, Finset.prod_const, Finset.card_univ, hcard, ← pow_mul,
              mul_comm 4 n]
      _ = ∏ m, 4 * ιR (disp m) := Finset.prod_congr rfl (fun m _ => hfac m)
      _ = 4 ^ n * ιR d := by
            rw [Finset.prod_mul_distrib, Finset.prod_const, Finset.card_univ, hcard, hmode,
              map_prod]
      _ = ιR ((2 ^ n * q) ^ 2) := by
            rw [hsq]
            simp only [map_pow, map_mul, map_ofNat]
            rw [show (4 : RatFunc K) ^ n = (2 ^ n) ^ 2 by
              rw [← pow_mul, mul_comm, pow_mul]; norm_num]
            ring
  -- 本文: 差と和の積は零なので、零因子の無さで符号を取り出す。
  have hprod : (f - 2 ^ n * q) * (f + 2 ^ n * q) = 0 := by
    calc
      (f - 2 ^ n * q) * (f + 2 ^ n * q) = f ^ 2 - (2 ^ n * q) ^ 2 := by ring
      _ = 0 := by rw [hsquares, sub_self]
  rcases Ising2DLambda.NecSuf.AlgebraicEigenvalue.polynomial_zero_product_necSuf
      (f - 2 ^ n * q) (f + 2 ^ n * q) hprod with hdiff | hsum
  · exact Or.inl (sub_eq_zero.mp hdiff)
  · exact Or.inr (add_eq_zero_iff_eq_neg.mp hsum)

end Ising2DLambda.NecSuf.KacWard
