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

load("sagemath/archive/kac-ward-nonbacktracking-sum/construction.sage")


def reverse_edge(edge):
    kind, i, j, direction = edge
    return (kind, i, j, 1 - direction)


def moved_edges(phi):
    return {edge for edge in oriented if phi[edge] != edge}


def path_reversal(phi):
    inverse = {image: edge for edge, image in phi.items()}
    return {edge: reverse_edge(inverse[reverse_edge(edge)]) for edge in oriented}


def doubled_and_single_sets(phi):
    moved = moved_edges(phi)
    support = {(kind, i, j) for kind, i, j, unused_direction in moved}
    doubled = {base for base in support
               if (base[0], base[1], base[2], 0) in moved
               and (base[0], base[1], base[2], 1) in moved}
    return doubled, support.difference(doubled)


checked = 0
