# 対象ラベル: claim_selected_odd_orbit_reversal_involution
# 置換の単射性による不動性の同値
from pathlib import Path
load(str(Path(__file__).with_name("construction.sage")))

count = 0
truth_values = set()
for row, i in sor_point_cases(True):
    sigma, tau = row["sigma"], row["tau"]
    left = row["inverse"][i] == i
    right = sigma[row["inverse"][i]] == sigma[i]
    assert left == right
    count += 1
    truth_values.add(bool(left))
assert count > 0
assert truth_values == {False, True}
print("inside_injectivity:", count, "exact checks; PASS")
