"""台の辺が相異なる閉歩道を接触点で二本の短い閉歩道へ分けることを厳密検査する。"""

L = 2
MAX_LENGTH = 8

oriented_edges = [(kind, i, j, d)
                  for kind in ("h", "v") for i in range(L) for j in range(L)
                  for d in (0, 1)]


def reversal(edge):
    kind, i, j, d = edge
    return (kind, i, j, 1 - d)


def base_edge(edge):
    kind, i, j, _ = edge
    return (kind, i, j)


def endpoints(edge):
    kind, i, j, d = edge
    boundary0 = (i, j)
    boundary1 = (i, (j + 1) % L) if kind == "h" else ((i + 1) % L, j)
    return (boundary0, boundary1) if d == 0 else (boundary1, boundary0)


def src(edge):
    return endpoints(edge)[0]


def tgt(edge):
    return endpoints(edge)[1]


def direction_number(edge):
    kind, _, _, d = edge
    return {("h", 0): 0, ("v", 0): 1, ("h", 1): 2, ("v", 1): 3}[(kind, d)]


def turn(edge, following):
    """一歩の回転数 τ（def_step_turning）。非後退接続だけに定義される。"""
    difference = (direction_number(following) - direction_number(edge)) % 4
    assert difference in (0, 1, 3)
    return ZZ(0) if difference == 0 else (ZZ(1) if difference == 1 else ZZ(-1))


def horizontal_seam(edge):
    """横周期の切断線指示値（def_seam_parities）。"""
    kind, _, j, _ = edge
    return ZZ(1) if kind == "h" and j == L - 1 else ZZ(0)


def vertical_seam(edge):
    """縦周期の切断線指示値（def_seam_parities）。"""
    kind, i, _, _ = edge
    return ZZ(1) if kind == "v" and i == L - 1 else ZZ(0)


def total_turning(walk):
    """循環総回転数（def_cyclic_total_turning）。"""
    m = len(walk)
    return sum(turn(walk[r], walk[(r + 1) % m]) for r in range(m))


def contact_pair_count(walk):
    """接触対の個数（def_contact_pair_count）。"""
    m = len(walk)
    return ZZ(sum(1 for a in range(m) for b in range(a + 1, m)
                  if tgt(walk[a]) == tgt(walk[b])))


def is_nonbacktracking_connection(edge, following):
    return src(following) == tgt(edge) and following != reversal(edge)


def successors(edge):
    return [following for following in oriented_edges
            if is_nonbacktracking_connection(edge, following)]


def is_closed_nonbacktracking(walk):
    return (0 < len(walk)
            and all(is_nonbacktracking_connection(walk[r], walk[(r + 1) % len(walk)])
                    for r in range(len(walk))))


closed_walks = []


def extend(walk):
    if 2 <= len(walk) and walk[0] in successors(walk[-1]):
        closed_walks.append(tuple(walk))
    if len(walk) == MAX_LENGTH:
        return
    for following in successors(walk[-1]):
        walk.append(following)
        extend(walk)
        walk.pop()


for start in oriented_edges:
    extend([start])

edge_simple_walks = [walk for walk in closed_walks
                     if len(set(base_edge(edge) for edge in walk)) == len(walk)]

checked_contacts = ZZ(0)
seam_parity_checks = ZZ(0)
turning_nonzero_shift_contacts = ZZ(0)
pair_descent_checks = ZZ(0)
contact_elimination_checks = ZZ(0)
