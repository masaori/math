/-
代数的数の列挙の具体版。人手証明と同じく、整数の列挙 `0,1,-1,2,-2,…`、和を固定した対角線による
自然数の組の列挙、分子と分母の整数対による有理数の列挙、長さごとの自然数の組による係数の有限列の
符号化と有理係数多項式の列挙、各多項式の根の有限性、全根集合による被覆の順に、自然数からの全射を
具体的に作る。可算性の一般論は使わない。
住処: Qbar。実数体と複素数体は使わない。
-/
import Ising2DLambda.AlgebraicEigenvalue.RootOfUnity
import Ising2DLambda.AlgebraicEigenvalue.QbarDistinctRootsCardBound
import Ising2DLambda.AlgebraicEigenvalue.QbarPolyEvalIndeterminatePow
import Ising2DLambda.AlgebraicEigenvalue.QbarRationalPolynomialRoot
import Mathlib.Data.List.GetD

namespace Ising2DLambda.AlgebraicEigenvalue

/-- 人手証明の整数の列挙 `0,1,-1,2,-2,…`。偶数番 `2k` に `-k`、奇数番 `2k+1` に `k+1` を置く。 -/
def integerEnumeration (n : ℕ) : ℤ :=
  if n % 2 = 0 then -((n / 2 : ℕ) : ℤ) else ((n / 2 + 1 : ℕ) : ℤ)

/-- 整数の列挙は全ての整数を尽くす。 -/
theorem integerEnumeration_surjective : Function.Surjective integerEnumeration := by
  intro z
  rcases Int.eq_nat_or_neg z with ⟨k, rfl | rfl⟩
  · cases k with
    | zero => exact ⟨0, by simp [integerEnumeration]⟩
    | succ k =>
        refine ⟨2 * k + 1, ?_⟩
        unfold integerEnumeration
        rw [if_neg (by omega)]
        congr 1
        omega
  · refine ⟨2 * k, ?_⟩
    unfold integerEnumeration
    rw [if_pos (by omega)]
    congr 2
    omega

/-- 和 `d` の対角線より前にある自然数の組の個数 `0+1+⋯+d`。 -/
def diagonalStart : ℕ → ℕ
  | 0 => 0
  | d + 1 => diagonalStart d + d + 1

/-- 人手証明の「和を固定した対角線ごとの列挙」。`(0,0),(0,1),(1,0),(0,2),(1,1),(2,0),…` と、
和 `d` の対角線を第一成分の昇順に辿り、`(d,0)` の次は `(0,d+1)` へ移る。 -/
def diagonalEnumeration : ℕ → ℕ × ℕ
  | 0 => (0, 0)
  | n + 1 =>
      if (diagonalEnumeration n).2 = 0 then (0, (diagonalEnumeration n).1 + 1)
      else ((diagonalEnumeration n).1 + 1, (diagonalEnumeration n).2 - 1)

/-- 和 `d` の対角線の `a` 番目（`a ≤ d`）は組 `(a, d-a)` である。 -/
theorem diagonalEnumeration_on_diagonal (d : ℕ) :
    ∀ a, a ≤ d → diagonalEnumeration (diagonalStart d + a) = (a, d - a) := by
  induction d with
  | zero =>
      intro a ha
      have ha0 : a = 0 := by omega
      subst ha0
      rfl
  | succ d ih =>
      intro a ha
      induction a with
      | zero =>
          have hlast : diagonalEnumeration (diagonalStart d + d) = (d, d - d) := ih d le_rfl
          show diagonalEnumeration (diagonalStart d + d + 1) = (0, d + 1 - 0)
          rw [diagonalEnumeration, hlast]
          simp
      | succ a iha =>
          have hprev := iha (by omega)
          show diagonalEnumeration (diagonalStart (d + 1) + a + 1) = (a + 1, d + 1 - (a + 1))
          rw [diagonalEnumeration, hprev]
          simp only
          rw [if_neg (by omega)]
          congr 1

/-- 対角線による列挙は自然数の組を全て尽くす。組 `(a,b)` は和 `a+b` の対角線の `a` 番目にある。 -/
theorem diagonalEnumeration_surjective : Function.Surjective diagonalEnumeration := by
  intro c
  refine ⟨diagonalStart (c.1 + c.2) + c.1, ?_⟩
  rw [diagonalEnumeration_on_diagonal (c.1 + c.2) c.1 (by omega)]
  ext
  · rfl
  · show c.1 + c.2 - c.1 = c.2
    omega

/-- 人手証明の有理数の列挙。組 `(i,j)` を、分子 `integerEnumeration i` と分母 `integerEnumeration j` の
商へ送る（分母が零の番号には商の約束で零が入るが、零でない分母の整数対は全て現れる）。 -/
def rationalEnumeration (n : ℕ) : ℚ :=
  (integerEnumeration (diagonalEnumeration n).1 : ℚ) / (integerEnumeration (diagonalEnumeration n).2 : ℚ)

/-- 有理数の列挙は全ての有理数を尽くす。`q = q.num / q.den` の分子と零でない分母の整数対を使う。 -/
theorem rationalEnumeration_surjective : Function.Surjective rationalEnumeration := by
  intro q
  obtain ⟨i, hi⟩ := integerEnumeration_surjective q.num
  obtain ⟨j, hj⟩ := integerEnumeration_surjective (q.den : ℤ)
  obtain ⟨n, hn⟩ := diagonalEnumeration_surjective (i, j)
  refine ⟨n, ?_⟩
  unfold rationalEnumeration
  rw [hn]
  show (integerEnumeration i : ℚ) / (integerEnumeration j : ℚ) = q
  rw [hi, hj]
  push_cast
  exact Rat.num_div_den q

/-- 人手証明の「長さ `k` の係数の列を自然数の `k` 個の組で符号化する」。番号 `n` を対角線で組
`(先頭, 残りの番号)` に分け、残りの番号を長さ `k-1` の組へ再帰的に戻す。 -/
def tupleEnumeration : (k : ℕ) → ℕ → (Fin k → ℕ)
  | 0, _ => Fin.elim0
  | k + 1, n =>
      Fin.cons (diagonalEnumeration n).1 (tupleEnumeration k (diagonalEnumeration n).2)

/-- 各長さ `k` について、自然数の `k` 個の組は全て現れる。 -/
theorem tupleEnumeration_surjective (k : ℕ) : Function.Surjective (tupleEnumeration k) := by
  induction k with
  | zero =>
      intro c
      exact ⟨0, funext fun i => Fin.elim0 i⟩
  | succ k ih =>
      intro c
      obtain ⟨m, hm⟩ := ih (Fin.tail c)
      obtain ⟨n, hn⟩ := diagonalEnumeration_surjective (c 0, m)
      refine ⟨n, ?_⟩
      show Fin.cons (diagonalEnumeration n).1 (tupleEnumeration k (diagonalEnumeration n).2) = c
      rw [hn]
      show Fin.cons (c 0) (tupleEnumeration k m) = c
      rw [hm]
      exact Fin.cons_self_tail c

/-- 長さ `k` の有理係数の列 `c` から作る多項式 `Σ_{i<k} c_i x^i`。 -/
noncomputable def polynomialOfCoefficients (k : ℕ) (c : Fin k → ℚ) : Polynomial ℚ :=
  ∑ i : Fin k, Polynomial.C (c i) * Polynomial.X ^ (i : ℕ)

/-- 人手証明の有理係数多項式の列挙。番号を対角線で組 `(長さ, 組の番号)` に分け、組の各成分を
有理数の列挙で係数へ送る。 -/
noncomputable def rationalPolynomialEnumeration (n : ℕ) : Polynomial ℚ :=
  polynomialOfCoefficients (diagonalEnumeration n).1
    (fun i => rationalEnumeration (tupleEnumeration (diagonalEnumeration n).1 (diagonalEnumeration n).2 i))

/-- 有理係数多項式の列挙は全ての有理係数多項式を尽くす。`p` は長さ `deg p + 1` の係数の列で表せる。 -/
theorem rationalPolynomialEnumeration_surjective :
    Function.Surjective rationalPolynomialEnumeration := by
  intro p
  let k := p.natDegree + 1
  let t : Fin k → ℕ := fun i => Function.surjInv rationalEnumeration_surjective (p.coeff i)
  obtain ⟨m, hm⟩ := tupleEnumeration_surjective k t
  obtain ⟨n, hn⟩ := diagonalEnumeration_surjective (k, m)
  refine ⟨n, ?_⟩
  unfold rationalPolynomialEnumeration
  rw [hn]
  show polynomialOfCoefficients k (fun i => rationalEnumeration (tupleEnumeration k m i)) = p
  rw [hm]
  have hcoeff : (fun i : Fin k => rationalEnumeration (t i)) = fun i : Fin k => p.coeff (i : ℕ) :=
    funext fun i => Function.surjInv_eq rationalEnumeration_surjective (p.coeff i)
  rw [hcoeff]
  unfold polynomialOfCoefficients
  rw [Fin.sum_univ_eq_sum_range (fun i => Polynomial.C (p.coeff i) * Polynomial.X ^ i) k]
  exact (Polynomial.as_sum_range_C_mul_X_pow p).symm

/-- 人手証明の根の集合 `R_p`。有理係数多項式 `p` が零でなく、`p` に `w` を代入した値
（有理数の包含 `algebraMap ℚ Qbar` による代入）が零である `w ∈ Qbar` の全体。`p = 0` なら空である。 -/
private def ratPolynomialRoots (p : Polynomial ℚ) : Set Qbar :=
  {w | p ≠ 0 ∧ p.eval₂ (algebraMap ℚ Qbar) w = 0}

/-- 人手証明の第二段。零でない有理係数多項式の根の集合は有限である。
代数的数係数へ送った多項式は零でなく、次数は変わらないので、根の個数は次数以下である
（`qbarDistinctRootsCardLe`）。零多項式の根の集合は空である。 -/
private theorem ratPolynomialRoots_finite (p : Polynomial ℚ) : (ratPolynomialRoots p).Finite := by
  classical
  by_cases hp : p = 0
  · have hempty : ratPolynomialRoots p = ∅ := by
      ext w
      simp only [Set.mem_empty_iff_false, iff_false]
      intro hw
      exact hw.1 hp
    rw [hempty]
    exact Set.finite_empty
  · by_contra hinf
    obtain ⟨t, ht, htcard⟩ := Set.Infinite.exists_subset_card_eq hinf (p.natDegree + 1)
    have hle : t.card ≤ p.natDegree :=
      qbarDistinctRootsCardLe (p.map (algebraMap ℚ Qbar)) t p.natDegree
        (Polynomial.map_ne_zero hp)
        (fun k hk => by
          apply Polynomial.coeff_eq_zero_of_natDegree_lt
          rw [Polynomial.natDegree_map]
          exact hk)
        (fun w hw => by
          have hw' := (ht hw).2
          rw [qbarPolyEval_eq_eval, Polynomial.eval_map]
          exact hw')
    omega

/-- 有限な根の集合 `R_p` を有限列に並べ、番号 `j` にその `j` 番目の根を置く。
列の長さ以上の番号には `0 ∈ Qbar` を置く（人手証明の「`0` があるため空ではない」）。 -/
private noncomputable def rootEnumeration (p : Polynomial ℚ) (j : ℕ) : Qbar :=
  ((ratPolynomialRoots_finite p).toFinset.toList).getD j 0

/-- `R_p` の各元は、有限列のどこかの番号に現れる。 -/
private theorem rootEnumeration_hits {p : Polynomial ℚ} {z : Qbar} (hz : z ∈ ratPolynomialRoots p) :
    ∃ j, rootEnumeration p j = z := by
  have hmem : z ∈ (ratPolynomialRoots_finite p).toFinset.toList := by
    rw [Finset.mem_toList, Set.Finite.mem_toFinset]
    exact hz
  obtain ⟨j, hj, hget⟩ := List.getElem_of_mem hmem
  refine ⟨j, ?_⟩
  unfold rootEnumeration
  rw [List.getD_eq_getElem _ _ hj]
  exact hget

/-- 人手証明の `ξ`。番号を対角線で組 `(i,j)` に分け、`i` 番目の有理係数多項式の根の列の `j` 番目を置く
（可算個の有限集合 `R_p` の合併を対角線で並べる）。 -/
noncomputable def algebraicNumberEnumeration (n : ℕ) : Qbar :=
  rootEnumeration (rationalPolynomialEnumeration (diagonalEnumeration n).1) (diagonalEnumeration n).2

/-- `claim_algebraic_numbers_enumeration` の具体版。 -/
theorem algebraicNumbersEnumeration :
    ∃ ξ : ℕ → Qbar, Function.Surjective ξ := by
  refine ⟨algebraicNumberEnumeration, fun z => ?_⟩
  -- 代数的数の全体の第三条件: `z` はある零でない有理係数多項式 `p` の根である。
  obtain ⟨p, hp, hz⟩ := qbar_rationalPolynomialRoot_exists z
  -- `p` は多項式の列挙の `i` 番目、`z` は `R_p` の列の `j` 番目に現れる。
  obtain ⟨i, hi⟩ := rationalPolynomialEnumeration_surjective p
  obtain ⟨j, hj⟩ := rootEnumeration_hits (p := p) ⟨hp, hz⟩
  obtain ⟨n, hn⟩ := diagonalEnumeration_surjective (i, j)
  refine ⟨n, ?_⟩
  unfold algebraicNumberEnumeration
  rw [hn]
  show rootEnumeration (rationalPolynomialEnumeration i) j = z
  rw [hi]
  exact hj

end Ising2DLambda.AlgebraicEigenvalue
