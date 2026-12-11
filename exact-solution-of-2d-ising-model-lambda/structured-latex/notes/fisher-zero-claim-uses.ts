/**
 * 章「Fisher 零点と双対性」の主張が、後のどこで何のために使われるかの注記。
 * 主張の中身でも証明の根拠でもないので本文の主張文から外して置く。
 */
import { defineNotes, math, paragraph, ref } from "../schema.ts";

export default defineNotes([
  {
    id: "note_fisher_zero_claim_rational_square_ne_double_square_use",
    targets: ["claim_rational_square_ne_double_square"],
    title: { text: "有理数の平方が二倍の平方にならないことの使い道" },
    body: [
      paragraph([
        "後のセクションの三分律で、表示の組 ",
        math(String.raw`(a,b)\in\mathbb{Q}\times\mathbb{Q}`),
        " の符号が混合する場合（正錐 ",
        ref("def_quadratic_positive_cone"),
        " の第二条件・第三条件）を扱うとき、",
        math(String.raw`b\ne0`),
        " のもとで ",
        math(String.raw`a\cdot a`),
        " と ",
        math(String.raw`2\cdot(b\cdot b)`),
        " の大小の比較が「小さい」「大きい」の 2 つの場合で尽くされる（等しい場合が起きない）ことの根拠として使う。",
      ]),
    ],
  },
  {
    id: "note_fisher_zero_claim_rational_square_lt_implies_lt_use",
    targets: ["claim_rational_square_lt_implies_lt"],
    title: { text: "非負有理数の平方の大小から大小を取り出すことの使い道" },
    body: [
      paragraph([
        "後のセクションの「正錐と加法の両立」で、正錐（",
        ref("def_quadratic_positive_cone"),
        "）の第二条件・第三条件を満たす元どうしの和を扱うとき、二つの平方の大小",
        "（例えば ",
        math(String.raw`\bigl(2\cdot(b\cdot b')\bigr)\cdot\bigl(2\cdot(b\cdot b')\bigr)<(a\cdot a')\cdot(a\cdot a')`),
        "）から積そのものの大小（",
        math(String.raw`2\cdot(b\cdot b')<a\cdot a'`),
        "）を取り出す根拠として使う。",
      ]),
    ],
  },
]);
