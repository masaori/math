# 対象ラベル: claim_orbit_permutation_sign_identity
#
# 本文（章「固有値の代数性」）の主張「軌道の上の恒等写像の符号は +1 である」を、
# L = 1,...,6 の全ての軌道 O で確かめる。あわせて inv_O(id_O) = 0、すなわち転倒数の定義に現れる
# 集合が空であることを別に確かめる（符号だけを見ると、inv_O が 0 でない偶数でも +1 になって通る）。
# 有限集合の上の写像と数え上げ、および整数 -1 の冪だけで、浮動小数点は使わない。

import os
import sys

_here = os.path.dirname(os.path.abspath(sys.argv[0]))
load(os.path.join(_here, '..', '..', '_shared', 'defs.sage'))
load(os.path.join(_here, '..', '..', '_shared', 'orbit-permutation-sign.sage'))

def check_identity(L, orbits):
    """3: inv_O(id_O) = 0 と sgn_O(id_O) = +1。"""
    for o in orbits:
        pairs = cross_ordered_pairs(L, o)
        identity = {key: key for key in sorted(o)}
        # 転倒数の定義に現れる集合が空であること（三分律が効いている段）。
        assert orbit_inversion_set(L, identity, pairs) == set(), (
            L, 'inv_O(id_O) の定義に現れる集合が空でない')
        assert orbit_inversion_count(L, identity, pairs) == 0, (L, 'inv_O(id_O) が 0 でない')
        assert orbit_permutation_sign(L, identity, pairs) == (-1) ** 0, (
            L, 'sgn_O(id_O) = (-1)^0 が破れた')
        assert orbit_permutation_sign(L, identity, pairs) == 1, (L, 'sgn_O(id_O) が +1 でない')
    print(f'OK: L={L} で inv_O(id_O) = 0 かつ sgn_O(id_O) = +1（軌道 {len(orbits)} 個）')


def main():
    for L in range(1, 7):
        check_identity(L, orbit_set(L))
    print('すべて通過: claim_orbit_permutation_sign_identity')


main()
