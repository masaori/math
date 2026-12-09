from pathlib import Path

check_dir = Path(__file__).resolve().parent
check_paths = sorted(check_dir.glob("check_*.sage"))
assert len(check_paths) == 31
for check_path in check_paths:
    __file__ = str(check_path)
    load(__file__)
assert len(sop_results) == 30
# 構成が作る表の件数。
assert sop_permutation_count == 874
assert sop_ordered_permutation_count == 1746
assert len(sop_rows) == 172
assert len(sop_matrix_rows) == 516
print("RESULT: PASS (30 rows; " + str(sum(sop_results.values())) + " exact checks; 31 files)")
