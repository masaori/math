/- 平面単位路のトーラス射影（`def_plane_unit_path_torus_projection`）と、射影辺の方向番号が歩の方向であること、
単位歩の番号の対の回転数の表。循環総回転数への適用は `ProjectedWalkCyclicTotalTurning`。 -/
import Ising2DLambda.KacWard.ReversalDirectionShift
import Ising2DLambda.KacWard.ReversedParallelStaircaseTurning
import Ising2DLambda.TransferMatrix.Basic

namespace Ising2DLambda.KacWard

open Ising2DLambda.TransferMatrix

/-- `def_plane_unit_path_torus_projection`。負向きの辺番号は終点から作る。 -/
def projectedUnitStep (L : ℕ) [NeZero L] (p u : ℤ × ℤ) : OrientedEdge L :=
  if u = (0, 1) then (edgeOfRow L false p.1 p.2, false)
  else if u = (1, 0) then (edgeOfRow L true p.1 p.2, false)
  else if u = (0, -1) then
    (edgeOfRow L false (p.1 + u.1) (p.2 + u.2), true)
  else (edgeOfRow L true (p.1 + u.1) (p.2 + u.2), true)

/-- `def_plane_unit_path_torus_projection`。平面路の各歩を実際のトーラス辺へ射影する。 -/
def planeUnitPathTorusProjection (L n : ℕ) [NeZero L]
    (W : Fin (n + 1) → ℤ × ℤ) (j : Fin n) : OrientedEdge L :=
  let p := W ⟨j.val, by omega⟩
  let q := W ⟨j.val + 1, by omega⟩
  projectedUnitStep L p (q - p)

def unitStepDirection (u : ℤ × ℤ) : ZMod 4 :=
  if u = (0, 1) then 0 else if u = (1, 0) then 1
  else if u = (0, -1) then 2 else 3

/-- 有効な非後退接続では `def_step_turning` の表。逆向きの対への拡張値は零。 -/
def directionPairTurning (a b : ZMod 4) : ℤ :=
  if b - a = 1 then 1 else if b - a = -1 then -1 else 0

theorem projectedUnitStep_direction (L : ℕ) [NeZero L] (p u : ℤ × ℤ) :
    directionNumber (projectedUnitStep L p u) = unitStepDirection u := by
  have horizontal (i j : ZMod L) : (edgeOfRow L false i j).val < L ^ 2 := by
    simpa [edgeOfRow] using rowColumnIndex_lt L i j
  have vertical (i j : ZMod L) : ¬(edgeOfRow L true i j).val < L ^ 2 := by
    simp [edgeOfRow]
  unfold projectedUnitStep unitStepDirection
  split <;> (try split) <;> (try split) <;>
    simp [directionNumber, horizontal, vertical]

theorem unitStepDirection_turning (u v : ℤ × ℤ)
    (hu : u = (0, 1) ∨ u = (1, 0) ∨ u = (0, -1) ∨ u = (-1, 0))
    (hv : v = (0, 1) ∨ v = (1, 0) ∨ v = (0, -1) ∨ v = (-1, 0)) :
    directionPairTurning (unitStepDirection u) (unitStepDirection v) =
      latticeStepTurning u v := by
  rcases hu with rfl | rfl | rfl | rfl <;>
    rcases hv with rfl | rfl | rfl | rfl <;>
    norm_num [directionPairTurning, unitStepDirection, latticeStepTurning] <;> decide

end Ising2DLambda.KacWard
