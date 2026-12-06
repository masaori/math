import { defineNotes, displayMath, math, paragraph, ref } from "../schema.ts";

export default defineNotes([
  {
    id: "note_thermodynamic_limit_def_rational_log_order_group_sequence_lower_set_downward_closed_archived",
    targets: ["def_rational_log_order_group_sequence_lower_set"],
    title: { text: "参照用: 列が定める下組の下閉性" },
    body: [
      paragraph([
        "旧主張。", ref("def_rational_log_order_group_sequence_lower_set"),
        " の列 ", math(String.raw`(\lambda_L)_{L\ge1}`),
        " が定める集合 ", math(String.raw`A`),
        " について、任意の ", math(String.raw`\mu,\mu'\in\Lambda_{\mathbb Q}`),
        " で次が成り立つ。",
      ]),
      displayMath(String.raw`\mu\in A,\quad\mu'\le_{\Lambda_{\mathbb Q}}\mu\quad\Longrightarrow\quad\mu'\in A.`),
      paragraph([
        "証明は ", math(String.raw`\mu\in A`),
        " の証人 ", math(String.raw`\varepsilon,N`),
        " を引き継ぐ。", ref("claim_rational_log_order_group_add_monotone"),
        " と ", ref("claim_rational_log_order_group_linear_order"),
        " により、", math(String.raw`N\le L`), " のとき次の鎖を得る。",
      ]),
      displayMath(String.raw`\mu'+\varepsilon\le_{\Lambda_{\mathbb Q}}\mu+\varepsilon\le_{\Lambda_{\mathbb Q}}\lambda_L.`),
      paragraph([
        "後続の到達点は下組の定義と所属の証人を直接使い、この下閉性を引用しない。独立した到達点でもないため本文から退避した。有限検算と Lean 二版は保管した。",
      ]),
    ],
  },  {
    id: "note_real_escape_claim_twisted_mode_product_sum_reindex_archived",
    targets: ["claim_twisted_mode_product_bijection"],
    title: { text: "参照用: 横・縦モードの有限和の再添字付け" },
    body: [
      paragraph([
        "旧主張。", ref("claim_twisted_mode_product_bijection"),
        " の全単射 ", math(String.raw`\Theta_{L,a,b}`),
        " について、任意の写像 ",
        math(String.raw`F:E_{L,a}\times E_{L,b}\to\mathbb C`),
        " は次の等式を満たす。",
      ]),
      displayMath(String.raw`\sum_{(\varpi,\varsigma)\in\mathcal U_a\times\mathcal W_b}F(\Theta_{L,a,b}(\varpi,\varsigma))=\sum_{(z,w)\in E_{L,a}\times E_{L,b}}F(z,w).`),
      paragraph([
        "有限和の再添字付けは全単射から従う。後続のモード和は全単射を直接引用し、この独立した主張を引用しないため本文から退避した。有限検算は全単射の検証として残した。",
      ]),
    ],
  },
  {
    id: "note_thermodynamic_limit_def_fisher_zero_count_in_rational_disc_density_limsup_liminf_archived",
    targets: ["def_fisher_zero_count_in_rational_disc", "claim_fisher_zero_mult_count_le_edge_bound"],
    title: { text: "参照用: 格子点数あたりの Fisher 零点数とその上極限・下極限（本文から退避）" },
    body: [
      paragraph([
        "旧定義「有理円板内の格子点数あたりの Fisher 零点数」、旧主張「有理円板内の格子点数あたりの Fisher 零点数は 2 を超えない」、",
        "旧定義「格子点数あたりの Fisher 零点数の列の上極限と下極限（実数体への脱出: 完備性）」。",
        "どの主定理の証明も引かないので本文に置かない。",
        "零点密度の章の主定理は、", ref("claim_fisher_zero_mult_count_le_edge_bound"),
        " の個数の挟み込みを自然数の不等式のまま述べており、格子点数で割った有理数も、その列の上極限・下極限も使わない。",
        "Lean の具体版・必要十分版・導出は lean/archive/thermodynamic-limit-unused-claims/、SageMath の検算は sagemath/archive/fisher-zero-density-in-rational-disc-le-two/ に保管した。",
      ]),
      paragraph([
        math(String.raw`L\ge1`), "、", math(String.raw`c\in\mathbb{Q}\times\mathbb{Q}`), "、",
        math(String.raw`r\in\mathbb{Q}_{>0}`), " に対し、", ref("def_fisher_zero_count_in_rational_disc"),
        " の個数を格子点数で割った有理数を",
      ]),
      displayMath(String.raw`\nu_{L}(c,r):=\frac{N_{L}(c,r)}{L^{2}}\ \in\ \mathbb{Q}`),
      paragraph([
        "と置いていた。", math(String.raw`0\le\nu_{L}(c,r)`), " は自然数の商であることから、",
        math(String.raw`\nu_{L}(c,r)\le2`), " は ", math(String.raw`N_{L}(c,r)\le\lvert\mathcal{F}_{L}\rvert\le2L^{2}`),
        " を正の分母 ", math(String.raw`L^{2}`), " で割ることから従う。",
      ]),
      paragraph([
        "上極限・下極限は、列を包含写像 ", math(String.raw`\iota_{\mathbb{Q}\to\mathbb{R}}`),
        " で実数体へ送り、尾部 ",
        math(String.raw`T_{N}(c,r):=\{\iota_{\mathbb{Q}\to\mathbb{R}}(\nu_{L}(c,r))\mid N\le L\}`),
        " の上限 ", math(String.raw`s_{N}`), "・下限 ", math(String.raw`i_{N}`),
        " を取り（空でなく ", math(String.raw`0`), " と ", math(String.raw`2`), " で上下に有界）、",
      ]),
      displayMath(String.raw`\overline{\nu}(c,r):=\inf\{s_{N}(c,r)\mid N\ge1\},\qquad \underline{\nu}(c,r):=\sup\{i_{N}(c,r)\mid N\ge1\}`),
      paragraph([
        "と定めていた。実数体への脱出の理由は完備性で、極限の存在 ",
        math(String.raw`\overline{\nu}(c,r)=\underline{\nu}(c,r)`), " は主張していなかった。",
      ]),
    ],
  },
  {
    id: "note_thermodynamic_limit_def_finite_free_entropy_density_periodic_bounds_archived",
    targets: ["def_finite_free_entropy_density", "claim_open_square_free_entropy_density_nonnegative", "claim_open_square_free_entropy_density_upper_bound"],
    title: { text: "参照用: 周期境界の有限系の自由エントロピー密度の非負性と上界（本文から退避）" },
    body: [
      paragraph([
        "旧主張「正の有理点での分配多項式の値は 1 以上である」「有限系の自由エントロピー密度は非負である」",
        "「正の有理点での分配多項式の値の上からの評価」「有限系の自由エントロピー密度の上からの評価」。",
        "どの主定理の証明も引かないので本文に置かない。",
        "熱力学極限の段が使うのは開境界正方形の密度の非負性 ", ref("claim_open_square_free_entropy_density_nonnegative"),
        " と上界 ", ref("claim_open_square_free_entropy_density_upper_bound"),
        " で、その証明は周期境界の側を引かずに自前の準備で閉じている。",
        "Lean の具体版と導出は lean/archive/thermodynamic-limit-unused-claims/、",
        "SageMath の検算は sagemath/archive/ の finite-free-entropy-density-nonnegative・finite-free-entropy-density-upper-bound・partition-value-upper-bound-at-positive-rational に保管した。",
        "値が 1 以上であることの検算は、全て正の定数配位の検算と同じファイルなので sagemath/check/partition-value-ge-one-at-positive-rational に残した。",
      ]),
      paragraph([
        math(String.raw`L\ge1`), "、", math(String.raw`q\in\mathbb{Q}_{>0}`),
        " に対し、旧主張は次の四つの不等式だった（", math(String.raw`\sigma_+`), " は ",
        ref("def_constant_plus_configuration"), "、", math(String.raw`\Psi_L(q)`), " は ",
        ref("def_finite_free_entropy_density"), "）。",
      ]),
      displayMath(String.raw`1\le Z_L(q),\qquad 0\le_{\Lambda_{\mathbb{Q}}}\Psi_L(q),\qquad Z_L(q)\le 2^{L^2}\cdot(1+q)^{2L^2},\qquad \Psi_L(q)\le_{\Lambda_{\mathbb{Q}}}\iota_{\Lambda\to\Lambda_{\mathbb{Q}}}(\ell_2)+2\cdot\iota_{\Lambda\to\Lambda_{\mathbb{Q}}}\bigl(\log(1+q)\bigr)`),
      paragraph([
        "第一は ", math(String.raw`Z_L(q)=\sum_{\sigma}q^{b(\sigma)}`), " から ", math(String.raw`\sigma_+`),
        " の項 ", math(String.raw`q^{b(\sigma_+)}=q^0=1`), "（", ref("claim_constant_plus_breaks_no_bond"),
        "）を分離し、残りの和が正の有理数の有限和なので ", math(String.raw`0`), " 以上であることから従う。",
        "第三は各項 ", math(String.raw`q^{b(\sigma)}`), " の底を ", math(String.raw`1+q`), " へ、指数を ",
        math(String.raw`b(\sigma)\le2L^2`), " から ", math(String.raw`2L^2`), " へ上げ、配位の個数 ",
        math(String.raw`2^{L^2}`), " を掛けることから従う。",
        "第二と第四は、それぞれ第一と第三を対数 ", ref("def_rational_log"), " と有理数倍 ",
        math(String.raw`\frac{1}{L^2}\cdot\iota_{\Lambda\to\Lambda_{\mathbb{Q}}}(\cdot)`),
        " で順序を保って移したもので、開境界正方形の二つの主張の証明と同じ鎖である（",
        math(String.raw`\log Z^{\mathrm{op}}_{L,L}(q)`), " を ", math(String.raw`\Phi_L(q)=\log Z_L(q)`),
        " に替える）。",
      ]),
    ],
  },
]);
