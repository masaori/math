import { defineNotes, displayMath, math, paragraph, ref } from "../schema.ts";

export default defineNotes([
  {
    id: "note_thermodynamic_limit_def_constant_plus_configuration_archived",
    targets: ["def_open_rectangle_constant_plus_configuration"],
    title: { text: "参照用: 全て正の定数配位（本文から退避）" },
    body: [
      paragraph(["旧定義「全て正の定数配位」。どの主定理の証明も引かないので本文に置かない。引いていたのは、本文から退避した「全て正の定数配位の破れボンド数は零である」と「分配多項式の臨界点での値は正錐の元である」だけである。開境界の側は自分の定数配位（開境界長方形の全て正の定数配位）を使う。"]),
      paragraph(["Lean の具体版・導出・必要十分版は lean/archive/fisher-zero-unused-claims/ConstantPlusConfiguration.lean、SageMath の検算は sagemath/archive/partition-value-ge-one-at-positive-rational に保管した。以下は本文にあったときの文と証明である。"]),
      paragraph([
                      "各 ",
                      math(String.raw`L\in\mathbb{N}`),
                      "、",
                      math(String.raw`L\ge1`),
                      " に対し、",
                      math(String.raw`\sigma_{+}:V_L\to\{+1,-1\}`),
                      " を、すべての頂点 ",
                      math(String.raw`v\in V_L`),
                      " に ",
                      math(String.raw`+1`),
                      " を割り当てる定数写像とする。写像なので ",
                      math(String.raw`\sigma_{+}\in\Sigma_L`),
                      " である（",
                      ref("def_configuration"),
                      "）。",
                    ]),
                    paragraph([
                      "直後の主張と、Fisher 零点と双対性の章の臨界点での値の正錐への所属の証明がこの配位を引くので、参照できるようここで定義として独立させる。",
                      "有限集合の上の写像だけで書ける定義で、実数体は使わない。",
                    ]),
    ],
  },
  {
    id: "note_thermodynamic_limit_claim_constant_plus_breaks_no_bond_archived",
    targets: ["def_open_rectangle_constant_plus_configuration"],
    title: { text: "参照用: 全て正の定数配位の破れボンド数は零である（本文から退避）" },
    body: [
      paragraph(["旧主張「全て正の定数配位の破れボンド数は零である」。どの主定理の証明も引かないので本文に置かない。引いていたのは、本文から退避した「分配多項式の臨界点での値は正錐の元である」だけである。"]),
      paragraph(["Lean の具体版・導出・必要十分版は lean/archive/fisher-zero-unused-claims/ConstantPlusConfiguration.lean、SageMath の検算は sagemath/archive/partition-value-ge-one-at-positive-rational に保管した。以下は本文にあったときの文と証明である。"]),
      paragraph([
                      "各 ",
                      math(String.raw`L\in\mathbb{N}`),
                      "、",
                      math(String.raw`L\ge1`),
                      " に対し、",
                      math(String.raw`b(\sigma_{+})=0`),
                      " である（",
                      math(String.raw`\sigma_{+}`),
                      " は ",
                      "「全て正の定数配位」",
                      "、",
                      math(String.raw`b`),
                      " は ",
                      ref("def_broken_bond_count"),
                      "）。",
                    ]),
      paragraph(["旧証明。"]),
      displayMath(String.raw`\begin{aligned}
b(\sigma_{+})
&=\bigl|\bigl\{\,e\in E_L \;\bigm|\; \sigma_{+}(\partial_0(e))\ne\sigma_{+}(\partial_1(e))\,\bigr\}\bigr|
&&(\because\ \text{破れボンド数の定義 }\blkref{def_broken_bond_count})\\
&=\bigl|\bigl\{\,e\in E_L \;\bigm|\; +1\ne+1\,\bigr\}\bigr|
&&(\because\ \text{任意の }v\in V_L\text{ で }\sigma_{+}(v)=+1\text{、}\text{「全て正の定数配位」})\\
&=|\varnothing|
&&(\because\ +1=+1\text{ なので条件を満たす辺の番号は存在しない})\\
&=0
&&(\because\ \text{空集合の元の個数})
\end{aligned}`),
                    paragraph([
                      "証明は有限集合の数え上げだけで書け、実数体は使わない。",
                    ]),
    ],
  },
  {
    id: "note_fisher_zero_claim_positive_cone_nat_mul_archived",
    targets: ["def_quadratic_positive_cone"],
    title: { text: "参照用: 正錐の元の自然数倍は零元または正錐の元である（本文から退避）" },
    body: [
      paragraph(["旧主張「正錐の元の自然数倍は零元または正錐の元である」。どの主定理の証明も引かないので本文に置かない。引いていたのは、本文から退避した「分配多項式の臨界点での値は正錐の元である」だけである。"]),
      paragraph(["Lean の具体版・導出・必要十分版は lean/archive/fisher-zero-unused-claims/PositiveConeNatMul*.lean、SageMath の検算は sagemath/archive/positive-cone-nat-mul に保管した。以下は本文にあったときの文と証明である。"]),
      paragraph([math(String.raw`s\in\overline{\mathbb Q}`), "（", ref("def_algebraic_numbers"), "）を ", math(String.raw`s\cdot s=\iota(2)`), " を満たす元とする（", ref("claim_sqrt_two_exists"), "）。ここで ", math(String.raw`\nu:\mathbb N\hookrightarrow\mathbb Q`), " と ", math(String.raw`\iota:\mathbb Q\hookrightarrow\overline{\mathbb Q}`), " は自然数と有理数の包含である。任意の ", math(String.raw`\xi\in P_s`), "（", ref("def_quadratic_positive_cone"), "、したがって ", math(String.raw`\xi\in Q_s`), "）と ", math(String.raw`c\in\mathbb N`), " に対し、"]),
                          displayMath(String.raw`\iota(\nu(c))\cdot\xi\in Q_s.`),
                          paragraph(["さらに、", math(String.raw`c=0`), " ならこの積は ", math(String.raw`\overline{\mathbb Q}`), " の零元であり、", math(String.raw`1\le c`), " なら ", math(String.raw`\iota(\nu(c))\cdot\xi\in P_s`), " である。積は ", math(String.raw`\overline{\mathbb Q}`), " の乗法、台集合は ", ref("def_quadratic_field_set"), " の意味である。異なる集合の零を ", math(String.raw`0_{\mathbb N},0_{\mathbb Q},0_{\overline{\mathbb Q}}`), " と書き分ける。"]),
                          paragraph(["この主張は、分配多項式の臨界点での値 ", math(String.raw`\sum_m\Omega_L(m)x_c^m`), " の各項を評価するとき、多重度 ", math(String.raw`\Omega_L(m)\in\mathbb N`), " が零の項と正の項を分けて扱う根拠として使う。"]),
      paragraph(["旧証明。"]),
      paragraph([math(String.raw`c=0_{\mathbb N}`), " と ", math(String.raw`1\le c`), " の場合に分ける。自然数の順序では、この二つで全場合を尽くす。"]),
                          paragraph([math(String.raw`c=0_{\mathbb N}`), " の場合。まず積の値は、"]),
                          displayMath(String.raw`\begin{aligned}
\iota(\nu(c))\cdot\xi
&=\iota(\nu(0_{\mathbb N}))\cdot\xi&&\bigl(\because\ c=0_{\mathbb N}\text{ の代入}\bigr)\\
&=\iota(0_{\mathbb Q})\cdot\xi&&\bigl(\because\ \nu\text{ は零を保つ}\bigr)\\
&=0_{\overline{\mathbb Q}}\cdot\xi&&\bigl(\because\ \iota\text{ は零を保つ}\bigr)\\
&=0_{\overline{\mathbb Q}}&&\bigl(\because\ \overline{\mathbb Q}\text{ の零元との積}\bigr)
\end{aligned}`),
                          paragraph(["次に零元が台集合に属することを、係数の組 ", math(String.raw`(0_{\mathbb Q},0_{\mathbb Q})\in\mathbb Q\times\mathbb Q`), " を用いて確かめる。"]),
                          displayMath(String.raw`\begin{aligned}
0_{\overline{\mathbb Q}}
&=0_{\overline{\mathbb Q}}+0_{\overline{\mathbb Q}}&&\bigl(\because\ \text{加法の単位元則}\bigr)\\
&=0_{\overline{\mathbb Q}}+(0_{\overline{\mathbb Q}}\cdot s)&&\bigl(\because\ \text{零元との積}\bigr)\\
&=\iota(0_{\mathbb Q})+(0_{\overline{\mathbb Q}}\cdot s)&&\bigl(\because\ \iota\text{ の零保存を第一項へ代入}\bigr)\\
&=\iota(0_{\mathbb Q})+\iota(0_{\mathbb Q})\cdot s&&\bigl(\because\ \iota\text{ の零保存を第二項の係数へ代入}\bigr)
\end{aligned}`),
                          displayMath(String.raw`\begin{aligned}
0_{\overline{\mathbb Q}}&\in Q_s&&\bigl(\because\ \text{直前の表示と }\blkref{def_quadratic_field_set}\bigr),\\
\iota(\nu(c))\cdot\xi&\in Q_s&&\bigl(\because\ \text{積の零への等式による所属の移し替え}\bigr).
\end{aligned}`),
                          paragraph(["これで零の場合の値と所属の両方を得た。", math(String.raw`1\le c`), " の場合は、"]),
                          displayMath(String.raw`\begin{aligned}
0_{\mathbb N}&<c&&\bigl(\because\ 0_{\mathbb N}<1\le c\text{ と順序の推移律}\bigr),\\
0_{\mathbb Q}&<\nu(c)&&\bigl(\because\ \nu\text{ は自然数の狭義順序を保つ}\bigr),\\
\iota(\nu(c))&\in Q_s&&\bigl(\because\ \text{「正の有理数は正錐の元である」}\text{ を }q=\nu(c)\text{ へ適用}\bigr),\\
\iota(\nu(c))&\in P_s&&\bigl(\because\ \text{「正の有理数は正錐の元である」}\text{ を }q=\nu(c)\text{ へ適用}\bigr),\\
\iota(\nu(c))\cdot\xi&\in Q_s&&\bigl(\because\ \blkref{claim_quadratic_multiplication_mem}\bigr),\\
\iota(\nu(c))\cdot\xi&\in P_s&&\bigl(\because\ \blkref{claim_quadratic_positive_cone_mul_closed}\text{ と二因子の正錐への所属}\bigr)
\end{aligned}`),
                          paragraph(["どちらの場合も積は台集合に属し、零の場合は零元、正の場合は正錐の元である。全過程は自然数の場合分け、有理数の四則と順序、代数的数の加法・乗法だけで閉じ、実数体も複素数体も現れない。"]),
    ],
  },
  {
    id: "note_fisher_zero_claim_critical_partition_value_positive_archived",
    targets: ["def_critical_point", "def_quadratic_positive_cone"],
    title: { text: "参照用: 分配多項式の臨界点での値は正錐の元である（本文から退避）" },
    body: [
      paragraph(["旧主張「分配多項式の臨界点での値は正錐の元である」。どの主定理の証明も引かないので本文に置かない。引いていたのは、本文から退避した「臨界点は Fisher 零点でない」だけである。"]),
      paragraph(["Lean の具体版・導出・必要十分版は lean/archive/fisher-zero-unused-claims/CriticalPartitionValuePositiveCone*.lean、SageMath の検算は sagemath/archive/critical-partition-value-positive-cone に保管した。以下は本文にあったときの文と証明である。"]),
      paragraph([
                          math(String.raw`L\in\mathbb{N}`), "、", math(String.raw`L\ge1`),
                          " とする。有理数の包含準同型を ",
                          math(String.raw`j:\mathbb Q\hookrightarrow\overline{\mathbb Q}`),
                          "（", ref("def_algebraic_numbers"), "）、自然数の包含を ",
                          math(String.raw`\nu:\mathbb N\hookrightarrow\mathbb Q`), " とする。",
                          math(String.raw`s\in\overline{\mathbb{Q}}`),
                          " が ", math(String.raw`s\cdot s=j(2)`), " を満たすとき、臨界点 ",
                          math(String.raw`x_c=j(-1)+s`), "（", ref("def_critical_point"), "）での値は",
                        ]),
                        displayMath(String.raw`Z_L(x_c)=\sum_{m=0}^{2L^2}\Omega_L(m)\,x_c^m\in P_s`),
                        paragraph([
                          "である。したがってこの値は ", math(String.raw`Q_s`),
                          " に属する。和は ", math(String.raw`\overline{\mathbb{Q}}`),
                          " の有限和であり、多項式とその値を区別して ", math(String.raw`Z_L(x_c)`),
                          " と書く。任意の ", math(String.raw`c\in\mathbb N`), " と ",
                          math(String.raw`\xi\in P_s`), " について、自然数倍 ",
                          math(String.raw`c\,\xi`), " は ", math(String.raw`j(\nu(c))\cdot\xi`),
                          " を表す（", "「正錐の元の自然数倍は零元または正錐の元である」", "）。",
                          "特に各項 ", math(String.raw`\Omega_L(m)x_c^m`), " はこの自然数倍である。",
                        ]),
      paragraph(["旧証明。"]),
      paragraph([
                          math(String.raw`\sigma_+\in\Sigma_L`), " を定数正配位（",
                          "「全て正の定数配位」", "）とする。各 ",
                          math(String.raw`n\in\mathbb N`), " に対し ",
                          math(String.raw`S_n:=\sum_{m=0}^{n}\Omega_L(m)x_c^m\in\overline{\mathbb Q}`),
                          " と置く。多重度・破れボンド数・添字・指数とその比較に現れる零と一は自然数であり、",
                          "和の零元は ", math(String.raw`0_{\overline{\mathbb Q}}`),
                          " と書く。まず正の初項を確保する。",
                        ]),
                        displayMath(String.raw`\begin{aligned}
b(\sigma_+)
&=0
&&\bigl(\because\ \text{「全て正の定数配位の破れボンド数は零である」}\bigr)\\
1
&\le\Omega_L(0)
&&\bigl(\because\ \blkref{def_multiplicity}\bigr)\\
x_c
&\in P_s
&&\bigl(\because\ \text{「根 −1+s は正である」}\bigr)\\
x_c^0
&\in P_s
&&\bigl(\because\ \text{「正錐の元の冪は正錐の元である」}\bigr)\\
\Omega_L(0)\,x_c^0
&\in P_s
&&\bigl(\because\ 1\le\Omega_L(0),\ \text{「正錐の元の自然数倍は零元または正錐の元である」}\bigr)
\end{aligned}`),
                        paragraph([
                          math(String.raw`n\in\mathbb N`), " について帰納法を使う。出発点は",
                        ]),
                        displayMath(String.raw`\begin{aligned}
S_0
&=\sum_{m=0}^{0}\Omega_L(m)\,x_c^m
&&\bigl(\because\ S_n\ \text{の定義}\bigr)\\
&=\Omega_L(0)\,x_c^0
&&\bigl(\because\ \text{一項だけの有限和}\bigr)\\
&\in P_s
&&\bigl(\because\ \Omega_L(0)\,x_c^0\in P_s\bigr)
\end{aligned}`),
                        paragraph([
                          "である。任意の ", math(String.raw`n\in\mathbb N`), " に対し ",
                          math(String.raw`S_n\in P_s`), " を仮定する。次項の冪は",
                        ]),
                        displayMath(String.raw`x_c^{n+1}\in P_s
\quad\bigl(\because\ \text{「正錐の元の冪は正錐の元である」}\bigr)`),
                        paragraph([
                          "である（", "「正錐の元の冪は正錐の元である」", "）。",
                          math(String.raw`\Omega_L(n+1)\in\mathbb N`), " なので、零か正かで場合を分ける。",
                          math(String.raw`\Omega_L(n+1)=0`), " の場合は",
                        ]),
                        displayMath(String.raw`\begin{aligned}
S_{n+1}
&=\sum_{m=0}^{n+1}\Omega_L(m)\,x_c^m
&&\bigl(\because\ S_n\text{ の定義}\bigr)\\
&=\sum_{m=0}^{n}\Omega_L(m)\,x_c^m+\Omega_L(n+1)\,x_c^{n+1}
&&\bigl(\because\ \text{有限和の末項を分離}\bigr)\\
&=S_n+\Omega_L(n+1)\,x_c^{n+1}
&&\bigl(\because\ S_n\text{ の定義}\bigr)\\
&=S_n+0\,x_c^{n+1}
&&\bigl(\because\ \Omega_L(n+1)=0\bigr)\\
&=S_n+0_{\overline{\mathbb Q}}
&&\bigl(\because\ \text{「正錐の元の自然数倍は零元または正錐の元である」}\text{ の零の場合}\bigr)\\
&=S_n
&&\bigl(\because\ \text{加法の零元}\bigr)\\
&\in P_s
&&\bigl(\because\ \text{帰納法の仮定}\bigr)
\end{aligned}`),
                        paragraph([
                          "となる。", math(String.raw`1\le\Omega_L(n+1)`), " の場合は、まず",
                        ]),
                        displayMath(String.raw`\Omega_L(n+1)\,x_c^{n+1}\in P_s
\quad\bigl(\because\ \text{「正錐の元の自然数倍は零元または正錐の元である」}\bigr)`),
                        paragraph([
                          "となる（", "「正錐の元の自然数倍は零元または正錐の元である」", "）。したがって",
                        ]),
                        displayMath(String.raw`\begin{aligned}
S_{n+1}
&=\sum_{m=0}^{n+1}\Omega_L(m)\,x_c^m
&&\bigl(\because\ S_n\text{ の定義}\bigr)\\
&=\sum_{m=0}^{n}\Omega_L(m)\,x_c^m+\Omega_L(n+1)\,x_c^{n+1}
&&\bigl(\because\ \text{有限和の末項を分離}\bigr)\\
&=S_n+\Omega_L(n+1)\,x_c^{n+1}
&&\bigl(\because\ S_n\text{ の定義}\bigr)\\
&\in P_s
&&\bigl(\because\ \blkref{claim_quadratic_positive_cone_add_closed}\bigr)
\end{aligned}`),
                        paragraph([
                          "となる（", ref("claim_quadratic_positive_cone_add_closed"), "）。",
                        ]),
                        paragraph([
                          "したがって ", math(String.raw`S_{2L^2}\in P_s`), " である。最後に",
                        ]),
                        displayMath(String.raw`\begin{aligned}
Z_L(x_c)
&=\sum_{m=0}^{2L^2}\Omega_L(m)\,x_c^m
&&\bigl(\because\ \blkref{claim_coefficient_representation}\text{ への代入}\bigr)\\
&=S_{2L^2}
&&\bigl(\because\ S_n\text{ の定義}\bigr)\\
&\in P_s
&&\bigl(\because\ \text{上の帰納法}\bigr)
\end{aligned}`),
                        paragraph([
                          "全過程は自然数の有限和、有理数の四則と順序、および代数的数の加法・乗法だけで閉じ、",
                          "実数体も複素数体も現れない。",
                        ]),
    ],
  },
  {
    id: "note_fisher_zero_claim_critical_point_not_fisher_zero_archived",
    targets: ["def_critical_point", "def_finite_lattice_fisher_zeros"],
    title: { text: "参照用: 臨界点は Fisher 零点でない（本文から退避）" },
    body: [
      paragraph(["旧主張「臨界点は Fisher 零点でない」。どの主定理の証明も引かないので本文に置かない。どの証明からも引かれていなかった。"]),
      paragraph(["Lean の具体版・導出・必要十分版は lean/archive/fisher-zero-unused-claims/CriticalPointNotFisherZero*.lean、SageMath の検算は sagemath/archive/critical-point-not-fisher-zero に保管した。以下は本文にあったときの文と証明である。"]),
      paragraph([
                          math(String.raw`L\in\mathbb{N}`), "、", math(String.raw`L\ge1`),
                          " とする。有理数の包含準同型を ",
                          math(String.raw`j:\mathbb Q\hookrightarrow\overline{\mathbb Q}`),
                          " と書く。", math(String.raw`s\in\overline{\mathbb{Q}}`),
                          "（", ref("def_algebraic_numbers"), "）を ",
                          math(String.raw`s\cdot s=j(2)`),
                          " を満たす元とし（", ref("claim_sqrt_two_exists"), "）、臨界点を ",
                          math(String.raw`x_c=j(-1)+s`),
                          "（", ref("def_critical_point"), "）とする。このとき",
                        ]),
                        displayMath(String.raw`x_c\notin\mathcal{F}_{L}`),
                        paragraph([
                          "が成り立つ（", math(String.raw`\mathcal{F}_{L}`), " は ",
                          ref("def_finite_lattice_fisher_zeros"),
                          "）。すなわち、どの有限格子でも臨界点は分配多項式の根でない。",
                          "有限の ",
                          math(String.raw`L`),
                          " で臨界点に触れることはない。",
                        ]),
      paragraph(["旧証明。"]),
      paragraph([
                          "自然数の包含を ", math(String.raw`\nu:\mathbb N\hookrightarrow\mathbb Q`),
                          " とし、値 ",
                          math(String.raw`\xi:=\sum_{m=0}^{2L^2}j(\nu(\Omega_L(m)))\,x_c^m\in\overline{\mathbb Q}`),
                          " と置く。有限和・積・冪は代数的数体の演算であり、",
                          math(String.raw`m\in\mathbb N`), " である。係数組の零は有理数の零とする。",
                        ]),
                        displayMath(String.raw`\begin{aligned}
\mathrm{Ev}^{F}_{x_c}(Z_L)
&=\mathrm{Ev}^{F}_{x_c}\!\left(\sum_{m=0}^{2L^2}\Omega_L(m)x^m\right)
&&\bigl(\because\ \blkref{claim_coefficient_representation}\bigr)\\
&=\sum_{m=0}^{2L^2}j(\nu(\Omega_L(m)))\,x_c^m
&&\bigl(\because\ \blkref{def_qbar_polynomial_evaluation}\bigr)\\
&=\xi
&&\bigl(\because\ \xi\text{ の定義}\bigr)\\
&\in P_s
&&\bigl(\because\ \text{「分配多項式の臨界点での値は正錐の元である」}\bigr)\\
\xi
&\in Q_s
&&\bigl(\because\ \xi\in P_s,\ \blkref{def_quadratic_positive_cone}\bigr)
\end{aligned}`),
                        paragraph([
                          "組 ", math(String.raw`(a,b):=\mathrm{rep}_s(\xi)\in\mathbb Q\times\mathbb Q`),
                          "（", ref("def_quadratic_representation_map"), "）と置く。背理法のため ",
                          math(String.raw`x_c\in\mathcal F_L`), " と仮定する。",
                        ]),
                        displayMath(String.raw`\begin{aligned}
\mathrm{Ev}^{F}_{x_c}(Z_L)
&=0_{\overline{\mathbb Q}}
&&\bigl(\because\ x_c\in\mathcal F_L,\ \blkref{def_finite_lattice_fisher_zeros}\bigr)\\
\xi
&=\mathrm{Ev}^{F}_{x_c}(Z_L)
&&\bigl(\because\ \text{上の評価等式}\bigr)\\
&=0_{\overline{\mathbb Q}}
&&\bigl(\because\ \text{零点の評価等式}\bigr)\\
\mathrm{rep}_s(\xi)
&=(0,0)
&&\bigl(\because\ \blkref{claim_quadratic_zero_representation}\bigr)\\
(a,b)
&=\mathrm{rep}_s(\xi)
&&\bigl(\because\ (a,b)\text{ の定義}\bigr)\\
&=(0,0)
&&\bigl(\because\ \text{上の零表示}\bigr)
\end{aligned}`),
                        paragraph([
                          ref("def_quadratic_positive_cone"), " の三つの条件を順に否定する。",
                          "以下の零と不等号は有理数体 ", math(String.raw`\mathbb Q`), " のものである。",
                        ]),
                        displayMath(String.raw`\begin{aligned}
\neg\bigl((a,b)\ne(0,0)\bigr)
&&&\bigl(\because\ (a,b)=(0,0)\bigr),\\
a
&=0
&&\bigl(\because\ (a,b)=(0,0)\text{ の第一成分}\bigr),\\
\neg(0<0)
&&&\bigl(\because\ \mathbb Q\text{ の狭義順序の非反射性}\bigr),\\
\neg(0<a)
&&&\bigl(\because\ a=0\text{ を上の否定へ代入}\bigr),\\
\neg(a<0)
&&&\bigl(\because\ a=0\text{ を }\neg(0<0)\text{ へ代入}\bigr).
\end{aligned}`),
                        displayMath(String.raw`\begin{aligned}
\xi
&\notin P_s
&&\bigl(\because\ \text{上の三条件の否定},\ \blkref{def_quadratic_positive_cone}\bigr)\\
\bot
&&&\bigl(\because\ \xi\in P_s\text{ と }\xi\notin P_s\bigr)\\
x_c
&\notin\mathcal F_L
&&\bigl(\because\ \text{背理法}\bigr).
\end{aligned}`),
                        paragraph([
                          "全過程は代数的数の有限和・冪と有理数の順序比較だけで閉じ、",
                          "実数体も複素数体も現れない。",
                        ]),
    ],
  },
  {
    id: "note_zero_pinching_claim_critical_distance_squared_zero_iff_equal_archived",
    targets: ["def_critical_point"],
    title: { text: "参照用: 臨界点への距離の二乗の零性は一致と同値である（本文から退避）" },
    body: [
      paragraph(["旧主張「臨界点への距離の二乗の零性は一致と同値である」。どの主定理の証明も引かないので本文に置かない。どの証明からも引かれていなかった。"]),
      paragraph(["Lean の具体版・導出・必要十分版は lean/archive/fisher-zero-unused-claims/CriticalDistanceSquaredZeroIff*.lean、SageMath の検算は sagemath/archive/critical-distance-squared-zero-iff-equal に保管した。以下は本文にあったときの文と証明である。"]),
      paragraph([
                          math(String.raw`\overline{\mathbb{Q}}`), " の任意の元 ", math(String.raw`\xi`),
                          " について、", math(String.raw`\mathrm{dsq}_{c}(\xi)=0`), "（",
                          ref("def_distance_squared_to_critical_point"), "）と ", math(String.raw`\xi=x_c`),
                          " は同値である。右の等式は ", math(String.raw`\overline{\mathbb{Q}}`),
                          " の中の等式であり、", math(String.raw`x_c\in R`), " は ",
                          ref("claim_critical_point_mem_real_closed"), " による。",
                        ]),
      paragraph(["旧証明。"]),
      paragraph([
                          "準備。", math(String.raw`\xi=a+b\cdot\omega`),
                          " を満たすちょうど 1 つの組 ", math(String.raw`(a,b)\in R\times R`),
                          " を取る（", ref("def_real_closed_subfield"), " の第 4 条件）。",
                          math(String.raw`x_c\in R`), " である（", ref("claim_critical_point_mem_real_closed"),
                          "）。同値の 2 つの向きを別々に示す。",
                        ]),
                        paragraph([
                          "第 1 の向き（", math(String.raw`\xi=x_c`), " ならば ",
                          math(String.raw`\mathrm{dsq}_{c}(\xi)=0`), "）。",
                          math(String.raw`x_c=x_c+0\cdot\omega`),
                          " なので、表示の一意性から ", math(String.raw`a=x_c`), "、",
                          math(String.raw`b=0`), " である。したがって",
                        ]),
                        displayMath(String.raw`\begin{aligned}
\mathrm{dsq}_{c}(\xi)
&=(a-x_c)\cdot(a-x_c)+b\cdot b
&&(\because\ \blkref{def_distance_squared_to_critical_point})\\
&=(x_c-x_c)\cdot(x_c-x_c)+0\cdot0
&&(\because\ a=x_c\text{、}b=0)\\
&=0\cdot0+0\cdot0
&&(\because\ R\text{ の四則})\\
&=0
&&(\because\ R\text{ の四則})
\end{aligned}`),
                        paragraph([
                          "第 2 の向き（", math(String.raw`\mathrm{dsq}_{c}(\xi)=0`), " ならば ",
                          math(String.raw`\xi=x_c`), "）。まず ", math(String.raw`b=0`),
                          " を背理法で示す。", math(String.raw`b\ne0`), " と仮定し、",
                          math(String.raw`w:=(a-x_c)\cdot b^{-1}\in R`),
                          " と置く（", ref("def_real_closed_subfield"),
                          " の第 1 条件）。距離の二乗が零という仮定から ",
                          math(String.raw`(a-x_c)\cdot(a-x_c)=-(b\cdot b)`), " である。このとき",
                        ]),
                        displayMath(String.raw`\begin{aligned}
w\cdot w
&=\bigl((a-x_c)\cdot b^{-1}\bigr)\cdot\bigl((a-x_c)\cdot b^{-1}\bigr)
&&(\because\ w\ \text{の定義})\\
&=\bigl((a-x_c)\cdot(a-x_c)\bigr)\cdot\bigl(b^{-1}\cdot b^{-1}\bigr)
&&(\because\ R\text{ の乗法の交換則と結合則})\\
&=\bigl(-(b\cdot b)\bigr)\cdot\bigl(b^{-1}\cdot b^{-1}\bigr)
&&(\because\ (a-x_c)\cdot(a-x_c)=-(b\cdot b))\\
&=-\Bigl(\bigl(b\cdot b^{-1}\bigr)\cdot\bigl(b\cdot b^{-1}\bigr)\Bigr)
&&(\because\ R\text{ の四則})\\
&=-(1\cdot1)
&&(\because\ b\ne0\text{ と乗法逆元の定義})\\
&=-1
&&(\because\ R\text{ の四則})
\end{aligned}`),
                        paragraph([
                          math(String.raw`w=0`), " ならば上の等式から ", math(String.raw`0=-1`),
                          " となり、体の公理 ", math(String.raw`1\ne0`), " に矛盾するので ",
                          math(String.raw`w\ne0`), " である。これは ", ref("claim_neg_one_not_square"),
                          " に矛盾する。ゆえに ", math(String.raw`b=0`), " である。すると",
                        ]),
                        displayMath(String.raw`\begin{aligned}
0
&=\mathrm{dsq}_{c}(\xi)
&&(\because\ \mathrm{dsq}_{c}(\xi)=0)\\
&=(a-x_c)\cdot(a-x_c)+b\cdot b
&&(\because\ \blkref{def_distance_squared_to_critical_point})\\
&=(a-x_c)\cdot(a-x_c)+0\cdot0
&&(\because\ b=0)\\
&=(a-x_c)\cdot(a-x_c)
&&(\because\ R\text{ の四則})
\end{aligned}`),
                        paragraph([
                          "である。体 ", math(String.raw`R`), " は零因子を持たないので ",
                          math(String.raw`a-x_c=0`), "、すなわち ", math(String.raw`a=x_c`), " である。したがって",
                        ]),
                        displayMath(String.raw`\begin{aligned}
\xi
&=a+b\cdot\omega
&&(\because\ \text{組 }(a,b)\text{ の取り方})\\
&=x_c+0\cdot\omega
&&(\because\ a=x_c\text{、}b=0)\\
&=x_c
&&(\because\ \overline{\mathbb Q}\text{ の四則})
\end{aligned}`),
                        paragraph([
                          "全過程は ", math(String.raw`\overline{\mathbb{Q}}`), " とその部分体 ",
                          math(String.raw`R`), " の中で閉じ、実数体も複素数体も現れない。",
                        ]),
    ],
  },
  {
    id: "note_fisher_zero_claim_kw_dual_transform_domain_archived",
    targets: ["def_kw_dual_transform"],
    title: { text: "参照用: 双対変換の値は分母を零にしない（本文から退避）" },
    body: [
      paragraph(["旧主張「双対変換の値は分母を零にしない」。どの主定理の証明も引かないので本文に置かない。引いていたのは、本文から退避した「双対変換の対合性」だけである。"]),
      paragraph(["Lean の具体版・導出・必要十分版は lean/archive/fisher-zero-unused-claims/KwDualTransformDomain*.lean（定義 KW の具体版は本文に残した）、SageMath の検算は sagemath/archive/kw-dual-transform-domain に保管した。以下は本文にあったときの文と証明である。"]),
      paragraph([
                          math(String.raw`\xi\in\overline{\mathbb{Q}}`),
                          "（", ref("def_algebraic_numbers"), "）が ",
                          math(String.raw`1+\xi\ne0`),
                          " を満たすとする。このとき",
                        ]),
                        displayMath(String.raw`1+\mathrm{KW}(\xi)\ne0`),
                        paragraph([
                          "が成り立つ（",
                          math(String.raw`\mathrm{KW}`),
                          " は ",
                          ref("def_kw_dual_transform"),
                          "）。したがって ",
                          math(String.raw`\mathrm{KW}(\xi)`),
                          " は再び ",
                          ref("def_kw_dual_transform"),
                          " の仮定を満たし、",
                          math(String.raw`\mathrm{KW}(\mathrm{KW}(\xi))`),
                          " が定義できる。",
                        ]),
      paragraph(["旧証明。"]),
      paragraph([
                          "準備。",
                          math(String.raw`2:=1+1\in\mathbb{Q}`),
                          " と置く。",
                          math(String.raw`\mathbb{Q}`),
                          " の中で ",
                          math(String.raw`2\ne0`),
                          " であり、",
                          math(String.raw`\mathbb{Q}`),
                          " は ",
                          math(String.raw`\overline{\mathbb{Q}}`),
                          " の部分体である（",
                          ref("def_algebraic_numbers"),
                          "）から、同じ 2 つの元は ",
                          math(String.raw`\overline{\mathbb{Q}}`),
                          " の元としても異なる。すなわち ",
                          math(String.raw`\overline{\mathbb{Q}}`),
                          " の中で ",
                          math(String.raw`2\ne0`),
                          " かつ ",
                          math(String.raw`1\ne0`),
                          " である。また仮定 ",
                          math(String.raw`1+\xi\ne0`),
                          " により、",
                          math(String.raw`(1+\xi)(1+\xi)^{-1}=1`),
                          " を満たす積の逆元 ",
                          math(String.raw`(1+\xi)^{-1}\in\overline{\mathbb{Q}}`),
                          " が取れる（",
                          ref("def_algebraic_numbers"),
                          "）。まず ",
                          math(String.raw`1+\mathrm{KW}(\xi)`),
                          " を計算する。",
                        ]),
                        displayMath(String.raw`\begin{aligned}
1+\mathrm{KW}(\xi)
&=1+(1-\xi)\cdot(1+\xi)^{-1}
&&\bigl(\because\ \blkref{def_kw_dual_transform}\bigr)\\
&=(1+\xi)(1+\xi)^{-1}+(1-\xi)\cdot(1+\xi)^{-1}
&&\bigl(\because\ 1=(1+\xi)(1+\xi)^{-1}\bigr)\\
&=\bigl((1+\xi)+(1-\xi)\bigr)\cdot(1+\xi)^{-1}
&&\bigl(\because\ \overline{\mathbb{Q}}\ \text{の分配則}\bigr)\\
&=\bigl((1+\xi)+(1+(-\xi))\bigr)\cdot(1+\xi)^{-1}
&&\bigl(\because\ \text{減法の定義}\bigr)\\
&=\bigl(1+(\xi+(1+(-\xi)))\bigr)\cdot(1+\xi)^{-1}
&&\bigl(\because\ \overline{\mathbb{Q}}\ \text{の加法の結合則}\bigr)\\
&=\bigl(1+((\xi+1)+(-\xi))\bigr)\cdot(1+\xi)^{-1}
&&\bigl(\because\ \overline{\mathbb{Q}}\ \text{の加法の結合則}\bigr)\\
&=\bigl(1+((1+\xi)+(-\xi))\bigr)\cdot(1+\xi)^{-1}
&&\bigl(\because\ \overline{\mathbb{Q}}\ \text{の加法の交換則}\bigr)\\
&=\bigl(1+(1+(\xi+(-\xi)))\bigr)\cdot(1+\xi)^{-1}
&&\bigl(\because\ \overline{\mathbb{Q}}\ \text{の加法の結合則}\bigr)\\
&=\bigl(1+(1+0)\bigr)\cdot(1+\xi)^{-1}
&&\bigl(\because\ \xi+(-\xi)=0\bigr)\\
&=(1+1)\cdot(1+\xi)^{-1}
&&\bigl(\because\ 1+0=1\bigr)\\
&=2\cdot(1+\xi)^{-1}
&&\bigl(\because\ 2:=1+1\bigr)
\end{aligned}`),
                        paragraph([
                          "次に ",
                          math(String.raw`2\cdot(1+\xi)^{-1}\ne0`),
                          " を背理法で示す。",
                          math(String.raw`2\cdot(1+\xi)^{-1}=0`),
                          " と仮定する。準備より ",
                          math(String.raw`2\ne0`),
                          " であるから、",
                          ref("claim_qbar_no_zero_divisors"),
                          " を ",
                          math(String.raw`a=2`),
                          "、",
                          math(String.raw`b=(1+\xi)^{-1}`),
                          " へ適用して ",
                          math(String.raw`(1+\xi)^{-1}=0`),
                          " を得る。すると",
                        ]),
                        displayMath(String.raw`\begin{aligned}
1
&=(1+\xi)(1+\xi)^{-1}
&&\bigl(\because\ (1+\xi)(1+\xi)^{-1}=1\bigr)\\
&=(1+\xi)\cdot 0
&&\bigl(\because\ (1+\xi)^{-1}=0\bigr)\\
&=0
&&\bigl(\because\ \overline{\mathbb{Q}}\ \text{の零元との積は零元}\bigr)
\end{aligned}`),
                        paragraph([
                          "となり、準備の ",
                          math(String.raw`1\ne0`),
                          " と矛盾する。したがって",
                        ]),
                        displayMath(String.raw`\begin{aligned}
1+\mathrm{KW}(\xi)
&=2\cdot(1+\xi)^{-1}
&&\bigl(\because\ \text{上の計算}\bigr)\\
&\ne0
&&\bigl(\because\ 2\ne0\text{ と零因子の不在}\blkref{claim_qbar_no_zero_divisors}\bigr)
\end{aligned}`),
                        paragraph([
                          "である。全過程は体 ",
                          math(String.raw`\overline{\mathbb{Q}}`),
                          " の加法・積・逆元だけを使い、実数体と複素数体は使わない。",
                        ]),
    ],
  },
  {
    id: "note_fisher_zero_claim_kw_dual_transform_involution_archived",
    targets: ["def_kw_dual_transform", "def_critical_point"],
    title: { text: "参照用: 双対変換の対合性（本文から退避）" },
    body: [
      paragraph(["旧主張「双対変換の対合性」。どの主定理の証明も引かないので本文に置かない。どの証明からも引かれていなかった。定義「臨界点」の説明が「KW は対合であり、点 ξ と KW(ξ) は対等に対応する」と引いていたので、その文を除いた。"]),
      paragraph(["Lean の具体版・導出・必要十分版は lean/archive/fisher-zero-unused-claims/KwDualTransformInvolution*.lean、SageMath の検算は sagemath/archive/kw-dual-transform-involution に保管した。以下は本文にあったときの文と証明である。"]),
      paragraph([
                          math(String.raw`\xi\in\overline{\mathbb{Q}}`),
                          "（", ref("def_algebraic_numbers"), "）が ",
                          math(String.raw`1+\xi\ne0`),
                          " を満たすとする。このとき",
                        ]),
                        displayMath(String.raw`\mathrm{KW}(\mathrm{KW}(\xi))=\xi`),
                        paragraph([
                          "が成り立つ（",
                          math(String.raw`\mathrm{KW}`),
                          " は ",
                          ref("def_kw_dual_transform"),
                          "。左辺が定義できることは ",
                          "「双対変換の値は分母を零にしない」",
                          " による）。",
                        ]),
      paragraph(["旧証明。"]),
      paragraph([
                          "準備。仮定 ",
                          math(String.raw`1+\xi\ne0`),
                          " により、",
                          math(String.raw`(1+\xi)(1+\xi)^{-1}=1`),
                          " を満たす積の逆元 ",
                          math(String.raw`(1+\xi)^{-1}\in\overline{\mathbb{Q}}`),
                          " が取れる（",
                          ref("def_algebraic_numbers"),
                          "）。また ",
                          "「双対変換の値は分母を零にしない」",
                          " により ",
                          math(String.raw`1+\mathrm{KW}(\xi)\ne0`),
                          " であるから、",
                          math(String.raw`\bigl(1+\mathrm{KW}(\xi)\bigr)\bigl(1+\mathrm{KW}(\xi)\bigr)^{-1}=1`),
                          " を満たす積の逆元 ",
                          math(String.raw`\bigl(1+\mathrm{KW}(\xi)\bigr)^{-1}\in\overline{\mathbb{Q}}`),
                          " が取れ（",
                          ref("def_algebraic_numbers"),
                          "）、",
                          math(String.raw`\mathrm{KW}(\mathrm{KW}(\xi))`),
                          " が ",
                          ref("def_kw_dual_transform"),
                          " を ",
                          math(String.raw`\mathrm{KW}(\xi)`),
                          " へ適用して定義できる。また ",
                          math(String.raw`2:=1+1`),
                          " と置く。まず ",
                          math(String.raw`1+\mathrm{KW}(\xi)`),
                          " と ",
                          math(String.raw`1-\mathrm{KW}(\xi)`),
                          "（",
                          math(String.raw`1+\bigl(-\mathrm{KW}(\xi)\bigr)`),
                          " を表す）を計算する。",
                        ]),
                        displayMath(String.raw`\begin{aligned}
1+\mathrm{KW}(\xi)
&=1+(1-\xi)\cdot(1+\xi)^{-1}
&&\bigl(\because\ \blkref{def_kw_dual_transform}\bigr)\\
&=(1+\xi)(1+\xi)^{-1}+(1-\xi)\cdot(1+\xi)^{-1}
&&\bigl(\because\ \text{準備の等式}\ (1+\xi)(1+\xi)^{-1}=1\bigr)\\
&=\bigl((1+\xi)+(1-\xi)\bigr)\cdot(1+\xi)^{-1}
&&\bigl(\because\ \overline{\mathbb Q}\text{ の分配則}\bigr)\\
&=\bigl((1+\xi)+(1+(-\xi))\bigr)\cdot(1+\xi)^{-1}
&&\bigl(\because\ \overline{\mathbb Q}\text{ の四則: }\text{減法の定義}\bigr)\\
&=\bigl(1+(\xi+(1+(-\xi)))\bigr)\cdot(1+\xi)^{-1}
&&\bigl(\because\ \overline{\mathbb Q}\text{ の四則: }\text{加法の結合則}\bigr)\\
&=\bigl(1+((\xi+1)+(-\xi))\bigr)\cdot(1+\xi)^{-1}
&&\bigl(\because\ \overline{\mathbb Q}\text{ の四則: }\text{加法の結合則}\bigr)\\
&=\bigl(1+((1+\xi)+(-\xi))\bigr)\cdot(1+\xi)^{-1}
&&\bigl(\because\ \overline{\mathbb Q}\text{ の四則: }\text{加法の交換則}\bigr)\\
&=\bigl(1+(1+(\xi+(-\xi)))\bigr)\cdot(1+\xi)^{-1}
&&\bigl(\because\ \overline{\mathbb Q}\text{ の四則: }\text{加法の結合則}\bigr)\\
&=\bigl(1+(1+0)\bigr)\cdot(1+\xi)^{-1}
&&\bigl(\because\ \overline{\mathbb Q}\text{ の四則: }\xi+(-\xi)=0\bigr)\\
&=\bigl(1+1\bigr)\cdot(1+\xi)^{-1}
&&\bigl(\because\ \overline{\mathbb Q}\text{ の四則: }\text{加法の零元}\bigr)\\
&=\bigl(2\bigr)\cdot(1+\xi)^{-1}
&&\bigl(\because\ \overline{\mathbb Q}\text{ の四則: }2:=1+1\bigr)
\end{aligned}`),
                        displayMath(String.raw`\begin{aligned}
1-\mathrm{KW}(\xi)
&=1-(1-\xi)\cdot(1+\xi)^{-1}
&&\bigl(\because\ \blkref{def_kw_dual_transform}\bigr)\\
&=(1+\xi)(1+\xi)^{-1}-(1-\xi)\cdot(1+\xi)^{-1}
&&\bigl(\because\ \text{準備の等式}\ (1+\xi)(1+\xi)^{-1}=1\bigr)\\
&=\bigl((1+\xi)-(1-\xi)\bigr)\cdot(1+\xi)^{-1}
&&\bigl(\because\ \overline{\mathbb Q}\text{ の分配則}\bigr)\\
&=\bigl((1+\xi)+(-(1-\xi))\bigr)\cdot(1+\xi)^{-1}
&&\bigl(\because\ \overline{\mathbb Q}\text{ の四則: }\text{減法の定義}\bigr)\\
&=\bigl((1+\xi)+(\xi-1)\bigr)\cdot(1+\xi)^{-1}
&&\bigl(\because\ \overline{\mathbb Q}\text{ の四則: }-(1-\xi)=\xi-1\bigr)\\
&=\bigl((1+\xi)+(\xi+(-1))\bigr)\cdot(1+\xi)^{-1}
&&\bigl(\because\ \overline{\mathbb Q}\text{ の四則: }\text{減法の定義}\bigr)\\
&=\bigl(((1+\xi)+\xi)+(-1)\bigr)\cdot(1+\xi)^{-1}
&&\bigl(\because\ \overline{\mathbb Q}\text{ の四則: }\text{加法の結合則}\bigr)\\
&=\bigl((1+(\xi+\xi))+(-1)\bigr)\cdot(1+\xi)^{-1}
&&\bigl(\because\ \overline{\mathbb Q}\text{ の四則: }\text{加法の結合則}\bigr)\\
&=\bigl(((\xi+\xi)+1)+(-1)\bigr)\cdot(1+\xi)^{-1}
&&\bigl(\because\ \overline{\mathbb Q}\text{ の四則: }\text{加法の交換則}\bigr)\\
&=\bigl((\xi+\xi)+(1+(-1))\bigr)\cdot(1+\xi)^{-1}
&&\bigl(\because\ \overline{\mathbb Q}\text{ の四則: }\text{加法の結合則}\bigr)\\
&=\bigl((\xi+\xi)+0\bigr)\cdot(1+\xi)^{-1}
&&\bigl(\because\ \overline{\mathbb Q}\text{ の四則: }1+(-1)=0\bigr)\\
&=\bigl(\xi+\xi\bigr)\cdot(1+\xi)^{-1}
&&\bigl(\because\ \overline{\mathbb Q}\text{ の四則: }\text{加法の零元}\bigr)\\
&=\bigl(1\cdot\xi+\xi\bigr)\cdot(1+\xi)^{-1}
&&\bigl(\because\ \overline{\mathbb Q}\text{ の四則: }1\cdot\xi=\xi\text{ を第一項へ適用}\bigr)\\
&=\bigl(1\cdot\xi+1\cdot\xi\bigr)\cdot(1+\xi)^{-1}
&&\bigl(\because\ \overline{\mathbb Q}\text{ の四則: }1\cdot\xi=\xi\text{ を第二項へ適用}\bigr)\\
&=\bigl((1+1)\cdot\xi\bigr)\cdot(1+\xi)^{-1}
&&\bigl(\because\ \overline{\mathbb Q}\text{ の四則: }\text{分配則}\bigr)\\
&=\bigl(2\xi\bigr)\cdot(1+\xi)^{-1}
&&\bigl(\because\ \overline{\mathbb Q}\text{ の四則: }2:=1+1\bigr)
\end{aligned}`),
                        paragraph([
                          "次に、",
                          math(String.raw`\mathrm{KW}(\mathrm{KW}(\xi))`),
                          " と ",
                          math(String.raw`\xi`),
                          " のそれぞれに ",
                          math(String.raw`1+\mathrm{KW}(\xi)`),
                          " を掛けた値を計算する。",
                        ]),
                        displayMath(String.raw`\begin{aligned}
\mathrm{KW}(\mathrm{KW}(\xi))\cdot\bigl(1+\mathrm{KW}(\xi)\bigr)
&=\Bigl(\bigl(1-\mathrm{KW}(\xi)\bigr)\cdot\bigl(1+\mathrm{KW}(\xi)\bigr)^{-1}\Bigr)\cdot\bigl(1+\mathrm{KW}(\xi)\bigr)
&&\bigl(\because\ \blkref{def_kw_dual_transform}\ \text{を}\ \mathrm{KW}(\xi)\ \text{へ適用}\bigr)\\
&=\bigl(1-\mathrm{KW}(\xi)\bigr)\cdot\Bigl(\bigl(1+\mathrm{KW}(\xi)\bigr)^{-1}\cdot\bigl(1+\mathrm{KW}(\xi)\bigr)\Bigr)
&&\bigl(\because\ \overline{\mathbb Q}\text{ の積の結合則}\bigr)\\
&=\bigl(1-\mathrm{KW}(\xi)\bigr)\cdot\Bigl(\bigl(1+\mathrm{KW}(\xi)\bigr)\cdot\bigl(1+\mathrm{KW}(\xi)\bigr)^{-1}\Bigr)
&&\bigl(\because\ \overline{\mathbb Q}\text{ の積の可換則}\bigr)\\
&=\bigl(1-\mathrm{KW}(\xi)\bigr)\cdot1
&&\bigl(\because\ \bigl(1+\mathrm{KW}(\xi)\bigr)\bigl(1+\mathrm{KW}(\xi)\bigr)^{-1}=1\bigr)\\
&=1-\mathrm{KW}(\xi)
&&\bigl(\because\ \text{単位元との積}\bigr)
\end{aligned}`),
                        displayMath(String.raw`\begin{aligned}
\xi\cdot\bigl(1+\mathrm{KW}(\xi)\bigr)
&=\xi\cdot\bigl(2\cdot(1+\xi)^{-1}\bigr)
&&\bigl(\because\ 1+\mathrm{KW}(\xi)=2\cdot(1+\xi)^{-1}\bigr)\\
&=(\xi\cdot2)\cdot(1+\xi)^{-1}
&&\bigl(\because\ \overline{\mathbb Q}\text{ の積の結合則}\bigr)\\
&=(2\cdot\xi)\cdot(1+\xi)^{-1}
&&\bigl(\because\ \overline{\mathbb Q}\text{ の積の可換則}\bigr)\\
&=1-\mathrm{KW}(\xi)
&&\bigl(\because\ 1-\mathrm{KW}(\xi)=2\xi\cdot(1+\xi)^{-1}\bigr)
\end{aligned}`),
                        paragraph([
                          "二つの値が一致したので、差に ",
                          math(String.raw`1+\mathrm{KW}(\xi)`),
                          " を掛けた値を計算する。",
                        ]),
                        displayMath(String.raw`\begin{aligned}
\bigl(1+\mathrm{KW}(\xi)\bigr)\cdot\bigl(\mathrm{KW}(\mathrm{KW}(\xi))-\xi\bigr)
&=\bigl(1+\mathrm{KW}(\xi)\bigr)\cdot\mathrm{KW}(\mathrm{KW}(\xi))-\bigl(1+\mathrm{KW}(\xi)\bigr)\cdot\xi
&&\bigl(\because\ \overline{\mathbb Q}\text{ の分配則}\bigr)\\
&=\mathrm{KW}(\mathrm{KW}(\xi))\cdot\bigl(1+\mathrm{KW}(\xi)\bigr)-\bigl(1+\mathrm{KW}(\xi)\bigr)\cdot\xi
&&\bigl(\because\ \overline{\mathbb Q}\text{ の積の可換則を第一の積へ適用}\bigr)\\
&=\mathrm{KW}(\mathrm{KW}(\xi))\cdot\bigl(1+\mathrm{KW}(\xi)\bigr)-\xi\cdot\bigl(1+\mathrm{KW}(\xi)\bigr)
&&\bigl(\because\ \overline{\mathbb Q}\text{ の積の可換則を第二の積へ適用}\bigr)\\
&=\bigl(1-\mathrm{KW}(\xi)\bigr)-\xi\cdot\bigl(1+\mathrm{KW}(\xi)\bigr)
&&\bigl(\because\ \mathrm{KW}(\mathrm{KW}(\xi))\bigl(1+\mathrm{KW}(\xi)\bigr)=1-\mathrm{KW}(\xi)\bigr)\\
&=\bigl(1-\mathrm{KW}(\xi)\bigr)-\bigl(1-\mathrm{KW}(\xi)\bigr)
&&\bigl(\because\ \xi\bigl(1+\mathrm{KW}(\xi)\bigr)=1-\mathrm{KW}(\xi)\bigr)\\
&=0
&&\bigl(\because\ \text{加法の逆元}\bigr)
\end{aligned}`),
                        paragraph([
                          "準備より ",
                          math(String.raw`1+\mathrm{KW}(\xi)\ne0`),
                          " であるから、",
                          ref("claim_qbar_no_zero_divisors"),
                          " を ",
                          math(String.raw`a=1+\mathrm{KW}(\xi)`),
                          "、",
                          math(String.raw`b=\mathrm{KW}(\mathrm{KW}(\xi))-\xi`),
                          " へ適用して ",
                          math(String.raw`\mathrm{KW}(\mathrm{KW}(\xi))-\xi=0`),
                          " を得る。したがって、",
                        ]),
                        displayMath(String.raw`\begin{aligned}
\mathrm{KW}(\mathrm{KW}(\xi))
&=\bigl(\mathrm{KW}(\mathrm{KW}(\xi))-\xi\bigr)+\xi
&&\bigl(\because\ \overline{\mathbb Q}\text{ の加減の打ち消し}\bigr)\\
&=0+\xi
&&\bigl(\because\ \mathrm{KW}(\mathrm{KW}(\xi))-\xi=0\bigr)\\
&=\xi
&&\bigl(\because\ \overline{\mathbb Q}\text{ の加法の零元}\bigr)
\end{aligned}`),
                        paragraph([
                          "である。全過程は体 ",
                          math(String.raw`\overline{\mathbb{Q}}`),
                          " の加法・積・逆元だけを使い、実数体と複素数体は使わない。",
                        ]),
    ],
  },
  {
    id: "note_zero_pinching_claim_maximal_ordered_subfield_sum_of_squares_is_square_archived",
    targets: ["claim_maximal_ordered_subfield_positive_is_square"],
    title: { text: "参照用: 極大な順序付き部分体では二つの平方の和が平方である（本文から退避）" },
    body: [
      paragraph(["旧主張「極大な順序付き部分体では二つの平方の和が平方である」。どの主定理の証明も引かないので本文に置かない。引いていたのは、本文から退避した「二つの平方の和の根は零か正錐の元に選べる」だけである。実閉部分体の存在の証明は、虚数単位を足した元の平方根を、平方和の正の根を仮定として受ける形で作り、この主張を引かない。"]),
      paragraph(["Lean の具体版・導出・必要十分版は lean/archive/fisher-zero-unused-claims/MaximalOrderedSubfieldSumOfSquaresIsSquare*.lean、SageMath の検算は sagemath/archive/maximal-ordered-subfield-sum-of-squares-is-square に保管した。以下は本文にあったときの文と証明である。"]),
      paragraph([
                      ref("claim_enumerated_ordered_subfield_is_maximal"), " の極大な正錐付き部分体 ",
                      math(String.raw`(R,C_R)`), " を取る。任意の ", math(String.raw`a,b\in R`),
                      " に対し、ある ", math(String.raw`c\in R`), " が存在して ",
                      math(String.raw`c^2=a^2+b^2`), " となる。",
                    ]),
      paragraph(["旧証明。"]),
      paragraph([
                        math(String.raw`a,b\in R`), " を固定する。",
                        ref("claim_subfield_positive_cone_contains_nonzero_squares"),
                        " により、", math(String.raw`a\ne0`), " なら ", math(String.raw`a^2\in C_R`),
                        " であり、", math(String.raw`b\ne0`), " なら ", math(String.raw`b^2\in C_R`), " である。",
                      ]),
                      paragraph(["両方とも零なら ", math(String.raw`c=0`), " を取る。片方だけ零なら非零の平方が正錐に属する。両方とも非零なら正錐の和の閉性（", ref("def_subfield_positive_cone"), "）により和が正錐に属する。従って ", math(String.raw`a^2+b^2=0`), " または ", math(String.raw`a^2+b^2\in C_R`), " である。"]),
                      paragraph([math(String.raw`a^2+b^2=0`), " の場合は ", math(String.raw`c:=0`), " と取る。"]),
                      displayMath(String.raw`\begin{aligned}
c^2&=0^2&&(\because\ c=0)\\
&=0&&(\because\ \text{零の平方})\\
&=a^2+b^2&&(\because\ a^2+b^2=0)
\end{aligned}`),
                      paragraph([math(String.raw`a^2+b^2\in C_R`), " の場合は ", ref("claim_maximal_ordered_subfield_positive_is_square"), " を適用して ", math(String.raw`c\in R`), " を取る。"]),
                      displayMath(String.raw`\begin{aligned}
c^2&=a^2+b^2&&(\because\ \blkref{claim_maximal_ordered_subfield_positive_is_square})
\end{aligned}`),
    ],
  },
  {
    id: "note_zero_pinching_claim_sum_of_squares_root_nonnegative_sign_archived",
    targets: ["claim_maximal_ordered_subfield_positive_is_square"],
    title: { text: "参照用: 二つの平方の和の根は零か正錐の元に選べる（本文から退避）" },
    body: [
      paragraph(["旧主張「二つの平方の和の根は零か正錐の元に選べる」。どの主定理の証明も引かないので本文に置かない。どの証明からも引かれていなかった。"]),
      paragraph(["Lean の具体版・導出・必要十分版は lean/archive/fisher-zero-unused-claims/SumOfSquaresRootNonnegativeSign*.lean、SageMath の検算は sagemath/archive/sum-of-squares-root-nonnegative-sign に保管した。以下は本文にあったときの文と証明である。"]),
      paragraph([
                      ref("claim_enumerated_ordered_subfield_is_maximal"), " の極大な正錐付き部分体 ",
                      math(String.raw`(R,C_R)`), " を取る。任意の ", math(String.raw`a,b\in R`),
                      " に対し、ある ", math(String.raw`c\in R`), " が存在し、",
                      math(String.raw`c^2=a^2+b^2`), " かつ ",
                      math(String.raw`c=0\ \text{または}\ c\in C_R`), " である。",
                    ]),
      paragraph(["旧証明。"]),
      paragraph([
                        "「極大な順序付き部分体では二つの平方の和が平方である」",
                        " により ", math(String.raw`d\in R`), " で ",
                        math(String.raw`d^2=a^2+b^2`), " となるものを取る。",
                        ref("def_subfield_positive_cone"), " の三分法により ",
                        math(String.raw`d=0`), "、", math(String.raw`d\in C_R`), "、",
                        math(String.raw`-d\in C_R`), " のいずれか一つが成り立つ。",
                      ]),
                      paragraph([
                        math(String.raw`d=0`), " または ", math(String.raw`d\in C_R`),
                        " の場合は ", math(String.raw`c:=d`), " とする。",
                        math(String.raw`-d\in C_R`), " の場合は ", math(String.raw`c:=-d`), " とする。",
                        "部分体は符号反転で閉じるので、いずれも ", math(String.raw`c\in R`), " である。",
                      ]),
                      paragraph([
                        math(String.raw`c=d`), " の場合は次のとおりである。",
                      ]),
                      displayMath(String.raw`\begin{aligned}
c^2&=d^2&&(\because\ c=d)\\
&=a^2+b^2&&(\because\ \text{「極大な順序付き部分体では二つの平方の和が平方である」})
\end{aligned}`),
                      paragraph([math(String.raw`c=-d`), " の場合は次のとおりである。"]),
                      displayMath(String.raw`\begin{aligned}
c^2&=(-d)^2&&(\because\ c=-d)\\
&=d^2&&(\because\ \text{符号反転した元の平方})\\
&=a^2+b^2&&(\because\ \text{「極大な順序付き部分体では二つの平方の和が平方である」})
\end{aligned}`),
                      paragraph([
                        "選び方により ", math(String.raw`c=0`), " または ",
                        math(String.raw`c\in C_R`), " である。",
                      ]),
    ],
  },
  {
    id: "note_fisher_zero_claim_positive_rational_in_positive_cone_archived",
    targets: ["def_quadratic_positive_cone"],
    title: { text: "参照用: 正の有理数は正錐の元である（本文から退避）" },
    body: [
      paragraph(["旧主張「正の有理数は正錐の元である」。どの主定理の証明も引かないので本文に置かない。引いていたのは、本文から退避した「正錐の元の冪は正錐の元である」だけである。"]),
      paragraph(["Lean の具体版・導出は lean/archive/fisher-zero-unused-claims/PositiveRationalInPositiveCone.lean、SageMath の検算は sagemath/archive/positive-rational-in-positive-cone に保管した。以下は本文にあったときの文と証明である。"]),

                              paragraph([
                                math(String.raw`\iota_{\mathbb Q}:\mathbb Q\hookrightarrow\overline{\mathbb Q}`),
                                " を有理数の包含とする（", ref("def_algebraic_numbers"), "）。",
                                math(String.raw`s\in\overline{\mathbb Q}`), " を ",
                                math(String.raw`s\cdot s=\iota_{\mathbb Q}(2)`),
                                " を満たす元とする（", ref("claim_sqrt_two_exists"), "）。任意の ",
                                math(String.raw`q\in\mathbb Q_{>0}`), " について、",
                                math(String.raw`\iota_{\mathbb Q}(q)\in Q_s`),
                                "（", ref("def_quadratic_field_set"), "）であり、",
                                math(String.raw`\iota_{\mathbb Q}(q)\in P_s`),
                                "（", ref("def_quadratic_positive_cone"), "）である。",
                              ]),
                              paragraph([
                                "この主張は、のちに分配多項式の臨界点での値を評価するとき、",
                                "自然数係数 ", math(String.raw`\Omega_L(m)\ge1`),
                                " を正錐の元として扱う根拠になる（正錐は積で閉じる。",
                                ref("claim_quadratic_positive_cone_mul_closed"), "）。",
                              ]),
      paragraph(["旧証明。"]),

                              paragraph([
                                "係数の零を ", math(String.raw`0_{\mathbb Q}\in\mathbb Q`),
                                "、代数的数の零を ", math(String.raw`0_{\overline{\mathbb Q}}\in\overline{\mathbb Q}`),
                                " と書く。有理係数 ", math(String.raw`q,0_{\mathbb Q}\in\mathbb Q`),
                                " を用い、代数的数の中で次の鎖を得る。",
                              ]),
                              displayMath(String.raw`\begin{aligned}
\iota_{\mathbb Q}(q)
&=\iota_{\mathbb Q}(q)+0_{\overline{\mathbb Q}}
&&\bigl(\because\ \overline{\mathbb Q}\text{ の加法単位元}\bigr)\\
&=\iota_{\mathbb Q}(q)+0_{\overline{\mathbb Q}}\cdot s
&&\bigl(\because\ \overline{\mathbb Q}\text{ の零元の乗法}\bigr)\\
&=\iota_{\mathbb Q}(q)+\iota_{\mathbb Q}(0_{\mathbb Q})\cdot s
&&\bigl(\because\ \text{包含が零を保つ、}\blkref{def_algebraic_numbers}\bigr)\\
&\in Q_s
&&\bigl(\because\ \text{有理係数の組 }(q,0_{\mathbb Q})\text{ が }\blkref{def_quadratic_field_set}\text{ の証人}\bigr)
\end{aligned}`),
                              displayMath(String.raw`\begin{aligned}
\mathrm{rep}_s\bigl(\iota_{\mathbb Q}(q)\bigr)
&=(q,0_{\mathbb Q})
&&\bigl(\because\ \text{上の表示、}\blkref{def_quadratic_representation_map},\ \blkref{claim_quadratic_representation_unique}\bigr)
\end{aligned}`),
                              paragraph([
                                math(String.raw`(a,b):=(q,0_{\mathbb Q})\in\mathbb Q\times\mathbb Q`),
                                " と置く。以下の不等号と零はすべて有理数体 ",
                                math(String.raw`\mathbb Q`), " のものである。正錐の第一条件を各行で確かめる。",
                              ]),
                              displayMath(String.raw`\begin{aligned}
a
&=q
&&\bigl(\because\ (a,b)=(q,0)\bigr)\\
b
&=0
&&\bigl(\because\ (a,b)=(q,0)\bigr)\\
0
&\le a
&&\bigl(\because\ 0<q,\ a=q\text{ と順序の性質}\bigr)\\
0
&\le b
&&\bigl(\because\ b=0\text{ と順序の反射性}\bigr)\\
q
&\ne0
&&\bigl(\because\ 0<q\text{ と狭義順序の非反射性}\bigr)\\
(a,b)
&\ne(0,0)
&&\bigl(\because\ a=q\ne0\text{ と組の第一成分の比較}\bigr)\\
\iota_{\mathbb Q}(q)
&\in P_s
&&\bigl(\because\ \text{上の表示が }\blkref{def_quadratic_positive_cone}\text{ の第一条件を満たす}\bigr)
\end{aligned}`),
                              paragraph([
                                "全過程は有理数の四則と順序、および代数的数の表示の中で閉じ、実数体も複素数体も現れない。",
                              ]),
    ],
  },
  {
    id: "note_fisher_zero_claim_quadratic_positive_cone_pow_closed_archived",
    targets: ["def_quadratic_positive_cone"],
    title: { text: "参照用: 正錐の元の冪は正錐の元である（本文から退避）" },
    body: [
      paragraph(["旧主張「正錐の元の冪は正錐の元である」。どの主定理の証明も引かないので本文に置かない。引いていたのは、本文から退避した「分配多項式の臨界点での値は正錐の元である」だけである。"]),
      paragraph(["Lean の具体版・導出・必要十分版は lean/archive/fisher-zero-unused-claims/PositiveConePow.lean、SageMath の検算は sagemath/archive/positive-cone-pow に保管した。以下は本文にあったときの文と証明である。"]),

                              paragraph([
                                math(String.raw`\iota_{\mathbb Q}:\mathbb Q\hookrightarrow\overline{\mathbb Q}`),
                                " を有理数の包含とする（", ref("def_algebraic_numbers"), "）。",
                                math(String.raw`s\in\overline{\mathbb Q}`), " を ",
                                math(String.raw`s\cdot s=\iota_{\mathbb Q}(2)`),
                                " を満たす元とする（", ref("claim_sqrt_two_exists"), "）。任意の ",
                                math(String.raw`\xi\in P_s`),
                                "（", ref("def_quadratic_positive_cone"), "）と任意の ",
                                math(String.raw`m\in\mathbb{N}`),
                                " について、", math(String.raw`\overline{\mathbb{Q}}`),
                                " の冪 ", math(String.raw`\xi^m`), " は ",
                                math(String.raw`Q_s`), " に属し、", math(String.raw`\xi^m\in P_s`),
                                " である。ここで ", math(String.raw`\xi^0:=1_{\overline{\mathbb Q}}`),
                                "、", math(String.raw`\xi^{m+1}:=\xi^m\cdot\xi`),
                                " とする。",
                              ]),
                              paragraph([
                                "この主張は、分配多項式の臨界点での値を評価するとき、",
                                math(String.raw`x_c^m`),
                                " がすべて正錐に留まる根拠として繰り返し使う。",
                              ]),
      paragraph(["旧証明。"]),

                              paragraph([
                                "係数の一を ", math(String.raw`1_{\mathbb Q}\in\mathbb Q`),
                                "、代数的数の一を ", math(String.raw`1_{\overline{\mathbb Q}}\in\overline{\mathbb Q}`),
                                " と書く。始点の台集合への所属を明示すると、",
                              ]),
                              displayMath(String.raw`\begin{aligned}
\xi
&\in Q_s
&&\bigl(\because\ \xi\in P_s\text{ と }\blkref{def_quadratic_positive_cone}\bigr)
\end{aligned}`),
                              paragraph([
                                math(String.raw`m\in\mathbb N`), " について二つの所属を同時に帰納法で示す。",
                                "出発点 ", math(String.raw`m=0`), " に必要な所属は、",
                              ]),
                              displayMath(String.raw`\begin{aligned}
0_{\mathbb Q}
&<1_{\mathbb Q}
&&\bigl(\because\ \mathbb Q\text{ の順序}\bigr),\\
\iota_{\mathbb Q}(1_{\mathbb Q})
&\in Q_s
&&\bigl(\because\ \text{「正の有理数は正錐の元である」}\text{ を }q=1_{\mathbb Q}\text{ へ適用}\bigr),\\
\iota_{\mathbb Q}(1_{\mathbb Q})
&\in P_s
&&\bigl(\because\ \text{「正の有理数は正錐の元である」}\text{ を }q=1_{\mathbb Q}\text{ へ適用}\bigr)
\end{aligned}`),
                              paragraph(["「正の有理数は正錐の元である」", " の二つの所属を冪へ移すため、次の鎖を使う。"]),
                              displayMath(String.raw`\begin{aligned}
\xi^0
&=1_{\overline{\mathbb Q}}
&&\bigl(\because\ \text{零乗の定義}\bigr)\\
&=\iota_{\mathbb Q}(1_{\mathbb Q})
&&\bigl(\because\ \text{包含が一を保つ、}\blkref{def_algebraic_numbers}\bigr)
\end{aligned}`),
                              displayMath(String.raw`\begin{aligned}
\xi^0
&\in Q_s
&&\bigl(\because\ \text{上の等号を }\iota_{\mathbb Q}(1_{\mathbb Q})\in Q_s\text{ へ代入}\bigr),\\
\xi^0
&\in P_s
&&\bigl(\because\ \text{上の等号を }\iota_{\mathbb Q}(1_{\mathbb Q})\in P_s\text{ へ代入}\bigr)
\end{aligned}`),
                              paragraph([
                                "次に、ある ", math(String.raw`m\in\mathbb{N}`), " について ",
                                math(String.raw`\xi^m\in Q_s`), " かつ ",
                                math(String.raw`\xi^m\in P_s`),
                                " と仮定する。積の二つの所属を先に得る。",
                              ]),
                              displayMath(String.raw`\begin{aligned}
\xi^m\cdot\xi
&\in Q_s
&&\bigl(\because\ \blkref{claim_quadratic_multiplication_mem}\text{ を }\xi^m,\xi\in Q_s\text{ へ適用}\bigr),\\
\xi^m\cdot\xi
&\in P_s
&&\bigl(\because\ \blkref{claim_quadratic_positive_cone_mul_closed}
\text{ を }\xi^m,\xi\in P_s\text{ へ適用}\bigr)
\end{aligned}`),
                              paragraph([ref("claim_quadratic_multiplication_mem"), " と ", ref("claim_quadratic_positive_cone_mul_closed"), " の所属を、次の等号で後者の冪へ移す。"]),
                              displayMath(String.raw`\xi^{m+1}=\xi^m\cdot\xi
\qquad\bigl(\because\ \text{後者の冪の定義}\bigr)`),
                              displayMath(String.raw`\begin{aligned}
\xi^{m+1}
&\in Q_s
&&\bigl(\because\ \text{直前の等号を }\xi^m\cdot\xi\in Q_s\text{ へ代入}\bigr),\\
\xi^{m+1}
&\in P_s
&&\bigl(\because\ \text{直前の等号を }\xi^m\cdot\xi\in P_s\text{ へ代入}\bigr)
\end{aligned}`),
                              paragraph([
                                "したがって任意の ", math(String.raw`m\in\mathbb{N}`),
                                " について主張が成り立つ。全過程は自然数についての帰納法、有理数の四則と順序、",
                                "および代数的数の積だけで閉じていた（実数体・複素数体は現れない）。",
                              ]),
    ],
  },
  {
    id: "note_fisher_zero_claim_self_dual_root_plus_representation_archived",
    targets: ["def_critical_point"],
    title: { text: "参照用: 根 −1+s の表示（本文から退避）" },
    body: [
      paragraph(["旧主張「根 −1+s の表示」。どの主定理の証明も引かないので本文に置かない。引いていたのは、本文から退避した「根 −1+s は正である」だけである。"]),
      paragraph(["Lean の具体版・導出・必要十分版は lean/archive/fisher-zero-unused-claims/SelfDualRootPlusPositive.lean、SageMath の行別検算は sagemath/archive/self-dual-root-plus-positive に保管した。以下は本文にあったときの文と証明である。"]),

                        paragraph([
                          "包含写像を ", math(String.raw`\iota:\mathbb Q\hookrightarrow\overline{\mathbb Q}`),
                          "（", ref("def_algebraic_numbers"), "）と書く。",
                          math(String.raw`s\in\overline{\mathbb Q}`), " を ",
                          math(String.raw`s\cdot s=\iota(2_{\mathbb Q})`),
                          " を満たす元とする（", ref("claim_sqrt_two_exists"), "）。",
                          ref("claim_self_dual_root_plus_mem"),
                          " により ", math(String.raw`-1_{\overline{\mathbb Q}}+s\in Q_s`),
                          " であり、",
                          math(String.raw`\mathrm{rep}_s(-1_{\overline{\mathbb Q}}+s)=(-1_{\mathbb Q},1_{\mathbb Q})\in\mathbb Q\times\mathbb Q`),
                          "（", ref("def_quadratic_representation_map"), "）である。",
                        ]),
      paragraph(["旧証明。"]),

                        paragraph([
                          "まず根と表示写像の値の所属を確かめる。",
                        ]),
                        displayMath(String.raw`\begin{aligned}
-1_{\overline{\mathbb Q}}+s&\in Q_s
&&\bigl(\because\ \blkref{claim_self_dual_root_plus_mem}\bigr),\\
\mathrm{rep}_s(-1_{\overline{\mathbb Q}}+s)&\in\mathbb Q\times\mathbb Q
&&\bigl(\because\ \blkref{def_quadratic_representation_map}\bigr).
\end{aligned}`),
                        paragraph([
                          math(String.raw`(a,b):=\mathrm{rep}_s(-1_{\overline{\mathbb Q}}+s)\in\mathbb Q\times\mathbb Q`),
                          " と置く。有理数体の一を ", math(String.raw`1_{\mathbb Q}\in\mathbb Q`),
                          "、代数的数の体の一を ", math(String.raw`1_{\overline{\mathbb Q}}\in\overline{\mathbb Q}`),
                          " と区別する。表示が復元する値を代数的数の体で計算すると、",
                        ]),
                        displayMath(String.raw`\begin{aligned}
\iota(a)+\iota(b)\cdot s
&=-1_{\overline{\mathbb Q}}+s
&&\bigl(\because\ \blkref{def_quadratic_representation_map}\bigr)\\
&=(-\iota(1_{\mathbb Q}))+s
&&\bigl(\because\ \iota\text{ の一の保存}\ \blkref{def_algebraic_numbers}\bigr)\\
&=\iota(-1_{\mathbb Q})+s
&&\bigl(\because\ \iota\text{ の負号の保存}\ \blkref{def_algebraic_numbers}\bigr)\\
&=\iota(-1_{\mathbb Q})+1_{\overline{\mathbb Q}}\cdot s
&&\bigl(\because\ 1_{\overline{\mathbb Q}}\cdot s=s\text{ という左単位元則}\bigr)\\
&=\iota(-1_{\mathbb Q})+\iota(1_{\mathbb Q})\cdot s
&&\bigl(\because\ \iota\text{ の一の保存}\ \blkref{def_algebraic_numbers}\bigr).
\end{aligned}`),
                        paragraph(["したがって、有理係数の組は次のように確定する。"]),
                        displayMath(String.raw`\begin{aligned}
\mathrm{rep}_s(-1_{\overline{\mathbb Q}}+s)
&=(-1_{\mathbb Q},1_{\mathbb Q})
&&\bigl(\because\ \blkref{claim_quadratic_representation_unique}\text{ を上の等式へ適用}\bigr).
\end{aligned}`),
                        paragraph([
                          "全過程は体 ",
                          math(String.raw`\mathbb{Q}`), " と ",
                          math(String.raw`\overline{\mathbb{Q}}`),
                          " の四則の中で閉じ、実数体も複素数体も現れない。",
                        ]),
    ],
  },
  {
    id: "note_fisher_zero_claim_self_dual_root_plus_positive_archived",
    targets: ["def_critical_point", "def_quadratic_positive_cone"],
    title: { text: "参照用: 根 −1+s は正である（本文から退避）" },
    body: [
      paragraph(["旧主張「根 −1+s は正である」。どの主定理の証明も引かないので本文に置かない。定義「臨界点」は自己双対方程式の根で正錐に属するものが臨界点に限ることだけを述べ（「自己双対方程式の正の根は一意である」）、臨界点が正錐に属することはここに置く。引いていたのは、本文から退避した「分配多項式の臨界点での値は正錐の元である」だけである。"]),
      paragraph(["Lean の具体版・導出・必要十分版は lean/archive/fisher-zero-unused-claims/SelfDualRootPlusPositive.lean、SageMath の行別検算は sagemath/archive/self-dual-root-plus-positive に保管した。以下は本文にあったときの文と証明である。"]),

                        paragraph([
                          math(String.raw`s\in\overline{\mathbb{Q}}`),
                          "（", ref("def_algebraic_numbers"), "）を ",
                          math(String.raw`s\cdot s=2`),
                          " を満たす元とする（", ref("claim_sqrt_two_exists"), "）。",
                          ref("claim_self_dual_root_plus_mem"),
                          " により ", math(String.raw`-1+s\in Q_s`),
                          " であり、",
                          math(String.raw`-1+s\in P_s`),
                          "（", ref("def_quadratic_positive_cone"), "）である。",
                        ]),
      paragraph(["旧証明。"]),

                        paragraph([
                          math(String.raw`(a,b):=\mathrm{rep}_s(-1+s)`),
                          " と置く。不等号と四則は有理数体 ",
                          math(String.raw`\mathbb{Q}`), " の中で扱う。",
                        ]),
                        displayMath(String.raw`\begin{aligned}
-1+s&\in Q_s
&&\bigl(\because\ \blkref{claim_self_dual_root_plus_mem}\bigr)\\
(a,b)&\in\mathbb{Q}\times\mathbb{Q}
&&\bigl(\because\ \blkref{def_quadratic_representation_map}\bigr)\\
a,b&\in\mathbb{Q}
&&\bigl(\because\ \text{直積の各成分}\bigr)
\end{aligned}`),
                        displayMath(String.raw`\begin{aligned}
a&=-1
&&\bigl(\because\ \text{「根 −1+s の表示」}\bigr)\\
&<0
&&\bigl(\because\ -1<0\text{ は }\mathbb{Q}\text{ の順序}\bigr)\\
0&<1
&&\bigl(\because\ 0<1\text{ は }\mathbb{Q}\text{ の順序}\bigr)\\
&=b
&&\bigl(\because\ \text{「根 −1+s の表示」}\bigr)
\end{aligned}`),
                        displayMath(String.raw`\begin{aligned}
a\cdot a&=(-1)\cdot(-1)
&&\bigl(\because\ a=-1\bigr)\\
&=1\cdot1
&&\bigl(\because\ \text{積の符号規則}\bigr)\\
&=1
&&\bigl(\because\ \text{左単位元との積}\bigr)\\
&<2
&&\bigl(\because\ 1<2\text{ は }\mathbb{Q}\text{ の順序}\bigr)\\
&=2\cdot1
&&\bigl(\because\ \text{右単位元との積}\bigr)\\
&=2\cdot(1\cdot1)
&&\bigl(\because\ \text{左単位元との積}\bigr)\\
&=2\cdot(b\cdot b)
&&\bigl(\because\ b=1\bigr)\\
&=(2\cdot b)\cdot b
&&\bigl(\because\ \text{積の結合律}\bigr)
\end{aligned}`),
                        displayMath(String.raw`\begin{aligned}
-1+s&\in P_s
&&\bigl(\because\ a<0,\ 0<b,\ a\cdot a<(2\cdot b)\cdot b,\ \blkref{def_quadratic_positive_cone}\bigr)
\end{aligned}`),
                        paragraph([
                          "正錐の第三の条件を有理数の四則と順序だけで確かめた。実数体も複素数体も現れない。",
                        ]),
    ],
  },
  {
    id: "note_zero_pinching_def_real_closed_subfield_omega_fourth_power_archived",
    targets: ["def_real_closed_subfield"],
    title: { text: "参照用: 固定した虚数単位の四乗は一である（本文から退避）" },
    body: [
      paragraph(["旧定義「実閉部分体と虚数単位」に添えていた帰結。どの証明も ω の四乗も ω∈μ_4 も引かないので本文に置かない。"]),
      paragraph(["Lean の具体版・導出・必要十分版は lean/archive/fisher-zero-unused-claims/RealClosedOmegaPowFour.lean に保管した。以下は本文にあったときの文である。"]),
                          paragraph([
                            "また、冪の定義と第 3 条件から",
                          ]),
                          displayMath(String.raw`\begin{aligned}
\omega^{4}
&=\omega^{2}\cdot\omega^{2}
&&(\because\ \text{自然数の指数法則 }4=2+2)\\
&=(\omega\cdot\omega)\cdot(\omega\cdot\omega)
&&(\because\ \text{二乗の定義})\\
&=(-1)\cdot(-1)
&&(\because\ \omega\cdot\omega=-1)\\
&=1
&&(\because\ \overline{\mathbb{Q}}\ \text{の乗法})
\end{aligned}`),
                          paragraph([
                            "である。したがって ",
                            math(String.raw`\omega\in\mu_{4}`),
                            "（",
                            ref("def_root_of_unity_set"),
                            "）である。",
                          ]),
    ],
  },
]);
