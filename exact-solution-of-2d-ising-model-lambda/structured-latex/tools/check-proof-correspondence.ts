#!/usr/bin/env node
/** 本文の証明中の主張引用と、具体版から到達する登録済み主張の差分を照合する。 */
import { readFileSync } from "node:fs";

type Entry = { id: string; kind: string; labels: string[]; concrete: string[]; citations: string[]; statementCitations: string[] };
type Trace = { id: string; kind: string; labels: string[]; concrete: string[]; used: string[]; usedMathlibTheorems: string[]; usedMathlibNormalizationTheorems: string[] };

const [citationsPath, tracedPath, ledgerPath, mathlibAllowedPath, mathlibLedgerPath, mode] = process.argv.slice(2);
if (!citationsPath || !tracedPath || !ledgerPath || !mathlibAllowedPath || !mathlibLedgerPath ||
    (mode !== undefined && mode !== "--print" && mode !== "--print-mathlib")) {
  throw new Error("使い方: node check-proof-correspondence.ts <引用 JSON> <追跡 JSON> <差分台帳 TSV> <省略可能な定理 TSV> <mathlib 差分台帳 TSV> [--print|--print-mathlib]");
}

const entries = JSON.parse(readFileSync(citationsPath, "utf8")) as Entry[];
const traces = JSON.parse(readFileSync(tracedPath, "utf8")) as Trace[];
if (entries.length !== traces.length) throw new Error("引用と追跡のブロック数が違います");

const allowedReasons = new Set(["四則・分配則・移項", "等号と論理", "有限和・有限積の項ごとの書き換え"]);
const allowedMathlib = new Map<string, string>();
for (const line of readFileSync(mathlibAllowedPath, "utf8").trimEnd().split("\n").filter(Boolean)) {
  const [name, reason, extra] = line.split("\t");
  if (!name || !reason || extra !== undefined || !allowedReasons.has(reason)) {
    throw new Error(`省略可能な定理の行が不正です: ${line}`);
  }
  if (allowedMathlib.has(name)) throw new Error(`省略可能な定理が重複しています: ${name}`);
  allowedMathlib.set(name, reason);
}

const canonical = new Map<string, string>();
const definitions = new Set<string>();
for (const entry of entries) {
  if (!entry.labels[0]) throw new Error(`${entry.id} に主ラベルがありません`);
  for (const label of entry.labels) {
    if (canonical.has(label)) throw new Error(`ラベルが重複しています: ${label}`);
    canonical.set(label, entry.labels[0]);
    if (entry.kind === "definition") definitions.add(entry.labels[0]);
  }
}

const differences: string[] = [];
const mathlibDifferences = new Set<string>();
const seenAllowedMathlib = new Set<string>();
let withoutConcrete = 0;
let matched = 0;
for (let i = 0; i < entries.length; i++) {
  const entry = entries[i]!;
  const trace = traces[i]!;
  if (!Array.isArray(trace.usedMathlibTheorems)) {
    throw new Error(`${trace.id} の mathlib 定理の直接依存が抽出されていません`);
  }
  const expectedNormalization = trace.usedMathlibTheorems.filter((name) =>
    name.startsWith("Mathlib.Tactic.Ring.") || name.startsWith("Mathlib.Meta.NormNum."));
  if (!Array.isArray(trace.usedMathlibNormalizationTheorems) ||
      JSON.stringify(trace.usedMathlibNormalizationTheorems) !== JSON.stringify(expectedNormalization)) {
    throw new Error(`${trace.id} の計算整理の補題の分類が不正です`);
  }
  if (entry.id !== trace.id || entry.kind !== trace.kind || JSON.stringify(entry.labels) !== JSON.stringify(trace.labels) ||
      JSON.stringify(entry.concrete) !== JSON.stringify(trace.concrete)) {
    throw new Error(`引用と追跡の登録が一致しません: ${entry.id} / ${trace.id}`);
  }
  if (entry.kind === "definition") continue;
  if (entry.concrete.length === 0) {
    withoutConcrete++;
    continue;
  }
  for (const theorem of trace.usedMathlibTheorems) {
    if (theorem.includes("\t") || theorem.includes("\n")) throw new Error(`不正な定理名: ${theorem}`);
    if (allowedMathlib.has(theorem)) seenAllowedMathlib.add(theorem);
    else mathlibDifferences.add(`${entry.labels[0]}\t${theorem}`);
  }
  const referenced = [...entry.citations, ...entry.statementCitations.filter((label) => definitions.has(canonical.get(label) ?? ""))];
  const paper = new Set(referenced.filter((label) => canonical.has(label)).map((label) => canonical.get(label)!));
  const lean = new Set(trace.used);
  const before = differences.length;
  for (const label of lean) {
    if (!canonical.has(label)) throw new Error(`${entry.id} の Lean 依存先が登録されていません: ${label}`);
  }
  for (const label of paper) if (!lean.has(label)) differences.push(`PAPER_ONLY\t${entry.labels[0]}\t${label}`);
  for (const label of lean) if (!paper.has(label)) differences.push(`LEAN_ONLY\t${entry.labels[0]}\t${label}`);
  if (differences.length === before) matched++;
}
differences.sort();
for (const name of allowedMathlib.keys()) {
  if (!seenAllowedMathlib.has(name)) throw new Error(`使用されなくなった省略可能な定理: ${name}`);
}
const actual = differences.join("\n") + (differences.length ? "\n" : "");
const actualMathlibLines = [...mathlibDifferences].sort();
const actualMathlib = actualMathlibLines.join("\n") + (actualMathlibLines.length ? "\n" : "");
if (mode === "--print") {
  process.stdout.write(actual);
} else if (mode === "--print-mathlib") {
  process.stdout.write(actualMathlib);
} else {
  const expected = readFileSync(ledgerPath, "utf8");
  if (actual !== expected) {
    const actualSet = new Set(differences);
    const expectedSet = new Set(expected.trimEnd().split("\n").filter(Boolean));
    const added = differences.filter((line) => !expectedSet.has(line));
    const stale = [...expectedSet].filter((line) => !actualSet.has(line));
    throw new Error(`一対一の差分台帳が一致しません（未登録 ${added.length} 件、解消済み ${stale.length} 件）\n` +
      [...added.map((line) => `+ ${line}`), ...stale.map((line) => `- ${line}`)].join("\n"));
  }
  const paperOnly = differences.filter((line) => line.startsWith("PAPER_ONLY\t")).length;
  console.log(`一対一の差分台帳は一致しています（完全一致 ${matched} 件、論文側のみ ${paperOnly} 行、Lean 側のみ ${differences.length - paperOnly} 行、具体版未登録 ${withoutConcrete} 件）。`);
  const expectedMathlib = readFileSync(mathlibLedgerPath, "utf8");
  if (actualMathlib !== expectedMathlib) {
    const expectedLines = new Set(expectedMathlib.trimEnd().split("\n").filter(Boolean));
    const actualLines = new Set(actualMathlibLines);
    const added = actualMathlibLines.filter((line) => !expectedLines.has(line));
    const stale = [...expectedLines].filter((line) => !actualLines.has(line));
    throw new Error(`mathlib の直接依存の台帳が一致しません（未登録 ${added.length} 件、解消済み ${stale.length} 件）\n` +
      [...added.map((line) => `+ ${line}`), ...stale.map((line) => `- ${line}`)].slice(0, 30).join("\n"));
  }
  console.log(`mathlib の直接依存の台帳は一致しています（省略可能な定理 ${allowedMathlib.size} 件、台帳 ${actualMathlibLines.length} 行）。`);
  const mathlibUses = traces.filter((trace) => trace.kind !== "definition").reduce((sum, trace) => sum + trace.usedMathlibTheorems.length, 0);
  const normalizationUses = traces.filter((trace) => trace.kind !== "definition").reduce((sum, trace) => sum + trace.usedMathlibNormalizationTheorems.length, 0);
  console.log(`具体版の証明と補助定理による mathlib 定理の直接依存は ${mathlibUses} 件です（計算整理の証明用補題 ${normalizationUses} 件、残り ${mathlibUses - normalizationUses} 件。台帳の行は本文との照合が残る）。`);
}
