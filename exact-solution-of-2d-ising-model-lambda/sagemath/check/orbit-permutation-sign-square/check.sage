# 対象ラベル: claim_orbit_permutation_sign_square
#
# 本文（章「固有値の代数性」）の主張「軌道の上の全単射の符号を自身と掛けると 1 である」を、
# L = 1,...,6 の各軌道 O の上の全単射の全体 B_O で総当たりに確かめる。
# 人手証明の式変形の各段 (-1)^n (-1)^n = ((-1)^2)^n = 1^n = 1 を別々に見る。
# 主張が空でないことを、sgn_O = -1 となる psi があるかで L ごとに記録する。
# 有限集合の上の写像と数え上げ、および整数 -1 の冪だけで、浮動小数点は使わない。

import os
import sys

_here = os.path.dirname(os.path.abspath(sys.argv[0]))
load(os.path.join(_here, '..', '..', '_shared', 'defs.sage'))
load(os.path.join(_here, '..', '..', '_shared', 'orbit-permutation-sign.sage'))

def check_square(L, orbits):
    """sgn_O(psi) * sgn_O(psi) = 1。指数法則の段を別々に見る。"""
    total = 0
    for o in orbits:
        pairs = cross_ordered_pairs(L, o)
        for psi in orbit_bijections(L, o):
            n = orbit_inversion_count(L, psi, pairs)
            value = orbit_permutation_sign(L, psi, pairs)
            assert value * value == (-1) ** n * (-1) ** n, (L, '定義の代入が破れた')
            assert (-1) ** n * (-1) ** n == ((-1) ** 2) ** n, (
                L, '(-1)^{inv_O} * (-1)^{inv_O} = ((-1)^2)^{inv_O} が破れた')
            assert ((-1) ** 2) ** n == 1 ** n, (L, '((-1)^2)^{inv_O} = 1^{inv_O} が破れた')
            assert 1 ** n == 1, (L, '1 の冪が 1 でない')
            assert value * value == 1, (L, 'sgn_O(psi)^2 が 1 でない')
            total += 1
    print(f'OK: L={L} で sgn_O の 2 乗は 1 である（軌道 {len(orbits)} 個、全単射 {total} 個）')


def check_not_vacuous(L, orbits):
    """4: 主張が空でないこと（sgn_O = -1 となる例があるか）。"""
    negative = any(
        orbit_permutation_sign(L, psi, cross_ordered_pairs(L, o)) == -1
        for o in orbits
        for psi in orbit_bijections(L, o)
    )
    sizes = sorted({len(o) for o in orbits})
    print(f'    記録: L={L} 軌道の大きさ {sizes}、sgn_O = -1 の例は'
          f'{"ある" if negative else "無い（+1 の場合しか見ていない）"}')


def main():
    for L in range(1, 7):
        orbits = orbit_set(L)
        check_square(L, orbits)
        check_not_vacuous(L, orbits)
    print('すべて通過: claim_orbit_permutation_sign_square')


main()
