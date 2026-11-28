// 本文のブロックと具体版の宣言を突き合わせ、一対一でない箇所を一行ずつ標準出力へ書く。check.sh から呼ばれる。
//
// 使い方: node compare.ts <Dependencies.lean の書き出し lean.tsv> <本文の content/chapters ディレクトリ> <件数の書き出し先>
//
// 複素行列版イジングの論文の同じ検査（exact-solution-of-2d-ising-model/lean/scripts/text-and-concrete-one-to-one/compare.ts）と
// 同じたどり方で比べる。違いは、ブロックと具体版の宣言の対応を、本文の欄 `lean` ではなく docstring の本文のラベルで取ることである。
//
// 本文の側: 数えるブロックは定義・主張・定理である。ブロックが根拠として引くブロックは、証明と主張の中の参照の宛先である
//   （読み方は ../text-blocks.ts）。比べるのは引かれたブロックのうち主張と定理だけで、定義は比べない。
// ブロックと具体版の宣言の対応: 具体版の宣言の docstring に最初に現れる本文のラベルのブロックを、その宣言が形式化するブロックとする
//   （../text-blocks.ts の blockOfDocstring）。一つのブロックに宣言が二つ以上あれば（Step ごとの宣言、加法と乗法を分けた宣言）、全てが起点になる。
// Lean の側: 主張・定理のブロック B について、B の宣言から証明の依存をたどる。たどった宣言が
//   ・B 以外のブロックの宣言なら、そのブロックを Lean の証明が使うブロックに数え、その先はたどらない。
//   ・B の宣言か、どのブロックの宣言でもない具体版の定理（証明の中の補題）なら、その証明の中へ進む。
//   ・それ以外（どのブロックの宣言でもない具体版の定義、必要十分版・導出の宣言）は、使ったことに数えず、たどらない。
//   したがって、本文が引く主張と同じ内容を証明の中の補題として作り直したものは、その主張を使ったことにならない。
//   ブロックの性質を述べる補題を別のブロックのラベルの下に置いたもの（定義のブロックのラベルを docstring に持つ定理など）は、
//   そのブロックを使ったことになる。直すなら docstring か本文の引き方を合わせる。
//
// 書き出す行（タブ区切り）:
//   NO_CONCRETE_DECLARATION  <ブロック>             docstring で名指す具体版の宣言が無い定義・主張・定理
//                                                   （../label-correspondence-exceptions.ts の withoutDeclaration に理由つきで載せた定義を除く）
//   CITED_ONLY_IN_TEXT       <ブロック>  <引くブロック>  本文の証明か主張が引くのに、具体版の証明が使わない主張・定理
//   USED_ONLY_IN_LEAN        <ブロック>  <使うブロック>  具体版の証明が使うのに、本文の証明も主張も引かない主張・定理
// 後の二つは、具体版の宣言を持つ主張・定理のブロックについてだけ出す。
import { readFileSync, writeFileSync } from "node:fs";

import { withoutDeclaration } from "../label-correspondence-exceptions.ts";
import { blockOfDocstring, claimKinds, readTextBlocks, type TextBlock } from "../text-blocks.ts";

const [leanTsv, chaptersDir, countsPath] = process.argv.slice(2);
if (!leanTsv || !chaptersDir || !countsPath) {
  console.error("使い方: node compare.ts <lean.tsv> <content/chapters ディレクトリ> <件数の書き出し先>");
  process.exit(2);
}

const { blocks, blockOfLabel } = await readTextBlocks(chaptersDir);

type Decl = { name: string; theorem: boolean; concrete: boolean; block?: TextBlock; uses: string[] };
const decls = new Map<string, Decl>();
const pendingUses: Array<[string, string]> = [];
for (const line of readFileSync(leanTsv, "utf8").split("\n")) {
  if (!line) continue;
  const cols = line.split("\t");
  if (cols[0] === "DECL") {
    const [, name, , kind, concrete, doc = ""] = cols;
    if (decls.has(name)) {
      console.error(`NG: 同じ名前の宣言が二つある（private の宣言の名前が重なった）: ${name}`);
      process.exit(2);
    }
    const isConcrete = concrete === "1";
    decls.set(name, {
      name,
      theorem: kind === "theorem",
      concrete: isConcrete,
      block: isConcrete ? blockOfDocstring(doc, blockOfLabel) : undefined,
      uses: [],
    });
  } else if (cols[0] === "USES") {
    pendingUses.push([cols[1], cols[2]]);
  } else {
    console.error(`NG: 読めない行: ${line}`);
    process.exit(2);
  }
}
for (const [a, b] of pendingUses) decls.get(a)?.uses.push(b);

const exempt = new Set(withoutDeclaration.flatMap((e) => e.labels));

const startsOf = new Map<TextBlock, Decl[]>();
for (const d of decls.values()) {
  if (!d.concrete || !d.block) continue;
  const a = startsOf.get(d.block) ?? [];
  a.push(d);
  startsOf.set(d.block, a);
}

/** ブロック B に対応する具体版の宣言の証明がたどって使う、B 以外のブロック。 */
function usedBlocks(b: TextBlock, starts: Decl[]): Set<TextBlock> {
  const used = new Set<TextBlock>();
  const seen = new Set<string>();
  const stack = [...starts];
  while (stack.length > 0) {
    const d = stack.pop()!;
    if (seen.has(d.name)) continue;
    seen.add(d.name);
    for (const un of d.uses) {
      const u = decls.get(un);
      if (!u || !u.concrete) continue;
      if (u.block && u.block !== b) {
        used.add(u.block);
        continue;
      }
      if (u.theorem) stack.push(u);
    }
  }
  return used;
}

const rows: string[] = [];
let withConcrete = 0;
let compared = 0;
let matched = 0;
for (const b of blocks) {
  const starts = startsOf.get(b) ?? [];
  if (starts.length === 0) {
    if (!b.labels.some((l) => exempt.has(l))) rows.push(`NO_CONCRETE_DECLARATION\t${b.name}`);
    continue;
  }
  withConcrete++;
  if (!claimKinds.has(b.kind)) continue;
  compared++;
  const cited = new Set<string>();
  for (const l of b.cites) {
    const c = blockOfLabel.get(l);
    if (c && c !== b && claimKinds.has(c.kind)) cited.add(c.name);
  }
  const used = new Set<string>();
  for (const c of usedBlocks(b, starts)) if (claimKinds.has(c.kind)) used.add(c.name);
  let same = true;
  for (const c of cited) if (!used.has(c)) { rows.push(`CITED_ONLY_IN_TEXT\t${b.name}\t${c}`); same = false; }
  for (const c of used) if (!cited.has(c)) { rows.push(`USED_ONLY_IN_LEAN\t${b.name}\t${c}`); same = false; }
  if (same) matched++;
}

for (const r of rows.sort()) console.log(r);
writeFileSync(
  countsPath,
  [
    `本文の定義・主張・定理のブロック\t${blocks.length}`,
    `具体版の宣言を持つブロック\t${withConcrete}`,
    `比べた主張・定理\t${compared}`,
    `引く主張と使う主張が一致する主張・定理\t${matched}`,
  ].join("\n") + "\n",
);
