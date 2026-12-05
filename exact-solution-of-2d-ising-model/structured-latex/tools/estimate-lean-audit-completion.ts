#!/usr/bin/env node
/**
 * Lean の点検の直しの研究管理の記録（docs/tasks/lean-audit-research-management-log.md）の表「件数」から、
 * 四つの観点（分離・繋がり・未定義の記号・一対一）ごとの一日の減りと、件数が零になる見込みの日を出す。
 *
 * 研究管理は、この出力を毎回そのまま報告と記録に使う。見込みを回ごとに別の数え方で出すと、
 * 前回の見込みから早まったか遅れたかを比べられないので、出し方をここに固定する。
 *
 * - 記録の時刻: 表「件数」の日付の欄の「YYYY-MM-DD HH:MM」（日本時間）。時刻の無い行は、研究管理が
 *   一日一回 15:13 に動いていた間の記録なので、その日の 15:13 とみなす。
 * - 一日の減り: 今回の記録より 24 時間以上前の記録のうち最も新しいもの（無ければ最も古い記録）から
 *   今回までの減りを、その間の日数（時間を 24 で割った値）で割る。研究管理は 4 時間ごとに数えるので、
 *   前々回（8 時間前）を基準にすると一単位の出入りで大きく振れる。24 時間の幅は、判断の基準と同じ幅である。
 * - 観点の見込みの日: 今回の記録の時刻に「残り ÷ 一日の減り」の日数を足した日（日本時間）。
 *   残りが零ならその日。一日の減りが零以下なら見込みを出さない。
 * - 全体の見込みの日: 四つの観点の見込みの日のうち最も遅い日。ゴールラインは四つが全て零になることなので、
 *   最も遅い観点が全体を決める。一つでも見込みを出せない観点があれば、全体の見込みも出さない。
 * - 前回の見込みからの変化: 一つ前の記録で同じ計算をした全体の見込みの日との差。
 * - 目標（--target YYYY-MM-DD）: その日の終わり（日本時間）までに零にするのに要る観点ごとの一日の減りと、
 *   いまの一日の減りとの比。
 *
 * 使い方: node structured-latex/tools/estimate-lean-audit-completion.ts [--table] [--target YYYY-MM-DD]
 *   --table を付けると、記録の表「終わる見込み」の全ての行を出す（一日の減りの基準の記録がある回から）。
 */

import { readFileSync } from "node:fs";
import { join } from "node:path";

import { structuredLatexDir } from "./content-modules.ts";

const logPath = join(structuredLatexDir, "..", "docs", "tasks", "lean-audit-research-management-log.md");

const ASPECTS = ["分離", "繋がり", "未定義の記号", "一対一"] as const;
type Aspect = (typeof ASPECTS)[number];

type MeasurementRecord = { label: string; at: number; counts: Record<Aspect, number> };

const DAY_MS = 24 * 60 * 60 * 1000;

function leadingInteger(cell: string): number {
  const match = cell.trim().match(/^[\d,]+/);
  if (match === null) throw new Error(`件数の欄が数で始まっていない: ${cell}`);
  return Number(match[0].replaceAll(",", ""));
}

function readRecords(): MeasurementRecord[] {
  const lines = readFileSync(logPath, "utf8").split("\n");
  const start = lines.findIndex((line) => line.trim() === "## 件数");
  if (start < 0) throw new Error(`節「件数」が無い: ${logPath}`);
  const records: MeasurementRecord[] = [];
  for (const line of lines.slice(start + 1)) {
    if (line.startsWith("## ")) break;
    if (!line.startsWith("| 20")) continue;
    // 列は 日付・読解終点のコミット・分離・繋がり・未定義の記号・一対一・和・差 の順。
    const [dateCell, , separation, connection, undefinedSymbols, oneToOne] = line.split("|").slice(1, -1);
    if (
      dateCell === undefined ||
      separation === undefined ||
      connection === undefined ||
      undefinedSymbols === undefined ||
      oneToOne === undefined
    ) {
      throw new Error(`表「件数」の行の欄が足りない: ${line}`);
    }
    // 時刻つきの欄は「YYYY-MM-DD HH:MM」だけで、後ろに何も続かない。時刻の無い欄は日付の後に注記が続いてよい。
    const match = dateCell.trim().match(/^(\d{4}-\d{2}-\d{2})(?: ([01]\d|2[0-3]):([0-5]\d)$|(?![ T]\d)|$)/);
    if (match === null) throw new Error(`日付の欄が読めない: ${dateCell}`);
    const [, date, hour, minute] = match;
    const time = hour === undefined ? undefined : `${hour}:${minute}`;
    const at = Date.parse(`${date}T${time ?? "15:13"}:00+09:00`);
    if (!Number.isFinite(at)) throw new Error(`日付の欄が読めない: ${dateCell}`);
    const previous = records[records.length - 1];
    if (previous !== undefined && previous.at >= at) throw new Error(`記録の時刻が進んでいない: ${previous.label} → ${dateCell}`);
    records.push({
      label: time === undefined ? date! : `${date} ${time}`,
      at,
      counts: {
        分離: leadingInteger(separation),
        繋がり: leadingInteger(connection),
        未定義の記号: leadingInteger(undefinedSymbols),
        一対一: leadingInteger(oneToOne),
      },
    });
  }
  return records;
}

const JST_MS = 9 * 60 * 60 * 1000;

/** 時刻（ミリ秒）の日本時間の日付 YYYY-MM-DD。 */
function jstDate(at: number): string {
  return new Date(at + JST_MS).toISOString().slice(0, 10);
}

/** 二つの日付（YYYY-MM-DD）の間の日数。 */
function daysBetween(from: string, to: string): number {
  return Math.round((Date.parse(`${to}T00:00:00Z`) - Date.parse(`${from}T00:00:00Z`)) / DAY_MS);
}

type AspectEstimate = { remaining: number; perDay: number; completion: string | null };
type Estimate = {
  record: MeasurementRecord;
  base: MeasurementRecord;
  aspects: Record<Aspect, AspectEstimate>;
  completion: string | null;
  slowest: Aspect[];
};

/** 一日の減りの基準の記録: 24 時間以上前の記録のうち最も新しいもの。無ければ最も古い記録。 */
function baseIndex(records: MeasurementRecord[], index: number): number | null {
  const now = records[index]!;
  for (let i = index - 1; i >= 0; i--) if (records[i]!.at <= now.at - DAY_MS) return i;
  return index > 0 ? 0 : null;
}

function estimateAt(records: MeasurementRecord[], index: number): Estimate | null {
  if (index < 0 || index >= records.length) return null;
  const now = records[index]!;
  const b = baseIndex(records, index);
  if (b === null) return null;
  const before = records[b]!;
  const span = (now.at - before.at) / DAY_MS;
  if (span <= 0) throw new Error(`記録の時刻が進んでいない: ${before.label} → ${now.label}`);
  const aspects = {} as Record<Aspect, AspectEstimate>;
  for (const aspect of ASPECTS) {
    const remaining = now.counts[aspect];
    const perDay = (before.counts[aspect] - remaining) / span;
    const completion =
      remaining === 0 ? jstDate(now.at) : perDay > 0 ? jstDate(now.at + (remaining / perDay) * DAY_MS) : null;
    aspects[aspect] = { remaining, perDay, completion };
  }
  const completions = ASPECTS.map((aspect) => aspects[aspect].completion);
  const completion = completions.includes(null)
    ? null
    : (completions as string[]).reduce((latest, date) => (date > latest ? date : latest));
  const slowest =
    completion === null
      ? ASPECTS.filter((aspect) => aspects[aspect].completion === null)
      : ASPECTS.filter((aspect) => aspects[aspect].completion === completion);
  return { record: now, base: before, aspects, completion, slowest };
}

function monthDay(date: string): string {
  const [, month, day] = date.split("-").map(Number);
  return `${month}/${day}`;
}

function formatDate(date: string, reference: string): string {
  return date.slice(0, 4) === reference.slice(0, 4) ? monthDay(date) : `${date.slice(0, 4)}/${monthDay(date)}`;
}

function formatPerDay(perDay: number): string {
  const rounded = Math.round(perDay * 10) / 10;
  if (rounded === 0) return "0";
  return rounded > 0 ? `−${rounded.toLocaleString("en-US")}` : `+${(-rounded).toLocaleString("en-US")}`;
}

function formatChange(current: Estimate, previous: Estimate | null): string {
  if (current.completion === null) return "見込みを出せない";
  if (previous === null || previous.completion === null) return "前回は見込みを出せなかった";
  const shift = daysBetween(previous.completion, current.completion);
  const from = formatDate(previous.completion, jstDate(current.record.at));
  if (shift < 0) return `前回の ${from} から ${-shift} 日早まった`;
  if (shift > 0) return `前回の ${from} から ${shift} 日遅れた`;
  return `前回の ${from} から変わらない`;
}

const records = readRecords();
const targetIndex = process.argv.indexOf("--target");
const target = targetIndex >= 0 ? process.argv[targetIndex + 1] : undefined;
if (targetIndex >= 0 && (target === undefined || !/^\d{4}-\d{2}-\d{2}$/.test(target)))
  throw new Error(`--target の後に YYYY-MM-DD が無い: ${target}`);
if (target !== undefined && process.argv.includes("--table")) throw new Error("--target と --table は一緒に使えない");

if (process.argv.includes("--table")) {
  console.log(`| 日付 | ${ASPECTS.join(" | ")} | 全体 | 前回の見込みからの変化 |`);
  console.log(`|---|${ASPECTS.map(() => "---|").join("")}---|---|`);
  for (let index = 1; index < records.length; index++) {
    const current = estimateAt(records, index);
    if (current === null) continue;
    const today = jstDate(current.record.at);
    const cells = ASPECTS.map((aspect) => {
      const { perDay, completion } = current.aspects[aspect];
      return `${completion === null ? "見込みなし" : formatDate(completion, today)}（一日 ${formatPerDay(perDay)}）`;
    });
    const overall =
      current.completion === null
        ? `見込みなし（${current.slowest.join("・")}が減っていない）`
        : `${formatDate(current.completion, today)}（${current.slowest.join("・")}）`;
    console.log(
      `| ${current.record.label} | ${cells.join(" | ")} | ${overall} | ${formatChange(current, estimateAt(records, index - 1))} |`,
    );
  }
} else {
  const index = records.length - 1;
  const current = estimateAt(records, index);
  if (current === null) {
    console.log("一日の減りの基準になる記録が無いので、見込みを出せない");
  } else {
    const today = jstDate(current.record.at);
    console.log(`記録 ${current.record.label} の時点（一日の減りの基準は記録 ${current.base.label}）`);
    const targetDays =
      target === undefined ? null : (Date.parse(`${target}T24:00:00+09:00`) - current.record.at) / DAY_MS;
    for (const aspect of ASPECTS) {
      const { remaining, perDay, completion } = current.aspects[aspect];
      const required =
        targetDays === null
          ? ""
          : remaining === 0
            ? `、目標 ${formatDate(target!, today)} まで済み`
            : targetDays <= 0
              ? `、目標 ${formatDate(target!, today)} を過ぎた`
              : `、目標 ${formatDate(target!, today)} に要る一日 ${formatPerDay(remaining / targetDays)}（いまの ${
                  perDay > 0 ? `${(Math.round(((remaining / targetDays) / perDay) * 10) / 10).toLocaleString("en-US")} 倍` : "減りが無い"
                }）`;
      console.log(
        `${aspect}: 残り ${remaining.toLocaleString("en-US")}、一日 ${formatPerDay(perDay)}、見込み ${
          completion === null ? "なし" : formatDate(completion, today)
        }${required}`,
      );
    }
    console.log(
      `全体: 見込み ${current.completion === null ? "なし" : formatDate(current.completion, today)}、決めている観点 ${current.slowest.join("・")}、${formatChange(current, estimateAt(records, index - 1))}`,
    );
  }
}
