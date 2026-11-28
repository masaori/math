/-
# 全行列と可換な行列はスカラー（中心 = スカラー）

正本: `structured-latex/content/002_linear_space_general.ts`（ラベル **`centralizer_is_scalar`**）

原文: `M ∈ ℤ_{≥1}`、`W ∈ Mat(2^M,ℂ)` がすべての `x ∈ Mat(2^M,ℂ)` と可換ならば、
ある `c ∈ ℂ` があって `W = c · I`。

## 人手証明との対応（`centralizer_is_scalar`）

| 人手証明 | 本ファイル |
| --- | --- |
| Step 1: 行列単位 `E_{IJ}` | `Ising2D.E`（`Representation.lean`） |
| Step 2: `E_{IJ}E_{KL} = δ_{JK}E_{IL}`、`I = Σ_P E_{PP}` | `Ising2D.E_mul_E`・`Ising2D.one_eq_sum_E`（`Representation.lean`） |
| Step 3: `W = Σ_{I,J} w_{IJ} E_{IJ}` の展開 | 証明の中の `hexp`（係数 `w_{IJ}` は成分 `W_{IJ}`） |
| Step 3: `W E_{KL} = Σ_I w_{IK} E_{IL}` の 4 行の鎖 | `hleft` の `calc`（展開 → 積の双線型性 → Step 2 の積公式 → `δ_{JK}` は `J = K` でのみ非零） |
| Step 3: `E_{KL} W = Σ_J w_{LJ} E_{KJ}` の 4 行の鎖 | `hright` の `calc`（同じ 4 段） |
| Step 3: 係数の比較・場合 1（`w_{KK} = w_{LL}`）・場合 2（`w_{LK} = 0`） | `hcoefL`・`hcoefR`・`hcomm`・`hdiag`・`hoff` |
| Step 4: `W = Σ w_{IJ}E_{IJ} = Σ_P w_{PP}E_{PP} = Σ_P c E_{PP} = c Σ_P E_{PP} = c I` の 5 行の鎖 | 最後の `calc`（同じ 5 段） |

本文と違う点（一対一の観点の件として残す）:

* 本文は `E_{IJ}` をクロネッカー積で定め、`𝓔` が基底であること（`tensor_basis` (1)・
  `def_basis_indexed_by_finite_set`）から展開の一意性と係数の比較を引く。Lean の `E` は `Conf M` で添字づけた
  行列の単位なので、展開と係数の比較を成分の計算で受ける（`E_{PQ}` の係数は `(P, Q)` 成分）。
* 本文の `c := w_{KK}` の `K` は任意であり、Lean は全スピンが同じ値の配置 `K₀` を取る
  （`Conf M` の元を一つ名指すため。`M = 0` でも主張は成り立つ）。

必要十分版は `Ising2D/NecSuf/ScalarCentral.lean` の `Ising2D.NecSuf.centralizer_is_scalar_semiring`
（係数は任意の半環）と `centralizer_is_scalar_commSemiring`（係数が可換な場合）。具体版がその特殊化として
得られることは導出 `LemmaCentralizerIsScalarFromNecSuf.lean` だけが述べ、本ファイルは必要十分版を import しない。

なお、下の `centralizer_is_scalar_abstract` の「abstract」は**抽象テンソル冪表現
`AbstractTensorPow M` の側で述べた**という意味であり、上記の意味での「必要十分版」ではない。
-/
import Mathlib.Data.Matrix.Basis
import Ising2D.Representation

namespace Ising2D

/-- **`centralizer_is_scalar` の形式化（推奨表現 `TensorPow M` 上）**。本文の Step 1〜4 の鎖を辿る。 -/
theorem centralizer_is_scalar {M : ℕ} (W : TensorPow M)
    (h : ∀ x : TensorPow M, W * x = x * W) :
    ∃ c : ℂ, W = c • (1 : TensorPow M) := by
  have hE : ∀ A B P Q : Conf M, E A B P Q = if A = P ∧ B = Q then 1 else 0 :=
    fun A B P Q => Matrix.single_apply A B 1 P Q
  -- Step 3 の準備: W の行列単位による展開
  have hexp : W = ∑ I : Conf M, ∑ J : Conf M, W I J • E I J := by
    ext P Q
    rw [Matrix.sum_apply, Finset.sum_eq_single P]
    · rw [Matrix.sum_apply, Finset.sum_eq_single Q]
      · rw [Matrix.smul_apply, hE, if_pos ⟨rfl, rfl⟩, smul_eq_mul, mul_one]
      · intro J _ hJ
        rw [Matrix.smul_apply, hE, if_neg (fun hc => hJ hc.2), smul_zero]
      · intro hQ; exact absurd (Finset.mem_univ Q) hQ
    · intro I _ hI
      rw [Matrix.sum_apply]
      refine Finset.sum_eq_zero fun J _ => ?_
      rw [Matrix.smul_apply, hE, if_neg (fun hc => hI hc.1), smul_zero]
    · intro hP; exact absurd (Finset.mem_univ P) hP
  -- Step 3 の左辺
  have hleft : ∀ K L : Conf M, W * E K L = ∑ I : Conf M, W I K • E I L := by
    intro K L
    calc W * E K L
        = (∑ I : Conf M, ∑ J : Conf M, W I J • E I J) * E K L := by rw [← hexp]
      _ = ∑ I : Conf M, ∑ J : Conf M, W I J • (E I J * E K L) := by
          rw [Finset.sum_mul]
          refine Finset.sum_congr rfl fun I _ => ?_
          rw [Finset.sum_mul]
          exact Finset.sum_congr rfl fun J _ => smul_mul_assoc _ _ _
      _ = ∑ I : Conf M, ∑ J : Conf M, W I J • (if J = K then E I L else 0) := by
          simp_rw [E_mul_E]
      _ = ∑ I : Conf M, W I K • E I L := by
          refine Finset.sum_congr rfl fun I _ => ?_
          rw [Finset.sum_eq_single K]
          · rw [if_pos rfl]
          · intro J _ hJ; rw [if_neg hJ, smul_zero]
          · intro hK; exact absurd (Finset.mem_univ K) hK
  -- Step 3 の右辺
  have hright : ∀ K L : Conf M, E K L * W = ∑ J : Conf M, W L J • E K J := by
    intro K L
    calc E K L * W
        = E K L * (∑ I : Conf M, ∑ J : Conf M, W I J • E I J) := by rw [← hexp]
      _ = ∑ I : Conf M, ∑ J : Conf M, W I J • (E K L * E I J) := by
          rw [Finset.mul_sum]
          refine Finset.sum_congr rfl fun I _ => ?_
          rw [Finset.mul_sum]
          exact Finset.sum_congr rfl fun J _ => mul_smul_comm _ _ _
      _ = ∑ I : Conf M, ∑ J : Conf M, W I J • (if L = I then E K J else 0) := by
          simp_rw [E_mul_E]
      _ = ∑ J : Conf M, W L J • E K J := by
          rw [Finset.sum_eq_single L]
          · exact Finset.sum_congr rfl fun J _ => by rw [if_pos rfl]
          · intro I _ hI
            exact Finset.sum_eq_zero fun J _ => by rw [if_neg (Ne.symm hI), smul_zero]
          · intro hL; exact absurd (Finset.mem_univ L) hL
  -- 係数の比較（E_{PQ} の係数は (P, Q) 成分）
  have hcoefL : ∀ (a : Conf M → ℂ) (L P Q : Conf M),
      (∑ I : Conf M, a I • E I L) P Q = if L = Q then a P else 0 := by
    intro a L P Q
    rw [Matrix.sum_apply, Finset.sum_eq_single P]
    · rw [Matrix.smul_apply, hE]
      by_cases hQ : L = Q <;> simp [hQ]
    · intro I _ hI
      rw [Matrix.smul_apply, hE, if_neg (fun hc => hI hc.1), smul_zero]
    · intro hP; exact absurd (Finset.mem_univ P) hP
  have hcoefR : ∀ (b : Conf M → ℂ) (K P Q : Conf M),
      (∑ J : Conf M, b J • E K J) P Q = if K = P then b Q else 0 := by
    intro b K P Q
    rw [Matrix.sum_apply, Finset.sum_eq_single Q]
    · rw [Matrix.smul_apply, hE]
      by_cases hP : K = P <;> simp [hP]
    · intro J _ hJ
      rw [Matrix.smul_apply, hE, if_neg (fun hc => hJ hc.2), smul_zero]
    · intro hQ; exact absurd (Finset.mem_univ Q) hQ
  have hcomm : ∀ K L P Q : Conf M,
      (if L = Q then W P K else 0) = (if K = P then W L Q else 0) := by
    intro K L P Q
    rw [← hcoefL (fun I => W I K) L P Q, ← hcoefR (fun J => W L J) K P Q,
      ← hleft, ← hright, h]
  -- 場合 1: 対角係数は共通
  have hdiag : ∀ K L : Conf M, W K K = W L L := by
    intro K L
    have := hcomm K L K L
    rwa [if_pos rfl, if_pos rfl] at this
  -- 場合 2: 非対角係数は 0
  have hoff : ∀ K L : Conf M, K ≠ L → W L K = 0 := by
    intro K L hKL
    have := hcomm K L K K
    rw [if_neg (Ne.symm hKL), if_pos rfl] at this
    exact this.symm
  -- Step 4
  let K₀ : Conf M := fun _ => 0
  refine ⟨W K₀ K₀, ?_⟩
  calc W
      = ∑ I : Conf M, ∑ J : Conf M, W I J • E I J := hexp
    _ = ∑ P : Conf M, W P P • E P P := by
        refine Finset.sum_congr rfl fun I _ => ?_
        rw [Finset.sum_eq_single I]
        · intro J _ hJ; rw [hoff J I hJ, zero_smul]
        · intro hI; exact absurd (Finset.mem_univ I) hI
    _ = ∑ P : Conf M, W K₀ K₀ • E P P :=
        Finset.sum_congr rfl fun P _ => by rw [hdiag P K₀]
    _ = W K₀ K₀ • ∑ P : Conf M, E P P := (Finset.smul_sum ..).symm
    _ = W K₀ K₀ • (1 : TensorPow M) := by rw [← one_eq_sum_E]

/-- 同じ主張を抽象テンソル冪表現 `AbstractTensorPow M` 側で述べたもの。
`tensorPowAlgEquiv` による移送で得られる（表現の橋渡しが実際に働くことの確認）。 -/
theorem centralizer_is_scalar_abstract {M : ℕ} (W : AbstractTensorPow M)
    (h : ∀ x : AbstractTensorPow M, W * x = x * W) :
    ∃ c : ℂ, W = c • (1 : AbstractTensorPow M) := by
  set e := tensorPowAlgEquiv M with he
  obtain ⟨c, hc⟩ := centralizer_is_scalar (e W) fun y => by
    have := h (e.symm y)
    have h' := congrArg e this
    simpa using h'
  refine ⟨c, ?_⟩
  have : e.symm (e W) = e.symm (c • (1 : TensorPow M)) := congrArg e.symm hc
  simpa using this

end Ising2D
