# 自動ループ 状態台帳

[auto-loop-runbook.md](auto-loop-runbook.md) が毎 tick 読み書きする。**この台帳が進捗の正本**である。

- 1 tick = 既存出力のレビューと修正 → セクションを 1 つだけ前進 → 検証 → push → 停止

## 現在地

行列式の乗法性とスカラー倍を支える道具の五節、完全マッチングと対合の対応・符号の独立性・Pfaffian の平方展開・不動点項の消去・不変部分集合上の反転・反転と反復の対応・軌道の台と長さの保存・台の不変性・始点変更による台の一致・奇数軌道の最小元による選択不変性・選んだ軌道の反転による対合・その非自明性・反転の符号保存・反対称成分の積の符号反転・奇数軌道を持つ置換の符号付き和の相殺・交互の二色付けからの完全マッチングの構成の十六節、端末行列の行列式一致への根拠の接続、および対角相似とスカラー倍による行列式の保存が完了（内訳は MEMORY）。有限写像の反復の加法則、有限置換の反復の単射性と正の最小周期と最小周期未満の反復回数の一意性、軌道の巡回表示と長さの一致、偶数軌道の最小元を起点とする二色付け、ゲージ重みの非零性も四層で完了。

ブロックを保つ置換の符号の積と、境界鎖の頂点別釣り合いから二辺への向き付き係数の条件付き伝播は四層で完了した。

終点と方向による向き付き辺の全単射、単位格子歩の射影辺の端点等式、頂点単純な閉単位格子路の射影の非後退性は四層で完了した。トーラスの巻き付き二次符号も Lean 具体版で定義した。

**代数的固有値・臨界指数の章と一般論の検査の残り**（この順に進める。tick は先頭の 1 件だけを実行する。runbook「表を分けて並行して進める」）。

| 章 | セクション | 状態 | 備考 |
|---|---|---|---|
| 道具（Lean の検査） | 【一般論】広げた接頭辞で検査を初めて打ち、台帳を置き、検証コマンドへ加える | 未着手 | 2026-12-05 の人の指示（runbook「Lean の点検で見つかった直し」の「一般論」）。`lean/general-theory-extra-prefixes.txt` を作り、`AlgEquiv`・`AlgHom`・`Algebra.adjoin`・`Subalgebra`・`LinearEquiv`・`LinearMap`・`MultilinearMap`・`PiTensorProduct` を一行ずつ書く（検査の道具はこの一覧を共通の一覧に足して読む）。`lake build` の後に `bash ../scripts/lean-concrete-general-theory/check.sh lean` を打ち、使用があれば `bash ../scripts/lean-concrete-general-theory/write-ledger.sh lean` で `lean/concrete-general-theory-ledger.txt` を置く（初めて置くときだけ使ってよい）。runbook の検証コマンドの繋がりの行の次に `bash ../scripts/lean-concrete-general-theory/check.sh lean` を足す。台帳の行を章で割り、各章を受け持つ表の、その章の【繋がり】の行の後へ【一般論】の行を足す。Lean は変えないので、この回は一対一・分離・繋がりの台帳を変えない。 |
| 固有値の代数性（Lean の検査） | 【繋がり】マッチングを対の族で述べる 4 行を繋ぐ | 未着手 | 対の族 `alternatingNeighborPairs`、その完全マッチング性 `alternatingNeighbor_matchings`、第一・第二の対の族の復元 `matchingPair_first_pairs_recovered`・`matchingPair_second_pairs_recovered`。本文はマッチングを対の族として述べ、下流の具体版はマッチングを不動点の無い対合で持つ。下流の具体版を本文どおり対の族の形に直して届かせる（2026-12-04 に上の行から割った）。 |
| 固有値の代数性（Lean の検査） | 【繋がり】代数的固有値の章の、起点に届かない宣言を直す | 未着手 | 残りは 58 行（上の行の 4 行を含む。2026-12-05 21:50 の数え）。Fisher 零点の章の 50 行は表「Kac--Ward の章の幾何の側と Fisher 零点の章の残り」の末尾へ移した（2026-12-05）。宣言の一部だけが届くモジュールと、一つも届かないモジュールの両方を扱う。直し方は runbook「Lean の点検で見つかった直し」の「繋がり」。どの主定理の閉包にも入らない本文のブロックの具体版なら、ブロックを参照用ノートへ移して採らなかった理由を書き、Lean を `lean/archive/` へ退避する。 |
| 臨界指数を零点列で書く | 先頭距離の列の可算な命題 | 保留 | $L=2,\dots,8$ の七点では定義多項式の次数も実対数へ脱出した読みも一般則・収束先を一意に定めない。命題候補が立つまで本文へ項目を追加しない。 |

**熱力学極限・道具の章と Kac--Ward の章の代数の側の残り**（上から順に進める。runbook「表を分けて並行して進める」）。

| 章 | セクション | 状態 | 備考 |
|---|---|---|---|
| 熱力学極限・道具（Lean の検査） | 【繋がり】起点を広げた後に、宣言の一部だけが起点に届くモジュールの、届かない宣言を直す（熱力学極限・道具の章） | 未着手 | Kac--Ward の章の行は下の表へ、代数的固有値・Fisher 零点の章の行は別の表へ移した（2026-12-05）。上の行で書き直した台帳で進める。直し方は runbook「Lean の点検で見つかった直し」の「繋がり」。熱力学極限の五類の扱い（2026-12-04 の決定。起点を広げた後も届かないものに適用する）: (i) 周期境界の有限系の密度の非負・上界と、それだけが引く「正の有理点での値は 1 以上」「全てが正の配位」「値の上界」は、開境界の側の証明の「同じ論法」をやめ、再利用している準備の段を独立の主張として立てて両側から引く。周期境界の非負・上界そのものがそれでも届かなければ、参照用ノートへ移して Lean を `lean/archive/` へ退避する。(ii) $q\ge1$ の側の半分（`_of_one_le`）は、本文の主張を到達点と主定理が使う $q\le1$ の側へ割り、$q\ge1$ の側を参照用ノートへ移して Lean を退避する（どの主定理も $q\le1$ だけを述べる）。(iii) 定義に添えた等式（共通分母の証人の一意性、順序の標準形での判定、各素数での値）と、線型順序の反射律・反対称律は、本文を使う性質（推移律・全順序性）だけにし、残りを参照用ノートへ移して Lean を消すか退避する（docs/context「不要な構造を持ち込まない」）。(iv) 開境界正方形の自由エネルギー密度の定義・特徴づけ・周期境界の密度との一致と、(v) 対数形の貼り合わせ不等式は、参照用ノートへ移して Lean を退避する。道具の章の残り 3 行（誘導部分グラフ `FiniteInducedSubgraph` と、その辺データ版と一致の補題）は、木の葉の帰納法の主張（`claim_tree_induce_remove_leaf` ほか）の具体版が mathlib の `SimpleGraph.induce`・`IsTree` で述べられているので、本文の定義（辺データ版の誘導部分グラフと木）で述べ直して届かせる（2026-12-04）。起点を広げた後（2026-12-04）、宣言の一部だけが届くモジュールの届かない宣言は 214 行（Kac--Ward 125、熱力学極限 32、代数的固有値 30、Fisher 零点 24、臨界指数 1、脱出 1、道具 1）だった。臨界指数と脱出の 2 行は 2026-12-05 に済んだ。自由エントロピー・分配多項式・転送行列・臨界指数・脱出の残りは 0 行（転送行列は 2026-12-04、臨界指数と脱出は 2026-12-05 に済んだ）。一回に一つの章のディレクトリをまとめて直す。 |
| 熱力学極限・道具（Lean の検査） | 【繋がり】起点を広げた後も宣言が一つも届かないモジュールを直す（熱力学極限・道具の章） | 未着手 | Kac--Ward の章の 57 個・156 行は下の表へ、代数的固有値・Fisher 零点の章は別の表へ移した（2026-12-05）。 2026-12-04 の決定: 起点を広げる前は 199 モジュール・736 行で、その大半は、到達点の四つが引かない章（転送行列・固有値の代数性・Fisher 零点・零点の詰め寄り・臨界指数）の Lean である。README の章立てはこれらの章を論文の一部とし、各章の主定理を「主定理だけを順に読めば論文全体の主張が追える」ように選んでいるので、検査から外さず、退避もせず、起点を本文の全ての主定理へ広げた（先頭の行）。広げた後（2026-12-04）も一つも届かないモジュールは 94 個・254 行（Kac--Ward 57 個・156 行、熱力学極限 6 個・35 行、代数的固有値 17 個・28 行、Fisher 零点 10 個・26 行、臨界指数 3 個・7 行、道具 1 個・2 行）だった。臨界指数の 3 個・7 行は 2026-12-05 に参照用ノートへの退避で済んだ。熱力学極限のうち、有理円板内の格子点数あたりの Fisher 零点数とその上極限・下極限の 2 個・22 行も、同日に参照用ノートへの退避で済んだ（零点密度の章の主定理は個数の挟み込みを自然数の不等式のまま述べ、格子点数で割った有理数とその上極限・下極限を使わない）。本文のブロックの具体版なら、そのブロックを引く本文の側の具体版の証明を本文の経路どおりに繋ぐ。どの主定理の閉包にも入らない本文のブロックの具体版なら、ブロックを参照用ノートへ移して採らなかった理由を書き、Lean を `lean/archive/` へ退避する。一回に一つの章のディレクトリをまとめる。 |
| トーラス上の Kac--Ward 行列式・有限 Fourier 分解（Lean の検査） | 【繋がり】Kac--Ward の章の代数の側（行列式・Fourier・分散因子・符号付き偶部分グラフ・マッチング項）の、起点に届かない宣言を直す | 未着手 | 2026-12-05 に Kac--Ward の章の幾何の側の表から移した。対象はモジュール TaggedMatchingTermDegree・TaggedMatchingEvenComplement・TaggedDifferenceTwoStepOrbit・TaggedDifferenceOrbitSeparation・SignedEvenSubgraphDualityTrivialSign・SignedEvenSubgraphDualityNontrivialSign・SignedEvenSubgraphDualityFixedPointSign・SignedEvenSubgraphRationalSign・FormalSquareRootExistence・FormalSquareRootUniqueness・DispersionCriticalNonzero・DispersionCriticalProductNonzero・DispersionDualityCleared・DispersionAlgebraicOnsagerForm・TwistedModePowerSum・TwistedModeRatioRoot・TwistedFourierLeftInverse・TwistSignNonzero・UntwistedModeZeroCondition・ModeSmallMatrixRemainingTerms・ModeSmallMatrixFourCycles・RootOfUnityInverseRealClosedConjugate・DiagonalGaugeInverse・ArfFourierSignProjection・ReferenceMatchingConstantTerm・DeterminantTermNonzero・DeterminantConstantTerm・TransitionEntries・TorusQuadraticSignPolarization・VertexLocalPairingProduct・MovedOrbitWeightPhaseTwist（`Ising2DLambda/KacWard/` の具体版と、同名の `*FromNecSuf.lean` と `Ising2DLambda/NecSuf/KacWard/` の必要十分版）で、繋がりの台帳の約 58 行（宣言の一部だけが届くものと一つも届かないものの両方）。直し方は runbook「Lean の点検で見つかった直し」の「繋がり」。上の二行の後に進める。一回に同じ主題のモジュール（行列式と遷移行列、Fourier と分散因子、符号付き偶部分グラフの双対、マッチング項）をまとめる。 |

**Kac--Ward の章の幾何の側と Fisher 零点の章の残り**（上から順に進める。runbook「表を分けて並行して進める」）。

| 章 | セクション | 状態 | 備考 |
|---|---|---|---|
| トーラス上の Kac--Ward 行列式（Lean の検査） | 【繋がり】宣言の一部だけが起点に届く Kac--Ward のモジュールの、届かない宣言を直す | 未着手 | 2026-12-04 の数えで 125 行。直し方は runbook「Lean の点検で見つかった直し」の「繋がり」。届かない宣言が本文のブロックの具体版なら、そのブロックを引く本文の側の具体版の証明を本文の経路どおりにそれへ依存させる。どの主定理の閉包にも入らないなら、ブロックを参照用ノートへ移して採らなかった理由を書き、Lean を `lean/archive/` へ退避する。届かない宣言の多いファイル（2026-12-05 の検査の書き出しで数え直した。`ReversedParallelStaircaseTurning` 10、`Turn` 5、`PeriodicPlaneLiftParallelIncrease` 4）から、一回に同じ主題のファイルをまとめて直す。それまでの一覧の `PermutationSignOrbitProduct`・`MovedOrbitPartition`・`SmoothedSplitEdgeSequences`・`DualCellComponent` は、宣言が一つも届かないモジュールで、下の行に属する。62 モジュール・125 行。2026-12-05 に一側閉包の非後退性と射影の 20 行を直した。同日に、標準双対高さの 4 行（閉歩道の版の縦方向の内部一歩の同値の証明が、条件付きの主張の「高さが変わる条件」を引くようにし、辺長一の切断線一歩を参照用ノートへ移した）と、境界鎖と係数が一致する閉歩道の巻き付き零の 1 行（参照用ノートへ移した）を直した。`StandardDualHeight` に残る 2 行は、切断線を越える一歩の条件付きの主張の「高さが変わる条件」で、閉歩道の版の同値を条件付きの同値から出すと閉歩道の版の等式がどこからも引かれなくなる（下流は同値だけを引く）。表「熱力学極限・道具の章と Kac--Ward の章の代数の側の残り」の末尾の行が挙げる代数の側の 31 モジュールは、この行では扱わない（2026-12-05）。 |
| トーラス上の Kac--Ward 行列式（Lean の検査） | 【繋がり】宣言が一つも起点に届かない Kac--Ward のモジュールを直す | 進行中 | 2026-12-04 の数えで 57 個・156 行。2026-12-05 に置換の軌道と符号の 5 モジュール（43 行）を退避し、同日に三周期の補題 `OneSidedThreePeriodTurningFromWalk`（1 行）を、双対セル成分 `DualCellComponent`・閉歩道の回転位相の符号 `ClosedWalkRotationNumberSign`・交差の無い符号の反例 `CrossingFreeSignCounterexample` の 3 モジュール（10 行）を退避して、残り 48 個・102 行（多い順に `SmoothedSplitEdgeSequences` 9、`FirstHitConnectingStaircase`・`TaggedMatchingTermDegree`・`TransverseTranslatedPeriodicPlaneLift` 各 5）。扱いは上の行と同じ。一回に同じ主題のモジュール（平滑化と接触、一側閉包と平面持ち上げ、階段と回転、セルと双対高さ）をまとめる。代数の側の 31 モジュール（`TaggedMatchingTermDegree` ほか、表「熱力学極限・道具の章と Kac--Ward の章の代数の側の残り」の末尾の行が挙げる）は、この行では扱わない（2026-12-05）。 |
| Fisher 零点と双対性（Lean の検査） | 【繋がり】Fisher 零点の章の、起点に届かない宣言を直す | 未着手 | 2026-12-05 に表「代数的固有値・臨界指数の章と一般論の検査の残り」から移した。37 行（`Ising2DLambda.FisherZero.*`）。上の二行の後に進める。定義「臨界点」の文は、正錐への所属と、自己双対方程式の根で正錐に属するものの一意性を主張として述べているので、主張を定義の文から外す。直し方は runbook「Lean の点検で見つかった直し」の「繋がり」。どの主定理の閉包にも入らない本文のブロックの具体版なら、ブロックを参照用ノートへ移して採らなかった理由を書き、Lean を `lean/archive/` へ退避する。一回に同じ主題のモジュールをまとめる。 |

**セクションを割り直したら、この表を書き換える。** 番号は振らない（内容の分かる名前で書く）。

固定原始特徴の多項式探索とそれに続く有限データへの当てはめは 2026-09-20 に終了し、2026-10-03 の研究管理が平方恒等式の経路を Pfaffian 経路へ切り替えた（「現在地」の先頭と runbook「Kac--Ward 平方恒等式の経路」）。有限データへの当てはめは再開しない。
