# 自動ループ 状態台帳

[auto-loop-runbook.md](auto-loop-runbook.md) が毎 tick 読み書きする。**この台帳が進捗の正本**である。

- 1 tick = 既存出力のレビューと修正 → セクションを 1 つだけ前進 → 検証 → push → 停止

## 現在地

行列式の乗法性とスカラー倍を支える道具の五節、完全マッチングと対合の対応・符号の独立性・Pfaffian の平方展開・不動点項の消去・不変部分集合上の反転・反転と反復の対応・軌道の台と長さの保存・台の不変性・始点変更による台の一致・奇数軌道の最小元による選択不変性・選んだ軌道の反転による対合・その非自明性・反転の符号保存・反対称成分の積の符号反転・奇数軌道を持つ置換の符号付き和の相殺・交互の二色付けからの完全マッチングの構成の十六節、端末行列の行列式一致への根拠の接続、および対角相似とスカラー倍による行列式の保存が完了（内訳は MEMORY）。有限写像の反復の加法則、有限置換の反復の単射性と正の最小周期と最小周期未満の反復回数の一意性、軌道の巡回表示と長さの一致、偶数軌道の最小元を起点とする二色付け、ゲージ重みの非零性も四層で完了。

ブロックを保つ置換の符号の積と、境界鎖の頂点別釣り合いから二辺への向き付き係数の条件付き伝播は四層で完了した。

終点と方向による向き付き辺の全単射、単位格子歩の射影辺の端点等式、頂点単純な閉単位格子路の射影の非後退性は四層で完了した。トーラスの巻き付き二次符号も Lean 具体版で定義した。

**代数的固有値の章の作用・固有空間・軌道置換の側の残り**（上から順に進める。tick は先頭の未完の 1 行だけを実行する。runbook「表を分けて並行して進める」）。

| 章 | セクション | 状態 | 備考 |
|---|---|---|---|
| 固有値の代数性（Lean の検査） | 【繋がり】代数的固有値の章の、主定理の閉包に入る主張の届かない宣言: `orbitPreserving_one`・`orbitPermSign_eq_one_or_neg_one`・`determinant`・`perfectMatchingSign_empty`・`IsQbarEigenvector`・`IsQbarEigenvalue`・`qbarVectorAdd`・`qbarZeroVector`・`qbarActionIterate`・`qbarAction_pow` | 未着手 | 台帳の 10 行（2026-12-07 の数え）。本文の主張「シフトは軌道を保つ」（`claim_shift_orbit_preserving`）は、軌道の全単射・軌道置換の合成・シフトの制限の符号と因子・軌道ごとの二項の和の五つの主張が `ref` で引き、どれも主定理の閉包に入るので、参照用ノートへ移さない（`\blkref` だけでなく `ref` も数えて 2026-12-07 に確かめた）。軌道への制限の全単射は、それを引く構成へ接続済み。この行のブロックは全て主定理の閉包に入る（定義「代数的固有値」`def_qbar_eigenvalue` を除く）。届かない宣言は、そのブロックを引く側の具体版の証明を本文の経路どおりにそれへ依存させる。欄 `lean:` に無い補助（`orbitPreserving_one`・`qbarActionIterate`・`qbarAction_pow`）は、使われていなければ消す。`def_qbar_eigenvalue` はどの主定理の閉包にも入らない。本文で引く証明が無ければ参照用ノートへ移し、`IsQbarEigenvalue` を `lean/archive/` へ退避する。受け持つモジュールは `OrbitBijectionIdOrShift`・シフトの軌道の保存・`OrbitPermutationSignValues`・`Determinant`・`PerfectMatchingSign`・`QbarEigenspace`・`QbarActionLinear`・`QbarActionPow` である。退避・削除に伴う `lean/Ising2DLambda.lean` の import と `lean/scripts/check-no-sorry.sh` の一覧の直しは、この行の作業が行ってよい（どの表も同じ扱い。衝突したら相手の行を残す）。直し方は runbook「Lean の点検で見つかった直し」の「繋がり」（具体版・同名の `*FromNecSuf.lean`・`NecSuf/` の必要十分版を合わせて扱う）。一回にこの行のモジュールを全て直してから検証を一度だけ回し、push する。打ち切られたら、次の回は残った成果を拾い、この行を元の二行に割り直す。 |
| 臨界指数を零点列で書く | 先頭距離の列の可算な命題 | 保留 | $L=2,\dots,8$ の七点では定義多項式の次数も実対数へ脱出した読みも一般則・収束先を一意に定めない。命題候補が立つまで本文へ項目を追加しない。 |

**Fisher 零点・自由エントロピー・熱力学極限・臨界指数の章と、分配多項式の値と代数的数の一般論の残り**（上から順に進める。runbook「表を分けて並行して進める」）。

| 章 | セクション | 状態 | 備考 |
|---|---|---|---|
| トーラス上の Kac--Ward 行列式（Lean の検査） | 【繋がり】Kac--Ward の章の局所対合の選択: `VertexLocalPairingProduct` 1 | 未着手 | 台帳の 1 行（`vertexLocalPairingChoices_card`）。主張「頂点ごとの局所対合の選択の個数」は集合 C(P) の定義と個数の等式の二つを一つのブロックに持ち、docs/context の「1 ブロック 1 主張」に反する（本文の欠け）。**集合 C(P) を定義のブロックに分け、「局所対合の符号付き和」の主張の引用をその定義へ向け直し、個数の等式は引く証明が無いので参照用ノートへ移して `vertexLocalPairingChoices_card` を退避すると決めた（2026-12-07 の研究管理）。** SageMath の対象ラベルと一対一の対応も合わせて割る。直し方は runbook「Lean の点検で見つかった直し」の「繋がり」と「一対一」。 |
| 自由エントロピー・Fisher 零点・熱力学極限・Kac--Ward（Lean の検査） | 【一般論】分配多項式の有理点での値を環準同型の代入で書く: 自由エントロピーの章 `Basic` 1・`AtOne` 2・`ValuePositive` 2、Fisher 零点の章 `FreeEntropyDualRelation`・`Algebraicity`・`PositiveRationalNotFisherZero` ほか 7、熱力学極限の章 `PeriodicOpenComparisonLog` 1・`PeriodicOpenComparisonInequalityRational` 2、Kac--Ward の章 `PartitionLogOrderTransfer` 3・`HighTemperatureDualBounds` 1 | 未着手 | 台帳 `lean/concrete-general-theory-ledger.txt` の 19 行（2026-12-07 の数え）。原因は一つで、自由エントロピーの章の定義 `freeEntropy`（`FreeEntropy/Basic.lean`）と各章の有理点での値が `Polynomial.aeval`（型が代数の準同型）で書かれていること。本文の定義どおり「係数環 ℤ から ℚ への環準同型による評価」`Polynomial.eval₂ (Int.castRingHom ℚ) q` へ `freeEntropy` を書き直し、引く側の全ての章の具体版を同じ回に揃える（自由エントロピーの章のファイルも、この行の作業が書いてよい。2026-12-07 に受け持ちを移した）。一行に揃えたのは、定義を書き直す側と引く側が別の表にあると、どちらも相手を待って進まなかったため。直し方は runbook「Lean の点検で見つかった直し」の「一般論」。一回にこの行のモジュールを全て直してから検証を一度だけ回し、push する。打ち切られたら、自由エントロピーの章と引く側の二行に割り直す。 |
| 固有値の代数性・Fisher 零点・臨界指数（Lean の検査） | 【一般論】代数的数が零でない有理係数多項式の根であること: `AlgebraicNumbersEnumeration` 2・`SubfieldCoefficientPolynomials` 1・`RealAlgebraicRationalBounds` 2 | 未着手 | 台帳の 5 行（2026-12-07 の数え）。三か所とも `Algebra.IsAlgebraic`・`Polynomial.rootSet`（`aeval` で述べる）から根を取る。**決めた直し方（2026-12-07 の研究管理）**: 本文の定義「代数的数の全体」（`def_algebraic_numbers`）の第三条件「各元を根に持つ零でない有理係数多項式が存在する」の具体版を、定義のモジュールに一つの補題として `Polynomial.eval₂ (algebraMap ℚ Qbar)` の形で置き、三か所はその補題を引く。根の集合は `rootSet` ではなく、本文どおり評価が零になる元の集合として書く。その補題の証明が代数閉包の構成（mathlib）から第三条件を取り出す部分だけは、本文が「既知」として固定する体の性質なので一般論の検査に掛かりうる。掛かるなら、`declared-general-theory.txt` で接頭辞を丸ごと許すことはしない（ほかの使用も通ってしまう）。代わりに、リポジトリ直下の `scripts/lean-concrete-general-theory/` に宣言の名前の単位で許す欄を足し（任意の三列目。無い行は今までどおり）、本文の定義の文に「代数閉包の存在と一意性は定義せずに用いる」と書き、その補題一つだけを許す。`AlgebraicNumbersEnumeration` のファイルも、この行の作業が書いてよい（2026-12-07 に受け持ちを移した）。直し方は runbook「Lean の点検で見つかった直し」の「一般論」。 |
| 熱力学極限（本文の書き方） | 「有理係数の対数順序群の順序の推移律と比較可能性」を二つのブロックに分ける | 未着手 | 一つのブロックに推移律と比較可能性の二つの主張があり、docs/context の「1 ブロック 1 主張」に反する。推移律と比較可能性を別のブロックにし、引く側の `\blkref` を使う方へ向け直し、欄 `lean:`・SageMath の対象ラベル・一対一の対応を合わせて割る。点検の四つの台帳を増やさない。上の点検の行が進める間は後ろに置く。 |

**Kac--Ward の章の幾何の側と、代数的固有値の章の引かれない主張の退避の残り**（上から順に進める。runbook「表を分けて並行して進める」）。

| 章 | セクション | 状態 | 備考 |
|---|---|---|---|
| 固有値の代数性（Lean の検査） | 【繋がり】代数的固有値の章の、どの主定理の閉包にも入らない主張の退避: 「空集合の Pfaffian と行列式」・「1 乗して 1 になる代数的数は 1 だけ」・「軌道ごとの和は冪の因子」・「冪和の畳み込み」（`claim_power_sum_telescope`）・「冪の差の因数分解」・「幾何和の畳み込み」（`claim_qbar_geometric_telescope`）・「1 の冪根の幾何和は零」（`claim_root_of_unity_geometric_sum_zero`） | 未着手 | 台帳の約 19 行（`emptyPfaffianDeterminant`・`instUniquePerfectMatchingEmpty`・`firstRootOfUnitySet`・`orbitCard_dvd_L`・`orbitSum_mul_geom_eq_pow_L`・`powerSumTelescope`・`one_add_negUnitSecond`・`add_negUnitSecond_mul_eq_zero`・`negUnitSecond`・`negUnitSecond_def`・`coeff_constSecond_succ`・`coeff_constSecond_zero`・`constSecond_constPoly_zero`・`qbarPowerDifferenceFactorization`・`qbarPowDiffSum`・`qbarGeometricTelescope`・`qbarGeomSum`・`rootOfUnityGeometricSumZero`）。七つの主張は、到達点と全ての主定理（`standing: "mainTheorem"`）から `ref` と `\blkref` をたどった閉包の外にあり、閉包の中のどの証明からも引かれない（2026-12-07 に数えた。引くのは七つ同士だけ）。runbook「繋がり」の直し方どおり、七つを参照用ノートへ移し、Lean（具体版・導出・必要十分版）を `lean/archive/` へ、SageMath を `sagemath/archive/` へ退避する。runbook「本文を変えてよいとき」の末尾のとおり、これは禁じられた本文の変更に当たらない。欄 `lean:` に無い補助（二次多項式の `negUnitSecond` ほか、`qbarPowDiffSum`・`qbarGeomSum`・`instUniquePerfectMatchingEmpty`）は、退避する宣言だけが使うなら一緒に退避する。ほかの宣言が使っていたら残して回の記録に書く。受け持つモジュールは `EmptyPfaffianDeterminant`・`FirstRootOfUnitySet`・`OrbitSumDividesPowL`・`PowerSumTelescope`・`SecondPolynomial`・`QbarPowerDifferenceFactorization`・`QbarPolyPowerDifferenceFactorization`・`QbarGeometricTelescope`・`RootOfUnityGeometricSumZero` と、`PerfectMatching` の空集合の一意性の宣言である（表「代数的固有値の章の作用・固有空間・軌道置換の側の残り」のモジュールに触れない）。直し方は runbook「Lean の点検で見つかった直し」の「繋がり」（具体版・同名の `*FromNecSuf.lean`・`NecSuf/` の必要十分版を合わせて扱う）。一回にこの行のモジュールを全て直してから検証を一度だけ回し、push する。打ち切られたら、次の回は残った成果を拾い、この行を元の二行に割り直す。 |
| トーラス上の Kac--Ward 行列式（Lean の検査） | 【繋がり】Kac--Ward の章の反転した平行階段: `ReversedParallelStaircaseTurning` 9 | 未着手 | 台帳の 9 行（2026-12-07 の数え）。本文の負の平行階段の証明は、主張「反転した平行階段の回転は零」（`claim_reversed_parallel_staircase_turning_zero`）を引き、その証明の表の照合と継ぎ目の打ち消しを使う。**本文は変えず、負の平行階段の具体版を、この主張の欄 `lean:` の宣言（`reversedParallelStaircaseStep_eq`・`reversedParallelStaircaseStep_turn_spec`・`reversedParallelStaircase_turnValue_sum_eq`・`reversedParallelStaircase_turning_zero`）を引く形に直すと決めた（2026-12-07 の研究管理）。** 本文が引くブロックの Lean を、Lean の証明が使う形にするのは runbook「一対一」の「Lean を論文の経路に直す」に当たる。欄 `lean:` に無い補助 5 宣言は、繋いだ後も使われなければ消す。直し方は runbook「Lean の点検で見つかった直し」の「繋がり」（具体版・同名の `*FromNecSuf.lean`・`NecSuf/` の必要十分版を合わせて扱う）。一回にこの行のモジュールを全て直してから検証を一度だけ回し、push する。打ち切られたら、次の回は残った成果を拾い、この行を元の二行に割り直す。 |

**セクションを割り直したら、この表を書き換える。** 番号は振らない（内容の分かる名前で書く）。

固定原始特徴の多項式探索とそれに続く有限データへの当てはめは 2026-09-20 に終了し、2026-10-03 の研究管理が平方恒等式の経路を Pfaffian 経路へ切り替えた（「現在地」の先頭と runbook「Kac--Ward 平方恒等式の経路」）。有限データへの当てはめは再開しない。
