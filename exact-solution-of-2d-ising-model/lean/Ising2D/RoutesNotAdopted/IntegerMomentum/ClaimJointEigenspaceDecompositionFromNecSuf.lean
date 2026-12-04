/-
# 数演算子の同時固有空間分解（導出: 具体版は必要十分版の特殊化である）

具体版 `Ising2D/RoutesNotAdopted/IntegerMomentum/ClaimJointEigenspaceDecomposition.lean`（参照用ノート
`structured-latex/notes/integer_momentum_route_not_adopted.ts` の `trace_of_number_operator_product`・
`joint_eigenspace_decomposition` の形式化の記録）の主張が、必要十分版 `Ising2D/NecSuf/JointEigenspace.lean`
（台が環で `n_i` が互いに可換な冪等元であること、トレースについては加法的かつ巡回的な汎関数と CAR）の特殊化として
得られることを述べる。具体版の証明はノートの人手の鎖をたどり、本ファイルを使わない。
-/
import Ising2D.RoutesNotAdopted.IntegerMomentum.ClaimJointEigenspaceDecomposition
import Ising2D.NecSuf.JointEigenspace

namespace Ising2D

namespace FermiSetup

variable {M : ℕ} {K : IsingConst} (F : FermiSetup M K)

/-- `Q_T` が必要十分版 `NecSuf.projOn` の特殊化であること（`R_μ^{(e)}` は `NecSuf.projFactor`）。 -/
theorem Qproj_eq_projOn_of_necSuf (T : Finset F.Idx) :
    F.Qproj T = NecSuf.projOn F.nOp F.commute_nOp_nOp Finset.univ T := rfl

/-- `Qproj_mul_self` を必要十分版 `NecSuf.projOn_mul_self` の特殊化として得る。 -/
theorem Qproj_mul_self_of_necSuf (T : Finset F.Idx) : F.Qproj T * F.Qproj T = F.Qproj T := by
  rw [F.Qproj_eq_projOn_of_necSuf]
  exact NecSuf.projOn_mul_self F.nOp_mul_self _ _

/-- `Qproj_mul_Qproj_of_ne` を必要十分版 `NecSuf.projOn_mul_projOn_of_ne` の特殊化として得る。 -/
theorem Qproj_mul_Qproj_of_ne_of_necSuf {T T' : Finset F.Idx} (h : T ≠ T') :
    F.Qproj T * F.Qproj T' = 0 := by
  obtain ⟨ν, hν⟩ : ∃ ν : F.Idx, ¬(ν ∈ T ↔ ν ∈ T') := by
    by_contra hc
    push Not at hc
    exact h (Finset.ext fun ν => hc ν)
  rw [F.Qproj_eq_projOn_of_necSuf, F.Qproj_eq_projOn_of_necSuf]
  exact NecSuf.projOn_mul_projOn_of_ne F.nOp_mul_self (Finset.mem_univ ν) hν

/-- `sum_Qproj` を必要十分版 `NecSuf.sum_projOn` の特殊化として得る。 -/
theorem sum_Qproj_of_necSuf : ∑ T : Finset F.Idx, F.Qproj T = 1 := by
  have := NecSuf.sum_projOn (n := F.nOp) (hn := F.commute_nOp_nOp) Finset.univ
  rw [Finset.powerset_univ] at this
  exact this

/-- `nOp_mul_Qproj` を必要十分版 `NecSuf.num_mul_projOn` の特殊化として得る。 -/
theorem nOp_mul_Qproj_of_necSuf (ν : F.Idx) (T : Finset F.Idx) :
    F.nOp ν * F.Qproj T = (if ν ∈ T then (1 : ℂ) else 0) • F.Qproj T := by
  have h := NecSuf.num_mul_projOn (n := F.nOp) (hn := F.commute_nOp_nOp)
    F.nOp_mul_self (T := T) (Finset.mem_univ ν)
  rw [F.Qproj_eq_projOn_of_necSuf, h]
  by_cases hT : ν ∈ T <;> simp [hT]

/-- `trace_of_number_operator_product` の帰納段階 `two_mul_trace_nOp_mul_QprojOn`（`2 tr(n_jP) = tr(P)`）を、
必要十分版 `NecSuf.tau_num_mul_add_self`（加法的かつ巡回的な汎関数 `τ = tr`）の特殊化として得る。 -/
theorem two_mul_trace_nOp_mul_QprojOn_of_necSuf {s : Finset F.Idx} {j : F.Idx} (hj : j ∉ s)
    (T : Finset F.Idx) :
    2 * (F.nOp j * F.QprojOn s T).trace = (F.QprojOn s T).trace := by
  have hcP : F.cre j * F.QprojOn s T = F.QprojOn s T * F.cre j :=
    (F.commute_QprojOn fun i hi => by
      have h : Commute (F.cre j) (F.nOp i) := F.commute_cre_nOp (fun e => hj (e ▸ hi))
      by_cases hT : i ∈ T
      · rw [F.numFactor_of_mem hT]; exact h
      · rw [F.numFactor_of_notMem hT]; exact F.commute_one_sub_nOp_of_commute h).eq
  have h := NecSuf.tau_num_mul_add_self (Matrix.trace : TensorPow M → ℂ)
    (fun x y => Matrix.trace_add x y) (fun x y => Matrix.trace_mul_comm x y) F.cre F.ann j
    (F.QprojOn s T) (F.acomm_cre_ann_self j) hcP (F.commute_ann_QprojOn hj T).eq
  rw [two_mul]
  exact h

/-- `trace_Qproj` の必要十分版の形 `2^{|𝓘|} tr(Q_ε) = tr(I) = 2^M` を、必要十分版
`NecSuf.two_pow_smul_tau_projOn`（加法的かつ巡回的な汎関数 `τ = tr`）の特殊化として得る。 -/
theorem two_pow_mul_trace_Qproj_of_necSuf (T : Finset F.Idx) :
    ((2 ^ F.I.card : ℕ) : ℂ) * (F.Qproj T).trace = ((2 ^ M : ℕ) : ℂ) := by
  have h := NecSuf.two_pow_smul_tau_projOn F.cre F.ann F.commute_nOp_nOp
    (Matrix.trace : TensorPow M → ℂ) (fun x y => Matrix.trace_add x y)
    (fun x y => Matrix.trace_mul_comm x y) F.acomm_cre_ann_self
    (fun i j hij => F.commute_cre_nOp hij) (fun i j hij => F.commute_ann_nOp hij)
    Finset.univ T
  rw [trace_one_tensorPow, F.card_univ_Idx, nsmul_eq_mul] at h
  rw [F.Qproj_eq_projOn_of_necSuf]
  exact h

end FermiSetup

end Ising2D
