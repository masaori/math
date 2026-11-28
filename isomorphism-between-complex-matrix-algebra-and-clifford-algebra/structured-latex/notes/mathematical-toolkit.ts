import { defineNotes, displayMath, math, paragraph, ref } from "../schema.ts";

// 章「数学的道具立て」に紐づく参照用ノート。文書本体ではないので最終成果物には載らない。

export default defineNotes([
  {
    id: "note_mathematical_toolkit_claim_fixing_second_tuple_of_multilinear_map_gives_multilinear_map_first_tuple_version",
    targets: ["claim_fixing_second_tuple_of_multilinear_map_gives_multilinear_map"],
    title: { text: "k+l 重線型写像に前の組を固定して入れた写像は l 重線型写像である" },
    body: [
      paragraph([
        "本文の「k+l 重線型写像に後ろの組を固定して入れた写像は k 重線型写像である」の、前の組を固定する版である。",
        "テンソルの積の前の因子についての線型性は、前に掛ける線型写像の和とスカラー倍で示すので、この主張を引く箇所が本文に無い。",
        "そのため本文から外し、ここに置く。",
      ]),
      paragraph([
        math(String.raw`V`),
        "、",
        math(String.raw`k`),
        "、",
        math(String.raw`l`),
        " を ",
        ref("def_concatenation_of_tuples"),
        " のもの、",
        math(String.raw`(U,+_U,\cdot_U,0_U)`),
        " を ℂ-線型空間（",
        ref("def_complex_vector_space"),
        "）、",
        math(String.raw`g:V^{\{1,\dots,k+l\}}\to U`),
        " を ",
        math(String.raw`k+l`),
        " 重線型写像（",
        ref("def_k_multilinear_map"),
        "）、",
        math(String.raw`u\in V^{\{1,\dots,k\}}`),
        " とする。写像 ",
        math(String.raw`g_{u,\bullet}:V^{\{1,\dots,l\}}\to U`),
        " を ",
        math(String.raw`g_{u,\bullet}(u'):=g\bigl(\mathrm{cat}_{k,l}(u,u')\bigr)`),
        " で定める。このとき ",
        math(String.raw`g_{u,\bullet}`),
        " は ",
        math(String.raw`V`),
        " から ",
        math(String.raw`U`),
        " への ",
        math(String.raw`l`),
        " 重線型写像である。",
      ]),
      paragraph([
        math(String.raw`u'\in V^{\{1,\dots,l\}}`),
        "、",
        math(String.raw`r\in\{1,\dots,l\}`),
        "、",
        math(String.raw`x,y\in V`),
        "、",
        math(String.raw`\lambda\in\mathbb{C}`),
        " を任意に取る（",
        math(String.raw`l=0`),
        " のときは条件が無い）。",
        math(String.raw`k+r\in\{1,\dots,k+l\}`),
        " である（",
        ref("claim_concatenation_commutes_with_replacing_component_of_second_tuple"),
        "）。",
      ]),
      displayMath(String.raw`\begin{aligned}
g_{u,\bullet}\bigl(u'[r\mapsto x+_V y]\bigr)
&=g\Bigl(\mathrm{cat}_{k,l}\bigl(u,u'[r\mapsto x+_V y]\bigr)\Bigr)
&&\left(\because\ g_{u,\bullet}\ \text{の定義}\right)\\
&=g\bigl(\mathrm{cat}_{k,l}(u,u')[k+r\mapsto x+_V y]\bigr)
&&\left(\because\ \blkref{claim_concatenation_commutes_with_replacing_component_of_second_tuple}\right)\\
&=g\bigl(\mathrm{cat}_{k,l}(u,u')[k+r\mapsto x]\bigr)+_U g\bigl(\mathrm{cat}_{k,l}(u,u')[k+r\mapsto y]\bigr)
&&\left(\because\ g\ \text{は第}\ k+r\ \text{成分について加法を保つ。}\blkref{def_k_multilinear_map}\right)\\
&=g\Bigl(\mathrm{cat}_{k,l}\bigl(u,u'[r\mapsto x]\bigr)\Bigr)+_U g\Bigl(\mathrm{cat}_{k,l}\bigl(u,u'[r\mapsto y]\bigr)\Bigr)
&&\left(\because\ \blkref{claim_concatenation_commutes_with_replacing_component_of_second_tuple}\ \text{を二か所に適用}\right)\\
&=g_{u,\bullet}\bigl(u'[r\mapsto x]\bigr)+_U g_{u,\bullet}\bigl(u'[r\mapsto y]\bigr)
&&\left(\because\ g_{u,\bullet}\ \text{の定義を二か所に適用}\right).
\end{aligned}`),
      displayMath(String.raw`\begin{aligned}
g_{u,\bullet}\bigl(u'[r\mapsto \lambda\cdot_V x]\bigr)
&=g\Bigl(\mathrm{cat}_{k,l}\bigl(u,u'[r\mapsto \lambda\cdot_V x]\bigr)\Bigr)
&&\left(\because\ g_{u,\bullet}\ \text{の定義}\right)\\
&=g\bigl(\mathrm{cat}_{k,l}(u,u')[k+r\mapsto \lambda\cdot_V x]\bigr)
&&\left(\because\ \blkref{claim_concatenation_commutes_with_replacing_component_of_second_tuple}\right)\\
&=\lambda\cdot_U g\bigl(\mathrm{cat}_{k,l}(u,u')[k+r\mapsto x]\bigr)
&&\left(\because\ g\ \text{は第}\ k+r\ \text{成分についてスカラー倍を保つ。}\blkref{def_k_multilinear_map}\right)\\
&=\lambda\cdot_U g\Bigl(\mathrm{cat}_{k,l}\bigl(u,u'[r\mapsto x]\bigr)\Bigr)
&&\left(\because\ \blkref{claim_concatenation_commutes_with_replacing_component_of_second_tuple}\right)\\
&=\lambda\cdot_U g_{u,\bullet}\bigl(u'[r\mapsto x]\bigr)
&&\left(\because\ g_{u,\bullet}\ \text{の定義}\right).
\end{aligned}`),
    ],
  },
  {
    id: "note_mathematical_toolkit_claim_homomorphism_from_quotient_algebra_composing_with_projection_is_unique_route_not_adopted",
    targets: ["def_map_induced_on_quotient_algebra"],
    title: { text: "本文から外した主張：射影との合成が元の準同型になる商代数からの準同型はただ一つである" },
    body: [
      paragraph([
        "本文から外した主張（もとのラベル claim_homomorphism_from_quotient_algebra_composing_with_projection_is_unique）。クリフォード代数からの準同型の一意性は、生成元の上で一致する準同型が等しいこと（", ref("claim_homomorphisms_agreeing_on_generators_are_equal"), "）で示し、商代数からの準同型が射影との合成で決まることはどの定理の証明にも引かれない。2026-11-28 の Lean の点検（全ての具体版が本文の定理のどれかへ繋がること）で、どの定理にも至らない主張として本文から退避した。Lean の形式化は lean/CliffordMatrixIsomorphism/RoutesNotAdopted/ に置く。",
      ]),
      paragraph(["主張。"]),
      paragraph([
        math(String.raw`(A,+_A,\cdot_A,\ast_A,0_A,1_A)`),
        " と ",
        math(String.raw`(B,+_B,\cdot_B,\ast_B,0_B,1_B)`),
        " を ℂ-代数（",
        ref("def_complex_algebra"),
        "）とし、",
        math(String.raw`I`),
        " を ",
        math(String.raw`A`),
        " の両側イデアル（",
        ref("def_two_sided_ideal"),
        "）とする。",
        math(String.raw`\varphi:A\to B`),
        " を ℂ-代数の準同型（",
        ref("def_complex_algebra_homomorphism"),
        "）とし、",
        math(String.raw`I`),
        " の任意の元 ",
        math(String.raw`x`),
        " について ",
        math(String.raw`\varphi(x)=0_B`),
        " であるとする。",
        math(String.raw`\psi:A/I\to B`),
        " を、",
        math(String.raw`I`),
        " を法とする商代数 ",
        math(String.raw`(A/I,+_{A/I},\cdot_{A/I},\ast_{A/I},0_{A/I},1_{A/I})`),
        "（",
        ref("claim_quotient_algebra_is_complex_algebra"),
        "）から ",
        math(String.raw`B`),
        " への ℂ-代数の準同型（",
        ref("def_complex_algebra_homomorphism"),
        "）で、",
        math(String.raw`A`),
        " の任意の元 ",
        math(String.raw`a`),
        " について ",
        math(String.raw`\psi\bigl(\pi_I(a)\bigr)=\varphi(a)`),
        " を満たすものとする。このとき、",
        math(String.raw`A/I`),
        " の任意の元 ",
        math(String.raw`X`),
        " について",
      ]),
      displayMath(String.raw`\psi(X)=\overline{\varphi}(X)`),
      paragraph([
        "である。すなわち ",
        math(String.raw`\psi=\overline{\varphi}`),
        " である。ここで ",
        math(String.raw`\pi_I:A\to A/I`),
        " は ",
        math(String.raw`I`),
        " を法とする商集合への射影（",
        ref("def_projection_onto_quotient_set"),
        "）、",
        math(String.raw`\overline{\varphi}:A/I\to B`),
        " は ",
        math(String.raw`\varphi`),
        " が ",
        math(String.raw`I`),
        " を法とする商代数の上に誘導する写像（",
        ref("def_map_induced_on_quotient_algebra"),
        "）であり、等号は ",
        math(String.raw`B`),
        " の元としての等号である。",
      ]),
      paragraph(["証明。"]),
      paragraph([
        math(String.raw`X`),
        " を ",
        math(String.raw`A/I`),
        " の任意の元とする。射影が全射であること（",
        ref("claim_projection_onto_quotient_set_is_surjective"),
        "）により、",
        math(String.raw`\pi_I(a)=X`),
        " を満たす ",
        math(String.raw`a\in A`),
        " をとる。",
      ]),
      displayMath(String.raw`\begin{aligned}
\psi(X)&=\psi\bigl(\pi_I(a)\bigr)
&&\left(\because\ a\ \text{のとり方}\right)\\
&=\varphi(a)
&&\left(\because\ \psi\ \text{についての仮定}\right)\\
&=\overline{\varphi}\bigl(\pi_I(a)\bigr)
&&\left(\because\ \overline{\varphi}\circ\pi_I=\varphi\text{。}\blkref{claim_induced_map_composed_with_projection_is_original_homomorphism}\right)\\
&=\overline{\varphi}(X)
&&\left(\because\ a\ \text{のとり方}\right)
\end{aligned}`),
      paragraph([
        "である。",
        math(String.raw`X`),
        " は ",
        math(String.raw`A/I`),
        " の任意の元なので、",
        math(String.raw`\psi`),
        " と ",
        math(String.raw`\overline{\varphi}`),
        " は ",
        math(String.raw`A/I`),
        " のすべての元で同じ値をとり、写像として等しい。",
      ]),
    ],
  },
]);
