"""ファイバーごとに固定した偶部分グラフだけで符号反転対合を作れるかを検査する。

対象: 参照用ノート「不採用経路: 選択集合への偶部分グラフの対称差作用」,
      claim_selection_sum_character_evaluation。

置換ごとに偶部分グラフを選ぶ大域的組み替えには完全マッチングがある
（even-subgraph-global-rewiring-matching）。その規則を一般の辺長へ持ち上げる前段として、
選択をどこまで単純化できるかを調べる。一辺 L=2 の巻き付き文字が非自明な各ファイバー
(D, E) について、E に含まれ chi_E(H) = -1 となる偶部分グラフ H を一つ固定したとき、

(1) そのファイバーの全置換が、H に沿う頂点組み替えの中に四スピン構造すべてで
    位相寄与を反転する候補を持つか（一様被覆）。
(2) 一様被覆する H があるとき、その H の候補対だけを辺とする二部グラフに
    完全マッチングがあるか。

(2) が全ファイバーで成立すれば、大域対応の規則は「ファイバーごとに H を一つ選ぶ」まで
単純化できる。成立しなければ、置換ごとに H を変える割り当てが本質的である。
計算は有限集合・有限写像と Q(zeta_8) の等号だけで行う。
"""

# 観測の出力と assertion。再利用する構成は construction.sage にあり、下流はそちらだけを読む。
load("sagemath/check/even-subgraph-fiberwise-uniform-matching/construction.sage")

assert fibers_checked == 64

assert pairs_checked == 9088

assert pairs_flipping == 7872

assert fibers_with_uniform_cover == 48

assert fibers_with_uniform_matching == 48

assert len(uncovered_fibers) == 16

assert first_uncovered_fiber is not None

assert first_unmatched_fiber is None

print(f"checked nontrivial-character fibers: {fibers_checked}")

print(f"pairs (phi, H) examined until first success per fiber: {pairs_checked}")

print(f"examined pairs with phase-flipping candidate: {pairs_flipping}")

print(f"fibers with a uniformly covering H: {fibers_with_uniform_cover}")

print(f"fibers with a uniform H and perfect matching: {fibers_with_uniform_matching}")

if first_uncovered_fiber is not None:
    doubled, single = first_uncovered_fiber
    print("first fiber without uniformly covering H: "
          f"D={sorted(doubled)}, E={sorted(single)}")

if first_unmatched_fiber is not None:
    doubled, single = first_unmatched_fiber
    print("first covered fiber without uniform perfect matching: "
          f"D={sorted(doubled)}, E={sorted(single)}")

print(f"PASS: even-subgraph-fiberwise-uniform-matching (fibers={fibers_checked})")
