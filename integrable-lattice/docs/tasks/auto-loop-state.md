# 状態台帳（Λ-statement 版）

研究の台帳。手順は `auto-loop-runbook.md`、収集定義は `inputs/seeds/lambda-statement-program.md`。
回ごとの記録はリポジトリに置かない。ここにはいまの状態だけを書き換えて置く。

```yaml
program: lambda-statement   # 再定義: Λ/ℚ̄ 決定可能・ℝ脱出隔離・形式検証可能
current_cycle: 50           # 最優先はユーザー方針の全数 Lean 形式化（MEMORY.md「確認事項」）
# 3トラック: 1 Reframe(本流) / 2 Solve(未解決模型の実厳密解) / 3 Pure(基礎論・数論)。2本立て(1,2)主軸 + 3 随時。
restore_point: 918af09       # 旧 cycle 0(文献分類版)成果の復元点。削除コミット c7fe283。
```

## いまの研究対象: 論文 001 の主張の全数 Lean 形式化

論文 001（`outputs/papers/001_R_Lambda_duality/`。本文は `structured-latex/content/`）の主張を全数 Lean で形式化する。
数はすべて `structured-latex/` の `npm run check` が印字するもので、台帳は
`structured-latex/tools/formalization-coverage.ts`（本文の主張）と
`structured-latex/tools/external-theorem-coverage.ts`（本文が引く外部定理）である。

| 量 | いまの値 | 印字する検査 |
|---|---|---|
| 本文の主張（theorem / claim） | 24 件。完了 10・部分的 12・未着手 2 | `verify:formalization` |
| 本文が引く外部定理 | 27 件。自分で証明する 7（うち完了 4）・mathlib から引く 7・ℝ 脱出として隔離する 2・対象外 11 | `verify:formalization` |
| 全数形式化までの残り | 17 件（本文の主張 14 ＋ 自分で証明する外部定理 3） | `verify:formalization` |
| 残り段数 | 段数を数えられる欄 12 件で合計 56 段。数えられない欄は 2 件（命題 LSW・命題 G） | `verify:remaining-depth` |
| 機械が確かめていない処分 | 「対象外（道具の一般性）」2 件。中身は 1 つ（voltage グラフの基礎グラフの型）で、指標分解の 2 ファイルが同じ事柄を挙げている | `verify:closing-precondition` |
| `lean/` の宣言 | 1004 件 | `verify:formalization` |

数え方の決まり: `lean/` の宣言数は `verify:formalization` が印字する数（完全修飾名の異なり数）で数える。
sorry に依存しない宣言の件数は `lean/scripts/check-no-sorry.sh` が列挙する件数で数える（`#print axioms` の出力行数ではない）。

### 本文の主張ごとの状態

| 本文の主張 | 状態 | 残り段数 |
|---|---|---|
| 周期点数は入れ子の終結式で厳密に計算できる | 完了 | — |
| 命題 A（$v_p$ の最終周期性） | 完了 | — |
| 命題 B（トレース列の周期の精密公式） | 完了 | — |
| 命題 C（周期の上界） | 完了 | — |
| 命題 C′（トレース列の周期の上界） | 完了 | — |
| 命題 L（1 変数最小例の完全形。LTE） | 完了 | — |
| 命題 W\*（$w^*$ の代数的閉形式） | 完了 | — |
| 命題 V（Λ 側が非自明になる条件の完全な判定） | 完了 | — |
| 命題 R（桁枝再帰による消滅深度の決定） | 完了 | — |
| 命題 Q（最小点の一意性の仮定なしに $n\ell^n$ の係数が決まること） | 完了 | — |
| 命題 T（トーラス全域木数の 2 進付値） | 部分的 | 1 段 |
| 命題 F（有限台なら $\lambda$ は有限手続きで計算できる） | 部分的 | 2 段 |
| 命題 N（線形成長率は Newton 多角形で決まる） | 部分的 | 3 段 |
| 命題 C″（トレース列の周期の階段と、閉形式の不存在） | 部分的 | 3 段 |
| 双対命題 D | 部分的 | 3 段 |
| 命題 W（非退化グラフ塔の閉形式） | 部分的 | 3 段 |
| 命題 G″（$\ell=2$ の bouquet 族） | 部分的 | 5 段 |
| 命題 M（一般の塔の閉形式） | 部分的 | 5 段 |
| 命題 K（$S_\infty$ の判定手続きと $n\ell^n$ の係数） | 部分的 | 7 段 |
| 命題 U（係数の情報階層） | 部分的 | 7 段 |
| 命題 G′（消滅深度が無限大になる方向と型 III の奇素数族） | 部分的 | 8 段 |
| 命題 J（桁定理、ファイバー Newton 公式、型 II / 型 III の判別） | 部分的 | 9 段 |
| 命題 LSW（エントロピー＝Mahler 測度。既知の外部定理を第 3 章に隔離） | 未着手 | 数えられない（多変数の Mahler 測度が mathlib に無い） |
| 命題 G（$d=2$ 塔の低位項・退化点の計数・トーラス塔・一般の退化塔） | 未着手 | 数えられない（塔の全域木数の漸近が外部定理 Cuoco–Monsky に依り、それが未着手） |

各欄の残りの中身は台帳 `formalization-coverage.ts` の `remaining` / `reason`、命題ごとの詳細は `lean/README.md` の「形式化の現状」の表にある。

### 自分で証明する外部定理の状態

| 外部定理 | 状態 |
|---|---|
| Kirchhoff の matrix-tree 定理 | 完了 |
| Cauchy–Binet の公式 | 完了 |
| 可換環の上の Euler の双対基底公式 | 完了 |
| Newton 多面体の加法性（Ostrowski） | 完了 |
| Monsky の p 進冪級数の定理 | 部分的 |
| Skolem–Mahler–Lech の定理 | 未着手 |
| Cuoco–Monsky の類数の漸近 | 未着手 |

## 進めているサイクル: cycle 50

焦点は 4 つ。命題 T の残り 2 段を取ること、命題 W の 3 つ目の道具（全域木数と行列式を繋ぐ余因子の側）の連結性の側を書くこと、
命題 G′・命題 G″・命題 W の 3 欄に共通する $\kappa_n$（塔の全域木数）の独立計算に着手すること、
閉じる前提の検査で「対象外（道具の一般性）」としている処分を減らせるかを測ることである。
このサイクルの始めの残り段数は 57 段で、いまは 56 段である。

| # | track | step | status | 残した状態 |
|---|------|------|--------|----------|
| 1 | ユーザー方針の反映 | propW_connectivity | done | `lean/IntegrableLattice/LaplacianKernelConnected.lean`: 連結な多重グラフのラプラシアンの核は定数ベクトルだけである。$L=D\,D^{\mathsf T}$ から $x^{\mathsf T}Lx$ が $D^{\mathsf T}x$ の成分の平方和になることだけで示し、階数を経由しないので係数は $\mathbb{Z}$ のまま閉じる（$\mathbb{R}$ へも $\overline{\mathbb{Q}}$ へも出ない）。これで、どの 1 行 1 列を落としても余因子が等しいことが仮定なしで出る（`adjugate_const_of_reachOn`）。命題 W の残り項目はこれだけでは閉じない。 |
| 2 | ユーザー方針の反映 | kappa_n_independent | done | `lean/IntegrableLattice/KappaProductFormula.lean`: ラプラシアンの行列式は $0$ なので、対角に変数を 1 つ足してから指標分解を当て、その変数の 1 次の係数を両辺で比べる形で、余因子行列の跡を指標ごとの行列式の積に書いた（`trace_adjugate_derivedLaplacian`）。全余因子が等しいことと合わせて本文の $(★_2)$ の形になる（`card_mul_kappa`）。固有値を使わないので係数は $\mathbb{Z}[\zeta_N]\subset\overline{\mathbb{Q}}$ で足りる。3 欄とも閉じていない。残りは 2 通りのラプラシアンの同定と、$\mathbb{Z}_\ell^2$ の 2 変数の塔への当てはめである。 |
| 3 | ユーザー方針の反映 | propT_remaining_two | done | `lean/IntegrableLattice/PropTNewtonStage.lean`: 命題 T の段 4 の $v(m_j)=1$ を、2 次方程式の 3 係数が単元・単元・2 の単元倍に分解することから直接示した（`eq_two_mul_unit_of_root`。Newton 多角形も付値写像も要らない）。$r^{L}-1$ が 2 の単元倍であるところまで繋いだ。命題 T は残り 1 段で、それは付値の位相が $\mathfrak m$ 進位相であること（本文の付値による完備化の整数環が、Hensel 的な舞台＝$\mathfrak m$ 進完備化と同じものであることへ渡る 1 本）である。素材の側で、mathlib の実在確認は `lean/logs/mathlib-gap-survey-cycle49-adic-stage.log`。 |
| 4 | 検査の整備 | closing_precondition_generality | done | 閉じる前提の検査の「対象外（道具の一般性）」4 件のうち 2 件（一般の有限アーベル群による指標分解）を、本文の走査で確かめる種別「対象外（本文が要求していない）」へ移した。本文は voltage 群を $\mathbb{Z}/N\times\mathbb{Z}/N'$ と定義しており、「有限アーベル群」という語は本文に現れない。残る 2 件（voltage グラフの基礎グラフの型）は、`lean/` の受け取り方が本文の基礎グラフと同じものを与えるという同値の主張なので、語の走査では確かめられず、Lean でその同値を書くこと（step 5）でしか確かめられない。本文と `lean/` は変えていない。 |
| 5 | ユーザー方針の反映 | laplacian_identification | todo | |
| 6 | — | rank:cycle50 | todo | |

## 次の対象

- **laplacian_identification**: 符号付き接続行列から作ったラプラシアン `lapMatrixOfInc`（Kirchhoff の定理が余因子を全域木数と結ぶ側）と、
  voltage 核から作ったラプラシアン `derivedLaplacian`（`KappaProductFormula.lean` が扱う側）が同じ行列であることを Lean で書く。
  書ければ `KappaProductFormula.lean` の等式の両辺を全域木数として読め、閉じる前提の検査に残る「対象外（道具の一般性）」2 件の中身もこの同値で確かめられる。
- その後に残るのは、$\mathbb{Z}_\ell^2$ の 2 変数の塔への当てはめである（`CharacterDecompositionTwoVariable.lean` の指標分解へ `KappaProductFormula.lean` の結論を 2 回当てる形）。
- **rank:cycle50**: このサイクルの観察をまとめ、次のサイクルの焦点を決める。残り段数がこのサイクルの始め（57 段）からどう動いたかを確かめる。
- 命題 T の最後の 1 段（付値の位相が $\mathfrak m$ 進位相であること）は素材の側である（台帳の 命題 T の欄に、何が mathlib に在り何が無いかの実測がある）。

## 保留中の研究上の判断（ユーザー価値判断・未決）

- **論文 001 の「新規性を主張しない」宣言を維持するか。** 既出性の調査は `outputs/reports/cycle17_T1_prior_art_check.md` と `outputs/reports/cycle18_T1_monsky1989_acquisition.md`、投稿先との関係は `outputs/reports/paper001_submission_venue_survey.md` にある。
- **論文 001 を投稿するか、どこへ出すか。** 投稿先の候補は `outputs/reports/paper001_submission_venue_survey.md`。投稿するなら、著者の所属と連絡先を `structured-latex/locales/en/frontmatter.ts` に著者本人が埋める（リポジトリに一次情報が無いので空にしてある）。
- **外部定理を「ℝ 脱出として隔離する」扱いを認めるか。** 対象はエントロピー＝Mahler 測度（Lind–Schmidt–Ward）と周期点の増大率（Lind–Schmidt–Verbitskiy）の 2 件で、認めなければ自分で証明する外部定理が 2 件増える。線引きは `docs/external-theorem-criterion.md`、関連する整理は `docs/実数へ出たときLeanで何が起きるか.md`。
- **記号ごとの意味の台帳を作るか。** 設計案 3 つと評価は `outputs/reports/cycle33_ops_symbol_ledger_assessment.md`。
- **T2（Solve）トラックの扱い。** 選択肢は「T1 に統合する」「特定の小さな未解決量に深く張る」「現状維持」。ユーザーの明示の回答は記録に無く、既定の「T1 に統合する」で進めている。
