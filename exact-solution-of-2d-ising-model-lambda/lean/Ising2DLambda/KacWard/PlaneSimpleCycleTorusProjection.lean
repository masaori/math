/-
「頂点単純な閉単位格子路のトーラス射影は閉じた非後退辺列である」
（claim_plane_simple_cycle_projection_closed_nonbacktracking）の具体版。
住処は ℤ と有限剰余類だけである。

  本文の段                                                        このファイル
  vt の周期性（def_plane_unit_path_torus_projection の vt）            `planeVertexProjection_add_mul`
  端点の等式（四つの場合。def_plane_unit_path_torus_projection、
    def_oriented_edge_endpoints、claim_edge_row_partition の端点の項、
    def_residue_maps の射影と剰余類の加法）                        `projectedUnitStep_endpoints`、
                                                                  `planeUnitPathTorusProjection_endpoints`
  接続 tgt(p_j) = vt(W_{j+1}) = src(p_{j+1})、末尾は W_n = W_0     主定理の `hnext` と接続の段
  同じ点から出る一歩の射影は差を復元する（E_{L,h} か E_{L,v} かと
    向き d の組が四つの場合で相異なる。def_lattice）                 `projectedUnitStep_direction_injective`
  一歩の逆向きの射影は反転である（def_edge_reversal）              `projectedUnitStep_reversal`
  非後退性（反転なら W_{j+2} = W_j となり頂点の相異性に反する）     `projectedUnitStep_reverse_vector`、
                                                                  `planeSimpleCycleProjection_actual_nonbacktracking`

本文は添字を {0,…,n} で読み、非後退性の段を j ≤ n-3、j = n-2、j = n-1 の三つの場合に分ける。
Lean は終点を重ねた閉路を巡回する添字 Fin n の列 C へ移し（主定理 `planeUnitPathTorusProjection_closedNonbacktracking`）、
三つの場合を「n ≥ 3 なので j + 2 ≠ j」（`htwo`）の一段で扱う。
接続と非後退性を def_nonbacktracking_successors の Next と def_closed_nonbacktracking_walk の閉じた
非後退辺列へまとめる本文の最後の一文は、主張の三つの連言（端点、接続、反転でない）で述べる。
-/
import Ising2DLambda.KacWard.ReversalFreeMovedSupportEven
import Ising2DLambda.KacWard.PlaneProjectionCyclicTurning

namespace Ising2DLambda.KacWard

open Ising2DLambda.PartitionPolynomial Ising2DLambda.TransferMatrix

/-- def_plane_unit_path_torus_projection の頂点射影 vt。平面格子点を成分ごとの自然な射影
    （def_residue_maps）でトーラス頂点へ送る。 -/
def planeVertexProjection (L : ℕ) (w : ℤ × ℤ) : Vertex L :=
  ((w.1 : ZMod L), (w.2 : ZMod L))

/-- def_plane_unit_path_torus_projection の vt の周期性。両成分に L の倍数を足しても vt の値は変わらない
    （def_residue_maps の red(n) = n + Lℤ）。 -/
theorem planeVertexProjection_add_mul (L : ℕ) (x : ℤ × ℤ) (a b : ℤ) :
    planeVertexProjection L (x + ((L : ℤ) * a, (L : ℤ) * b)) = planeVertexProjection L x := by
  simp [planeVertexProjection]

/-- 本文の端点の等式の四つの場合。単位格子の一歩の射影の始点は vt(始点)、終点は vt(始点 + 差) である
    （def_oriented_edge_endpoints、claim_edge_row_partition の端点の項、def_residue_maps）。 -/
theorem projectedUnitStep_endpoints (L : ℕ) [NeZero L] (p u : ℤ × ℤ)
    (hu : u = (0, 1) ∨ u = (1, 0) ∨ u = (0, -1) ∨ u = (-1, 0)) :
    orientedSource (projectedUnitStep L p u) = planeVertexProjection L p ∧
      orientedTarget (projectedUnitStep L p u) = planeVertexProjection L (p + u) := by
  rcases hu with rfl | rfl | rfl | rfl <;>
    simp [projectedUnitStep, orientedSource, orientedTarget,
      planeVertexProjection, edgeOfRow_boundary0,
      edgeOfRow_boundary1_horizontal, edgeOfRow_boundary1_vertical,
      Prod.ext_iff, Prod.fst_add, Prod.snd_add]

/-- 本文の端点の等式を有限列 W の各 p_j(W) について述べたもの。src(p_j(W)) = vt(W_j)、
    tgt(p_j(W)) = vt(W_{j+1})。 -/
theorem planeUnitPathTorusProjection_endpoints (L n : ℕ) [NeZero L]
    (W : Fin (n + 1) → ℤ × ℤ) (j : Fin n)
    (hunit : W ⟨j.val + 1, by omega⟩ - W ⟨j.val, by omega⟩ = (0, 1) ∨
      W ⟨j.val + 1, by omega⟩ - W ⟨j.val, by omega⟩ = (1, 0) ∨
      W ⟨j.val + 1, by omega⟩ - W ⟨j.val, by omega⟩ = (0, -1) ∨
      W ⟨j.val + 1, by omega⟩ - W ⟨j.val, by omega⟩ = (-1, 0)) :
    orientedSource (planeUnitPathTorusProjection L n W j) =
        planeVertexProjection L (W ⟨j.val, by omega⟩) ∧
      orientedTarget (planeUnitPathTorusProjection L n W j) =
        planeVertexProjection L (W ⟨j.val + 1, by omega⟩) := by
  let p : ℤ × ℤ := W ⟨j.val, by omega⟩
  let q : ℤ × ℤ := W ⟨j.val + 1, by omega⟩
  have h := projectedUnitStep_endpoints L p (q - p) hunit
  simpa [planeUnitPathTorusProjection, p, q, add_sub_cancel_left] using h

/-- 本文「一歩の逆向きの射影は反転である」。def_plane_unit_path_torus_projection の四つの場合ごとに、
    対になる場合の値と def_edge_reversal の反転を比べる。 -/
private theorem projectedUnitStep_reversal (L : ℕ) [NeZero L] (p u : ℤ × ℤ)
    (hu : u = (0, 1) ∨ u = (1, 0) ∨ u = (0, -1) ∨ u = (-1, 0)) :
    reversal (projectedUnitStep L p u) = projectedUnitStep L (p + u) (-u) := by
  rcases hu with rfl | rfl | rfl | rfl <;>
    simp [projectedUnitStep, reversal, Prod.ext_iff]

/-- 本文: 横の番号の辺は E_{L,h}（番号が L² 未満）に属する（def_edge_numbering、def_lattice）。 -/
private theorem edgeOfRow_horizontal_lt (L : ℕ) [NeZero L] (i j : ZMod L) :
    (edgeOfRow L false i j).val < L ^ 2 := by
  simpa [edgeOfRow] using rowColumnIndex_lt L i j

/-- 本文: 縦の番号の辺は E_{L,v}（番号が L² 以上）に属する（def_edge_numbering、def_lattice）。 -/
private theorem edgeOfRow_vertical_not_lt (L : ℕ) [NeZero L] (i j : ZMod L) :
    ¬(edgeOfRow L true i j).val < L ^ 2 := by
  simp [edgeOfRow]

/-- 本文「同じ点から出る一歩の射影は差を復元する」。def_plane_unit_path_torus_projection の四つの場合の
値は、台の辺の属す集合（E_{L,h} か E_{L,v} か。def_lattice により互いに素）と向き d の組が順に
(h,0),(v,0),(h,1),(v,1) で相異なるので、射影の値が等しければ差も等しい。 -/
private theorem projectedUnitStep_direction_injective (L : ℕ) [NeZero L] (q v w : ℤ × ℤ)
    (hv : v = (0, 1) ∨ v = (1, 0) ∨ v = (0, -1) ∨ v = (-1, 0))
    (hw : w = (0, 1) ∨ w = (1, 0) ∨ w = (0, -1) ∨ w = (-1, 0))
    (h : projectedUnitStep L q v = projectedUnitStep L q w) : v = w := by
  -- 向き d の一致。
  have hd := congrArg Prod.snd h
  -- 台の辺の属す集合（E_{L,h} か E_{L,v} か）の一致。
  have hset := congrArg (fun e : OrientedEdge L => e.1.val < L ^ 2) h
  rcases hv with rfl | rfl | rfl | rfl <;>
    rcases hw with rfl | rfl | rfl | rfl <;>
    simp [projectedUnitStep, edgeOfRow_horizontal_lt, edgeOfRow_vertical_not_lt] at hd hset ⊢

/-- 本文の非後退性の段の前半: p_{j+1}(W) = ι(p_j(W)) なら、ι(p_j(W)) は W_{j+1} から W_j への一歩の射影
    （`projectedUnitStep_reversal`）なので、同じ点から出る一歩の射影は差を復元する
    （`projectedUnitStep_direction_injective`）ことにより、二歩目の差は一歩目の差の符号を替えたものである。 -/
private theorem projectedUnitStep_reverse_vector (L : ℕ) [NeZero L]
    (p q u v : ℤ × ℤ) (hq : q = p + u)
    (hu : u = (0, 1) ∨ u = (1, 0) ∨ u = (0, -1) ∨ u = (-1, 0))
    (hv : v = (0, 1) ∨ v = (1, 0) ∨ v = (0, -1) ∨ v = (-1, 0))
    (h : projectedUnitStep L q v = reversal (projectedUnitStep L p u)) : v = -u := by
  rw [projectedUnitStep_reversal L p u hu, ← hq] at h
  have hneg : -u = (0, 1) ∨ -u = (1, 0) ∨ -u = (0, -1) ∨ -u = (-1, 0) := by
    rcases hu with rfl | rfl | rfl | rfl <;> simp
  exact projectedUnitStep_direction_injective L q v (-u) hv hneg h

/-- 巡回する添字 Fin n で読んだ頂点単純な閉単位格子路の射影について、本文の端点の等式・接続・非後退性を
    順に示す。 -/
theorem planeSimpleCycleProjection_actual_nonbacktracking
    (L n : ℕ) [NeZero L] [NeZero n] (hn : 3 ≤ n) (W : Fin n → ℤ × ℤ)
    (hunit : ∀ i : Fin n,
      W (i + 1) - W i = (0, 1) ∨ W (i + 1) - W i = (1, 0) ∨
      W (i + 1) - W i = (0, -1) ∨ W (i + 1) - W i = (-1, 0))
    (hsimple : Function.Injective W) :
    let edge : Fin n → OrientedEdge L :=
      fun i => projectedUnitStep L (W i) (W (i + 1) - W i)
    (∀ i, orientedSource (edge i) = planeVertexProjection L (W i) ∧
      orientedTarget (edge i) = planeVertexProjection L (W (i + 1))) ∧
    (∀ i, orientedTarget (edge i) = orientedSource (edge (i + 1))) ∧
    (∀ i, edge (i + 1) ≠ reversal (edge i)) := by
  dsimp
  have htwo (i : Fin n) : i + 1 + 1 ≠ i := by
    intro heq
    have h' : (1 : Fin n) + 1 = 0 := by
      apply add_left_cancel (a := i)
      simpa [add_assoc] using heq
    have hv := congrArg Fin.val h'
    have h1 : (1 : Fin n).val = 1 := by
      simp [Nat.mod_eq_of_lt (by omega : 1 < n)]
    simp only [Fin.val_add, h1, Fin.val_zero] at hv
    rw [Nat.mod_eq_of_lt (by omega : 1 + 1 < n)] at hv
    omega
  have hend (i : Fin n) :
      orientedSource (projectedUnitStep L (W i) (W (i + 1) - W i)) =
        planeVertexProjection L (W i) ∧
      orientedTarget (projectedUnitStep L (W i) (W (i + 1) - W i)) =
        planeVertexProjection L (W (i + 1)) := by
    have h := projectedUnitStep_endpoints L (W i) (W (i + 1) - W i) (hunit i)
    simpa [add_sub_cancel_left] using h
  -- 本文の端点の等式。
  constructor
  · exact hend
  -- 本文の接続: tgt(p_j) = vt(W_{j+1}) = src(p_{j+1})（巡回する添字なので末尾 W_n = W_0 も含む）。
  constructor
  · intro i
    exact (hend i).2.trans (hend (i + 1)).1.symm
  -- 本文の非後退性: 反転なら W_{j+2} = W_j となり、j + 2 ≠ j（n ≥ 3）なので頂点の相異性に反する。
  · intro i hback
    have hvec := projectedUnitStep_reverse_vector L (W i) (W (i + 1))
      (W (i + 1) - W i) (W (i + 1 + 1) - W (i + 1)) (by abel)
      (hunit i) (hunit (i + 1)) hback
    have hpoint : W (i + 1 + 1) = W i := by
      calc
        W (i + 1 + 1) = (W (i + 1 + 1) - W (i + 1)) + W (i + 1) := by abel
        _ = -(W (i + 1) - W i) + W (i + 1) := by rw [hvec]
        _ = W i := by abel
    exact htwo i (hsimple hpoint)

/-- 本文の主張。`Fin (n + 1)` で終点を重ねた本文の閉路 W_0,…,W_n（W_n = W_0）を、巡回する添字 Fin n の
    列 C へ移して上の定理を適用する。 -/
theorem planeUnitPathTorusProjection_closedNonbacktracking
    (L n : ℕ) [NeZero L] [NeZero n] (hn : 3 ≤ n) (W : Fin (n + 1) → ℤ × ℤ)
    (hunit : ∀ j : Fin n,
      W ⟨j.val + 1, by omega⟩ - W ⟨j.val, by omega⟩ = (0, 1) ∨
      W ⟨j.val + 1, by omega⟩ - W ⟨j.val, by omega⟩ = (1, 0) ∨
      W ⟨j.val + 1, by omega⟩ - W ⟨j.val, by omega⟩ = (0, -1) ∨
      W ⟨j.val + 1, by omega⟩ - W ⟨j.val, by omega⟩ = (-1, 0))
    (hclosed : W ⟨n, by omega⟩ = W ⟨0, by omega⟩)
    (hsimple : ∀ i j : Fin n, i ≠ j →
      W ⟨i.val, by omega⟩ ≠ W ⟨j.val, by omega⟩) :
    let edge := planeUnitPathTorusProjection L n W
    (∀ j : Fin n,
      orientedSource (edge j) = planeVertexProjection L (W ⟨j.val, by omega⟩) ∧
      orientedTarget (edge j) = planeVertexProjection L
        (W ⟨j.val + 1, by omega⟩)) ∧
    (∀ j : Fin n, orientedTarget (edge j) = orientedSource (edge (j + 1))) ∧
    (∀ j : Fin n, edge (j + 1) ≠ reversal (edge j)) := by
  letI : NeZero n := ⟨by omega⟩
  let C : Fin n → ℤ × ℤ := fun j => W ⟨j.val, by omega⟩
  have hsimpleC : Function.Injective C := by
    intro i j hij
    by_contra hne
    exact hsimple i j hne hij
  have hnext (j : Fin n) : C (j + 1) = W ⟨j.val + 1, by omega⟩ := by
    by_cases hj : j.val + 1 < n
    · have hv : (j + 1).val = j.val + 1 := by
        simp [Fin.val_add, Nat.mod_eq_of_lt hj]
      simp [C, hv]
    · have hjlast : j.val + 1 = n := by omega
      have hv : (j + 1).val = 0 := by
        simp [Fin.val_add, hjlast]
      simpa [C, hv, hjlast] using hclosed.symm
  have hunitC (j : Fin n) :
      C (j + 1) - C j = (0, 1) ∨ C (j + 1) - C j = (1, 0) ∨
      C (j + 1) - C j = (0, -1) ∨ C (j + 1) - C j = (-1, 0) := by
    simpa only [C, hnext] using hunit j
  have hcyc := planeSimpleCycleProjection_actual_nonbacktracking L n hn C hunitC hsimpleC
  dsimp at hcyc ⊢
  have hedge (j : Fin n) :
      planeUnitPathTorusProjection L n W j =
        projectedUnitStep L (C j) (C (j + 1) - C j) := by
    simp [planeUnitPathTorusProjection, C, hnext]
  constructor
  · intro j
    rw [hedge]
    simpa only [C, hnext] using hcyc.1 j
  constructor
  · intro j
    simpa only [hedge] using hcyc.2.1 j
  · intro j
    simpa only [hedge] using hcyc.2.2 j

end Ising2DLambda.KacWard
