# 対角ゲージから得る対の重みの非零性

**対象ラベル**: `claim_gauge_pair_weight_nonzero`

| ファイル | 検証内容 | 状態 |
|---|---|---|
| `check.sage` | 四方向と二つのねじれ指示子を円分体上で全列挙し、整数冪の五因子と重みの非零性を確認する | PASS（2026-10-25、64 件） |
| `check_weight_definition.sage` | 重みの定義による等号を検算する | PASS（64 件） |
| `check_inverse_gauge_factor.sage` | 重みの式に逆向き対角成分の定義を代入した等号を検算する | PASS（64 件） |
| `check_forward_gauge_factor.sage` | 続く式に順向き対角成分の定義を代入した等号を検算する | PASS（64 件） |

有限列挙は一般の辺長に対する証明ではない。一般の非零性は本文と Lean 二版で示す。
