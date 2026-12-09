# SageMath による厳密計算検証

証明本文（`structured-latex/content/`）の式変形を**一行ずつ**機械に確かめさせる層。
[docs/context/証明の書き方.md](../../docs/context/証明の書き方.md) の四層検証の第 2 層。

## 規約

- **検証は厳密計算で行う。** `ZZ` / `QQ` / `QQbar` / `ZZ['x']` と素因数分解を使う。
  浮動小数点は $\mathbb{R}$ 脱出を含む量を確認するときだけ使い、使ったら `overview.md` に理由を書く。
  本文がその章で $\mathbb{R}$ へ脱出していないなら、検証側にも脱出を持ち込まない。
- **1 つの検証ディレクトリは 1 つの対象ラベルに対応する。** `overview.md` の冒頭で
  `**対象ラベル**: \`<label>\`` の形で宣言する。ラベルと content の対応は
  `node sagemath/tools/verify-check-linkage.ts` が機械検証する。
- **ディレクトリ名に連番を付けない**（リポジトリ直下 [CLAUDE.md](../../CLAUDE.md)）。
  内容が分かる名前を付ける（例: `partition-polynomial-coefficient-sum`）。
- **検証が失敗したら本文を直す。** 検証を主張に合わせて緩めない。失敗の記録は消さず
  `overview.md` に残す（実際、辺の定義の穴はこの層が検出した）。
- 共通定義は `_shared/defs.sage` に置き、**本文の定義ラベルと 1 対 1 で対応させる**。
- **保存した証明書や assert が番号で指す並び（連立の行・列）は、Python の版に依らずに決める。**
  `frozenset` の `<` は包含の半順序なので、`frozenset` を含む値を鍵を付けずに `sorted` すると、並びが
  `sorted` の実装で決まり、Python 3.12 と 3.13 以降で違う。番号はそのとき別の行を指し、検査が落ちる。
  新しく並べるときは全順序の鍵を付ける（辺の集合なら、昇順のタプルにして比べる）。既に番号で指されている
  並びは、並びそのものを記録して使う（一辺二の鍵の並びは
  `archive/parity-identity-incident-pair-vertex-locality/side-two-fiber-key-order.json`）。
- **下流の検算から再利用されるディレクトリは、`construction.sage`（再利用する厳密構成）と
  `check.sage`（観測の出力と assertion）に分ける。下流は `construction.sage` だけを読む。**
  以前は `check.sage` が上流の `check.sage` を読んでいたため、弧署名の検算を一本走らせるだけで
  先行 36 本の assertion が毎回再実行され、読み込みだけで 13 分かかっていた（実測 2026-09-05。
  自動ループの tick はこれで 2700 秒の上限に当たり exit 124 で落ちた）。分けたあとは
  同じ連鎖の読み込みが 2 分 44 秒である。
  - `construction.sage` に **関数の外の `assert` と `print` を置かない**。関数の中の `assert`
    （well-defined 性の番人）はそのまま残す。
  - `check.sage` は自分の `construction.sage` を（直接か、同じディレクトリのファイルを経て）読む。
    **ほかのディレクトリからは `construction.sage` だけを読み**、`check.sage`・`_prelude.sage`・
    行ごとの `check_*.sage` など構成以外のファイルは読まない。構成が同じディレクトリのファイルを
    読むなら、そのファイルにも関数の外の `assert` と `print` を置かない。
  - 構成へ移した文にもとから `assert` が付いていた場合は、その文を原文のまま `check.sage` へも
    置いて回す。**assertion を減らさない**（先行検算は `check.sage` に全数残す）。このとき構成でも
    足し込む累算器は `check.sage` で初期化し直す。
  - 上流のパスは、`load` する式の中に文字列で書く（`sagemath/check/<名前>/construction.sage`、
    `os.path.join(..., '..', '<名前>', 'construction.sage')`、`Path(...).parent.parent / '<名前>' / 'construction.sage'`）。
    上の階層を辿ったパスを変数に入れて別の式で使うことと、f 文字列で組み立てることはしない。
    検査は実行せずに字句から読み込み先を決めるので、決められない書き方は違反として落ちる。
  - `_shared/` の共通定義にも関数の外の `assert` と `print` を置かない。
  - この規約が守られているかは `bash scripts/verify-upstream-load-and-roadmap.sh` が、`check/` の全ての
    検算と、そこから読まれる `archive/` の構成について機械検査する（検査器そのものの回帰試験は
    `bash scripts/test-verify-upstream-load-and-roadmap.sh`）。

## 構成

```text
sagemath/
├── _shared/defs.sage   # 本文の定義に 1 対 1 対応する共通定義
├── check/<対象名>/     # overview.md（対象ラベルと結果）＋ check.sage
│                       # 下流から読まれるものは construction.sage（構成）も持つ
└── tools/verify-check-linkage.ts  # 検証 ↔ 証明 の対応の機械検証
```

## 実行

```sh
f=$PWD/sagemath/check/<対象名>/check.sage; sage -c "__file__='$f'; load('$f')"
node sagemath/tools/verify-check-linkage.ts
```

`sage <ファイル>` で起動すると、SageMath の版によって `__file__` が SageMath 本体のファイルを指し、
`__file__` から読み込み先を作る検算が準備のファイルを見つけられずに落ちる。上のように `__file__` を渡して `load` する。
各 `overview.md` の実行の節に `sage <ファイル>` と書いてあっても、この形で起動する。
