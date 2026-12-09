"""局所変更の形（一頂点の後続交換・二頂点の交差交換）と配置の型・一意性を検査する。

対象: 参照用ノート「不採用経路: 選択集合への偶部分グラフの対称差作用」,
      claim_selection_sum_character_evaluation。

一辺 L=2 で単一の偶部分グラフでは覆えない 16 ファイバーの符号反転候補辺を対象にする。
前の検算（even-subgraph-orbit-local-cut-join）で、変更される後続遷移は一つまたは
二つの頂点に二本ずつ局在することが分かった。ここでは次を調べる。

(1) 一頂点の候補で、二本の変更遷移が互いの後続を交換する互換
    （transported[e1] = phi[e2] かつ transported[e2] = phi[e1]）になっているか。
    （変更集合の像が保存されるので、これは局在の帰結でもある。数え上げで固定する。）
(2) 二頂点の候補で、各頂点の新しい後続の対が、もう一方の頂点の元の後続の対に
    一致するか（頂点間の交差交換）。
(3) 交換される二本の到着とその元の後続の基底辺が、反転対の辺集合 D・単純通過の
    辺集合 E・その外のどこに属するかの型の分布。
(4) 元の置換ごとの候補辺の本数と、一頂点候補の本数の分布
    （一意に定まる選択規則が取れるか）。
(5) 形（一頂点・二頂点）と軌道の変化（二分裂・合併）の対応表。

計算は有限集合と有限写像の等号だけで行う。
"""

# 観測の出力と assertion。再利用する構成は construction.sage にあり、下流はそちらだけを読む。
load("sagemath/check/even-subgraph-orbit-swap-rule/construction.sage")

assert one_vertex_swap == 2816

assert one_vertex_other == 0

assert two_vertex_cross == 0

assert two_vertex_other == 1792

assert two_vertex_own_distribution == {(1, 1): 1792}

assert type_distribution == {
    (1, (("D", "E", "E", "D"),)): 896,
    (1, (("E", "D", "D", "E"),)): 896,
    (1, (("E", "E", "E", "E"),)): 1024,
    (2, (("D", "E", "E", "D"), ("E", "E", "E", "E"))): 896,
    (2, (("E", "D", "D", "E"), ("E", "E", "E", "E"))): 896,
}

assert len(sources) == 2624

assert out_degree_distribution == {1: 640, 2: 1984}

assert one_vertex_degree_distribution == {0: 576, 1: 1280, 2: 768}

assert shape_orbit_table == {
    (1, "split"): 2816,
    (2, "merge"): 512,
    (2, "split"): 1280,
}

print(f"one-vertex candidates that swap the two successors: {one_vertex_swap}")

print(f"one-vertex candidates of another form: {one_vertex_other}")

print(f"two-vertex candidates that cross-exchange the successor pairs: "
      f"{two_vertex_cross}")

print(f"two-vertex candidates of another form: {two_vertex_other}")

print(f"two-vertex own-pair intersection distribution: "
      f"{two_vertex_own_distribution}")

print(f"sources: {len(sources)}")

print(f"candidate out-degree distribution: {out_degree_distribution}")

print(f"one-vertex candidate count distribution: {one_vertex_degree_distribution}")

for signature in sorted(type_distribution):
    print(f"membership type {signature}: {type_distribution[signature]}")

for shape_key in sorted(shape_orbit_table):
    print(f"shape/orbit {shape_key}: {shape_orbit_table[shape_key]}")

print(f"PASS: even-subgraph-orbit-swap-rule "
      f"(edges={one_vertex_swap + one_vertex_other + two_vertex_cross + two_vertex_other})")
