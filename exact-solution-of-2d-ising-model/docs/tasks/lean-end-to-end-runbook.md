# Lean の通しの証明と章立てへの組み直し Runbook

## ゴールライン

2026-10-31 の代表の指示（「Lean の構成も直して。通しで証明できていないなら意味がない」）による。次がすべて成り立てば完了である。

- **厳密解が、具体的な分配関数から閉形式まで、結合定数の正値性以外の仮定なしで Lean で証明されている。**
  判定は `lean/scripts/check-end-to-end.sh` が通ることだけで行う。主張の型はこのスクリプトが固定しており、
  Lean 側の定理 `Ising2D.onsager_exact_solution_end_to_end` がその型をそのまま持ち、`sorryAx` に依存しないことを確かめる。
  **スクリプトの主張を弱めて通してはならない。** 主張の型を変えてよいのは、人手証明の主張と食い違っていることを
  人手証明の正本（`structured-latex/content/`）で示せたときだけで、その理由を状態台帳に書く。
- 通しの証明の各段は、人手証明の対応するブロックと 1 対 1 に対応する具体版である（README「Lean は同じ主張に2つの証明を置く」）。
  新しく立てた主張には、必要十分版の要否を README の基準で判断し、要るなら置く。
- `lean/Ising2D/` のフォルダが、承認された章立て（[six-chapter-organization-proposal.md](six-chapter-organization-proposal.md)）の
  部・章の名前に対応している。旧 Typst の章番号のフォルダ（`Part000`〜`Part020`）は残っていない。
  必要十分版は `Ising2D/NecSuf/` に置く規約（`lean/README.md`）を保つ。本文から退避した経路（整数運動量の経路、
  全スピン反転行列の固有値 −1 の側）の形式化の記録は、内容の分かる名前の別フォルダへまとめる。
- `lake build`、`scripts/check-no-sorry.sh`、`scripts/check-end-to-end.sh` が通る。`lean/README.md` と `lean/docs/` の対応表が
  新しい配置と一致している。

- **2026-11-21 の代表の指示（「複素版イジング全然ダメなので、連続実行と定期実行で全て修正して」）による四つの条件。** 同じ日の点検（<https://hexcomp-artifacts.web.app/masaori/math/complex-ising-lean-audit-2026-11-21>）がどれも満たしていないと判定した。直す行は節「Lean の点検で見つかった直し」にあり、状態台帳の「次の一歩」の先頭に置いた。
  - **分離**: リポジトリ直下から `bash scripts/lean-concrete-necsuf-separation/check.sh exact-solution-of-2d-ising-model/lean` が出す四つの件数が全て 0 で、台帳 `lean/concrete-necsuf-separation-ledger.txt` が空である。
  - **繋がり**: 具体版の宣言（`Ising2D/RoutesNotAdopted/` を除く）が全て、ただ一つの最終定理の依存に入っている。判定は `lean/` で `lake build` の後に `bash scripts/connection-to-final-theorem/check.sh` を通し、台帳 `lean/unconnected-concrete-declarations-ledger.txt` が空であることで行う。
  - **未定義の記号**: 具体版の定義と主張に出る mathlib の記号は、本文に定義のブロックがあってその具体版が本文の定義どおりに定義されているか（mathlib の構成の別名にしない。一致は補題一本）、本文が「外から持ち込み、使う性質はこれだけ」と宣言したものだけである。判定は `lean/` で `lake build` の後に `bash scripts/mathlib-symbols-undefined-in-text/check.sh` を通し、台帳 `lean/mathlib-symbols-undefined-in-text-ledger.txt` が空であることで行う。許してよい記号は許可の一覧 `lean/mathlib-symbols-defined-or-declared-in-text.txt` に、それを定義か宣言する本文の定義のブロックのラベルと組にして載せる。
  - **一対一**: 本文の定義・主張・定理の全てに、対応する具体版の宣言が機械で読める形で書かれ、本文の証明が根拠として引く主張と、具体版の証明が使う対応先が一致する。判定は `lean/` で `lake build` の後に `bash scripts/text-and-concrete-one-to-one/check.sh` を通し、台帳 `lean/text-and-concrete-one-to-one-ledger.txt` が空であることで行う（対応の正本は本文のブロックの欄 `lean`（具体版の宣言の完全な名前の列。主の宣言を先頭に置く）である。欄の無いブロックは具体版の宣言を持たないとみなし、台帳の `NO_CONCRETE_DECLARATION` の行に出る。docstring の先頭の太字は対応を決めず、欄と食い違わないことだけを確かめる。読み方と突き合わせの規則は `lean/scripts/text-and-concrete-one-to-one/compare.ts`）。

## 作業の順序

上から順に、未完了の最初の項目を進める。進んだ位置は状態台帳 [lean-end-to-end-state.md](lean-end-to-end-state.md) に書く。

2026-10-31 時点で、最終定理 `Ising2D.onsager_exact_solution_unconditional`（当時 `Ising2D/Part018/Theorem013_OnsagerUnconditional.lean`、いまは `Ising2D/ThermodynamicLimit/ColumnLimitAndClosedForm/TheoremOnsagerUnconditional.lean`）は
次の仮定を取っている。項目 1〜5 はこれらを一つずつ消す作業である。

1. **双対結合定数を $K_2$ から定める。**（2026-10-31 済み）`IsingParam.K2star := Kstar K2`
   （`PartitionFunction/TransferMatrixRepresentation/DefinitionSecondDualCouplingConstant.lean`）とし、人手 `duality_c2_star_eq_s2_star_c2` を
   `EigenvalueProblem/ReductionToATheta/ClaimDualityC2StarEqS2StarC2.lean` で形式化して `hdual` を定理 `IsingParam.c2_mul_s2star_eq_c2star` にした。
2. **具体的な分配関数と挟み撃ちをつなぐ。** 最終定理の `Z` はいま「挟み撃ちを満たす任意の関数」である。
   `partitionFunction`（`PartitionFunction/TransferMatrixRepresentation`）の転送行列表示と、`ThermodynamicLimit/RowLimitAndMaxEigenvalue/ClaimPartitionFunctionSandwich.lean` の `partition_function_sandwich`（2026-11-07 に削除。いまは `PhysicalPartitionFunctionSandwich.lean` の `partition_function_sandwich_physical`）・`PartitionFunction/ProjectionAndJordanWigner/PhysicalSymTransferBridge.lean` の
   具体的な $V_1^{1/2}, V_2, W$ をつなぎ、`hZ1`・`hZ2` を具体的な $c(M)$（具体的な $W$ の Rayleigh 上限）について証明する。
3. **$W$ と $V^{(+)}$ の橋渡しを構成する。** `EvenSectorBridge`（`ThermodynamicLimit/ColumnLimitAndClosedForm/TheoremCPlusEqualsLambda.lean`）を、具体的な $W$ と
   `vPlusDataOf` の $V^{(+)}$ について作る（$V^{(+)}$ の実行列表示と、$\mathcal F^{(+)}$ 上で $W x = V^{(+)} x$）。
   `symmetrized_transfer_matrix_on_sectors` は形式化済みなので、実ベクトル上の主張へ変換する。
4. **$\mathrm{tr}(\varepsilon V^{(+)})>0$ を証明する。** 人手証明の `trace_of_epsilon_V_plus`（018 の 1 次元開鎖のスピン和
   `open_chain_partition_sum`・`open_chain_endpoint_product_sum`・`open_chain_spin_sums_positive` と、
   開鎖項・周期境界項 $D_0, G$ の対角作用）を具体版で形式化する。
5. **$W$ の成分の正値性と $\varepsilon$ との可換性を最終定理へ渡す。** `ThermodynamicLimit/ColumnLimitAndClosedForm/ClaimPhysicalWHasPositiveEntries.lean` の `W_has_positive_entries_physical`（人手 `W_has_positive_entries`）・
   `ClaimEpsilonCommutesWithW.lean` を、項目 3 の具体的な $W$ について使う。
6. **通しの定理を立てる。** 項目 1〜5 を合わせて `Ising2D.onsager_exact_solution_end_to_end` を証明し、
   `scripts/check-end-to-end.sh` を通す。`check-no-sorry.sh` の `targets` にも足す。ゴール台帳を更新する。
7. **フォルダを章立てに合わせて組み直す。** 構成再編の作業（`paper-organization-runbook.md`）が棚卸しへ出力する章の割り当て
   （`docs/organization/flat-inventory.json` の各項目の所属章）に従い、各 Lean ファイルを、それが対応する人手証明のラベルの章の
   フォルダへ移す。フォルダ名は章の名前を英語で表した内容の分かる名前にし、番号を付けない。名前空間は変えない。
   章の割り当てがまだ棚卸しに無ければ、この項目は待ちにして状態台帳に書き、ほかの項目へ進む。
   1 回に 1 章ずつ移し、`Ising2D.lean` の import、`check-no-sorry.sh`、README・`lean/docs/` の対応表、ファイル冒頭の
   `正本:` のパスを同じ回で直す。
   置き場は次のとおりに決める（2026-10-31、最初の章を移したときに決めた）。
   - 章のフォルダは `Ising2D/<部>/<章>/` とする。部と章の英語名は、論文側の章のファイル名
     （`structured-latex/content/<部>_<章>.ts`）と同じ語を UpperCamelCase にしたものにする。
     部は `PartitionFunction`・`EigenvalueProblem`・`ThermodynamicLimit`・`CriticalPoint`、
     章は例えば `PartitionFunction/TransferMatrixRepresentation`（転送行列による表示）・
     `PartitionFunction/ProjectionAndJordanWigner`（ε の固有値 +1 の固有空間への射影と Jordan–Wigner 表示）である。
   - 項目の所属章の正本は、棚卸しの各項目の `chapterKey`（章の一覧は `parts[].chapters[]` の `key`）とする。
     `chapterKey` が無く `mathematicalToolGroups` に載る項目は部「数学的道具立て」、どちらにも無い項目は未割り当てとみなす。
   - 数えるのは、そのファイルが定義・定理として形式化している人手の項目だけである。冒頭で参照先として名前を出しただけの項目
     （「〜は別のファイルにある」の行など）は数えない。冒頭が旧 Typst のパスや `<label>` だけで書かれたファイルは、
     その旧ラベルと同じラベルを持つ項目へ読み替えて数える。
   - 1 つのファイルが複数の置き場の項目を形式化しているときは、最も多くが属する置き場へ置く。未割り当ての項目は数に入れない。
     同数のときは、部「数学的道具立て」を最初とし、続けて部・章の並び（`parts[].chapters[]` の順）で先の置き場へ置く。
     ファイルは分割しない。
   - 部「数学的道具立て」の項目（棚卸しの `mathematicalToolGroups`）を形式化したファイルは
     `Ising2D/MathematicalTools/<まとまりの英語名>/` へ置く（例: 「行列指数関数と交換子計算」は `MatrixExponentialAndCommutators`）。
   - 未割り当ての項目だけを形式化したファイルは、割り当てが出るまで動かさず、状態台帳に書く。
   - 本文から退避した経路の形式化（整数運動量の経路、全スピン反転行列の固有値 −1 の側）は
     `Ising2D/RoutesNotAdopted/IntegerMomentum/`・`Ising2D/RoutesNotAdopted/MinusSector/` へ置く。
   - 本文から参照用ノート `structured-latex/notes/claims_unused_by_chapter_goals_not_adopted.ts` へ退避した、どの章のゴールの主張からも使われない主張の形式化は
     `Ising2D/RoutesNotAdopted/ClaimsUnusedByChapterGoals/` へ置く（2026-10-31 に足した）。退避した経路の 2 つと同じく、数えるときは 1 つの置き場とする。
     「使われない」は人手の本文での意味である。Lean で本文の章のファイルがこのフォルダの定理を使っていても、置き場はこの規則で決める（その使い方が人手証明と 1 対 1 かは別に確かめる）。
   - 人手の項目を持たない補助のファイル（旧 `Part011/Basic.lean`（いまの `MathematicalTools/TraceConjugateTransposeAndPositiveDefiniteness/RealMatrixBilinearFormAndNorm.lean`）・旧 `Part018/Setup.lean`（いまの `EigenvalueProblem/EigenvectorOfMaxEigenvalue/CheckFermiInput.lean`）など）は、それを import するファイルが
     最も多い置き場（数学的道具立てを含む）へ置く。同数のときは上と同じ並びで先の置き場へ置く。`Ising2D/Basic.lean`・`Ising2D/Representation.lean` は全章の土台なので動かさない。
   - 必要十分版は `Ising2D/NecSuf/` から動かさない。`*FromNecSuf.lean` は対応する具体版と同じ章へ置く。

## Lean の点検で見つかった直し（2026-11-21、代表の指示）

点検の測り方: ビルド後の Lean の環境から各定数が直接使う定数と docstring を書き出し、本文の参照（`ref` と `\blkref`）と突き合わせた。
当時は、具体版の宣言と本文のブロックの対応を docstring の先頭の太字にあるラベルで取った（本文に Lean の対応先を書く欄が無かったため。いまは欄 `lean` だけで取る）。
2026-11-21 の数: 通しの定理が使わない具体版の宣言 1,298／3,441（どの宣言も使われないファイル 98、うち `RoutesNotAdopted` 26）、
対応が機械で読めるブロック 469／737、比べた主張・定理 395 のうち引く主張の一致 246・Lean が本文の引かない主張を使う 89・本文が根拠に引く主張を Lean が使わない 111、
分離の違反は具体版 407 宣言・必要十分版 57 宣言・import 212 組。

行は状態台帳の「次の一歩」の先頭の表にある。各連続実行は、自分の受け持ちの行のうち、上から依存の済んだ行を一つずつ進める（節「三本の連続実行と受け持ち」）。行が一回に収まらなければ、補題の単位で割って表を書き換える。

- **台帳の行は減らすだけにする。** 分離の台帳も、繋がりの台帳 `lean/unconnected-concrete-declarations-ledger.txt` も、未定義の記号の台帳 `lean/mathlib-symbols-undefined-in-text-ledger.txt` も、一対一の台帳 `lean/text-and-concrete-one-to-one-ledger.txt` も、新しい違反を足して通さない。直した行は同じ回に消す。
- **分離の直し方**: 具体版が必要十分版の定義を使っているなら、本文の定義どおりの定義を具体版に置いて参照を移す。具体版が必要十分版か導出の定理で証明しているなら（`identity_matrix_mul_tensorPow` などの `TensorPow` への特殊化を含む）、具体版の対象について本文の証明と一対一に書き直す。必要十分版が具体版の定義を使っているなら、必要十分版の側に一般の型の定義を置く。具体版が必要十分版の特殊化であることは `*FromNecSuf.lean` だけが述べ、具体版のファイルはそれを import しない。
- **一対一の直し方**: Lean が使うのに本文が引かない主張は、本文に根拠を足すか Lean を本文の経路に直す。本文が引くのに Lean が使わない主張は、Lean を本文の経路に直す（同じ内容をファイル内の補題として作り直すことも一致しないものに数える）。証明の後の注で触れるだけの参照は根拠に数えない。
- 既に在る「次の一歩」の件（本文が定義のブロック無しに使っている語の解消、`matrix_exp_conjugation` の Lean が本文と一対一でない件など）は、この節の行の部品として扱い、済んだら両方に記録する。

## 一回の作業の大きさ

一単位は、上の 1 項目（表の行なら、その行の一単位）とする。項目が大きければ、補題の単位で割り直して状態台帳に書き、先頭の一つを行う。
途中の補題を main に入れてよいが、`sorry` を残して入れない。

**一回の実行では、一単位を main へ入れたら、続けて次の一単位へ進む。** 実行を始めてから 3 時間を過ぎたら、新しい単位に入らずに終える
（2026-11-28〜12-04 の一回に一単位の実行は、ビルドを含めて 31〜329 分かかった）。一単位ごとに、検査・状態台帳と `MEMORY.md` の更新・コミット・push・
`origin/main` への包含の確認を済ませてから次へ進む（打ち切られても、済んだ単位は失われない）。次の単位は、`git fetch origin && git rebase origin/main`
の後に状態台帳を読み直して選ぶ（研究管理が 4 時間ごとに表の受け持ちと順序を変える）。
2026-12-05 の代表の指示（「あと1週間で終わるように段取りを工夫して」）で、一回に一単位から変えた。実行ごとの新しい作業ツリーでは、
単位に入るまでに約 1 時間かかり（2026-12-05 の並列の回は、10:10 に始まり、mathlib のキャッシュを用意して 10:31 から Ising2D の 960 ファイルを一からビルドし、
終わったのが 11:18 だった）、一回に一単位では、実行の時間の約半分がこのビルドに使われていた。

前回の作業が途中で止まって未コミット成果、または remote default に未包含のローカル成果コミットが残っている場合は継続モードとする。
新しい項目へ着手せず、既存成果の検証・コミット・remote default 反映だけを行う。

## 毎回の手順

- `AGENTS.md`、`CLAUDE.md`、`docs/context/` 全文、プロジェクト README、`lean/README.md`、この Runbook、状態台帳、`MEMORY.md` を読む。
- `origin` を fetch し、remote default branch へ追随する。
- 作業ツリーに `lean/.lake` が無ければ、`lean/` で `bash scripts/prepare-lake-packages-from-main-worktree.sh` を実行し、続けて `lake exe cache get` を実行してからビルドする（mathlib のビルド済みキャッシュ）。前者は、メインの作業ツリーが manifest と同じ版のパッケージを持っていれば、それを `git clone --local` で用意する（ネットワークからの mathlib の clone は約 23 分、手元からは約 15 秒だった。2026-11-29）。同じ版が無いパッケージは用意せず、`lake exe cache get` が取る。
- 状態台帳の「次の一歩」だけを行い、別のエージェントにレビューさせる。レビューは、人手証明との 1 対 1 対応、
  mathlib の一般論への丸投げが無いこと（README 4 節）、主張を弱めていないことを見る。
- `lake build`、`bash scripts/check-no-sorry.sh`、`bash scripts/check-end-to-end.sh`（項目 6 より前は失敗してよい。失敗の理由が
  「定理が無い」であることだけを確かめる）、`bash scripts/check-docs-references.sh`（README と `lean/docs/` が書くパスと名前の実在）を通す。リポジトリ直下から `bash scripts/lean-concrete-necsuf-separation/check.sh exact-solution-of-2d-ising-model/lean`（分離）と、`lean/` で `bash scripts/connection-to-final-theorem/check.sh`（繋がり。台帳と一致すること）と `bash scripts/mathlib-symbols-undefined-in-text/check.sh`（未定義の記号。台帳と一致すること）と `bash scripts/text-and-concrete-one-to-one/check.sh`（一対一。台帳と一致すること）を通す。人手証明の正本や SageMath を変えたら、論文側の `npm run check` と
  `node sagemath/tools/verify-check-linkage.ts` も通す。
- 人手に証明を持つブロックを足したら、同じ回でそのブロックの SageMath の検算を足し、
  `node sagemath/tools/verify-every-proof-has-check.ts` の未検算の件数が作業の前より増えていないことを確かめる。
  ゴール台帳の「複素行列版イジング論文の全ての証明に、SageMath の検算が付いている」は、新しく足した主張にも検算が付いていることを求める。
- 状態台帳と `MEMORY.md` を更新してコミットし、push 前に `git fetch origin && git rebase origin/main` を行い、
  成果コミットの origin/main への包含を `git merge-base --is-ancestor` で確かめる。続けて「一回の作業の大きさ」に従い、次の単位へ進むか、実行を始めてから 3 時間を過ぎていれば終える。

## 三本の連続実行と受け持ち

状態台帳の先頭の表「Lean の点検で見つかった直し」を、三本の連続実行で並行に進める。**どの行をどの連続実行が進めるかは、表の列「受け持ち」だけで決める。**
列の値は、連続実行の名前の括弧の中の語（「主経路」「並列」「codex」）である。

- **主経路**（連続実行「複素行列版イジング: Lean の通しの証明」）: 受け持ちが「主経路」の行と、「作業の順序」の項目。
- **並列**（連続実行「複素行列版イジング: Lean の通しの証明（並列）」）: 受け持ちが「並列」の行。
- **codex**（連続実行「複素行列版イジング: Lean の通しの証明（codex）」。2026-12-05 に足した）: 受け持ちが「codex」の行。
- どの連続実行も、自分の受け持ちの行のうち依存の済んだ一番上の行を進め、ほかの受け持ちの行には手を付けない。自分の受け持ちの行が表に無ければ、何も変えずに終える。
- 研究管理だけが列「受け持ち」と行の順序を変える。行を移すときは、移す先の連続実行が進めている行とファイルが重ならない行を選び、いま進行中の単位がある行は、その単位が main に入るまで移さない。
- 連続実行が行を割って足した行は、割った元の行の受け持ちを引き継ぐ。
- 2026-11-24〜12-05 は、観点が「分離」の行と観点に「（並列）」を添えた行を並列が、それ以外を主経路が受け持つ二本だった。
  2026-11-21〜11-24 の一本の連続実行（約 87 回）は、件数の和が最も速く減る未定義の記号の行を上から進め、分離の件数は 676 のまま一度も減らなかった。

### 研究管理（4 時間ごと）

2026-12-05 の代表の指示（「あと1週間で終わるように段取りを工夫して。依存関係を洗い出し、並列に最高の効率で作業が進んでいるか常に監視し、毎回段取りを改善して」）により、
**四つの観点を 2026-12-12 までに零にすることを目標とする。** 研究管理は 4 時間ごとに動き、毎回次を行う。

- **数える。** `origin/main` に合わせた作業ツリーで `node structured-latex/tools/count-lean-audit-ledgers.ts` を打ち、記録の表「件数」に「YYYY-MM-DD HH:MM」の行を足す。
  四つの検査は台帳と行ごとに一致しなければ落ちるので、main の台帳の行は検査の件数と同じである。研究管理はビルドしない。
- **見込みと目標を比べる。** `node structured-latex/tools/estimate-lean-audit-completion.ts --target 2026-12-12` で、観点ごとの一日の減り（24 時間の幅）・見込みの日・
  目標に要る一日の減りといまの比を出し、`--table` の最後の行を記録の表「終わる見込み」に足す。
- **連続実行ごとに見る。** 前回の研究管理から後の各連続実行の回（所要時間・打ち切り・変更なしで終わった回）と、各回が main に入れたコミットと消した台帳の行を数え、
  一時間あたりに消した行で比べる。止まっている連続実行（3 時間以上 main へ入れていない）があれば、理由を差分と回の報告から特定して直す。
- **依存と受け持ちの地図を直す。** 状態台帳の「依存と受け持ちの地図」を、表の行ごとの「待つ行」「触るファイル」「受け持ち」「台帳の行」が今と合うように書き直す。
- **毎回、段取りを一つ以上変える。** 全体の見込みが目標より遅い間は、毎回少なくとも一つ、表の順序・割り方・受け持ちのどれかを変え、記録の「判断」に理由を書く。
  選び方は、目標に要る減りといまの比が最も大きい観点を先にし、その観点の行のうち依存が済み、一単位で消える台帳の行が多いものを、空いている連続実行へ移すか先頭へ上げる。
  一つの観点の行が一本に集まって他の二本が別の観点の行で空いているなら、その観点の行を割って二本に分ける。

## 並行して同じ論文を触る作業との衝突

構成再編の作業（`paper-organization-runbook.md`）は、本文のブロックを章ごとに移し、移したブロックを指す
Lean のコメントのパスを直す。lambda 版の証明の積み上げは本文の証明の書式を直す。rebase が衝突したら相手の変更を残し、
こちらの変更をその上にやり直す。
