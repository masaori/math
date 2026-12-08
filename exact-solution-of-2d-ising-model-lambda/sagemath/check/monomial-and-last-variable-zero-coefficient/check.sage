# 「単項式を掛けると係数は指数をずらしたものになる」と
# 「末尾の変数に零を代入した多項式の係数は末尾の指数が零の係数である」の式変形を一行ずつ確かめる。
# 対象ラベル: claim_qbar_monomial_multiplication_coefficient, claim_last_variable_zero_coefficient
# 帰属: 係数環は QQbar（代数的数）。多項式環 QQbar[X_0, ..., X_{n-1}] の等号と係数は厳密に判定する。
# 浮動小数点は使わない。n = 1, 2, 3 と、各成分が 0..2 の指数、代数的数を係数に持つ多項式の標本を総当たりする。

from itertools import product as iproduct

failures = []
passes = 0
def check(cond, msg):
    global passes
    if not cond:
        failures.append(msg)
    else:
        passes += 1

def ring(n):
    return PolynomialRing(QQbar, ['X%d' % k for k in range(n)], order='lex')

def mco(P, a):
    # 指数 a の係数 mco_a(P)
    return P.monomial_coefficient(P.parent().monomial(*a)) if P != 0 else QQbar(0)

def mon(R, a):
    X = R.gens()
    return prod((X[k]**a[k] for k in range(len(a))), R(1))

def le(a, c):
    return all(a[k] <= c[k] for k in range(len(a)))

def sub(c, a):
    return tuple(c[k] - a[k] for k in range(len(a)))

s2 = QQbar(2).sqrt()
w3 = QQbar(-3).sqrt()
coeff_pool = [QQbar(1), QQbar(-2), s2, w3, 1 + s2 * w3]

def sample_polys(R, n):
    X = R.gens()
    exps = list(iproduct(range(3), repeat=n))
    polys = [R(0), R(1)]
    for t in range(4):
        P = R(0)
        for i, e in enumerate(exps):
            if (i * 7 + t * 3) % 5 < 2:
                P += coeff_pool[(i + t) % len(coeff_pool)] * mon(R, e)
        polys.append(P)
    return polys

# 単項式を掛けたときの係数
for n in range(1, 4):
    R = ring(n)
    X = R.gens()
    exps = list(iproduct(range(3), repeat=n))
    for Q in sample_polys(R, n):
        # 準備: mco_c(X_k * Q)
        for k in range(n):
            dk = tuple(1 if i == k else 0 for i in range(n))
            for c in exps:
                lhs = mco(X[k] * Q, c)
                # 第一の等号: 積の係数の定義（b + e = c の組にわたる和）
                pairs = [(b, sub(c, b)) for b in iproduct(*[range(c[i] + 1) for i in range(n)])]
                line1 = sum((mco(X[k], b) * mco(Q, e) for (b, e) in pairs), QQbar(0))
                check(lhs == line1, "n=%d k=%d c=%s 準備の第一の等号" % (n, k, c))
                # 第二の等号: b = δ_k の項だけが残る
                line2 = sum((mco(Q, e) for (b, e) in pairs if b == dk), QQbar(0))
                check(line1 == line2, "n=%d k=%d c=%s 準備の第二の等号" % (n, k, c))
                # 第三の等号: δ_k ≤ c なら mco_{c-δ_k}(Q)、そうでなければ 0
                line3 = mco(Q, sub(c, dk)) if le(dk, c) else QQbar(0)
                check(line2 == line3, "n=%d k=%d c=%s 準備の第三の等号" % (n, k, c))
        # 本題: 各 a, c で主張と帰納法の段
        for a in exps:
            for c in exps:
                lhs = mco(mon(R, a) * Q, c)
                rhs = mco(Q, sub(c, a)) if le(a, c) else QQbar(0)
                check(lhs == rhs, "n=%d a=%s c=%s 主張" % (n, a, c))
                if sum(a) == 0:
                    check(mon(R, a) == R(1), "n=%d 零の段 mon(0) = 1" % n)
                    continue
                k = min(i for i in range(n) if a[i] >= 1)
                dk = tuple(1 if i == k else 0 for i in range(n))
                ap = sub(a, dk)
                check(mon(R, a) == X[k] * mon(R, ap), "n=%d a=%s mon(a) = X_k mon(a')" % (n, a))
                l1 = mco(X[k] * (mon(R, ap) * Q), c)
                check(lhs == l1, "n=%d a=%s c=%s 段の第一の等号" % (n, a, c))
                l2 = mco(mon(R, ap) * Q, sub(c, dk)) if le(dk, c) else QQbar(0)
                check(l1 == l2, "n=%d a=%s c=%s 段の第二の等号" % (n, a, c))
                l3 = mco(Q, sub(sub(c, dk), ap)) if (le(dk, c) and le(ap, sub(c, dk))) else QQbar(0)
                check(l2 == l3, "n=%d a=%s c=%s 段の第三の等号" % (n, a, c))
                check(l3 == rhs, "n=%d a=%s c=%s 段の第四の等号" % (n, a, c))

# 末尾の変数への零代入の係数
for n in range(1, 3):
    R1 = ring(n + 1)
    R0 = ring(n)
    X0 = R0.gens()
    vals = list(X0) + [R0(0)]
    for P in sample_polys(R1, n + 1):
        LZ = R0(P(*vals))
        support = [tuple(e) for e in P.exponents()] if P != 0 else []
        A0 = [a for a in support if a[n] == 0]
        A1 = [a for a in support if a[n] >= 1]
        for a in A1:
            term = prod((vals[k]**a[k] for k in range(n + 1)), R0(1))
            rest = prod((vals[k]**a[k] for k in range(n)), R0(1))
            check(term == vals[n]**a[n] * rest, "n=%d a=%s A_1 有限積の分離" % (n, a))
            check(vals[n]**a[n] * rest == R0(0)**a[n] * rest, "n=%d a=%s A_1 零代入" % (n, a))
            check(R0(0)**a[n] * rest == R0(0) * rest, "n=%d a=%s A_1 零の正の冪" % (n, a))
            check(R0(0) * rest == R0(0), "n=%d a=%s A_1 零との積" % (n, a))
        for a in A0:
            term = prod((vals[k]**a[k] for k in range(n + 1)), R0(1))
            rest = prod((vals[k]**a[k] for k in range(n)), R0(1))
            monomial_factors = prod((X0[k]**a[k] for k in range(n)), R0(1))
            check(term == vals[n]**a[n] * rest, "n=%d a=%s A_0 有限積の分離" % (n, a))
            check(vals[n]**a[n] * rest == vals[n]**0 * rest, "n=%d a=%s A_0 末尾指数零" % (n, a))
            check(vals[n]**0 * rest == vals[n]**0 * monomial_factors, "n=%d a=%s A_0 非末尾の零代入" % (n, a))
            check(vals[n]**0 * monomial_factors == R0(1) * monomial_factors, "n=%d a=%s A_0 零乗" % (n, a))
            check(R0(1) * monomial_factors == monomial_factors, "n=%d a=%s A_0 単位元との積" % (n, a))
            check(monomial_factors == mon(R0, a[:n]), "n=%d a=%s A_0 単項式の定義" % (n, a))
        expanded = sum((R0(mco(P, a)) * prod((vals[k]**a[k] for k in range(n + 1)), R0(1)) for a in support), R0(0))
        sum_A0 = sum((R0(mco(P, a)) * prod((vals[k]**a[k] for k in range(n + 1)), R0(1)) for a in A0), R0(0))
        sum_A1 = sum((R0(mco(P, a)) * prod((vals[k]**a[k] for k in range(n + 1)), R0(1)) for a in A1), R0(0))
        line2 = sum((R0(mco(P, a)) * mon(R0, a[:n]) for a in A0), R0(0))
        check(LZ == expanded, "n=%d 零代入と多項式展開" % n)
        check(expanded == sum_A0 + sum_A1, "n=%d 互いに交わらない支持の分離" % n)
        check(sum_A0 + sum_A1 == sum_A0 + R0(0), "n=%d A_1 の項の消去" % n)
        check(sum_A0 + R0(0) == sum_A0, "n=%d 零元との和" % n)
        check(sum_A0 == line2, "n=%d A_0 の単項式への置換" % n)
        for b in iproduct(range(4), repeat=n):
            lhs = mco(LZ, b)
            for a in A0:
                d = mco(P, a)
                e = a[:n]
                coefficient = mco(R0(d) * mon(R0, e), b)
                commuted = mco(mon(R0, e) * R0(d), b)
                shifted = mco(R0(d), sub(b, e)) if le(e, b) else QQbar(0)
                constant = d if le(e, b) and sub(b, e) == tuple(0 for _ in range(n)) else QQbar(0)
                selected = d if e == b else QQbar(0)
                check(coefficient == commuted, "n=%d a=%s b=%s 定数と単項式の可換性" % (n, a, b))
                check(commuted == shifted, "n=%d a=%s b=%s 単項式の係数移動" % (n, a, b))
                check(shifted == constant, "n=%d a=%s b=%s 定数埋込みの係数" % (n, a, b))
                check(constant == selected, "n=%d a=%s b=%s 指数の等号" % (n, a, b))
            check(lhs == mco(expanded, b), "n=%d b=%s 第一・第二の等号" % (n, b))
            check(mco(expanded, b) == mco(sum_A0 + sum_A1, b), "n=%d b=%s 支持の分離" % (n, b))
            check(mco(sum_A0 + sum_A1, b) == mco(sum_A0 + R0(0), b), "n=%d b=%s A_1 の項の消去" % (n, b))
            check(mco(sum_A0 + R0(0), b) == mco(sum_A0, b), "n=%d b=%s 零元との和" % (n, b))
            check(mco(sum_A0, b) == mco(line2, b), "n=%d b=%s A_0 の単項式への置換" % (n, b))
            line3 = sum((mco(R0(mco(P, a)) * mon(R0, a[:n]), b) for a in A0), QQbar(0))
            check(lhs == line3, "n=%d b=%s 第三の等号" % (n, b))
            line4 = sum((mco(P, a) for a in A0 if a[:n] == b), QQbar(0))
            check(line3 == line4, "n=%d b=%s 第四の等号" % (n, b))
            ez = tuple(b) + (0,)
            check(line4 == mco(P, ez), "n=%d b=%s 第五の等号（主張）" % (n, b))

if failures:
    print("FAIL", len(failures))
    for f in failures[:20]:
        print("  ", f)
else:
    print("PASS", passes)
