/**
 * 章「固有値の代数性」の主張が、後のどこで何のために使われるかの注記。
 * 証明の根拠ではないので本文の証明から外して置く（証明の引用は根拠だけにする）。
 */
import { defineNotes, math, paragraph, ref } from "../schema.ts";

export default defineNotes([
  {
    id: "note_algebraic_eigenvalue_claim_row_config_shift_iterate_injective_use",
    targets: ["claim_row_config_shift_iterate_injective"],
    title: { text: "反復した巡回シフトの単射性の使い道" },
    body: [
      paragraph([
        "この主張は、次の ",
        ref("claim_row_config_orbit_card"),
        " で反復の回数が相異なるところでは行く先も相異なることを言うために使う。",
      ]),
    ],
  },
  {
    id: "note_algebraic_eigenvalue_claim_row_config_orbit_card_use",
    targets: ["claim_row_config_orbit_card"],
    title: { text: "軌道の元の個数の使い道" },
    body: [
      paragraph([
        "軌道の元の個数を最小周期で書いたこの等式は、シフト行列の特性多項式を次のセクションで軌道ごとの因子 ",
        math(String.raw`t^{|O(\tau)|}-1`),
        " の積へ分解するときに使う。",
        ref("claim_row_config_minimal_period_divides_L"),
        " と合わせると各軌道の元の個数が ",
        math(String.raw`L`),
        " の約数になるので、各因子が ",
        math(String.raw`t^{L}-1`),
        " を割り切ることが言える。",
      ]),
    ],
  },
  {
    id: "note_algebraic_eigenvalue_claim_orbit_min_ne_use",
    targets: ["claim_orbit_min_ne"],
    title: { text: "相異なる軌道の最小元の使い道" },
    body: [
      paragraph([
        "この主張は、軌道の相異なる 2 つ組に向きを与えるために使う。",
        ref("claim_cross_orbit_inversions_even"),
        " が与える偶数性は軌道の対を 1 つ指定したときのものであり、",
        ref("claim_inversion_count_orbit_decomposition"),
        " の ",
        math(String.raw`|\mathrm{Inv}^{\ne}(\varphi)|`),
        " を数えるには、",
        math(String.raw`(O,O')`),
        " と ",
        math(String.raw`(O',O)`),
        " を 2 度数えないように順序対の全体を半分に分ける必要がある。",
        math(String.raw`\mu`),
        " が相異なる軌道に相異なる行配位を与えるので、",
        math(String.raw`\mu(O)\prec\mu(O')`),
        " かどうかでその分割ができる。",
      ]),
    ],
  },
  {
    id: "note_algebraic_eigenvalue_claim_orbit_gluing_restriction_use",
    targets: ["claim_orbit_gluing_restriction"],
    title: { text: "貼り合わせの各軌道への制限の使い道" },
    body: [
      paragraph([
        "この主張と ",
        ref("claim_orbit_restriction_bijective"),
        "、",
        ref("claim_orbit_restriction_determines"),
        " を合わせると、軌道を保つ置換 ",
        math(String.raw`\varphi\in\mathfrak{S}^{\mathcal{O}}_L`),
        " へその制限の組 ",
        math(String.raw`O\mapsto\varphi\!\restriction_{O}`),
        " を対応させる写像が ",
        math(String.raw`\mathfrak{S}^{\mathcal{O}}_L`),
        " から ",
        math(String.raw`\mathfrak{A}_L`),
        " への全単射であることが分かる。この対応が ",
        math(String.raw`\mathfrak{A}_L`),
        " に値を取ること（各 ",
        math(String.raw`O`),
        " で ",
        math(String.raw`\varphi\!\restriction_{O}`),
        " が ",
        math(String.raw`O`),
        " から ",
        math(String.raw`O`),
        " への全単射であること）は ",
        ref("claim_orbit_restriction_bijective"),
        " が、単射であることは ",
        ref("claim_orbit_restriction_determines"),
        " が、全射であることはこの主張が与える（",
        math(String.raw`\alpha\in\mathfrak{A}_L`),
        " に対して ",
        math(String.raw`\mathrm{gl}(\alpha)`),
        " が逆像である）。この 1 対 1 対応が、次のセクションで ",
        math(String.raw`\chi_U`),
        " の和を軌道ごとの積へ組み替えるときの土台になる。",
      ]),
    ],
  },
]);
