// 本文のブロックの読み方と、Lean の宣言の docstring から本文のブロックを決める規則。
// 繋がりの検査（connection-to-theorems/）と一対一の検査（text-and-concrete-one-to-one/）が使う。
import { readdirSync } from "node:fs";
import { join, resolve } from "node:path";

export type TextBlock = {
  /** ブロックの名前（ラベルの最初のもの）。 */
  name: string;
  kind: string;
  labels: string[];
  /** 証明（proof）と主張（statement）の中の参照（ref ノードと \blkref{…}）の宛先のラベル。 */
  cites: Set<string>;
};

/** 数えるブロックの種類。 */
export const countedKinds: ReadonlySet<string> = new Set(["definition", "claim", "theorem"]);
export const claimKinds: ReadonlySet<string> = new Set(["claim", "theorem"]);

function collectRefs(node: unknown, out: Set<string>): void {
  if (typeof node === "string") {
    for (const m of node.matchAll(/\\blkref\{([^}]+)\}/g)) out.add(m[1]);
    return;
  }
  if (Array.isArray(node)) {
    for (const x of node) collectRefs(x, out);
    return;
  }
  if (node !== null && typeof node === "object") {
    const o = node as Record<string, unknown>;
    if (o.type === "ref" && typeof o.target === "string") out.add(o.target);
    for (const v of Object.values(o)) collectRefs(v, out);
  }
}

/** 本文の章のファイル（content/chapters/*.ts）から、定義・主張・定理のブロックを読む。 */
export async function readTextBlocks(chaptersDir: string): Promise<{ blocks: TextBlock[]; blockOfLabel: Map<string, TextBlock> }> {
  const blocks: TextBlock[] = [];
  const blockOfLabel = new Map<string, TextBlock>();
  const seenIds = new Set<string>();
  for (const f of readdirSync(chaptersDir).filter((f) => f.endsWith(".ts")).sort()) {
    const mod = await import(resolve(join(chaptersDir, f)));
    for (const v of Object.values(mod)) {
      if (!Array.isArray(v)) continue;
      for (const b of v as Array<{ id?: string; labels?: string[]; kind?: string; proof?: unknown; statement?: unknown }>) {
        if (!b || typeof b !== "object" || !Array.isArray(b.labels) || b.labels.length === 0) continue;
        if (!countedKinds.has(b.kind ?? "")) continue;
        if (seenIds.has(b.id ?? "")) continue;
        seenIds.add(b.id ?? "");
        const cites = new Set<string>();
        collectRefs(b.proof ?? [], cites);
        collectRefs(b.statement ?? [], cites);
        const tb: TextBlock = { name: b.labels[0], kind: b.kind!, labels: [...b.labels], cites };
        blocks.push(tb);
        for (const l of b.labels) blockOfLabel.set(l, tb);
      }
    }
  }
  return { blocks, blockOfLabel };
}

/**
 * docstring の中でバッククォートで囲んだ語のうち、最初に現れる本文のラベルのブロック。
 * この論文の具体版の docstring は「本文 `<ラベル>`：…」で始まり、その宣言が形式化するブロックを最初に名指す
 * （lean/README.md の「各宣言の docstring に、対応する本文のラベルを書く」、verify-label-correspondence.ts の検査 1）。後ろに出るラベルは根拠として引いたブロックである。
 */
export function blockOfDocstring(doc: string, blockOfLabel: Map<string, TextBlock>): TextBlock | undefined {
  for (const m of doc.matchAll(/`([^`]+)`/g)) {
    const b = blockOfLabel.get(m[1].trim());
    if (b) return b;
  }
  return undefined;
}
