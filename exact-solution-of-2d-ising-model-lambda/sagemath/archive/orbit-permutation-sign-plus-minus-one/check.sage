# 退避した対象: 主張「軌道の上の全単射の符号は +1 か -1 である」（参照用ノートへ移した）。
# L = 1,...,6 の各軌道 O の上の全単射の全体 B_O で総当たりに確かめる。浮動小数点は使わない。

import os
import sys

_here = os.path.dirname(os.path.abspath(sys.argv[0]))
load(os.path.join(_here, '..', '..', '_shared', 'defs.sage'))
load(os.path.join(_here, '..', '..', '_shared', 'orbit-permutation-sign.sage'))

def check_plus_minus_one(L, orbits):
    """sgn_O(psi) が +1 か -1 であり、その値が inv_O(psi) の偶奇と一致すること。"""
    total = 0
    for o in orbits:
        pairs = cross_ordered_pairs(L, o)
        for psi in orbit_bijections(L, o):
            n = orbit_inversion_count(L, psi, pairs)
            value = orbit_permutation_sign(L, psi, pairs)
            assert value in (1, -1), (L, 'sgn_O(psi) が ±1 でない')
            assert value == (1 if n % 2 == 0 else -1), (
                L, 'sgn_O(psi) の符号が inv_O の偶奇と一致しない')
            total += 1
    print(f'OK: L={L} で sgn_O は ±1 の値を取る（軌道 {len(orbits)} 個、全単射 {total} 個）')


def main():
    for L in range(1, 7):
        check_plus_minus_one(L, orbit_set(L))
    print('すべて通過: 軌道の上の全単射の符号は +1 か -1 である')


main()
