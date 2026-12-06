/-
整数格子のセル・頂点・辺の座標と、有限セル集合の頂点集合・辺集合・Euler 数の定義。
-/
import Mathlib.Tactic

namespace Ising2DLambda.KacWard

abbrev GridCell := ℤ × ℤ
abbrev GridVertex := ℤ × ℤ
/- `false` is a horizontal edge and `true` a vertical edge; the vertex is its
left or lower endpoint.  This is the injective coordinate encoding of the
two-point edge sets used by the human proof. -/
abbrev GridEdge := Bool × GridVertex

/-- 一つの整数格子セルの四頂点。 -/
def verticesOfCell (x : GridCell) : Finset GridVertex :=
  {(x.1, x.2), (x.1, x.2 + 1), (x.1 + 1, x.2), (x.1 + 1, x.2 + 1)}

/-- 一つの整数格子セルの四辺。 -/
def edgesOfCell (x : GridCell) : Finset GridEdge :=
  { (false, (x.1, x.2)), (false, (x.1 + 1, x.2)),
    (true, (x.1, x.2)), (true, (x.1, x.2 + 1)) }

/-- 有限セル集合の全頂点。 -/
def cellVertices (cells : Finset GridCell) : Finset GridVertex :=
  cells.biUnion verticesOfCell

/-- 有限セル集合の全辺。 -/
def cellEdges (cells : Finset GridCell) : Finset GridEdge :=
  cells.biUnion edgesOfCell

/-- 有限セル集合の Euler 数。 -/
def cellEulerNumber (cells : Finset GridCell) : ℤ :=
  ((cellVertices cells).card : ℤ) - ((cellEdges cells).card : ℤ) + (cells.card : ℤ)

end Ising2DLambda.KacWard
