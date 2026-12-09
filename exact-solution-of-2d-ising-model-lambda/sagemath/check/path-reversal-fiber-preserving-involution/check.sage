"""経路反転が非後退置換のファイバーを保つ対合であることを厳密検査する。

対象: 参照用ノート「不採用経路: 置換の経路反転」と
「不採用経路: 経路反転による非後退置換ファイバーの保存」。

一辺 L=2 のトーラスの全非後退置換 phi について、経路反転
T(phi) = iota . phi^{-1} . iota を構成し、
(1) M(T(phi)) = iota(M(phi))、
(2) T(phi) が非後退置換であること、
(3) T(T(phi)) = phi、
(4) D(T(phi)) = D(phi) かつ E_1(T(phi)) = E_1(phi)（ファイバー保存）
を有限集合の等号だけで検査する。浮動小数点は使わない。
"""

# 観測の出力と assertion。再利用する構成は construction.sage にあり、下流はそちらだけを読む。
load("sagemath/check/path-reversal-fiber-preserving-involution/construction.sage")

# 構成側でも回している文をここでもう一度回すので、累算器を初期化し直す。
checked = 0
for phi in nonbacktracking_permutations:
    reversed_phi = path_reversal(phi)

    # (1) 動く辺の集合は反転写像による像である。
    assert moved_edges(reversed_phi) == {reverse_edge(edge) for edge in moved_edges(phi)}

    # (2) 非後退性: 動く辺の像は直ちに引き返さない後続辺に属する。
    for edge in oriented:
        if reversed_phi[edge] != edge:
            assert reversed_phi[edge] in successor_lists[edge]

    # (3) 対合性。
    assert path_reversal(reversed_phi) == phi

    # (4) 反転対の辺集合と単純通過の辺集合の保存（ファイバー保存）。
    assert doubled_and_single_sets(reversed_phi) == doubled_and_single_sets(phi)

    checked += 1

assert checked == len(nonbacktracking_permutations)

assert checked > 0

print("PASS: L=%d 非後退置換 %d 個の全数で、経路反転の非後退性・対合性・"
      "動く辺の反転像・D と E_1 の保存を検査" % (L, checked))
