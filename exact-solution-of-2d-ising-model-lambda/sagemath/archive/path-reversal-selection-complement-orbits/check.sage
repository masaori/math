"""経路反転軌道と選択補集合軌道を厳密検査する。

対象: claim_path_reversal_selection_complement_orbits。

一辺 L=2 の全ファイバーと四つのスピン構造について、経路反転と選択補集合が
同じ符号の集合を一元または二元の互いに素な軌道へ分けることを検査する。
浮動小数点は使わない。
"""

# 観測の出力と assertion。再利用する構成は construction.sage にあり、下流はそちらだけを読む。
load("sagemath/archive/path-reversal-selection-complement-orbits/construction.sage")

# 構成側でも回している文をここでもう一度回すので、累算器を初期化し直す。
permutation_checks = 0
selection_checks = 0
for (doubled, single), fiber in all_fibers.items():
    selectors = {
        selected for selected in selection_subsets
        if selected.issubset(single)
        and is_even_selection_subset(doubled.union(selected))
    }
    for a in (0, 1):
        for b in (0, 1):
            for sign in (K8(1), K8(-1)):
                signed_permutations = {
                    permutation_key(phi): phi for phi in fiber
                    if phase_contribution(phi, a, b) == sign
                }
                permutation_orbits = involution_orbits(
                    signed_permutations,
                    lambda key: permutation_key(path_reversal(signed_permutations[key])),
                )
                assert all(
                    phase_contribution(signed_permutations[key], a, b) == sign
                    for orbit in permutation_orbits for key in orbit
                )
                permutation_checks += len(signed_permutations)

                integer_sign = ZZ(sign)
                signed_selectors = {
                    selected for selected in selectors
                    if ZZ(-1) ** selection_exponent(a, b, doubled, single, selected) == integer_sign
                }
                selection_orbits = involution_orbits(
                    signed_selectors,
                    lambda selected: single.difference(selected),
                )
                if single:
                    assert all(len(orbit) == 2 for orbit in selection_orbits)
                assert all(
                    ZZ(-1) ** selection_exponent(a, b, doubled, single, selected) == integer_sign
                    for orbit in selection_orbits for selected in orbit
                )
                selection_checks += len(signed_selectors)

print("PASS: L=%d の符号別置換 %d 件と符号別選択 %d 件を、"
      "経路反転軌道と選択補集合軌道へ互いに素に分割"
      % (L, permutation_checks, selection_checks))
