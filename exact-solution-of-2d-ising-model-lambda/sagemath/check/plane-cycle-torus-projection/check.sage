# 平面の頂点単純な閉単位格子路のトーラス射影が閉じた非後退辺列であることの全数検査
# 対象:
# - claim_plane_simple_cycle_projection_closed_nonbacktracking
# - claim_projected_plane_cycle_lift_translation
# すべて ZZ の中の有限列挙・場合分け・剰余演算だけで行う。浮動小数点は使わない。

STEPS = [(0, 1), (1, 0), (0, -1), (-1, 0)]


def enumerate_simple_closed_paths(max_len):
    """始点 (0,0) の頂点単純な閉単位格子路（長さ n、3 <= n <= max_len）を全列挙する。"""
    results = []

    def dfs(path):
        cur = path[-1]
        for (dr, dc) in STEPS:
            nxt = (cur[0] + dr, cur[1] + dc)
            n = len(path)  # これまでの歩数
            if nxt == path[0] and n >= 3:
                results.append(path + [nxt])
            if nxt not in path and n < max_len - 1:
                dfs(path + [nxt])

    dfs([(0, 0)])
    return results


def check_for_L(L, paths):
    L2 = L * L

    def n_h(i, j):
        return L * i + j + 1

    def n_v(i, j):
        return L2 + L * i + j + 1

    def boundary(e):
        # 端点写像。横向き: 列だけ +1。縦向き: 行だけ +1（mod L）
        if 1 <= e <= L2:
            k = e - 1
            i, j = k // L, k % L
            return (i, j), (i, (j + 1) % L)
        else:
            k = e - L2 - 1
            i, j = k // L, k % L
            return (i, j), ((i + 1) % L, j)

    def src_tgt(e, d):
        b0, b1 = boundary(e)
        return (b0, b1) if d == 0 else (b1, b0)

    def displacement(e, d):
        sign = ZZ(1 - 2 * d)
        return (ZZ(0), sign) if e <= L2 else (sign, ZZ(0))

    def seam_crossings(e):
        if e <= L2:
            return (ZZ(1) if (e - 1) % L == L - 1 else ZZ(0), ZZ(0))
        return (ZZ(0), ZZ(1) if (e - L2 - 1) // L == L - 1 else ZZ(0))

    def vt(p):
        return (p[0] % L, p[1] % L)

    def project_step(a, b):
        diff = (b[0] - a[0], b[1] - a[1])
        if diff == (0, 1):
            i, j = vt(a)
            return (n_h(i, j), 0)
        if diff == (1, 0):
            i, j = vt(a)
            return (n_v(i, j), 0)
        if diff == (0, -1):
            i, j = vt(b)
            return (n_h(i, j), 1)
        if diff == (-1, 0):
            i, j = vt(b)
            return (n_v(i, j), 1)
        raise AssertionError("単位格子の一歩でない: %s -> %s" % (a, b))

    step_checks = 0
    lift_checks = 0
    for W in paths:
        n = len(W) - 1
        edges = [project_step(W[j], W[j + 1]) for j in range(n)]
        lifted = [(ZZ(vt(W[0])[0]), ZZ(vt(W[0])[1]))]
        winding_h = ZZ(0)
        winding_v = ZZ(0)
        for j in range(n):
            e, d = edges[j]
            assert 1 <= e <= 2 * L2, "辺番号が E_L の外: %s" % ((e, d),)
            s, t = src_tgt(e, d)
            assert s == vt(W[j]), "src が頂点射影と不一致 (L=%d, j=%d)" % (L, j)
            assert t == vt(W[j + 1]), "tgt が頂点射影と不一致 (L=%d, j=%d)" % (L, j)
            # 接続と非後退（巡回）
            e2, d2 = edges[(j + 1) % n]
            s2, _ = src_tgt(e2, d2)
            assert t == s2, "接続が切れている (L=%d, j=%d)" % (L, j)
            assert (e2, d2) != (e, 1 - d), "反転が現れた (L=%d, j=%d)" % (L, j)
            dr, dc = displacement(e, d)
            lifted.append((lifted[-1][0] + dr, lifted[-1][1] + dc))
            c_h, c_v = seam_crossings(e)
            sign = ZZ(1 - 2 * d)
            winding_h += c_h * sign
            winding_v += c_v * sign
            step_checks += 1
        for k in range(n + 1):
            expected = (lifted[0][0] + ZZ(W[k][0] - W[0][0]),
                        lifted[0][1] + ZZ(W[k][1] - W[0][1]))
            assert lifted[k] == expected, "持ち上げが平行移動と不一致 (L=%d, k=%d)" % (L, k)
            lift_checks += 1
        assert lifted[-1] == lifted[0], "閉平面路の持ち上げが閉じない (L=%d)" % L
        assert (winding_h, winding_v) == (ZZ(0), ZZ(0)), "巻き付きが零でない (L=%d)" % L
    return step_checks, lift_checks


def check_unit_step_projection_for_L(L, radius):
    """始点を固定しない単位格子の一歩の射影について、端点と方向の等式と vt の周期性を検査する。
    頂点単純性も閉じていることも仮定しない。"""
    L2 = L * L
    d_of = {(0, 1): 0, (1, 0): 1, (0, -1): 2, (-1, 0): 3}

    def vt(p):
        return (p[0] % L, p[1] % L)

    def n_h(i, j):
        return L * i + j + 1

    def n_v(i, j):
        return L2 + L * i + j + 1

    def boundary(e):
        if 1 <= e <= L2:
            k = e - 1
            i, j = k // L, k % L
            return (i, j), (i, (j + 1) % L)
        k = e - L2 - 1
        i, j = k // L, k % L
        return (i, j), ((i + 1) % L, j)

    def project(X, u):
        Y = (X[0] + u[0], X[1] + u[1])
        if u == (0, 1):
            return (n_h(*vt(X)), 0)
        if u == (1, 0):
            return (n_v(*vt(X)), 0)
        if u == (0, -1):
            return (n_h(*vt(Y)), 1)
        return (n_v(*vt(Y)), 1)

    def direction(e, d):
        horizontal = 1 <= e <= L2
        return (0 if horizontal else 1) + 2 * d

    checks = 0
    for x in range(-radius, radius + 1):
        for y in range(-radius, radius + 1):
            X = (ZZ(x), ZZ(y))
            for u in STEPS:
                Y = (X[0] + u[0], X[1] + u[1])
                e, d = project(X, u)
                b0, b1 = boundary(e)
                s, t = (b0, b1) if d == 0 else (b1, b0)
                assert s == vt(X) and t == vt(Y), "端点の等式が不一致 (L=%d, X=%s, u=%s)" % (L, X, u)
                assert direction(e, d) == d_of[u], "方向の等式が不一致 (L=%d, X=%s, u=%s)" % (L, X, u)
                checks += 1
            for a in range(-2, 3):
                for b in range(-2, 3):
                    assert vt((X[0] + L * a, X[1] + L * b)) == vt(X), "vt の周期性が不一致"
                    checks += 1
    return checks


paths = enumerate_simple_closed_paths(10)
assert len(paths) > 0
total = 0
lift_total = 0
for L in [1, 2, 3]:
    step_count, lift_count = check_for_L(L, paths)
    total += step_count
    lift_total += lift_count

unit_total = 0
for L in [1, 2, 3, 4]:
    unit_total += check_unit_step_projection_for_L(L, 4)
print("PASS: 始点を固定しない単位格子の一歩の射影の端点と方向の等式、vt の周期性 %d 件（L=1,2,3,4）" % unit_total)

print("PASS: 頂点単純な閉単位格子路 %d 本（長さ 10 以下・始点固定）、L=1,2,3 の射影の歩 %d 件、持ち上げ点 %d 件を検査"
      % (len(paths), total, lift_total))
