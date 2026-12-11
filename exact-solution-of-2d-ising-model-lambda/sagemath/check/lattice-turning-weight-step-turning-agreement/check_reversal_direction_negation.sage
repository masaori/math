# 対象ラベル: claim_lattice_turning_weight_step_turning_agreement
# 式ペア: d(v)=d(u)+2 (Z/4Z) ならば v=-u（四つの単位歩の十六組）。帰属: ZZ と Z/4Z。
Z4 = Integers(4)
units = [(0, 1), (1, 0), (0, -1), (-1, 0)]
d = {u: Z4(k) for k, u in enumerate(units)}

checked = 0
for u in units:
    for v in units:
        if d[v] == d[u] + 2:
            assert v == (-u[0], -u[1])
        checked += 1
print(f'RESULT: PASS ({checked} unit-step pairs)')
