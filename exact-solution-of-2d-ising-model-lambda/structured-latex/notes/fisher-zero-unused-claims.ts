import { defineNotes, displayMath, math, paragraph, ref } from "../schema.ts";

export default defineNotes([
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
