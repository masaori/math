#!/usr/bin/env bash
# 具体版の宣言が全て、本文の定理（主定理と系の定理）のどれかの依存に入っていることを確かめる
# （docs/tasks/proof-runbook.md の「Lean の点検の四つの観点」の「繋がり」）。
#
# 使い方（lean/ で lake build の後。本文を読むので structured-latex で pnpm install を済ませておく）:
#   bash scripts/connection-to-theorems/check.sh
#
# 依存の書き出しは Graph.lean、起点の決め方と届いたかの判定は connection.ts にある。
# 既に在る、届かない具体版の宣言は lean/unconnected-concrete-declarations-ledger.txt に一行ずつ載せる。
#   - 台帳に無い、届かない宣言が現れたら落ちる（繋がらない具体版を新しく足さない）。
#   - 台帳にあるのに届くようになった行（または消えた宣言の行）が残っていたら落ちる（直したら同じ回に台帳から消す）。
#   - 本文の定理のうち、対応する具体版の宣言を持たないものがあれば落ちる。
# 台帳の行は減らすだけにする。行を足して通すことはしない。
#
# 終了コード 0 = 台帳と一致。1 = 新しく繋がらない宣言、消し忘れた台帳の行、または具体版の無い定理がある。
set -euo pipefail

here="$(cd "$(dirname "$0")" && pwd)"
cd "$here/../.."

if ! command -v lake >/dev/null 2>&1; then
  if [ -x "$HOME/.elan/bin/lake" ]; then
    PATH="$HOME/.elan/bin:$PATH"
    export PATH
  else
    echo "NG: lake が見つからない（elan を導入し PATH を通すこと）" >&2
    exit 1
  fi
fi

ledger=unconnected-concrete-declarations-ledger.txt
work=.lake/connection-to-theorems
dump="$work/graph.tsv"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

mkdir -p "$work"
rm -f "$dump" "$work/unconnected.tsv"
lake env lean "$here/Graph.lean"
[ -f "$dump" ] || { echo "NG: 依存の書き出しが作られなかった" >&2; exit 1; }
node "$here/connection.ts" "$dump" ../structured-latex/content/chapters > "$work/unconnected.tsv"

awk -F'\t' '$1 == "UNCONNECTED" { print $2 }' "$work/unconnected.tsv" | LC_ALL=C sort -u > "$tmp/now.txt"
total="$(awk -F'\t' '$1 == "TOTAL" { print $2 }' "$work/unconnected.tsv")"
if [ -f "$ledger" ]; then
  { grep -v -e '^#' -e '^$' "$ledger" || true; } | LC_ALL=C sort -u > "$tmp/ledger.txt"
else
  : > "$tmp/ledger.txt"
fi

new="$(LC_ALL=C comm -23 "$tmp/now.txt" "$tmp/ledger.txt")"
stale="$(LC_ALL=C comm -13 "$tmp/now.txt" "$tmp/ledger.txt")"
missing="$(awk -F'\t' '$1 == "THEOREM" && $3 == 0 { print $2 }' "$work/unconnected.tsv")"

echo "CliffordMatrixIsomorphism: 本文の定理: $(grep -c $'^THEOREM\t' "$work/unconnected.tsv" || true)"
echo "CliffordMatrixIsomorphism: 数えた具体版の宣言: $total"
echo "CliffordMatrixIsomorphism: どの定理の依存にも入らない具体版の宣言: $(wc -l < "$tmp/now.txt" | tr -d ' ')"

status=0
if [ -n "$missing" ]; then
  echo "NG: 対応する具体版の宣言（docstring がそのラベルを最初に名指す宣言）を持たない本文の定理がある:" >&2
  printf '%s\n' "$missing" >&2
  status=1
fi
if [ -n "$new" ]; then
  echo "NG: 台帳に無い、どの定理の依存にも入らない具体版の宣言がある:" >&2
  printf '%s\n' "$new" >&2
  status=1
fi
if [ -n "$stale" ]; then
  echo "NG: 定理の依存に入るようになったか、消えた宣言の台帳の行がある（$ledger から消す）:" >&2
  printf '%s\n' "$stale" >&2
  status=1
fi
[ "$status" -eq 0 ] && echo "OK: どの定理の依存にも入らない具体版の宣言は台帳と一致する"
exit "$status"
