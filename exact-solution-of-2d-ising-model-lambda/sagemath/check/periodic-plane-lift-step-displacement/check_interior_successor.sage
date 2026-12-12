# 対象ラベル: claim_periodic_plane_lift_step_displacement
# 帰属: 有限集合と任意精度の整数。浮動小数点は使わない。
if '_period_turning_rows' not in globals():
    load('sagemath/check/periodic-plane-lift-period-turning/construction.sage')
# 式ペア: tilde P_(r+1) = P_(r+1), r+1<m
checked = 0
for row in _period_turning_rows:
    m, L, P, B, D, edges, k, u = (row[name] for name in ('m', 'L', 'P', 'B', 'D', 'edges', 'k', 'u'))
    lift = lambda h: pt_lift(P, B, h)
    for r in range(m-1):
        assert lift(r+1) == P[r+1]
        checked += 1
assert checked > 0
print('check_interior_successor.sage: PASS (%d)' % checked)
