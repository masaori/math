# 対象ラベル: claim_matrix_pow_entry
# (A^k A)_(tau,tau''') = sum_(tau'' in R_L) (A^k)_(tau,tau'') A_(tau'',tau''')。
# 帰属: A の成分と両辺は ZZ[x]、k と L は正の自然数。
load('sagemath/_shared/defs.sage')

for L in [1, 2, 3]:
    keys = row_matrix_keys(L)
    A = {(a, b): x ** ZZ(i * len(keys) + j + 1)
         for i, a in enumerate(keys) for j, b in enumerate(keys)}
    for k in [1, 2, 3]:
        power = row_matrix_pow(L, A, k)
        matrix_product = row_matrix_product(L, power, A)
        for tau in keys:
            for tau_last in keys:
                expanded = sum((power[(tau, middle)] * A[(middle, tau_last)]
                                for middle in keys), PolynomialRingZx(0))
                assert matrix_product[(tau, tau_last)] == expanded

print('RESULT: PASS — 行列積の成分定義を ZZ[x] で確認')
