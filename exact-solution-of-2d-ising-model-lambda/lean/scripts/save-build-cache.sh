#!/usr/bin/env bash
# 全体のビルドと五つの検査が通った .lake/build を、作業ツリーの外の置き場へ残す。
# seed-build-from-other-worktrees.sh は、別の作業ツリーに全体を作り終えた成果物が無いとき、ここから取り込む。
# 作業ツリーは回が終わると消えるので、置き場が無いと、次の回は lake build を一から回すことになる。
#
# 使い方: check-after-build.sh が、五つの検査が全て通った後に打つ。手で打つときも、lake build と五つの検査が
# 通った後に打つ。
#
# lean/ に未コミットの変更があるときは残さない（取り込み先のソースと成果物が合わなくなる）。
# 成果物は hard link にし、.trace など lake がその場で上書きするファイルは実体を写す（seed の決まりと同じ）。
# 置き場は新しいディレクトリに作ってから入れ替える。入れ替えの途中に取り込まれても、足りない分は lake が作る。
#
# 終了コード 0 = 残した、または残さなかった（理由を表示する）。
set -euo pipefail

cd "$(dirname "$0")/.."
cache="${ISING2D_LAMBDA_BUILD_CACHE:-$HOME/.cache/masaori-math/ising2d-lambda-lake-build}"
root_olean=".lake/build/lib/lean/Ising2DLambda.olean"

if [ ! -f "$root_olean" ]; then
  echo "OK: 全体のビルドが無いので残さない"
  exit 0
fi
if [ -n "$(git status --porcelain -- . 2>/dev/null)" ]; then
  echo "OK: lean/ に未コミットの変更があるので残さない"
  exit 0
fi

mkdir -p "$(dirname "$cache")"
tmp="$cache.tmp.$$"
rm -rf "$tmp"
mkdir -p "$tmp/.lake/build"
artifacts=(-name '*.olean' -o -name '*.olean.server' -o -name '*.olean.private' -o -name '*.ilean'
  -o -name '*.ir' -o -name '*.c' -o -name '*.bc' -o -name '*.ltar')
(cd .lake/build && find . -type f \( "${artifacts[@]}" \) -print0 \
  | xargs -0 -r cp -l --parents -t "$tmp/.lake/build") 2>/dev/null \
  || (cd .lake/build && find . -type f \( "${artifacts[@]}" \) -print0 \
    | xargs -0 -r cp -an --parents -t "$tmp/.lake/build")
(cd .lake/build && find . -type f ! \( "${artifacts[@]}" \) -print0 \
  | xargs -0 -r cp -a --parents -t "$tmp/.lake/build")
git rev-parse HEAD > "$tmp/commit"

old="$cache.old.$$"
[ -d "$cache" ] && mv "$cache" "$old"
mv "$tmp" "$cache"
rm -rf "$old"
echo "OK: .lake/build を $cache に残した（$(cat "$cache/commit")）"
