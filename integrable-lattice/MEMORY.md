# MEMORY

進捗の正本は [docs/tasks/auto-loop-state.md](docs/tasks/auto-loop-state.md)（状態台帳）である。ここはその要約と、次に作業する人が守る規約である。回ごとの記録はリポジトリに置かない。

## 次回やること

- cycle 50 の残り 2 step（状態台帳の「進めているサイクル」）。
  - laplacian_identification: 符号付き接続行列から作ったラプラシアン `lapMatrixOfInc`（`lean/IntegrableLattice/MultigraphLaplacian.lean`）と、
    voltage 核から作ったラプラシアン `derivedLaplacian`（`lean/IntegrableLattice/CharacterDecompositionTwoVariable.lean`）が同じ行列であることを Lean で書く。
    書ければ `KappaProductFormula.lean` の等式を塔の全域木数 $\kappa_n$ の等式として読める。
  - rank:cycle50: サイクルの観察をまとめ、次のサイクルの焦点を決める。
- その後は $\mathbb{Z}_\ell^2$ の 2 変数の塔への当てはめ（命題 G′・命題 G″・命題 W に共通する $\kappa_n$ の独立計算の残り）。
- 全数 Lean 形式化の残りは 17 件（本文の主張 14 ＋ 自分で証明する外部定理 3）。主張ごとの残り段数は状態台帳の表にある。

## 未解決問題

### 全数 Lean 形式化で残っているもの

- 未着手の本文の主張は 2 件。命題 LSW（エントロピー＝Mahler 測度。mathlib に多変数の Mahler 測度が無い）と、
  命題 G（塔の全域木数の漸近が外部定理 Cuoco–Monsky に依り、その形式化が未着手）。
- 自分で証明する外部定理のうち、Skolem–Mahler–Lech（命題 N の上界方向が引く）と Cuoco–Monsky（本文の 6 ブロックが引く）が未着手、
  Monsky の p 進冪級数の定理が部分的である。
- 命題 T の残り 1 段（付値の位相が $\mathfrak m$ 進位相であること）は mathlib の素材の側である。
- 各欄の残りの中身と、mathlib に無いことの実在確認は `structured-latex/tools/formalization-coverage.ts` と
  `structured-latex/tools/external-theorem-coverage.ts`、命題ごとの詳細は `lean/README.md` の「形式化の現状」にある。

### 数学の未解決点

- 論文 001 が限界として挙げているものの正本は、本文の「命題 D に残る限界」（ラベル `paper_remark_D_limits`）と各命題の限界の段、
  および `outputs/papers/001_R_Lambda_duality/notes.md` の「未完了作業」「未解決リスク」である。

### 決めていないこと

- 本文は章を地の文で「第 N 章」と書き、`\cref` は "Section N" を出すので、同じ章に 2 通りの言い方がある。統一は生成器か本文のどちらを変えるかの判断で、決めていない。
- `skills/integrable-lattice-gap-map` のセルキーが `direction`（A–F）という記号分類を使っている。正本は `inputs/seeds/lambda-statement-program.md` で、
  既存の出力データもこの記号を持つ。番号・記号で管理しない規約に合わせるなら、seed とデータの改名を伴う。
- 収集の方針（arXiv source 優先か metadata/abstract 優先か）、初期分類を rule-based にするか LLM-assisted にするか、
  「未解決」の判定をどこまで自動化するかは決めていない。
- 人の判断を待っている問いは、状態台帳の「保留中の研究上の判断」にある（論文 001 の新規性の宣言・投稿の可否と投稿先・ℝ 脱出として隔離する扱い・記号ごとの意味の台帳・T2 トラックの扱い）。

## 確認事項

### 具体版の一般論の使用の検査（2026-11-21、代表の承認「論文の方で一般論として定義せずに用いることを明示するならば使って良い」）

- `lake build` の後にリポジトリ直下から `bash scripts/lean-concrete-general-theory/check.sh integrable-lattice/lean` を通す（リポジトリ直下 CLAUDE.md「検証」）。具体版が mathlib の線型代数の一般論（基底・次元・部分加群・線型独立・直和など）を直接使っていないことを、ビルド後の Lean の環境で確かめる。
- 2026-11-21 時点の既知の使用は 具体版の 142 宣言（宣言と接頭辞の組 224 行）。台帳 `lean/concrete-general-theory-ledger.txt` の行は減らすだけにする。本文が「定義せずに用いる」と明示した一般論だけは `lean/declared-general-theory.txt` で許す。

### 具体版と必要十分版の分離の検査（2026-11-21、人の指示「全てのプロジェクトで具体版と必要十分版の相互依存の違反を検出する仕組みをデフォルトにする」）

- `lake build` の後にリポジトリ直下から `bash scripts/lean-concrete-necsuf-separation/check.sh integrable-lattice/lean` を通す（リポジトリ直下 CLAUDE.md「検証」）。ビルド後の Lean の環境の定数の依存と import で、具体版と必要十分版が互いを参照していないかを判定する。
- 2026-11-21 時点の既知の違反は零（必要十分版を持たない）。台帳 `lean/concrete-necsuf-separation-ledger.txt` は置いていない（台帳が無いプロジェクトは違反零として扱う。リポジトリ直下 CLAUDE.md「検証」）。新しく混ぜない。

### ユーザー方針（2026-08-03・現行。解除されるまで厳守）: 論文の主張を全数 Lean 形式化することを目標にする

- 一部の形式化で足れりとしない。論文の全主張の形式化を目標に据える。
- 未形式化の件数は `npm run check` の `verify:formalization` が毎回出す。台帳は `structured-latex/tools/formalization-coverage.ts`。
- 達成していないことを達成したように書かない。全数が達成されるまで本文に「全主張を形式化した」と書かない。
  本文の形式検証の到達点の段が書く被覆の数は、台帳の実測値と一致することを `verify:formalization` が照合する。
- 形式化できない主張は黙って落とさず、何がなぜできないかを一次情報で示す（先例: `lean/README.md` の mathlib 欠落調査。8264 ファイルを 3 段で引く）。
  台帳に「無い」と書くときは、実在確認のログ（`lean/logs/`）を根拠に挙げる。
- 2026-08-04 ユーザー判断: 対象に、本論文が引用しているだけの外部定理も含める。引用で済ませない。
  線引きの正本は `docs/external-theorem-criterion.md`、振り分けの台帳は `structured-latex/tools/external-theorem-coverage.ts`。

### ユーザー判断（2026-08-04）: 記号 Λ は対数順序群にのみ使う

- 別の量には別の記号を使う（例: 例外直線の λ の和は $\lambda_{\mathrm{exc}}$）。
- 再発は `verify:lambda-symbol` が止める。止められるのは、飾りを付けた形・`\Lambda:=` で定義し直す形・台帳に無いブロックが使い始める形の 3 つで、
  台帳にあるブロックの中で裸の Λ を別の量に使うことは止められない。

### ユーザー方針（2026-08-03・現行。解除されるまで厳守）: 本文で強調（太字）を使わない

- 本文では強調（太字）を使わない。地の文に `**…**` を書かない。意味は文の構成と語の選択で担わせる。再発は `verify:emphasis` が止め、生成器も落とす。
- 強調が唯一の区切りだった見出し代わりの断片は、強調を戻さず述語のある文に直す。再発は `verify:runin-label` が止める。
  見ないのは別行立て数式の直前だけで、そこに断片を置いても検査は静かなままである。

### ユーザー方針（2026-08-03・現行。解除されるまで厳守）: 読者が読む本文に書き手向けの記述を出さない

- 執筆指示・作業の経緯・リポジトリ内のパスを、本文・見出し・題に書かない。読者はこのリポジトリを開けないので、経緯は参照用ノートかコメントへ置く。
- 再発は `verify:authoring-leak` が止める。見出しと題も対象である。

### ユーザー方針（2026-08-03・現行。解除されるまで厳守）: 定義の登場順序をトポロジカル順序に保つ

- ある用語・記号が本文に初めて現れる時点で、それが依存する用語・記号はすべて定義済みであること。「後で定義する」と断って先に使う形は認めない。見出しにも同じ規則を適用する。
- 直し方は、定義を前へ移す・章の構成を組み替える・初出の時点で定義を与える・その語を使わない言い方へ書き直す、のいずれか。
- 再発は `verify:definition-order` が止める。語は台帳 `structured-latex/tools/definition-order-terms.ts` に載せたものだけを追跡するので、台帳の網羅性がこの検査の強さの上限である。
  記号の初出は、台帳と独立に、数式ノードの記号を全数走査して `:=` の左辺と突き合わせる。日本語の語彙の初出は台帳だけが見ている。

### ユーザー方針（2026-08-01・現行。解除されるまで厳守）: 英語版は翻訳ロケールとして持つ

- 英語版は独立プロジェクトではなく `structured-latex/locales/en/`（`structured-latex/locales.config.ts` が宣言する翻訳ロケール `en`）である。
  ラベル型・スキーマ・生成器・検査は日本語版と共有し、正本は日本語版 `structured-latex/content/` である。日英の対応は `verify:localization` が機械検証する。
- 英語版だけのブロックは `locales/en/translation-only-blocks.ts`、数式の差は `locales/en/structure-exceptions.ts` に理由つきで登録したものだけ許す。
- コミット `12d15bd` は訂正前の主張とローカライズ移行前の構造を含むので、そのまま使わない（訂正後の内容は本文に入っている）。

### ユーザー判断（2026-07-26）: 旧 cycle 0 の gap map と候補は作り直さない

- `outputs/maps/001_six_vertex_dwbc_determinant_seed_map.md` と `outputs/candidates/000_seed_candidates.md`（文献分類版の成果物）は再作成・復元しない。
  2026-06-21 の再定義で削除したもので（削除コミット c7fe283、復元点 918af09）、文献分類で集めたため可解性と帰属を混同していた。

### テーマ 3 トラック（2026-06-24、ユーザー合意。正典 `docs/themes.md`）

- T1 Reframe（本流）: 理論物理の既知結果を可算（Λ/ℚ̄）で厳密化・自動証明可能化する。既知の再框は第一級の成果である。
- T2 Solve: 未解決模型の実際の厳密解（カタログ `outputs/maps/integrable_unsolved_catalog.md`）。
- T3 Pure: 道具（Λ・ℚ̄・p 進・決定可能性・逆数学・形式検証）が効く基礎論・数論の未解決問題。
- 共通土台は梯子＋四軸＋選別基準 (i)–(iv)（`inputs/seeds/lambda-statement-program.md`）。ℝ/Λ 双対はリポジトリ直下 `docs/research/R-Lambda-duality/` に切り出してある。

### 収集対象の再定義（2026-06-21、ユーザー合意）

- 集める statement は「Λ/ℚ̄ で決定可能・ℝ脱出隔離・形式検証可能」。整理軸は決定可能性の梯子（ℕ⊂ℚ⊂Λ⊂ℚ̄ ⊂ ℝ）＋四軸（帰属／計算可能性／複雑性／可解性）。
  定義は `inputs/seeds/lambda-statement-program.md`、土台は `docs/discussion/対数順序群上の統計力学/`。文献の厳密可解分類で整理しない。
- 探索方向 A–F は絞らず広く探す（ユーザー指示）。

### 論文化の基準

- 企画（`outputs/paper-plans/`）から論文（`outputs/papers/`）への昇格は、`outputs/paper-plans/README.md` の G1–G6 がすべて達成し、ユーザーが承認したときだけ行う。

### 検証（変えたら通す）

- `(cd structured-latex && npm run check)`（47 段。被覆・残り段数・閉じる前提・参照の腐りなどの検査を含む）。
- `(cd structured-latex && npm run build:pdf)` と `npm run build:pdf:en`（最終成果物の PDF。参照用ノートが混入しないことも検査する）。
- `node sagemath/tools/verify-check-linkage.ts`（本文の `verification`・`lean` と検算・Lean の宣言の対応）。
- `lean/` で `lake build` と `lean/scripts/check-no-sorry.sh`（手順は `lean/README.md`「ビルドと sorry ゼロの確認」）。新しい定理を足したら `check-no-sorry.sh` の `targets` にも足す。続けて上の 2 つの検査をリポジトリ直下から通す。

## 完了済み作業

### 論文 001（ℝ/Λ 双対 — 整数スペクトル曲線の二素点と、Λ 側の決定可能性）

`outputs/papers/001_R_Lambda_duality/`（企画 `outputs/paper-plans/002_R_Lambda_duality.md` から 2026-07-26 の承認で昇格）。T1 Reframe の論文で、新規性はどの主張についても主張していない。

- 記述: 本文は `structured-latex/content/` の 14 ファイル（序論・設定・アルキメデス素点側・Λ 側の有限な命題 A・B・C・N・L・中核命題 D と命題 F・G・命題 G′・命題 G″・命題 T・V・W・
  決定可能性の非対称とスコープ・命題 J・命題 K・命題 R・命題 Q・命題 M と U）。主張（theorem / claim）は 24 件。
  各ブロックは量の住処（`habitat`）を宣言し、非可算へ出るブロックは脱出の理由（`realEscape`）を書いている。英語版（Expositiones Mathematicae の Survey Article 向けの稿）は翻訳ロケールとして同じ構造を持つ。
- SageMath: 24 件のうち 23 件に検算が紐づく（`verification`。検算は `sagemath/check/`）。紐づかないのは ℝ 脱出として隔離した既知定理の命題 LSW である。
- Lean 具体版: 完了 10 件（周期点数の終結式表示・命題 A・B・C・C′・L・W\*・V・R・Q）、部分的 12 件（命題 T・F・N・C″・D・W・G″・M・K・U・G′・J）、
  未着手 2 件（命題 LSW・G）。本文が引く外部定理のうち matrix-tree・Cauchy–Binet・可換環の上の Euler の双対基底公式・Newton 多面体の加法性を自分で証明して完了させた。
- Lean 必要十分版: 無い。
- 形式化の途中で本文を訂正したもの（命題 B の原ステートメントが偽だったこと、命題 N の例外の個数、命題 J の (J1) など）は `lean/README.md` の「形式化の現状」の表にある。
- 既出性の調査は `outputs/reports/cycle17_T1_prior_art_check.md` と `outputs/reports/cycle18_T1_monsky1989_acquisition.md`、
  その結論と残る限界の一覧は `outputs/papers/001_R_Lambda_duality/notes.md`、投稿先の候補は `outputs/reports/paper001_submission_venue_survey.md` にある。

### Λ-statement の探索

- 探索方向 A–F の gap map（`outputs/maps/`）と、選別基準を満たす粗い候補（`outputs/candidates/`）。横断観察は `outputs/reports/cycle0_lambda_observation.md`
  （有限・離散・可積分なら全量が Λ/ℚ̄ で決定可能、相転移は ℝ 脱出の一点）。
- 可積分だが極限が未解決の模型のカタログ `outputs/maps/integrable_unsolved_catalog.md`。
- SageMath で、XXZ 鎖・六頂点模型・スピン 1 の Babujian–Takhtajan 鎖の有限 $N$ の量が ℚ̄・Λ に住み、最小多項式の witness を持つことを示した
  （`sagemath/check/C-U3_bethe_qqbar/`・`D_phi_lambda/`・`apply_higher_spin_qqbar/`）。六頂点の Massieu 関数の $p$ 進則の候補は
  `outputs/candidates/D-U2_vp_law_theorem_candidate.md`（検算 `sagemath/check/D-U2_padic_law/`・`potts_phi/`）。
- 3 トラックの検算は `sagemath/check/` にある（47 ディレクトリ）。企画 `outputs/paper-plans/001_finite_N_decidable_unsolved.md` は据え置きである。

### 道具

- 構造化テキストの入力言語はリポジトリ直下のシステム（`structured-latex/`）を使い、このプロジェクト固有の `habitat`・`realEscape`・`verification`・`lean` を型と実行時検査で強制する。
  生成器は PDF にも住処と ℝ 脱出を印字する。Typst は `_old/typst/` へ退避済み。
- `npm run check` の 47 段の検査（被覆・残り段数・閉じる前提・本文の規約・参照の腐り・日英の対応など）。
- `lean/scripts/check-no-sorry.sh` の依存公理の確認は、一時ファイルを `mktemp` の X 付きの雛形で作る（2026-12-09。X の無い `-t` の雛形は GNU の mktemp で落ち、Linux では依存公理の確認まで届かなかった）。
- このプロジェクトの 7 スキル（`skills/integrable-lattice-*`）は構造化テキストを前提にし、番号・記号での管理をやめてある（gap-map のセルキーだけ例外。上の「決めていないこと」）。
