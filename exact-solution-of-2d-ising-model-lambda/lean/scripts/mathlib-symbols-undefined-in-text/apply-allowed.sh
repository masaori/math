#!/usr/bin/env bash
# 許可の一覧に足した記号の行を、未定義の記号の台帳から消す。Lean のビルドも記号の書き出しも要らない。
#
# 使い方（lean/ で。本文を読むので structured-latex で pnpm install を済ませておく）:
#   bash scripts/mathlib-symbols-undefined-in-text/apply-allowed.sh
#
# 台帳の行「具体版の宣言<TAB>記号」は、check.sh の書き出しのうち許可の一覧に無い記号の行と一致させてある。
# 書き出しは Lean の環境だけで決まるので、Lean を変えずに許可の一覧へ記号を足しただけなら、check.sh をやり直した結果は
# 「台帳から、足した記号の行を除いたもの」に等しい。この道具はその差だけを台帳へ写す。
# Lean のファイルを変えた回は、この道具では足りない（新しい使用を拾えない）。check.sh を打つ。
#
# 終了コード 0 = 許可の一覧が正しく、台帳を書き直した。1 = 許可の一覧に誤りがある（台帳は変えない）。
set -euo pipefail

here="$(cd "$(dirname "$0")" && pwd)"
cd "$here/../.."

allowed=mathlib-symbols-defined-or-declared-in-text.txt
ledger=mathlib-symbols-undefined-in-text-ledger.txt
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

if ! node "$here/check-allowed.ts" "$allowed" ../structured-latex/content; then
  echo "NG: 許可の一覧（$allowed）に誤りがある。台帳は変えない" >&2
  exit 1
fi

{ grep -v -e '^#' -e '^$' "$allowed" || true; } | cut -f1 | LC_ALL=C sort -u > "$tmp/allowed.txt"
before="$(grep -v -c -e '^#' -e '^$' "$ledger" || true)"
awk -F'\t' 'FILENAME == ARGV[1] { ok[$1] = 1; next } /^#/ || /^$/ || !($2 in ok) { print }' \
  "$tmp/allowed.txt" "$ledger" > "$tmp/ledger.txt"
mv "$tmp/ledger.txt" "$ledger"
after="$(grep -v -c -e '^#' -e '^$' "$ledger" || true)"
echo "未定義の記号の台帳: $before → $after 行"
