# 横切断線の偶奇が零なら横辺の全行和は全列で偶数である

**対象ラベル**: `claim_closed_walk_horizontal_column_parity_zero`

閉歩道の最終列と切断線の偶奇を同定し、剰余類での一列先への加算、隣列での保存と自然数帰納法による全列への伝播を、辺長一・二・三の有限例で行別に検算する。

- 実行: `sage sagemath/check/closed-walk-horizontal-column-parity-zero/check.sage`
- 状態: PASS（横辺の全行和 6,486 件と、剰余類の加算の等式を厳密に検算）
- 計算: 整数の有限和と二で割った余りだけ。浮動小数点は使わない。
