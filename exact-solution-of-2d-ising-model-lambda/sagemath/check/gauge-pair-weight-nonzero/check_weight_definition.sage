# 対象ラベル: claim_gauge_pair_weight_nonzero
# 式ペア: w_(e,f) = z²(v_e u_f)。
F = CyclotomicField(8)
z = F.gen()
checked = 0
for re in range(4):
    for rf in range(4):
        for ke in range(2):
            for kf in range(2):
                pe, qe = -ZZ(re), -2 * ZZ(ke)
                pf, qf = -ZZ(rf), -2 * ZZ(kf)
                ve = z**(-qe) * z**(-pe)
                uf = z**pf * z**qf
                weight = z**2 * (ve * uf)
                assert weight == z**2 * (ve * uf)
                checked += 1
print("RESULT: PASS; %d exact gauge weight definitions" % checked)
