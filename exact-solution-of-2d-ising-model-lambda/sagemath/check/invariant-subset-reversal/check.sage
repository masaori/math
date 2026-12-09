# 対象ラベル: def_invariant_subset_reversal, claim_invariant_subset_reversal
# 行ごとの検算をまとめて回す。再利用する構成は construction.sage にあり、下流はそちらだけを読む。
from pathlib import Path
load("sagemath/check/invariant-subset-reversal/construction.sage")
assert len(isr_cases) == 5913
_row_checks = sorted(Path("sagemath/check/invariant-subset-reversal").resolve().glob("check_*.sage"))
assert _row_checks
for _row_check in _row_checks:
    __file__ = str(_row_check)
    load(__file__)
print("RESULT: PASS invariant-subset-reversal (" + str(len(_row_checks)) + " row checks)")
