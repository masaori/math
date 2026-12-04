#!/usr/bin/env node
/**
 * 本文で主定理（`standing: "mainTheorem"`）を宣言したブロックの欄 `lean:` の名前を、一行に一つ書き出す。
 * Lean の点検「繋がり」の検査（`lean/scripts/connection-to-goal-theorems/`）が起点を取るために読む。
 * 具体版・必要十分版・導出の振り分けは検査の側（Connection.lean）が、数える宣言と同じ分類で行う。
 */
import { loadContentFiles } from "./content-modules.ts";

type Block = {
  id: string;
  standing?: string;
  lean?: readonly string[];
};

const files = await loadContentFiles();
const blocks = files.flatMap(({ blocks }) => blocks) as Block[];
const mainTheorems = blocks.filter((block) => block.standing === "mainTheorem");
if (mainTheorems.length === 0) throw new Error("主定理を宣言したブロックが一つも無い");
const lines: string[] = [];
for (const block of mainTheorems) {
  if ((block.lean ?? []).length === 0) throw new Error(`主定理 ${block.id} に欄 lean が無い`);
  for (const name of block.lean ?? []) lines.push(`${block.id}\t${name}`);
}
process.stdout.write(`${lines.join("\n")}\n`);
