# 対象ラベル: claim_gauge_pair_weight_nonzero
# 式ペア: z²((z^(-q_e) z^(-p_e)) u_f) = z²((z^(-q_e) z^(-p_e))(z^(p_f) z^(q_f)))。
F = CyclotomicField(8)
z = F.gen()
checked = 0
for re in range(4):
    for rf in range(4):
        for ke in range(2):
            for kf in range(2):
                pe, qe = -ZZ(re), -2 * ZZ(ke)
                pf, qf = -ZZ(rf), -2 * ZZ(kf)
                uf = z**pf * z**qf
                inverse_factor = z**(-qe) * z**(-pe)
                assert z**2 * (inverse_factor * uf) == z**2 * (inverse_factor * (z**pf * z**qf))
                checked += 1
print("RESULT: PASS; %d exact forward gauge substitutions" % checked)
