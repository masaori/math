# SageMath Check: 平面単純閉路のトーラス射影

**対象ラベル**: `claim_plane_simple_cycle_projection_closed_nonbacktracking`, `claim_projected_plane_cycle_lift_translation`

始点 $(0,0)$ の頂点単純な閉単位格子路（長さ $10$ 以下）を全列挙し、$L=1,2,3$ の各トーラスへの
射影について、辺番号が $E_L$ に入ること、始点・終点写像が頂点射影と一致すること、
巡回の全ての隣接対で接続していること、反転が現れないこと（閉じた非後退辺列であること）を
`ZZ` で全数検査する。さらに、射影を平面へ持ち上げた各点が元の平面閉路の一定の平行移動に一致し、
終点が始点へ戻り、横・縦の整数巻き付き数がともに零であることを検査する。
加えて、頂点単純性も閉じていることも仮定せず、$L=1,2,3,4$ と始点 $X\in\{-4,\ldots,4\}^2$ と四つの単位歩の全ての組で、
一歩の射影の始点・終点が頂点射影 $\operatorname{vt}$ と一致すること、方向番号が単位歩の番号 $d$ と一致すること、
$\operatorname{vt}(x+La,y+Lb)=\operatorname{vt}(x,y)$（$a,b\in\{-2,\ldots,2\}$）を検査する
（`def_plane_unit_path_torus_projection` の $\operatorname{vt}$ の周期性を含む）。

- 実行: `sage sagemath/check/plane-cycle-torus-projection/check.sage`
- 状態: PASS。頂点単純な閉単位格子路 144 本、$L=1,2,3$ の射影の歩 3,216 件、持ち上げ点 3,648 件を全列挙し、始点を固定しない一歩の射影の端点・方向の等式と $\operatorname{vt}$ の周期性を 9,396 件検査した。
- 計算: 有限列挙、整数の剰余・場合分け・比較だけ。浮動小数点は使わない。
