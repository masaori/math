# n を添字集合の元の数に戻す
from pathlib import Path
load(str(Path(__file__).with_name("_prelude.sage")))

check_line("cardinality_substitution",
    lambda n, A, c, data: c**n*A.det(),
    lambda n, A, c, data: c**len(range(n))*A.det(),
    termwise=False)
