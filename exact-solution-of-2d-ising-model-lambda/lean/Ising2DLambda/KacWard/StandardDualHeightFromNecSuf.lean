import Ising2DLambda.KacWard.StandardDualHeight
import Ising2DLambda.NecSuf.KacWard.StandardDualHeight

namespace Ising2DLambda.KacWard

open Ising2DLambda.PartitionPolynomial Ising2DLambda.TransferMatrix

/-- 一般の横断関数へ実際の辺通過偶奇を入れた値は具体版と一致する。 -/
theorem standardDualHeight_from_necSuf (L m : ℕ) [NeZero L]
    (γ : Fin (m + 1) → OrientedEdge L)
    (cell : ZMod L × ZMod L) :
    standardDualHeight L m γ cell =
      Ising2DLambda.NecSuf.KacWard.standardDualHeight L
        (fun i j => walkBaseEdgeParity γ (edgeOfRow L false i j))
        (fun i j => walkBaseEdgeParity γ (edgeOfRow L true i j)) cell := rfl

/-- 縦方向の具体式は、横断関数の一般式へ実際の通過偶奇を代入したもの。 -/
theorem standardDualHeight_vertical_internal_from_necSuf (L m : ℕ) [NeZero L]
    (γ : Fin (m + 1) → OrientedEdge L)
    (i j : ℕ) (hi : i < L) (hj : j + 1 < L)
    (hvertex : ∀ r : ℕ, 1 ≤ r → r ≤ i →
      (walkBaseEdgeParity γ (edgeOfRow L false (r : ZMod L) (j : ZMod L)) +
        walkBaseEdgeParity γ
          (edgeOfRow L false (r : ZMod L) ((j + 1 : ℕ) : ZMod L)) +
        walkBaseEdgeParity γ
          (edgeOfRow L true ((r - 1 : ℕ) : ZMod L) ((j + 1 : ℕ) : ZMod L)) +
        walkBaseEdgeParity γ
          (edgeOfRow L true (r : ZMod L) ((j + 1 : ℕ) : ZMod L))) % 2 = 0) :
    standardDualHeight L m γ
        ((i : ZMod L), ((j + 1 : ℕ) : ZMod L)) =
      (standardDualHeight L m γ
        ((i : ZMod L), (j : ZMod L)) +
        walkBaseEdgeParity γ
          (edgeOfRow L true (i : ZMod L) ((j + 1 : ℕ) : ZMod L))) % 2 := by
  simpa only [← standardDualHeight_from_necSuf] using
    Ising2DLambda.NecSuf.KacWard.standardDualHeight_vertical_internal L
      (fun i j => walkBaseEdgeParity γ (edgeOfRow L false i j))
      (fun i j => walkBaseEdgeParity γ (edgeOfRow L true i j))
      i j hi hj hvertex

/-- 閉歩道の四辺偶奇を一般の横断関数に代入した具体式。 -/
theorem closedWalk_standardDualHeight_vertical_internal_from_necSuf
    (L m : ℕ) [NeZero L]
    (γ : Fin (m + 1) → OrientedEdge L) (hγ : closedNonbacktrackingWalk γ)
    (i j : ℕ) (hi : i < L) (hj : j + 1 < L) :
    standardDualHeight L m γ
        ((i : ZMod L), ((j + 1 : ℕ) : ZMod L)) =
      (standardDualHeight L m γ ((i : ZMod L), (j : ZMod L)) +
        walkBaseEdgeParity γ
          (edgeOfRow L true (i : ZMod L) ((j + 1 : ℕ) : ZMod L))) % 2 := by
  have hfour : ∀ r : ℕ, 1 ≤ r → r ≤ i →
      (walkBaseEdgeParity γ
          (edgeOfRow L false (r : ZMod L) ((j + 1 : ℕ) : ZMod L)) +
        walkBaseEdgeParity γ (edgeOfRow L false (r : ZMod L) (j : ZMod L)) +
        walkBaseEdgeParity γ
          (edgeOfRow L true (r : ZMod L) ((j + 1 : ℕ) : ZMod L)) +
        walkBaseEdgeParity γ
          (edgeOfRow L true ((r - 1 : ℕ) : ZMod L) ((j + 1 : ℕ) : ZMod L))) % 2 = 0 := by
    intro r hr1 _
    have h := closedWalk_four_edge_parity γ hγ
      (r : ZMod L) ((j + 1 : ℕ) : ZMod L)
    have hr : ((r : ZMod L) - 1) = ((r - 1 : ℕ) : ZMod L) := by
      rw [Nat.cast_sub hr1]
      norm_num
    have hjcast : (((j + 1 : ℕ) : ZMod L) - 1) = (j : ZMod L) := by
      simp
    rw [hr, hjcast] at h
    omega
  simpa only [← standardDualHeight_from_necSuf] using
    Ising2DLambda.NecSuf.KacWard.closedWalk_standardDualHeight_vertical_internal L
      (fun i j => walkBaseEdgeParity γ (edgeOfRow L false i j))
      (fun i j => walkBaseEdgeParity γ (edgeOfRow L true i j))
      i j hi hj hfour

/-- 閉歩道の頂点の四辺偶奇を一般の隣列保存へ入れる。 -/
theorem closedWalk_horizontal_column_parity_invariant_from_necSuf {L m : ℕ} [NeZero L]
    (γ : Fin (m + 1) → OrientedEdge L)
    (hγ : closedNonbacktrackingWalk γ) (j : ZMod L) :
    (∑ i : ZMod L, walkBaseEdgeParity γ (edgeOfRow L false i j)) % 2 =
      (∑ i : ZMod L, walkBaseEdgeParity γ (edgeOfRow L false i (j + 1))) % 2 := by
  have hvertex (i : ZMod L) :
      (walkBaseEdgeParity γ (edgeOfRow L false i j) +
        walkBaseEdgeParity γ (edgeOfRow L false i (j + 1)) +
        walkBaseEdgeParity γ (edgeOfRow L true (i - 1) (j + 1)) +
        walkBaseEdgeParity γ (edgeOfRow L true i (j + 1))) % 2 = 0 := by
    have h := closedWalk_four_edge_parity γ hγ i (j + 1)
    simp only [add_sub_cancel_right] at h
    omega
  exact Ising2DLambda.NecSuf.KacWard.horizontalCross_column_parity_invariant L
    (fun i j => walkBaseEdgeParity γ (edgeOfRow L false i j))
    (fun i j => walkBaseEdgeParity γ (edgeOfRow L true i j))
    j hvertex

/-- 閉歩道の頂点の四辺偶奇を一般の隣行保存へ入れる。 -/
theorem closedWalk_vertical_row_parity_invariant_from_necSuf {L m : ℕ} [NeZero L]
    (γ : Fin (m + 1) → OrientedEdge L)
    (hγ : closedNonbacktrackingWalk γ) (i : ZMod L) :
    (∑ j : ZMod L, walkBaseEdgeParity γ (edgeOfRow L true i j)) % 2 =
      (∑ j : ZMod L, walkBaseEdgeParity γ (edgeOfRow L true (i + 1) j)) % 2 := by
  have hvertex (j : ZMod L) :
      (walkBaseEdgeParity γ (edgeOfRow L true i j) +
        walkBaseEdgeParity γ (edgeOfRow L true (i + 1) j) +
        walkBaseEdgeParity γ (edgeOfRow L false (i + 1) (j - 1)) +
        walkBaseEdgeParity γ (edgeOfRow L false (i + 1) j)) % 2 = 0 := by
    have h := closedWalk_four_edge_parity γ hγ (i + 1) j
    simp only [add_sub_cancel_right] at h
    omega
  exact Ising2DLambda.NecSuf.KacWard.verticalCross_row_parity_invariant L
    (fun i j => walkBaseEdgeParity γ (edgeOfRow L false i j))
    (fun i j => walkBaseEdgeParity γ (edgeOfRow L true i j))
    i hvertex

/-- 横切断線の辺は、最終列の横辺のうちちょうど一つに一致する。 -/
private lemma horizontal_seam_single_edge {L : ℕ} [NeZero L] (b : Edge L) :
    (∑ i : ZMod L,
      if b = edgeOfRow L false i ((L - 1 : ℕ) : ZMod L) then 1 else 0) =
      (if b.val < L ^ 2 ∧ edgeColumn L b = L - 1 then 1 else 0) := by
  have hL : 0 < L := Nat.pos_of_ne_zero (NeZero.ne L)
  have hlast : L - 1 < L := by omega
  rcases (edgeEquiv L).surjective b with ⟨w, hw⟩
  cases w with
  | inl p =>
      rcases p with ⟨r, c⟩
      simp only [edgeEquiv_inl] at hw
      rw [← hw]
      have heq (i : ZMod L) :
          (edgeOfRow L false r c =
            edgeOfRow L false i ((L - 1 : ℕ) : ZMod L)) ↔
            r = i ∧ c.val = L - 1 := by
        constructor
        · intro h
          have hr := congrArg (edgeRow L) h
          have hc := congrArg (edgeColumn L) h
          simp only [edgeRow_edgeOfRow, edgeColumn_edgeOfRow,
            ZMod.val_cast_of_lt hlast] at hr hc
          exact ⟨ZMod.val_injective L hr, hc⟩
        · rintro ⟨rfl, hc⟩
          have hcl : c = ((L - 1 : ℕ) : ZMod L) :=
            ZMod.val_injective L (by simpa [ZMod.val_cast_of_lt hlast] using hc)
          rw [hcl]
      have hh : (∑ i : ZMod L,
          if edgeOfRow L false r c =
            edgeOfRow L false i ((L - 1 : ℕ) : ZMod L) then 1 else 0) =
          if c.val = L - 1 then 1 else 0 := by
        by_cases hc : c.val = L - 1 <;> simp [heq, hc]
      have hbound : (edgeOfRow L false r c).val < L ^ 2 := by
        simpa [edgeOfRow] using rowColumnIndex_lt L r c
      simpa [hbound, edgeColumn_edgeOfRow] using hh
  | inr p =>
      rcases p with ⟨r, c⟩
      simp only [edgeEquiv_inr] at hw
      rw [← hw]
      have hneq (i : ZMod L) :
          edgeOfRow L true r c ≠
            edgeOfRow L false i ((L - 1 : ℕ) : ZMod L) := by
        intro h
        have hv := congrArg Fin.val h
        have hi : (edgeOfRow L false i ((L - 1 : ℕ) : ZMod L)).val < L ^ 2 := by
          simpa [edgeOfRow] using rowColumnIndex_lt L i ((L - 1 : ℕ) : ZMod L)
        have ht : L ^ 2 ≤ (edgeOfRow L true r c).val := by simp [edgeOfRow]
        omega
      have ht : ¬ (edgeOfRow L true r c).val < L ^ 2 := by simp [edgeOfRow]
      simp [hneq, ht]

/-- 縦切断線の辺は、最終行の縦辺のうちちょうど一つに一致する。 -/
private lemma vertical_seam_single_edge {L : ℕ} [NeZero L] (b : Edge L) :
    (∑ j : ZMod L,
      if b = edgeOfRow L true ((L - 1 : ℕ) : ZMod L) j then 1 else 0) =
      (if ¬ b.val < L ^ 2 ∧ edgeRow L b = L - 1 then 1 else 0) := by
  have hL : 0 < L := Nat.pos_of_ne_zero (NeZero.ne L)
  have hlast : L - 1 < L := by omega
  rcases (edgeEquiv L).surjective b with ⟨w, hw⟩
  cases w with
  | inl p =>
      rcases p with ⟨r, c⟩
      simp only [edgeEquiv_inl] at hw
      rw [← hw]
      have hneq (j : ZMod L) :
          edgeOfRow L false r c ≠
            edgeOfRow L true ((L - 1 : ℕ) : ZMod L) j := by
        intro h
        have hv := congrArg Fin.val h
        have hf : (edgeOfRow L false r c).val < L ^ 2 := by
          simpa [edgeOfRow] using rowColumnIndex_lt L r c
        have ht : L ^ 2 ≤
            (edgeOfRow L true ((L - 1 : ℕ) : ZMod L) j).val := by
          simp [edgeOfRow]
        omega
      have hf : (edgeOfRow L false r c).val < L ^ 2 := by
        simpa [edgeOfRow] using rowColumnIndex_lt L r c
      simp [hneq, hf]
  | inr p =>
      rcases p with ⟨r, c⟩
      simp only [edgeEquiv_inr] at hw
      rw [← hw]
      have heq (j : ZMod L) :
          (edgeOfRow L true r c =
            edgeOfRow L true ((L - 1 : ℕ) : ZMod L) j) ↔
            r.val = L - 1 ∧ c = j := by
        constructor
        · intro h
          have hr := congrArg (edgeRow L) h
          have hc := congrArg (edgeColumn L) h
          simp only [edgeRow_edgeOfRow, edgeColumn_edgeOfRow,
            ZMod.val_cast_of_lt hlast] at hr hc
          exact ⟨hr, ZMod.val_injective L hc⟩
        · rintro ⟨hr, rfl⟩
          have hrl : r = ((L - 1 : ℕ) : ZMod L) :=
            ZMod.val_injective L (by simpa [ZMod.val_cast_of_lt hlast] using hr)
          rw [hrl]
      have hh : (∑ j : ZMod L,
          if edgeOfRow L true r c =
            edgeOfRow L true ((L - 1 : ℕ) : ZMod L) j then 1 else 0) =
          if r.val = L - 1 then 1 else 0 := by
        by_cases hr : r.val = L - 1 <;> simp [heq, hr]
      have ht : ¬ (edgeOfRow L true r c).val < L ^ 2 := by
        simp [edgeOfRow]
      simpa [ht, edgeRow_edgeOfRow] using hh

/-- 一般の切断線の数え直しを、基底辺の列と横切断線の指示子へ適用する。 -/
theorem horizontal_seam_column_parity_from_necSuf {L m : ℕ} [NeZero L]
    (γ : Fin (m + 1) → OrientedEdge L) :
    (∑ i : ZMod L, walkBaseEdgeParity γ
      (edgeOfRow L false i ((L - 1 : ℕ) : ZMod L))) % 2 =
      (∑ k : Fin (m + 1), horizontalSeamParity (γ k)) % 2 :=
  Ising2DLambda.NecSuf.KacWard.seam_column_parity (fun k => (γ k).1)
    (fun i => edgeOfRow L false i ((L - 1 : ℕ) : ZMod L))
    (fun b => if b.val < L ^ 2 ∧ edgeColumn L b = L - 1 then 1 else 0)
    horizontal_seam_single_edge

/-- 一般の切断線の数え直しを、基底辺の行と縦切断線の指示子へ適用する。 -/
theorem vertical_seam_row_parity_from_necSuf {L m : ℕ} [NeZero L]
    (γ : Fin (m + 1) → OrientedEdge L) :
    (∑ j : ZMod L, walkBaseEdgeParity γ
      (edgeOfRow L true ((L - 1 : ℕ) : ZMod L) j)) % 2 =
      (∑ k : Fin (m + 1), verticalSeamParity (γ k)) % 2 :=
  Ising2DLambda.NecSuf.KacWard.seam_column_parity (fun k => (γ k).1)
    (fun j => edgeOfRow L true ((L - 1 : ℕ) : ZMod L) j)
    (fun b => if ¬ b.val < L ^ 2 ∧ edgeRow L b = L - 1 then 1 else 0)
    vertical_seam_single_edge

/-- 隣列保存と切断線の偶奇を、一般の全列零化へ入れる。 -/
theorem closedWalk_horizontal_column_parity_zero_from_necSuf {L m : ℕ} [NeZero L]
    (γ : Fin (m + 1) → OrientedEdge L)
    (hγ : closedNonbacktrackingWalk γ)
    (hseam : (∑ k : Fin (m + 1), horizontalSeamParity (γ k)) % 2 = 0)
    (j : ZMod L) :
    (∑ i : ZMod L, walkBaseEdgeParity γ (edgeOfRow L false i j)) % 2 = 0 :=
  Ising2DLambda.NecSuf.KacWard.horizontalCross_column_parity_zero L
    (fun i j => walkBaseEdgeParity γ (edgeOfRow L false i j))
    (closedWalk_horizontal_column_parity_invariant γ hγ)
    ((horizontal_seam_column_parity γ).trans hseam) j

/-- 隣行保存と切断線の偶奇を、一般の全行零化へ入れる。 -/
theorem closedWalk_vertical_row_parity_zero_from_necSuf {L m : ℕ} [NeZero L]
    (γ : Fin (m + 1) → OrientedEdge L)
    (hγ : closedNonbacktrackingWalk γ)
    (hseam : (∑ k : Fin (m + 1), verticalSeamParity (γ k)) % 2 = 0)
    (i : ZMod L) :
    (∑ j : ZMod L, walkBaseEdgeParity γ (edgeOfRow L true i j)) % 2 = 0 :=
  Ising2DLambda.NecSuf.KacWard.verticalCross_row_parity_zero L
    (fun i j => walkBaseEdgeParity γ (edgeOfRow L true i j))
    (closedWalk_vertical_row_parity_invariant γ hγ)
    ((vertical_seam_row_parity γ).trans hseam) i

/-- 長方形の辺偶奇は、一般の横断関数へ実際の通過偶奇を入れたもの。 -/
theorem rectangle_crossing_parity_from_necSuf (L m : ℕ) [NeZero L]
    (γ : Fin (m + 1) → OrientedEdge L)
    (i j : ℕ) (hi : i < L) (hj : j + 1 < L)
    (hvertex : ∀ r : ℕ, 1 ≤ r → r ≤ i →
      (walkBaseEdgeParity γ (edgeOfRow L false (r : ZMod L) (j : ZMod L)) +
        walkBaseEdgeParity γ
          (edgeOfRow L false (r : ZMod L) ((j + 1 : ℕ) : ZMod L)) +
        walkBaseEdgeParity γ
          (edgeOfRow L true ((r - 1 : ℕ) : ZMod L) ((j + 1 : ℕ) : ZMod L)) +
        walkBaseEdgeParity γ
          (edgeOfRow L true (r : ZMod L) ((j + 1 : ℕ) : ZMod L))) % 2 = 0) :
    ((∑ r ∈ Finset.Icc 1 i,
        walkBaseEdgeParity γ (edgeOfRow L false (r : ZMod L) (j : ZMod L))) +
      (∑ r ∈ Finset.Icc 1 i,
        walkBaseEdgeParity γ
          (edgeOfRow L false (r : ZMod L) ((j + 1 : ℕ) : ZMod L))) +
      walkBaseEdgeParity γ (edgeOfRow L true 0 ((j + 1 : ℕ) : ZMod L)) +
      walkBaseEdgeParity γ
        (edgeOfRow L true (i : ZMod L) ((j + 1 : ℕ) : ZMod L))) % 2 = 0 :=
  Ising2DLambda.NecSuf.KacWard.rectangle_crossing_parity L
    (fun i j => walkBaseEdgeParity γ (edgeOfRow L false i j))
    (fun i j => walkBaseEdgeParity γ (edgeOfRow L true i j))
    i j hi hj hvertex

/-- 通過偶奇は既に二で割った余りなので、もう一度二で割っても変わらない。 -/
private lemma walkBaseEdgeParity_mod_two {L m : ℕ}
    (γ : Fin (m + 1) → OrientedEdge L) (edge : Edge L) :
    walkBaseEdgeParity γ edge % 2 = walkBaseEdgeParity γ edge := by
  unfold walkBaseEdgeParity
  exact Nat.mod_mod _ _

/-- 横方向の内部一歩は、一般の横断関数の式へ実際の通過偶奇を代入したもの。 -/
theorem standardDualHeight_horizontal_internal_from_necSuf (L m : ℕ) [NeZero L]
    (γ : Fin (m + 1) → OrientedEdge L)
    (i j : ℕ) (hi : i + 1 < L) (hj : j < L) :
    standardDualHeight L m γ
        (((i + 1 : ℕ) : ZMod L), (j : ZMod L)) =
      (standardDualHeight L m γ
        ((i : ZMod L), (j : ZMod L)) +
        walkBaseEdgeParity γ
          (edgeOfRow L false ((i + 1 : ℕ) : ZMod L) (j : ZMod L))) % 2 := by
  simpa only [← standardDualHeight_from_necSuf] using
    Ising2DLambda.NecSuf.KacWard.standardDualHeight_horizontal_internal L
      (fun i j => walkBaseEdgeParity γ (edgeOfRow L false i j))
      (fun i j => walkBaseEdgeParity γ (edgeOfRow L true i j))
      i j hi hj

theorem standardDualHeight_horizontal_internal_changes_from_necSuf (L m : ℕ) [NeZero L]
    (γ : Fin (m + 1) → OrientedEdge L)
    (i j : ℕ) (hi : i + 1 < L) (hj : j < L) :
    (standardDualHeight L m γ
        (((i + 1 : ℕ) : ZMod L), (j : ZMod L)) ≠
      standardDualHeight L m γ ((i : ZMod L), (j : ZMod L))) ↔
    walkBaseEdgeParity γ
      (edgeOfRow L false ((i + 1 : ℕ) : ZMod L) (j : ZMod L)) = 1 := by
  simpa only [← standardDualHeight_from_necSuf, walkBaseEdgeParity_mod_two] using
    Ising2DLambda.NecSuf.KacWard.standardDualHeight_horizontal_internal_changes L
      (fun i j => walkBaseEdgeParity γ (edgeOfRow L false i j))
      (fun i j => walkBaseEdgeParity γ (edgeOfRow L true i j))
      i j hi hj

theorem standardDualHeight_vertical_internal_changes_from_necSuf (L m : ℕ) [NeZero L]
    (γ : Fin (m + 1) → OrientedEdge L)
    (i j : ℕ) (hi : i < L) (hj : j + 1 < L)
    (hvertex : ∀ r : ℕ, 1 ≤ r → r ≤ i →
      (walkBaseEdgeParity γ (edgeOfRow L false (r : ZMod L) (j : ZMod L)) +
        walkBaseEdgeParity γ
          (edgeOfRow L false (r : ZMod L) ((j + 1 : ℕ) : ZMod L)) +
        walkBaseEdgeParity γ
          (edgeOfRow L true ((r - 1 : ℕ) : ZMod L) ((j + 1 : ℕ) : ZMod L)) +
        walkBaseEdgeParity γ
          (edgeOfRow L true (r : ZMod L) ((j + 1 : ℕ) : ZMod L))) % 2 = 0) :
    (standardDualHeight L m γ
        ((i : ZMod L), ((j + 1 : ℕ) : ZMod L)) ≠
      standardDualHeight L m γ ((i : ZMod L), (j : ZMod L))) ↔
    walkBaseEdgeParity γ
      (edgeOfRow L true (i : ZMod L) ((j + 1 : ℕ) : ZMod L)) = 1 := by
  simpa only [← standardDualHeight_from_necSuf, walkBaseEdgeParity_mod_two] using
    Ising2DLambda.NecSuf.KacWard.standardDualHeight_vertical_internal_changes L
      (fun i j => walkBaseEdgeParity γ (edgeOfRow L false i j))
      (fun i j => walkBaseEdgeParity γ (edgeOfRow L true i j))
      i j hi hj hvertex

theorem standardDualHeight_horizontal_seam_of_line_parity_from_necSuf (L m : ℕ) [NeZero L]
    (γ : Fin (m + 1) → OrientedEdge L) (j : ℕ)
    (hL : 2 ≤ L) (hj : j < L)
    (hline :
      ((∑ r ∈ Finset.Icc 1 (L - 1),
          walkBaseEdgeParity γ (edgeOfRow L false (r : ZMod L) (j : ZMod L))) +
        walkBaseEdgeParity γ (edgeOfRow L false 0 (j : ZMod L))) % 2 = 0) :
    standardDualHeight L m γ (0, (j : ZMod L)) =
      (standardDualHeight L m γ (((L - 1 : ℕ) : ZMod L), (j : ZMod L)) +
        walkBaseEdgeParity γ (edgeOfRow L false 0 (j : ZMod L))) % 2 := by
  simpa only [← standardDualHeight_from_necSuf] using
    Ising2DLambda.NecSuf.KacWard.standardDualHeight_horizontal_seam_of_line_parity L
      (fun i j => walkBaseEdgeParity γ (edgeOfRow L false i j))
      (fun i j => walkBaseEdgeParity γ (edgeOfRow L true i j))
      j hL hj hline

theorem standardDualHeight_horizontal_seam_changes_of_line_parity_from_necSuf
    (L m : ℕ) [NeZero L]
    (γ : Fin (m + 1) → OrientedEdge L) (j : ℕ)
    (hL : 2 ≤ L) (hj : j < L)
    (hline :
      ((∑ r ∈ Finset.Icc 1 (L - 1),
          walkBaseEdgeParity γ (edgeOfRow L false (r : ZMod L) (j : ZMod L))) +
        walkBaseEdgeParity γ (edgeOfRow L false 0 (j : ZMod L))) % 2 = 0) :
    (standardDualHeight L m γ (0, (j : ZMod L)) ≠
      standardDualHeight L m γ (((L - 1 : ℕ) : ZMod L), (j : ZMod L))) ↔
    walkBaseEdgeParity γ (edgeOfRow L false 0 (j : ZMod L)) = 1 := by
  simpa only [← standardDualHeight_from_necSuf, walkBaseEdgeParity_mod_two] using
    Ising2DLambda.NecSuf.KacWard.standardDualHeight_horizontal_seam_changes_of_line_parity L
      (fun i j => walkBaseEdgeParity γ (edgeOfRow L false i j))
      (fun i j => walkBaseEdgeParity γ (edgeOfRow L true i j))
      j hL hj hline

theorem closedWalk_standardDualHeight_vertical_seam_of_line_parity_from_necSuf
    (L m : ℕ) [NeZero L]
    (γ : Fin (m + 1) → OrientedEdge L) (hγ : closedNonbacktrackingWalk γ)
    (i : ℕ) (hL : 2 ≤ L) (hi : i < L)
    (hline :
      ((∑ c ∈ Finset.Icc 1 (L - 1),
          walkBaseEdgeParity γ (edgeOfRow L true (i : ZMod L) (c : ZMod L))) +
        walkBaseEdgeParity γ (edgeOfRow L true (i : ZMod L) 0)) % 2 = 0) :
    standardDualHeight L m γ ((i : ZMod L), 0) =
      (standardDualHeight L m γ ((i : ZMod L), ((L - 1 : ℕ) : ZMod L)) +
        walkBaseEdgeParity γ (edgeOfRow L true (i : ZMod L) 0)) % 2 := by
  have hvertex (j : ℕ) (hj : j + 1 < L) :=
    closedWalk_vertical_internal_vertex_parity L m γ hγ i j
  simpa only [← standardDualHeight_from_necSuf] using
    Ising2DLambda.NecSuf.KacWard.standardDualHeight_vertical_seam_of_line_parity L
      (fun i j => walkBaseEdgeParity γ (edgeOfRow L false i j))
      (fun i j => walkBaseEdgeParity γ (edgeOfRow L true i j))
      i hL hi hvertex hline

theorem closedWalk_standardDualHeight_vertical_seam_changes_of_line_parity_from_necSuf
    (L m : ℕ) [NeZero L]
    (γ : Fin (m + 1) → OrientedEdge L) (hγ : closedNonbacktrackingWalk γ)
    (i : ℕ) (hL : 2 ≤ L) (hi : i < L)
    (hline :
      ((∑ c ∈ Finset.Icc 1 (L - 1),
          walkBaseEdgeParity γ (edgeOfRow L true (i : ZMod L) (c : ZMod L))) +
        walkBaseEdgeParity γ (edgeOfRow L true (i : ZMod L) 0)) % 2 = 0) :
    (standardDualHeight L m γ ((i : ZMod L), 0) ≠
      standardDualHeight L m γ ((i : ZMod L), ((L - 1 : ℕ) : ZMod L))) ↔
    walkBaseEdgeParity γ (edgeOfRow L true (i : ZMod L) 0) = 1 := by
  have hvertex (j : ℕ) (hj : j + 1 < L) :=
    closedWalk_vertical_internal_vertex_parity L m γ hγ i j
  simpa only [← standardDualHeight_from_necSuf, walkBaseEdgeParity_mod_two] using
    Ising2DLambda.NecSuf.KacWard.standardDualHeight_vertical_seam_changes_of_line_parity L
      (fun i j => walkBaseEdgeParity γ (edgeOfRow L false i j))
      (fun i j => walkBaseEdgeParity γ (edgeOfRow L true i j))
      i hL hi hvertex hline

/-- `ZMod L` 全体の和を、零と `1` から `L - 1` までの和へ分ける。 -/
private lemma sum_zmod_eq_Icc_add_zero {L : ℕ} [NeZero L] (f : ZMod L → ℕ) :
    (∑ i : ZMod L, f i) =
      (∑ r ∈ Finset.Icc 1 (L - 1), f (r : ZMod L)) + f 0 := by
  have hL : 0 < L := Nat.pos_of_ne_zero (NeZero.ne L)
  have hsum :
      (∑ i : ZMod L, f i) = ∑ r ∈ Finset.Icc 0 (L - 1), f (r : ZMod L) := by
    symm
    apply Finset.sum_bij (fun (r : ℕ) _ => (r : ZMod L))
    · intro r _; exact Finset.mem_univ _
    · intro a ha b hb hab
      have ha' : a < L := by have := (Finset.mem_Icc.mp ha).2; omega
      have hb' : b < L := by have := (Finset.mem_Icc.mp hb).2; omega
      have hv := congrArg ZMod.val hab
      simpa [ZMod.val_cast_of_lt ha', ZMod.val_cast_of_lt hb'] using hv
    · intro i _
      refine ⟨i.val, Finset.mem_Icc.mpr ⟨Nat.zero_le _, ?_⟩, ?_⟩
      · exact Nat.le_sub_one_of_lt i.val_lt
      · exact ZMod.natCast_zmod_val i
    · intro r _; rfl
  have hsplit : Finset.Icc 0 (L - 1) = insert 0 (Finset.Icc 1 (L - 1)) :=
    (Finset.insert_Icc_succ_left_eq_Icc (by omega : 0 ≤ L - 1)).symm
  rw [hsum, hsplit, Finset.sum_insert (by simp), Nat.cast_zero, add_comm]

/-- 閉歩道の列偶奇の零を、一般の列偶奇からの切断線の主張へ入れる。 -/
theorem closedWalk_standardDualHeight_horizontal_seam_from_necSuf (L m : ℕ) [NeZero L]
    (γ : Fin (m + 1) → OrientedEdge L)
    (hγ : closedNonbacktrackingWalk γ)
    (hseam : (∑ k : Fin (m + 1), horizontalSeamParity (γ k)) % 2 = 0)
    (j : ℕ) (hL : 2 ≤ L) (hj : j < L) :
    standardDualHeight L m γ (0, (j : ZMod L)) =
      (standardDualHeight L m γ (((L - 1 : ℕ) : ZMod L), (j : ZMod L)) +
        walkBaseEdgeParity γ (edgeOfRow L false 0 (j : ZMod L))) % 2 ∧
    ((standardDualHeight L m γ (0, (j : ZMod L)) ≠
      standardDualHeight L m γ (((L - 1 : ℕ) : ZMod L), (j : ZMod L))) ↔
    walkBaseEdgeParity γ (edgeOfRow L false 0 (j : ZMod L)) = 1) := by
  have hcolumn := closedWalk_horizontal_column_parity_zero γ hγ hseam (j : ZMod L)
  have hdecomp := sum_zmod_eq_Icc_add_zero
    (fun i => walkBaseEdgeParity γ (edgeOfRow L false i (j : ZMod L)))
  constructor
  · simpa only [← standardDualHeight_from_necSuf] using
      Ising2DLambda.NecSuf.KacWard.standardDualHeight_horizontal_seam_of_column_parity L
        (fun i j => walkBaseEdgeParity γ (edgeOfRow L false i j))
        (fun i j => walkBaseEdgeParity γ (edgeOfRow L true i j))
        j hL hj hcolumn hdecomp
  · simpa only [← standardDualHeight_from_necSuf, walkBaseEdgeParity_mod_two] using
      Ising2DLambda.NecSuf.KacWard.standardDualHeight_horizontal_seam_changes_of_column_parity
        L
        (fun i j => walkBaseEdgeParity γ (edgeOfRow L false i j))
        (fun i j => walkBaseEdgeParity γ (edgeOfRow L true i j))
        j hL hj hcolumn hdecomp

theorem closedWalk_standardDualHeight_horizontal_seam_changes_from_necSuf
    (L m : ℕ) [NeZero L]
    (γ : Fin (m + 1) → OrientedEdge L)
    (hγ : closedNonbacktrackingWalk γ)
    (hseam : (∑ k : Fin (m + 1), horizontalSeamParity (γ k)) % 2 = 0)
    (j : ℕ) (hL : 2 ≤ L) (hj : j < L) :
    (standardDualHeight L m γ (0, (j : ZMod L)) ≠
      standardDualHeight L m γ (((L - 1 : ℕ) : ZMod L), (j : ZMod L))) ↔
    walkBaseEdgeParity γ (edgeOfRow L false 0 (j : ZMod L)) = 1 := by
  have hcolumn := closedWalk_horizontal_column_parity_zero γ hγ hseam (j : ZMod L)
  have hdecomp := sum_zmod_eq_Icc_add_zero
    (fun i => walkBaseEdgeParity γ (edgeOfRow L false i (j : ZMod L)))
  simpa only [← standardDualHeight_from_necSuf, walkBaseEdgeParity_mod_two] using
    Ising2DLambda.NecSuf.KacWard.standardDualHeight_horizontal_seam_changes_of_column_parity
      L
      (fun i j => walkBaseEdgeParity γ (edgeOfRow L false i j))
      (fun i j => walkBaseEdgeParity γ (edgeOfRow L true i j))
      j hL hj hcolumn hdecomp

/-- 閉歩道の行偶奇の零を、一般の行偶奇からの切断線の主張へ入れる。 -/
theorem closedWalk_standardDualHeight_vertical_seam_from_necSuf (L m : ℕ) [NeZero L]
    (γ : Fin (m + 1) → OrientedEdge L)
    (hγ : closedNonbacktrackingWalk γ)
    (hseam : (∑ k : Fin (m + 1), verticalSeamParity (γ k)) % 2 = 0)
    (i : ℕ) (hL : 2 ≤ L) (hi : i < L) :
    standardDualHeight L m γ ((i : ZMod L), 0) =
      (standardDualHeight L m γ ((i : ZMod L), ((L - 1 : ℕ) : ZMod L)) +
        walkBaseEdgeParity γ (edgeOfRow L true (i : ZMod L) 0)) % 2 ∧
    ((standardDualHeight L m γ ((i : ZMod L), 0) ≠
      standardDualHeight L m γ ((i : ZMod L), ((L - 1 : ℕ) : ZMod L))) ↔
    walkBaseEdgeParity γ (edgeOfRow L true (i : ZMod L) 0) = 1) := by
  have hvertex (j : ℕ) (hj : j + 1 < L) :=
    closedWalk_vertical_internal_vertex_parity L m γ hγ i j
  have hrow := closedWalk_vertical_row_parity_zero γ hγ hseam (i : ZMod L)
  have hdecomp := sum_zmod_eq_Icc_add_zero
    (fun j => walkBaseEdgeParity γ (edgeOfRow L true (i : ZMod L) j))
  constructor
  · simpa only [← standardDualHeight_from_necSuf] using
      Ising2DLambda.NecSuf.KacWard.standardDualHeight_vertical_seam_of_row_parity L
        (fun i j => walkBaseEdgeParity γ (edgeOfRow L false i j))
        (fun i j => walkBaseEdgeParity γ (edgeOfRow L true i j))
        i hL hi hvertex hrow hdecomp
  · simpa only [← standardDualHeight_from_necSuf, walkBaseEdgeParity_mod_two] using
      Ising2DLambda.NecSuf.KacWard.standardDualHeight_vertical_seam_changes_of_row_parity L
        (fun i j => walkBaseEdgeParity γ (edgeOfRow L false i j))
        (fun i j => walkBaseEdgeParity γ (edgeOfRow L true i j))
        i hL hi hvertex hrow hdecomp

theorem closedWalk_standardDualHeight_vertical_seam_changes_from_necSuf
    (L m : ℕ) [NeZero L]
    (γ : Fin (m + 1) → OrientedEdge L)
    (hγ : closedNonbacktrackingWalk γ)
    (hseam : (∑ k : Fin (m + 1), verticalSeamParity (γ k)) % 2 = 0)
    (i : ℕ) (hL : 2 ≤ L) (hi : i < L) :
    (standardDualHeight L m γ ((i : ZMod L), 0) ≠
      standardDualHeight L m γ ((i : ZMod L), ((L - 1 : ℕ) : ZMod L))) ↔
    walkBaseEdgeParity γ (edgeOfRow L true (i : ZMod L) 0) = 1 := by
  have hvertex (j : ℕ) (hj : j + 1 < L) :=
    closedWalk_vertical_internal_vertex_parity L m γ hγ i j
  have hrow := closedWalk_vertical_row_parity_zero γ hγ hseam (i : ZMod L)
  have hdecomp := sum_zmod_eq_Icc_add_zero
    (fun j => walkBaseEdgeParity γ (edgeOfRow L true (i : ZMod L) j))
  simpa only [← standardDualHeight_from_necSuf, walkBaseEdgeParity_mod_two] using
    Ising2DLambda.NecSuf.KacWard.standardDualHeight_vertical_seam_changes_of_row_parity L
      (fun i j => walkBaseEdgeParity γ (edgeOfRow L false i j))
      (fun i j => walkBaseEdgeParity γ (edgeOfRow L true i j))
      i hL hi hvertex hrow hdecomp

end Ising2DLambda.KacWard
