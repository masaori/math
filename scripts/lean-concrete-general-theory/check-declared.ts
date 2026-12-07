// 宣言した一般論の一覧（<プロジェクト>/lean/declared-general-theory.txt）の各行の人手のラベルが、
// 本文（<プロジェクト>/structured-latex/content/*.ts）に在り、そのブロックの主張が「定義せずに用いる」と
// 明示していることを確かめる。三列目（宣言の名前）は任意で、在れば空でないことだけを確かめる
// （宣言が実在して接頭辞を使うことは、check.sh が使用の書き出しと突き合わせて確かめる）。check.sh から呼ばれる。
//
// 使い方: node check-declared.ts <宣言の一覧> <本文の content ディレクトリ> <接頭辞の一覧>
import { readFileSync, readdirSync } from "node:fs";
import { join, resolve } from "node:path";

const [declaredPath, contentDir, prefixesPath] = process.argv.slice(2);
const phrase = "定義せずに用いる";

const prefixes = new Set(
  readFileSync(prefixesPath, "utf8").split("\n").map((l) => l.trim()).filter((l) => l && !l.startsWith("#")),
);

function text(node: unknown): string {
  if (node == null) return "";
  if (typeof node === "string") return node;
  if (Array.isArray(node)) return node.map(text).join("");
  if (typeof node === "object") return Object.values(node as Record<string, unknown>).map(text).join("");
  return "";
}

// ブロックは配列の直下にも、節の木（defineSection の elementGroup の focus など）の中にも在るので、入れ子を辿って集める。
const blocks = new Map<string, unknown>();
const visited = new Set<object>();
function collect(node: unknown): void {
  if (node == null || typeof node !== "object" || visited.has(node)) return;
  visited.add(node);
  const b = node as { labels?: unknown; statement?: unknown };
  if (Array.isArray(b.labels) && "statement" in b) {
    for (const l of b.labels) if (typeof l === "string") blocks.set(l, b.statement);
  }
  for (const v of Array.isArray(node) ? node : Object.values(node)) collect(v);
}
for (const f of readdirSync(contentDir).filter((f) => f.endsWith(".ts")).sort()) {
  collect(Object.values(await import(resolve(join(contentDir, f)))));
}

let ng = 0;
for (const line of readFileSync(declaredPath, "utf8").split("\n")) {
  const t = line.trim();
  if (!t || t.startsWith("#")) continue;
  const [prefix, label, declaration, ...rest] = t.split("\t");
  if (!prefix || !label || rest.length > 0 || declaration === "") {
    console.error(`NG: 「接頭辞<TAB>ラベル」か「接頭辞<TAB>ラベル<TAB>宣言の名前」の形でない行: ${t}`);
    ng++;
    continue;
  }
  if (!prefixes.has(prefix)) {
    console.error(`NG: 一般論の接頭辞の一覧に無い接頭辞: ${prefix}`);
    ng++;
  }
  if (!blocks.has(label)) {
    console.error(`NG: 本文に無いラベル: ${label}（${prefix}）`);
    ng++;
    continue;
  }
  if (!text(blocks.get(label)).includes(phrase)) {
    console.error(`NG: ラベル ${label} の主張が「${phrase}」と明示していない（${prefix}）`);
    ng++;
  }
}
process.exit(ng === 0 ? 0 : 1);
