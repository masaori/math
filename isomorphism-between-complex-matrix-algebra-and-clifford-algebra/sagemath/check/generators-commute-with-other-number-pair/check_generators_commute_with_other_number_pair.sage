# 対象ラベル: claim_creation_generator_commutes_with_other_number_pair, claim_annihilation_generator_commutes_with_other_number_pair
# クリフォード代数の中の等式を、準同型 Φ（Φ(a†_i)=c_i、Φ(a_i)=c_i^T、Φ(1)=I）による行列の像で、整数行列の厳密計算で確かめる。
# 像での確認であり、クリフォード代数の中の等式の証明ではない。
from itertools import combinations

def power_set(M):
    base = list(range(1, M + 1))
    return [frozenset(c) for r in range(M + 1) for c in combinations(base, r)]

def N(i, T):                       # def_count_of_subset_elements_below_index
    if i == 1:
        return 0
    return N(i - 1, T) + 1 if (i - 1) in T else N(i - 1, T)

def sign(n):                       # def_sign_of_nonnegative_integer
    return ZZ(1) if n == 0 else ZZ(-1) * sign(n - 1)

def creation_matrices(M, P):       # def_creation_operator_matrix（Φ(a†_i)=c_i）
    return {i: matrix(ZZ, len(P), len(P), lambda s, t: sign(N(i, P[t])) if (i not in P[t] and P[s] == P[t] | {i}) else 0)
            for i in range(1, M + 1)}

for M in range(1, 4):
    P = power_set(M)
    c = creation_matrices(M, P)
    a = {i: c[i].transpose() for i in c}      # def_annihilation_operator_matrix（Φ(a_i)=c_i^T）
    I = identity_matrix(ZZ, len(P))
    for i in range(1, M + 1):
        for j in range(1, M + 1):
            if j == i:
                # 否定コントロール: 番号が同じなら交換しない
                assert c[i] * (a[j] * c[j]) != (a[j] * c[j]) * c[i]
                assert a[i] * (a[j] * c[j]) != (a[j] * c[j]) * a[i]
                continue
            # claim_creation_generator_commutes_with_other_number_pair の証明の像
            # 準備: a†_i a_j + a_j a†_i = 0（j≠i の反交換関係）
            assert c[i] * a[j] + a[j] * c[i] == 0 * I
            chain = [
                c[i] * (a[j] * c[j]),
                (c[i] * a[j]) * c[j],
                (-1) * (a[j] * c[i]) * c[j],
                (-1) * ((a[j] * c[i]) * c[j]),
                (-1) * (a[j] * (c[i] * c[j])),
                (-1) * (a[j] * ((-1) * (c[j] * c[i]))),
                (-1) * ((-1) * (a[j] * (c[j] * c[i]))),
                ((-1) * (-1)) * (a[j] * (c[j] * c[i])),
                1 * (a[j] * (c[j] * c[i])),
                a[j] * (c[j] * c[i]),
                (a[j] * c[j]) * c[i],
            ]
            for k in range(len(chain) - 1):
                assert chain[k] == chain[k + 1], (M, i, j, k)
            # claim_annihilation_generator_commutes_with_other_number_pair の主張の像
            assert a[i] * (a[j] * c[j]) == (a[j] * c[j]) * a[i]
            # その準備: a_i a†_j + a†_j a_i = 0 と a_i a_j = -a_j a_i
            assert a[i] * c[j] + c[j] * a[i] == 0 * I
            assert a[i] * a[j] == (-1) * (a[j] * a[i])
    print("M=%d: PASS" % M)
print("ALL PASS")
