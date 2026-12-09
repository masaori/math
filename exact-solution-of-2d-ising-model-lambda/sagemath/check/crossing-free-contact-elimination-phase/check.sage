"""横断のない閉歩道の接触点分割による位相の帰納法を厳密検算する。"""

# 観測の出力と assertion。再利用する構成は construction.sage にあり、下流はそちらだけを読む。
load("sagemath/check/crossing-free-contact-elimination-phase/construction.sage")

# 構成側でも回している文をここでもう一度回すので、累算器を初期化し直す。
checked = 0
for walk in edge_simple_walks:
    if crossing_count(walk) != 0:
        continue
    family = eliminate_contacts(walk)
    assert all(contact_pair_count(member) == 0 and crossing_count(member) == 0
               for member in family)
    checked += 1

assert checked > 0

print("PASS: crossing-free contact elimination", checked)
