#!/usr/bin/env bash
# 作業ツリーにまだビルド済みの成果物（.lake/build）が無いとき、同じマシンの別の作業ツリーで
# 最も新しく全体がビルドされた .lake/build を取り込む。use-shared-dependencies.sh の後、lake build の前に打つ。
#
# 使い方:
#   cd exact-solution-of-2d-ising-model-lambda/lean && bash scripts/use-shared-dependencies.sh \
#     && bash scripts/seed-build-from-other-worktrees.sh && lake build
#
# lake は各モジュールの入力のハッシュ（.trace）が一致するときだけ成果物を使い、一致しなければ
# 作り直す。取り込んだ成果物が別のコミットのものでも、変わったモジュールとその下流だけが作り直される。
#
# 成果物（.olean・.ilean・.c など）は写さずに hard link にする。写し元と同じ実体を指すので、
# ディスクを使わず、lean が読み込む .olean のページキャッシュも作業ツリーどうしで分け合う。
# lake はモジュールを作り直すとき、古い成果物を消してから新しいファイルに書く（Lake の
# Module.buildLean が compileLeanModule の前に clearOutputArtifacts を呼ぶ）ので、どちらの作業ツリーの
# 作り直しも、もう片方の成果物を書き換えない。
# .trace・.hash・.setup.json は lake がその場で上書きするので、hard link にせず実体を写す。
# 依存ディレクトリと違いディレクトリごとの symlink にしないのも、同じ理由である。
#
# 写し元は、作業ツリーの外の置き場（save-build-cache.sh が残す）と、同じリポジトリの作業ツリー（git worktree list が挙げるもの）の、同じプロジェクトの lean/.lake/build
# のうち、ライブラリの根のモジュール（Ising2DLambda.olean）が在り、lean/ に未コミットの変更が無いもの、つまり全体を一度作り終えたものである。
# 根のモジュールは全てのモジュールを import するので、最後に作られる。作りかけの作業ツリーを選ぶと、
# 足りない分を lake build が一から作ることになる。その中で根の .olean が最も新しいものを選ぶ。
# 写し元が取り込んでいる最中にビルドしていると、.trace が成果物より古いまま残ることがある。
# .trace より新しい成果物を持つモジュールは .trace ごと消し、lake に作り直させる。
#
# 終了コード 0 = 取り込んだ、または取り込む必要が無い、または写し元が無い（lake build が一から作る）。
set -euo pipefail

cd "$(dirname "$0")/.."
here="$(pwd -P)"
built=".lake/build/lib/lean/Ising2DLambda"
root_olean=".lake/build/lib/lean/Ising2DLambda.olean"

if [ -d "$built" ]; then
  echo "OK: .lake/build は既に在る（取り込まない）"
  exit 0
fi

best=""
best_time=0
# この lean/ の、作業ツリーの根からの相対パス。別の作業ツリーでも同じ相対パスに在る。
relative="$(git rev-parse --show-prefix)"
relative="${relative%/}"
while IFS= read -r worktree; do
  candidate="$worktree/$relative"
  [ -f "$candidate/$root_olean" ] || continue
  [ "$(cd "$candidate" && pwd -P)" = "$here" ] && continue
  # lean/ に未コミットの変更を持つ作業ツリーは写し元にしない。そうした作業ツリーから取り込んだ成果物が
  # 取り込み先のソースと合わない（ソースに在る宣言が .olean に無い）のに、lake build が全て最新と答えた。
  [ -z "$(git -C "$candidate" status --porcelain -- . 2>/dev/null)" ] || continue
  t="$(stat -c %Y "$candidate/$root_olean" 2>/dev/null)" || continue
  if [ "$t" -gt "$best_time" ]; then
    best="$candidate"
    best_time="$t"
  fi
done < <(git worktree list --porcelain | sed -n 's/^worktree //p')

# 作業ツリーの外の置き場（save-build-cache.sh が、全体のビルドと五つの検査が通った成果物を残す）も候補にする。
# 作業ツリーは回が終わると消え、ほかの作業ツリーがビルドの途中なら、写し元が一つも無くなる。
cache="${ISING2D_LAMBDA_BUILD_CACHE:-$HOME/.cache/masaori-math/ising2d-lambda-lake-build}"
if [ -f "$cache/$root_olean" ]; then
  t="$(stat -c %Y "$cache/$root_olean" 2>/dev/null)" || t=0
  if [ "$t" -gt "$best_time" ]; then
    best="$cache"
    best_time="$t"
  fi
fi

if [ -z "$best" ]; then
  echo "OK: 写し元が無い（lake build が一から作る）"
  exit 0
fi

tmp="$here/.lake/build.seed.$$"
rm -rf "$tmp"
mkdir -p "$tmp"
# Lake の Module.clearOutputArtifacts が作り直しの前に消す成果物だけを hard link にする。
artifacts=(-name '*.olean' -o -name '*.olean.server' -o -name '*.olean.private' -o -name '*.ilean'
  -o -name '*.ir' -o -name '*.c' -o -name '*.bc' -o -name '*.ltar')
# hard link を張れない（写し元が別のファイルシステムに在る）ものは、実体を写す。
# 写し元の作業ツリーが途中で消えても、取り込めたファイルだけで続ける（足りない分は lake が作る）。
(cd "$best/.lake/build" && find . -type f \( "${artifacts[@]}" \) -print0 \
  | xargs -0 -r cp -l --parents -t "$tmp") 2>/dev/null \
  || (cd "$best/.lake/build" && find . -type f \( "${artifacts[@]}" \) -print0 \
    | xargs -0 -r cp -an --parents -t "$tmp") 2>/dev/null || true
(cd "$best/.lake/build" && find . -type f ! \( "${artifacts[@]}" \) -print0 \
  | xargs -0 -r cp -a --parents -t "$tmp") 2>/dev/null || true
rm -rf .lake/build
mv "$tmp" .lake/build

# .trace より新しい成果物を持つモジュールは、書きかけの恐れがあるので .trace を消す。
removed=0
while IFS= read -r -d '' trace; do
  base="${trace%.trace}"
  for artifact in "$base".olean "$base".ilean "$base".c "$base".o; do
    if [ -e "$artifact" ] && [ "$artifact" -nt "$trace" ]; then
      rm -f "$trace"
      removed=$((removed + 1))
      break
    fi
  done
done < <(find .lake/build -name '*.trace' -print0)

echo "OK: $best の .lake/build を取り込んだ（成果物は hard link。書きかけの恐れで作り直させるモジュール $removed 件）"
