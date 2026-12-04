import { defineNotes, math, paragraph } from "../schema.ts";

export default defineNotes([
  {
    id: "note_transfer_matrix_definition_row_configuration_count",
    targets: ["def_row_configuration"],
    title: { text: "行配位の個数" },
    body: [
      paragraph([
        "本文の定義から退避した等式である。本文のどの証明も引かないので、定義には有限性だけを残した。",
      ]),
      paragraph([
        math(String.raw`|R_L|=2^{L}`),
        "。",
        math(String.raw`\mathbb{Z}/L\mathbb{Z}`),
        " の元の個数が ",
        math(String.raw`L`),
        " で、その各元に独立に 2 通りの値を割り当てるためである。",
      ]),
    ],
  },
  {
    id: "note_transfer_matrix_definition_row_family_count",
    targets: ["def_row_family"],
    title: { text: "行配位の族の個数" },
    body: [
      paragraph([
        "本文の定義から退避した等式である。本文のどの証明も引かないので、定義には有限性だけを残した。",
      ]),
      paragraph([
        math(String.raw`|C_L|=\bigl(2^{L}\bigr)^{L}=2^{L^2}`),
        "。",
        math(String.raw`\mathbb{Z}/L\mathbb{Z}`),
        " の ",
        math(String.raw`L`),
        " 個の元それぞれに ",
        math(String.raw`R_L`),
        " の ",
        math(String.raw`2^{L}`),
        " 通りを独立に割り当てるためである。",
      ]),
    ],
  },
  {
    id: "note_transfer_matrix_definition_row_broken_counts_bound",
    targets: ["def_intra_row_broken_count", "def_inter_row_broken_count"],
    title: { text: "行内破れ数と行間破れ数の上界" },
    body: [
      paragraph([
        "本文の定義から退避した不等式である。本文のどの証明も引かないので、定義には ",
        math(String.raw`\mathbb{N}`),
        " の元であることだけを残した。",
      ]),
      paragraph([
        math(String.raw`0\le b_{\mathrm{h}}(\tau)\le L`),
        "、",
        math(String.raw`0\le b_{\mathrm{v}}(\tau,\tau')\le L`),
        "。どちらも ",
        math(String.raw`\mathbb{Z}/L\mathbb{Z}`),
        " の部分集合の元の個数だからである。",
      ]),
    ],
  },
]);
