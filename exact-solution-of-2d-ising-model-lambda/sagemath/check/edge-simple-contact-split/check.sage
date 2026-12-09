"""台の辺が相異なる閉歩道を接触点で二本の短い閉歩道へ分けることを厳密検査する。"""

# 観測の出力と assertion。再利用する構成は construction.sage にあり、下流はそちらだけを読む。
load("sagemath/check/edge-simple-contact-split/construction.sage")

# 構成側でも回している文をここでもう一度回すので、累算器を初期化し直す。
checked_contacts = ZZ(0)
contact_elimination_checks = ZZ(0)
pair_descent_checks = ZZ(0)
seam_parity_checks = ZZ(0)
turning_nonzero_shift_contacts = ZZ(0)
for walk in edge_simple_walks:
    m = len(walk)
    for k in range(m):
        for l in range(k + 1, m):
            if tgt(walk[k]) != tgt(walk[l]):
                continue
            walk_a = walk[k + 1:l + 1]
            walk_b = walk[l + 1:] + walk[:k + 1]
            assert is_closed_nonbacktracking(walk_a)
            assert is_closed_nonbacktracking(walk_b)
            assert 0 < len(walk_a) < m
            assert 0 < len(walk_b) < m
            bases = set(base_edge(edge) for edge in walk)
            bases_a = set(base_edge(edge) for edge in walk_a)
            bases_b = set(base_edge(edge) for edge in walk_b)
            assert bases_a.isdisjoint(bases_b)
            assert bases_a.union(bases_b) == bases
            checked_contacts += 1
            # claim_contact_split_seam_parity: 切断線偶奇の組が保存される。
            for seam in (horizontal_seam, vertical_seam):
                sum_a = sum(seam(edge) for edge in walk_a)
                sum_b = sum(seam(edge) for edge in walk_b)
                total = sum(seam(edge) for edge in walk)
                assert sum_a + sum_b == total
                assert (sum_a + sum_b) % 2 == total % 2
                seam_parity_checks += 1
            # 循環総回転数は保存されない: ずれは claim_reconnection_turning_difference
            # の値域 {-4, 0, 4} を走り、零でない接触点が実在する。
            shift = total_turning(walk_a) + total_turning(walk_b) - total_turning(walk)
            original_pair = turn(walk[k], walk[(k + 1) % m]) + turn(walk[l], walk[(l + 1) % m])
            reconnected_pair = turn(walk[k], walk[(l + 1) % m]) + turn(walk[l], walk[(k + 1) % m])
            assert shift == reconnected_pair - original_pair
            assert shift in (-4, 0, 4)
            if shift != 0:
                turning_nonzero_shift_contacts += 1
            # claim_contact_split_pair_descent: 接触対の個数は真に減る。
            # 元の接触対集合を「両方が A = {k+1,...,l}」「両方が補集合」
            # 「混合」の三つへ分け、二本の接触対数が前二者と一致すること、
            # 混合部分に (k, l) が属して 1 以上であることを検査する。
            contact_pairs = [(a, b) for a in range(m) for b in range(a + 1, m)
                             if tgt(walk[a]) == tgt(walk[b])]
            both_a = ZZ(sum(1 for (a, b) in contact_pairs
                            if k < a <= l and k < b <= l))
            both_b = ZZ(sum(1 for (a, b) in contact_pairs
                            if not (k < a <= l) and not (k < b <= l)))
            mixed = ZZ(len(contact_pairs)) - both_a - both_b
            assert (k, l) in contact_pairs
            assert not (k < k <= l) and (k < l <= l)
            assert 1 <= mixed
            assert contact_pair_count(walk_a) == both_a
            assert contact_pair_count(walk_b) == both_b
            assert contact_pair_count(walk_a) + contact_pair_count(walk_b) \
                < contact_pair_count(walk)
            pair_descent_checks += 1
    # 旧主張「接触点分割の旧帰納法」: 接触対が残る限り最初の接触点で
    # 二分する。狭義減少により停止し、台の辺集合の分割と切断線偶奇を保つ。
    stack = [walk]
    family = []
    split_steps = ZZ(0)
    while stack:
        current = stack.pop()
        mc = len(current)
        cpairs = [(a, b) for a in range(mc) for b in range(a + 1, mc)
                  if tgt(current[a]) == tgt(current[b])]
        if not cpairs:
            family.append(current)
            continue
        a, b = cpairs[0]
        part_a = current[a + 1:b + 1]
        part_b = current[b + 1:] + current[:a + 1]
        assert is_closed_nonbacktracking(part_a)
        assert is_closed_nonbacktracking(part_b)
        assert contact_pair_count(part_a) + contact_pair_count(part_b) \
            < contact_pair_count(current)
        stack.append(part_a)
        stack.append(part_b)
        split_steps += 1
        assert split_steps <= contact_pair_count(walk)
    assert family
    assert all(contact_pair_count(part) == 0 for part in family)
    family_bases = [set(base_edge(edge) for edge in part) for part in family]
    assert all(family_bases[i].isdisjoint(family_bases[j])
               for i in range(len(family_bases)) for j in range(i + 1, len(family_bases)))
    assert set().union(*family_bases) == set(base_edge(edge) for edge in walk)
    assert (sum(horizontal_seam(edge) for part in family for edge in part) % 2
            == sum(horizontal_seam(edge) for edge in walk) % 2)
    assert (sum(vertical_seam(edge) for part in family for edge in part) % 2
            == sum(vertical_seam(edge) for edge in walk) % 2)
    contact_elimination_checks += 1

assert 0 < len(edge_simple_walks)

assert 0 < checked_contacts

assert 0 < turning_nonzero_shift_contacts

assert pair_descent_checks == checked_contacts

assert contact_elimination_checks == len(edge_simple_walks)

print("PASS: closed walks (L=%d, length <= %d): %d; base-edge-simple: %d; "
      "contact splits checked: %d; seam parity checks: %d; "
      "contacts with nonzero turning shift: %d; pair descent checks: %d; "
      "contact eliminations: %d"
      % (L, MAX_LENGTH, len(closed_walks), len(edge_simple_walks),
         checked_contacts, seam_parity_checks, turning_nonzero_shift_contacts,
         pair_descent_checks, contact_elimination_checks))
