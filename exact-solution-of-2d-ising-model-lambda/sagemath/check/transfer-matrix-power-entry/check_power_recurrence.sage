# 対象ラベル: claim_matrix_pow_entry
# (A^(k+1))_(tau,tau''') = (A^k A)_(tau,tau''')。
# 帰属: A の成分と両辺は ZZ[x]、k と L は正の自然数。
load('sagemath/_shared/defs.sage')

for L in [1, 2, 3]:
    keys = row_matrix_keys(L)
    A = {(a, b): x ** ZZ(i * len(keys) + j + 1)
         for i, a in enumerate(keys) for j, b in enumerate(keys)}
    for k in [1, 2, 3]:
        left = row_matrix_pow(L, A, k + 1)
        right = row_matrix_product(L, row_matrix_pow(L, A, k), A)
        for tau in keys:
            for tau_last in keys:
                assert left[(tau, tau_last)] == right[(tau, tau_last)]

print('RESULT: PASS — 冪の再帰定義を ZZ[x] で確認')
