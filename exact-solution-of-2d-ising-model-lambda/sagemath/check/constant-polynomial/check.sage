# 対象ラベル: def_constant_polynomial
#
# 本文（structured-latex/content/main-text.ts）の章「固有値の代数性」の
#   定義   整数から定数多項式を与える写像
# が述べる性質を確かめる。
#   kappa が和と積を保つこと、kappa(0) が零元・kappa(1) が単位元であること、
#   kappa が単射であること（整数と定数多項式が 1 対 1 であること。本文が整数と定数多項式を
#   同じ記号で書かないと約束しているので、kappa を通す経路が情報を落としていないことの確認）。
#
# 走らせる範囲: 整数 -4..4 の全ての対（標本。整数の全体は無限集合なので総当たりできない）。
# 厳密計算のみ（ZZ、ZZ[x]）。浮動小数点は使わない。

import os
import sys

load(os.path.join(os.path.dirname(os.path.abspath(sys.argv[0])), '..', '..', '_shared', 'defs.sage'))


def check_const_poly():
    values = [ZZ(n) for n in range(-4, 5)]
    for m in values:
        assert const_poly(m).degree() <= 0, m
        assert const_poly(m)[0] == m, m
        for n in values:
            assert const_poly(m + n) == const_poly(m) + const_poly(n), (m, n)
            assert const_poly(m * n) == const_poly(m) * const_poly(n), (m, n)
            if m != n:
                assert const_poly(m) != const_poly(n), (m, n)
        assert const_poly(m) * const_poly(1) == const_poly(m), m
        assert const_poly(m) + const_poly(0) == const_poly(m), m
    assert const_poly(0) == PolynomialRingZx(0)
    assert const_poly(1) == PolynomialRingZx(1)
    print('OK: kappa は和と積を保ち、kappa(0) は零元・kappa(1) は単位元であり、単射である（-4..4）')


check_const_poly()
print('すべて通過: def_constant_polynomial')
