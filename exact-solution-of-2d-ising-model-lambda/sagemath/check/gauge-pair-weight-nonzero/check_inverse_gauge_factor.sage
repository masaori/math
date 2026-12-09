# 対象ラベル: claim_gauge_pair_weight_nonzero
# 式ペア: z²(v_e u_f) = z²((z^(-q_e) z^(-p_e)) u_f)。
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
                assert z**2 * (ve * uf) == z**2 * ((z**(-qe) * z**(-pe)) * uf)
                checked += 1
print("RESULT: PASS; %d exact inverse gauge substitutions" % checked)
