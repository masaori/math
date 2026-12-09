"""頂点単純な閉じた非後退辺列の循環総回転数を全列挙で厳密観察する。

対象:
- claim_vertex_simple_cycle_turning_by_seam_parity
- claim_plane_simple_polygon_cyclic_turning
一辺 L=2,3,4 のトーラスで、通過の頂点が相異なる（接触対数零の）閉じた
非後退辺列を、頂点の相異なりで刈り込む深さ優先探索で全列挙し、
循環総回転数 t∘(γ) と切断線偶奇 (h(γ) mod 2, v(γ) mod 2) を突き合わせる。

検査する離散 Whitney の言明:
- 切断線偶奇が (0,0) の頂点単純閉路は t∘(γ) ∈ {+4, -4}
- 切断線偶奇が (0,0) 以外の頂点単純閉路は t∘(γ) = 0

すべて整数の加法と有限集合の数え上げであり、浮動小数点は使わない。
"""

# 観測の出力と assertion。再利用する構成は construction.sage にあり、下流はそちらだけを読む。
load("sagemath/check/vertex-simple-cycle-turning/construction.sage")

assert walk_total == trivial_total + nontrivial_total

assert trivial_total > 0

assert nontrivial_total > 0

print("PASS: vertex-simple closed nonbacktracking walks (rooted) =", walk_total)

print("PASS: seam parity (0,0) with t = +-4 :", trivial_total)

print("PASS: seam parity != (0,0) with t = 0 :", nontrivial_total)

print("PASS: L = 2, 3, 4")
