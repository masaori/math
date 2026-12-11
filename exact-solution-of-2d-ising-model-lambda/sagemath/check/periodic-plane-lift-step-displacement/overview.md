# SageMath Check: 周期持ち上げの一歩は元の辺の変位である

**対象ラベル**: `claim_periodic_plane_lift_step_displacement`

例の集合は `periodic-plane-lift-period-turning` と同じものを使う（その `_prelude.sage` と `construction.sage` を読み込む）。辺長一から四、長さ一から六の全単位歩列のうち、トーラスで閉じて循環しても非後退であるものを列挙し、各格子で二つの代表始点、全ての周期内の基点と周期の外の正負の基点を使う。周期の並進は、各例で $-2m\le j\le 2m$ と $-2\le a\le 2$ の全ての組で確かめる。

| ファイル | 本文の等式 | 状態 |
|---|---|---|
| `check_base_representative.sage` | tilde P_r = P_r | PASS（132092） |
| `check_interior_successor.sage` | tilde P_(r+1) = P_(r+1), r+1<m | PASS（108760） |
| `check_boundary_index.sage` | tilde P_(r+1) = tilde P_m | PASS（23332） |
| `check_boundary_definition.sage` | tilde P_m = P_0+B | PASS（23332） |
| `check_endpoint_winding.sage` | P_0+B = P_m | PASS（23332） |
| `check_boundary_last_index.sage` | P_m = P_(r+1) | PASS（23332） |
| `check_step_index.sage` | 整数除法 h=qm+r への代入 | PASS（132092） |
| `check_step_reorder.sage` | 添字の加法の並べ替え | PASS（132092） |
| `check_step_translate.sage` | 二点への整数並進式の代入 | PASS（132092） |
| `check_step_cancel.sage` | 共通の qB の消去 | PASS（132092） |
| `check_step_successor.sage` | 後の点を一周期の点へ戻す | PASS（132092） |
| `check_step_base.sage` | 前の点を一周期の点へ戻す | PASS（132092） |
| `check_step_recurrence.sage` | 持ち上げの有限漸化式 | PASS（132092） |
| `check_step_displacement.sage` | 整数ベクトルの加法の消去 | PASS（132092） |
| `check_step_original_direction.sage` | 元辺の変位と列 D の同定 | PASS（132092） |
| `check_translate_index.sage` | j+am = (q+a)m+r | PASS（2758500） |
| `check_translate_definition.sage` | tilde P_(j+am) = P_r+(q+a)B | PASS（2758500） |
| `check_translate_distribute.sage` | P_r+(q+a)B = (P_r+qB)+aB | PASS（2758500） |
| `check_translate_back.sage` | (P_r+qB)+aB = tilde P_j+aB | PASS（2758500） |

プロジェクト直下で `sage sagemath/check/periodic-plane-lift-step-displacement/check.sage` を実行する。行別ファイルも同じ場所から単独で実行できる。

実行結果（2026-12-11、SageMath 10.9）: 行別19本が全て通過した。
