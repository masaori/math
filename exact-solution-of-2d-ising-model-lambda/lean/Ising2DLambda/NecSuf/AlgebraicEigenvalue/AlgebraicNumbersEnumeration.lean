/-
代数的数の列挙の必要十分版。具体版と同じく、和を固定した対角線による自然数の組の列挙、
長さごとの自然数の組による係数の有限列の符号化と多項式の列挙、各多項式の根の有限性、
全根集合による被覆の順に、自然数からの全射を具体的に作る。
仮定は、係数体 `K` の自然数からの全射（具体版では整数対による有理数の列挙）、
拡大 `A` の各元が零でない `K` 係数多項式の根であること（代数的数の全体の第三条件）、
`A` が体であること（零でない多項式の根の集合が有限であるために要る）だけで、代数閉性は用いない。
住処: 一般の体の代数的拡大。実数体と複素数体は使わない。
-/
import Mathlib.FieldTheory.Minpoly.Field
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Data.List.GetD

namespace Ising2DLambda.NecSuf.AlgebraicEigenvalue

/-- 和 `d` の対角線より前にある自然数の組の個数 `0+1+⋯+d`。 -/
def diagonalStartNecSuf : ℕ → ℕ
  | 0 => 0
  | d + 1 => diagonalStartNecSuf d + d + 1

/-- 和を固定した対角線を第一成分の昇順に辿る自然数の組の列挙。 -/
def diagonalEnumerationNecSuf : ℕ → ℕ × ℕ
  | 0 => (0, 0)
  | n + 1 =>
      if (diagonalEnumerationNecSuf n).2 = 0 then (0, (diagonalEnumerationNecSuf n).1 + 1)
      else ((diagonalEnumerationNecSuf n).1 + 1, (diagonalEnumerationNecSuf n).2 - 1)

theorem diagonalEnumerationNecSuf_on_diagonal (d : ℕ) :
    ∀ a, a ≤ d → diagonalEnumerationNecSuf (diagonalStartNecSuf d + a) = (a, d - a) := by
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
          have hlast : diagonalEnumerationNecSuf (diagonalStartNecSuf d + d) = (d, d - d) :=
            ih d le_rfl
          show diagonalEnumerationNecSuf (diagonalStartNecSuf d + d + 1) = (0, d + 1 - 0)
          rw [diagonalEnumerationNecSuf, hlast]
          simp
      | succ a iha =>
          have hprev := iha (by omega)
          show diagonalEnumerationNecSuf (diagonalStartNecSuf (d + 1) + a + 1) = (a + 1, d + 1 - (a + 1))
          rw [diagonalEnumerationNecSuf, hprev]
          simp only
          rw [if_neg (by omega)]
          congr 1

theorem diagonalEnumerationNecSuf_surjective : Function.Surjective diagonalEnumerationNecSuf := by
  intro c
  refine ⟨diagonalStartNecSuf (c.1 + c.2) + c.1, ?_⟩
  rw [diagonalEnumerationNecSuf_on_diagonal (c.1 + c.2) c.1 (by omega)]
  ext
  · rfl
  · show c.1 + c.2 - c.1 = c.2
    omega

/-- 長さ `k` の自然数の組の符号化。 -/
def tupleEnumerationNecSuf : (k : ℕ) → ℕ → (Fin k → ℕ)
  | 0, _ => Fin.elim0
  | k + 1, n =>
      Fin.cons (diagonalEnumerationNecSuf n).1
        (tupleEnumerationNecSuf k (diagonalEnumerationNecSuf n).2)

theorem tupleEnumerationNecSuf_surjective (k : ℕ) :
    Function.Surjective (tupleEnumerationNecSuf k) := by
  induction k with
  | zero =>
      intro c
      exact ⟨0, funext fun i => Fin.elim0 i⟩
  | succ k ih =>
      intro c
      obtain ⟨m, hm⟩ := ih (Fin.tail c)
      obtain ⟨n, hn⟩ := diagonalEnumerationNecSuf_surjective (c 0, m)
      refine ⟨n, ?_⟩
      show Fin.cons (diagonalEnumerationNecSuf n).1
        (tupleEnumerationNecSuf k (diagonalEnumerationNecSuf n).2) = c
      rw [hn]
      show Fin.cons (c 0) (tupleEnumerationNecSuf k m) = c
      rw [hm]
      exact Fin.cons_self_tail c

variable {K A : Type*} [Field K] [Field A] [Algebra K A]

/-- 係数の列挙 `e` による `K` 係数多項式の列挙。 -/
noncomputable def polynomialEnumerationNecSuf (e : ℕ → K) (n : ℕ) : Polynomial K :=
  ∑ i : Fin (diagonalEnumerationNecSuf n).1,
    Polynomial.C (e (tupleEnumerationNecSuf (diagonalEnumerationNecSuf n).1
      (diagonalEnumerationNecSuf n).2 i)) * Polynomial.X ^ (i : ℕ)

theorem polynomialEnumerationNecSuf_surjective {e : ℕ → K} (he : Function.Surjective e) :
    Function.Surjective (polynomialEnumerationNecSuf e) := by
  intro p
  let k := p.natDegree + 1
  let t : Fin k → ℕ := fun i => Function.surjInv he (p.coeff i)
  obtain ⟨m, hm⟩ := tupleEnumerationNecSuf_surjective k t
  obtain ⟨n, hn⟩ := diagonalEnumerationNecSuf_surjective (k, m)
  refine ⟨n, ?_⟩
  unfold polynomialEnumerationNecSuf
  rw [hn]
  show ∑ i : Fin k, Polynomial.C (e (tupleEnumerationNecSuf k m i)) * Polynomial.X ^ (i : ℕ) = p
  rw [hm]
  rw [show (∑ i : Fin k, Polynomial.C (e (Function.surjInv he (p.coeff i))) * Polynomial.X ^ (i : ℕ))
      = ∑ i : Fin k, Polynomial.C (p.coeff i) * Polynomial.X ^ (i : ℕ) from
    Finset.sum_congr rfl fun i _ => by rw [Function.surjInv_eq he]]
  rw [Fin.sum_univ_eq_sum_range (fun i => Polynomial.C (p.coeff i) * Polynomial.X ^ i) k]
  exact (Polynomial.as_sum_range_C_mul_X_pow p).symm

/-- 零でない多項式 `p` の `A` における根の有限列の `j` 番目（無ければ零元）。 -/
noncomputable def rootEnumerationNecSuf (p : Polynomial K) (j : ℕ) : A :=
  ((p.rootSet A).toFinite.toFinset.toList).getD j 0

/-- 同じ列挙を一般の体の代数的拡大で構成する。 -/
theorem algebraicExtensionEnumeration {e : ℕ → K} (he : Function.Surjective e)
    (halg : ∀ z : A, ∃ p : Polynomial K, p ≠ 0 ∧ Polynomial.aeval z p = 0) :
    ∃ ξ : ℕ → A, Function.Surjective ξ := by
  refine ⟨fun n => rootEnumerationNecSuf (polynomialEnumerationNecSuf e (diagonalEnumerationNecSuf n).1)
    (diagonalEnumerationNecSuf n).2, fun z => ?_⟩
  obtain ⟨p, hp, hz⟩ := halg z
  obtain ⟨i, hi⟩ := polynomialEnumerationNecSuf_surjective he p
  have hmem : z ∈ ((p.rootSet A).toFinite.toFinset.toList) := by
    rw [Finset.mem_toList, Set.Finite.mem_toFinset]
    exact (Polynomial.mem_rootSet).2 ⟨hp, hz⟩
  obtain ⟨j, hj, hget⟩ := List.getElem_of_mem hmem
  obtain ⟨n, hn⟩ := diagonalEnumerationNecSuf_surjective (i, j)
  refine ⟨n, ?_⟩
  show rootEnumerationNecSuf (polynomialEnumerationNecSuf e (diagonalEnumerationNecSuf n).1)
    (diagonalEnumerationNecSuf n).2 = z
  rw [hn]
  show rootEnumerationNecSuf (polynomialEnumerationNecSuf e i) j = z
  rw [hi]
  unfold rootEnumerationNecSuf
  rw [List.getD_eq_getElem _ _ hj]
  exact hget

end Ising2DLambda.NecSuf.AlgebraicEigenvalue
