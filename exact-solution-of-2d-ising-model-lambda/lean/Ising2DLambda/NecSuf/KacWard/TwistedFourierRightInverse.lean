/- `claim_twisted_fourier_right_inverse` の必要十分版。
   本文の段（一つの座標のモード和 `∑ z^{j_e}(z^{-1})^{j_f} = L[j_e=j_f]`、成分の積の和への分解、
   終点と方向の単射性による判定）をこの中で辿る。仮定は次だけである。
   - 有限添字と、終点・方向の組の単射性（`claim_target_direction_bijection`）。
   - 端点モードベクトルとその双対の定義式（各座標の冪の積、方向が違えば零）。
   - モードの定義（`z^L = σ`、`σ ≠ 0`）と `ξ^L = σ`、座標の代表が `L` 未満で単射であること。
   - モードの冪和（`claim_twisted_mode_power_sum`）と `L ≠ 0`。 -/
import Ising2DLambda.NecSuf.KacWard.DualTwistedFourierMatrix
import Ising2DLambda.NecSuf.KacWard.TwistedFourierMatrix
import Mathlib

namespace Ising2DLambda.NecSuf.KacWard

open BigOperators

/-- 本文の一つの座標のモード和。`k = i + L - j` と置き、`z^i (z^{-1})^j = σ^{-1} z^k`、
冪和で `σ^{-1} ξ^k L[L ∣ k]`、`L ∣ k ↔ i = j` と `k = L` のとき `ξ^L = σ` で `L[i=j]` となる。 -/
theorem coordinateKernel_necSuf {F U : Type*} [Field F] [Fintype U] (emb : U → F)
    {L : ℕ} (hL : 1 ≤ L) {σ ξ : F} (hσ : σ ≠ 0)
    (hmem : ∀ z, emb z ^ L = σ) (hξ : ξ ^ L = σ)
    (hsum : ∀ k : ℕ, (∑ z, emb z ^ k) = ξ ^ k * (if L ∣ k then (L : F) else 0))
    (i j : ℕ) (hi : i < L) (hj : j < L) :
    (∑ z, emb z ^ i * (emb z)⁻¹ ^ j) = if i = j then (L : F) else 0 := by
  classical
  let k := i + L - j
  have hjle : j ≤ i + L := by omega
  have hkadd : k + j = i + L := Nat.sub_add_cancel hjle
  have hterm (z : U) : emb z ^ i * (emb z)⁻¹ ^ j = σ⁻¹ * emb z ^ k := by
    have hz0 : emb z ≠ 0 := by
      intro hzero
      apply hσ
      rw [← hmem z, hzero]
      simp [Nat.ne_of_gt hL]
    apply (mul_right_cancel₀ (pow_ne_zero j hz0))
    have hright : (σ⁻¹ * emb z ^ k) * emb z ^ j = emb z ^ i := by
      calc
        (σ⁻¹ * emb z ^ k) * emb z ^ j = σ⁻¹ * emb z ^ (k + j) := by
          rw [mul_assoc, pow_add]
        _ = σ⁻¹ * emb z ^ (i + L) := by rw [hkadd]
        _ = σ⁻¹ * (emb z ^ i * σ) := by rw [pow_add, hmem z]
        _ = emb z ^ i := by field_simp
    calc
      (emb z ^ i * (emb z)⁻¹ ^ j) * emb z ^ j = emb z ^ i := by
        rw [inv_pow]
        simp [hz0]
      _ = (σ⁻¹ * emb z ^ k) * emb z ^ j := hright.symm
  have hdiv : L ∣ k ↔ i = j := by
    constructor
    · intro hd
      have hkpos : 0 < k := by dsimp [k]; omega
      have hklt : k < 2 * L := by dsimp [k]; omega
      have hk_eq : k = L := by
        by_contra hne
        rcases lt_or_gt_of_ne hne with hsmall | hlarge
        · exact (Nat.not_dvd_of_pos_of_lt hkpos hsmall) hd
        · have hdsub : L ∣ k - L := (Nat.dvd_sub_self_right).2 (Or.inl hd)
          exact (Nat.not_dvd_of_pos_of_lt (by omega) (by omega)) hdsub
      omega
    · intro heq
      subst j
      have hk_eq : k = L := by omega
      rw [hk_eq]
  calc
    (∑ z, emb z ^ i * (emb z)⁻¹ ^ j)
        = ∑ z, σ⁻¹ * emb z ^ k := by
          apply Finset.sum_congr rfl
          intro z _
          exact hterm z
    _ = σ⁻¹ * (∑ z, emb z ^ k) := by
      rw [Finset.mul_sum]
    _ = σ⁻¹ * (ξ ^ k * (if L ∣ k then (L : F) else 0)) := by
      rw [hsum k]
    _ = if i = j then (L : F) else 0 := by
      simp only [hdiv]
      by_cases heq : i = j
      · subst j
        have hk_eq : k = L := by omega
        simp [hk_eq, hξ, hσ]
      · simp [heq]

theorem fourier_rightInverse_necSuf
    {E U V D X Y F : Type*} [Fintype E] [Fintype U] [Fintype V] [Fintype D]
    [DecidableEq E] [DecidableEq D] [DecidableEq X] [DecidableEq Y]
    [Field F] (κ : E ≃ U × V × D) (loc : E → X × Y) (dir : E → D)
    (hindex : Function.Injective (fun e => (loc e, dir e)))
    (A Abar : U → Y → F) (B Bbar : V → X → F)
    (ψ ψbar : (U × V × D) → E → F)
    (hψ : ∀ m e, ψ m e = if dir e = m.2.2 then A m.1 (loc e).2 * B m.2.1 (loc e).1 else 0)
    (hψbar : ∀ m e, ψbar m e = if dir e = m.2.2 then Abar m.1 (loc e).2 * Bbar m.2.1 (loc e).1 else 0)
    -- 各座標の冪: 横は `u^{j}`・`(u^{-1})^{j}`、縦は `v^{i}`・`(v^{-1})^{i}`。
    (embU : U → F) (embV : V → F) (yv : Y → ℕ) (xv : X → ℕ)
    (hA : ∀ u y, A u y = embU u ^ yv y) (hAbar : ∀ u y, Abar u y = (embU u)⁻¹ ^ yv y)
    (hB : ∀ v x, B v x = embV v ^ xv x) (hBbar : ∀ v x, Bbar v x = (embV v)⁻¹ ^ xv x)
    {L : ℕ} (hL : 1 ≤ L) (hLF : (L : F) ≠ 0)
    (hyv : Function.Injective yv) (hylt : ∀ y, yv y < L)
    (hxv : Function.Injective xv) (hxlt : ∀ x, xv x < L)
    {σa σb ξa ξb : F} (hσa : σa ≠ 0) (hσb : σb ≠ 0)
    (hmemU : ∀ u, embU u ^ L = σa) (hmemV : ∀ v, embV v ^ L = σb)
    (hξa : ξa ^ L = σa) (hξb : ξb ^ L = σb)
    (hsumU : ∀ k : ℕ, (∑ u, embU u ^ k) = ξa ^ k * (if L ∣ k then (L : F) else 0))
    (hsumV : ∀ k : ℕ, (∑ v, embV v ^ k) = ξb ^ k * (if L ∣ k then (L : F) else 0)) :
    fourierMatrix κ ψ * fourierInverseCandidate ((L : F) * (L : F))⁻¹ κ ψbar = 1 := by
  classical
  have hc : (L : F) * (L : F) ≠ 0 := mul_ne_zero hLF hLF
  -- 二つの座標のモード和（本文の横モード和と縦モード和）
  have hU : ∀ y y' : Y, (∑ u : U, A u y * Abar u y') = if y = y' then (L : F) else 0 := by
    intro y y'
    simp only [hA, hAbar]
    rw [coordinateKernel_necSuf embU hL hσa hmemU hξa hsumU (yv y) (yv y') (hylt y) (hylt y')]
    simp only [hyv.eq_iff]
  have hV : ∀ x x' : X, (∑ v : V, B v x * Bbar v x') = if x = x' then (L : F) else 0 := by
    intro x x'
    simp only [hB, hBbar]
    rw [coordinateKernel_necSuf embV hL hσb hmemV hξb hsumV (xv x) (xv x') (hxlt x) (hxlt x')]
    simp only [hxv.eq_iff]
  have hinner (e f : E) :
      (∑ g : E, ψ (κ g) e * ψbar (κ g) f) =
        if e = f then (L : F) * (L : F) else 0 := by
    calc
      (∑ g : E, ψ (κ g) e * ψbar (κ g) f)
          = ∑ m : U × V × D, ψ m e * ψbar m f := by
              exact Fintype.sum_equiv κ _ _ (fun _ => rfl)
      _ = if e = f then (L : F) * (L : F) else 0 := by
        simp only [Fintype.sum_prod_type]
        by_cases hd : dir e = dir f
        · simp [hψ, hψbar, hd]
          have hfactor :
              (∑ u : U, ∑ v : V,
                A u (loc e).2 * B v (loc e).1 *
                  (Abar u (loc f).2 * Bbar v (loc f).1)) =
              (∑ u : U, A u (loc e).2 * Abar u (loc f).2) *
              (∑ v : V, B v (loc e).1 * Bbar v (loc f).1) := by
            rw [Finset.sum_mul_sum]
            apply Finset.sum_congr rfl
            intro u _
            apply Finset.sum_congr rfl
            intro v _
            ring
          rw [hfactor, hU, hV]
          by_cases hef : e = f
          · subst f
            simp
          · have hcoord : (loc e).2 ≠ (loc f).2 ∨ (loc e).1 ≠ (loc f).1 := by
              by_contra h
              push Not at h
              apply hef
              apply hindex
              apply Prod.ext
              · exact Prod.ext h.2 h.1
              · exact hd
            rcases hcoord with h | h <;> simp [hef, h]
        · simp [hψ, hψbar, hd]
          intro hef
          exact (hd (congrArg dir hef)).elim
  apply Matrix.ext
  intro e f
  rw [Matrix.one_apply]
  simp only [Matrix.mul_apply, fourierMatrix, fourierInverseCandidate,
    dualFourierMatrix, Matrix.smul_apply, smul_eq_mul]
  calc
    (∑ g : E, ψ (κ g) e * (((L : F) * (L : F))⁻¹ * ψbar (κ g) f))
        = ((L : F) * (L : F))⁻¹ * (∑ g : E, ψ (κ g) e * ψbar (κ g) f) := by
          rw [Finset.mul_sum]
          apply Finset.sum_congr rfl
          intro g _
          ring
    _ = ((L : F) * (L : F))⁻¹ * (if e = f then (L : F) * (L : F) else 0) := by rw [hinner]
    _ = if e = f then 1 else 0 := by
      by_cases hef : e = f
      · simp only [if_pos hef]
        exact inv_mul_cancel₀ hc
      · simp [hef]

end Ising2DLambda.NecSuf.KacWard
