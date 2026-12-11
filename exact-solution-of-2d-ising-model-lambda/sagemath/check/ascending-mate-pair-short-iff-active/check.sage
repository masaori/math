from itertools import combinations

# 対象ラベル: claim_ascending_mate_pair_short_iff_active
# 有限番号集合の完全マッチング D と基準マッチング D0 = {(2i,2i+1)}、非零項の標識（D0 に無い D の対は短い、
# 共通の対は長短どちらも取る）を全て列挙し、各点 e について asc(e, m_D(e)) が E_D の元であること、
# それが T に属することと e が標識付き対称差に接することの同値を照合する。
def matchings(vertices):
    if not vertices:
        yield ()
        return
    first = vertices[0]
    for second in vertices[1:]:
        rest = tuple(v for v in vertices if v != first and v != second)
        for tail in matchings(rest):
            yield ((first, second),) + tail

cases = 0
points_checked = 0
for n in range(1, 5):
    points = tuple(range(2*n))
    base = tuple((2*i, 2*i+1) for i in range(n))
    for pairs in matchings(points):
        E_D = set(tuple(sorted(p)) for p in pairs)
        mate = {}
        for a, b in pairs:
            mate[a] = b
            mate[b] = a
        common = sorted(E_D & set(base))
        for size in range(len(common)+1):
            for chosen in combinations(common, size):
                T = (E_D - set(base)) | set(chosen)
                tagged_D = set((p, 'short' if p in T else 'long') for p in E_D)
                tagged_0 = set((p, 'long') for p in base)
                difference = tagged_D.symmetric_difference(tagged_0)
                active = set(v for (p, _) in difference for v in p)
                for e in points:
                    asc = tuple(sorted((e, mate[e])))
                    assert asc in E_D
                    assert (asc in T) == (e in active)
                    points_checked += 1
                cases += 1
print('RESULT: PASS; cases =', cases, '; points =', points_checked)
