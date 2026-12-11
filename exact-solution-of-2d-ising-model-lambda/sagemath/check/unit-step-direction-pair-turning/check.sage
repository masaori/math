# 対象ラベル: claim_unit_step_direction_pair_turning
# 単位歩 D = {(0,1),(1,0),(0,-1),(-1,0)} と d: D -> Z/4Z（この順に 0,1,2,3）の十六通りの対について、
# 差 d(v)-d(u) が 2 でない十二通りで、一歩の回転数の三つの場合（def_step_turning）の値と
# 整数の重み ϑ(u,v) = u_2 v_1 - u_1 v_2（def_lattice_turning_weight）が一致することを照合し、
# 差が 2 の四通りがちょうど v = -u であることも確かめる。
Z4 = Integers(4)
D = [(0, 1), (1, 0), (0, -1), (-1, 0)]
d = {u: Z4(k) for k, u in enumerate(D)}


def step_turning(a, b):
    if b == a:
        return 0
    if b == a + 1:
        return 1
    if b == a - 1:
        return -1
    raise ValueError('back step')


def theta(u, v):
    return u[1]*v[0] - u[0]*v[1]


checked = 0
excluded = 0
for u in D:
    for v in D:
        if d[v] - d[u] == Z4(2):
            assert v == (-u[0], -u[1])
            excluded += 1
            continue
        assert step_turning(d[u], d[v]) == theta(u, v), (u, v)
        checked += 1
assert (checked, excluded) == (12, 4)
print('RESULT: PASS unit step direction pair turning (12 pairs, 4 excluded)')
