# 対象ラベル: def_identity_matrix
#
# 本文（structured-latex/content/main-text.ts）の章「固有値の代数性」の
#   定義   整係数多項式を成分とする単位行列
# を、小さい L で総当たりに確かめる。
#   1. 成分が、添字が等しいとき kappa(1)、異なるとき kappa(0) であること（二つの場合の排反と網羅）。
#   2. 同じ添字の並べ方で Sage の単位行列（identity_matrix）と一致すること
#      （定義の取り違え、たとえば対角と非対角の取り違えを、別の作り方と突き合わせて検出する）。
#
# 走らせる範囲: L = 1, 2, 3, 4（行配位 2, 4, 8, 16 個の全ての対）。
# 厳密計算のみ（ZZ[x]）。浮動小数点は使わない。

import os
import sys

load(os.path.join(os.path.dirname(os.path.abspath(sys.argv[0])), '..', '..', '_shared', 'defs.sage'))


def check_identity(L):
    keys = row_matrix_keys(L)
    I = identity_row_matrix(L)
    assert len(I) == len(keys) ** 2, L
    for a in keys:
        for b in keys:
            expected = const_poly(1) if a == b else const_poly(0)
            assert I[(a, b)] == expected, (L, a, b)
    sage_I = identity_matrix(PolynomialRingZx, len(keys))
    for i, a in enumerate(keys):
        for j, b in enumerate(keys):
            assert I[(a, b)] == sage_I[i, j], (L, a, b)
    print('L =', L, ': 行配位', len(keys), '個。成分の二つの場合と Sage の単位行列との一致を確認')


for L in (1, 2, 3, 4):
    check_identity(L)
print('すべて通過: def_identity_matrix')
