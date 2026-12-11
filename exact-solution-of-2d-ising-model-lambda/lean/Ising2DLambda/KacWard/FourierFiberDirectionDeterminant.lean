import Ising2DLambda.KacWard.FourierFiberDirectionBijection
import Ising2DLambda.KacWard.FourierBlockFiberDeterminantProduct
import Ising2DLambda.AlgebraicEigenvalue.QbarPolynomialDeterminantFunctionExpansion
import Ising2DLambda.AlgebraicEigenvalue.PermutationSignTransport
import Ising2DLambda.KacWard.AdmissibleDirectionPermutationSigns

namespace Ising2DLambda.KacWard

open Ising2DLambda.AlgebraicEigenvalue

/-- 本文の主張 `claim_fourier_fiber_direction_determinant`。
ファイバー `𝒥_m` と方向写像 `d_m` は `claim_fourier_fiber_direction_bijection` の `fourierFiberDirectionEquiv` で、
`d_m⁻¹(δ) = κ⁻¹(ϖ,ς,δ)` はその逆写像の定義である。
本文の順に、まず成分の等式 `(T|_{𝒥_m×𝒥_m})_{d_m⁻¹(δ),d_m⁻¹(δ')} = (I − x M̆)_{δ,δ'}` を
`claim_fourier_mode_block_entries`（`fourier_mode_block_entries`）から示し（`hentry`）、
両辺の行列式を本文の定義 `def_qbar_polynomial_determinant` の置換の有限和へ開き
（順序は、塊の添字集合では向き付き辺の順序の制限、方向番号では `0 < 1 < 2 < 3`）、
置換 `σ` を `d_m ∘ σ ∘ d_m⁻¹` へ移す全単射で再添字付けする。符号は
`claim_permutation_sign_transport`（`finiteOrderedSign_permCongr`）で一致し、
成分の有限積は `δ = d_m(j)` と再添字付けして成分の等式で一致する。 -/
theorem fourier_fiber_direction_determinant {L : ℕ} [NeZero L]
    (z : Qbar) (s : SpinStructure)
    (κ : OrientedEdge L ≃ {u // u ∈ fourierModeIndexSet L s})
    (m : FourierModePair L s) :
    qbarPolynomialDeterminant (fun i j :
      {e : OrientedEdge L // fourierModeBlockIndex s κ e = m} =>
        (1 - (Polynomial.X : QbarPoly) •
          (modeBlockMatrix z s κ).map Polynomial.C) i.1 j.1) =
      qbarPolynomialDeterminant (1 - (Polynomial.X : QbarPoly) •
        (modeSmallMatrix z m.1.1 m.1.2).map Polynomial.C) := by
  classical
  let Jm := {u : OrientedEdge L // fourierModeBlockIndex s κ u = m}
  let e : Jm ≃ ZMod 4 := fourierFiberDirectionEquiv s κ m
  let A : Matrix Jm Jm QbarPoly :=
    fun i j => (1 - (Polynomial.X : QbarPoly) •
      (modeBlockMatrix z s κ).map Polynomial.C) i.1 j.1
  let M : Matrix (ZMod 4) (ZMod 4) QbarPoly :=
    1 - (Polynomial.X : QbarPoly) • (modeSmallMatrix z m.1.1 m.1.2).map Polynomial.C
  -- 本文の成分の等式 `(T|_{𝒥_m×𝒥_m})_{d_m⁻¹(δ),d_m⁻¹(δ')} = (I - x M̆)_{δ,δ'}`。
  have hentry (δ δ' : ZMod 4) : A (e.symm δ) (e.symm δ') = M δ δ' := by
    change (1 - (Polynomial.X : QbarPoly) •
      (modeBlockMatrix z s κ).map Polynomial.C)
        (κ.symm ⟨(m.1.1, m.1.2, δ), m.2⟩)
        (κ.symm ⟨(m.1.1, m.1.2, δ'), m.2⟩) = _
    rw [fourier_mode_block_entries]
    simp [M]
  change qbarPolynomialDeterminant A = qbarPolynomialDeterminant M
  calc qbarPolynomialDeterminant A
      = ∑ σ : Equiv.Perm Jm,
          Polynomial.C ((qbarPermutationSign σ : ℤ) : Qbar) * ∏ i : Jm, A i (σ i) := rfl
    -- 置換 `σ` を `d_m ∘ σ ∘ d_m⁻¹` へ移す全単射による有限和の再添字付け。
    _ = ∑ τ : Equiv.Perm (ZMod 4),
          Polynomial.C ((qbarPermutationSign (e.permCongr.symm τ) : ℤ) : Qbar) *
            ∏ i : Jm, A i (e.permCongr.symm τ i) :=
        Fintype.sum_equiv e.permCongr _ _ fun σ => by rw [Equiv.symm_apply_apply]
    -- 符号: `sgn_𝒥(d_m⁻¹ ∘ τ ∘ d_m) = sgn_{ℤ/4ℤ}(τ)`（`claim_permutation_sign_transport`）。
    _ = ∑ τ : Equiv.Perm (ZMod 4),
          Polynomial.C ((qbarPermutationSign τ : ℤ) : Qbar) *
            ∏ i : Jm, A i (e.permCongr.symm τ i) := by
        refine Finset.sum_congr rfl fun τ _ => ?_
        have hsign : qbarPermutationSign (e.permCongr.symm τ) = qbarPermutationSign τ := by
          have h := IndependentFiniteOrderedSign.finiteOrderedSign_permCongr e
            (e.permCongr.symm τ)
          rw [Equiv.apply_symm_apply] at h
          exact h.symm
        rw [hsign]
    -- 成分の有限積: `δ = d_m(i)` と再添字付けし、成分の等式を使う。
    _ = ∑ τ : Equiv.Perm (ZMod 4),
          Polynomial.C ((qbarPermutationSign τ : ℤ) : Qbar) * ∏ δ : ZMod 4, M δ (τ δ) := by
        refine Finset.sum_congr rfl fun τ _ => ?_
        congr 1
        refine Fintype.prod_equiv e (fun i : Jm => A i (e.permCongr.symm τ i))
          (fun δ : ZMod 4 => M δ (τ δ)) fun i => ?_
        rw [← hentry (e i) (τ (e i)), Equiv.symm_apply_apply]
        simp [Equiv.permCongr_apply]
    _ = qbarPolynomialDeterminant M := rfl

end Ising2DLambda.KacWard
