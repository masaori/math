# 対象ラベル: claim_positive_rational_not_fisher_zero
# ZZ[x]・QQ・QQbar の厳密計算だけを使う。浮動小数点を使わない。

from pathlib import Path

_project = next(d / 'exact-solution-of-2d-ising-model-lambda' for d in (Path.cwd(), *Path.cwd().parents) if (d / 'exact-solution-of-2d-ising-model-lambda/sagemath/_shared/defs.sage').is_file())
load(str(_project / 'sagemath/_shared/defs.sage'))

SAMPLE_POINTS = [QQ(1)/2, QQ(1)/3, QQ(2)/5, QQ(3)/7, QQ(9)/10, QQ(1)/40,
                 QQ(1), QQ(3)/2, QQ(2), QQ(5), QQ(41)/40]


def check_positive_rational_not_fisher_zero():
    for L in range(1, 4):
        Z = partition_polynomial(L)
        multiplicities = multiplicity_vector(L)

        # 係数表示への置換、代数的数での評価、有理点での代入を順に検算する。
        for q in SAMPLE_POINTS:
            assert q > 0
            coefficient_polynomial = sum(ZZ(multiplicities[m]) * Z.parent().gen() ** m
                                         for m in range(2 * L ** 2 + 1))
            assert Z == coefficient_polynomial
            assert QQbar(Z(q)) == QQbar(coefficient_polynomial(q))
            coeff_sum_qbar = sum(QQbar(multiplicities[m]) * QQbar(q) ** m
                                 for m in range(2 * L ** 2 + 1))
            assert QQbar(coefficient_polynomial(q)) == coeff_sum_qbar
            value_in_QQ = Z(q)
            assert coeff_sum_qbar == QQbar(value_in_QQ)
            # 第 3 行: Z_L(q) ∈ Q_{>0}、したがって零でない。
            assert value_in_QQ in QQ
            assert value_in_QQ > 0
            assert QQbar(value_in_QQ) != QQbar(0)

        # 結論: Fisher 零点（QQbar の中の根）に正の有理数が 1 つも無いこと。
        roots = Z.roots(QQbar, multiplicities=False)
        for xi in roots:
            if xi.imag() == 0:
                real_part = xi.real()
                if real_part in QQ:
                    assert QQ(real_part) <= 0
        print("L=%d: 零点 %d 個に正の有理数なし、正の有理点 %d 個で値は正"
              % (L, len(roots), len(SAMPLE_POINTS)))


check_positive_rational_not_fisher_zero()
print("claim_positive_rational_not_fisher_zero: すべて通過")
