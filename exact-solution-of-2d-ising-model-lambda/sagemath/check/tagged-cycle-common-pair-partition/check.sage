from itertools import combinations

# 対象ラベル: claim_tagged_cycle_common_pair_partition
# 有限番号集合の完全マッチング D と基準マッチング D0 = {(2i,2i+1)}、非零項の標識（D0 に無い D の対は短い、
# 共通の対は長短どちらも取る）を全て列挙し、主張の三つの項目を ZZ と有限集合で照合する。
def matchings(vertices):
    if not vertices:
        yield ()
        return
    first = vertices[0]
    for second in vertices[1:]:
        rest = tuple(v for v in vertices if v != first and v != second)
        for tail in matchings(rest):
            yield ((first, second),) + tail

def mate_map(pairs):
    result = {}
    for a, b in pairs:
        result[a] = b
        result[b] = a
    return result

def check_case(points, pairs, base, short_common):
    d = mate_map(pairs)
    z = mate_map(base)
    shared = set(tuple(sorted(p)) for p in pairs) & set(base)
    inactive = set(v for pair in shared - short_common for v in pair)
    active = set(points) - inactive
    # 一つ目: 活動点でない点では二つの相手が一致し、その相手も活動点でない。
    for v in points:
        if v not in active:
            assert z[v] == d[v] and d[v] not in active
    # 二つ目: 共通対は昇順で、D の対かつ D0 の対である。
    common = sorted((v, d[v]) for v in points if v not in active and v < d[v])
    for e, f in common:
        assert e < f and tuple(sorted((e, f))) in set(tuple(sorted(p)) for p in pairs)
        assert (e, f) in set(base)
    # 三つ目: 閉路の点を最小元から一周期ずつ連結し、共通対の端点を書き足すと各点をちょうど一度ずつ含む。
    word = []
    unseen = set(active)
    while unseen:
        start = min(unseen)
        c = [start]
        while True:
            c.append(d[c[-1]])
            if z[c[-1]] == start:
                break
            c.append(z[c[-1]])
        word.extend(c)
        unseen.difference_update(c)
    for e, f in common:
        word.extend((e, f))
    assert sorted(word) == sorted(points) and len(word) == len(set(word))
    return len(common)

cases = 0
common_pairs = 0
for n in range(1, 5):
    points = tuple(range(2*n))
    base = tuple((2*i, 2*i+1) for i in range(n))
    for pairs in matchings(points):
        common = sorted(set(tuple(sorted(p)) for p in pairs) & set(base))
        for size in range(len(common)+1):
            for chosen in combinations(common, size):
                common_pairs += check_case(points, pairs, base, set(chosen))
                cases += 1
print('RESULT: PASS; cases =', cases, '; common pairs =', common_pairs)
