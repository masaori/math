// 具体版の宣言のうち、本文の定理（kind が theorem のブロック）のどれの依存にも入らないものを書き出す。check.sh から呼ばれる。
//
// 使い方: node connection.ts <Graph.lean の書き出し graph.tsv> <本文の content/chapters ディレクトリ>
//
// 起点は、本文の定理のブロックに docstring で対応する具体版の宣言の全てである（対応の規則は ../text-blocks.ts の blockOfDocstring）。
// 起点から EDGE を推移的にたどり、COUNTED の宣言のうち届かないものを書き出す。
// 書き出す行（タブ区切り）:
//   THEOREM  <定理のブロック>  <起点にした宣言の数>   定理ごとの起点（数が 0 なら、その定理に対応する具体版の宣言が無い）
//   UNCONNECTED  <宣言>                              どの定理の依存にも入らない具体版の宣言
//   TOTAL  <数えた具体版の宣言の数>
import { readFileSync } from "node:fs";

import { blockOfDocstring, readTextBlocks } from "../text-blocks.ts";

const [graphTsv, chaptersDir] = process.argv.slice(2);
if (!graphTsv || !chaptersDir) {
  console.error("使い方: node connection.ts <graph.tsv> <content/chapters ディレクトリ>");
  process.exit(2);
}

const { blocks, blockOfLabel } = await readTextBlocks(chaptersDir);
const counted = new Set<string>();
const edges = new Map<string, string[]>();
const declsOfBlock = new Map<string, string[]>();
for (const line of readFileSync(graphTsv, "utf8").split("\n")) {
  if (!line) continue;
  const cols = line.split("\t");
  if (cols[0] === "COUNTED") counted.add(cols[1]);
  else if (cols[0] === "EDGE") {
    const a = edges.get(cols[1]) ?? [];
    a.push(cols[2]);
    edges.set(cols[1], a);
  } else if (cols[0] === "DOC") {
    const b = blockOfDocstring(cols[2] ?? "", blockOfLabel);
    if (b) {
      const a = declsOfBlock.get(b.name) ?? [];
      a.push(cols[1]);
      declsOfBlock.set(b.name, a);
    }
  } else {
    console.error(`NG: 読めない行: ${line}`);
    process.exit(2);
  }
}

const out: string[] = [];
const starts: string[] = [];
for (const b of blocks) {
  if (b.kind !== "theorem") continue;
  const ds = (declsOfBlock.get(b.name) ?? []).filter((d) => counted.has(d));
  out.push(`THEOREM\t${b.name}\t${ds.length}`);
  starts.push(...ds);
}
const reached = new Set<string>();
const stack = [...starts];
while (stack.length > 0) {
  const n = stack.pop()!;
  if (reached.has(n)) continue;
  reached.add(n);
  for (const d of edges.get(n) ?? []) if (!reached.has(d)) stack.push(d);
}
for (const n of [...counted].sort()) if (!reached.has(n)) out.push(`UNCONNECTED\t${n}`);
out.push(`TOTAL\t${counted.size}`);
console.log(out.join("\n"));
