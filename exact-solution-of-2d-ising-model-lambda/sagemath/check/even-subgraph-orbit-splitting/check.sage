"""単一の偶部分グラフで覆えないファイバーで、候補が軌道をどう分裂・合併するかを検査する。

対象: 参照用ノート「不採用経路: 選択集合への偶部分グラフの対称差作用」,
      claim_selection_sum_character_evaluation。

一辺 L=2 で単一の偶部分グラフでは覆えない 16 ファイバーの符号反転候補辺
（元の置換 phi と像の置換 psi の対）は、軌道長の多重集合を必ず変える
（even-subgraph-uncovered-fiber-structure）。ここでは変わり方そのものを調べる。

psi の動く向き付き辺は、E 上で向きが反転した分を反転写像で phi の動く向き付き辺集合へ
引き戻せる（D の辺は両向きが動き、E の辺は片向きだけが動くので、この引き戻しは全単射）。
引き戻した psi の軌道分割と phi の軌道分割は同じ有限集合の二つの分割になる。
二つの分割のブロックを頂点、共通元を持つ組を辺とする二部グラフの連結成分を取り、
各成分を（phi 側の軌道長の列, psi 側の軌道長の列）で分類する。phi 側と psi 側が
同一の一軌道からなる成分は自明（その軌道は組み替えに関与しない）とし、
非自明成分の形の分布を全候補辺で数える。計算は有限集合の等号だけで行う。
"""

# 観測の出力と assertion。再利用する構成は construction.sage にあり、下流はそちらだけを読む。
load("sagemath/check/even-subgraph-orbit-splitting/construction.sage")

assert len(uncovered) == 16

assert edge_count == 4608

assert all(len(signature) == 1 for signature in signature_counts)

assert all(
    sum(signature[0][0]) == sum(signature[0][1])
    for signature in signature_counts
)

assert all(
    (len(signature[0][0]), len(signature[0][1])) in ((1, 2), (2, 1))
    for signature in signature_counts
)

assert signature_counts == {
    (((4,), (2, 2)),): 1024,
    (((6,), (2, 4)),): 1024,
    (((8,), (2, 6)),): 768,
    (((8,), (4, 4)),): 256,
    (((10,), (2, 8)),): 192,
    (((10,), (4, 6)),): 192,
    (((12,), (2, 10)),): 448,
    (((12,), (4, 8)),): 128,
    (((12,), (6, 6)),): 64,
    (((4, 4), (8,)),): 256,
    (((4, 8), (12,)),): 256,
}

assert split_count == 4096

assert merge_count == 512

print(f"uncovered fibers: {len(uncovered)}")

print(f"candidate edges: {edge_count}")

for signature in sorted(signature_counts):
    print(f"nontrivial components {signature}: {signature_counts[signature]}")

print(f"splits (one orbit into two): {split_count}")

print(f"merges (two orbits into one): {merge_count}")

print(f"PASS: even-subgraph-orbit-splitting "
      f"(fibers={len(uncovered)}, edges={edge_count})")
