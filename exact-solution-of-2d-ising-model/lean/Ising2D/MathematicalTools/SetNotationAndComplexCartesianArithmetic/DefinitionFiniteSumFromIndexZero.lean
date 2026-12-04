/-
# 添字が 0 から始まる複素数の有限和と Lean の `Finset.range` の上の和（具体版）

正本: `structured-latex/content/000_calculation_formulae_00_09.ts`
（`calc_formulae_008d_definition_finite_sum_of_complex_numbers_from_index_zero`、ラベル **`def_finite_sum_of_complex_numbers_from_index_zero`**）

人手は `K ∈ ℤ`（`K ≥ −1`）と添字の集合 `{0,…,K}`（`K = −1` では空）の上の族 `z_0,…,z_K` について、
`Σ_{k=0}^{K} z_k := Σ_{j=1}^{K+1} z_{j−1}` と定める（右辺は `def_finite_sum_of_complex_numbers` の和）。

Lean の具体版は添字 `0` からの和を mathlib の `Finset.range n`（`ℕ` の有限集合 `{0,…,n − 1}`）の上の `Finset.sum` で書く。
人手の `K` は Lean の `n` の像 `ι_{ℕ→ℤ}(n) − 1_ℤ` に当たり、人手の添字 `k ∈ {0,…,K} ⊂ ℤ` は Lean の `k : ℕ` の像 `ι_{ℕ→ℤ}(k)` に当たる。
補題 `finset_sum_range_complex_eq_finite_sum_of_complex_numbers_from_index_zero` は和の一致
`Σ_{k ∈ range n} z_k = Σ_{j : Fin n} z_{(j : ℕ)}` を述べる。右辺は `Fin n` の上の和で、`DefinitionFiniteSumOverIndexSet.lean` の
`finset_sum_fin_complex_eq_finite_sum_of_complex_numbers` が人手の `Σ_{j=1}^{n}` と一致させる。`j : Fin n` の像 `finIndexToZZ n j` は
`ι_{ℕ→ℤ}((j : ℕ)) + 1_ℤ` なので、人手の `j` 番目の項 `z_{j−1}` は Lean の `z_{(j : ℕ)}` である。`n = 0` は人手の `K = −1`（項の無い和）に当たる。
Lean の `z` は `ℕ` 全体の上の写像だが、両辺の和は `0, …, n − 1` での値しか使わないので、人手の `{0,…,K}` の上の族を
どう `ℕ` へ延ばしても和は変わらない。
`Finset.range n` の元が `{0,…,n − 1}` であること（集合の所属）は補題に書かない。書くと所属の記号 `∈` と `Finset` が
許可の一覧に無い記号として増えるためで、和の一致だけで本文の定義との対応は足りる。

人手の本文は和を定めるだけで、Lean の和との一致の主張を持たない。補題は Lean だけの段であり、
定義の一致を述べる補題なので、必要十分版は置かない。
-/
import Mathlib.Algebra.BigOperators.Fin
import Ising2D.Basic

namespace Ising2D

/-- **`def_finite_sum_of_complex_numbers_from_index_zero`**: `Finset.range n`（人手の添字の集合 `{0,…,K}`、`K = n − 1`）の上の複素数の
`Finset.sum` は、人手の右辺 `Σ_{j=1}^{K+1} z_{j−1}` を `Fin n` の上で書いた和に等しい（Lean だけの段の補題。上の説明を見よ）。 -/
theorem finset_sum_range_complex_eq_finite_sum_of_complex_numbers_from_index_zero (n : ℕ) (z : ℕ → ℂ) :
    ∑ k ∈ Finset.range n, z k = ∑ j : Fin n, z (j : ℕ) :=
  (Fin.sum_univ_eq_sum_range z n).symm                     -- 添字 `0, …, n − 1` を `Fin n` の元の値として付け替える

end Ising2D
