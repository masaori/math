# 対象ラベル: claim_periodic_plane_lift_step_displacement
# 帰属: 有限集合と任意精度の整数。浮動小数点は使わない。
if '_period_turning_rows' not in globals():
    load('sagemath/check/periodic-plane-lift-period-turning/construction.sage')
# 式ペア: 周期の並進 P_r+(q+a)B = (P_r+qB)+aB
checked = 0
for row in _period_turning_rows:
    m, P, B = row['m'], row['P'], row['B']
    lift = lambda h: pt_lift(P, B, h)
    for j in range(-2*m, 2*m + 1):
        q, r = divmod(j, m)
        for a in range(-2, 3):
            assert pt_add(P[r], pt_scale(q+a, B)) == pt_add(pt_add(P[r], pt_scale(q, B)), pt_scale(a, B))
            checked += 1
assert checked > 0
print('check_translate_distribute.sage: PASS (%d)' % checked)
