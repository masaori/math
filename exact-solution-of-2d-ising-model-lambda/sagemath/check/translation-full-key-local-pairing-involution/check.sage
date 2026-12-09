"""奇数辺長の全辺鍵ファイバーの符号反転対合を検査する。

対象: 参照用ノート「不採用経路: 選択集合への偶部分グラフの対称差作用」,
      claim_selection_sum_character_evaluation。

氷型配向の頂点で、入辺二本が反対方向なら直線型、そうでなければ曲がり型と呼ぶ。
全頂点が直線型なら、各頂点は水平二辺が入る型または垂直二辺が入る型であり、隣接頂点の
型は必ず反転する。奇数周期では交互配置が閉じないので、奇数辺長のトーラスには曲がり型
頂点が少なくとも一つある。

辞書式最小の曲がり型頂点で、入辺二本から出辺二本への対応を交換する。配向を変えないので
選ぶ頂点は保存され、この操作は不動点のない対合である。置換の巡回数の偶奇は反転する。
曲がり型の六つの局所方向配置では交換前後の四半回転和が等しいため、総回転数は変わらず、
epsilon=(-1)^(巡回数+総回転数) だけが反転する。

検査は局所方向配置を全数で固定し、一辺三の全 75,776 置換について対合性・ファイバー保存・
選択頂点の保存・epsilon の反転を整数の等号だけで確認する。浮動小数点は使わない。
"""

# 観測の出力と assertion。再利用する構成は construction.sage にあり、下流はそちらだけを読む。
load("sagemath/check/translation-full-key-local-pairing-involution/construction.sage")

assert sorted(local_differences.values()) == [-4, 0, 0, 0, 0, 4]

for incoming_directions, difference in local_differences.items():
    straight = (incoming_directions[1] - incoming_directions[0]) % 4 == 2
    assert (difference != 0) == straight

# 一辺三では奇数周期による曲がり型頂点の存在と、標準的な局所交換対合を全数検査する。
assert len(side3_fiber) == 75776

for phi in side3_fiber:
    vertex = canonical_corner_vertex(3, phi)
    toggled = toggle_pairing_at(3, phi, vertex)
    assert canonical_corner_vertex(3, toggled) == vertex
    assert toggle_pairing_at(3, toggled, vertex) == phi
    assert toggled != phi
    assert epsilon_of_permutation(3, toggled) == -epsilon_of_permutation(3, phi)

print("L=3: checked 75776 permutations; canonical corner pairing toggle reverses epsilon")

print("PASS: translation-full-key-local-pairing-involution")
