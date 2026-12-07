/**
 * 章「トーラス上の Kac--Ward 行列式」に紐づく検算・観察ノート。
 * 検算は証明ではなく、一般化できない有限標本を本文へ混ぜない。
 */

import { defineNotes, displayMath, list, math, paragraph, ref } from "../schema.ts";

export default defineNotes([
  {
    id: "note_kac_ward_claim_contact_split_seam_parity_turning_not_preserved",
    targets: ["claim_contact_split_seam_parity"],
    title: { text: "接触点分割は切断線偶奇を保つが循環総回転数は保たない" },
    body: [
      paragraph(["添字区間は ", ref("claim_smoothing_split_seam_parity"),
        " の平滑化分割と同じ（", math(String.raw`(k,l]`), " とその補集合）であり、切断線偶奇の和の論法も同じである。"]),
      paragraph(["一方、循環総回転数はこの分割で保存されない。交換した二接続の回転数の差は ",
        ref("claim_reconnection_turning_difference"), " により ", math(String.raw`\{-4,0,4\}`),
        " を走り、実際に零でない接触点がある（検証が全数で確認した）。回転数の追跡は ",
        ref("claim_contact_split_turning_update"), " の更新式で行う。"]),
    ],
  },
  {
    id: "note_vertex_simple_winding_primitive_archived",
    targets: ["claim_vertex_simple_zero_seam_winding"],
    title: { text: "参照用: 頂点単純閉路の巻き付きベクトルの原始性" },
    body: [
      paragraph(["旧定義では、零でない整数組 ", math(String.raw`(a,b)\in\mathbb Z^2`),
        " の成分の正の最大公約数が一であるとき原始的と呼んだ。Bézout の等式によれば、整数 ",
        math(String.raw`r,s`), " を選んで ", math(String.raw`as-br\in\{1,-1\}`),
        " とできることと同値である。旧ラベルは def_primitive_integer_pair。"]),
      paragraph(["旧主張は、接触対数零の閉じた非後退辺列の整数巻き付きベクトルが零または原始的であるというものだった。旧ラベルは claim_vertex_simple_winding_zero_or_primitive。SageMath の有限例と原始的な整数組の Lean 定義は保管したが、この主張の Lean 証明は無い。"]),
      paragraph(["旧証明は、閉路がトーラスを分ける場合と分けない場合に分ける。分ける場合、一方の側の正方形を同じ向きで足し、内部辺と切断線上の辺を対で消すと、両方向の巻き付きが零になる。"]),
      paragraph(["分けない場合、閉路を横断する双対辺を除いた双対グラフの連結性から、閉路を一度だけ横断する閉じた双対辺列を作る。その横・縦巻き付きを ", math(String.raw`(r,s)`), " と置き、符号付き交点の対消去で"]),
      displayMath(String.raw`w_{\mathrm h}(\gamma)s-w_{\mathrm v}(\gamma)r\in\{1,-1\}`),
      paragraph(["を得るという経路だった。分離・非分離の位相概念、双対グラフの連結性と符号付き交点の対消去が本文の定義と補題で裏付けられていないため、この論法を採用しない。下流の総回転数の零切断線の場合に必要なのは巻き付き零だけであり、", ref("claim_vertex_simple_zero_seam_winding"), " が高さ一の境界鎖からこれを直接示す。接触対数零と通過頂点の相異性の同値は他でも使うため本文に残す。"]),
    ],
  },
  {
    id: "note_untwisted_mode_zero_condition_archived",
    targets: ["def_dispersion_polynomial"],
    title: { text: "参照用: 無ねじれモードの零条件" },
    body: [
      paragraph(["旧主張。", ref("def_horizontal_twisted_modes"), " と ", ref("def_vertical_twisted_modes"), " により、", math(String.raw`1\in\mathcal U_0\cap\mathcal W_0`), " である。分散因子（", ref("def_dispersion_polynomial"), "）をこのモードで評価すると次が成り立つ。"]),
      displayMath(String.raw`\Delta(q;1,1)=(1-2q-q^2)^2,\qquad \Delta(q;1,1)=0\Longleftrightarrow q^2+2q-1=0\quad(q\in\overline{\mathbb Q}).`),
      paragraph(["旧証明は四項和の整理、平方への因数分解、代数的数の零積性からなる。有限検算と Lean 二版は保管した。"]),
      paragraph(["到達点「分散因子の最小値は自己双対点で零になる」は、実現した分散式の最小値とその零条件を直接証明する。この旧主張を引用しないため本文から退避した。"]),
    ],
  },
  {
    id: "note_arf_fourier_sign_projection_archived",
    targets: ["def_torus_quadratic_sign"],
    title: { text: "参照用: Arf 符号による四つの巻き付きセクターの射影" },
    body: [
      paragraph(["旧主張。トーラスの巻き付き二次符号（", ref("def_torus_quadratic_sign"), "）と Arf 符号 ", math(String.raw`\eta_{a,b}:=(-1)^{(1-a)(1-b)}\in\{-1,1\}`), " について、各偶奇 ", math(String.raw`(h,v)\in\{0,1\}^2`), " で次の恒等式が成り立つ。"]),
      displayMath(String.raw`\frac12\sum_{(a,b)\in\mathcal S}\eta_{a,b}\chi_{a,b}(h,v)=1.`),
      paragraph(["四つの偶奇を代入した和は順に ", math(String.raw`(-1+1+1+1)/2`), "、", math(String.raw`(1-1+1+1)/2`), "、", math(String.raw`(1+1-1+1)/2`), "、", math(String.raw`(1+1+1-1)/2`), " で、いずれも一になる。有限検算と Lean 二版は保管した。"]),
      paragraph(["採用した有限トーラス公式は四つの符号付き偶部分グラフ多項式をすべて正符号で足す。Arf 符号を掛けないので旧主張を引用せず、本文から退避した。二次符号の定義は閉歩道の位相と平方恒等式で使うため本文に残した。"]),
    ],
  },
  {
    id: "note_kac_ward_determinant_constant_term_one_archived",
    targets: ["def_kac_ward_determinants"],
    title: { text: "参照用: 四つの Kac--Ward 行列式の定数項" },
    body: [
      paragraph(["旧主張。四つの Kac--Ward 行列式（", ref("def_kac_ward_determinants"), "）の定数項はそれぞれ一である。"]),
      displayMath(String.raw`\mathrm{ac}_0(D_L^{a,b})=1\qquad((a,b)\in\mathcal S).`),
      paragraph(["旧証明では評価写像を行列式の置換展開へ適用する。", math(String.raw`x=0`), " では Kac--Ward 多項式行列が単位行列になるため、恒等置換の項だけが一として残る。有限計算と Lean 二版は保管した。"]),
      paragraph(["後続の多項式平方根の存在証明は、符号付き偶部分グラフ多項式の定数項が一であり、その平方が行列式になることを直接使う。この主張を引用しないため、本文から退避した。"]),
    ],
  },
  {
    id: "note_kac_ward_transition_entries_in_mu8_archived",
    targets: ["def_kac_ward_transition_matrices"],
    title: { text: "参照用: 遷移行列の成分の八乗根性" },
    body: [
      paragraph(["旧主張。四つの Kac--Ward 遷移行列（", ref("def_kac_ward_transition_matrices"), "）の各成分は零か 1 の八乗根である。"]),
      displayMath(String.raw`M^{a,b}_{\vec e,\vec f}=0\quad\text{または}\quad (M^{a,b}_{\vec e,\vec f})^8=1.`),
      paragraph(["非後退接続がなければ成分は零である。接続があれば成分はねじれ符号と回転位相の積である。ねじれ符号の二乗は 1、回転位相は ", math(String.raw`1,\zeta_8,\zeta_8^{-1}`), " のいずれかで ", math(String.raw`\zeta_8^4=-1`), " だから、積の八乗は 1 になる。"]),
      paragraph(["後続の有限トーラス公式と Onsager 閉形式への接続は、遷移行列の定義と回転位相を直接使い、この八乗根性を引用しない。このため本文から退避した。SageMath 検算と Lean 二版は保管した。"]),
    ],
  },
  {
    id: "note_kac_ward_tagged_matching_term_degree_archived",
    targets: ["claim_tagged_matching_even_complement"],
    title: { text: "参照用: 標識付き完全マッチング項の次数" },
    body: [
      paragraph(["旧主張。非零の標識付き完全マッチング項 ", math(String.raw`M_{D,T}(x)`), " は、非零の ", math(String.raw`c_{D,T}\in\overline{\mathbb Q}`), " を用いて次の単項式で書ける。"]),
      displayMath(String.raw`M_{D,T}(x)=c_{D,T}x^{|P(D,T)|},\qquad\deg M_{D,T}=|P(D,T)|.`),
      paragraph(["旧証明では、短い標識の対ごとの寄与 ", math(String.raw`xC(q_p)`), " から ", math(String.raw`x^{|T|}`), " を取り出し、長い対の定数寄与とともに係数へまとめる。短い対と補辺の個数の等号（参照用ノート「短い標識の対の個数」）により指数を ", math(String.raw`|P(D,T)|`), " に替える。項の非零性から係数は非零なので次数も一致する。"]),
      paragraph(["後続の本文はこの次数を引用しない。閉路ごとの項の重みは短い対の個数と補辺の対応を直接使うため、この主張を参照用へ退避した。有限検算と Lean 二版は保管した。"]),
    ],
  },
  {
    id: "note_kac_ward_reversal_matrix_square_archived",
    targets: ["def_reversal_matrix"],
    title: { text: "参照用: 反転置換行列の二乗" },
    body: [
      paragraph(["旧主張。向き付き辺の反転置換行列（", ref("def_reversal_matrix"), "）は整数行列として二乗すると単位行列になる。積と単位行列は、整数行列（", ref("def_integer_matrix"), "）について次で定めていた。"]),
      displayMath(String.raw`(AB)_{u,v}:=\sum_{w\in\mathcal A}A_{u,w}B_{w,v},\qquad (I^{\mathbb Z}_{\mathcal A})_{u,v}:=\begin{cases}1&u=v,\\0&u\ne v\end{cases}\qquad(u,v\in\mathcal A).`),
      displayMath(String.raw`J_L^2=I^{\mathbb Z}_{\vec E_L}.`),
      paragraph(["旧証明では積の各成分を有限和に展開し、反転辺以外の添字の項が零になることを使う。残る一項は反転写像の対合性（", ref("claim_reversal_is_involution"), "）から単位行列の対応する成分に等しい。"]),
      paragraph(["後続の本文はこの等式を引用せず、反転行列の行列式と反対称化もこの等式を使わない。有限検算と Lean 二版は保管し、反転置換行列の定義は後続が使うため本文に残した。積と単位行列の定義は本文のほかのどのブロックも引かないので、この主張と一緒に退避した。"]),
    ],
  },
  {
    id: "note_kac_ward_periodic_plane_lift_parallel_increase_archived",
    targets: ["def_winding_parallel_coordinate"],
    title: { text: "参照用: 周期並進による平行座標の増分" },
    body: [
      paragraph(["旧主張。非零巻き付きの閉じた非後退辺列について、周期延長した持ち上げ（", ref("def_periodic_plane_lift"), "）の平行座標（", ref("def_winding_parallel_coordinate"), "）は、一周期ごとに正の整数だけ増える。"]),
      displayMath(String.raw`\operatorname{par}_{\gamma}(\widetilde P_{k+m}(\gamma))=\operatorname{par}_{\gamma}(\widetilde P_k(\gamma))+L(w_{\mathrm v}(\gamma)^2+w_{\mathrm h}(\gamma)^2),\qquad L(w_{\mathrm v}(\gamma)^2+w_{\mathrm h}(\gamma)^2)\ge1.`),
      paragraph(["旧証明では、整数の除法で ", math(String.raw`k=qm+r`), " と書き、", math(String.raw`k+m=(q+1)m+r`), " を周期持ち上げの定義へ代入する。平行座標の定義と整数の分配法則で増分を得る。非零巻き付きから二つの平方の和が一以上となり、", math(String.raw`L\ge1`), " から増分の正値性が従う。"]),
      paragraph(["この主張は後続の本文から引用されず、周期数の差から回転数を得る旧経路の部品である。採用した一側閉包と有限トーラス公式はこの増分を使わないため、本文から退避した。平行座標の定義は後続で使うため残した。有限検算と Lean の対応物は保管した。"]),
    ],
  },
  {
    id: "note_kac_ward_period_translates_of_iterated_staircase_disjoint_archived",
    targets: ["def_iterated_transverse_staircase"],
    title: { text: "参照用: 反復横断階段と非零周期並進の分離" },
    body: [
      paragraph(["旧主張は、非零巻き付き数を持つ閉じた非後退辺列の反復横断階段について、任意の二つの頂点と任意の非零整数 ", math(String.raw`z\in\mathbb Z\setminus\{0\}`), " に対し次の不等式が成り立つというものである（", ref("def_iterated_transverse_staircase"), "）。"]),
      displayMath(String.raw`D^{\gamma,Q,t}_s\ne D^{\gamma,Q,t}_{s'}+z\cdot(Lw_{\mathrm v}(\gamma),Lw_{\mathrm h}(\gamma)).`),
      paragraph(["旧証明では、平行座標の幅の上界（", ref("claim_iterated_staircase_parallel_width_bound"), "）から階段内の二頂点の平行座標差の絶対値を ", math(String.raw`|A|`), " 以下に抑える。ただし ", math(String.raw`A=w_{\mathrm h}(\gamma)w_{\mathrm v}(\gamma)`), " である。"]),
      displayMath(String.raw`|\operatorname{par}_{\gamma}(D^{\gamma,Q,t}_s)-\operatorname{par}_{\gamma}(D^{\gamma,Q,t}_{s'})|\le |A|.`),
      paragraph(["周期並進一回の平行座標増分 ", math(String.raw`B=L(w_{\mathrm v}(\gamma)^2+w_{\mathrm h}(\gamma)^2)`), " は、巻き付き数が非零で ", math(String.raw`L\ge1`), " なので ", math(String.raw`B\ge w_{\mathrm v}(\gamma)^2+w_{\mathrm h}(\gamma)^2>|A|`), " を満たす。二点が等しいと仮定して平行座標を取ると、左辺が ", math(String.raw`|z|B\ge B>|A|`), " となり、幅の上界に反する。"]),
      paragraph(["この非零周期並進との分離は後続の本文から引用されない。一側閉包は二つの反復横断階段の交点を別の分離の主張（", ref("claim_parallel_separated_staircases_disjoint"), "）で排除するため、旧主張を参照用へ退避した。有限検算と Lean 二版は保管した。"]),
    ],
  },
  {
    id: "note_kac_ward_first_hit_periodic_lift_closure_archived",
    targets: ["def_one_sided_periodic_lift_closure", "def_transverse_translate_of_periodic_plane_lift"],
    title: { text: "参照用: 最初の当たりの接続階段と、それから作る周期持ち上げの閉路" },
    body: [
      paragraph(["旧定義と旧主張。旧ラベルは def_first_hit_connecting_staircase、claim_first_hit_connecting_staircase_meets_lifts_only_at_ends、def_periodic_lift_closure_cycle、claim_transverse_translates_of_periodic_plane_lift_disjoint。"]),
      paragraph(["横断平行移動の分離。", ref("def_transverse_translate_of_periodic_plane_lift"), " の記号で、任意の ", math(String.raw`u,k\in\mathbb Z`), " について"]),
      displayMath(String.raw`\kappa_{\gamma}\!\left(\widetilde P^{[u]}_k(\gamma)\right)=\kappa_{\gamma}\!\left(\widetilde P_k(\gamma)\right)+uW_{\perp}(\gamma)`),
      paragraph(["が成り立ち、", math(String.raw`u<v`), " かつ ", math(String.raw`(v-u)W_{\perp}(\gamma)>K_{\max}(\gamma)-K_{\min}(\gamma)`), " なら ", math(String.raw`\{\widetilde P^{[u]}_k(\gamma)\}_{k}`), " と ", math(String.raw`\{\widetilde P^{[v]}_k(\gamma)\}_{k}`), " は交わらない。証明は横断座標の加法性と ", ref("claim_periodic_plane_lift_transverse_bounded"), " の有限幅による。"]),
      paragraph(["最初の当たりの接続階段。", math(String.raw`u\ge1`), " が ", math(String.raw`uW_{\perp}(\gamma)>K_{\max}(\gamma)-K_{\min}(\gamma)`), " を満たし、", math(String.raw`\kappa_{\gamma}(\widetilde P_{k_0}(\gamma))=K_{\max}(\gamma)`), " となる ", math(String.raw`k_0`), " を取る。", math(String.raw`Q:=\widetilde P_{k_0}(\gamma)`), " を基点とする反復横断階段 ", math(String.raw`D^{\gamma,Q,u}`), "（", ref("def_iterated_transverse_staircase"), "）について"]),
      displayMath(String.raw`S(\gamma,k_0,u):=\bigl\{\,s\in\{1,\ldots,u\,n_{\perp}\}\ \bigm|\ \exists k\in\mathbb Z,\ D^{\gamma,Q,u}_s=\widetilde P^{[u]}_k(\gamma)\,\bigr\},\qquad s_{\mathrm{hit}}:=\min S(\gamma,k_0,u)`),
      paragraph(["と置き（", math(String.raw`u\,n_{\perp}\in S(\gamma,k_0,u)`), " なので空でない）、", math(String.raw`E_s:=D^{\gamma,Q,u}_s`), "（", math(String.raw`0\le s\le s_{\mathrm{hit}}`), "）を接続階段と呼んだ。旧主張は、接続階段の頂点が相異なり、元の持ち上げとは始点だけで、移動後の持ち上げとは終点だけで交わるというものである。証明は ", ref("claim_iterated_transverse_staircase_lower_bound"), "、", ref("claim_staircase_from_band_top_meets_lift_only_at_base"), "、最小元の定義と、上の横断座標の等式による。"]),
      paragraph(["周期持ち上げの閉路。終点を ", math(String.raw`E_{h}=\widetilde P^{[u]}_{k_1}(\gamma)`), "（", math(String.raw`h:=s_{\mathrm{hit}}`), "）と書き、周期数 ", math(String.raw`c\ge1`), " と ", math(String.raw`N:=2h+2cm`), " について、", math(String.raw`B_{\gamma}`), " を ", ref("def_periodic_plane_lift"), " の一周期の並進ベクトルとして"]),
      displayMath(String.raw`C_j:=
\begin{cases}
E_j,&0\le j\le h,\\
\widetilde P^{[u]}_{k_1+j-h}(\gamma),&h\le j\le h+cm,\\
E_{2h+cm-j}+c\,B_{\gamma},&h+cm\le j\le 2h+cm,\\
\widetilde P_{k_0+2h+2cm-j}(\gamma),&2h+cm\le j\le 2h+2cm
\end{cases}`),
      paragraph(["と定めた。この閉路は元の周期持ち上げを逆向きに戻るので、周期数の差から持ち上げの回転数を取り出す論法が成立しない（参照用ノート「周期数を増やした閉包の回転数差では持ち上げの回転数を取り出せない」）。採用した一側閉包（", ref("def_one_sided_periodic_lift_closure"), "）は逆向きの周期持ち上げを使わず、接続階段・この閉路・二つの横断平行移動の分離のどれも引用しない。どの主定理の証明も引かないので本文から退避した。一周期の並進ベクトル ", math(String.raw`B_{\gamma}`), " は後続が使うので ", ref("def_periodic_plane_lift"), " で定める。有限検算と Lean 二版は保管した。"]),
    ],
  },
  {
    id: "note_kac_ward_one_sided_closure_junction_pairs_archived",
    targets: ["claim_one_sided_closure_cyclic_sum"],
    title: { text: "参照用: 一側閉包の四接合の歩ベクトル対は周期数に依らない" },
    body: [
      paragraph(["旧主張。旧ラベルは claim_one_sided_closure_junction_pairs。", ref("claim_one_sided_closure_cyclic_sum"), " の記号で、四部分の歩ベクトル列の四接合の順序付き対の列を"]),
      displayMath(String.raw`J_c:=\bigl((A_c(cm-1),V_c(0)),\ (V_c(b-1),R_c(0)),\ (R_c(cn-1),X_c(0)),\ (X_c(b-1),A_c(0))\bigr)`),
      paragraph(["と定めると、", math(String.raw`J_c=\bigl((u(m-1),v(0)),(v(b-1),r(0)),(r(n-1),x(0)),(x(b-1),u(0))\bigr)`), " が成り立ち、右辺は周期数 ", math(String.raw`c`), " を含まない。証明は四部分の歩を固定列へ移す四等式と、", math(String.raw`c,h\ge1`), " での ", math(String.raw`(ch-1)\bmod h=h-1`), " による。"]),
      paragraph([ref("claim_one_sided_closure_cyclic_sum"), " は閉包の歩の列全体を固定列の連結へ移すので、接合の対だけを取り出したこの主張を引用しない。どの主定理の証明も引かないので本文から退避した。四部分の歩ベクトル列と固定列の定義は ", ref("claim_one_sided_closure_cyclic_sum"), " の主張に移した。有限検算と Lean 二版は保管した。"]),
    ],
  },
  {
    id: "note_kac_ward_periodic_lift_closure_simple_cycle_archived",
    targets: ["def_one_sided_periodic_lift_closure"],
    title: { text: "参照用: 接続階段の周期並進による単純閉路" },
    body: [
      paragraph(["旧主張は、周期数 ", math(String.raw`c\ge1`), " で接続階段、移動後の周期持ち上げ、並進した接続階段の逆向き、元の周期持ち上げの逆向きを合成した有限列（旧定義。参照用ノート「参照用: 最初の当たりの接続階段と、それから作る周期持ち上げの閉路」）が、閉じた単位格子路であり、終点以外の頂点が二つずつ相異なるというものである。"]),
      displayMath(String.raw`C^{\gamma,k_0,u,c}_0=C^{\gamma,k_0,u,c}_N=\widetilde P_{k_0}(\gamma),\qquad C^{\gamma,k_0,u,c}_0,\ldots,C^{\gamma,k_0,u,c}_{N-1}\text{ は二つずつ相異なる}.`),
      paragraph(["閉性は四部分の境界で周期延長の等式を使い、各連続差の単位性は接続階段と二つの持ち上げの各一歩から得る。頂点の相異なりは、各部分内の相異なり、接続階段と二つの持ち上げとの交点の限定、接続階段と周期並進の分離、二つの持ち上げの横断幅による分離を、四部分の全ての組へ適用する。"]),
      paragraph(["この閉包を使った周期数の差による回転数の取り出しは、順向きと逆向きの周期語が相殺するため成立しない。採用した一側閉包の証明は旧主張を引用せず、有限トーラス公式と Onsager 閉形式の到達点にも依存しないため退避した。周期並進ベクトルの定義は後続が使うので本文に残した。有限検算と Lean 二版は保管した。"]),
    ],
  },
  {
    id: "note_kac_ward_cell_complex_one_cell_increment_archived",
    targets: ["def_cell_euler_number"],
    title: { text: "参照用: 一セル追加による Euler 数の増分" },
    body: [
      paragraph(["旧主張。有限セル集合 ", math(String.raw`S\subset\mathbb Z\times\mathbb Z`), " と ", math(String.raw`x\notin S`), " に対し、共有頂点数と共有辺数を次で定める。頂点・辺・Euler 数の定義は本文に残す（", ref("def_cell_vertex_set"), "、", ref("def_cell_edge_set"), "、", ref("def_cell_euler_number"), "）。"]),
      displayMath(String.raw`v_x(S)=|\mathcal V_{\square}(S)\cap\mathcal V_{\square}(\{x\})|,\qquad e_x(S)=|\mathcal E_{\square}(S)\cap\mathcal E_{\square}(\{x\})|.`),
      displayMath(String.raw`\chi_{\square}(S\cup\{x\})=\chi_{\square}(S)+1+e_x(S)-v_x(S).`),
      paragraph(["旧証明では単一セルの頂点と辺が各四つであること、頂点集合と辺集合がセル集合の合併を保つこと、有限集合の包除を使う。これらにより追加後の頂点数は追加前の頂点数に ", math(String.raw`4-v_x(S)`), " を、辺数は ", math(String.raw`4-e_x(S)`), " を、セル数は一を加えた数になる。Euler 数の定義へ代入すると上式を得る。"]),
      paragraph(["後続の本文はこの増分等式を引用せず、辺連結なセル集合の Euler 数を面数と有限連結平面グラフの Euler 等式から直接求めるため、増分等式を退避した。有限検算と Lean 二版は保管した。"]),
    ],
  },
  {
    id: "note_kac_ward_plane_faces_euler_argument_archived",
    targets: ["claim_hole_free_cell_set_euler_number_one"],
    title: { text: "参照用: 平面グラフの面数による Euler 数の旧証明" },
    body: [
      paragraph(["旧証明ではセル集合の頂点辺グラフを平面に描き、各セルの内部が別々の面、補集合の辺連結性から外側が一つの面になるとして、面数を ", math(String.raw`R_S=|S|+1`), " と置いた。"]),
      paragraph(["続いて全域木から残る辺を一本ずつ戻すと面が一つずつ増えるとして、", math(String.raw`V_S-E_S+R_S=2`), " を得ていた。しかし面は平面からグラフを除いた連結成分として定義されておらず、辺が面を分けることにも平面の位相の証明が要る。この経路は採用せず、本文では有限集合の境界写像と偶辺集合の個数だけを使う。"]),
    ],
  },
  {
    id: "note_kac_ward_reversal_rotation_phase_product_archived",
    targets: ["claim_reversal_direction_shift"],
    title: { text: "参照用: 反転辺対の回転位相の積" },
    body: [
      paragraph(["旧主張は、任意の向き付き辺 ", math(String.raw`\vec e\in\vec E_L`), " と後続辺 ", math(String.raw`\vec f\in\operatorname{Next}(\vec e)`), " に対し、反転後の逆順も非後退接続となり、回転位相の積が一になるというものである。反転・後続・位相は ", ref("def_edge_reversal"), "、", ref("def_nonbacktracking_successors"), "、", ref("def_rotation_phase"), " による。"]),
      displayMath(String.raw`\iota(\vec e)\in\operatorname{Next}(\iota(\vec f)),\qquad \rho(\iota(\vec f),\iota(\vec e))\rho(\vec e,\vec f)=1\quad\text{in }\overline{\mathbb Q}.`),
      paragraph(["旧証明では ", math(String.raw`\vec f\in\operatorname{Next}(\vec e)`), " から ", math(String.raw`\operatorname{tgt}(\vec e)=\operatorname{src}(\vec f)`), " と ", math(String.raw`\vec f\ne\iota(\vec e)`), " を得る。始点・終点の反転と反転の対合性（", ref("claim_reversal_is_involution"), "）を使うと、逆順も非後退接続である。"]),
      displayMath(String.raw`\begin{aligned}\operatorname{tgt}(\iota(\vec f))&=\operatorname{src}(\vec f)=\operatorname{tgt}(\vec e)=\operatorname{src}(\iota(\vec e)),\\\iota(\vec e)&\ne\iota(\iota(\vec f)).\end{aligned}`),
      paragraph(["方向差 ", math(String.raw`\theta:=\operatorname{dir}(\vec f)-\operatorname{dir}(\vec e)\in\{0,1,-1\}\subset\mathbb Z/4\mathbb Z`), " を置く。", ref("claim_reversal_direction_shift"), " を二辺へ適用した旧証明の式鎖は次である。"]),
      displayMath(String.raw`\begin{aligned}\operatorname{dir}(\iota(\vec e))-\operatorname{dir}(\iota(\vec f))&=(\operatorname{dir}(\vec e)+2)-(\operatorname{dir}(\vec f)+2)\\&=\operatorname{dir}(\vec e)-\operatorname{dir}(\vec f)=-\theta.\end{aligned}`),
      displayMath(String.raw`\begin{aligned}\theta=0&:\ 1\cdot1=1,\\\theta=1&:\ \zeta_8^{-1}\zeta_8=1,\\\theta=-1&:\ \zeta_8\zeta_8^{-1}=1.\end{aligned}`),
      paragraph(["最後の二等式は ", math(String.raw`\zeta_8^4=-1`), " から ", math(String.raw`\zeta_8\ne0`), " が従うので成立する。後続の本文はこの主張を引用せず、逆歩道の位相積の主張も置いていない。採用経路の到達点の依存に入らないため退避した。有限検算は保管した。Lean の回転数の形式証明が必要十分版の回転の型と位相の定義を使うため、Lean のファイルは有効な依存として残した。"]),
    ],
  },
  {
    id: "note_kac_ward_smoothing_interval_invariance_archived",
    targets: ["claim_smoothing_splits_closed_walk"],
    title: { text: "参照用: 平滑化後の添字区間不変" },
    body: [
      paragraph(["旧主張は、平滑化後の後続写像が二つの添字区間を渡らないというものである。平滑化後の後続写像と添字区間は本文に残した（", ref("def_smoothed_successor_map"), "、", ref("def_smoothing_index_blocks"), "）。"]),
      displayMath(String.raw`\nu(r)\in A\iff r\in A,\qquad A=\{r\in I_m:k<r\le l\}.`),
      paragraph(["旧証明は四場合である。k<r<l なら ν(r)=σ(r)=r+1∈A、r=l なら ν(l)=σ(k)=k+1∈A である（", ref("def_closed_walk_passes"), "、", ref("def_smoothed_successor_map"), "）。"]),
      paragraph(["r=k なら ν(k)=σ(l) は l<m のとき l+1∈B、l=m のとき 1∈B である。r∈B かつ r≠k なら ν(r)=σ(r) であり、r=m のとき 1∈B、それ以外は r<k または l<r なので r+1∈B である。A と B が分割だから ν(r)∈A と r∈B は両立せず、逆向きも得る。"]),
      paragraph(["採用経路の次の主張は、二本の辺列を明示し、その内部と終辺の接続を直接確かめる（", ref("claim_smoothing_splits_closed_walk"), "）。旧主張は本文から引用されず、この直接証明にも必要ないため退避した。有限検算は既存の検算に残し、Lean 二版は保管した。"]),
    ],
  },
  {
    id: "note_kac_ward_smoothing_seam_parity_archived",
    targets: ["claim_smoothing_split_seam_parity"],
    title: { text: "参照用: 平滑化後の出辺族の切断線偶奇" },
    body: [
      paragraph(["旧定義。閉じた非後退辺列 ", math(String.raw`\gamma=(\vec e_1,\ldots,\vec e_m)`), " の横断する添字 ", math(String.raw`k<l`), " を取る。平滑化後の出辺族を ", math(String.raw`(\vec f_r)_{r\in I_m}`), " とし、辺ごとの切断線指示値は ", ref("def_seam_parities"), " による。旧定義の平滑化後の二つの切断線偶奇の組は次であった。"]),
      displayMath(String.raw`w_{\mathrm{sm}}(\gamma;k,l):=\left(\left(\sum_{r\in I_m}c_{\mathrm h}(\vec f_r)\right)\bmod2,\left(\sum_{r\in I_m}c_{\mathrm v}(\vec f_r)\right)\bmod2\right).`),
      paragraph(["旧主張は ", math(String.raw`w_{\mathrm{sm}}(\gamma;k,l)=(h(\gamma),v(\gamma))`), " である。証明では ", math(String.raw`c=c_{\mathrm h}`), " または ", math(String.raw`c=c_{\mathrm v}`), " と置き、巡回後続写像 ", math(String.raw`\sigma:I_m\to I_m`), " の全単射性と平滑化で二つの出辺を交換する定義を使う（", ref("def_closed_walk_passes"), "、", ref("def_smoothing_straight_visit_count"), "）。"]),
      displayMath(String.raw`\begin{aligned}
\sum_{r\in I_m}c(\vec f_r)
&=\sum_{\substack{r\in I_m\\r\ne k,l}}c(\vec f_r)+c(\vec f_k)+c(\vec f_l)
&&\bigl(\because\ \text{有限和から二項を分ける}\bigr)\\
&=\sum_{\substack{r\in I_m\\r\ne k,l}}c(\vec e_{\sigma(r)})+c(\vec e_{\sigma(l)})+c(\vec e_{\sigma(k)})
&&\bigl(\because\ \blkref{def_smoothing_straight_visit_count}\bigr)\\
&=\sum_{\substack{r\in I_m\\r\ne k,l}}c(\vec e_{\sigma(r)})+c(\vec e_{\sigma(k)})+c(\vec e_{\sigma(l)})
&&\bigl(\because\ \mathbb N\text{ の加法の可換則}\bigr)\\
&=\sum_{r\in I_m}c(\vec e_{\sigma(r)})
&&\bigl(\because\ \text{分けた二項を戻す}\bigr)\\
&=\sum_{r\in I_m}c(\vec e_r)
&&\bigl(\because\ \sigma\text{ は }I_m\text{ の全単射}\bigr).
\end{aligned}`),
      paragraph(["二で割った余りを横・縦それぞれに適用して旧主張を得る。採用経路は平滑化後の出辺族の偶奇を使わず、二本に分けた閉歩道の偶奇の和を直接数える（", ref("claim_smoothing_split_seam_parity"), "）。この主張と定義への本文からの引用はなく、本文から外した。有限検算は既存の検算に残し、Lean 二版は保管した。"]),
    ],
  },
  {
    id: "note_kac_ward_isolated_smoothing_crossing_number_update_archived",
    targets: ["claim_smoothing_crossing_number_update"],
    title: { text: "参照用: 孤立した横断の平滑化" },
    body: [
      paragraph(["旧定義。閉じた非後退辺列 ", math(String.raw`\gamma=(\vec e_1,\ldots,\vec e_m)`), " の横断する添字 ", math(String.raw`k<l`), " を取る。通過と巡回後続写像 ", math(String.raw`\sigma`), " は ", ref("def_closed_walk_passes"), " による。共通の通過頂点を ", math(String.raw`v:=\operatorname{tgt}(\vec e_k)=\operatorname{tgt}(\vec e_l)`), " と置く。横断が孤立しているとは、任意の ", math(String.raw`r\in I_m`), " について次が成り立つことをいう。"]),
      displayMath(String.raw`\operatorname{tgt}(\vec e_r)=v\quad\Longleftrightarrow\quad r=k\ \text{または}\ r=l.`),
      paragraph(["平滑化後の通過族は、二つの出辺を交換して次で定める。選んだ通過は異なる軸の直進なので、交換後の接続は非後退の回転になる（", ref("def_transverse_crossing"), "）。平滑化後の横断数 ", math(String.raw`c_{\mathrm{sm}}(\gamma;k,l)`), " は、横断する ", math(String.raw`r<s`), " の通過対の個数である。"]),
      displayMath(String.raw`u_k^{\mathrm{sm}}:=(\vec e_k\to\vec e_{\sigma(l)}),\qquad u_l^{\mathrm{sm}}:=(\vec e_l\to\vec e_{\sigma(k)}),\qquad u_r^{\mathrm{sm}}:=(\vec e_r\to\vec e_{\sigma(r)})\quad(r\ne k,l).`),
      paragraph(["旧主張と証明。元の横断対の集合を ", math(String.raw`C`), "、平滑化後を ", math(String.raw`C_{\mathrm{sm}}`), " と置く。選んだ二通過は交換後に横断しない。孤立性により同じ頂点に第三の通過は無く、他の頂点の通過は変わらない。したがって横断判定が変わる対は ", math(String.raw`(k,l)`), " だけである。元の横断数は ", ref("def_closed_walk_crossing_number"), " による。"]),
      displayMath(String.raw`C_{\mathrm{sm}}=C\setminus\{(k,l)\},\qquad c(\gamma)=c_{\mathrm{sm}}(\gamma;k,l)+1.`),
      paragraph(["この主張は後続から引用されない。採用経路は孤立性を仮定せず、各軸の直進通過数による一般の更新式（", ref("claim_smoothing_crossing_number_update"), "）と横断数の真の減少を使うため、本文から外した。元の有限検算と Lean 二版は保管した。"]),
    ],
  },
  {
    id: "note_kac_ward_ordered_crossing_pairs_double_archived",
    targets: ["def_closed_walk_crossing_number"],
    title: { text: "参照用: 順序つき横断対と横断数の二倍則" },
    body: [
      paragraph(["元の主張は後続の本文から引用されない。平滑化と頂点別分解は順序なしの添字対を直接数えるため、主張を本文から外した。通過・添字対の横断・横断数の定義は後続で使うため本文に残す。"]),
      paragraph(["元の主張。任意の閉じた非後退辺列 ", math(String.raw`\gamma=(\vec e_1,\ldots,\vec e_m)`), " について、順序つき横断対の個数は横断数の二倍である。添字対の横断は ", ref("def_index_pair_crossing"), "、横断数は ", ref("def_closed_walk_crossing_number"), " による。"]),
      displayMath(String.raw`\bigl|\{(k,l)\in I_m\times I_m\mid k\ne l,\ k\text{ と }l\text{ が横断する}\}\bigr|=2c(\gamma).`),
      paragraph(["元の証明。左辺で数える集合を ", math(String.raw`A`), " とする。", math(String.raw`A_{<}`), " を ", math(String.raw`k<l`), " の部分、", math(String.raw`A_{>}`), " を ", math(String.raw`l<k`), " の部分とする。自然数の三分律により ", math(String.raw`A=A_{<}\sqcup A_{>}`), " である。二つの通過の横断は順序によらない（", ref("claim_transverse_crossing_symmetric"), "）。頂点の等式も対称なので、添字を入れ替える写像は ", math(String.raw`A_{<}`), " と ", math(String.raw`A_{>}`), " を互いに移す。二度入れ替えると恒等写像なので、これは全単射である。"]),
      displayMath(String.raw`\begin{aligned}
|A|&=|A_{<}|+|A_{>}|&&\bigl(\because\ A=A_{<}\sqcup A_{>}\bigr)\\
&=|A_{<}|+|A_{<}|&&\bigl(\because\ (k,l)\mapsto(l,k)\text{ は全単射}\bigr)\\
&=2|A_{<}|&&\bigl(\because\ \mathbb N\text{ の算術}\bigr)\\
&=2c(\gamma)&&\bigl(\because\ \blkref{def_closed_walk_crossing_number}\bigr).
\end{aligned}`),
      paragraph(["元の結びには、順序つき対と順序なし対の偶奇の解釈が食い違わないとあった。しかし順序つき対の個数は常に偶数であり、横断数の偶奇は任意なので、その結びは誤りである。有限検算とこの主張の Lean 具体版は保管庫へ移し、別の形式証明が使う計数補題は残した。"]),
    ],
  },
  {
    id: "note_kac_ward_direction_gate_crossing_turning_archived",
    targets: ["def_direction_standard_representative"],
    title: { text: "参照用: 方向番号の門の横断数による循環総回転数" },
    body: [
      paragraph(["この論法は閉歩道の循環総回転数が 4 の倍数であることの別証明だが、到達点への依存で使われないため本文から外した。方向番号の標準整数代表は対角ゲージの指数で使うので本文に残す。"]),
      paragraph(["元の定義。閉じた非後退辺列 ", math(String.raw`\gamma=(\vec e_1,\ldots,\vec e_m)`), " で ", math(String.raw`\vec e_{m+1}:=\vec e_1`), " と置く。方向番号の門 ", math(String.raw`3\mid0`), " の正横断数と負横断数を次で定める。方向番号は ", ref("def_oriented_edge_direction"), "、標準代表は ", ref("def_direction_standard_representative"), " による。"]),
      displayMath(String.raw`g_+(\gamma):=\bigl|\{k\in\{1,\ldots,m\}\mid r_4(\operatorname{dir}(\vec e_k))=3,\ r_4(\operatorname{dir}(\vec e_{k+1}))=0\}\bigr|,`),
      displayMath(String.raw`g_-(\gamma):=\bigl|\{k\in\{1,\ldots,m\}\mid r_4(\operatorname{dir}(\vec e_k))=0,\ r_4(\operatorname{dir}(\vec e_{k+1}))=3\}\bigr|.`),
      paragraph(["元の主張。任意の閉じた非後退辺列について、整数の等式 ", math(String.raw`t_{\circ}(\gamma)=4(g_+(\gamma)-g_-(\gamma))`), " が成り立つ。循環総回転数は ", ref("def_cyclic_total_turning"), " による。"]),
      paragraph(["元の証明。", math(String.raw`d_k:=r_4(\operatorname{dir}(\vec e_k))\in\{0,1,2,3\}`), " と置く。閉路性から ", math(String.raw`d_{m+1}=d_1`), " である。非後退接続では反転方向への差 2 は現れない（", ref("def_nonbacktracking_successors"), "）。一歩の回転数の三場合（", ref("def_step_turning"), "）を標準整数代表で読むと次を得る。"]),
      displayMath(String.raw`\tau(\vec e_k,\vec e_{k+1})=\begin{cases}d_{k+1}-d_k+4,&(d_k,d_{k+1})=(3,0),\\d_{k+1}-d_k-4,&(d_k,d_{k+1})=(0,3),\\d_{k+1}-d_k,&\text{それ以外}.\end{cases}`),
      paragraph(["第一の場合は ", math(String.raw`-3+4=1`), "、第二の場合は ", math(String.raw`3-4=-1`), " であり、それ以外の許される組では差は ", math(String.raw`0,1,-1`), " のいずれかである。有限和を取る。"]),
      displayMath(String.raw`\begin{aligned}
t_{\circ}(\gamma)
&=\sum_{k=1}^{m}\tau(\vec e_k,\vec e_{k+1})
&&\bigl(\because\ \blkref{def_cyclic_total_turning}\bigr)\\
&=\sum_{k=1}^{m}(d_{k+1}-d_k)+4g_+(\gamma)-4g_-(\gamma)
&&\bigl(\because\ \text{直前の場合分け}\bigr)\\
&=d_{m+1}-d_1+4g_+(\gamma)-4g_-(\gamma)
&&\bigl(\because\ \mathbb Z\text{ の有限和の望遠和}\bigr)\\
&=4g_+(\gamma)-4g_-(\gamma)
&&\bigl(\because\ d_{m+1}=d_1\bigr)\\
&=4(g_+(\gamma)-g_-(\gamma))
&&\bigl(\because\ \mathbb Z\text{ の分配法則}\bigr).
\end{aligned}`),
      paragraph(["この論法は有限集合の個数と整数の有限和だけを使う。有限検算と Lean 二版は、それぞれ SageMath と Lean の保管庫へ移した。"]),
    ],
  },
  {
    id: "note_kac_ward_contact_elimination_by_splitting_archived",
    targets: ["claim_crossing_free_contact_elimination_phase"],
    title: { text: "参照用: 接触点分割の旧帰納法" },
    body: [
      paragraph(["採用経路の接触点分割は回転位相と交差形式も追跡する。旧主張は到達点から引用されず、採用経路の証明にも使わないため、元の主張と証明を保存する。"]),
      paragraph(["元の主張「接触対数の整礎帰納は台の辺が相異なる閉歩道を頂点単純な閉路族へ分ける」:"]),
                paragraph([
                  "台の辺が相異なる任意の閉じた非後退辺列 ",
                  math(String.raw`\gamma`), "（", ref("claim_edge_simple_contact_split"),
                  " の仮定）について、ある自然数 ", math(String.raw`n\in\mathbb N`), "、",
                  math(String.raw`1\le n`), " と、台の辺が相異なる閉じた非後退辺列の有限列 ",
                  math(String.raw`(\delta_1,\ldots,\delta_n)`), " が存在して、次の三つが成り立つ。",
                ]),
                list([
                  [
                    "任意の ", math(String.raw`i\in\{1,\ldots,n\}`), " について ",
                    math(String.raw`n_{\mathrm{ct}}(\delta_i)=0`),
                    "、すなわち通過の頂点は相異なる（接触対数は ", ref("def_contact_pair_count"), "）。",
                  ],
                  [
                    "各 ", math(String.raw`\delta_i`), " の台の辺集合は互いに交わらず、それらの合併は ",
                    math(String.raw`\gamma`), " の台の辺集合に等しい。",
                  ],
                  [
                    "切断線偶奇について自然数の偶奇の組の等式 ",
                    math(String.raw`\left(\left(\sum_{i=1}^{n}h(\delta_i)\right)\bmod2,
\left(\sum_{i=1}^{n}v(\delta_i)\right)\bmod2\right)=\bigl(h(\gamma),v(\gamma)\bigr)`),
                    " が成り立つ。",
                  ],
                ]),
      paragraph(["元の証明:"]),
                paragraph([
                  "接触対数 ", math(String.raw`n_{\mathrm{ct}}(\gamma)\in\mathbb N`),
                  " についての累積帰納で示す。接触対数がこれより小さいすべての台の辺が相異なる閉歩道で主張が成り立つと仮定する。自然数の線型順序は整礎なので、この帰納ですべての場合が尽くされる。",
                ]),
                paragraph([
                  "第一に ", math(String.raw`n_{\mathrm{ct}}(\gamma)=0`), " なら、",
                  math(String.raw`n:=1`), "、", math(String.raw`\delta_1:=\gamma`),
                  " と取る。三条件はいずれも一項だけの族についての等式である。接触対が無いことは、異なる二添字の通過の頂点が一致しないことそのものである（",
                  ref("def_contact_pair_count"), "）。",
                ]),
                paragraph([
                  "第二に ", math(String.raw`1\le n_{\mathrm{ct}}(\gamma)`),
                  " なら、接触対の有限集合は空でないので、通過の頂点を共有する添字 ",
                  math(String.raw`k<l`), " を取れる。", ref("claim_edge_simple_contact_split"),
                  " により二本の台の辺が相異なる閉じた非後退辺列 ",
                  math(String.raw`\gamma_A,\gamma_B`), " を得る。接触対数について",
                ]),
                displayMath(String.raw`\begin{aligned}
n_{\mathrm{ct}}(\gamma_A)
&\le n_{\mathrm{ct}}(\gamma_A)+n_{\mathrm{ct}}(\gamma_B)
&&\bigl(\because\ n_{\mathrm{ct}}(\gamma_B)\in\mathbb N\text{ と自然数の加法の単調性}\bigr)\\
&<n_{\mathrm{ct}}(\gamma)
&&\bigl(\because\ \blkref{claim_contact_split_pair_descent}\bigr)
\end{aligned}`),
                paragraph([
                  "であり、同じ二行の鎖で ", math(String.raw`n_{\mathrm{ct}}(\gamma_B)<n_{\mathrm{ct}}(\gamma)`),
                  " も成り立つ。帰納法の仮定から ", math(String.raw`\gamma_A`), " を分ける族 ",
                  math(String.raw`(\alpha_1,\ldots,\alpha_p)`), " と ", math(String.raw`\gamma_B`),
                  " を分ける族 ", math(String.raw`(\beta_1,\ldots,\beta_q)`),
                  " を得る。この二列を順に連結して ",
                  math(String.raw`(\delta_1,\ldots,\delta_{p+q}):=(\alpha_1,\ldots,\alpha_p,\beta_1,\ldots,\beta_q)`),
                  " と置く。", math(String.raw`1\le p`), " と ", math(String.raw`1\le q`),
                  " なので空でなく、各成員の接触対数は零である。",
                ]),
                paragraph([
                  "台の辺集合について、帰納法の仮定により ", math(String.raw`\alpha`),
                  " 族は ", math(String.raw`\gamma_A`), " の集合を、", math(String.raw`\beta`),
                  " 族は ", math(String.raw`\gamma_B`), " の集合をそれぞれ互いに交わらず分ける。さらに ",
                  ref("claim_edge_simple_contact_split"), " により ", math(String.raw`\gamma_A`),
                  " と ", math(String.raw`\gamma_B`), " の台の辺集合は互いに交わらず、合併が ",
                  math(String.raw`\gamma`), " の台の辺集合である。従って連結した族も ",
                  math(String.raw`\gamma`), " の台の辺集合を互いに交わらず分ける。",
                ]),
                paragraph(["横の切断線偶奇は"]),
                displayMath(String.raw`\begin{aligned}
\left(\sum_{i=1}^{p+q}h(\delta_i)\right)\bmod2
&=\left(\sum_{i=1}^{p}h(\alpha_i)+\sum_{j=1}^{q}h(\beta_j)\right)\bmod2
&&\bigl(\because\ \text{互いに素な有限和の分割}\bigr)\\
&=\left(\left(\sum_{i=1}^{p}h(\alpha_i)\right)\bmod2
+\left(\sum_{j=1}^{q}h(\beta_j)\right)\bmod2\right)\bmod2
&&\bigl(\because\ \text{法 }2\text{ の加法の合同}\bigr)\\
&=\bigl(h(\gamma_A)+h(\gamma_B)\bigr)\bmod2
&&\bigl(\because\ \text{帰納法の仮定の二式}\bigr)\\
&=h(\gamma)
&&\bigl(\because\ \blkref{claim_contact_split_seam_parity}\bigr)
\end{aligned}`),
                paragraph([
                  "であり、縦の切断線偶奇にも同じ四行の鎖を適用する。以上で帰納が閉じた。全過程は有限集合、自然数の整礎順序、有限和、二で割った余りだけで閉じ、実数体も複素数体も現れない。",
                ]),
    ],
  },
  {
    id: "note_kac_ward_crossing_elimination_by_smoothing_archived",
    targets: ["claim_edge_distinct_crossing_elimination_parity"],
    title: { text: "参照用: 横断消去の旧帰納法" },
    body: [
      paragraph(["採用経路の横断消去は辺の台と交差形式も追跡する。旧主張はその経路から引用されず、到達点の証明に使わないため、元の主張と証明を保存する。"]),
      paragraph(["元の主張「横断数の整礎帰納は閉歩道を横断のない有限族へ分ける」:"]),
                      paragraph([
                        "任意の閉じた非後退辺列 ", math(String.raw`\gamma`),
                        "（", ref("def_closed_nonbacktracking_walk"), "）について、ある自然数 ",
                        math(String.raw`n\in\mathbb N`), "、", math(String.raw`1\le n`),
                        " と、閉じた非後退辺列の有限列 ",
                        math(String.raw`(\delta_1,\ldots,\delta_n)`),
                        " が存在して、次の三つが成り立つ。",
                      ]),
                      list([
                        [
                          "任意の ", math(String.raw`i\in\{1,\ldots,n\}`), " について ",
                          math(String.raw`c(\delta_i)=0`),
                          "（横断数は ", ref("def_closed_walk_crossing_number"), "）。",
                        ],
                        [
                          "整数の等式 ",
                          math(String.raw`\sum_{i=1}^{n}t_{\circ}(\delta_i)=t_{\circ}(\gamma)`),
                          "（循環総回転数は ", ref("def_cyclic_total_turning"), "）。",
                        ],
                        [
                          "自然数の偶奇の組の等式 ",
                          math(String.raw`\left(\left(\sum_{i=1}^{n}h(\delta_i)\right)\bmod2,
\left(\sum_{i=1}^{n}v(\delta_i)\right)\bmod2\right)=\bigl(h(\gamma),v(\gamma)\bigr)`),
                          "（切断線偶奇は ", ref("def_edge_sequence_seam_parities"), "）。",
                        ],
                      ]),
      paragraph(["元の証明:"]),
                      paragraph([
                        "横断数 ", math(String.raw`c(\gamma)\in\mathbb N`),
                        " についての累積帰納で示す。すなわち、横断数が ",
                        math(String.raw`c(\gamma)`),
                        " より小さいすべての閉じた非後退辺列で主張が成り立つと仮定して、",
                        math(String.raw`\gamma`),
                        " で主張を示す。自然数の線型順序は整礎なので、この帰納ですべての閉じた非後退辺列が尽くされる。",
                      ]),
                      paragraph([
                        "場合分けの第一は ", math(String.raw`c(\gamma)=0`), " のときである。",
                        math(String.raw`n:=1`), "、", math(String.raw`\delta_1:=\gamma`),
                        " と取る。第一の条件は ", math(String.raw`c(\delta_1)=c(\gamma)=0`),
                        " である。第二・第三の条件の左辺は一項の和なので、それぞれ ",
                        math(String.raw`t_{\circ}(\gamma)`), " と ",
                        math(String.raw`\bigl(h(\gamma)\bmod2,\ v(\gamma)\bmod2\bigr)`),
                        " に等しく、", math(String.raw`h(\gamma),v(\gamma)\in\{0,1\}`),
                        " により二で割った余りは自身に等しい（",
                        ref("def_edge_sequence_seam_parities"), "）。",
                      ]),
                      paragraph([
                        "場合分けの第二は ", math(String.raw`1\le c(\gamma)`), " のときである。",
                        ref("def_closed_walk_crossing_number"),
                        " により横断する添字対の有限集合の元の個数が ",
                        math(String.raw`1`), " 以上なので、この集合は空でなく、横断する添字 ",
                        math(String.raw`k<l`), " が取れる。", ref("def_smoothed_split_edge_sequences"),
                        " の二本の辺列 ", math(String.raw`\gamma_A,\gamma_B`),
                        " は閉じた非後退辺列である（", ref("claim_smoothing_splits_closed_walk"),
                        "）。横断数について",
                      ]),
                      displayMath(String.raw`\begin{aligned}
c(\gamma_A)
&\le c(\gamma_A)+c(\gamma_B)
&&\bigl(\because\ c(\gamma_B)\in\mathbb N\text{ と自然数の加法の単調性}\bigr)\\
&<c(\gamma)
&&\bigl(\because\ \blkref{claim_smoothing_split_crossing_descent}\bigr)
\end{aligned}`),
                      paragraph([
                        "であり、同じ二行の鎖で ", math(String.raw`c(\gamma_B)<c(\gamma)`),
                        " も成り立つ。従って帰納法の仮定を ", math(String.raw`\gamma_A`),
                        " と ", math(String.raw`\gamma_B`), " のそれぞれに適用でき、有限列 ",
                        math(String.raw`(\alpha_1,\ldots,\alpha_p)`), " と ",
                        math(String.raw`(\beta_1,\ldots,\beta_q)`),
                        " で、各成員の横断数が ", math(String.raw`0`),
                        " であり、三つの条件を ", math(String.raw`\gamma_A`), " と ",
                        math(String.raw`\gamma_B`), " について満たすものを得る。連結した有限列",
                      ]),
                      displayMath(String.raw`(\delta_1,\ldots,\delta_{p+q})
:=(\alpha_1,\ldots,\alpha_p,\beta_1,\ldots,\beta_q)`),
                      paragraph([
                        "を取る。", math(String.raw`1\le p`), " と ", math(String.raw`1\le q`),
                        " により ", math(String.raw`1\le p+q`),
                        " であり、各成員の横断数は ", math(String.raw`0`),
                        " である。第二の条件は",
                      ]),
                      displayMath(String.raw`\begin{aligned}
\sum_{i=1}^{p+q}t_{\circ}(\delta_i)
&=\sum_{i=1}^{p}t_{\circ}(\alpha_i)+\sum_{j=1}^{q}t_{\circ}(\beta_j)
&&\bigl(\because\ \text{互いに素な有限和の分割}\bigr)\\
&=t_{\circ}(\gamma_A)+t_{\circ}(\gamma_B)
&&\bigl(\because\ \text{帰納法の仮定の二式}\bigr)\\
&=t_{\circ}(\gamma)
&&\bigl(\because\ \blkref{claim_smoothing_split_turning_sum}\bigr)
\end{aligned}`),
                      paragraph([
                        "で従う。第三の条件は、横の成分について",
                      ]),
                      displayMath(String.raw`\begin{aligned}
\left(\sum_{i=1}^{p+q}h(\delta_i)\right)\bmod2
&=\left(\sum_{i=1}^{p}h(\alpha_i)+\sum_{j=1}^{q}h(\beta_j)\right)\bmod2
&&\bigl(\because\ \text{互いに素な有限和の分割}\bigr)\\
&=\left(\left(\sum_{i=1}^{p}h(\alpha_i)\right)\bmod2
  +\left(\sum_{j=1}^{q}h(\beta_j)\right)\bmod2\right)\bmod2
&&\bigl(\because\ \text{法 }2\text{ の加法の合同}\bigr)\\
&=\bigl(h(\gamma_A)+h(\gamma_B)\bigr)\bmod2
&&\bigl(\because\ \text{帰納法の仮定の二式}\bigr)\\
&=h(\gamma)
&&\bigl(\because\ \blkref{claim_smoothing_split_seam_parity}\bigr)
\end{aligned}`),
                      paragraph([
                        "で従い、縦の成分 ", math(String.raw`v`),
                        " についても同じ四行の鎖が成り立つ。以上で両方の場合が尽くされた。",
                        "全過程は自然数の順序についての累積帰納と、整数の有限和、二で割った余りだけで閉じ、",
                        "実数体も複素数体も現れない。この分解により、閉歩道の循環総回転数と切断線偶奇の追跡は、",
                        "横断のない閉歩道の有限族の上の和へ帰着される。",
                      ]),
    ],
  },
  {
    id: "note_kac_ward_nonbacktracking_permutations_archived",
    targets: ["def_kac_ward_determinants"],
    title: { text: "不採用経路: 非後退置換の集合" },
    body: [
      paragraph(["Pfaffian 経路で平方恒等式を閉じたため、行列式の置換展開による直接比較は採らない。元の定義を保存する。"]),
      paragraph([
        "非後退置換の集合 ",
        math(String.raw`\operatorname{Perm}_{\mathrm{nb}}(\vec E_L)\subset\operatorname{Perm}(\vec E_L)`),
        " を",
      ]),
      displayMath(String.raw`\operatorname{Perm}_{\mathrm{nb}}(\vec E_L):=
\bigl\{\varphi\in\operatorname{Perm}(\vec E_L)\ \bigm|\
\text{任意の }\vec f\in\vec E_L\text{ について }
\varphi(\vec f)\ne\vec f\Longrightarrow
\varphi(\vec f)\in\operatorname{Next}(\vec f)\bigr\}`),
      paragraph([
        "で定める。置換の集合は ", ref("def_row_permutation"),
        " を有限集合 ", math(String.raw`\vec E_L`),
        " に適用したもの、直ちに引き返さない後続辺の集合 ",
        math(String.raw`\operatorname{Next}`), " は ",
        ref("def_nonbacktracking_successors"),
        " で定めた。有限集合の置換の有限集合の部分集合であり、",
        "所属の判定は向き付き辺の有限個の比較で決まる。",
      ]),
    ],
  },
  {
    id: "note_kac_ward_permutation_return_archived",
    targets: ["def_kac_ward_determinants"],
    title: { text: "不採用経路: 置換の反復と最小回帰時刻" },
    body: [
      paragraph(["Pfaffian 経路で平方恒等式を閉じたため、置換軌道による直接比較は採らない。元の二定義と主張・証明を保存する。"]),
      paragraph(["元の定義「置換の反復合成」:"]),
      paragraph([
        "置換 ", math(String.raw`\varphi\in\operatorname{Perm}(\vec E_L)`),
        "（", ref("def_row_permutation"), " を有限集合 ", math(String.raw`\vec E_L`),
        " に適用したもの）と ", math(String.raw`k\in\mathbb N`),
        " に対し、反復合成 ", math(String.raw`\varphi^{\circ k}:\vec E_L\to\vec E_L`), " を",
      ]),
      displayMath(String.raw`\varphi^{\circ 0}:=\mathrm{id}_{\vec E_L},\qquad
\varphi^{\circ(k+1)}:=\varphi\circ\varphi^{\circ k}`),
      paragraph([
        "で再帰的に定める。", ref("def_row_permutation"),
        " により置換の合成と恒等写像は再び置換なので、各 ",
        math(String.raw`\varphi^{\circ k}`),
        " は置換である。この定義は有限集合の写像の有限回の合成だけで閉じる。",
      ]),
      paragraph(["元の主張「反復合成の回帰の存在」:"]),
      paragraph([
        "任意の ", math(String.raw`\varphi\in\operatorname{Perm}(\vec E_L)`),
        " と ", math(String.raw`\vec e\in\vec E_L`), " について、",
        math(String.raw`1\le k`), " かつ ",
        math(String.raw`\varphi^{\circ k}(\vec e)=\vec e`),
        " を満たす自然数 ", math(String.raw`k\in\mathbb N`), " が存在する。",
      ]),
      paragraph(["元の証明:"]),
      paragraph([
        math(String.raw`N:=|\vec E_L|\in\mathbb N`), " と置く。写像 ",
        math(String.raw`\{0,1,\ldots,N\}\to\vec E_L,\ j\mapsto\varphi^{\circ j}(\vec e)`),
        " の定義域の元の個数は ", math(String.raw`N+1`),
        " で、終域の元の個数 ", math(String.raw`N`),
        " より大きいので、この写像は単射でない（鳩の巣原理）。よって ",
        math(String.raw`j<l`), " かつ ",
        math(String.raw`\varphi^{\circ j}(\vec e)=\varphi^{\circ l}(\vec e)`),
        " を満たす ", math(String.raw`j,l\in\{0,1,\ldots,N\}`),
        " がある。ここで次の式鎖を得る。",
      ]),
      displayMath(String.raw`\begin{aligned}
\varphi^{\circ j}\bigl(\varphi^{\circ(l-j)}(\vec e)\bigr)
&=\varphi^{\circ l}(\vec e)
&&\bigl(\because\ \text{元の定義「置換の反復合成」の再帰を }l-j\text{ 回適用}\bigr)\\
&=\varphi^{\circ j}(\vec e)
&&\bigl(\because\ \varphi^{\circ j}(\vec e)=\varphi^{\circ l}(\vec e)\text{ の選択}\bigr)
\end{aligned}`),
      paragraph([
        "置換 ", math(String.raw`\varphi^{\circ j}`),
        " の単射性（", ref("def_row_permutation"), "）により ",
        math(String.raw`\varphi^{\circ(l-j)}(\vec e)=\vec e`),
        " を得る。", math(String.raw`k:=l-j`), " は ",
        math(String.raw`1\le k`),
        " を満たす。全過程は有限集合の写像と自然数の比較だけで閉じる。",
      ]),
      paragraph(["元の定義「最小回帰時刻」:"]),
      paragraph([
        math(String.raw`\varphi\in\operatorname{Perm}(\vec E_L)`), " と ",
        math(String.raw`\vec e\in\vec E_L`), " に対し、最小回帰時刻 ",
        math(String.raw`r_{\varphi}(\vec e)\in\mathbb N`), " を",
      ]),
      displayMath(String.raw`r_{\varphi}(\vec e):=
\min\{\,k\in\mathbb N\mid 1\le k,\ \varphi^{\circ k}(\vec e)=\vec e\,\}`),
      paragraph([
        "で定める。この集合は元の主張「反復合成の回帰の存在」により空でなく、自然数の空でない部分集合は最小元を持つので、",
        "この定義は well-defined である。定義から ",
        math(String.raw`1\le r_{\varphi}(\vec e)`), " かつ ",
        math(String.raw`\varphi^{\circ r_{\varphi}(\vec e)}(\vec e)=\vec e`),
        " であり、", math(String.raw`1\le k<r_{\varphi}(\vec e)`),
        " なる ", math(String.raw`k\in\mathbb N`), " については ",
        math(String.raw`\varphi^{\circ k}(\vec e)\ne\vec e`), " である。",
      ]),
    ],
  },
  {
    id: "note_moved_orbit_closed_nonbacktracking_archived",
    targets: ["def_kac_ward_determinants"],
    title: { text: "不採用経路: 動く辺の軌道列の閉路性" },
    body: [
      paragraph(["Pfaffian 経路で平方恒等式を閉じたため、置換軌道による直接比較は採らない。元の主張と証明を保存する。"]),
      paragraph(["元の主張:"]),
                        paragraph([
                          math(String.raw`\varphi\in\operatorname{Perm}(\vec E_L)`), " が、任意の ",
                          math(String.raw`\vec f\in\vec E_L`), " について",
                        ]),
                        displayMath(String.raw`\varphi(\vec f)\ne\vec f\Longrightarrow
\varphi(\vec f)\in\operatorname{Next}(\vec f)`),
                        paragraph([
                          "を満たすとし（", ref("def_nonbacktracking_successors"), "）、",
                          math(String.raw`\vec e\in\vec E_L`), " は ",
                          math(String.raw`\varphi(\vec e)\ne\vec e`), " を満たすとする。",
                          math(String.raw`r:=r_{\varphi}(\vec e)`), " と置く。このとき軌道列 ",
                          math(String.raw`\gamma_{\varphi}(\vec e)`), "（",
                          "参照用ノート「不採用経路: 軌道列」", "）について次が成り立つ。",
                          "第一に、各項 ", math(String.raw`\varphi^{\circ(k-1)}(\vec e)`),
                          "（", math(String.raw`1\le k\le r`), "）は ",
                          math(String.raw`\varphi\bigl(\varphi^{\circ(k-1)}(\vec e)\bigr)\ne\varphi^{\circ(k-1)}(\vec e)`),
                          " を満たす。第二に、", math(String.raw`\gamma_{\varphi}(\vec e)`),
                          " は閉じた非後退辺列である（", ref("def_closed_nonbacktracking_walk"),
                          "）。第三に、", math(String.raw`r`), " 個の項は相異なる。",
                        ]),
      paragraph(["元の証明:"]),
                        paragraph([
                          "第一の主張。", math(String.raw`k\in\mathbb N`), "、",
                          math(String.raw`1\le k\le r`), " とし、",
                          math(String.raw`\varphi\bigl(\varphi^{\circ(k-1)}(\vec e)\bigr)=\varphi^{\circ(k-1)}(\vec e)`),
                          " と仮定する。", "元の定義「置換の反復合成」", " により左辺は ",
                          math(String.raw`\varphi^{\circ(k-1)}\bigl(\varphi(\vec e)\bigr)`),
                          " に等しい（再帰をほどくと ",
                          math(String.raw`\varphi\circ\varphi^{\circ(k-1)}=\varphi^{\circ(k-1)}\circ\varphi`),
                          "）。よって ",
                          math(String.raw`\varphi^{\circ(k-1)}\bigl(\varphi(\vec e)\bigr)=\varphi^{\circ(k-1)}(\vec e)`),
                          " であり、置換 ", math(String.raw`\varphi^{\circ(k-1)}`),
                          " の単射性（", ref("def_row_permutation"), "）により ",
                          math(String.raw`\varphi(\vec e)=\vec e`),
                          " となる。これは仮定 ", math(String.raw`\varphi(\vec e)\ne\vec e`),
                          " に矛盾する。",
                        ]),
                        paragraph([
                          "第二の主張。まず隣接する二項の接続を見る。",
                          math(String.raw`k\in\mathbb N`), "、",
                          math(String.raw`1\le k\le r-1`), " について、第 ", math(String.raw`k`),
                          " 項 ", math(String.raw`\varphi^{\circ(k-1)}(\vec e)`),
                          " は第一の主張により ",
                          math(String.raw`\varphi\bigl(\varphi^{\circ(k-1)}(\vec e)\bigr)\ne\varphi^{\circ(k-1)}(\vec e)`),
                          " を満たすので、", math(String.raw`\varphi`), " への仮定により",
                        ]),
                        displayMath(String.raw`\varphi^{\circ k}(\vec e)
=\varphi\bigl(\varphi^{\circ(k-1)}(\vec e)\bigr)
\in\operatorname{Next}\bigl(\varphi^{\circ(k-1)}(\vec e)\bigr)
\qquad\bigl(\because\ \text{元の定義「置換の反復合成」}\text{ と }\varphi\text{ への仮定}\bigr)`),
                        paragraph([
                          "であり、", math(String.raw`\gamma_{\varphi}(\vec e)`),
                          " は非後退辺列である（", ref("def_nonbacktracking_edge_sequence"),
                          "）。次に閉性を見る。終項 ",
                          math(String.raw`\varphi^{\circ(r-1)}(\vec e)`),
                          " も第一の主張により動くので、", math(String.raw`\varphi`), " への仮定により",
                        ]),
                        displayMath(String.raw`\vec e
=\varphi^{\circ r}(\vec e)
=\varphi\bigl(\varphi^{\circ(r-1)}(\vec e)\bigr)
\in\operatorname{Next}\bigl(\varphi^{\circ(r-1)}(\vec e)\bigr)
\qquad\bigl(\because\ \text{元の定義「最小回帰時刻」}\text{ と }\text{元の定義「置換の反復合成」}\text{ と }\varphi\text{ への仮定}\bigr)`),
                        paragraph([
                          "である。第 1 項は ",
                          math(String.raw`\varphi^{\circ 0}(\vec e)=\vec e`),
                          " なので、", math(String.raw`\gamma_{\varphi}(\vec e)`),
                          " は閉じている（", ref("def_closed_nonbacktracking_walk"), "）。",
                        ]),
                        paragraph([
                          "第三の主張。", math(String.raw`j,l\in\mathbb N`), "、",
                          math(String.raw`0\le j<l\le r-1`), " とし、",
                          math(String.raw`\varphi^{\circ j}(\vec e)=\varphi^{\circ l}(\vec e)`),
                          " と仮定する。", "元の定義「置換の反復合成」", " の再帰を ",
                          math(String.raw`l-j`), " 回ほどくと ",
                          math(String.raw`\varphi^{\circ l}(\vec e)=\varphi^{\circ j}\bigl(\varphi^{\circ(l-j)}(\vec e)\bigr)`),
                          " なので、置換 ", math(String.raw`\varphi^{\circ j}`),
                          " の単射性（", ref("def_row_permutation"), "）により ",
                          math(String.raw`\varphi^{\circ(l-j)}(\vec e)=\vec e`),
                          " を得る。ところが ", math(String.raw`1\le l-j\le r-1<r`),
                          " なので、これは ", "元の定義「最小回帰時刻」",
                          " の最小性に矛盾する。よって ", math(String.raw`r`),
                          " 個の項は相異なる。全過程は有限集合の写像の反復と自然数の比較だけで閉じる。",
                        ]),
    ],
  },
  {
    id: "note_kac_ward_moved_orbit_partition_archived",
    targets: ["def_kac_ward_determinants"],
    title: { text: "不採用経路: 動く辺の軌道族による分割" },
    body: [
      paragraph(["Pfaffian 経路で平方恒等式を閉じたため、置換軌道による直接比較は採らない。元の定義・主張・証明を保存する。"]),
      paragraph(["元の定義「置換が動かす向き付き辺の集合」:"]),
      paragraph([
      math(String.raw`\varphi\in\operatorname{Perm}(\vec E_L)`), " に対し、",
      math(String.raw`\varphi`), " が動かす向き付き辺の集合を",
      ]),
      displayMath(String.raw`M(\varphi):=\{\,\vec e\in\vec E_L\mid
      \varphi(\vec e)\ne\vec e\,\}`),
      paragraph([
      "で定める。", math(String.raw`\vec E_L`), " は有限集合（",
      ref("def_oriented_edges"), "）なので、", math(String.raw`M(\varphi)`),
      " も有限集合である。",
      ]),
      paragraph(["元の定義「動く辺の相異なる軌道の族」:"]),
      paragraph([
      math(String.raw`\vec e,\vec f\in M(\varphi)`), " に対して、",
      math(String.raw`\vec e\sim_{\varphi}\vec f`), " を ",
      math(String.raw`\vec f\in O_{\varphi}(\vec e)`),
      " で定める。同じ軌道集合を重複して数えない軌道族を",
      ]),
      displayMath(String.raw`\mathcal C(\varphi):=
      \{\,O_{\varphi}(\vec e)\mid \vec e\in M(\varphi)\,\}`),
      paragraph([
      "で定める。右辺は軌道集合を元とする集合なので、相異なる始点が同じ軌道を与える場合も、",
      "その軌道集合自身を同値類の代表として一度だけ含める。",
      ]),
      paragraph(["元の主張:"]),
      paragraph([
      math(String.raw`\varphi\in\operatorname{Perm}(\vec E_L)`), " とする。軌道族 ",
      math(String.raw`\mathcal C(\varphi)`), "（", "参照用ノート「不採用経路: 動く辺の軌道族による分割」の動く辺の相異なる軌道の族",
      "）は次を満たす。",
      ]),
      list([
      [math(String.raw`\mathcal C(\varphi)`), " の各元は空でない。"],
      [
      math(String.raw`C_1,C_2\in\mathcal C(\varphi)`), " かつ ",
      math(String.raw`C_1\ne C_2`), " ならば ",
      math(String.raw`C_1\cap C_2=\emptyset`), " である。",
      ],
      [math(String.raw`\bigcup_{C\in\mathcal C(\varphi)}C=M(\varphi)`), " である。"],
      ]),
      paragraph([
      "したがって ", math(String.raw`\sim_{\varphi}`), " は ",
      math(String.raw`M(\varphi)`), " 上の同値関係であり、",
      math(String.raw`\mathcal C(\varphi)`), " はその同値類の集合である。",
      ]),
      paragraph(["元の証明:"]),
      paragraph([
      "まず、", math(String.raw`\vec f\in O_{\varphi}(\vec e)`), " ならば ",
      math(String.raw`O_{\varphi}(\vec f)=O_{\varphi}(\vec e)`), " であることを示す。",
      "参照用ノート「不採用経路: 置換の軌道集合」により、ある ",
      math(String.raw`j\in\mathbb N`), " が存在して ",
      math(String.raw`\vec f=\varphi^{\circ j}(\vec e)`), " である。任意の ",
      math(String.raw`k\in\mathbb N`), " について",
      ]),
      displayMath(String.raw`\begin{aligned}
      \varphi^{\circ k}(\vec f)
      &=\varphi^{\circ k}\bigl(\varphi^{\circ j}(\vec e)\bigr)
      &&\bigl(\because\ \vec f=\varphi^{\circ j}(\vec e)\bigr)\\
      &=\varphi^{\circ(k+j)}(\vec e)
      &&\bigl(\because\ \text{元の定義「置換の反復合成」}\text{ の再帰}\bigr)
      \end{aligned}`),
      paragraph([
      "なので ", math(String.raw`O_{\varphi}(\vec f)\subset O_{\varphi}(\vec e)`),
      " である。", math(String.raw`j`), " は ",
      math(String.raw`0\le j<r_{\varphi}(\vec e)`), " の代表へ取り直せる。",
      "元の定義「最小回帰時刻」", " により",
      ]),
      displayMath(String.raw`\begin{aligned}
      \varphi^{\circ(r_{\varphi}(\vec e)-j)}(\vec f)
      &=\varphi^{\circ r_{\varphi}(\vec e)}(\vec e)
      &&\bigl(\because\ \vec f=\varphi^{\circ j}(\vec e)\text{ と }\text{元の定義「置換の反復合成」}\bigr)\\
      &=\vec e
      &&\bigl(\because\ \text{元の定義「最小回帰時刻」}\bigr)
      \end{aligned}`),
      paragraph([
      "なので、同じ包含を ", math(String.raw`(\vec f,\vec e)`),
      " に適用して逆包含を得る。よって二つの軌道集合は等しい。",
      ]),
      paragraph([
      "各軌道が空でないこと。", math(String.raw`O_{\varphi}(\vec e)\in\mathcal C(\varphi)`),
      " とすると、", "元の定義「置換の反復合成」", " の ",
      math(String.raw`\varphi^{\circ0}=\mathrm{id}_{\vec E_L}`), " により ",
      math(String.raw`\vec e\in O_{\varphi}(\vec e)`), " である。",
      ]),
      paragraph([
      "相異なる二軌道が互いに素であること。二軌道が ",
      math(String.raw`\vec f`), " を共有すると仮定する。直前に示した等式を二度使うと",
      ]),
      displayMath(String.raw`\begin{aligned}
      O_{\varphi}(\vec e_1)
      &=O_{\varphi}(\vec f)
      &&\bigl(\because\ \vec f\in O_{\varphi}(\vec e_1)\bigr)\\
      &=O_{\varphi}(\vec e_2)
      &&\bigl(\because\ \vec f\in O_{\varphi}(\vec e_2)\bigr)
      \end{aligned}`),
      paragraph([
      "となる。したがって相異なる二軌道は交わらない。",
      ]),
      paragraph([
      "合併の等式を両包含で示す。", math(String.raw`\vec f\in O_{\varphi}(\vec e)`),
      "、", math(String.raw`\vec e\in M(\varphi)`), " とする。",
      "参照用ノート「不採用経路: 動く辺の軌道列の閉路性」", " の第一の主張により、軌道の各項は動くので ",
      math(String.raw`\vec f\in M(\varphi)`), " である。よって左辺は右辺に含まれる。逆に ",
      math(String.raw`\vec e\in M(\varphi)`), " ならば ",
      math(String.raw`O_{\varphi}(\vec e)\in\mathcal C(\varphi)`), " かつ ",
      math(String.raw`\vec e\in O_{\varphi}(\vec e)`),
      " なので右辺は左辺に含まれる。以上で三条件を得る。反射律は ",
      math(String.raw`\vec e\in O_{\varphi}(\vec e)`),
      "、対称律と推移律は軌道集合の等式から従うので、",
      math(String.raw`\sim_{\varphi}`), " は同値関係である。全過程は有限集合の写像と自然数の加法だけで閉じる。",
      ]),
    ],
  },
  {
    id: "note_moved_orbit_weight_phase_twist_archived",
    targets: ["def_kac_ward_determinants"],
    title: { text: "不採用経路: 動く軌道の遷移成分積の位相とねじれへの分解" },
    body: [
      paragraph(["Pfaffian 経路で平方恒等式を閉じたため、置換軌道の遷移成分積による直接比較は採らない。元の主張と証明を保存する。"]),
      paragraph(["元の主張:"]),
                      paragraph([
                        math(String.raw`(a,b)\in\mathcal S`), "（", ref("def_spin_structures"),
                        "）とする。", math(String.raw`\varphi\in\operatorname{Perm}(\vec E_L)`),
                        " は、任意の ", math(String.raw`\vec f\in\vec E_L`), " について",
                      ]),
                      displayMath(String.raw`\varphi(\vec f)\ne\vec f\Longrightarrow
\varphi(\vec f)\in\operatorname{Next}(\vec f)`),
                      paragraph([
                        "を満たすとし（", ref("def_nonbacktracking_successors"), "）、",
                        math(String.raw`\vec e_0\in\vec E_L`), " は ",
                        math(String.raw`\varphi(\vec e_0)\ne\vec e_0`), " を満たすとする。",
                        math(String.raw`r:=r_{\varphi}(\vec e_0)`), "（",
                        "元の定義「最小回帰時刻」", "）、",
                        math(String.raw`\gamma:=\gamma_{\varphi}(\vec e_0)`), "（",
                        "参照用ノート「不採用経路: 軌道列」", "）、",
                        math(String.raw`C:=O_{\varphi}(\vec e_0)`), "（",
                        "参照用ノート「不採用経路: 置換の軌道集合」", "）と置く。このとき ",
                        math(String.raw`\overline{\mathbb Q}`), " の等式",
                      ]),
                      displayMath(String.raw`\prod_{\vec e\in C}M^{a,b}_{\vec e,\varphi(\vec e)}
=(-1)^{a\,h(\gamma)+b\,v(\gamma)}\cdot\zeta_8^{\,t_{\circ}(\gamma)}`),
                      paragraph([
                        "が成り立つ。左辺の遷移行列は ", ref("def_kac_ward_transition_matrices"),
                        "、右辺の二つの切断線偶奇は ", ref("def_edge_sequence_seam_parities"),
                        "、循環総回転数は ", ref("def_cyclic_total_turning"),
                        "、原始 8 乗根 ", math(String.raw`\zeta_8`), " は ", ref("def_rotation_phase"),
                        " である。右辺の符号は整数だが、部分集合の鎖 ",
                        math(String.raw`\mathbb Z\subset\mathbb Q\subset\overline{\mathbb Q}`),
                        " により ", math(String.raw`\overline{\mathbb Q}`),
                        " の元として掛ける。全ての積は有限であり、実数体も複素数体も現れない。",
                      ]),
      paragraph(["元の証明:"]),
                      paragraph([
                        "第 ", math(String.raw`k`), " 項を ",
                        math(String.raw`\vec\gamma_k:=\varphi^{\circ(k-1)}(\vec e_0)`),
                        "（", math(String.raw`1\le k\le r`), "、",
                        "参照用ノート「不採用経路: 軌道列」", "）と書く。",
                        "参照用ノート「不採用経路: 動く辺の軌道列の閉路性」", " により ",
                        math(String.raw`\gamma`), " は閉じた非後退辺列であり、その ",
                        math(String.raw`r`), " 個の項は相異なり、各項は ",
                        math(String.raw`\varphi(\vec\gamma_k)\ne\vec\gamma_k`), " を満たすので、",
                        math(String.raw`\varphi`), " への仮定により ",
                        math(String.raw`\varphi(\vec\gamma_k)\in\operatorname{Next}(\vec\gamma_k)`),
                        " である。参照用ノート「不採用経路: 置換の軌道集合」により ",
                        math(String.raw`C`), " はこの ", math(String.raw`r`),
                        " 個の項の集合に等しいので、写像 ",
                        math(String.raw`k\mapsto\vec\gamma_k`), " は ",
                        math(String.raw`\{1,\ldots,r\}`), " から ", math(String.raw`C`),
                        " への全単射である。また ", "元の定義「置換の反復合成」", " により ",
                        math(String.raw`1\le k\le r-1`), " で ",
                        math(String.raw`\varphi(\vec\gamma_k)=\vec\gamma_{k+1}`), "、",
                        "元の定義「最小回帰時刻」", " により ",
                        math(String.raw`\varphi(\vec\gamma_r)=\varphi^{\circ r}(\vec e_0)=\vec e_0=\vec\gamma_1`),
                        " である。求めたい積から始める。",
                      ]),
                      displayMath(String.raw`\begin{aligned}
\prod_{\vec e\in C}M^{a,b}_{\vec e,\varphi(\vec e)}
&=\prod_{k=1}^{r}M^{a,b}_{\vec\gamma_k,\varphi(\vec\gamma_k)}
&&\bigl(\because\ \text{全単射 }k\mapsto\vec\gamma_k\text{ による有限積の添字の付け替え}\bigr)\\
&=\prod_{k=1}^{r}\varepsilon_{a,b}\bigl(\varphi(\vec\gamma_k)\bigr)\cdot\rho\bigl(\vec\gamma_k,\varphi(\vec\gamma_k)\bigr)
&&\bigl(\because\ \blkref{def_kac_ward_transition_matrices}\text{ と }\varphi(\vec\gamma_k)\in\operatorname{Next}(\vec\gamma_k)\bigr)\\
&=\left(\prod_{k=1}^{r}\varepsilon_{a,b}\bigl(\varphi(\vec\gamma_k)\bigr)\right)
\left(\prod_{k=1}^{r}\rho\bigl(\vec\gamma_k,\varphi(\vec\gamma_k)\bigr)\right)
&&\bigl(\because\ \overline{\mathbb Q}\text{ の積の可換性と結合性}\bigr)\\
&=\left(\prod_{k=1}^{r}\varepsilon_{a,b}(\vec\gamma_k)\right)
\left(\prod_{k=1}^{r}\rho\bigl(\vec\gamma_k,\varphi(\vec\gamma_k)\bigr)\right)
&&\bigl(\because\ \bigl(\varphi(\vec\gamma_1),\ldots,\varphi(\vec\gamma_r)\bigr)=(\vec\gamma_2,\ldots,\vec\gamma_r,\vec\gamma_1)\text{ と積の可換性}\bigr)\\
&=(-1)^{a\,h(\gamma)+b\,v(\gamma)}
\left(\prod_{k=1}^{r}\rho\bigl(\vec\gamma_k,\varphi(\vec\gamma_k)\bigr)\right)
&&\bigl(\because\ \blkref{claim_walk_twist_sign_product}\text{ を }\mathbb Z\subset\overline{\mathbb Q}\text{ で読み替える}\bigr)\\
&=(-1)^{a\,h(\gamma)+b\,v(\gamma)}
\left(\prod_{k=1}^{r-1}\rho(\vec\gamma_k,\vec\gamma_{k+1})\right)\rho(\vec\gamma_r,\vec\gamma_1)
&&\bigl(\because\ \varphi(\vec\gamma_k)=\vec\gamma_{k+1}\ (1\le k\le r-1)\text{ と }\varphi(\vec\gamma_r)=\vec\gamma_1\bigr)\\
&=(-1)^{a\,h(\gamma)+b\,v(\gamma)}\cdot\zeta_8^{\,t_{\circ}(\gamma)}
&&\bigl(\because\ \text{参照用ノートの元の主張「閉歩道の回転位相積は循環総回転数の冪である」}\bigr)
\end{aligned}`),
                      paragraph([
                        "全過程は有限集合上の有限積と代数的数の演算だけで閉じ、実数体も複素数体も現れない。",
                      ]),
    ],
  },
  {
    id: "note_kac_ward_term_orbit_weight_factorization_archived",
    targets: ["def_kac_ward_determinants"],
    title: { text: "不採用経路: 置換項の重みの軌道ごとの分解" },
    body: [
      paragraph(["Pfaffian 経路で平方恒等式を閉じたため、置換項の軌道別分解による直接比較は採らない。元の主張と証明を保存する。"]),
      paragraph(["元の主張:"]),
                        paragraph([
                          "任意の ", math(String.raw`(a,b)\in\mathcal S`), " と ",
                          math(String.raw`\varphi\in\operatorname{Perm}(\vec E_L)`), " について、置換項（",
                          "参照用ノート「不採用経路: Kac--Ward 行列式の置換項」）は",
                        ]),
                        displayMath(String.raw`T^{a,b}_{\varphi}(x)
=\widehat{\operatorname{sgn}(\varphi)}\cdot
\Bigl(\prod_{\vec e\in\vec E_L\setminus M(\varphi)}K^{a,b}_{\vec e,\vec e}(x)\Bigr)\cdot
\prod_{C\in\mathcal C(\varphi)}\Bigl((-x)^{\lvert C\rvert}
\prod_{\vec e\in C}\widehat{M^{a,b}_{\vec e,\varphi(\vec e)}}\Bigr)`),
                        paragraph([
                          "と分解する。ここで ", math(String.raw`M(\varphi)`), " は ",
                          "参照用ノート「不採用経路: 動く辺の軌道族による分割」の置換が動かす向き付き辺の集合", "、", math(String.raw`\mathcal C(\varphi)`), " は ",
                          "参照用ノート「不採用経路: 動く辺の軌道族による分割」の動く辺の相異なる軌道の族", "、", math(String.raw`\lvert C\rvert\in\mathbb N`),
                          " は有限集合 ", math(String.raw`C`), " の元の個数（",
                          ref("def_cardinality_notation"), "）である。両辺は ",
                          math(String.raw`\overline{\mathbb Q}[x]`),
                          " の元であり、実数体も複素数体も現れない。",
                        ]),
                            paragraph(["元の証明:"]),
                        paragraph([
                          "有限個の互いに素な部分集合への添字集合の分割で可換環の有限積が部分ごとの積の積に分かれることは、",
                          "部分の個数についての帰納法で積の結合則と可換則から出る（空の積は ",
                          math(String.raw`1`), "）。以下でこれを二度使う。求めたい値から始める。",
                        ]),
                        displayMath(String.raw`\begin{aligned}
T^{a,b}_{\varphi}(x)
&=\widehat{\operatorname{sgn}(\varphi)}
\prod_{\vec e\in\vec E_L}K^{a,b}_{\vec e,\varphi(\vec e)}(x)
&&\bigl(\because\ \text{参照用ノート「不採用経路: Kac--Ward 行列式の置換項」の定義}\bigr)\\
&=\widehat{\operatorname{sgn}(\varphi)}\cdot
\Bigl(\prod_{\vec e\in\vec E_L\setminus M(\varphi)}K^{a,b}_{\vec e,\varphi(\vec e)}(x)\Bigr)\cdot
\prod_{\vec e\in M(\varphi)}K^{a,b}_{\vec e,\varphi(\vec e)}(x)
&&\bigl(\because\ \vec E_L\setminus M(\varphi)\text{ と }M(\varphi)\text{ は }\vec E_L\text{ を互いに素に覆う}\bigr)\\
&=\widehat{\operatorname{sgn}(\varphi)}\cdot
\Bigl(\prod_{\vec e\in\vec E_L\setminus M(\varphi)}K^{a,b}_{\vec e,\vec e}(x)\Bigr)\cdot
\prod_{\vec e\in M(\varphi)}K^{a,b}_{\vec e,\varphi(\vec e)}(x)
&&\bigl(\because\ \text{参照用ノート「不採用経路: 動く辺の軌道族による分割」の置換が動かす向き付き辺の集合}\text{ により }\vec e\notin M(\varphi)\text{ では }\varphi(\vec e)=\vec e\bigr)\\
&=\widehat{\operatorname{sgn}(\varphi)}\cdot
\Bigl(\prod_{\vec e\in\vec E_L\setminus M(\varphi)}K^{a,b}_{\vec e,\vec e}(x)\Bigr)\cdot
\prod_{C\in\mathcal C(\varphi)}\prod_{\vec e\in C}K^{a,b}_{\vec e,\varphi(\vec e)}(x)
&&\bigl(\because\ \text{参照用ノート「不採用経路: 動く辺の軌道族による分割」の動く辺の軌道族による分割}\bigr)\\
&=\widehat{\operatorname{sgn}(\varphi)}\cdot
\Bigl(\prod_{\vec e\in\vec E_L\setminus M(\varphi)}K^{a,b}_{\vec e,\vec e}(x)\Bigr)\cdot
\prod_{C\in\mathcal C(\varphi)}\prod_{\vec e\in C}
\bigl(-x\,\widehat{M^{a,b}_{\vec e,\varphi(\vec e)}}\bigr)
&&\bigl(\because\ \blkref{def_kac_ward_polynomial_matrices}\text{ と }\vec e\in C\subset M(\varphi)\text{ では }\varphi(\vec e)\ne\vec e\bigr)\\
&=\widehat{\operatorname{sgn}(\varphi)}\cdot
\Bigl(\prod_{\vec e\in\vec E_L\setminus M(\varphi)}K^{a,b}_{\vec e,\vec e}(x)\Bigr)\cdot
\prod_{C\in\mathcal C(\varphi)}\Bigl((-x)^{\lvert C\rvert}
\prod_{\vec e\in C}\widehat{M^{a,b}_{\vec e,\varphi(\vec e)}}\Bigr)
&&\bigl(\because\ \overline{\mathbb Q}[x]\text{ の積の可換則と結合則}\bigr)
\end{aligned}`),
                        paragraph([
                          "第二の等号は ", "参照用ノート「不採用経路: 動く辺の軌道族による分割」の置換が動かす向き付き辺の集合", " の分割、第四の等号は ",
                          "参照用ノート「不採用経路: 動く辺の軌道族による分割」の動く辺の軌道族による分割", " が与える ",
                          math(String.raw`M(\varphi)`), " の軌道族への互いに素な分割に、冒頭の分割積の事実を適用したものである。",
                          "第五の等号では、", math(String.raw`\vec e\in C\subset M(\varphi)`), " なら ",
                          ref("def_kac_ward_polynomial_matrices"), " の恒等行列の成分が零なので ",
                          math(String.raw`K^{a,b}_{\vec e,\varphi(\vec e)}(x)
=0-x\,\widehat{M^{a,b}_{\vec e,\varphi(\vec e)}}
=-x\,\widehat{M^{a,b}_{\vec e,\varphi(\vec e)}}`),
                          "（", math(String.raw`\overline{\mathbb Q}[x]`), " の四則）を各因子へ同時に適用した。",
                          "最後の等号では、", math(String.raw`C`), " の各元が因子 ",
                          math(String.raw`-x`), " を一つずつ与えるので、括り出した個数は ",
                          ref("def_cardinality_notation"), " の ", math(String.raw`\lvert C\rvert`),
                          " である。全過程は有限集合と代数的数係数多項式の四則だけで閉じる。",
                        ]),
    ],
  },
  {
    id: "note_kac_ward_determinant_term_nonzero_archived",
    targets: ["def_kac_ward_determinants"],
    title: { text: "不採用経路: 置換展開の項の非零条件" },
    body: [
      paragraph(["Pfaffian 経路で平方恒等式を閉じたため、置換項の非零条件による直接比較は採らない。元の主張と証明を保存する。"]),
      paragraph(["元の主張:"]),

                        paragraph([
                          "任意の ", math(String.raw`(a,b)\in\mathcal S`), " と ",
                          math(String.raw`\varphi\in\operatorname{Perm}(\vec E_L)`), " について ",
                          math(String.raw`T^{a,b}_{\varphi}(x)\ne0`), " であることと",
                        ]),
                        displayMath(String.raw`\forall\vec e\in\vec E_L,\quad
\varphi(\vec e)\ne\vec e\Longrightarrow
M^{a,b}_{\vec e,\varphi(\vec e)}\ne0`),
                        paragraph([
                          "は同値である。さらに遷移行列の定義から、右辺は任意の ",
                          math(String.raw`\vec e\in\vec E_L`), " について ",
                          math(String.raw`\varphi(\vec e)\ne\vec e\Longrightarrow\varphi(\vec e)\in\operatorname{Next}(\vec e)`),
                          " と同値である。",
                        ]),
      paragraph(["元の証明:"]),

                        paragraph([
                          math(String.raw`\varphi(\vec e)=\vec e`), " なら因子 ",
                          math(String.raw`K^{a,b}_{\vec e,\vec e}(x)`), " の定数項は ", math(String.raw`1`),
                          " なので非零である。", math(String.raw`\varphi(\vec e)\ne\vec e`), " なら",
                        ]),
                        displayMath(String.raw`\begin{aligned}
K^{a,b}_{\vec e,\varphi(\vec e)}(x)
&=0-x\,\widehat{M^{a,b}_{\vec e,\varphi(\vec e)}}
&&\bigl(\because\ \blkref{def_kac_ward_polynomial_matrices}\text{ と }\varphi(\vec e)\ne\vec e\bigr)\\
&=-x\,\widehat{M^{a,b}_{\vec e,\varphi(\vec e)}}
&&\bigl(\because\ \overline{\mathbb Q}[x]\text{ の四則}\bigr)
\end{aligned}`),
                        paragraph([
                          math(String.raw`\overline{\mathbb Q}[x]`), " は零因子を持たず、",
                          math(String.raw`x\ne0`), " であり、定数多項式への埋め込みは零を反映する。よってこの因子は ",
                          math(String.raw`M^{a,b}_{\vec e,\varphi(\vec e)}\ne0`), " と同値で非零である。",
                          "有限積と非零な符号因子を合わせると",
                        ]),
                        displayMath(String.raw`T^{a,b}_{\varphi}(x)\ne0
\Longleftrightarrow
\forall\vec e\in\vec E_L,\quad
\varphi(\vec e)\ne\vec e\Rightarrow
M^{a,b}_{\vec e,\varphi(\vec e)}\ne0`),
                        paragraph([
                          "を得る。", ref("def_kac_ward_transition_matrices"), " により後続辺でなければ成分は零である。",
                          "後続辺なら同じ定義により成分はねじれ符号と回転位相の積 ",
                          math(String.raw`\varepsilon_{a,b}(\varphi(\vec e))\cdot\rho(\vec e,\varphi(\vec e))`),
                          " であり、", ref("def_spin_structures"), " により前者は ",
                          math(String.raw`\{-1,1\}`), " に属して非零、", ref("def_rotation_phase"),
                          " により後者は ", math(String.raw`1,\zeta_8,\zeta_8^{-1}`),
                          " のいずれかで（", math(String.raw`\zeta_8^4=-1\ne0`), " より ",
                          math(String.raw`\zeta_8\ne0`), "）非零、体 ",
                          math(String.raw`\overline{\mathbb Q}`),
                          " は零因子を持たないので成分は非零である。したがって二条件は同値である。",
                          "全過程は有限集合と代数的数係数多項式だけで閉じる。",
                        ]),
    ],
  },
  {
    id: "note_kac_ward_permutation_sign_moved_orbit_product_archived",
    targets: ["def_kac_ward_determinants"],
    title: { text: "不採用経路: 置換符号の動く軌道ごとの分解" },
    body: [
      paragraph(["Pfaffian 経路で平方恒等式を閉じたため、置換符号の軌道分解を使う直接比較は採らない。元の主張と証明を保存する。"]),
      paragraph(["元の主張:"]),
                      paragraph(["任意の ", math(String.raw`\varphi\in\operatorname{Perm}(\vec E_L)`), " について、"]),
                      displayMath(String.raw`\operatorname{sgn}(\varphi)
=\prod_{C\in\mathcal C(\varphi)}(-1)^{\lvert C\rvert-1}\in\mathbb Z`),
                      paragraph([
                        "である。軌道族 ", math(String.raw`\mathcal C(\varphi)`), " は ", "参照用ノート「不採用経路: 動く辺の軌道族による分割」の動く辺の相異なる軌道の族",
                        "、有限集合の元の個数 ", math(String.raw`\lvert C\rvert\in\mathbb N`), " は ",
                        ref("def_cardinality_notation"), " で定めた。各軌道は空でなく固定点を含まないので ",
                        math(String.raw`2\le\lvert C\rvert`), " であり、指数 ",
                        math(String.raw`\lvert C\rvert-1\in\mathbb N`), " が定まる。",
                      ]),
      paragraph(["元の証明:"]),
                      paragraph([
                        math(String.raw`C\in\mathcal C(\varphi)`), " ごとに ", math(String.raw`\vec e_C\in C`),
                        " を一つ取り、", math(String.raw`m_C:=\lvert C\rvert`), " と置く。",
                        "また、", math(String.raw`\varphi_C:\vec E_L\to\vec E_L`), " を",
                      ]),
                      displayMath(String.raw`\varphi_C(\vec e):=
\begin{cases}
\varphi(\vec e)&(\vec e\in C),\\
\vec e&(\vec e\notin C)
\end{cases}`),
                      paragraph([
                        "で定める。軌道集合の定義により ", math(String.raw`\varphi(C)=C`),
                        " であり、", math(String.raw`\varphi`), " は全単射なので ", math(String.raw`\varphi_C`),
                        " も全単射である。", "参照用ノート「不採用経路: 動く辺の軌道族による分割」の動く辺の軌道族による分割", " と置換の単射性により、",
                      ]),
                      displayMath(String.raw`C=\{\vec e_C,\varphi(\vec e_C),\ldots,
\varphi^{\circ(m_C-1)}(\vec e_C)\}`),
                      paragraph([
                        "であり、右辺の向き付き辺は相異なり、",
                        math(String.raw`\varphi^{\circ m_C}(\vec e_C)=\vec e_C`), " である（",
                        ref("claim_finite_permutation_orbit_enumeration"), " を ",
                        math(String.raw`\mathcal J=\vec E_L,\ \sigma=\varphi,\ i=\vec e_C`),
                        " に適用する）。したがって ",
                        math(String.raw`\varphi_C`), " は",
                      ]),
                      displayMath(String.raw`(\vec e_C\ \varphi^{\circ(m_C-1)}(\vec e_C))\circ\cdots\circ
(\vec e_C\ \varphi^{\circ2}(\vec e_C))\circ(\vec e_C\ \varphi(\vec e_C))`),
                      paragraph([
                        "という ", math(String.raw`m_C-1`), " 個の互換の合成に等しい。各互換の符号は ",
                        math(String.raw`-1`), " であり（", ref("claim_transposition_sign_on_finite_ordered_set"),
                        "）、符号は合成を積へ送る（", ref("claim_permutation_sign_mul"),
                        "）から、この巡回置換の符号は ", math(String.raw`(-1)^{m_C-1}`), " である。",
                      ]),
                      paragraph([
                        "参照用ノート「不採用経路: 動く辺の軌道族による分割」の動く辺の軌道族による分割", " により相異なる軌道は互いに素である。各軌道上の巡回置換を",
                        "軌道外では恒等写像として延長したものの合成は ", math(String.raw`\varphi`),
                        " に等しく、固定辺上では両者とも恒等写像である。符号の乗法性を軌道の有限族へ繰り返し適用すると",
                      ]),
                      displayMath(String.raw`\begin{aligned}
\operatorname{sgn}(\varphi)
&=\prod_{C\in\mathcal C(\varphi)}\operatorname{sgn}(\varphi_C)
&&\bigl(\because\ \text{参照用ノート「不採用経路: 動く辺の軌道族による分割」の動く辺の軌道族による分割}\text{ と }\blkref{claim_permutation_sign_mul}\bigr)\\
&=\prod_{C\in\mathcal C(\varphi)}(-1)^{m_C-1}
&&\bigl(\because\ C\text{ 上の巡回置換は }m_C-1\text{ 個の互換の合成。}\blkref{claim_transposition_sign_on_finite_ordered_set}\bigr)\\
&=\prod_{C\in\mathcal C(\varphi)}(-1)^{\lvert C\rvert-1}
&&\bigl(\because\ m_C=\lvert C\rvert\bigr)
\end{aligned}`),
                      paragraph(["全過程は有限集合の置換、自然数、整数の積だけで閉じ、実数体も複素数体も現れない。"]),
    ],
  },
  {
    id: "note_kac_ward_term_orbit_phase_twist_product_archived",
    targets: ["def_kac_ward_determinants"],
    title: { text: "不採用経路: 非後退置換の置換項の位相表示" },
    body: [
      paragraph(["Pfaffian 経路で平方恒等式を閉じたため、非後退置換の置換項の直接比較は採らない。元の主張と証明を保存する。"]),
      paragraph(["元の主張:"]),

                      paragraph([
                        math(String.raw`(a,b)\in\mathcal S`), "（", ref("def_spin_structures"),
                        "）とする。", math(String.raw`\varphi\in\operatorname{Perm}(\vec E_L)`),
                        " は、任意の ", math(String.raw`\vec f\in\vec E_L`), " について",
                      ]),
                      displayMath(String.raw`\varphi(\vec f)\ne\vec f\Longrightarrow
\varphi(\vec f)\in\operatorname{Next}(\vec f)`),
                      paragraph([
                        "を満たすとする（", ref("def_nonbacktracking_successors"), "）。写像 ",
                        math(String.raw`\vec e_{\ast}:\mathcal C(\varphi)\to\vec E_L`),
                        " を、各 ", math(String.raw`C\in\mathcal C(\varphi)`), " について ",
                        math(String.raw`\vec e_{\ast}(C)\in C`), " となるように一つ選び（各 ",
                        math(String.raw`C`), " は ", "参照用ノート「不採用経路: 動く辺の軌道族による分割」の動く辺の軌道族による分割",
                        " により空でない）、",
                        math(String.raw`\gamma_C:=\gamma_{\varphi}\bigl(\vec e_{\ast}(C)\bigr)`),
                        "（", "参照用ノート「不採用経路: 軌道列」", "）と置く。このとき ",
                        math(String.raw`\overline{\mathbb Q}[x]`), " の等式",
                      ]),
                      displayMath(String.raw`T^{a,b}_{\varphi}(x)
=\prod_{C\in\mathcal C(\varphi)}\left(
-x^{\lvert C\rvert}\cdot
\widehat{(-1)^{a\,h(\gamma_C)+b\,v(\gamma_C)}\,\zeta_8^{\,t_{\circ}(\gamma_C)}}\right)`),
                      paragraph([
                        "が成り立つ。置換項は参照用ノート「不採用経路: Kac--Ward 行列式の置換項」",
                        "、軌道族は ", "参照用ノート「不採用経路: 動く辺の軌道族による分割」の動く辺の相異なる軌道の族",
                        "、二つの切断線偶奇は ", ref("def_edge_sequence_seam_parities"),
                        "、循環総回転数は ", ref("def_cyclic_total_turning"),
                        "、原始 8 乗根 ", math(String.raw`\zeta_8`), " は ", ref("def_rotation_phase"),
                        "、定数多項式への埋め込みは ", ref("def_qbar_constant_embedding"),
                        " である。左辺は写像 ", math(String.raw`\vec e_{\ast}`),
                        " に依存しないので、この等式が任意の選び方について成り立つことから、",
                        "右辺の値も ", math(String.raw`\vec e_{\ast}`), " の選び方に依存しない。",
                      ]),
      paragraph(["元の証明:"]),

                      paragraph([
                        math(String.raw`C\in\mathcal C(\varphi)`), " とする。",
                        "参照用ノート「不採用経路: 動く辺の軌道族による分割」の動く辺の軌道族による分割", " の被覆により ",
                        math(String.raw`\vec e_{\ast}(C)\in C\subset M(\varphi)`), " なので、",
                        "参照用ノート「不採用経路: 動く辺の軌道族による分割」の置換が動かす向き付き辺の集合", " により ",
                        math(String.raw`\varphi\bigl(\vec e_{\ast}(C)\bigr)\ne\vec e_{\ast}(C)`),
                        " である。", "参照用ノート「不採用経路: 動く辺の軌道列の閉路性」",
                        " により軌道列 ", math(String.raw`\gamma_C`), " の各項は動く辺なので ",
                        math(String.raw`O_{\varphi}\bigl(\vec e_{\ast}(C)\bigr)\subset M(\varphi)`),
                        " であり、", "参照用ノート「不採用経路: 動く辺の軌道族による分割」の動く辺の軌道族による分割", " により ",
                        math(String.raw`\mathcal C(\varphi)`), " は同値関係 ",
                        math(String.raw`\sim_{\varphi}`), " の同値類の集合なので、",
                        math(String.raw`\vec e_{\ast}(C)`), " を含む同値類について ",
                        math(String.raw`O_{\varphi}\bigl(\vec e_{\ast}(C)\bigr)=C`),
                        " である。求めたい置換項から始める。",
                      ]),
                      displayMath(String.raw`\begin{aligned}
T^{a,b}_{\varphi}(x)
&=\prod_{C\in\mathcal C(\varphi)}\left(
-x^{\lvert C\rvert}\prod_{\vec e\in C}
\widehat{M^{a,b}_{\vec e,\varphi(\vec e)}}\right)
&&\bigl(\because\ \text{参照用ノート「不採用経路: 閉路軌道ごとの置換項」}\bigr)\\
&=\prod_{C\in\mathcal C(\varphi)}\left(
-x^{\lvert C\rvert}\cdot
\widehat{\prod_{\vec e\in C}M^{a,b}_{\vec e,\varphi(\vec e)}}\right)
&&\bigl(\because\ \blkref{def_qbar_constant_embedding}\text{ の乗法性 }\widehat{a\,b}=\widehat{a}\,\widehat{b}\text{ と }\widehat{1}=1\text{ を有限積へ繰り返す}\bigr)\\
&=\prod_{C\in\mathcal C(\varphi)}\left(
-x^{\lvert C\rvert}\cdot
\widehat{(-1)^{a\,h(\gamma_C)+b\,v(\gamma_C)}\,\zeta_8^{\,t_{\circ}(\gamma_C)}}\right)
&&\bigl(\because\ \text{参照用ノート「不採用経路: 動く軌道の遷移成分積の位相とねじれへの分解」}\text{ を基点 }\vec e_{\ast}(C)\text{ へ適用。}O_{\varphi}\bigl(\vec e_{\ast}(C)\bigr)=C\bigr)
\end{aligned}`),
                      paragraph([
                        "左辺は写像 ", math(String.raw`\vec e_{\ast}`),
                        " に依存しないので、任意の二つの選び方について右辺の値は左辺に等しく、",
                        "互いに等しい。全ての和と積は有限であり ",
                        math(String.raw`\overline{\mathbb Q}[x]`),
                        " の中で閉じる。実数体も複素数体も現れない。",
                      ]),
    ],
  },
  {
    id: "note_kac_ward_determinant_nonbacktracking_phase_sum_archived",
    targets: ["def_kac_ward_determinants"],
    title: { text: "不採用経路: 行列式の非後退置換の位相表示の和" },
    body: [
      paragraph(["Pfaffian 経路で平方恒等式を閉じたため、非後退置換による行列式の直接比較は採らない。元の主張と証明を保存する。"]),
      paragraph(["元の主張:"]),
                      paragraph([
                        math(String.raw`(a,b)\in\mathcal S`), "（", ref("def_spin_structures"),
                        "）とする。各 ",
                        math(String.raw`\varphi\in\operatorname{Perm}_{\mathrm{nb}}(\vec E_L)`),
                        "（", "参照用ノート「不採用経路: 非後退置換の集合」", "）について写像 ",
                        math(String.raw`\vec e_{\ast}^{\,\varphi}:\mathcal C(\varphi)\to\vec E_L`),
                        " を、各 ", math(String.raw`C\in\mathcal C(\varphi)`), " について ",
                        math(String.raw`\vec e_{\ast}^{\,\varphi}(C)\in C`),
                        " となるように一つ選び（各 ", math(String.raw`C`), " は ",
                        "参照用ノート「不採用経路: 動く辺の軌道族による分割」の動く辺の軌道族による分割", " により空でない）、",
                        math(String.raw`\gamma^{\varphi}_C:=\gamma_{\varphi}\bigl(\vec e_{\ast}^{\,\varphi}(C)\bigr)`),
                        "（", "参照用ノート「不採用経路: 軌道列」", "）と置く。このとき ",
                        math(String.raw`\overline{\mathbb Q}[x]`), " の等式",
                      ]),
                      displayMath(String.raw`D^{a,b}_L(x)
=\sum_{\varphi\in\operatorname{Perm}_{\mathrm{nb}}(\vec E_L)}\
\prod_{C\in\mathcal C(\varphi)}\left(
-x^{\lvert C\rvert}\cdot
\widehat{(-1)^{a\,h(\gamma^{\varphi}_C)+b\,v(\gamma^{\varphi}_C)}\,\zeta_8^{\,t_{\circ}(\gamma^{\varphi}_C)}}\right)`),
                      paragraph([
                        "が成り立つ。行列式は ", ref("def_kac_ward_determinants"),
                        "、軌道族は ", "参照用ノート「不採用経路: 動く辺の軌道族による分割」の動く辺の相異なる軌道の族",
                        "、二つの切断線偶奇は ", ref("def_edge_sequence_seam_parities"),
                        "、循環総回転数は ", ref("def_cyclic_total_turning"),
                        "、原始 8 乗根 ", math(String.raw`\zeta_8`), " は ", ref("def_rotation_phase"),
                        "、定数多項式への埋め込みは ", ref("def_qbar_constant_embedding"),
                        " である。各和の項は ", "参照用ノート「不採用経路: 非後退置換の置換項の位相表示」",
                        " により写像 ", math(String.raw`\vec e_{\ast}^{\,\varphi}`),
                        " の選び方に依存しないので、右辺の値も選び方に依存しない。",
                      ]),

      paragraph(["元の証明:"]),
                      paragraph([
                        ref("def_row_permutation"), " により ",
                        math(String.raw`\operatorname{Perm}(\vec E_L)`),
                        " は有限集合であり、", "参照用ノート「不採用経路: 非後退置換の集合」",
                        " により部分集合 ",
                        math(String.raw`\operatorname{Perm}_{\mathrm{nb}}(\vec E_L)`),
                        " とその補集合 ",
                        math(String.raw`\operatorname{Perm}(\vec E_L)\setminus\operatorname{Perm}_{\mathrm{nb}}(\vec E_L)`),
                        " は ", math(String.raw`\operatorname{Perm}(\vec E_L)`),
                        " を互いに素に覆う。補集合の任意の元 ", math(String.raw`\varphi`),
                        " は、ある ", math(String.raw`\vec f\in\vec E_L`), " について ",
                        math(String.raw`\varphi(\vec f)\ne\vec f`), " かつ ",
                        math(String.raw`\varphi(\vec f)\notin\operatorname{Next}(\vec f)`),
                        " を満たすので、", "参照用ノート「不採用経路: 置換展開の項の非零条件」",
                        " の同値の対偶により ", math(String.raw`T^{a,b}_{\varphi}(x)=0`),
                        " である。求めたい行列式から始める。",
                      ]),
                      displayMath(String.raw`\begin{aligned}
D^{a,b}_L(x)
&=\sum_{\varphi\in\operatorname{Perm}(\vec E_L)}T^{a,b}_{\varphi}(x)
&&\bigl(\because\ \blkref{def_qbar_polynomial_determinant}\text{ と参照用ノート「不採用経路: Kac--Ward 行列式の置換項」の定義}\bigr)\\
&=\sum_{\varphi\in\operatorname{Perm}_{\mathrm{nb}}(\vec E_L)}T^{a,b}_{\varphi}(x)
+\sum_{\varphi\in\operatorname{Perm}(\vec E_L)\setminus\operatorname{Perm}_{\mathrm{nb}}(\vec E_L)}T^{a,b}_{\varphi}(x)
&&\bigl(\because\ \text{冒頭の互いに素な覆いで有限和が分かれる}\bigr)\\
&=\sum_{\varphi\in\operatorname{Perm}_{\mathrm{nb}}(\vec E_L)}T^{a,b}_{\varphi}(x)
+\sum_{\varphi\in\operatorname{Perm}(\vec E_L)\setminus\operatorname{Perm}_{\mathrm{nb}}(\vec E_L)}0
&&\bigl(\because\ \text{冒頭のとおり }\text{参照用ノート「不採用経路: 置換展開の項の非零条件」}\text{ の対偶}\bigr)\\
&=\sum_{\varphi\in\operatorname{Perm}_{\mathrm{nb}}(\vec E_L)}T^{a,b}_{\varphi}(x)
&&\bigl(\because\ \overline{\mathbb Q}[x]\text{ の四則}\bigr)\\
&=\sum_{\varphi\in\operatorname{Perm}_{\mathrm{nb}}(\vec E_L)}\
\prod_{C\in\mathcal C(\varphi)}\left(
-x^{\lvert C\rvert}\cdot
\widehat{(-1)^{a\,h(\gamma^{\varphi}_C)+b\,v(\gamma^{\varphi}_C)}\,\zeta_8^{\,t_{\circ}(\gamma^{\varphi}_C)}}\right)
&&\bigl(\because\ \text{参照用ノート「不採用経路: 非後退置換の置換項の位相表示」}\text{ を各 }\varphi\text{ と }\vec e_{\ast}^{\,\varphi}\text{ へ適用}\bigr)
\end{aligned}`),
                      paragraph([
                        "全ての和と積は有限集合の上の有限和・有限積であり ",
                        math(String.raw`\overline{\mathbb Q}[x]`),
                        " の中で閉じる。実数体も複素数体も現れない。",
                      ]),

    ],
  },
  {
    id: "note_kac_ward_reversal_free_moved_support_even_archived",
    targets: ["def_kac_ward_determinants"],
    title: { text: "不採用経路: 反転対を含まない非後退置換の台の偶数性" },
    body: [
      paragraph(["Pfaffian 経路で平方恒等式を閉じたため、非後退置換の台による直接比較は採らない。元の主張と証明を保存する。"]),
      paragraph(["元の主張:"]),
                      paragraph([
                        math(String.raw`L\ge1`), " とし、非後退置換 ",
                        math(String.raw`\varphi\in\operatorname{Perm}_{\mathrm{nb}}(\vec E_L)`),
                        "（", "参照用ノート「不採用経路: 非後退置換の集合」",
                        "）を取る。任意の ", math(String.raw`\vec e\in M(\varphi)`),
                        " について ", math(String.raw`\iota(\vec e)\notin M(\varphi)`),
                        " が成り立つ（動く辺の集合が反転対を含まない。反転写像 ",
                        math(String.raw`\iota`), " は ", ref("def_edge_reversal"),
                        "）と仮定する。このとき",
                      ]),
                      displayMath(String.raw`\operatorname{Even}_L\bigl(E_{\mathrm{supp}}(\varphi)\bigr)`),
                      paragraph([
                        "である。台の辺集合 ", math(String.raw`E_{\mathrm{supp}}(\varphi)`), " は ",
                        "参照用ノート「不採用経路: 動く辺の台の辺集合」", "、偶部分グラフの述語 ",
                        math(String.raw`\operatorname{Even}_L`), " は ", ref("def_even_edge_subset"),
                        " で定めた。",
                      ]),
      paragraph(["元の証明:"]),
                      paragraph([
                        "頂点 ", math(String.raw`v\in V_L`), " を任意に取る。頂点 ",
                        math(String.raw`w\in V_L`), " に対する指示値 ",
                        math(String.raw`\chi_v(w)\in\mathbb N`), " を、",
                        math(String.raw`w=v`), " ならば ", math(String.raw`\chi_v(w):=1`),
                        "、そうでなければ ", math(String.raw`\chi_v(w):=0`), " と定める。",
                      ]),
                      paragraph([
                        "まず、台の各辺の上にある動く向き付き辺が一意であることを示す。",
                        math(String.raw`e\in E_{\mathrm{supp}}(\varphi)`), " を取る。",
                        "参照用ノート「不採用経路: 動く辺の台の辺集合」", " により ",
                        math(String.raw`(e,0)\in M(\varphi)`), " または ",
                        math(String.raw`(e,1)\in M(\varphi)`),
                        " である。両方が成り立つと仮定すると、", ref("def_edge_reversal"),
                        " により ", math(String.raw`\iota(e,0)=(e,1)`), " なので ",
                        math(String.raw`(e,0)\in M(\varphi)`), " かつ ",
                        math(String.raw`\iota(e,0)\in M(\varphi)`),
                        " となり、反転対を含まないという仮定に反する。したがってちょうど一つの ",
                        math(String.raw`d_e\in\{0,1\}`), " が ",
                        math(String.raw`(e,d_e)\in M(\varphi)`), " を満たす。写像 ",
                        math(String.raw`\ell:E_{\mathrm{supp}}(\varphi)\to M(\varphi)`), " を ",
                        math(String.raw`\ell(e):=(e,d_e)`), " で定め、写像 ",
                        math(String.raw`p:M(\varphi)\to E_{\mathrm{supp}}(\varphi)`), " を ",
                        math(String.raw`p(e,d):=e`), " で定める（",
                        math(String.raw`(e,d)\in M(\varphi)`), " ならば ",
                        "参照用ノート「不採用経路: 動く辺の台の辺集合」", " により ",
                        math(String.raw`e\in E_{\mathrm{supp}}(\varphi)`),
                        " なので、値は終域に属する）。任意の ",
                        math(String.raw`e\in E_{\mathrm{supp}}(\varphi)`), " について ",
                        math(String.raw`p(\ell(e))=e`), " が ", math(String.raw`\ell`),
                        " の定義から、任意の ", math(String.raw`(e,d)\in M(\varphi)`),
                        " について ", math(String.raw`\ell(p(e,d))=(e,d_e)=(e,d)`), " が ",
                        math(String.raw`d_e`), " の一意性から成り立つので、",
                        math(String.raw`\ell`), " は全単射である。",
                      ]),
                      paragraph([
                        "次に、", math(String.raw`v`),
                        " を終点とする動く辺の集合と ", math(String.raw`v`),
                        " を始点とする動く辺の集合",
                      ]),
                      displayMath(String.raw`S_{\mathrm{tgt}}:=\{\,\vec e\in M(\varphi)\mid\operatorname{tgt}(\vec e)=v\,\},\qquad
S_{\mathrm{src}}:=\{\,\vec e\in M(\varphi)\mid\operatorname{src}(\vec e)=v\,\}`),
                      paragraph([
                        "の間の全単射を作る（始点・終点は ", ref("def_oriented_edge_endpoints"),
                        "）。", math(String.raw`\vec e\in M(\varphi)`), " を取る。",
                        math(String.raw`\varphi(\varphi(\vec e))=\varphi(\vec e)`),
                        " と仮定すると置換の単射性（", ref("def_row_permutation"),
                        "）により ", math(String.raw`\varphi(\vec e)=\vec e`), " となり ",
                        math(String.raw`\vec e\in M(\varphi)`), "（",
                        "参照用ノート「不採用経路: 動く辺の軌道族による分割」の置換が動かす向き付き辺の集合", "）に反するので、",
                        math(String.raw`\varphi(\vec e)\in M(\varphi)`), " である。また ",
                        math(String.raw`\vec e\in M(\varphi)`), " では ",
                        math(String.raw`\varphi(\vec e)\ne\vec e`), " なので ",
                        "参照用ノート「不採用経路: 非後退置換の集合」", " により ",
                        math(String.raw`\varphi(\vec e)\in\operatorname{Next}(\vec e)`),
                        " であり、", ref("def_nonbacktracking_successors"), " により ",
                        math(String.raw`\operatorname{src}(\varphi(\vec e))=\operatorname{tgt}(\vec e)`),
                        " である。したがって ", math(String.raw`\vec e\in S_{\mathrm{tgt}}`),
                        " ならば ", math(String.raw`\varphi(\vec e)\in S_{\mathrm{src}}`),
                        " なので、写像 ", math(String.raw`\Phi:S_{\mathrm{tgt}}\to S_{\mathrm{src}}`),
                        " を ", math(String.raw`\Phi(\vec e):=\varphi(\vec e)`),
                        " で定められる。", math(String.raw`\Phi`),
                        " は置換の単射性により単射である。全射であることを示す。",
                        math(String.raw`\vec f\in S_{\mathrm{src}}`), " を取る。",
                        math(String.raw`\varphi`), " は ", math(String.raw`\vec E_L`),
                        " の置換なので、", math(String.raw`\varphi(\vec e)=\vec f`),
                        " を満たす ", math(String.raw`\vec e\in\vec E_L`),
                        " がただ一つ存在する。", math(String.raw`\varphi(\vec e)=\vec e`),
                        " と仮定すると ", math(String.raw`\vec e=\vec f`), " かつ ",
                        math(String.raw`\varphi(\vec f)=\vec f`), " となり ",
                        math(String.raw`\vec f\in M(\varphi)`), " に反するから ",
                        math(String.raw`\vec e\in M(\varphi)`),
                        " であり、上と同じ理由で ",
                        math(String.raw`\operatorname{tgt}(\vec e)=\operatorname{src}(\varphi(\vec e))=\operatorname{src}(\vec f)=v`),
                        " である。したがって ", math(String.raw`\vec e\in S_{\mathrm{tgt}}`),
                        " かつ ", math(String.raw`\Phi(\vec e)=\vec f`), " なので ",
                        math(String.raw`\Phi`), " は全単射であり、有限集合の個数（",
                        ref("def_cardinality_notation"), "）について ",
                        math(String.raw`\lvert S_{\mathrm{tgt}}\rvert=\lvert S_{\mathrm{src}}\rvert`),
                        " である。",
                      ]),
                      paragraph([
                        "また、任意の ", math(String.raw`\vec e=(e,d)\in\vec E_L`), " について",
                      ]),
                      displayMath(String.raw`\chi_v\bigl(\partial_0(e)\bigr)+\chi_v\bigl(\partial_1(e)\bigr)
=\chi_v\bigl(\operatorname{src}(\vec e)\bigr)+\chi_v\bigl(\operatorname{tgt}(\vec e)\bigr)
\quad\bigl(\because\ \blkref{def_oriented_edge_endpoints}\text{ の場合分け。}d=0\text{ なら両辺の二項が一致し、}d=1\text{ なら二項の入れ替えなので }\mathbb N\text{ の加法の交換律}\bigr)`),
                      paragraph(["である。端点の個数を数えると"]),
                      displayMath(String.raw`\begin{aligned}
d_{E_{\mathrm{supp}}(\varphi)}(v)
&=\Bigl|\Bigl\{\,(e,a)\in E_{\mathrm{supp}}(\varphi)\times I\ \Bigm|\ \partial_a(e)=v\,\Bigr\}\Bigr|
&&\bigl(\because\ \blkref{def_edge_subset_incidence_count}\bigr)\\
&=\sum_{e\in E_{\mathrm{supp}}(\varphi)}\ \sum_{a\in I}\chi_v\bigl(\partial_a(e)\bigr)
&&\bigl(\because\ \text{第一成分ごとの互いに素な分割と指示値 }\chi_v\text{ の定義}\bigr)\\
&=\sum_{e\in E_{\mathrm{supp}}(\varphi)}\Bigl(\chi_v\bigl(\partial_0(e)\bigr)+\chi_v\bigl(\partial_1(e)\bigr)\Bigr)
&&\bigl(\because\ I=\{0,1\}\bigr)\\
&=\sum_{\vec e\in M(\varphi)}\Bigl(\chi_v\bigl(\partial_0(p(\vec e))\bigr)+\chi_v\bigl(\partial_1(p(\vec e))\bigr)\Bigr)
&&\bigl(\because\ \text{全単射 }\ell\text{ による有限和の添字の付け替え。}p\text{ は }\ell\text{ の逆写像}\bigr)\\
&=\sum_{\vec e\in M(\varphi)}\Bigl(\chi_v\bigl(\operatorname{src}(\vec e)\bigr)+\chi_v\bigl(\operatorname{tgt}(\vec e)\bigr)\Bigr)
&&\bigl(\because\ \text{直前の等式を各 }\vec e=(p(\vec e),d)\text{ へ適用}\bigr)\\
&=\sum_{\vec e\in M(\varphi)}\chi_v\bigl(\operatorname{src}(\vec e)\bigr)
 +\sum_{\vec e\in M(\varphi)}\chi_v\bigl(\operatorname{tgt}(\vec e)\bigr)
&&\bigl(\because\ \mathbb N\text{ の加法の結合律・交換律}\bigr)\\
&=\lvert S_{\mathrm{src}}\rvert+\lvert S_{\mathrm{tgt}}\rvert
&&\bigl(\because\ \text{指示値の総和は条件を満たす元の個数}\bigr)\\
&=\lvert S_{\mathrm{tgt}}\rvert+\lvert S_{\mathrm{tgt}}\rvert
&&\bigl(\because\ \lvert S_{\mathrm{tgt}}\rvert=\lvert S_{\mathrm{src}}\rvert\text{（上の全単射）}\bigr)\\
&=2\,\lvert S_{\mathrm{tgt}}\rvert
&&\bigl(\because\ \mathbb N\text{ の加法}\bigr)
\end{aligned}`),
                      paragraph([
                        "となる。したがって ",
                        math(String.raw`k_v:=\lvert S_{\mathrm{tgt}}\rvert\in\mathbb N`), " が ",
                        math(String.raw`d_{E_{\mathrm{supp}}(\varphi)}(v)=2k_v`),
                        " を満たす。頂点 ", math(String.raw`v`), " は任意だったから ",
                        ref("def_even_edge_subset"), " より ",
                        math(String.raw`\operatorname{Even}_L\bigl(E_{\mathrm{supp}}(\varphi)\bigr)`),
                        " である。全過程は有限集合と自然数の加法だけで閉じ、実数体も複素数体も現れない。",
                      ]),
    ],
  },
  {
    id: "note_kac_ward_fiber_phase_weight_archived",
    targets: ["def_kac_ward_determinants"],
    title: { text: "不採用経路: ファイバーの位相付き寄与" },
    body: [
      paragraph(["Pfaffian 経路で平方恒等式を閉じたため、置換項のファイバー別の位相和は採らない。元の定義を保存する。"]),
      paragraph([
        math(String.raw`L\ge1`), "、", math(String.raw`(a,b)\in\mathcal S`),
        "（", ref("def_spin_structures"), "）とし、辺集合 ",
        math(String.raw`D,E\subseteq E_L`), " は ",
        math(String.raw`D\cap E=\varnothing`), " かつ ",
        math(String.raw`\operatorname{Even}_L(E)`),
        "（", ref("def_even_edge_subset"), "）を満たすとする。ファイバーの位相付き寄与を",
      ]),
      displayMath(String.raw`\mathcal K^{a,b}_L(D,E):=
\sum_{\varphi\in\mathcal N_L(D,E)}\ \prod_{C\in\mathcal C(\varphi)}
\left(-\prod_{\vec e\in C}M^{a,b}_{\vec e,\varphi(\vec e)}\right)\ \in\ \overline{\mathbb Q}`),
      paragraph([
        "で定める。ファイバー ", math(String.raw`\mathcal N_L(D,E)`), " は参照用ノート「不採用経路: 反転対と単純通過を固定した非後退置換」、軌道族 ",
        math(String.raw`\mathcal C(\varphi)`), " は ", "参照用ノート「不採用経路: 動く辺の軌道族による分割」の動く辺の相異なる軌道の族",
        "、遷移行列の成分 ", math(String.raw`M^{a,b}_{\vec e,\vec f}`), " は ",
        ref("def_kac_ward_transition_matrices"), " で定めた。全ての和と積は有限集合上にあり、各成分は ",
        math(String.raw`\overline{\mathbb Q}`), " の元なので、値は ",
        math(String.raw`\overline{\mathbb Q}`), " に属する。基点や順序の選択を含まない式なので、値は ",
        math(String.raw`(a,b,L,D,E)`), " だけで定まる。実数体も複素数体も現れない。",
      ]),
    ],
  },
  {
    id: "note_kac_ward_doubled_edge_set_archived",
    targets: ["def_kac_ward_determinants"],
    title: { text: "不採用経路: 反転対の辺集合" },
    body: [
      paragraph(["Pfaffian 経路で平方恒等式を閉じたため、反転対による置換の層別は採らない。元の定義を保存する。"]),
      paragraph([
        math(String.raw`L\ge1`), " とし、",
        math(String.raw`\varphi\in\operatorname{Perm}(\vec E_L)`),
        " を取る。反転対の辺集合を",
      ]),
      displayMath(String.raw`D(\varphi):=
\bigl\{\,e\in E_L\ \bigm|\ (e,0)\in M(\varphi)\ \text{かつ}\ (e,1)\in M(\varphi)\,\bigr\}
\ \subseteq\ E_L`),
      paragraph([
        "で定める。動く辺の集合 ", math(String.raw`M(\varphi)`), " は ",
        "参照用ノート「不採用経路: 動く辺の軌道族による分割」の置換が動かす向き付き辺の集合", "、向き付き辺が台の辺と向きの対 ",
        math(String.raw`(e,d)`), " であることは ", ref("def_oriented_edges"),
        " で定めた。反転写像（", ref("def_edge_reversal"), "）は ",
        math(String.raw`\iota(e,0)=(e,1)`), " を満たすので、",
        math(String.raw`e\in D(\varphi)`), " とは、動く辺の集合が台の辺 ",
        math(String.raw`e`), " の上の反転対 ",
        math(String.raw`\{(e,0),(e,1)\}`),
        " を丸ごと含むことである。有限集合 ", math(String.raw`E_L`),
        " の部分集合であり、所属の判定は有限個の向き付き辺の比較で決まる。",
        "実数体も複素数体も現れない。",
      ]),
    ],
  },
  {
    id: "note_kac_ward_nonbacktracking_permutation_fiber_archived",
    targets: ["def_kac_ward_determinants"],
    title: { text: "不採用経路: 反転対と単純通過を固定した非後退置換" },
    body: [
      paragraph(["Pfaffian 経路で平方恒等式を閉じたため、反転対と単純通過による置換の層別は採らない。元の定義を保存する。"]),
      paragraph([
        math(String.raw`L\ge1`), " とし、辺集合 ", math(String.raw`D,E\subseteq E_L`),
        " を取る。反転対の辺集合と単純通過の辺集合を固定した非後退置換の集合を",
      ]),
      displayMath(String.raw`\mathcal N_L(D,E):=
\bigl\{\,\varphi\in\operatorname{Perm}_{\mathrm{nb}}(\vec E_L)\ \bigm|\ D(\varphi)=D,\ E_1(\varphi)=E\,\bigr\}`),
      paragraph([
        "で定める。非後退置換の集合は ", "参照用ノート「不採用経路: 非後退置換の集合」",
        "、反転対の辺集合は ", "参照用ノート「不採用経路: 反転対の辺集合」",
        "、単純通過の辺集合は参照用ノート「不採用経路: 単純通過の辺集合」",
        " で定めた。いずれも有限集合の部分集合の等号で判定できるので、",
        math(String.raw`\mathcal N_L(D,E)`), " は有限集合であり、その個数は ",
        math(String.raw`\mathbb N`), " に属する。実数体も複素数体も現れない。",
      ]),
    ],
  },
  {
    id: "note_kac_ward_determinant_fiber_stratified_phase_sum_archived",
    targets: ["def_kac_ward_determinants"],
    title: { text: "不採用経路: 行列式の位相和の層別" },
    body: [
      paragraph(["Pfaffian 経路で平方恒等式を閉じたため、置換項を反転対と単純通過で層別する直接比較は採らない。元の主張と証明を保存する。"]),
      paragraph(["元の主張:"]),
                      paragraph([
                        math(String.raw`L\ge1`), "、", math(String.raw`(a,b)\in\mathcal S`),
                        "（", ref("def_spin_structures"), "）とする。このとき ",
                        math(String.raw`\overline{\mathbb Q}[x]`), " の等式",
                      ]),
                      displayMath(String.raw`D^{a,b}_L(x)
=\sum_{\substack{D\subseteq E_L,\ E\subseteq E_L\\ D\cap E=\varnothing,\ \operatorname{Even}_L(E)}}
\widehat{\mathcal K^{a,b}_L(D,E)}\cdot x^{\,2\lvert D\rvert+\lvert E\rvert}`),
                      paragraph([
                        "が成り立つ。行列式は ", ref("def_kac_ward_determinants"),
                        "、ファイバーの位相付き寄与は ", "参照用ノート「不採用経路: ファイバーの位相付き寄与」",
                        "、定数多項式への埋め込みは ", ref("def_qbar_constant_embedding"),
                        " である。両辺は有限和なので ", math(String.raw`\overline{\mathbb Q}[x]`),
                        " の元である。",
                      ]),
      paragraph(["元の証明:"]),
                      paragraph([
                        math(String.raw`\varphi\in\operatorname{Perm}_{\mathrm{nb}}(\vec E_L)`),
                        " を取る。", "参照用ノート「不採用経路: 単純通過の辺集合」", " により ",
                        math(String.raw`D(\varphi)\cap E_1(\varphi)=\varnothing`), " であり、",
                        "「単純通過の辺集合の偶性」を述べた参照用ノート", " により ",
                        math(String.raw`\operatorname{Even}_L(E_1(\varphi))`), " である。したがって ",
                        math(String.raw`\bigl(D(\varphi),E_1(\varphi)\bigr)`),
                        " は右辺の添字集合に属し、", "退避したファイバーの定義",
                        " により ",
                        math(String.raw`\varphi\in\mathcal N_L\bigl(D(\varphi),E_1(\varphi)\bigr)`),
                        " である。逆に、右辺の添字 ", math(String.raw`(D,E)`), " と ",
                        math(String.raw`\varphi\in\mathcal N_L(D,E)`), " を取れば、",
                        "退避したファイバーの定義", " により ",
                        math(String.raw`D(\varphi)=D`), " かつ ", math(String.raw`E_1(\varphi)=E`),
                        " である。相異なる添字のファイバーは、この二つの値の少なくとも一方が異なるので交わらない。よって非後退置換の全体は、右辺の添字ごとの ",
                        math(String.raw`\mathcal N_L(D,E)`), " の互いに素な合併である。",
                      ]),
                      paragraph([
                        "また、各 ", math(String.raw`\varphi`), " について写像 ",
                        math(String.raw`\vec e_{\ast}^{\,\varphi}:\mathcal C(\varphi)\to\vec E_L`),
                        " を、各 ", math(String.raw`C\in\mathcal C(\varphi)`), " について ",
                        math(String.raw`\vec e_{\ast}^{\,\varphi}(C)\in C`),
                        " となるように一つ選び（各 ", math(String.raw`C`), " は ",
                        "参照用ノート「不採用経路: 動く辺の軌道族による分割」の動く辺の軌道族による分割", " により空でない）、",
                        math(String.raw`\gamma^{\varphi}_C:=\gamma_{\varphi}\bigl(\vec e_{\ast}^{\,\varphi}(C)\bigr)`),
                        "（", "参照用ノート「不採用経路: 軌道列」", "）と置く。",
                        "参照用ノート「不採用経路: 非後退置換の集合」", " により ",
                        math(String.raw`\varphi`), " は、動く辺を直ちに引き返さない後続へ写すので、",
                        "参照用ノート「不採用経路: 動く軌道の遷移成分積の位相とねじれへの分解」", " の仮定を満たす。さらに ",
                        "参照用ノート「不採用経路: 動く辺の軌道族による分割」の動く辺の軌道族による分割", " により ",
                        math(String.raw`\mathcal C(\varphi)`), " は同値関係 ",
                        math(String.raw`\sim_{\varphi}`), " の同値類の集合なので、",
                        math(String.raw`O_{\varphi}\bigl(\vec e_{\ast}^{\,\varphi}(C)\bigr)=C`),
                        " である。求めたい行列式から始める。",
                      ]),
                      displayMath(String.raw`\begin{aligned}
D^{a,b}_L(x)
&=\sum_{\varphi\in\operatorname{Perm}_{\mathrm{nb}}(\vec E_L)}\
\prod_{C\in\mathcal C(\varphi)}\left(
-x^{\lvert C\rvert}\cdot
\widehat{(-1)^{a\,h(\gamma^{\varphi}_C)+b\,v(\gamma^{\varphi}_C)}\,\zeta_8^{\,t_{\circ}(\gamma^{\varphi}_C)}}\right)
&&\bigl(\because\ \text{参照用ノート「不採用経路: 行列式の非後退置換の位相表示の和」}\text{ を写像 }\vec e_{\ast}^{\,\varphi}\text{ へ適用}\bigr)\\
&=\sum_{\varphi\in\operatorname{Perm}_{\mathrm{nb}}(\vec E_L)}\
\prod_{C\in\mathcal C(\varphi)}\left(
-x^{\lvert C\rvert}\cdot
\widehat{\prod_{\vec e\in C}M^{a,b}_{\vec e,\varphi(\vec e)}}\right)
&&\bigl(\because\ \text{参照用ノート「不採用経路: 動く軌道の遷移成分積の位相とねじれへの分解」}\text{ を基点 }\vec e_{\ast}^{\,\varphi}(C)\text{ へ適用。}O_{\varphi}\bigl(\vec e_{\ast}^{\,\varphi}(C)\bigr)=C\bigr)\\
&=\sum_{\varphi\in\operatorname{Perm}_{\mathrm{nb}}(\vec E_L)}
\left(\prod_{C\in\mathcal C(\varphi)}x^{\lvert C\rvert}\right)\cdot
\prod_{C\in\mathcal C(\varphi)}\left(
-\widehat{\prod_{\vec e\in C}M^{a,b}_{\vec e,\varphi(\vec e)}}\right)
&&\bigl(\because\ \overline{\mathbb Q}[x]\text{ の乗法の可換性と結合則で因子を並べ替える}\bigr)\\
&=\sum_{\varphi\in\operatorname{Perm}_{\mathrm{nb}}(\vec E_L)}
x^{\,\sum_{C\in\mathcal C(\varphi)}\lvert C\rvert}\cdot
\prod_{C\in\mathcal C(\varphi)}\left(
-\widehat{\prod_{\vec e\in C}M^{a,b}_{\vec e,\varphi(\vec e)}}\right)
&&\bigl(\because\ \text{冪の積の法則 }x^{m}x^{n}=x^{m+n}\text{ を有限積へ繰り返す}\bigr)\\
&=\sum_{\varphi\in\operatorname{Perm}_{\mathrm{nb}}(\vec E_L)}
x^{\,2\lvert D(\varphi)\rvert+\lvert E_1(\varphi)\rvert}\cdot
\prod_{C\in\mathcal C(\varphi)}\left(
-\widehat{\prod_{\vec e\in C}M^{a,b}_{\vec e,\varphi(\vec e)}}\right)
&&\bigl(\because\ \text{参照用ノート「不採用経路: 軌道の長さの総和は反転対と単純通過で数えられる」}\bigr)\\
&=\sum_{\substack{D\subseteq E_L,\ E\subseteq E_L\\ D\cap E=\varnothing,\ \operatorname{Even}_L(E)}}
\ \sum_{\varphi\in\mathcal N_L(D,E)}
x^{\,2\lvert D\rvert+\lvert E\rvert}\cdot
\prod_{C\in\mathcal C(\varphi)}\left(
-\widehat{\prod_{\vec e\in C}M^{a,b}_{\vec e,\varphi(\vec e)}}\right)
&&\bigl(\because\ \text{冒頭の互いに素な合併で有限和が分かれ、各ファイバー上で }D(\varphi)=D,\ E_1(\varphi)=E\bigr)\\
&=\sum_{\substack{D\subseteq E_L,\ E\subseteq E_L\\ D\cap E=\varnothing,\ \operatorname{Even}_L(E)}}
\left(\sum_{\varphi\in\mathcal N_L(D,E)}\
\prod_{C\in\mathcal C(\varphi)}\left(
-\widehat{\prod_{\vec e\in C}M^{a,b}_{\vec e,\varphi(\vec e)}}\right)\right)
\cdot x^{\,2\lvert D\rvert+\lvert E\rvert}
&&\bigl(\because\ \overline{\mathbb Q}[x]\text{ の分配則}\bigr)\\
&=\sum_{\substack{D\subseteq E_L,\ E\subseteq E_L\\ D\cap E=\varnothing,\ \operatorname{Even}_L(E)}}
\widehat{\mathcal K^{a,b}_L(D,E)}\cdot x^{\,2\lvert D\rvert+\lvert E\rvert}
&&\bigl(\because\ \blkref{def_qbar_constant_embedding}\text{ の }\widehat{a+b}=\widehat{a}+\widehat{b},\ \widehat{a\,b}=\widehat{a}\,\widehat{b}\text{ を有限和・有限積へ繰り返し、}\text{参照用ノート「不採用経路: ファイバーの位相付き寄与」}\bigr)
\end{aligned}`),
                      paragraph([
                        "元の証明の結び: 全ての和と積は有限集合の上の有限和・有限積であり ",
                        math(String.raw`\overline{\mathbb Q}[x]`),
                        " の中で閉じる。実数体も複素数体も現れない。",
                      ]),
    ],
  },
  {
    id: "note_kac_ward_single_traversal_edge_set_even_archived",
    targets: ["def_kac_ward_determinants"],
    title: { text: "不採用経路: 単純通過の辺集合の偶性" },
    body: [
      paragraph(["Pfaffian 経路で平方恒等式を閉じたため、置換の辺集合による直接比較は採らない。元の主張と証明を保存する。"]),
      paragraph(["元の主張:"]),
      paragraph([
        math(String.raw`L\ge1`), " とし、非後退置換 ",
        math(String.raw`\varphi\in\operatorname{Perm}_{\mathrm{nb}}(\vec E_L)`),
        "（", "参照用ノート「不採用経路: 非後退置換の集合」",
        "）を取る。動く辺の集合が反転対を含むかどうかにかかわらず",
      ]),
      displayMath(String.raw`\operatorname{Even}_L\bigl(E_1(\varphi)\bigr)`),
      paragraph([
        "である。単純通過の辺集合 ", math(String.raw`E_1(\varphi)`), " は ",
        "参照用ノート「不採用経路: 単純通過の辺集合」", "、偶部分グラフの述語 ",
        math(String.raw`\operatorname{Even}_L`), " は ", ref("def_even_edge_subset"),
        " で定めた。反転対を含まない場合は ",
        math(String.raw`D(\varphi)=\varnothing`), " かつ ",
        math(String.raw`E_1(\varphi)=E_{\mathrm{supp}}(\varphi)`),
        " なので、この主張は ", "参照用ノート「不採用経路: 反転対を含まない非後退置換の台の偶数性」",
        " を特別な場合として含む。",
      ]),
      paragraph(["元の証明:"]),

      paragraph([
        "頂点 ", math(String.raw`v\in V_L`), " を任意に取る。頂点 ",
        math(String.raw`w\in V_L`), " に対する指示値 ",
        math(String.raw`\chi_v(w)\in\mathbb N`), " を、",
        math(String.raw`w=v`), " ならば ", math(String.raw`\chi_v(w):=1`),
        "、そうでなければ ", math(String.raw`\chi_v(w):=0`), " と定める。また、",
        math(String.raw`v`), " を終点とする動く辺の集合と ", math(String.raw`v`),
        " を始点とする動く辺の集合を",
      ]),
      displayMath(String.raw`S_{\mathrm{tgt}}:=\{\,\vec e\in M(\varphi)\mid\operatorname{tgt}(\vec e)=v\,\},\qquad
S_{\mathrm{src}}:=\{\,\vec e\in M(\varphi)\mid\operatorname{src}(\vec e)=v\,\}`),
      paragraph([
        "と置く（始点・終点は ", ref("def_oriented_edge_endpoints"), "）。",
      ]),
      paragraph([
        "まず、二つの集合の間の全単射を作る。この段は反転対の有無を使わない。",
        math(String.raw`\vec e\in M(\varphi)`), " を取る。",
        math(String.raw`\varphi(\varphi(\vec e))=\varphi(\vec e)`),
        " と仮定すると置換の単射性（", ref("def_row_permutation"),
        "）により ", math(String.raw`\varphi(\vec e)=\vec e`), " となり ",
        math(String.raw`\vec e\in M(\varphi)`), "（",
        "参照用ノート「不採用経路: 動く辺の軌道族による分割」の置換が動かす向き付き辺の集合", "）に反するので、",
        math(String.raw`\varphi(\vec e)\in M(\varphi)`), " である。また ",
        math(String.raw`\vec e\in M(\varphi)`), " では ",
        math(String.raw`\varphi(\vec e)\ne\vec e`), " なので ",
        "参照用ノート「不採用経路: 非後退置換の集合」", " により ",
        math(String.raw`\varphi(\vec e)\in\operatorname{Next}(\vec e)`),
        " であり、", ref("def_nonbacktracking_successors"), " により ",
        math(String.raw`\operatorname{src}(\varphi(\vec e))=\operatorname{tgt}(\vec e)`),
        " である。したがって ", math(String.raw`\vec e\in S_{\mathrm{tgt}}`),
        " ならば ", math(String.raw`\varphi(\vec e)\in S_{\mathrm{src}}`),
        " なので、写像 ", math(String.raw`\Phi:S_{\mathrm{tgt}}\to S_{\mathrm{src}}`),
        " を ", math(String.raw`\Phi(\vec e):=\varphi(\vec e)`),
        " で定められる。", math(String.raw`\Phi`),
        " は置換の単射性から単射である。全射であることを示す。",
        math(String.raw`\vec f\in S_{\mathrm{src}}`), " を取る。",
        math(String.raw`\varphi`), " は ", math(String.raw`\vec E_L`),
        " の置換なので、", math(String.raw`\varphi(\vec e)=\vec f`),
        " を満たす ", math(String.raw`\vec e\in\vec E_L`),
        " がただ一つ存在する。", math(String.raw`\varphi(\vec e)=\vec e`),
        " と仮定すると ", math(String.raw`\vec e=\vec f`), " かつ ",
        math(String.raw`\varphi(\vec f)=\vec f`), " となり ",
        math(String.raw`\vec f\in M(\varphi)`), " に反するから ",
        math(String.raw`\vec e\in M(\varphi)`),
        " であり、上と同じ理由で ",
        math(String.raw`\operatorname{tgt}(\vec e)=\operatorname{src}(\varphi(\vec e))=\operatorname{src}(\vec f)=v`),
        " である。したがって ", math(String.raw`\vec e\in S_{\mathrm{tgt}}`),
        " かつ ", math(String.raw`\Phi(\vec e)=\vec f`), " なので ",
        math(String.raw`\Phi`), " は全単射であり、有限集合の個数（",
        ref("def_cardinality_notation"), "）について ",
        math(String.raw`\lvert S_{\mathrm{tgt}}\rvert=\lvert S_{\mathrm{src}}\rvert`),
        " である。",
      ]),
      paragraph([
        "次に、動く辺の集合を台の辺ごとに分ける。",
        math(String.raw`e\in E_L`), " に対して",
      ]),
      displayMath(String.raw`M_e(\varphi):=\{\,d\in I\ \mid\ (e,d)\in M(\varphi)\,\}\qquad(I=\{0,1\})`),
      paragraph([
        "と置く。", "動く辺の台の辺集合についての参照用ノート", " により、",
        math(String.raw`e\in E_{\mathrm{supp}}(\varphi)`), " と ",
        math(String.raw`M_e(\varphi)\ne\varnothing`), " は同値である。さらに ",
        "参照用ノート「不採用経路: 反転対の辺集合」", " により ",
        math(String.raw`e\in D(\varphi)`), " と ",
        math(String.raw`M_e(\varphi)=I`), " は同値であり、",
        "参照用ノート「不採用経路: 単純通過の辺集合」", " により ",
        math(String.raw`e\in E_1(\varphi)`),
        " ならば ", math(String.raw`M_e(\varphi)`),
        " はちょうど一つの元を持つ。したがって有限集合の個数（",
        ref("def_cardinality_notation"), "）について",
      ]),
      displayMath(String.raw`\lvert M_e(\varphi)\rvert=
\begin{cases}
1,&e\in E_1(\varphi),\\
2,&e\in D(\varphi)
\end{cases}`),
      paragraph([
        "である。また、任意の ", math(String.raw`\vec e=(e,d)\in\vec E_L`),
        " について",
      ]),
      displayMath(String.raw`\chi_v\bigl(\partial_0(e)\bigr)+\chi_v\bigl(\partial_1(e)\bigr)
=\chi_v\bigl(\operatorname{src}(\vec e)\bigr)+\chi_v\bigl(\operatorname{tgt}(\vec e)\bigr)
\quad\bigl(\because\ \blkref{def_oriented_edge_endpoints}\text{ の場合分け。}d=0\text{ なら両辺の二項が一致し、}d=1\text{ なら二項の入れ替えなので }\mathbb N\text{ の加法の交換律}\bigr)`),
      paragraph([
        "である。動く辺の全体にわたる指示値の総和を二通りに計算する。まず",
      ]),
      displayMath(String.raw`\begin{aligned}
\sum_{\vec e\in M(\varphi)}\Bigl(\chi_v\bigl(\operatorname{src}(\vec e)\bigr)+\chi_v\bigl(\operatorname{tgt}(\vec e)\bigr)\Bigr)
&=\sum_{\vec e\in M(\varphi)}\chi_v\bigl(\operatorname{src}(\vec e)\bigr)
 +\sum_{\vec e\in M(\varphi)}\chi_v\bigl(\operatorname{tgt}(\vec e)\bigr)
&&\bigl(\because\ \mathbb N\text{ の加法の結合律・交換律}\bigr)\\
&=\lvert S_{\mathrm{src}}\rvert+\lvert S_{\mathrm{tgt}}\rvert
&&\bigl(\because\ \text{指示値の総和は条件を満たす元の個数}\bigr)\\
&=\lvert S_{\mathrm{tgt}}\rvert+\lvert S_{\mathrm{tgt}}\rvert
&&\bigl(\because\ \lvert S_{\mathrm{tgt}}\rvert=\lvert S_{\mathrm{src}}\rvert\text{（上の全単射）}\bigr)\\
&=2\,\lvert S_{\mathrm{tgt}}\rvert
&&\bigl(\because\ \mathbb N\text{ の加法}\bigr)
\end{aligned}`),
      paragraph(["である。次に同じ総和を台の辺ごとに集めると"]),
      displayMath(String.raw`\begin{aligned}
\sum_{\vec e\in M(\varphi)}\Bigl(\chi_v\bigl(\operatorname{src}(\vec e)\bigr)+\chi_v\bigl(\operatorname{tgt}(\vec e)\bigr)\Bigr)
&=\sum_{\vec e\in M(\varphi)}\Bigl(\chi_v\bigl(\partial_0(p(\vec e))\bigr)+\chi_v\bigl(\partial_1(p(\vec e))\bigr)\Bigr)
&&\bigl(\because\ \text{直前の等式を各 }\vec e\text{ へ適用。}p(e,d):=e\bigr)\\
&=\sum_{e\in E_{\mathrm{supp}}(\varphi)}\ \sum_{d\in M_e(\varphi)}\Bigl(\chi_v\bigl(\partial_0(e)\bigr)+\chi_v\bigl(\partial_1(e)\bigr)\Bigr)
&&\bigl(\because\ M(\varphi)\text{ の台の辺ごとの互いに素な分割}\bigr)\\
&=\sum_{e\in E_{\mathrm{supp}}(\varphi)}\lvert M_e(\varphi)\rvert\,\Bigl(\chi_v\bigl(\partial_0(e)\bigr)+\chi_v\bigl(\partial_1(e)\bigr)\Bigr)
&&\bigl(\because\ \text{内側の和の項は }d\text{ に依らない}\bigr)\\
&=\sum_{e\in E_1(\varphi)}\Bigl(\chi_v\bigl(\partial_0(e)\bigr)+\chi_v\bigl(\partial_1(e)\bigr)\Bigr)
 +\sum_{e\in D(\varphi)}2\,\Bigl(\chi_v\bigl(\partial_0(e)\bigr)+\chi_v\bigl(\partial_1(e)\bigr)\Bigr)
&&\bigl(\because\ E_{\mathrm{supp}}(\varphi)=E_1(\varphi)\sqcup D(\varphi)\text{（参照用ノート「不採用経路: 単純通過の辺集合」）と }\lvert M_e(\varphi)\rvert\text{ の二場合}\bigr)\\
&=d_{E_1(\varphi)}(v)
 +2\sum_{e\in D(\varphi)}\Bigl(\chi_v\bigl(\partial_0(e)\bigr)+\chi_v\bigl(\partial_1(e)\bigr)\Bigr)
&&\bigl(\because\ \blkref{def_edge_subset_incidence_count}\text{ と }\mathbb N\text{ の分配則}\bigr)
\end{aligned}`),
      paragraph([
        "である。そこで ",
        math(String.raw`a:=\sum_{e\in D(\varphi)}\bigl(\chi_v(\partial_0(e))+\chi_v(\partial_1(e))\bigr)\in\mathbb N`),
        "、", math(String.raw`b:=\lvert S_{\mathrm{tgt}}\rvert\in\mathbb N`),
        " と置くと、二通りの計算の一致から",
      ]),
      displayMath(String.raw`d_{E_1(\varphi)}(v)+2a=2b`),
      paragraph([
        "である。両辺の法 ", math(String.raw`2`), " の剰余を取ると ",
        math(String.raw`d_{E_1(\varphi)}(v)\bmod2=0`),
        " なので、ある ", math(String.raw`k_v\in\mathbb N`), " が ",
        math(String.raw`d_{E_1(\varphi)}(v)=2k_v`),
        " を満たす。頂点 ", math(String.raw`v`), " は任意だったから ",
        ref("def_even_edge_subset"), " より ",
        math(String.raw`\operatorname{Even}_L\bigl(E_1(\varphi)\bigr)`),
        " である。この論証は有限集合と自然数の加法だけで閉じ、実数体も複素数体も現れない。",
      ]),
    ],
  },
  {
    id: "note_kac_ward_single_traversal_edge_set_archived",
    targets: ["def_kac_ward_determinants"],
    title: { text: "不採用経路: 単純通過の辺集合" },
    body: [
      paragraph(["Pfaffian 経路で平方恒等式を閉じたため、置換の辺集合による直接比較は採らない。元の定義を保存する。"]),
      paragraph([
        math(String.raw`L\ge1`), " と ", math(String.raw`\varphi\in\operatorname{Perm}(\vec E_L)`),
        " に対し、単純通過の辺集合を",
      ]),
      displayMath(String.raw`E_1(\varphi):=E_{\mathrm{supp}}(\varphi)\setminus D(\varphi)\subseteq E_L`),
      paragraph([
        "で定める。台の辺集合 ", math(String.raw`E_{\mathrm{supp}}(\varphi)`),
        " は参照用ノート「不採用経路: 動く辺の台の辺集合」、反転対の辺集合 ",
        math(String.raw`D(\varphi)`), " は ", "参照用ノート「不採用経路: 反転対の辺集合」", " で定めた。定義から ",
        math(String.raw`E_{\mathrm{supp}}(\varphi)`), " は ", math(String.raw`E_1(\varphi)`),
        " と ", math(String.raw`D(\varphi)`), " の互いに素な合併であり、",
        math(String.raw`e\in E_1(\varphi)`), " とは、二つの向き ", math(String.raw`(e,0),(e,1)`),
        " のうちちょうど一方だけが動く辺の集合に属することである",
        "（少なくとも一方が属することは参照用ノート「不採用経路: 動く辺の台の辺集合」、",
        "両方は属さないことは ", "参照用ノート「不採用経路: 反転対の辺集合」",
        " の否定）。実数体も複素数体も現れない。",
      ]),
    ],
  },
  {
    id: "note_kac_ward_signed_orbit_term_product_archived",
    targets: ["def_kac_ward_determinants"],
    title: { text: "不採用経路: 閉路軌道ごとの置換項" },
    body: [
      paragraph(["Pfaffian 経路で平方恒等式を閉じたため、置換項の軌道別展開による直接比較は採らない。元の主張と証明を保存する。"]),
      paragraph(["元の主張:"]),
                      paragraph([
                        "任意の ", math(String.raw`(a,b)\in\mathcal S`), " と ",
                        math(String.raw`\varphi\in\operatorname{Perm}(\vec E_L)`), " について、置換項（",
                        "参照用ノート「不採用経路: Kac--Ward 行列式の置換項」で定めたもの）について、次が成り立つ。",
                      ]),
                      displayMath(String.raw`T^{a,b}_{\varphi}(x)
=\prod_{C\in\mathcal C(\varphi)}\left(
-x^{\lvert C\rvert}\prod_{\vec e\in C}
\widehat{M^{a,b}_{\vec e,\varphi(\vec e)}}\right)
\in\overline{\mathbb Q}[x]`),
                      paragraph(["したがって行列式の置換展開は"]),
                      displayMath(String.raw`D_L^{a,b}(x)
=\sum_{\varphi\in\operatorname{Perm}(\vec E_L)}
\prod_{C\in\mathcal C(\varphi)}\left(
-x^{\lvert C\rvert}\prod_{\vec e\in C}
\widehat{M^{a,b}_{\vec e,\varphi(\vec e)}}\right)`),
                      paragraph([
                        "となる。", math(String.raw`\mathcal C(\varphi)`), " の各元は ",
                        "参照用ノート「不採用経路: 動く辺の軌道列の閉路性」",
                        " により向き付き辺が相異なる閉じた非後退辺列の台である。全ての和と積は有限であり、",
                        math(String.raw`\overline{\mathbb Q}[x]`),
                        " の中で閉じる。実数体も複素数体も現れない。",
                      ]),
      paragraph(["元の証明:"]),
                      paragraph([
                        "固定辺 ", math(String.raw`\vec e\notin M(\varphi)`), " では ",
                        math(String.raw`\varphi(\vec e)=\vec e`), " であり、",
                        ref("def_kac_ward_transition_matrices"), " から ",
                        math(String.raw`M^{a,b}_{\vec e,\vec e}=0`), "、したがって ",
                        math(String.raw`K^{a,b}_{\vec e,\vec e}(x)=1`), " である。求めたい置換項から始める。",
                      ]),
                      displayMath(String.raw`\begin{aligned}
T^{a,b}_{\varphi}(x)
&=\widehat{\operatorname{sgn}(\varphi)}
\prod_{C\in\mathcal C(\varphi)}\left((-x)^{\lvert C\rvert}
\prod_{\vec e\in C}\widehat{M^{a,b}_{\vec e,\varphi(\vec e)}}\right)
&&\bigl(\because\ \text{参照用ノート「不採用経路: 置換項の重みの軌道ごとの分解」と固定辺の因子は }1\bigr)\\
&=\left(\prod_{C\in\mathcal C(\varphi)}(-1)^{\lvert C\rvert-1}\right)
\prod_{C\in\mathcal C(\varphi)}\left((-x)^{\lvert C\rvert}
\prod_{\vec e\in C}\widehat{M^{a,b}_{\vec e,\varphi(\vec e)}}\right)
&&\bigl(\because\ \text{参照用ノート「置換符号の動く軌道ごとの分解」}\bigr)\\
&=\prod_{C\in\mathcal C(\varphi)}\left(
(-1)^{\lvert C\rvert-1}(-x)^{\lvert C\rvert}
\prod_{\vec e\in C}\widehat{M^{a,b}_{\vec e,\varphi(\vec e)}}\right)
&&\bigl(\because\ \overline{\mathbb Q}[x]\text{ の有限積の分配則}\bigr)\\
&=\prod_{C\in\mathcal C(\varphi)}\left(
-x^{\lvert C\rvert}\prod_{\vec e\in C}
\widehat{M^{a,b}_{\vec e,\varphi(\vec e)}}\right)
&&\bigl(\because\ (-1)^{n-1}(-x)^n=-x^n\ (1\le n=\lvert C\rvert)\text{ と }\overline{\mathbb Q}[x]\text{ の四則}\bigr)
\end{aligned}`),
                      paragraph([
                        "最後に ", ref("def_qbar_polynomial_determinant"),
                        " の有限和へこの等式を各置換について代入すると、行列式の表示を得る。",
                      ]),
    ],
  },
  {
    id: "note_kac_ward_permutation_orbit_sequence_archived",
    targets: ["def_kac_ward_determinants"],
    title: { text: "不採用経路: 軌道列" },
    body: [
      paragraph(["Pfaffian 経路で平方恒等式を閉じたため、置換軌道による直接比較は採らない。元の定義を保存する。"]),
      paragraph([
        math(String.raw`\varphi\in\operatorname{Perm}(\vec E_L)`), " と ",
        math(String.raw`\vec e\in\vec E_L`), " に対し、",
        math(String.raw`r:=r_{\varphi}(\vec e)`), "（",
        "元の定義「最小回帰時刻」", "）と置き、軌道列 ",
        math(String.raw`\gamma_{\varphi}(\vec e)`), " を長さ ",
        math(String.raw`r`), " の向き付き辺列",
      ]),
      displayMath(String.raw`\gamma_{\varphi}(\vec e):=
\bigl(\varphi^{\circ 0}(\vec e),\varphi^{\circ 1}(\vec e),\ldots,\varphi^{\circ(r-1)}(\vec e)\bigr)`),
      paragraph([
        "で定める（", "元の定義「置換の反復合成」", "）。第 ",
        math(String.raw`k`), " 項（", math(String.raw`1\le k\le r`),
        "）は ", math(String.raw`\varphi^{\circ(k-1)}(\vec e)\in\vec E_L`),
        " である。この定義は有限集合の元の有限列だけで閉じる。",
      ]),
    ],
  },
  {
    id: "note_kac_ward_permutation_orbit_set_archived",
    targets: ["def_kac_ward_determinants"],
    title: { text: "不採用経路: 置換の軌道集合" },
    body: [
      paragraph(["Pfaffian 経路で平方恒等式を閉じたため、置換の軌道による直接比較は採らない。元の定義を保存する。"]),
      paragraph([
        math(String.raw`\varphi\in\operatorname{Perm}(\vec E_L)`), " と ",
        math(String.raw`\vec e\in\vec E_L`), " に対し、軌道集合を",
      ]),
      displayMath(String.raw`O_{\varphi}(\vec e):=
\{\,\varphi^{\circ k}(\vec e)\mid k\in\mathbb N\,\}\subset\vec E_L`),
      paragraph([
        "で定める（反復合成は ", "元の定義「置換の反復合成」", "）。",
        "元の定義「最小回帰時刻」", " により、これは軌道列 ",
        math(String.raw`\gamma_{\varphi}(\vec e)`), "（",
        "参照用ノート「不採用経路: 軌道列」", "）に現れる ",
        math(String.raw`r_{\varphi}(\vec e)`), " 個の向き付き辺の集合に等しい。",
      ]),
    ],
  },
  {
    id: "note_kac_ward_switchable_contact_smoothing_archived",
    targets: ["def_kac_ward_determinants"],
    title: { text: "不採用経路: 切り替え可能な接触の平滑化" },
    body: [
      paragraph(["Pfaffian 経路で平方恒等式を閉じたため、接触平滑化による直接比較は採らない。元の二つの定義と主張・証明を保存する。"]),
      paragraph(["元の定義「切り替え可能な置換の接触対」:"]),
                          paragraph([
                            math(String.raw`\varphi\in\operatorname{Perm}_{\mathrm{nb}}(\vec E_L)`),
                            "（", "参照用ノート「不採用経路: 非後退置換の集合」", "）を取る。相異なる二辺 ",
                            math(String.raw`\vec e,\vec f\in M(\varphi)`), " の二元部分集合 ",
                            math(String.raw`\{\vec e,\vec f\}`), " が切り替え可能な接触対であるとは、",
                          ]),
                          list([
                            [math(String.raw`\operatorname{tgt}(\vec e)=\operatorname{tgt}(\vec f)`) ],
                            [math(String.raw`\varphi(\vec f)\in\operatorname{Next}(\vec e)`), " かつ ", math(String.raw`\varphi(\vec e)\in\operatorname{Next}(\vec f)`) ],
                            [math(String.raw`\varphi(\vec f)\ne\vec e`), " かつ ", math(String.raw`\varphi(\vec e)\ne\vec f`) ],
                          ]),
                          paragraph([
                            "の全てが成り立つことと定める。第一の条件は動く二辺の終点が一致すること、",
                            "第二の条件は二つの後続を交換しても非後退接続であること、",
                            "第三の条件は交換後も二辺が動くことを表す。全て有限集合の元の比較で判定できる。",
                            "実数体も複素数体も現れない。",
                          ]),
      paragraph(["元の定義「置換の接触平滑化」:"]),
                          paragraph([
                            math(String.raw`\varphi\in\operatorname{Perm}_{\mathrm{nb}}(\vec E_L)`), " と、その切り替え可能な接触対 ",
                            math(String.raw`\{\vec e,\vec f\}`), "（", "参照用ノート「不採用経路: 切り替え可能な接触の平滑化」", "）に対し、写像 ",
                            math(String.raw`\operatorname{Sm}_{\vec e,\vec f}(\varphi):\vec E_L\to\vec E_L`), " を",
                          ]),
                          displayMath(String.raw`\operatorname{Sm}_{\vec e,\vec f}(\varphi)(\vec g):=
\begin{cases}
\varphi(\vec f),&\vec g=\vec e,\\
\varphi(\vec e),&\vec g=\vec f,\\
\varphi(\vec g),&\vec g\notin\{\vec e,\vec f\}
\end{cases}`),
                          paragraph([
                            "で定める。これは二つの入力で像を交換し、他の入力では ", math(String.raw`\varphi`),
                            " を変えない有限写像である。この段では置換であることを仮定せず、次の主張で示す。",
                          ]),
      paragraph(["元の主張「切り替え可能な接触の平滑化は非後退置換のファイバーを保つ」:"]),
                      paragraph([
                        math(String.raw`\varphi\in\operatorname{Perm}_{\mathrm{nb}}(\vec E_L)`), " と、その切り替え可能な接触対 ",
                        math(String.raw`\{\vec e,\vec f\}`), " を取る。接触平滑化 ",
                        math(String.raw`\psi:=\operatorname{Sm}_{\vec e,\vec f}(\varphi)`),
                        "（", "参照用ノート「不採用経路: 切り替え可能な接触の平滑化」", "）は ",
                        math(String.raw`\operatorname{Perm}_{\mathrm{nb}}(\vec E_L)`), " の元であり、",
                      ]),
                      displayMath(String.raw`M(\psi)=M(\varphi),\qquad D(\psi)=D(\varphi),\qquad E_1(\psi)=E_1(\varphi)`),
                      paragraph([
                        "を満たす。したがって ", "退避したファイバーの定義", " の任意の添字 ",
                        math(String.raw`(D,E)`), " について、", math(String.raw`\varphi\in\mathcal N_L(D,E)`),
                        " ならば ", math(String.raw`\psi\in\mathcal N_L(D,E)`), " である。全て有限集合の写像と部分集合の等式であり、",
                        "実数体も複素数体も現れない。",
                      ]),
      paragraph(["元の証明:"]),
                      paragraph([
                        "まず ", math(String.raw`\psi`), " が全単射であることを示す。", math(String.raw`\varphi`),
                        " は全単射なので像 ", math(String.raw`\varphi(\vec e),\varphi(\vec f)`), " は相異なる。",
                        math(String.raw`\psi`), " の像の族は ", math(String.raw`\varphi`),
                        " の像の族の二項を交換しただけなので、各値の原像の個数は変わらず一つである。",
                        "有限集合 ", math(String.raw`\vec E_L`), " の自己写像として ", math(String.raw`\psi`), " は全単射、従って置換である。",
                      ]),
                      paragraph([
                        "次に非後退性を見る。", math(String.raw`\vec g\notin\{\vec e,\vec f\}`),
                        " ならば ", math(String.raw`\psi(\vec g)=\varphi(\vec g)`),
                        " なので ", "参照用ノート「不採用経路: 非後退置換の集合」", " の条件は変わらない。",
                        math(String.raw`\vec g=\vec e`), " ならば切り替え可能性から ",
                        math(String.raw`\psi(\vec e)=\varphi(\vec f)\in\operatorname{Next}(\vec e)`),
                        "、", math(String.raw`\vec g=\vec f`), " でも同様に ",
                        math(String.raw`\psi(\vec f)=\varphi(\vec e)\in\operatorname{Next}(\vec f)`),
                        " である。よって ", math(String.raw`\psi\in\operatorname{Perm}_{\mathrm{nb}}(\vec E_L)`), " である。",
                      ]),
                      paragraph([
                        "動く辺の集合を比べる。", math(String.raw`\vec g\notin\{\vec e,\vec f\}`),
                        " では ", math(String.raw`\psi(\vec g)=\varphi(\vec g)`), " なので所属は一致する。",
                        math(String.raw`\vec e,\vec f\in M(\varphi)`), " であり、切り替え可能性の第三条件により ",
                        math(String.raw`\psi(\vec e)=\varphi(\vec f)\ne\vec e`), " と ",
                        math(String.raw`\psi(\vec f)=\varphi(\vec e)\ne\vec f`), " なので、両辺は ",
                        math(String.raw`M(\psi)`), " にも属する。従って ", math(String.raw`M(\psi)=M(\varphi)`), " である。",
                      ]),
                      paragraph([
                        "参照用ノート「不採用経路: 反転対の辺集合」", " と ", "参照用ノート「不採用経路: 単純通過の辺集合」",
                        " は動く辺の集合だけから定まる。直前に示した ", math(String.raw`M(\psi)=M(\varphi)`),
                        " を代入すると",
                      ]),
                      displayMath(String.raw`\begin{aligned}
D(\psi)&=D(\varphi)&&\bigl(\because\ \text{参照用ノート「不採用経路: 反転対の辺集合」}\text{ と }M(\psi)=M(\varphi)\bigr),\\
E_1(\psi)&=E_1(\varphi)&&\bigl(\because\ \text{参照用ノート「不採用経路: 単純通過の辺集合」}\text{ と }M(\psi)=M(\varphi)\bigr).
\end{aligned}`),
                      paragraph([
                        "最後のファイバーへの帰属は ", "退避したファイバーの定義",
                        " の二つの等式へこれらを代入したものである。",
                      ]),
    ],
  },
  {
    id: "note_kac_ward_permutation_contact_pair_count_archived",
    targets: ["def_oriented_edge_endpoints"],
    title: { text: "不採用経路: 置換の接触対の個数" },
    body: [
      paragraph(["Pfaffian 経路で平方恒等式を閉じたため、置換の接触対による直接比較は採らない。元の定義を保存する。"]),
                        paragraph([
                          math(String.raw`\varphi\in\operatorname{Perm}(\vec E_L)`),
                          " に対し、置換の接触対の個数 ",
                          math(String.raw`N_{\mathrm{ct}}(\varphi)\in\mathbb N`), " を",
                        ]),
                        displayMath(String.raw`N_{\mathrm{ct}}(\varphi):=\bigl|\,\bigl\{\,\{\vec e,\vec f\}\ \bigm|\
\vec e,\vec f\in M(\varphi),\ \vec e\ne\vec f,\
\operatorname{tgt}(\vec e)=\operatorname{tgt}(\vec f)\,\bigr\}\,\bigr|`),
                        paragraph([
                          "で定める。動かす向き付き辺の集合 ", math(String.raw`M(\varphi)`), " は ",
                          "参照用ノート「不採用経路: 動く辺の軌道族による分割」の置換が動かす向き付き辺の集合", "、終点写像 ",
                          math(String.raw`\operatorname{tgt}`), " は ",
                          ref("def_oriented_edge_endpoints"),
                          " で定めた。右辺は有限集合 ", math(String.raw`M(\varphi)`),
                          " の二元部分集合のなす有限集合の部分集合の元の個数なので、値は自然数として定まる。",
                          "閉歩道の接触対の個数 ", math(String.raw`n_{\mathrm{ct}}`),
                          "（", ref("def_contact_pair_count"),
                          "）は一本の辺列の添字対を数えるのに対し、こちらは置換が動かす辺の全体から終点の一致する対を数える。実数体も複素数体も現れない。",
                        ]),
    ],
  },
  {
    id: "note_kac_ward_contact_smoothing_same_pair_involution_archived",
    targets: ["def_kac_ward_determinants"],
    title: { text: "不採用経路: 同じ接触対での平滑化の対合性" },
    body: [
      paragraph(["Pfaffian 経路で平方恒等式を閉じたため、接触平滑化による置換項の相殺は採らない。元の主張と証明を保存する。"]),
      paragraph(["元の主張「同じ接触対は平滑化後も切り替え可能であり同じ対での平滑化は対合である」:"]),
                      paragraph([
                        math(String.raw`\varphi\in\operatorname{Perm}_{\mathrm{nb}}(\vec E_L)`),
                        "（", "参照用ノート「不採用経路: 非後退置換の集合」", "）と、その切り替え可能な接触対 ",
                        math(String.raw`\{\vec e,\vec f\}`),
                        "（", "参照用ノート「不採用経路: 切り替え可能な接触の平滑化」", "）を取り、",
                        math(String.raw`\psi:=\operatorname{Sm}_{\vec e,\vec f}(\varphi)`),
                        "（", "参照用ノート「不採用経路: 切り替え可能な接触の平滑化」", "）と置く。このとき ",
                        math(String.raw`\{\vec e,\vec f\}`), " は ", math(String.raw`\psi`),
                        " の切り替え可能な接触対でもあり、",
                      ]),
                      displayMath(String.raw`\operatorname{Sm}_{\vec e,\vec f}(\psi)=\varphi`),
                      paragraph([
                        "が成り立つ。全て有限集合の元の比較と有限写像の等式であり、実数体も複素数体も現れない。",
                      ]),
      paragraph(["元の証明:"]),
                      paragraph([
                        "参照用ノート「不採用経路: 切り替え可能な接触の平滑化」", " により ",
                        math(String.raw`\psi\in\operatorname{Perm}_{\mathrm{nb}}(\vec E_L)`), " かつ ",
                        math(String.raw`M(\psi)=M(\varphi)`), " である。まず ",
                        math(String.raw`\{\vec e,\vec f\}`), " が ", math(String.raw`\psi`),
                        " の切り替え可能な接触対であることを、", "参照用ノート「不採用経路: 切り替え可能な接触の平滑化」",
                        " の三条件を順に確かめて示す。",
                      ]),
                      paragraph([
                        "第一の条件。", math(String.raw`\vec e,\vec f`), " は相異なる ",
                        math(String.raw`M(\varphi)=M(\psi)`), " の元であり、終点の等式 ",
                        math(String.raw`\operatorname{tgt}(\vec e)=\operatorname{tgt}(\vec f)`),
                        " は置換に依らない向き付き辺だけの条件なので、", math(String.raw`\varphi`),
                        " についての仮定がそのまま ", math(String.raw`\psi`), " についても成り立つ。",
                      ]),
                      paragraph([
                        "第二の条件。", math(String.raw`\vec e\in M(\varphi)`), " なので ",
                        math(String.raw`\varphi(\vec e)\ne\vec e`), " であり、",
                        "参照用ノート「不採用経路: 非後退置換の集合」", " により ",
                        math(String.raw`\varphi(\vec e)\in\operatorname{Next}(\vec e)`), " である。",
                        "参照用ノート「不採用経路: 切り替え可能な接触の平滑化」", " により ",
                        math(String.raw`\psi(\vec f)=\varphi(\vec e)`), " なので ",
                        math(String.raw`\psi(\vec f)\in\operatorname{Next}(\vec e)`), " を得る。同様に ",
                        math(String.raw`\vec f\in M(\varphi)`), " から ",
                        math(String.raw`\psi(\vec e)=\varphi(\vec f)\in\operatorname{Next}(\vec f)`), " を得る。",
                      ]),
                      paragraph([
                        "第三の条件。", math(String.raw`\psi(\vec f)=\varphi(\vec e)\ne\vec e`),
                        "（", math(String.raw`\because\ \vec e\in M(\varphi)`), "）かつ ",
                        math(String.raw`\psi(\vec e)=\varphi(\vec f)\ne\vec f`),
                        "（", math(String.raw`\because\ \vec f\in M(\varphi)`), "）である。以上で ",
                        math(String.raw`\{\vec e,\vec f\}`), " は ", math(String.raw`\psi`),
                        " の切り替え可能な接触対であり、とくに ",
                        math(String.raw`\operatorname{Sm}_{\vec e,\vec f}(\psi)`), " が定義される。",
                      ]),
                      paragraph([
                        "最後に対合の等式を示す。", "参照用ノート「不採用経路: 切り替え可能な接触の平滑化」",
                        " の場合分けを二回適用すると、任意の ", math(String.raw`\vec g\in\vec E_L`), " について",
                      ]),
                      displayMath(String.raw`\begin{aligned}
\operatorname{Sm}_{\vec e,\vec f}(\psi)(\vec g)
&=\begin{cases}\psi(\vec f),&\vec g=\vec e,\\\psi(\vec e),&\vec g=\vec f,\\\psi(\vec g),&\vec g\notin\{\vec e,\vec f\}\end{cases}
&&\bigl(\because\ \text{参照用ノート「不採用経路: 切り替え可能な接触の平滑化」}\bigr)\\
&=\begin{cases}\varphi(\vec e),&\vec g=\vec e,\\\varphi(\vec f),&\vec g=\vec f,\\\varphi(\vec g),&\vec g\notin\{\vec e,\vec f\}\end{cases}
&&\bigl(\because\ \text{参照用ノート「不採用経路: 切り替え可能な接触の平滑化」}\text{ の }\psi\text{ の定義を代入}\bigr)\\
&=\varphi(\vec g)
&&\bigl(\because\ \text{三つの場合の各値}\bigr).
\end{aligned}`),
                      paragraph([
                        "有限集合上の二つの写像が全ての入力で一致するので ",
                        math(String.raw`\operatorname{Sm}_{\vec e,\vec f}(\psi)=\varphi`), " である。",
                      ]),
    ],
  },
  {
    id: "note_kac_ward_standard_contact_smoothing_archived",
    targets: ["def_kac_ward_determinants"],
    title: { text: "不採用経路: 標準接触対の平滑化" },
    body: [
      paragraph(["Pfaffian 経路で平方恒等式を閉じたため、標準接触対による置換項の相殺は採らない。元の定義と二つの主張・証明を保存する。"]),
      paragraph(["元の定義「標準接触対」:"]),

                          paragraph([
                            math(String.raw`\varphi\in\operatorname{Perm}(\vec E_L)`),
                            " に対し、接触対の集合 ", math(String.raw`\operatorname{Ct}(\varphi)`), " を",
                          ]),
                          displayMath(String.raw`\operatorname{Ct}(\varphi):=\bigl\{\,\{\vec e,\vec f\}\ \bigm|\
\vec e,\vec f\in M(\varphi),\ \vec e\ne\vec f,\
\operatorname{tgt}(\vec e)=\operatorname{tgt}(\vec f)\,\bigr\}`),
                          paragraph([
                            "で定める（動かす向き付き辺の集合 ", math(String.raw`M(\varphi)`), " は ",
                            "参照用ノート「不採用経路: 動く辺の軌道族による分割」の置換が動かす向き付き辺の集合", "、終点写像 ", math(String.raw`\operatorname{tgt}`),
                            " は ", ref("def_oriented_edge_endpoints"), "）。この集合の元の個数が接触対の個数 ",
                            math(String.raw`N_{\mathrm{ct}}(\varphi)`),
                            "（", "参照用ノート「不採用経路: 置換の接触対の個数」", "）である。",
                          ]),
                          paragraph([
                            "向き付き辺の集合 ", math(String.raw`\vec E_L=E_L\times\{0,1\}`),
                            "（", ref("def_oriented_edges"), "）の上の関係 ",
                            math(String.raw`\le_{\vec E}`), " を、",
                            math(String.raw`(e,d)\le_{\vec E}(e',d')`), " を「",
                            math(String.raw`e<e'`), "、または ", math(String.raw`e=e'`), " かつ ",
                            math(String.raw`d\le d'`), "」で定める。ここで ",
                            math(String.raw`e,e'\in E_L\subseteq\mathbb N`), " と ",
                            math(String.raw`d,d'\in\{0,1\}\subseteq\mathbb N`),
                            " の比較はいずれも ", math(String.raw`\mathbb N`),
                            " の大小である。これは線型順序を持つ集合の有限直積の辞書式順序なので、",
                            math(String.raw`\le_{\vec E}`), " は ", math(String.raw`\vec E_L`),
                            " の線型順序である。",
                          ]),
                          paragraph([
                            math(String.raw`\vec E_L`), " の二元部分集合 ", math(String.raw`P`),
                            " について、", math(String.raw`\le_{\vec E}`), " に関する小さいほうの元を ",
                            math(String.raw`\min P`), "、大きいほうの元を ", math(String.raw`\max P`),
                            " と書く。二元部分集合の間の関係 ", math(String.raw`\preceq`), " を、",
                            math(String.raw`P\preceq P'`), " を「",
                            math(String.raw`\min P<_{\vec E}\min P'`), "、または ",
                            math(String.raw`\min P=\min P'`), " かつ ",
                            math(String.raw`\max P\le_{\vec E}\max P'`),
                            "」で定める。これも線型順序を持つ集合の対の辞書式順序なので線型順序である。",
                          ]),
                          paragraph([
                            math(String.raw`N_{\mathrm{ct}}(\varphi)\ge1`), " のとき、標準接触対 ",
                            math(String.raw`\operatorname{ct}_{\min}(\varphi)`), " を、線型順序を持つ空でない有限集合 ",
                            math(String.raw`(\operatorname{Ct}(\varphi),\preceq)`),
                            " のただ一つの最小元と定める。線型順序を持つ空でない有限集合の最小元は存在してただ一つなので、",
                            "この値は定まる。切り替え可能性（", "参照用ノート「不採用経路: 切り替え可能な接触の平滑化」",
                            "）は要求しない。全て有限集合の元の比較であり、実数体も複素数体も現れない。",
                          ]),

      paragraph(["元の主張「接触対の集合と標準接触対は平滑化で不変である」:"]),

                          paragraph([
                            math(String.raw`\varphi\in\operatorname{Perm}_{\mathrm{nb}}(\vec E_L)`),
                            "（", "参照用ノート「不採用経路: 非後退置換の集合」", "）と、その切り替え可能な接触対 ",
                            math(String.raw`\{\vec e,\vec f\}`),
                            "（", "参照用ノート「不採用経路: 切り替え可能な接触の平滑化」", "）を取り、",
                            math(String.raw`\psi:=\operatorname{Sm}_{\vec e,\vec f}(\varphi)`),
                            "（", "参照用ノート「不採用経路: 切り替え可能な接触の平滑化」", "）と置く。このとき",
                          ]),
                          displayMath(String.raw`\operatorname{Ct}(\psi)=\operatorname{Ct}(\varphi),\qquad
N_{\mathrm{ct}}(\psi)=N_{\mathrm{ct}}(\varphi),\qquad
\operatorname{ct}_{\min}(\psi)=\operatorname{ct}_{\min}(\varphi)`),
                          paragraph([
                            "が成り立つ（", math(String.raw`\operatorname{Ct}`), "・",
                            math(String.raw`\operatorname{ct}_{\min}`), " は ",
                            "参照用ノート「不採用経路: 標準接触対の平滑化」", "。三つめの等式では両辺とも定義される）。",
                            "全て有限集合の等式であり、実数体も複素数体も現れない。",
                          ]),

      paragraph(["元の証明:"]),

                          paragraph([
                            "参照用ノート「不採用経路: 切り替え可能な接触の平滑化」", " により ",
                            math(String.raw`\psi\in\operatorname{Perm}_{\mathrm{nb}}(\vec E_L)`), " かつ ",
                            math(String.raw`M(\psi)=M(\varphi)`), " である。終点写像は置換に依らない。よって",
                          ]),
                          displayMath(String.raw`\begin{aligned}
\operatorname{Ct}(\psi)
&=\bigl\{\{\vec g,\vec h\}\bigm|\vec g,\vec h\in M(\psi),\ \vec g\ne\vec h,\
\operatorname{tgt}(\vec g)=\operatorname{tgt}(\vec h)\bigr\}
&&\bigl(\because\ \text{参照用ノート「不採用経路: 標準接触対の平滑化」}\bigr)\\
&=\bigl\{\{\vec g,\vec h\}\bigm|\vec g,\vec h\in M(\varphi),\ \vec g\ne\vec h,\
\operatorname{tgt}(\vec g)=\operatorname{tgt}(\vec h)\bigr\}
&&\bigl(\because\ \text{参照用ノート「不採用経路: 切り替え可能な接触の平滑化」}\bigr)\\
&=\operatorname{Ct}(\varphi)
&&\bigl(\because\ \text{参照用ノート「不採用経路: 標準接触対の平滑化」}\bigr).
\end{aligned}`),
                          displayMath(String.raw`\begin{aligned}
N_{\mathrm{ct}}(\psi)
&=|\operatorname{Ct}(\psi)|
&&\bigl(\because\ \text{参照用ノート「不採用経路: 置換の接触対の個数」}\bigr)\\
&=|\operatorname{Ct}(\varphi)|
&&\bigl(\because\ \operatorname{Ct}(\psi)=\operatorname{Ct}(\varphi)\bigr)\\
&=N_{\mathrm{ct}}(\varphi)
&&\bigl(\because\ \text{参照用ノート「不採用経路: 置換の接触対の個数」}\bigr).
\end{aligned}`),
                          paragraph([
                            "仮定の対について ", math(String.raw`\{\vec e,\vec f\}\in\operatorname{Ct}(\varphi)`),
                            "（", "参照用ノート「不採用経路: 切り替え可能な接触の平滑化」",
                            " の第一の条件と ", math(String.raw`\vec e,\vec f\in M(\varphi)`),
                            "、", math(String.raw`\vec e\ne\vec f`), "）なので ",
                            math(String.raw`N_{\mathrm{ct}}(\varphi)\ge1`),
                            " であり、両辺の標準接触対が定義される。同じ線型順序を持つ空でない有限集合 ",
                            math(String.raw`(\operatorname{Ct}(\varphi),\preceq)`),
                            " のただ一つの最小元なので",
                          ]),
                          displayMath(String.raw`\operatorname{ct}_{\min}(\psi)=\operatorname{ct}_{\min}(\varphi)
\quad(\because\ \text{参照用ノート「不採用経路: 標準接触対の平滑化」}\text{ と }\operatorname{Ct}(\psi)=\operatorname{Ct}(\varphi)).`),

      paragraph(["元の主張「標準接触対での平滑化は不動点の無いファイバー保存対合である」:"]),

                      paragraph([
                        "集合 ", math(String.raw`\mathcal A_L`), " を",
                      ]),
                      displayMath(String.raw`\mathcal A_L:=\bigl\{\,\varphi\in\operatorname{Perm}_{\mathrm{nb}}(\vec E_L)\ \bigm|\
N_{\mathrm{ct}}(\varphi)\ge1,\ \operatorname{ct}_{\min}(\varphi)\text{ は }\varphi\text{ の切り替え可能な接触対}\,\bigr\}`),
                      paragraph([
                        "と定め、写像 ", math(String.raw`S:\mathcal A_L\to\operatorname{Perm}(\vec E_L)`), " を ",
                        math(String.raw`S(\varphi):=\operatorname{Sm}_{\operatorname{ct}_{\min}(\varphi)}(\varphi)`),
                        "（", "参照用ノート「不採用経路: 切り替え可能な接触の平滑化」", "。添字は ",
                        "参照用ノート「不採用経路: 標準接触対の平滑化」", " の標準接触対）と定める。このとき任意の ",
                        math(String.raw`\varphi\in\mathcal A_L`), " について次が成り立つ。",
                      ]),
                      list([
                        [math(String.raw`S(\varphi)\in\mathcal A_L`), " であり、",
                          math(String.raw`S(S(\varphi))=\varphi`), " である。"],
                        [math(String.raw`S(\varphi)\ne\varphi`), " である。"],
                        ["任意の添字 ", math(String.raw`(D,E)`),
                          "（", "退避したファイバーの定義", "）について、",
                          math(String.raw`\varphi\in\mathcal N_L(D,E)`), " ならば ",
                          math(String.raw`S(\varphi)\in\mathcal N_L(D,E)`), " である。"],
                      ]),
                      paragraph([
                        "全て有限集合の写像と元の比較であり、実数体も複素数体も現れない。",
                      ]),

      paragraph(["元の証明:"]),

                      paragraph([
                        math(String.raw`\varphi\in\mathcal A_L`), " を取り、",
                        math(String.raw`\{\vec e,\vec f\}:=\operatorname{ct}_{\min}(\varphi)`), "、",
                        math(String.raw`\psi:=S(\varphi)=\operatorname{Sm}_{\vec e,\vec f}(\varphi)`),
                        " と置く。", math(String.raw`\mathcal A_L`), " の定義により ",
                        math(String.raw`\{\vec e,\vec f\}`), " は ", math(String.raw`\varphi`),
                        " の切り替え可能な接触対なので、以下の各主張の仮定を満たす。",
                      ]),
                      paragraph([
                        "第一の主張。", "参照用ノート「不採用経路: 同じ接触対での平滑化の対合性」", " により ",
                        math(String.raw`\{\vec e,\vec f\}`), " は ", math(String.raw`\psi`),
                        " の切り替え可能な接触対でもあり、",
                        math(String.raw`\operatorname{Sm}_{\vec e,\vec f}(\psi)=\varphi`), " である。",
                        "参照用ノート「不採用経路: 標準接触対の平滑化」", " により ",
                        math(String.raw`N_{\mathrm{ct}}(\psi)=N_{\mathrm{ct}}(\varphi)\ge1`), " かつ ",
                        math(String.raw`\operatorname{ct}_{\min}(\psi)=\operatorname{ct}_{\min}(\varphi)=\{\vec e,\vec f\}`),
                        " なので、", math(String.raw`\operatorname{ct}_{\min}(\psi)`), " は ",
                        math(String.raw`\psi`), " の切り替え可能な接触対であり、",
                        math(String.raw`\psi\in\mathcal A_L`), " である。さらに",
                      ]),
                      displayMath(String.raw`\begin{aligned}
S(S(\varphi))
&=\operatorname{Sm}_{\operatorname{ct}_{\min}(\psi)}(\psi)
&&\bigl(\because\ S\text{ の定義と }\psi=S(\varphi)\bigr)\\
&=\operatorname{Sm}_{\vec e,\vec f}(\psi)
&&\bigl(\because\ \text{参照用ノート「不採用経路: 標準接触対の平滑化」}\bigr)\\
&=\varphi
&&\bigl(\because\ \text{参照用ノート「不採用経路: 同じ接触対での平滑化の対合性」}\bigr)
\end{aligned}`),
                      paragraph([
                        "である。",
                      ]),
                      paragraph([
                        "第二の主張。", math(String.raw`\vec e\ne\vec f`), " と ",
                        math(String.raw`\varphi`), " の単射性を使うと",
                      ]),
                      displayMath(String.raw`\begin{aligned}
\psi(\vec e)
&=\varphi(\vec f)
&&\bigl(\because\ \text{参照用ノート「不採用経路: 切り替え可能な接触の平滑化」}\bigr)\\
&\ne\varphi(\vec e)
&&\bigl(\because\ \vec e\ne\vec f\text{ と }\varphi\text{ の単射性}\bigr).
\end{aligned}`),
                      paragraph(["入力 ", math(String.raw`\vec e`), " で値が異なるので ", math(String.raw`S(\varphi)=\psi\ne\varphi`), " である。"]),
                      paragraph([
                        "第三の主張は、切り替え可能な接触対 ", math(String.raw`\{\vec e,\vec f\}`),
                        " での平滑化についての ",
                        "参照用ノート「不採用経路: 切り替え可能な接触の平滑化」",
                        " をそのまま適用したものである。",
                      ]),
                        ],
  },
  {
    id: "note_kac_ward_even_subgraph_pair_fiber_archived",
    targets: ["def_even_edge_subset"],
    title: { text: "不採用経路: 共通辺と単純通過辺を固定した偶部分グラフ対" },
    body: [
      paragraph(["Pfaffian 経路で平方恒等式を閉じたため、偶部分グラフ対による直接比較は採らない。元の定義を保存する。"]),
      paragraph(["元の定義:"]),
                        paragraph([
                          math(String.raw`L\ge1`), " とし、互いに素な辺集合 ", math(String.raw`D,E\subseteq E_L`),
                          " を取る。共通辺が ", math(String.raw`D`), "、一方だけに属する辺が ", math(String.raw`E`),
                          " である偶部分グラフの順序対と、その第 1 成分へ入れる単純通過辺の選び方を",
                        ]),
                        displayMath(String.raw`\mathcal P_L(D,E):=\bigl\{(A,B)\mid \operatorname{Even}_L(A),\operatorname{Even}_L(B),\ A\cap B=D,\ A\mathbin\triangle B=E\bigr\}`),
                        displayMath(String.raw`\mathcal C_L(D,E):=\bigl\{C\subseteq E\mid \operatorname{Even}_L(D\cup C)\bigr\}`),
                        paragraph([
                          "で定める。ここで ", math(String.raw`A,B\subseteq E_L`), " であり、",
                          math(String.raw`A\mathbin\triangle B:=(A\setminus B)\cup(B\setminus A)`),
                          " である。偶部分グラフの述語は ", ref("def_even_edge_subset"),
                          " で定めた。いずれも有限集合なので所属と個数は決定できる。実数体も複素数体も現れない。",
                        ]),
    ],
  },
  {
    id: "note_kac_ward_even_subgraph_pair_fiber_bijection_archived",
    targets: ["def_even_edge_subset"],
    title: { text: "不採用経路: 偶部分グラフ対は一方へ入れる単純通過辺の選び方で数えられる" },
    body: [
      paragraph(["Pfaffian 経路で平方恒等式を閉じたため、偶部分グラフ対の選び方による直接比較は採らない。元の主張と証明を保存する。"]),
      paragraph(["元の主張:"]),
                      paragraph([
                        math(String.raw`L\ge1`), " とし、互いに素な ", math(String.raw`D,E\subseteq E_L`),
                        " が ", math(String.raw`\operatorname{Even}_L(E)`), " を満たすとする。このとき",
                      ]),
                      displayMath(String.raw`\Theta:\mathcal P_L(D,E)\longrightarrow\mathcal C_L(D,E),\qquad\Theta(A,B):=A\setminus D`),
                      paragraph(["は全単射であり、したがって"]),
                      displayMath(String.raw`|\mathcal P_L(D,E)|=|\mathcal C_L(D,E)|`),
                      paragraph(["である。二つの有限集合は ", "参照用ノート「不採用経路: 共通辺と単純通過辺を固定した偶部分グラフ対」", " で定めた。"]),
      paragraph(["元の証明:"]),
                      paragraph([
                        math(String.raw`(A,B)\in\mathcal P_L(D,E)`), " に対し ", math(String.raw`C:=A\setminus D`),
                        " と置く。", math(String.raw`A\cap B=D`), " と ", math(String.raw`A\mathbin\triangle B=E`),
                        " から ", math(String.raw`C\subseteq E`), " かつ ", math(String.raw`A=D\cup C`),
                        " であり、", math(String.raw`\operatorname{Even}_L(A)`), " だから ",
                        math(String.raw`C\in\mathcal C_L(D,E)`), " である。よって ", math(String.raw`\Theta`), " は定義できる。",
                      ]),
                      paragraph(["逆に ", math(String.raw`C\in\mathcal C_L(D,E)`), " に対し"]),
                      displayMath(String.raw`A_C:=D\cup C,\qquad B_C:=D\cup(E\setminus C)`),
                      paragraph([
                        "と置く。定義から ", math(String.raw`\operatorname{Even}_L(A_C)`), " である。互いに素な ",
                        math(String.raw`D,E`), " と ", math(String.raw`C\subseteq E`), " により ",
                        math(String.raw`B_C=A_C\mathbin\triangle E`), " である。頂点 ", math(String.raw`v\in V_L`),
                        " ごとに、対称差では共通辺の端点寄与が二度現れて法 2 で消えるので",
                      ]),
                      displayMath(String.raw`d_{B_C}(v)\bmod2=\bigl(d_{A_C}(v)+d_E(v)\bigr)\bmod2=0\quad\bigl(\because\ \blkref{def_edge_subset_incidence_count},\ \blkref{def_even_edge_subset}\bigr)`),
                      paragraph([
                        "となり ", math(String.raw`\operatorname{Even}_L(B_C)`), " である。また辺ごとの所属を ",
                        math(String.raw`D,C,E\setminus C`), " の三場合に分けると",
                      ]),
                      displayMath(String.raw`\begin{aligned}
A_C\cap B_C&=D&&\bigl(\because\ D\cap E=\varnothing,\ C\subseteq E\bigr)\\
A_C\mathbin\triangle B_C&=E&&\bigl(\because\ E=C\sqcup(E\setminus C)\bigr)
\end{aligned}`),
                      paragraph(["なので ", math(String.raw`(A_C,B_C)\in\mathcal P_L(D,E)`), " である。"]),
                      displayMath(String.raw`\begin{aligned}
\Theta(A_C,B_C)&=A_C\setminus D&&\bigl(\because\ \Theta\text{ の定義}\bigr)\\
&=(D\cup C)\setminus D&&\bigl(\because\ A_C\text{ の定義}\bigr)\\
&=C&&\bigl(\because\ D\cap C=\varnothing\bigr)
\end{aligned}`),
                      paragraph([
                        "であり、逆に ", math(String.raw`(A,B)\in\mathcal P_L(D,E)`), " から得た ",
                        math(String.raw`C=A\setminus D`), " については ", math(String.raw`A_C=A`), " かつ ",
                        math(String.raw`B_C=B`), " である。よって二つの構成は互いに逆であり、全単射と個数の等式を得る。",
                      ]),
    ],
  },
  {
    id: "note_kac_ward_signed_selection_sum_definition_archived",
    targets: ["def_signed_even_subgraph_polynomial"],
    title: { text: "不採用経路: 共通辺と単純通過辺を固定した符号付き選択和" },
    body: [
      paragraph(["Pfaffian 経路で平方恒等式を閉じたため、偶部分グラフ対の選択和による直接比較は採らない。元の定義を保存する。"]),
      paragraph(["元の定義:"]),
      paragraph([
        math(String.raw`L\ge1`), "、", math(String.raw`(a,b)\in\mathcal S`),
        "（", ref("def_spin_structures"), "）とし、互いに素な辺集合 ",
        math(String.raw`D,E\subseteq E_L`), " が ",
        math(String.raw`\operatorname{Even}_L(E)`), " を満たすとする。符号付き選択和を",
      ]),
      displayMath(String.raw`\mathcal U^{a,b}_L(D,E):=
\sum_{C\in\mathcal C_L(D,E)}
(-1)^{\begin{aligned}
&(1+a)\varepsilon_{L,\mathrm h}(D\cup C)+(1+b)\varepsilon_{L,\mathrm v}(D\cup C)
+\varepsilon_{L,\mathrm h}(D\cup C)\varepsilon_{L,\mathrm v}(D\cup C)\\
&+(1+a)\varepsilon_{L,\mathrm h}(D\cup(E\setminus C))+(1+b)\varepsilon_{L,\mathrm v}(D\cup(E\setminus C))\\
&+\varepsilon_{L,\mathrm h}(D\cup(E\setminus C))\varepsilon_{L,\mathrm v}(D\cup(E\setminus C))
\end{aligned}}\ \in\ \mathbb Z`),
      paragraph([
        "で定める。選択集合 ", math(String.raw`\mathcal C_L(D,E)`), " は ",
        "参照用ノート「不採用経路: 共通辺と単純通過辺を固定した偶部分グラフ対」", "、巻き付き偶奇は ",
        ref("def_torus_winding_parities"), " で定めた。",
        math(String.raw`C\in\mathcal C_L(D,E)`), " なら ",
        math(String.raw`D\cup C`), " は偶部分グラフであり、",
        "参照用ノート「不採用経路: 偶部分グラフ対は一方へ入れる単純通過辺の選び方で数えられる」", " の逆写像により ",
        math(String.raw`D\cup(E\setminus C)`), " も偶部分グラフである。したがって二つの巻き付き偶奇は定まり、各被加数は ",
        math(String.raw`\{-1,1\}\subset\mathbb Z`), " に属する。有限和なので値は ",
        math(String.raw`\mathbb Z`), " に属し、実数体も複素数体も現れない。",
      ]),
    ],
  },
  {
    id: "note_kac_ward_moved_edge_support_set_archived",
    targets: ["def_kac_ward_determinants"],
    title: { text: "不採用経路: 動く辺の台の辺集合" },
    body: [
      paragraph(["Pfaffian 経路で平方恒等式を閉じたため、置換の台を用いる直接比較は採らない。元の定義を保存する。"]),
      paragraph(["元の定義:"]),
      paragraph([
        math(String.raw`L\ge1`), " とし、",
        math(String.raw`\varphi\in\operatorname{Perm}(\vec E_L)`),
        " を取る。動く辺の台の辺集合を",
      ]),
      displayMath(String.raw`E_{\mathrm{supp}}(\varphi):=
\bigl\{\,e\in E_L\ \bigm|\ (e,0)\in M(\varphi)\ \text{または}\ (e,1)\in M(\varphi)\,\bigr\}
\ \subseteq\ E_L`),
      paragraph([
        "で定める。動く辺の集合 ", math(String.raw`M(\varphi)`), " は ",
        "参照用ノート「不採用経路: 動く辺の軌道族による分割」の置換が動かす向き付き辺の集合", "、向き付き辺が台の辺と向きの対 ",
        math(String.raw`(e,d)`), " であることは ", ref("def_oriented_edges"),
        " で定めた。有限集合 ", math(String.raw`E_L`),
        " の部分集合である。有限個の向き付き辺を比較すれば所属を判定できる。",
        "実数体も複素数体も現れない。",
      ]),
    ],
  },
  {
    id: "note_kac_ward_nonbacktracking_permutation_phase_contribution_archived",
    targets: ["def_kac_ward_determinants"],
    title: { text: "不採用経路: 非後退置換一つの位相寄与" },
    body: [
      paragraph(["Pfaffian 経路で平方恒等式を閉じたため、置換の位相寄与による直接比較は採らない。元の定義を保存する。"]),
      paragraph(["元の定義:"]),
      paragraph([
        math(String.raw`(a,b)\in\mathcal S`), " と ",
        math(String.raw`\varphi\in\operatorname{Perm}_{\mathrm{nb}}(\vec E_L)`), " に対し、",
      ]),
      displayMath(String.raw`\mathcal W^{a,b}_L(\varphi):=
\prod_{C\in\mathcal C(\varphi)}
\left(-\prod_{\vec g\in C}M^{a,b}_{\vec g,\varphi(\vec g)}\right)
\in\overline{\mathbb Q}`),
      paragraph([
        "と定める。軌道族は ", "参照用ノート「不採用経路: 動く辺の軌道族による分割」の動く辺の相異なる軌道の族", "、遷移成分は ",
        ref("def_kac_ward_transition_matrices"), " である。有限積だけで定まり、",
        "参照用ノート「不採用経路: ファイバーの位相付き寄与」", " の各加数として繰り返し引く。実数体も複素数体も現れない。",
      ]),
    ],
  },
  {
    id: "note_kac_ward_phase_reversing_contact_pair_archived",
    targets: ["def_kac_ward_determinants"],
    title: { text: "不採用経路: 位相反転接触対" },
    body: [
      paragraph(["Pfaffian 経路で平方恒等式を閉じたため、置換の接触平滑化による直接比較は採らない。元の定義を保存する。"]),
      paragraph(["元の定義:"]),
      paragraph([
        math(String.raw`\varphi\in\operatorname{Perm}_{\mathrm{nb}}(\vec E_L)`), " の切り替え可能な接触対 ",
        math(String.raw`\{\vec e,\vec f\}`), "（", "参照用ノート「不採用経路: 切り替え可能な接触の平滑化」",
        "）が位相反転接触対であるとは、整数の等式",
      ]),
      displayMath(String.raw`\tau\bigl(\vec e,\varphi(\vec e)\bigr)
    +\tau\bigl(\vec f,\varphi(\vec f)\bigr)
    =\tau\bigl(\vec e,\varphi(\vec f)\bigr)
    +\tau\bigl(\vec f,\varphi(\vec e)\bigr)`),
      paragraph([
        "が成り立つことと定める。一歩の回転数は ", ref("def_step_turning"), " である。",
        "二辺を交換しても両辺が同時に入れ替わるので、二元部分集合の元の並べ方に依らない。",
      ]),
    ],
  },
  {
    id: "note_kac_ward_determinant_permutation_term_archived",
    targets: ["def_kac_ward_polynomial_matrices"],
    title: { text: "不採用経路: Kac--Ward 行列式の置換項" },
    body: [
      paragraph(["Pfaffian 経路で平方恒等式を閉じたため、置換項の直接比較は採らない。元の定義を保存する。"]),
      paragraph(["元の定義:"]),
      paragraph([
        math(String.raw`(a,b)\in\mathcal S`), " と ",
        math(String.raw`\varphi\in\operatorname{Perm}(\vec E_L)`), " に対し、",
        ref("def_qbar_polynomial_determinant"), " の対応する項を",
      ]),
      displayMath(String.raw`T^{a,b}_{\varphi}(x):=
\widehat{\operatorname{sgn}(\varphi)}
\prod_{\vec e\in\vec E_L}K^{a,b}_{\vec e,\varphi(\vec e)}(x)
\in\overline{\mathbb Q}[x]`),
      paragraph([
        "と定める。行列は ", ref("def_kac_ward_polynomial_matrices"),
        "、符号の定数多項式は ", ref("def_qbar_constant_embedding"), " で定めた。",
      ]),
    ],
  },
  {
    id: "note_kac_ward_contact_smoothing_phase_reversal_iff_archived",
    targets: ["def_kac_ward_determinants"],
    title: { text: "不採用経路: 接触平滑化の位相符号反転条件" },
    body: [
      paragraph(["Pfaffian 経路で平方恒等式を閉じたため、置換の接触平滑化による直接比較は採らない。元の主張と証明を保存する。"]),
      paragraph(["元の主張:"]),

                      paragraph([
                        math(String.raw`(a,b)\in\mathcal S`), "、",
                        math(String.raw`\varphi\in\operatorname{Perm}_{\mathrm{nb}}(\vec E_L)`), " と、その切り替え可能な接触対 ",
                        math(String.raw`\{\vec e,\vec f\}`), " を取り、",
                        math(String.raw`\psi:=\operatorname{Sm}_{\vec e,\vec f}(\varphi)`),
                        "（", "参照用ノート「不採用経路: 切り替え可能な接触の平滑化」", "）と置く。このとき",
                      ]),
                      displayMath(String.raw`\mathcal W^{a,b}_L(\psi)=-\mathcal W^{a,b}_L(\varphi)`),
                      paragraph([
                        "が成り立つことと、", math(String.raw`\{\vec e,\vec f\}`), " が位相反転接触対（",
                        "参照用ノート「不採用経路: 位相反転接触対」）であることは同値である。",
                        "この条件はスピン構造に依らない。したがって、切り替え可能性だけから符号反転を結論してはならない。",
                      ]),
      paragraph(["元の証明:"]),

                      paragraph([
                        math(String.raw`m:=\lvert M(\varphi)\rvert=\lvert M(\psi)\rvert\in\mathbb N`),
                        " と置く（", "参照用ノート「不採用経路: 切り替え可能な接触の平滑化」", "）。",
                        math(String.raw`t_{\vec e,\vec f}`), " を二辺だけの互換とすると、平滑化の定義から ",
                        math(String.raw`\psi=\varphi\circ t_{\vec e,\vec f}`), " である。ゆえに",
                      ]),
                      displayMath(String.raw`\begin{aligned}
\operatorname{sgn}(\psi)
&=\operatorname{sgn}(\varphi)\operatorname{sgn}(t_{\vec e,\vec f})
&&\bigl(\because\ \blkref{claim_permutation_sign_mul}\bigr)\\
&=-\operatorname{sgn}(\varphi)
&&\bigl(\because\ \blkref{claim_transposition_sign_on_finite_ordered_set}\bigr)
\end{aligned}`),
                      paragraph([
                        "である。さらに ", "参照用ノート「不採用経路: 置換符号の動く軌道ごとの分解」",
                        " と有限積の並べ替えから、任意の非後退置換 ", math(String.raw`\eta`), " について",
                      ]),
                      displayMath(String.raw`\begin{aligned}
\mathcal W^{a,b}_L(\eta)
&=(-1)^{\lvert M(\eta)\rvert}\operatorname{sgn}(\eta)
\prod_{\vec g\in M(\eta)}M^{a,b}_{\vec g,\eta(\vec g)}
&&\bigl(\because\ \text{参照用ノート「不採用経路: 非後退置換一つの位相寄与」}\text{ と }\text{参照用ノート「置換符号の動く軌道ごとの分解」}\text{、有限積の並べ替え}\bigr)
\end{aligned}`),
                      paragraph([
                        "となる。平滑化で変わる二因子だけを取り出す。整数",
                      ]),
                      displayMath(String.raw`t_{\mathrm{diff}}:=
\tau(\vec e,\varphi(\vec e))+\tau(\vec f,\varphi(\vec f))
-\tau(\vec e,\varphi(\vec f))-\tau(\vec f,\varphi(\vec e))`),
                      paragraph(["と置くと、"]),
                      displayMath(String.raw`\begin{aligned}
M^{a,b}_{\vec e,\psi(\vec e)}M^{a,b}_{\vec f,\psi(\vec f)}
&=M^{a,b}_{\vec e,\varphi(\vec e)}M^{a,b}_{\vec f,\varphi(\vec f)}\,\zeta_8^{-t_{\mathrm{diff}}}
&&\bigl(\because\ \blkref{def_kac_ward_transition_matrices}\text{、ねじれ符号の二因子の交換、代数的数の指数法則}\bigr)
\end{aligned}`),
                      paragraph([
                        "である。", ref("claim_reconnection_turning_difference"), " により ",
                        math(String.raw`t_{\mathrm{diff}}\in\{-4,0,4\}`), " である。", ref("def_rotation_phase"),
                        " の ", math(String.raw`\zeta_8^4=-1`), " から、",
                        math(String.raw`t_{\mathrm{diff}}=0`), " のときだけ ", math(String.raw`\zeta_8^{-t_{\mathrm{diff}}}=1`),
                        " であり、", math(String.raw`t_{\mathrm{diff}}=\pm4`), " では ",
                        math(String.raw`\zeta_8^{-t_{\mathrm{diff}}}=-1`), " である。置換符号の反転とこの二因子の変化を上の ",
                        math(String.raw`\mathcal W`), " の表示へ代入すると、",
                        math(String.raw`t_{\mathrm{diff}}=0`), " のときだけ位相寄与の符号が反転する。これは ",
                        "参照用ノート「不採用経路: 位相反転接触対」の等式そのものである。全過程は整数と代数的数の有限演算だけで閉じる。",
                      ]),
    ],
  },
  {
    id: "note_kac_ward_phase_reversing_standard_subset_archived",
    targets: ["def_kac_ward_determinants"],
    title: { text: "不採用経路: 標準対が位相反転する置換の集合" },
    body: [
      paragraph(["Pfaffian 経路で平方恒等式を閉じたため、標準対平滑化の位相反転部分集合は採らない。元の定義を保存する。"]),
      paragraph(["元の定義:"]),
      paragraph(["集合 ", math(String.raw`\mathcal B_L`), " を"]),
      displayMath(String.raw`\mathcal B_L:=\bigl\{\,\varphi\in\mathcal A_L\ \bigm|\
\operatorname{ct}_{\min}(\varphi)\text{ は }\varphi\text{ の位相反転接触対}\,\bigr\}`),
      paragraph([
        "と定める。", math(String.raw`\mathcal A_L`), " と写像 ",
        math(String.raw`S`), " は ", "参照用ノート「不採用経路: 標準接触対の平滑化」",
        "、標準接触対 ", math(String.raw`\operatorname{ct}_{\min}`), " は ",
        "参照用ノート「不採用経路: 標準接触対の平滑化」", "、位相反転接触対は ",
        "参照用ノート「不採用経路: 位相反転接触対」である。",
        "有限集合の部分集合であり、所属は一歩の回転数（", ref("def_step_turning"),
        "）の整数の等式で判定される。実数体も複素数体も現れない。",
      ]),
    ],
  },
  {
    id: "note_kac_ward_phase_reversing_standard_smoothing_involution_archived",
    targets: ["def_kac_ward_determinants"],
    title: { text: "不採用経路: 標準対平滑化は位相反転部分集合の上で符号反転対合である" },
    body: [
      paragraph(["Pfaffian 経路で平方恒等式を閉じたため、置換の接触平滑化による直接比較は採らない。元の主張と証明を保存する。"]),
      paragraph(["元の主張:"]),
                      paragraph([
                        "任意の ", math(String.raw`\varphi\in\mathcal B_L`),
                        "（参照用ノート「不採用経路: 標準対が位相反転する置換の集合」）について次が成り立つ。",
                      ]),
                      list([
                        [math(String.raw`S(\varphi)\in\mathcal B_L`), " であり、",
                          math(String.raw`S(S(\varphi))=\varphi`), " であり、",
                          math(String.raw`S(\varphi)\ne\varphi`), " である。"],
                        ["任意の添字 ", math(String.raw`(D,E)`),
                          "（", "退避したファイバーの定義", "）について、",
                          math(String.raw`\varphi\in\mathcal N_L(D,E)`), " ならば ",
                          math(String.raw`S(\varphi)\in\mathcal N_L(D,E)`), " である。"],
                        ["任意の ", math(String.raw`(a,b)\in\mathcal S`),
                          "（", ref("def_spin_structures"), "）について、",
                          math(String.raw`\mathcal W^{a,b}_L(S(\varphi))=-\mathcal W^{a,b}_L(\varphi)`),
                          "（", "参照用ノート「不採用経路: 非後退置換一つの位相寄与」", "）である。"],
                      ]),
                      paragraph([
                        "すなわち標準対平滑化 ", math(String.raw`S`), " は ",
                        math(String.raw`\mathcal B_L`),
                        " の上の、各ファイバーを保ち、位相寄与の符号を反転する、不動点の無い対合である。",
                      ]),
      paragraph(["元の証明:"]),
                      paragraph([
                        math(String.raw`\varphi\in\mathcal B_L`), " を取り、",
                        math(String.raw`\{\vec e,\vec f\}:=\operatorname{ct}_{\min}(\varphi)`), "、",
                        math(String.raw`\psi:=S(\varphi)=\operatorname{Sm}_{\vec e,\vec f}(\varphi)`),
                        " と置く。参照用ノート「不採用経路: 標準対が位相反転する置換の集合」により ",
                        math(String.raw`\varphi\in\mathcal A_L`), " であり、",
                        math(String.raw`\{\vec e,\vec f\}`), " は ", math(String.raw`\varphi`),
                        " の切り替え可能な接触対（", "参照用ノート「不採用経路: 標準接触対の平滑化」",
                        " の ", math(String.raw`\mathcal A_L`), " の定義）かつ位相反転接触対である。",
                      ]),
                      paragraph([
                        "第一の主張。", "参照用ノート「不採用経路: 標準接触対の平滑化」", " により ",
                        math(String.raw`\psi\in\mathcal A_L`), "、",
                        math(String.raw`S(S(\varphi))=\varphi`), "、",
                        math(String.raw`\psi\ne\varphi`), " である。残るは ",
                        math(String.raw`\psi\in\mathcal B_L`), "、すなわち ",
                        math(String.raw`\operatorname{ct}_{\min}(\psi)`), " が ",
                        math(String.raw`\psi`), " の位相反転接触対であることである。",
                        "参照用ノート「不採用経路: 標準接触対の平滑化」", " により ",
                        math(String.raw`\operatorname{ct}_{\min}(\psi)=\operatorname{ct}_{\min}(\varphi)=\{\vec e,\vec f\}`),
                        " である。そして",
                      ]),
                      displayMath(String.raw`\begin{aligned}
\tau\bigl(\vec e,\psi(\vec e)\bigr)+\tau\bigl(\vec f,\psi(\vec f)\bigr)
&=\tau\bigl(\vec e,\varphi(\vec f)\bigr)+\tau\bigl(\vec f,\varphi(\vec e)\bigr)
&&\bigl(\because\ \text{参照用ノート「不採用経路: 切り替え可能な接触の平滑化」}\bigr)\\
&=\tau\bigl(\vec e,\varphi(\vec e)\bigr)+\tau\bigl(\vec f,\varphi(\vec f)\bigr)
&&\bigl(\because\ \{\vec e,\vec f\}\text{ は }\varphi\text{ の位相反転接触対。参照用ノート「不採用経路: 位相反転接触対」の等式の両辺の入れ替え（整数の等式の対称性）}\bigr)\\
&=\tau\bigl(\vec e,\psi(\vec f)\bigr)+\tau\bigl(\vec f,\psi(\vec e)\bigr)
&&\bigl(\because\ \text{参照用ノート「不採用経路: 切り替え可能な接触の平滑化」}\bigr)
\end{aligned}`),
                      paragraph([
                        "なので、", math(String.raw`\{\vec e,\vec f\}=\operatorname{ct}_{\min}(\psi)`),
                        " は ", math(String.raw`\psi`), " の位相反転接触対（",
                        "参照用ノート「不採用経路: 位相反転接触対」）であり、",
                        math(String.raw`\psi\in\mathcal B_L`), " である。",
                      ]),
                      paragraph([
                        "第二の主張は、", "参照用ノート「不採用経路: 標準接触対の平滑化」",
                        " の第三の主張をそのまま適用したものである。",
                      ]),
                      paragraph([
                        "第三の主張。", math(String.raw`\{\vec e,\vec f\}`), " は ",
                        math(String.raw`\varphi`), " の切り替え可能な接触対であり、かつ位相反転接触対なので、",
                        "参照用ノート「不採用経路: 接触平滑化の位相符号反転条件」", " の同値の十分の向きにより、任意の ",
                        math(String.raw`(a,b)\in\mathcal S`), " について ",
                        math(String.raw`\mathcal W^{a,b}_L(\psi)=-\mathcal W^{a,b}_L(\varphi)`),
                        " である。全過程は有限集合の元の比較と代数的数の有限演算だけで閉じる。",
                      ]),
    ],
  },
  {
    id: "note_kac_ward_phase_contribution_sign_value_archived",
    targets: ["def_kac_ward_determinants"],
    title: { text: "不採用経路: 位相寄与は 1 か −1 である" },
    body: [
      paragraph(["Pfaffian 経路で平方恒等式を閉じたため、置換の位相寄与による直接比較は採らない。元の主張と証明を保存する。"]),
      paragraph(["元の主張:"]),
                        paragraph([
                          "任意の ", math(String.raw`(a,b)\in\mathcal S`),
                          "（", ref("def_spin_structures"), "）と ",
                          math(String.raw`\varphi\in\operatorname{Perm}_{\mathrm{nb}}(\vec E_L)`),
                          "（", "参照用ノート「不採用経路: 非後退置換の集合」", "）について、",
                        ]),
                        displayMath(String.raw`\mathcal W^{a,b}_L(\varphi)\in\{-1,1\}`),
                        paragraph([
                          "が成り立つ。位相寄与は ",
                          "参照用ノート「不採用経路: 非後退置換一つの位相寄与」",
                          " で定めた。とくに、任意の部分集合にわたる位相寄与の有限和は、",
                          "値が 1 の元の個数から値が −1 の元の個数を引いた整数に等しい。",
                        ]),
      paragraph(["元の証明:"]),
                        paragraph([
                          "各 ", math(String.raw`C\in\mathcal C(\varphi)`),
                          "（", "参照用ノート「不採用経路: 動く辺の軌道族による分割」の動く辺の相異なる軌道の族", "）は ",
                          "参照用ノート「不採用経路: 動く辺の軌道族による分割」の動く辺の軌道族による分割", " により空でないので、基点 ",
                          math(String.raw`\vec e_{\ast}^{\,\varphi}(C)\in C`), " を一つ選び、",
                          math(String.raw`\gamma^{\varphi}_C:=\gamma_{\varphi}\bigl(\vec e_{\ast}^{\,\varphi}(C)\bigr)`),
                          "（", "参照用ノート「不採用経路: 軌道列」", "）と置く。",
                          "参照用ノート「不採用経路: 動く辺の軌道族による分割」の動く辺の軌道族による分割", " により ",
                          math(String.raw`C\subseteq M(\varphi)`), " なので ",
                          "参照用ノート「不採用経路: 動く辺の軌道族による分割」の置換が動かす向き付き辺の集合", " により ",
                          math(String.raw`\varphi\bigl(\vec e_{\ast}^{\,\varphi}(C)\bigr)\ne\vec e_{\ast}^{\,\varphi}(C)`),
                          " であり、", "参照用ノート「不採用経路: 動く軌道の遷移成分積の位相とねじれへの分解」",
                          " の仮定を満たす。また ", "参照用ノート「不採用経路: 動く辺の軌道列の閉路性」",
                          " により ", math(String.raw`\gamma^{\varphi}_C`),
                          " は閉じた非後退辺列なので、回転数 ",
                          math(String.raw`\operatorname{rot}(\gamma^{\varphi}_C)\in\mathbb Z`),
                          "（", ref("def_closed_walk_rotation_number"), "）が定まり ",
                          math(String.raw`t_{\circ}(\gamma^{\varphi}_C)=4\operatorname{rot}(\gamma^{\varphi}_C)`),
                          " である。求めたい位相寄与から始める。",
                        ]),
                        displayMath(String.raw`\begin{aligned}
\mathcal W^{a,b}_L(\varphi)
&=\prod_{C\in\mathcal C(\varphi)}
\left(-\prod_{\vec e\in C}M^{a,b}_{\vec e,\varphi(\vec e)}\right)
&&\bigl(\because\ \text{参照用ノート「不採用経路: 非後退置換一つの位相寄与」}\bigr)\\
&=\prod_{C\in\mathcal C(\varphi)}
\left(-(-1)^{a\,h(\gamma^{\varphi}_C)+b\,v(\gamma^{\varphi}_C)}\,
\zeta_8^{\,t_{\circ}(\gamma^{\varphi}_C)}\right)
&&\bigl(\because\ \text{参照用ノート「不採用経路: 動く軌道の遷移成分積の位相とねじれへの分解」}\text{ を各軌道へ基点 }\vec e_{\ast}^{\,\varphi}(C)\text{ で適用}\bigr)\\
&=\prod_{C\in\mathcal C(\varphi)}
\left(-(-1)^{a\,h(\gamma^{\varphi}_C)+b\,v(\gamma^{\varphi}_C)}\,
\bigl(\zeta_8^{4}\bigr)^{\operatorname{rot}(\gamma^{\varphi}_C)}\right)
&&\bigl(\because\ \blkref{def_closed_walk_rotation_number}\text{ と }\overline{\mathbb Q}^{\times}\text{ の整数指数の積の法則}\bigr)\\
&=\prod_{C\in\mathcal C(\varphi)}
\left(-(-1)^{a\,h(\gamma^{\varphi}_C)+b\,v(\gamma^{\varphi}_C)}\,
(-1)^{\operatorname{rot}(\gamma^{\varphi}_C)}\right)
&&\bigl(\because\ \zeta_8^4=-1\text{。}\blkref{def_rotation_phase}\bigr)
\end{aligned}`),
                        paragraph([
                          "最終行の各因子は ", math(String.raw`\{-1,1\}`),
                          " の元の三つの積なので ", math(String.raw`\{-1,1\}`),
                          " に属する（", math(String.raw`\{-1,1\}`),
                          " は積で閉じる）。有限積も同じ理由で ", math(String.raw`\{-1,1\}`),
                          " に属する（軌道族が空なら空積は 1 である）。ゆえに",
                        ]),
                        displayMath(String.raw`\mathcal W^{a,b}_L(\varphi)\in\{-1,1\}
\qquad\bigl(\because\ \{-1,1\}\text{ の積の閉性と上の式鎖}\bigr)`),
                        paragraph([
                          "を得る。「とくに」の部分は、部分集合を値が 1 の元と −1 の元へ非交和分割し、",
                          "有限和を定数和の差として数えれば従う。全過程は有限集合上の有限積と代数的数の整数冪だけで閉じ、",
                          "実数体も複素数体も現れない。",
                        ]),
    ],
  },
  {
    id: "note_kac_ward_unswitchable_standard_pair_subset_archived",
    targets: ["def_kac_ward_determinants"],
    title: { text: "不採用経路: 標準対が切り替え不能な置換の集合" },
    body: [
      paragraph(["Pfaffian 経路で平方恒等式を閉じたため、標準接触対の切り替え可能性による直接比較は採らない。元の定義を保存する。"]),
      paragraph(["元の定義:"]),
      paragraph(["有限集合 ", math(String.raw`\mathcal R_L`), " を"]),
      displayMath(String.raw`\mathcal R_L:=\bigl\{\,\varphi\in\operatorname{Perm}_{\mathrm{nb}}(\vec E_L)\ \bigm|\
N_{\mathrm{ct}}(\varphi)\ge1,\ \varphi\notin\mathcal A_L\,\bigr\}`),
      paragraph([
        "と定める。非後退置換の集合は ", "参照用ノート「不採用経路: 非後退置換の集合」",
        "、接触対の個数は ", "参照用ノート「不採用経路: 置換の接触対の個数」",
        "、", math(String.raw`\mathcal A_L`), " は ",
        "参照用ノート「不採用経路: 標準接触対の平滑化」",
        " で定めた。すなわち ", math(String.raw`\mathcal R_L`),
        " は、接触対を持つが標準接触対（", "参照用ノート「不採用経路: 標準接触対の平滑化」",
        "）が切り替え可能でない置換の全体である。所属は有限集合の元の比較で判定でき、実数体も複素数体も現れない。",
      ]),
    ],
  },
  {
    id: "note_kac_ward_permutation_path_reversal_archived",
    targets: ["def_kac_ward_determinants"],
    title: { text: "不採用経路: 置換の経路反転" },
    body: [
      paragraph(["Pfaffian 経路で平方恒等式を閉じたため、置換の経路反転による直接比較は採らない。元の定義を保存する。"]),
      paragraph(["元の定義:"]),
      paragraph([
        math(String.raw`\varphi\in\operatorname{Perm}(\vec E_L)`),
        "（", ref("def_row_permutation"), " を有限集合 ",
        math(String.raw`\vec E_L`), " に適用したもの）に対し、経路反転を",
      ]),
      displayMath(String.raw`\mathcal T(\varphi):=\iota\circ\varphi^{-1}\circ\iota`),
      paragraph([
        "で定める。", ref("def_row_permutation"), " により ",
        math(String.raw`\varphi`), " は全単射なので逆写像 ",
        math(String.raw`\varphi^{-1}`), " を持ち、それも全単射である。反転写像 ",
        math(String.raw`\iota`), "（", ref("def_edge_reversal"), "）は ",
        ref("claim_reversal_is_involution"),
        " により自分自身を逆写像に持つので全単射である。全単射の合成は全単射なので ",
        math(String.raw`\mathcal T(\varphi)\in\operatorname{Perm}(\vec E_L)`),
        " であり、経路反転は ",
        math(String.raw`\operatorname{Perm}(\vec E_L)`),
        " から自分自身への写像として定まる。全過程は有限集合の写像の合成だけで閉じ、",
        "実数体も複素数体も現れない。",
      ]),
    ],
  },
  {
    id: "note_kac_ward_contact_free_permutation_phase_product_archived",
    targets: ["def_oriented_edge_endpoints"],
    title: { text: "不採用経路: 接触の無い置換の位相積" },
    body: [
      paragraph(["Pfaffian 経路で平方恒等式を閉じたため、置換軌道の位相積による比較は採らない。元の主張と証明を保存する。"]),
      paragraph(["元の主張:"]),
                      paragraph([
                        math(String.raw`(a,b)\in\mathcal S`), "（", ref("def_spin_structures"), "）とし、",
                        math(String.raw`\varphi\in\operatorname{Perm}_{\mathrm{nb}}(\vec E_L)`),
                        "（", "参照用ノート「不採用経路: 非後退置換の集合」", "）は ",
                        math(String.raw`N_{\mathrm{ct}}(\varphi)=0`),
                        "（", "参照用ノート「不採用経路: 置換の接触対の個数」", "）を満たすとする。各 ",
                        math(String.raw`C\in\mathcal C(\varphi)`), "（", "参照用ノート「不採用経路: 動く辺の軌道族による分割」の動く辺の相異なる軌道の族",
                        "）について ", math(String.raw`\vec e_{\ast}^{\,\varphi}(C)\in C`),
                        " を一つ選び（各 ", math(String.raw`C`), " は ", "参照用ノート「不採用経路: 動く辺の軌道族による分割」の動く辺の軌道族による分割",
                        " により空でない）、",
                        math(String.raw`\gamma^{\varphi}_C:=\gamma_{\varphi}\bigl(\vec e_{\ast}^{\,\varphi}(C)\bigr)`),
                        "（", "参照用ノート「不採用経路: 軌道列」", "）と置く。このとき ",
                        math(String.raw`\overline{\mathbb Q}`), " の等式",
                      ]),
                      displayMath(String.raw`\prod_{C\in\mathcal C(\varphi)}
\left(-\prod_{\vec e\in C}M^{a,b}_{\vec e,\varphi(\vec e)}\right)
=\prod_{C\in\mathcal C(\varphi)}
\chi_{a,b}\bigl(h(\gamma^{\varphi}_C),v(\gamma^{\varphi}_C)\bigr)`),
                      paragraph([
                        "が成り立つ。遷移行列の成分は ", ref("def_kac_ward_transition_matrices"),
                        "、切断線偶奇は ", ref("def_edge_sequence_seam_parities"),
                        "、巻き付き二次符号は ", ref("def_torus_quadratic_sign"),
                        " で定めた。符号は部分集合の鎖 ",
                        math(String.raw`\mathbb Z\subset\mathbb Q\subset\overline{\mathbb Q}`),
                        " により代数的数として掛ける。左辺は基点の選択を含まないので、この等式により右辺の値も写像の族 ",
                        math(String.raw`\vec e_{\ast}^{\,\varphi}`),
                        " の選び方に依らない。実数体も複素数体も現れない。",
                      ]),
      paragraph(["元の証明:"]),
                      paragraph([
                        "まず、任意の ", math(String.raw`C\in\mathcal C(\varphi)`), " について ",
                        math(String.raw`n_{\mathrm{ct}}(\gamma^{\varphi}_C)=0`),
                        "（", ref("def_contact_pair_count"), "）を示す。",
                        math(String.raw`\vec e_0:=\vec e_{\ast}^{\,\varphi}(C)`), "、",
                        math(String.raw`r:=r_{\varphi}(\vec e_0)`),
                        "（", "元の定義「最小回帰時刻」", "）と置き、",
                        math(String.raw`\gamma^{\varphi}_C`), " の第 ", math(String.raw`k`), " 項を ",
                        math(String.raw`\vec\gamma_k:=\varphi^{\circ(k-1)}(\vec e_0)`),
                        "（", math(String.raw`1\le k\le r`), "、", "参照用ノート「不採用経路: 軌道列」",
                        "）と書く。", "参照用ノート「不採用経路: 動く辺の軌道列の閉路性」", " により ",
                        math(String.raw`\gamma^{\varphi}_C`), " は閉じた非後退辺列であり、その ",
                        math(String.raw`r`), " 個の項は相異なる。", "参照用ノート「不採用経路: 置換の軌道集合」",
                        " により各項 ", math(String.raw`\vec\gamma_k`), " は ", math(String.raw`C`),
                        " の元であり、", "参照用ノート「不採用経路: 動く辺の軌道族による分割」の動く辺の軌道族による分割", " により ",
                        math(String.raw`C\subseteq M(\varphi)`), " なので、各項は ",
                        math(String.raw`M(\varphi)`), " の元である。",
                      ]),
                      paragraph([
                        "添字 ", math(String.raw`j,k\in\{1,\ldots,r\}`), " が ",
                        math(String.raw`j<k`), " かつ ",
                        math(String.raw`\operatorname{tgt}(\vec\gamma_j)=\operatorname{tgt}(\vec\gamma_k)`),
                        " を満たすと仮定して矛盾を導く。前段により ",
                        math(String.raw`\vec\gamma_j`), " と ", math(String.raw`\vec\gamma_k`),
                        " は相異なる ", math(String.raw`M(\varphi)`),
                        " の元なので、二元部分集合 ",
                        math(String.raw`\{\vec\gamma_j,\vec\gamma_k\}`), " は ",
                        "参照用ノート「不採用経路: 置換の接触対の個数」",
                        " の右辺の集合の元であり、その個数について ",
                        math(String.raw`N_{\mathrm{ct}}(\varphi)\ge1`),
                        " が従う。これは仮定 ", math(String.raw`N_{\mathrm{ct}}(\varphi)=0`),
                        " に反する。よってそのような添字対は存在せず、",
                        ref("def_contact_pair_count"), " の添字対の集合は空なので ",
                        math(String.raw`n_{\mathrm{ct}}(\gamma^{\varphi}_C)=0`), " である。",
                      ]),
                      paragraph([
                        "次に位相積を計算する。各 ", math(String.raw`C\in\mathcal C(\varphi)`),
                        " について、", math(String.raw`\vec e_0\in C\subseteq M(\varphi)`), " なので ",
                        "参照用ノート「不採用経路: 動く辺の軌道族による分割」の置換が動かす向き付き辺の集合", " により ",
                        math(String.raw`\varphi(\vec e_0)\ne\vec e_0`), " であり、",
                        math(String.raw`\varphi\in\operatorname{Perm}_{\mathrm{nb}}(\vec E_L)`),
                        " なので ", "参照用ノート「不採用経路: 動く軌道の遷移成分積の位相とねじれへの分解」",
                        " の仮定を満たす。求めたい左辺から始める。",
                      ]),
                      displayMath(String.raw`\begin{aligned}
\prod_{C\in\mathcal C(\varphi)}
\left(-\prod_{\vec e\in C}M^{a,b}_{\vec e,\varphi(\vec e)}\right)
&=\prod_{C\in\mathcal C(\varphi)}
\left(-(-1)^{a\,h(\gamma^{\varphi}_C)+b\,v(\gamma^{\varphi}_C)}\,\zeta_8^{\,t_{\circ}(\gamma^{\varphi}_C)}\right)
&&\bigl(\because\ \text{参照用ノート「不採用経路: 動く軌道の遷移成分積の位相とねじれへの分解」}\text{ を各軌道へ基点 }\vec e_{\ast}^{\,\varphi}(C)\text{ で適用}\bigr)\\
&=\prod_{C\in\mathcal C(\varphi)}
\chi_{a,b}\bigl(h(\gamma^{\varphi}_C),v(\gamma^{\varphi}_C)\bigr)
&&\bigl(\because\ n_{\mathrm{ct}}(\gamma^{\varphi}_C)=0\text{ と }\blkref{claim_vertex_simple_orbit_quadratic_sign}\bigr)
\end{aligned}`),
                      paragraph([
                        "全ての積は有限集合の上の有限積であり ",
                        math(String.raw`\overline{\mathbb Q}`),
                        " の中で閉じる。実数体も複素数体も現れない。",
                      ]),
    ],
  },
  {
    id: "note_kac_ward_contact_free_fiber_phase_signed_count_archived",
    targets: ["def_oriented_edge_endpoints"],
    title: { text: "不採用経路: 接触の無い部分の位相和の符号付き数え上げ" },
    body: [
      paragraph(["Pfaffian 経路で平方恒等式を閉じたため、置換のファイバー位相和による比較は採らない。元の主張と証明を保存する。"]),
      paragraph(["元の主張:"]),
                      paragraph([
                        math(String.raw`L\ge1`), "、", math(String.raw`(a,b)\in\mathcal S`),
                        "（", ref("def_spin_structures"), "）とし、辺集合 ",
                        math(String.raw`D,E\subseteq E_L`), " は ",
                        math(String.raw`D\cap E=\varnothing`), " かつ ",
                        math(String.raw`\operatorname{Even}_L(E)`),
                        "（", ref("def_even_edge_subset"), "）を満たすとする。有限集合",
                      ]),
                      displayMath(String.raw`\begin{aligned}
\mathcal N^{0,+}_L(D,E;a,b)
&:=\bigl\{\,\varphi\in\mathcal N_L(D,E)\ \bigm|\
N_{\mathrm{ct}}(\varphi)=0,\ \mathcal W^{a,b}_L(\varphi)=1\,\bigr\},\\
\mathcal N^{0,-}_L(D,E;a,b)
&:=\bigl\{\,\varphi\in\mathcal N_L(D,E)\ \bigm|\
N_{\mathrm{ct}}(\varphi)=0,\ \mathcal W^{a,b}_L(\varphi)=-1\,\bigr\}
\end{aligned}`),
                      paragraph([
                        "を定めると、", math(String.raw`\overline{\mathbb Q}`), " の等式",
                      ]),
                      displayMath(String.raw`\sum_{\substack{\varphi\in\mathcal N_L(D,E)\\N_{\mathrm{ct}}(\varphi)=0}}
\mathcal W^{a,b}_L(\varphi)
=\bigl\lvert\mathcal N^{0,+}_L(D,E;a,b)\bigr\rvert
-\bigl\lvert\mathcal N^{0,-}_L(D,E;a,b)\bigr\rvert
\in\mathbb Z`),
                      paragraph([
                        "が成り立つ。ファイバーは ", "退避したファイバーの定義",
                        "、接触対の個数は ", "参照用ノート「不採用経路: 置換の接触対の個数」",
                        "、位相寄与は ", "参照用ノート「不採用経路: 非後退置換一つの位相寄与」",
                        " で定めた。右辺は二つの有限集合の元の個数の差なので整数であり、実数体も複素数体も現れない。",
                      ]),
      paragraph(["元の証明:"]),
                      paragraph([
                        math(String.raw`\varphi\in\mathcal N_L(D,E)`), " が ",
                        math(String.raw`N_{\mathrm{ct}}(\varphi)=0`), " を満たすとする。",
                        "参照用ノート「不採用経路: 接触の無い置換の位相積」により、各軌道の二次符号の積として",
                      ]),
                      displayMath(String.raw`\mathcal W^{a,b}_L(\varphi)
=\prod_{C\in\mathcal C(\varphi)}
\chi_{a,b}\bigl(h(\gamma^{\varphi}_C),v(\gamma^{\varphi}_C)\bigr)
\in\{-1,1\}
\qquad\bigl(\because\ \text{退避した「接触の無い置換の位相積」の主張と }\{-1,1\}\text{ の積の閉性}\bigr)`),
                      paragraph([
                        "したがって接触の無い部分は ",
                        math(String.raw`\mathcal N^{0,+}_L(D,E;a,b)`), " と ",
                        math(String.raw`\mathcal N^{0,-}_L(D,E;a,b)`),
                        " の互いに素な合併である。この非交和で有限和を分けると",
                      ]),
                      displayMath(String.raw`\begin{aligned}
\sum_{\substack{\varphi\in\mathcal N_L(D,E)\\N_{\mathrm{ct}}(\varphi)=0}}
\mathcal W^{a,b}_L(\varphi)
&=\sum_{\varphi\in\mathcal N^{0,+}_L(D,E;a,b)}1
+\sum_{\varphi\in\mathcal N^{0,-}_L(D,E;a,b)}(-1)
&&\bigl(\because\ \text{上の非交和と二集合の定義}\bigr)\\
&=\bigl\lvert\mathcal N^{0,+}_L(D,E;a,b)\bigr\rvert
-\bigl\lvert\mathcal N^{0,-}_L(D,E;a,b)\bigr\rvert
&&\bigl(\because\ \text{有限集合上の定数和と }\mathbb Z\text{ の四則}\bigr)
\end{aligned}`),
                      paragraph([
                        "を得る。全過程は有限集合の分割、二次符号の有限積、整数の有限和だけで閉じる。",
                      ]),
    ],
  },
  {
    id: "note_kac_ward_residual_fiber_phase_signed_count_archived",
    targets: ["def_kac_ward_determinants"],
    title: { text: "不採用経路: 残余の位相和の符号付き数え上げ" },
    body: [
      paragraph(["Pfaffian 経路で平方恒等式を閉じたため、残余ファイバーの位相和による比較は採らない。元の主張と証明を保存する。"]),
      paragraph(["元の主張:"]),
                      paragraph([
                        math(String.raw`L\ge1`), "、", math(String.raw`(a,b)\in\mathcal S`),
                        "（", ref("def_spin_structures"), "）とし、辺集合 ",
                        math(String.raw`D,E\subseteq E_L`), " は ",
                        math(String.raw`D\cap E=\varnothing`), " かつ ",
                        math(String.raw`\operatorname{Even}_L(E)`),
                        "（", ref("def_even_edge_subset"), "）を満たすとする。有限集合",
                      ]),
                      displayMath(String.raw`\begin{aligned}
\mathcal N^{\mathcal R,+}_L(D,E;a,b)
&:=\bigl\{\,\varphi\in\mathcal N_L(D,E)\cap\mathcal R_L\ \bigm|\
\mathcal W^{a,b}_L(\varphi)=1\,\bigr\},\\
\mathcal N^{\mathcal R,-}_L(D,E;a,b)
&:=\bigl\{\,\varphi\in\mathcal N_L(D,E)\cap\mathcal R_L\ \bigm|\
\mathcal W^{a,b}_L(\varphi)=-1\,\bigr\}
\end{aligned}`),
                      paragraph([
                        "を定めると、", math(String.raw`\overline{\mathbb Q}`), " の等式",
                      ]),
                      displayMath(String.raw`\sum_{\varphi\in\mathcal N_L(D,E)\cap\mathcal R_L}
\mathcal W^{a,b}_L(\varphi)
=\bigl\lvert\mathcal N^{\mathcal R,+}_L(D,E;a,b)\bigr\rvert
-\bigl\lvert\mathcal N^{\mathcal R,-}_L(D,E;a,b)\bigr\rvert
\in\mathbb Z`),
                      paragraph([
                        "が成り立つ。ファイバーは ", "退避したファイバーの定義",
                        "、標準対が切り替え不能な置換の集合 ", math(String.raw`\mathcal R_L`), " は ",
                        "参照用ノート「不採用経路: 標準対が切り替え不能な置換の集合」",
                        "、位相寄与は ", "参照用ノート「不採用経路: 非後退置換一つの位相寄与」",
                        " で定めた。元の主張の右辺は二つの有限集合の元の個数の差なので整数であり、実数体も複素数体も現れない。",
                      ]),
      paragraph(["元の証明:"]),
                      paragraph([
                        "任意の ", math(String.raw`\varphi\in\mathcal N_L(D,E)\cap\mathcal R_L`),
                        " について、", "参照用ノート「不採用経路: 位相寄与は 1 か −1 である」", " により ",
                        math(String.raw`\mathcal W^{a,b}_L(\varphi)\in\{-1,1\}`),
                        " である。したがって ",
                        math(String.raw`\mathcal N_L(D,E)\cap\mathcal R_L`), " は ",
                        math(String.raw`\mathcal N^{\mathcal R,+}_L(D,E;a,b)`), " と ",
                        math(String.raw`\mathcal N^{\mathcal R,-}_L(D,E;a,b)`),
                        " の互いに素な合併である。元の証明では、この非交和で有限和を分けると",
                      ]),
                      displayMath(String.raw`\begin{aligned}
\sum_{\varphi\in\mathcal N_L(D,E)\cap\mathcal R_L}
\mathcal W^{a,b}_L(\varphi)
&=\sum_{\varphi\in\mathcal N^{\mathcal R,+}_L(D,E;a,b)}1
+\sum_{\varphi\in\mathcal N^{\mathcal R,-}_L(D,E;a,b)}(-1)
&&\bigl(\because\ \text{上の非交和と二集合の定義}\bigr)\\
&=\bigl\lvert\mathcal N^{\mathcal R,+}_L(D,E;a,b)\bigr\rvert
-\bigl\lvert\mathcal N^{\mathcal R,-}_L(D,E;a,b)\bigr\rvert
&&\bigl(\because\ \text{有限集合上の定数和と }\mathbb Z\text{ の四則}\bigr)\\
&\in\mathbb Z
&&\bigl(\because\ \text{有限集合の元の個数の差は整数}\bigr)
\end{aligned}`),
                      paragraph([
                        "を得る。全過程は有限集合の分割と整数の有限和だけで閉じる。",
                      ]),
    ],
  },
  {
    id: "note_kac_ward_non_phase_reversing_standard_smoothing_archived",
    targets: ["def_kac_ward_determinants"],
    title: { text: "不採用経路: 標準対平滑化の非位相反転部分集合への制限" },
    body: [
      paragraph(["Pfaffian 経路で平方恒等式を閉じたため、置換のファイバー位相和による比較は採らない。元の定義・主張・証明を保存する。"]),
      paragraph(["元の定義:"]),
                          paragraph([
                            math(String.raw`\delta\in\{-4,4\}`), " に対して、有限集合 ",
                            math(String.raw`\mathcal A_L^{(\delta)}`), " を",
                          ]),
                          displayMath(String.raw`\mathcal A_L^{(\delta)}:=\left\{\,\varphi\in\mathcal A_L\ \middle|\
\begin{aligned}
&\tau\bigl(\vec e,\varphi(\vec e)\bigr)+\tau\bigl(\vec f,\varphi(\vec f)\bigr)\\
&\quad-\tau\bigl(\vec e,\varphi(\vec f)\bigr)-\tau\bigl(\vec f,\varphi(\vec e)\bigr)=\delta,\\
&\{\vec e,\vec f\}=\operatorname{ct}_{\min}(\varphi)
\end{aligned}\right\}`),
                          paragraph([
                            "と定める。", math(String.raw`\mathcal A_L`), " と標準接触対は ",
                            "参照用ノート「不採用経路: 標準接触対の平滑化」", " と ",
                            "参照用ノート「不採用経路: 標準接触対の平滑化」", "、一歩の回転数は ",
                            ref("def_step_turning"), " で定めた。所属は有限集合の元と整数の等式だけで判定される。",
                            ref("claim_reconnection_turning_difference"), " により、",
                            math(String.raw`\mathcal A_L`), " は ",
                            math(String.raw`\mathcal B_L`), "（参照用ノート「不採用経路: 標準対が位相反転する置換の集合」）と ",
                            math(String.raw`\mathcal A_L^{(-4)}`), " と ",
                            math(String.raw`\mathcal A_L^{(4)}`), " の互いに素な和に分かれる。",
                          ]),
      paragraph(["元の主張:"]),
                      paragraph([
                        math(String.raw`\delta\in\{-4,4\}`), " とし、任意の ",
                        math(String.raw`\varphi\in\mathcal A_L^{(\delta)}`),
                        "（", "上の定義", "）を取る。このとき",
                      ]),
                      list([
                        [math(String.raw`S(\varphi)\in\mathcal A_L^{(-\delta)}`), " である。"],
                        ["任意の ", math(String.raw`(a,b)\in\mathcal S`), "（", ref("def_spin_structures"), "）について、",
                          math(String.raw`\mathcal W^{a,b}_L(S(\varphi))=\mathcal W^{a,b}_L(\varphi)`), " である。"],
                      ]),
                      paragraph([
                        "したがって標準対平滑化 ", math(String.raw`S`), " は、各ファイバーを保つ不動点の無い対合として ",
                        math(String.raw`\mathcal A_L^{(-4)}`), " と ", math(String.raw`\mathcal A_L^{(4)}`),
                        " を全単射で交換するが、この二集合の位相寄与を相殺しない。",
                      ]),
                      paragraph([
                        "とくに、互いに素な辺集合 ", math(String.raw`D,E\subseteq E_L`), " が ",
                        math(String.raw`\operatorname{Even}_L(E)`), "（", ref("def_even_edge_subset"),
                        "）を満たすなら、任意の ", math(String.raw`(a,b)\in\mathcal S`), " について",
                      ]),
                      displayMath(String.raw`\sum_{\varphi\in\mathcal N_L(D,E)\cap\mathcal A_L^{(-4)}}
\mathcal W^{a,b}_L(\varphi)
=\sum_{\varphi\in\mathcal N_L(D,E)\cap\mathcal A_L^{(4)}}
\mathcal W^{a,b}_L(\varphi)`),
                      paragraph([
                        "が成り立つ。したがってファイバー位相和の回転差二部分は、その一方の二倍として書ける。",
                      ]),
      paragraph(["元の証明:"]),
                      paragraph([
                        math(String.raw`\{\vec e,\vec f\}:=\operatorname{ct}_{\min}(\varphi)`), "、",
                        math(String.raw`\psi:=S(\varphi)=\operatorname{Sm}_{\vec e,\vec f}(\varphi)`), " と置く。",
                        "参照用ノート「不採用経路: 標準接触対の平滑化」", " により ", math(String.raw`\psi\in\mathcal A_L`),
                        " であり、", "参照用ノート「不採用経路: 標準接触対の平滑化」", " により ",
                        math(String.raw`\operatorname{ct}_{\min}(\psi)=\{\vec e,\vec f\}`), " である。標準対の回転差は",
                      ]),
                      displayMath(String.raw`\begin{aligned}
&\tau\bigl(\vec e,\psi(\vec e)\bigr)+\tau\bigl(\vec f,\psi(\vec f)\bigr)
-\tau\bigl(\vec e,\psi(\vec f)\bigr)-\tau\bigl(\vec f,\psi(\vec e)\bigr)\\
&=\tau\bigl(\vec e,\varphi(\vec f)\bigr)+\tau\bigl(\vec f,\varphi(\vec e)\bigr)
-\tau\bigl(\vec e,\varphi(\vec e)\bigr)-\tau\bigl(\vec f,\varphi(\vec f)\bigr)
&&\bigl(\because\ \text{参照用ノート「不採用経路: 切り替え可能な接触の平滑化」}\bigr)\\
&=-\delta
&&\bigl(\because\ \text{上の定義}\text{ と整数の四則}\bigr)
\end{aligned}`),
                      paragraph([
                        "なので、", math(String.raw`\psi\in\mathcal A_L^{(-\delta)}`), " である。",
                      ]),
                      paragraph([
                        "位相寄与を比較する。", "参照用ノート「不採用経路: 接触平滑化の位相符号反転条件」", " の証明で得た表示において、",
                        "平滑化は置換符号へ ", math(String.raw`-1`), " を掛け、変わる二つの遷移成分の積へ ",
                        math(String.raw`\zeta_8^{-\delta}`), " を掛ける。", math(String.raw`\delta\in\{-4,4\}`), " と ",
                        ref("def_rotation_phase"), " の ", math(String.raw`\zeta_8^4=-1`), " により ",
                        math(String.raw`\zeta_8^{-\delta}=-1`), " なので、",
                      ]),
                      displayMath(String.raw`\begin{aligned}
\mathcal W^{a,b}_L(\psi)
&=(-1)\,\zeta_8^{-\delta}\,\mathcal W^{a,b}_L(\varphi)
&&\bigl(\because\ \text{参照用ノート「不採用経路: 接触平滑化の位相符号反転条件」}\text{ の位相寄与の比較}\bigr)\\
&=(-1)(-1)\,\mathcal W^{a,b}_L(\varphi)
&&\bigl(\because\ \delta\in\{-4,4\},\ \blkref{def_rotation_phase}\bigr)\\
&=\mathcal W^{a,b}_L(\varphi)
&&\bigl(\because\ \overline{\mathbb Q}\text{ の四則}\bigr)
\end{aligned}`),
                      paragraph([
                        "である。対合性・不動点なし・ファイバー保存は ",
                        "参照用ノート「不採用経路: 標準接触対の平滑化」", " から従い、第一の主張から二集合を交換する。",
                        "よって ", math(String.raw`S`), " は ",
                        math(String.raw`\mathcal N_L(D,E)\cap\mathcal A_L^{(-4)}`), " から ",
                        math(String.raw`\mathcal N_L(D,E)\cap\mathcal A_L^{(4)}`),
                        " への位相寄与を保つ全単射であり、左辺の有限和を ", math(String.raw`S`),
                        " で添字変換する。",
                      ]),
                      displayMath(String.raw`\begin{aligned}
\sum_{\varphi\in\mathcal N_L(D,E)\cap\mathcal A_L^{(-4)}}\mathcal W^{a,b}_L(\varphi)
&=\sum_{\varphi\in\mathcal N_L(D,E)\cap\mathcal A_L^{(-4)}}\mathcal W^{a,b}_L(S(\varphi))
&&\bigl(\because\ \mathcal W^{a,b}_L(S(\varphi))=\mathcal W^{a,b}_L(\varphi)\bigr)\\
&=\sum_{\psi\in\mathcal N_L(D,E)\cap\mathcal A_L^{(4)}}\mathcal W^{a,b}_L(\psi)
&&\bigl(\because\ S\text{ は上記二集合の全単射、有限和の添字変換}\bigr).
\end{aligned}`),
                      paragraph(["全過程は有限集合の元の比較、整数と代数的数の有限演算だけで閉じる。"]),
    ],
  },
  {
    id: "note_kac_ward_fiber_phase_integer_decomposition_archived",
    targets: ["def_kac_ward_determinants"],
    title: { text: "不採用経路: ファイバー位相和の三つの符号付き数え上げへの分解" },
    body: [
      paragraph(["Pfaffian 経路で平方恒等式を閉じたため、置換展開と偶部分グラフ対の直接比較は採らない。元の定義・主張・証明を保存する。"]),
      paragraph(["元の定義:"]),                        paragraph([
                          math(String.raw`L\ge1`), "、", math(String.raw`(a,b)\in\mathcal S`),
                          "（", ref("def_spin_structures"), "）とし、辺集合 ",
                          math(String.raw`D,E\subseteq E_L`), " は ",
                          math(String.raw`D\cap E=\varnothing`), " かつ ",
                          math(String.raw`\operatorname{Even}_L(E)`),
                          "（", ref("def_even_edge_subset"), "）を満たすとする。有限集合",
                        ]),
                        displayMath(String.raw`\begin{aligned}
\mathcal N^{4,+}_L(D,E;a,b)
&:=\bigl\{\,\varphi\in\mathcal N_L(D,E)\cap\mathcal A_L^{(4)}\ \bigm|\
\mathcal W^{a,b}_L(\varphi)=1\,\bigr\},\\
\mathcal N^{4,-}_L(D,E;a,b)
&:=\bigl\{\,\varphi\in\mathcal N_L(D,E)\cap\mathcal A_L^{(4)}\ \bigm|\
\mathcal W^{a,b}_L(\varphi)=-1\,\bigr\}
\end{aligned}`),
                        paragraph([
                          "を定める。ファイバーは ", "退避したファイバーの定義",
                          "、回転差が四である集合は ", "参照用ノート「不採用経路: 標準対平滑化の非位相反転部分集合への制限」の定義",
                          "、位相寄与は ", "参照用ノート「不採用経路: 非後退置換一つの位相寄与」",
                          " で定めた。いずれも有限集合であり、所属は有限集合の元と代数的数の等号で判定できる。",
                        ]),
      paragraph(["元の主張:"]),
                      paragraph([
                        math(String.raw`L\ge1`), "、", math(String.raw`(a,b)\in\mathcal S`),
                        "（", ref("def_spin_structures"), "）とし、辺集合 ",
                        math(String.raw`D,E\subseteq E_L`), " は ",
                        math(String.raw`D\cap E=\varnothing`), " かつ ",
                        math(String.raw`\operatorname{Even}_L(E)`),
                        "（", ref("def_even_edge_subset"), "）を満たすとする。このとき ",
                        math(String.raw`\overline{\mathbb Q}`), " の等式",
                      ]),
                      displayMath(String.raw`\begin{aligned}
\mathcal K^{a,b}_L(D,E)
&=\Bigl(\bigl\lvert\mathcal N^{0,+}_L(D,E;a,b)\bigr\rvert
-\bigl\lvert\mathcal N^{0,-}_L(D,E;a,b)\bigr\rvert\Bigr)\\
&\quad+2\Bigl(\bigl\lvert\mathcal N^{4,+}_L(D,E;a,b)\bigr\rvert
-\bigl\lvert\mathcal N^{4,-}_L(D,E;a,b)\bigr\rvert\Bigr)\\
&\quad+\Bigl(\bigl\lvert\mathcal N^{\mathcal R,+}_L(D,E;a,b)\bigr\rvert
-\bigl\lvert\mathcal N^{\mathcal R,-}_L(D,E;a,b)\bigr\rvert\Bigr)
\in\mathbb Z
\end{aligned}`),
                      paragraph([
                        "が成り立つ。接触の無い部分の二集合は ",
                        "参照用ノート「不採用経路: 接触の無い部分の位相和の符号付き数え上げ」",
                        "、回転差が四の部分の二集合は ",
                        "上の正負符号集合の定義",
                        "、残余の二集合は ", "参照用ノート「不採用経路: 残余の位相和の符号付き数え上げ」",
                        " で定めた。右辺は有限集合の元の個数の整数係数線型結合なので整数であり、",
                        "実数体も複素数体も現れない。",
                      ]),
      paragraph(["元の証明:"]),
                      paragraph([
                        math(String.raw`\varphi\in\mathcal N_L(D,E)`), " を取る。",
                        math(String.raw`N_{\mathrm{ct}}(\varphi)=0`), " でなければ ",
                        math(String.raw`\varphi\in\mathcal A_L`), " と ",
                        math(String.raw`\varphi\in\mathcal R_L`),
                        "（", "参照用ノート「不採用経路: 標準対が切り替え不能な置換の集合」", "）のちょうど一方が成り立つ。さらに ",
                        "参照用ノート「不採用経路: 標準対平滑化の非位相反転部分集合への制限」の定義", " により ",
                        math(String.raw`\mathcal A_L`), " は ", math(String.raw`\mathcal B_L`), "、",
                        math(String.raw`\mathcal A_L^{(-4)}`), "、", math(String.raw`\mathcal A_L^{(4)}`),
                        " の互いに素な合併である。したがってファイバーは、接触の無い部分、",
                        math(String.raw`\mathcal B_L`), " との共通部分、回転差が負四の部分、回転差が四の部分、残余との共通部分の互いに素な合併である。",
                      ]),
                      paragraph([
                        "参照用ノート「不採用経路: 標準対平滑化は位相反転部分集合の上で符号反転対合である」", " により ",
                        math(String.raw`\mathcal N_L(D,E)\cap\mathcal B_L`),
                        " の位相寄与の和は零である。この非交和で ",
                        "参照用ノート「不採用経路: ファイバーの位相付き寄与」", " の有限和を分け、零和を除くと",
                      ]),
                      displayMath(String.raw`\begin{aligned}
\mathcal K^{a,b}_L(D,E)
&=\sum_{\substack{\varphi\in\mathcal N_L(D,E)\\N_{\mathrm{ct}}(\varphi)=0}}
\mathcal W^{a,b}_L(\varphi)
+\sum_{\varphi\in\mathcal N_L(D,E)\cap\mathcal A_L^{(-4)}}
\mathcal W^{a,b}_L(\varphi)\\
&\quad+\sum_{\varphi\in\mathcal N_L(D,E)\cap\mathcal A_L^{(4)}}
\mathcal W^{a,b}_L(\varphi)
+\sum_{\varphi\in\mathcal N_L(D,E)\cap\mathcal R_L}
\mathcal W^{a,b}_L(\varphi)
&&\bigl(\because\ \text{上の非交和と }\text{参照用ノート「不採用経路: 標準対平滑化は位相反転部分集合の上で符号反転対合である」}\bigr)\\
&=\sum_{\substack{\varphi\in\mathcal N_L(D,E)\\N_{\mathrm{ct}}(\varphi)=0}}
\mathcal W^{a,b}_L(\varphi)
+2\sum_{\varphi\in\mathcal N_L(D,E)\cap\mathcal A_L^{(4)}}
\mathcal W^{a,b}_L(\varphi)
+\sum_{\varphi\in\mathcal N_L(D,E)\cap\mathcal R_L}
\mathcal W^{a,b}_L(\varphi)
&&\bigl(\because\ \text{参照用ノートの標準対平滑化の主張}\text{ と }\overline{\mathbb Q}\text{ の分配則}\bigr)
\end{aligned}`),
                      paragraph([
                        "参照用ノート「不採用経路: 接触の無い部分の位相和の符号付き数え上げ」", "、",
                        "参照用ノート「不採用経路: 位相寄与は 1 か −1 である」", " を回転差が四の部分へ適用した符号別の非交和、",
                        "参照用ノート「不採用経路: 残余の位相和の符号付き数え上げ」",
                        " を三つの有限和へ順に適用すると、主張の右辺を得る。",
                        "全過程は有限集合の非交和、整数の有限和、代数的数の有限加法だけで閉じる。",
                      ]),    ],
  },
  {
    id: "note_kac_ward_permutation_total_turning_archived",
    targets: ["def_kac_ward_determinants"],
    title: { text: "不採用経路: 非後退置換の一歩回転数の総和" },
    body: [
      paragraph(["Pfaffian 経路で平方恒等式を閉じたため、置換の経路反転による直接比較は採らない。元の定義を保存する。"]),
      paragraph(["元の定義:"]),
                      paragraph([
                        math(String.raw`\varphi\in\operatorname{Perm}_{\mathrm{nb}}(\vec E_L)`),
                        "（", "参照用ノート「不採用経路: 非後退置換の集合」", "）に対し、一歩回転数の総和を",
                      ]),
                      displayMath(String.raw`\Theta(\varphi):=
\sum_{\vec g\in M(\varphi)}\tau\bigl(\vec g,\varphi(\vec g)\bigr)\in\mathbb Z`),
                      paragraph([
                        "で定める。動く辺の集合は ", "参照用ノート「不採用経路: 動く辺の軌道族による分割」の置換が動かす向き付き辺の集合", "、一歩の回転数は ",
                        ref("def_step_turning"), " で定めた。", math(String.raw`\vec g\in M(\varphi)`),
                        " なら非後退置換の定義により ",
                        math(String.raw`\varphi(\vec g)\in\operatorname{Next}(\vec g)`),
                        " なので各加数は定まり、有限集合上の整数の有限和だから値は整数に属する。実数体も複素数体も現れない。",
                      ]),
    ],
  },
  {
    id: "note_kac_ward_selection_sum_signed_count_archived",
    targets: ["def_signed_even_subgraph_polynomial"],
    title: { text: "不採用経路: 選択和の符号付き数え上げ表示" },
    body: [
      paragraph(["Pfaffian 経路で平方恒等式を閉じたため、置換展開と偶部分グラフ対の直接比較は採らない。元の主張と証明を保存する。"]),
      paragraph(["元の主張:"]),
                      paragraph([
                        math(String.raw`L\ge1`), "、", math(String.raw`(a,b)\in\mathcal S`),
                        "（", ref("def_spin_structures"), "）とし、互いに素な辺集合 ",
                        math(String.raw`D,E\subseteq E_L`), " は ",
                        math(String.raw`\operatorname{Even}_L(E)`),
                        "（", ref("def_even_edge_subset"), "）を満たすとする。選択 ",
                        math(String.raw`C\in\mathcal C_L(D,E)`),
                        "（", "参照用ノート「不採用経路: 共通辺と単純通過辺を固定した偶部分グラフ対」", "）の符号指数を",
                      ]),
                      displayMath(String.raw`\begin{aligned}
\vartheta^{a,b}_L(D,E;C)
&:=(1+a)\varepsilon_{L,\mathrm h}(D\cup C)+(1+b)\varepsilon_{L,\mathrm v}(D\cup C)
+\varepsilon_{L,\mathrm h}(D\cup C)\varepsilon_{L,\mathrm v}(D\cup C)\\
&\quad+(1+a)\varepsilon_{L,\mathrm h}(D\cup(E\setminus C))+(1+b)\varepsilon_{L,\mathrm v}(D\cup(E\setminus C))\\
&\quad+\varepsilon_{L,\mathrm h}(D\cup(E\setminus C))\varepsilon_{L,\mathrm v}(D\cup(E\setminus C))
\ \in\ \mathbb Z
\end{aligned}`),
                      paragraph([
                        "と書き（", "参照用ノート「不採用経路: 共通辺と単純通過辺を固定した符号付き選択和」",
                        " の被加数の指数そのものである。巻き付き偶奇は ",
                        ref("def_torus_winding_parities"), "）、有限集合",
                      ]),
                      displayMath(String.raw`\begin{aligned}
\mathcal C^{+}_L(D,E;a,b)
&:=\bigl\{\,C\in\mathcal C_L(D,E)\ \bigm|\ (-1)^{\vartheta^{a,b}_L(D,E;C)}=1\,\bigr\},\\
\mathcal C^{-}_L(D,E;a,b)
&:=\bigl\{\,C\in\mathcal C_L(D,E)\ \bigm|\ (-1)^{\vartheta^{a,b}_L(D,E;C)}=-1\,\bigr\}
\end{aligned}`),
                      paragraph(["を定める。このとき ", math(String.raw`\mathbb Z`), " の等式"]),
                      displayMath(String.raw`\mathcal U^{a,b}_L(D,E)
=\bigl\lvert\mathcal C^{+}_L(D,E;a,b)\bigr\rvert
-\bigl\lvert\mathcal C^{-}_L(D,E;a,b)\bigr\rvert`),
                      paragraph([
                        "が成り立つ。選択和は ", "参照用ノート「不採用経路: 共通辺と単純通過辺を固定した符号付き選択和」",
                        " で定めた（旧経路）。右辺は二つの有限集合の元の個数の差なので整数であり、実数体も複素数体も現れない。",
                      ]),
      paragraph(["元の証明:"]),
                      paragraph([
                        math(String.raw`C\in\mathcal C_L(D,E)`), " を取る。",
                        ref("def_torus_winding_parities"), " により四つの巻き付き偶奇は ",
                        math(String.raw`\{0,1\}\subset\mathbb N`), " に属するので、",
                        math(String.raw`\vartheta^{a,b}_L(D,E;C)`), " は整数の有限和と有限積として ",
                        math(String.raw`\mathbb Z`), " に属し、",
                        math(String.raw`(-1)^{\vartheta^{a,b}_L(D,E;C)}\in\{-1,1\}`),
                        " である。したがって ", math(String.raw`\mathcal C_L(D,E)`), " は ",
                        math(String.raw`\mathcal C^{+}_L(D,E;a,b)`), " と ",
                        math(String.raw`\mathcal C^{-}_L(D,E;a,b)`),
                        " の互いに素な合併である（旧経路）。この非交和で有限和を分けると",
                      ]),
                      displayMath(String.raw`\begin{aligned}
\mathcal U^{a,b}_L(D,E)
&=\sum_{C\in\mathcal C_L(D,E)}(-1)^{\vartheta^{a,b}_L(D,E;C)}
&&\bigl(\because\ \text{参照用ノート「不採用経路: 共通辺と単純通過辺を固定した符号付き選択和」}\text{ と指数の略記}\bigr)\\
&=\sum_{C\in\mathcal C^{+}_L(D,E;a,b)}1
+\sum_{C\in\mathcal C^{-}_L(D,E;a,b)}(-1)
&&\bigl(\because\ \text{上の非交和と二集合の定義}\bigr)\\
&=\bigl\lvert\mathcal C^{+}_L(D,E;a,b)\bigr\rvert
-\bigl\lvert\mathcal C^{-}_L(D,E;a,b)\bigr\rvert
&&\bigl(\because\ \text{有限集合上の定数和と }\mathbb Z\text{ の四則}\bigr)
\end{aligned}`),
                      paragraph([
                        "を得る。これで ", "参照用ノート「不採用経路: ファイバー位相和の三つの符号付き数え上げへの分解」",
                        " の三つの符号付き数え上げと同じ形が選択和の側にも立ち、両者の同定は",
                        "有限集合の元の個数の比較に帰着する。全過程は有限集合の分割と整数の有限和だけで閉じる。",
                      ]),
    ],
  },
  {
    id: "note_kac_ward_winding_parity_symmetric_difference_archived",
    targets: ["def_torus_winding_parities"],
    title: { text: "不採用経路: 巻き付き偶奇の対称差加法性" },
    body: [
      paragraph(["Pfaffian 経路で平方恒等式を閉じたため、置換展開と偶部分グラフ対の直接比較は採らない。元の主張と証明を保存する。"]),
      paragraph(["元の主張:"]),
                          paragraph([
                            math(String.raw`L\ge1`), " とする。任意の辺集合 ",
                            math(String.raw`X,Y\subseteq E_L`), " について、",
                            math(String.raw`\mathbb Z`), " の合同式",
                          ]),
                          displayMath(String.raw`\varepsilon_{L,\mathrm h}(X\mathbin\triangle Y)
\equiv\varepsilon_{L,\mathrm h}(X)+\varepsilon_{L,\mathrm h}(Y)\pmod2,\qquad
\varepsilon_{L,\mathrm v}(X\mathbin\triangle Y)
\equiv\varepsilon_{L,\mathrm v}(X)+\varepsilon_{L,\mathrm v}(Y)\pmod2`),
                          paragraph([
                            "が成り立つ。巻き付き偶奇 ",
                            math(String.raw`\varepsilon_{L,\mathrm h},\varepsilon_{L,\mathrm v}`), " は ",
                            ref("def_torus_winding_parities"),
                            " で定めた。全て有限集合の演算と整数の合同だけで判定でき、実数体も複素数体も現れない。",
                          ]),

      paragraph(["元の証明:"]),
                          paragraph([
                            "境界横断辺集合 ",
                            math(String.raw`W\in\{C_{L,\mathrm h},C_{L,\mathrm v}\}`),
                            "（", ref("def_torus_winding_parities"), "）を一つ取る。",
                          ]),
                          displayMath(String.raw`\begin{aligned}
\bigl\lvert(X\mathbin\triangle Y)\cap W\bigr\rvert
&=\bigl\lvert(X\cap W)\mathbin\triangle(Y\cap W)\bigr\rvert
&&\bigl(\because\ \text{対称差と共通部分の分配則}\bigr)\\
&=\lvert X\cap W\rvert+\lvert Y\cap W\rvert-2\,\lvert X\cap Y\cap W\rvert
&&\bigl(\because\ \text{互いに素な分割による個数の加法性と }\mathbb Z\text{ の四則}\bigr)
\end{aligned}`),
                          paragraph([
                            "両辺を法 2 で見ると 2 の倍数の項が消えるので、",
                            ref("def_torus_winding_parities"), " の法 2 の値について、",
                            math(String.raw`W=C_{L,\mathrm h}`), " の場合が横方向、",
                            math(String.raw`W=C_{L,\mathrm v}`),
                            " の場合が縦方向の主張の合同式を与える。",
                          ]),

    ],
  },
  {
    id: "note_kac_ward_moved_orbit_length_sum_stratified_archived",
    targets: ["def_kac_ward_determinants"],
    title: { text: "不採用経路: 軌道の長さの総和は反転対と単純通過で数えられる" },
    body: [
      paragraph(["Pfaffian 経路で平方恒等式を閉じたため、置換軌道長による直接比較は採らない。元の主張と証明を保存する。"]),
      paragraph(["元の主張:"]),

                      paragraph([
                        math(String.raw`L\ge1`), " とし、置換 ",
                        math(String.raw`\varphi\in\operatorname{Perm}(\vec E_L)`),
                        "（", ref("def_row_permutation"), " を有限集合 ",
                        math(String.raw`\vec E_L`), " に適用したもの）を取る。このとき ",
                        math(String.raw`\mathbb N`), " の等式",
                      ]),
                      displayMath(String.raw`\sum_{C\in\mathcal C(\varphi)}\lvert C\rvert
=\lvert M(\varphi)\rvert
=2\,\lvert D(\varphi)\rvert+\lvert E_1(\varphi)\rvert`),
                      paragraph([
                        "が成り立つ。軌道族 ", math(String.raw`\mathcal C(\varphi)`), " は ",
                        "参照用ノート「不採用経路: 動く辺の軌道族による分割」の動く辺の相異なる軌道の族", "、動く辺の集合 ",
                        math(String.raw`M(\varphi)`), " は ", "参照用ノート「不採用経路: 動く辺の軌道族による分割」の置換が動かす向き付き辺の集合",
                        "、反転対の辺集合 ", math(String.raw`D(\varphi)`), " は ",
                        "参照用ノート「不採用経路: 反転対の辺集合」", "、単純通過の辺集合 ",
                        math(String.raw`E_1(\varphi)`), " は ",
                        "参照用ノート「不採用経路: 単純通過の辺集合」", "、有限集合の個数 ",
                        math(String.raw`\lvert X\rvert\in\mathbb N`), " は ",
                        ref("def_cardinality_notation"),
                        " で定めた。三つの量はいずれも有限集合の個数であり、",
                        "実数体も複素数体も現れない。",
                      ]),
      paragraph(["元の証明:"]),

                      paragraph([
                        "準備。台の辺 ", math(String.raw`e\in E_L`), " に対して",
                      ]),
                      displayMath(String.raw`M_e(\varphi):=\{\,d\in I\ \mid\ (e,d)\in M(\varphi)\,\}\qquad(I=\{0,1\})`),
                      paragraph([
                        "と置く（向き付き辺が台の辺と向きの対 ", math(String.raw`(e,d)`),
                        " であることは ", ref("def_oriented_edges"), "）。",
                        "「動く辺の台の辺集合」の退避ノート", " により、",
                        math(String.raw`e\in E_{\mathrm{supp}}(\varphi)`), " と ",
                        math(String.raw`M_e(\varphi)\ne\varnothing`), " は同値である。任意の ",
                        math(String.raw`(e,d)\in M(\varphi)`), " は ",
                        math(String.raw`e\in E_{\mathrm{supp}}(\varphi)`), " かつ ",
                        math(String.raw`d\in M_e(\varphi)`),
                        " を満たし、逆も定義から従う。第 1 成分が相異なる二つの部分集合 ",
                        math(String.raw`\{e\}\times M_e(\varphi)`),
                        " は交わらないので、",
                      ]),
                      displayMath(String.raw`M(\varphi)=\bigcup_{e\in E_{\mathrm{supp}}(\varphi)}\{e\}\times M_e(\varphi)`),
                      paragraph([
                        "は互いに素な合併である。さらに ", "参照用ノート「不採用経路: 反転対の辺集合」",
                        " により ", math(String.raw`e\in D(\varphi)`), " と ",
                        math(String.raw`M_e(\varphi)=I`), " は同値であり、",
                        "参照用ノート「不採用経路: 単純通過の辺集合」", " により ",
                        math(String.raw`e\in E_1(\varphi)`), " ならば ",
                        math(String.raw`M_e(\varphi)`),
                        " はちょうど一つの元を持つ。したがって",
                      ]),
                      displayMath(String.raw`\lvert M_e(\varphi)\rvert=
\begin{cases}
2,&e\in D(\varphi),\\
1,&e\in E_1(\varphi)
\end{cases}`),
                      paragraph(["である。求めたい軌道の長さの総和から始める。"]),
                      displayMath(String.raw`\begin{aligned}
\sum_{C\in\mathcal C(\varphi)}\lvert C\rvert
&=\lvert M(\varphi)\rvert
&&\bigl(\because\ \text{参照用ノート「不採用経路: 動く辺の軌道族による分割」の動く辺の軌道族による分割}\text{ の互いに素な分割。個数の加法性}\bigr)\\
&=\sum_{e\in E_{\mathrm{supp}}(\varphi)}\lvert M_e(\varphi)\rvert
&&\bigl(\because\ \text{準備の台の辺ごとの互いに素な合併。個数の加法性と }\lvert\{e\}\times M_e(\varphi)\rvert=\lvert M_e(\varphi)\rvert\bigr)\\
&=\sum_{e\in D(\varphi)}\lvert M_e(\varphi)\rvert
 +\sum_{e\in E_1(\varphi)}\lvert M_e(\varphi)\rvert
&&\bigl(\because\ E_{\mathrm{supp}}(\varphi)=D(\varphi)\sqcup E_1(\varphi)\text{（\text{参照用ノート「不採用経路: 単純通過の辺集合」}）で有限和が分かれる}\bigr)\\
&=\sum_{e\in D(\varphi)}2+\sum_{e\in E_1(\varphi)}1
&&\bigl(\because\ \text{準備の }\lvert M_e(\varphi)\rvert\text{ の二場合}\bigr)\\
&=2\,\lvert D(\varphi)\rvert+\lvert E_1(\varphi)\rvert
&&\bigl(\because\ \text{定数の総和は個数との積（\blkref{def_cardinality_notation}）。}\mathbb N\text{ の四則}\bigr)
\end{aligned}`),
                      paragraph([
                        "第 1 行の等式が主張の第 1 の等号、残りの行の合成が第 2 の等号である。",
                        "全過程は有限集合の数え上げと自然数の加法・乗法だけで閉じ、",
                        "実数体も複素数体も現れない。",
                      ]),
    ],
  },
  {
    id: "note_kac_ward_path_reversal_fiber_preservation_archived",
    targets: ["def_kac_ward_determinants"],
    title: { text: "不採用経路: 経路反転による非後退置換ファイバーの保存" },
    body: [
      paragraph(["Pfaffian 経路で平方恒等式を閉じたため、経路反転による置換ファイバーの直接比較は採らない。元の主張と証明を保存する。"]),
      paragraph(["元の主張:"]),
                      paragraph([
                        math(String.raw`L\ge1`), " とし、",
                        math(String.raw`\varphi\in\operatorname{Perm}_{\mathrm{nb}}(\vec E_L)`),
                        "（", "参照用ノート「不採用経路: 非後退置換の集合」", "）を取る。このとき",
                      ]),
                      list([
                        [math(String.raw`M(\mathcal T(\varphi))=\{\iota(\vec g)\mid\vec g\in M(\varphi)\}`),
                          " である（", math(String.raw`M`), " は ", "参照用ノート「不採用経路: 動く辺の軌道族による分割」の置換が動かす向き付き辺の集合", "）。"],
                        [math(String.raw`\mathcal T(\varphi)\in\operatorname{Perm}_{\mathrm{nb}}(\vec E_L)`), " である。"],
                        [math(String.raw`\mathcal T(\mathcal T(\varphi))=\varphi`), " である。"],
                        [math(String.raw`D(\mathcal T(\varphi))=D(\varphi)`), " かつ ",
                          math(String.raw`E_1(\mathcal T(\varphi))=E_1(\varphi)`), " である（",
                          "参照用ノート「不採用経路: 反転対の辺集合」", "、", "参照用ノート「不採用経路: 単純通過の辺集合」", "）。"],
                      ]),
                      paragraph([
                        "とくに、", math(String.raw`D\cap E=\varnothing`), " かつ ",
                        math(String.raw`\operatorname{Even}_L(E)`), "（", ref("def_even_edge_subset"),
                        "）を満たす任意の辺集合 ", math(String.raw`D,E\subseteq E_L`),
                        " について、経路反転はファイバー ", math(String.raw`\mathcal N_L(D,E)`),
                        "（", "退避したファイバーの定義",
                        "）から自分自身への全単射である。全て有限集合の元の比較だけで判定でき、",
                        "実数体も複素数体も現れない。",
                      ]),
      paragraph(["元の証明:"]),
                      paragraph([
                        "準備として、任意の ", math(String.raw`\vec g=(e,d)\in\vec E_L`), " について",
                      ]),
                      displayMath(String.raw`\begin{aligned}
\operatorname{tgt}(\iota(\vec g))&=\operatorname{src}(\vec g)&&\bigl(\because\ \blkref{def_edge_reversal},\ \blkref{def_oriented_edge_endpoints}\bigr),\\
\operatorname{src}(\iota(\vec g))&=\operatorname{tgt}(\vec g)&&\bigl(\because\ \blkref{def_edge_reversal},\ \blkref{def_oriented_edge_endpoints}\bigr).
\end{aligned}`),
                      paragraph([
                        "が成り立つことを見る。", math(String.raw`d=0`), " の場合、",
                        ref("def_edge_reversal"), " により ", math(String.raw`\iota(e,0)=(e,1)`), " なので、",
                        ref("def_oriented_edge_endpoints"), " により ",
                        math(String.raw`\operatorname{tgt}(e,1)=\partial_0(e)=\operatorname{src}(e,0)`), " かつ ",
                        math(String.raw`\operatorname{src}(e,1)=\partial_1(e)=\operatorname{tgt}(e,0)`), " である。",
                        math(String.raw`d=1`), " の場合も同じ二つの等式を逆向きに読んで ",
                        math(String.raw`\operatorname{tgt}(e,0)=\partial_1(e)=\operatorname{src}(e,1)`), " かつ ",
                        math(String.raw`\operatorname{src}(e,0)=\partial_0(e)=\operatorname{tgt}(e,1)`), " である。",
                      ]),
                      paragraph([
                        "第一の主張を示す。任意の ", math(String.raw`\vec g\in\vec E_L`), " について、所属を同値変形する。",
                      ]),
                      displayMath(String.raw`\begin{aligned}
\vec g\in M(\mathcal T(\varphi))
&\Longleftrightarrow
\iota\bigl(\varphi^{-1}(\iota(\vec g))\bigr)\ne\vec g
&&\bigl(\because\ \text{参照用ノート「不採用経路: 動く辺の軌道族による分割」の置換が動かす向き付き辺の集合},\ \text{参照用ノート「不採用経路: 置換の経路反転」}\bigr)\\
&\Longleftrightarrow
\varphi^{-1}(\iota(\vec g))\ne\iota(\vec g)
&&\bigl(\because\ \vec g=\iota(\iota(\vec g))\text{（}\blkref{claim_reversal_is_involution}\text{）と }\iota\text{ の単射性}\bigr)\\
&\Longleftrightarrow
\iota(\vec g)\ne\varphi(\iota(\vec g))
&&\bigl(\because\ \text{両辺への }\varphi\text{ の適用。}\varphi\text{ は単射（}\blkref{def_row_permutation}\text{）}\bigr)\\
&\Longleftrightarrow
\iota(\vec g)\in M(\varphi)
&&\bigl(\because\ \text{参照用ノート「不採用経路: 動く辺の軌道族による分割」の置換が動かす向き付き辺の集合}\bigr)
\end{aligned}`),
                      paragraph([
                        "であり、", math(String.raw`\iota`), " は対合（", ref("claim_reversal_is_involution"),
                        "）なので、最後の条件は ", math(String.raw`\vec g\in\{\iota(\vec h)\mid\vec h\in M(\varphi)\}`),
                        " と同値である。よって ",
                        math(String.raw`M(\mathcal T(\varphi))=\{\iota(\vec h)\mid\vec h\in M(\varphi)\}`), " である。",
                      ]),
                      paragraph([
                        "第二の主張を示す。", math(String.raw`\vec g\in\vec E_L`), " が ",
                        math(String.raw`\mathcal T(\varphi)(\vec g)\ne\vec g`), " を満たすとする。第一の主張の同値変形により ",
                        math(String.raw`\iota(\vec g)\in M(\varphi)`), " である。",
                        math(String.raw`\vec h:=\varphi^{-1}(\iota(\vec g))`), " と置くと ",
                        math(String.raw`\varphi(\vec h)=\iota(\vec g)`), " であり、",
                        math(String.raw`\mathcal T(\varphi)(\vec g)=\iota(\vec h)`), " である。もし ",
                        math(String.raw`\varphi(\vec h)=\vec h`), " なら ", math(String.raw`\vec h=\iota(\vec g)`),
                        " となり、代入して ", math(String.raw`\varphi(\iota(\vec g))=\iota(\vec g)`), " が従うが、これは ",
                        math(String.raw`\iota(\vec g)\in M(\varphi)`), "（", "参照用ノート「不採用経路: 動く辺の軌道族による分割」の置換が動かす向き付き辺の集合",
                        "）に反する。よって ", math(String.raw`\vec h\in M(\varphi)`), " であり、",
                        "参照用ノート「不採用経路: 非後退置換の集合」", " により ",
                        math(String.raw`\varphi(\vec h)\in\operatorname{Next}(\vec h)`), "、すなわち ",
                        ref("def_nonbacktracking_successors"), " により ",
                        math(String.raw`\operatorname{src}(\varphi(\vec h))=\operatorname{tgt}(\vec h)`), " かつ ",
                        math(String.raw`\varphi(\vec h)\ne\iota(\vec h)`), " である。終点を計算する。",
                      ]),
                      displayMath(String.raw`\begin{aligned}
\operatorname{tgt}(\vec g)
&=\operatorname{tgt}\bigl(\iota(\varphi(\vec h))\bigr)
&&\bigl(\because\ \varphi(\vec h)=\iota(\vec g)\text{ と }\vec g=\iota(\iota(\vec g))\text{（}\blkref{claim_reversal_is_involution}\text{）}\bigr)\\
&=\operatorname{src}(\varphi(\vec h))
&&\bigl(\because\ \text{準備の等式}\bigr)\\
&=\operatorname{tgt}(\vec h)
&&\bigl(\because\ \blkref{def_nonbacktracking_successors}\bigr)\\
&=\operatorname{src}(\iota(\vec h))
&&\bigl(\because\ \text{準備の等式}\bigr)
\end{aligned}`),
                      paragraph([
                        "さらに ", math(String.raw`\iota(\vec h)\ne\iota(\vec g)`), " である。実際、もし ",
                        math(String.raw`\iota(\vec h)=\iota(\vec g)`), " なら ", math(String.raw`\iota`),
                        " の単射性から ", math(String.raw`\vec h=\vec g`), " となり、",
                        math(String.raw`\varphi(\vec h)=\iota(\vec g)=\iota(\vec h)`), " が従うが、これは上の ",
                        math(String.raw`\varphi(\vec h)\ne\iota(\vec h)`), " に反する。したがって ",
                        ref("def_nonbacktracking_successors"), " により ",
                        math(String.raw`\mathcal T(\varphi)(\vec g)=\iota(\vec h)\in\operatorname{Next}(\vec g)`),
                        " であり、", "参照用ノート「不採用経路: 非後退置換の集合」", " により ",
                        math(String.raw`\mathcal T(\varphi)\in\operatorname{Perm}_{\mathrm{nb}}(\vec E_L)`), " である。",
                      ]),
                      paragraph([
                        "第三の主張を示す。まず ", math(String.raw`\mathcal T(\varphi)`), " の逆写像が ",
                        math(String.raw`\iota\circ\varphi\circ\iota`), " であることを、両側の合成の計算で見る。任意の ",
                        math(String.raw`\vec g\in\vec E_L`), " について",
                      ]),
                      displayMath(String.raw`\begin{aligned}
(\iota\circ\varphi\circ\iota)\bigl(\mathcal T(\varphi)(\vec g)\bigr)
&=\iota\Bigl(\varphi\Bigl(\iota\Bigl(\iota\bigl(\varphi^{-1}(\iota(\vec g))\bigr)\Bigr)\Bigr)\Bigr)
&&\bigl(\because\ \text{参照用ノート「不採用経路: 置換の経路反転」}\bigr)\\
&=\iota\bigl(\varphi\bigl(\varphi^{-1}(\iota(\vec g))\bigr)\bigr)
&&\bigl(\because\ \blkref{claim_reversal_is_involution}\bigr)\\
&=\iota(\iota(\vec g))
&&\bigl(\because\ \varphi\circ\varphi^{-1}\text{ は恒等写像（逆写像の定義）}\bigr)\\
&=\vec g
&&\bigl(\because\ \blkref{claim_reversal_is_involution}\bigr)
\end{aligned}`),
                      paragraph([
                        "である。逆の合成も次の通りである。",
                      ]),
                      displayMath(String.raw`\begin{aligned}
\mathcal T(\varphi)\bigl((\iota\circ\varphi\circ\iota)(\vec g)\bigr)
&=\iota\Bigl(\varphi^{-1}\Bigl(\iota\Bigl(\iota\bigl(\varphi(\iota(\vec g))\bigr)\Bigr)\Bigr)\Bigr)
&&\bigl(\because\ \text{参照用ノート「不採用経路: 置換の経路反転」}\bigr)\\
&=\iota\bigl(\varphi^{-1}(\varphi(\iota(\vec g)))\bigr)
&&\bigl(\because\ \blkref{claim_reversal_is_involution}\bigr)\\
&=\iota(\iota(\vec g))
&&\bigl(\because\ \varphi^{-1}\circ\varphi\text{ は恒等写像}\bigr)\\
&=\vec g
&&\bigl(\because\ \blkref{claim_reversal_is_involution}\bigr).
\end{aligned}`),
                      paragraph([
                        "二つの合成が恒等写像なので ",
                        math(String.raw`\mathcal T(\varphi)^{-1}=\iota\circ\varphi\circ\iota`), " である。これを使うと",
                      ]),
                      displayMath(String.raw`\begin{aligned}
\mathcal T(\mathcal T(\varphi))(\vec g)
&=\iota\Bigl(\mathcal T(\varphi)^{-1}\bigl(\iota(\vec g)\bigr)\Bigr)
&&\bigl(\because\ \text{参照用ノート「不採用経路: 置換の経路反転」}\bigr)\\
&=\iota\Bigl(\iota\Bigl(\varphi\bigl(\iota(\iota(\vec g))\bigr)\Bigr)\Bigr)
&&\bigl(\because\ \mathcal T(\varphi)^{-1}=\iota\circ\varphi\circ\iota\bigr)\\
&=\varphi(\vec g)
&&\bigl(\because\ \blkref{claim_reversal_is_involution}\text{（外側と内側の二重反転を除く）}\bigr)
\end{aligned}`),
                      paragraph([
                        "が任意の ", math(String.raw`\vec g\in\vec E_L`), " で成り立つので、",
                        math(String.raw`\mathcal T(\mathcal T(\varphi))=\varphi`), " である。",
                      ]),
                      paragraph([
                        "第四の主張を示す。任意の ", math(String.raw`e\in E_L`), " と ",
                        math(String.raw`d\in\{0,1\}`), " について、第一の主張と ",
                        ref("def_edge_reversal"), " により ",
                        math(String.raw`(e,d)\in M(\mathcal T(\varphi))\Longleftrightarrow(e,1-d)\in M(\varphi)`),
                        " である。したがって、二つの向きが両方 ", math(String.raw`M(\mathcal T(\varphi))`),
                        " に属することと両方 ", math(String.raw`M(\varphi)`), " に属することは同値であり（",
                        "参照用ノート「不採用経路: 反転対の辺集合」", "）、少なくとも一方が属することも同値である（",
                        "「動く辺の台の辺集合」の退避ノート", "）。よって ",
                        math(String.raw`D(\mathcal T(\varphi))=D(\varphi)`), " かつ ",
                        math(String.raw`E_{\mathrm{supp}}(\mathcal T(\varphi))=E_{\mathrm{supp}}(\varphi)`), " であり、",
                        "参照用ノート「不採用経路: 単純通過の辺集合」", " により ",
                        math(String.raw`E_1(\mathcal T(\varphi))=E_{\mathrm{supp}}(\varphi)\setminus D(\varphi)=E_1(\varphi)`),
                        " である。",
                      ]),
                      paragraph([
                        "最後に「とくに」を示す。", math(String.raw`\varphi\in\mathcal N_L(D,E)`),
                        " なら、第二・第四の主張と ", "退避したファイバーの定義", " により ",
                        math(String.raw`\mathcal T(\varphi)\in\mathcal N_L(D,E)`),
                        " である。第三の主張により経路反転は二回適用で元へ戻るので、",
                        math(String.raw`\mathcal N_L(D,E)`),
                        " からそれ自身への全単射である。全過程は有限集合の元の比較と写像の合成だけで閉じ、",
                        "実数体も複素数体も現れない。",
                      ]),
    ],
  },
  {
    id: "note_kac_ward_selection_even_subgraph_action_character_archived",
    targets: ["def_signed_even_subgraph_polynomial"],
    title: { text: "不採用経路: 選択集合への偶部分グラフの対称差作用" },
    body: [
      paragraph(["Pfaffian 経路で平方恒等式を閉じたため、選択集合の文字作用による直接比較は採らない。元の主張と証明を保存する。"]),
      paragraph(["元の主張:"]),
                      paragraph([
                        math(String.raw`L\ge1`), "、", math(String.raw`(a,b)\in\mathcal S`),
                        "（", ref("def_spin_structures"), "）とし、互いに素な辺集合 ",
                        math(String.raw`D,E\subseteq E_L`), " は ", math(String.raw`\operatorname{Even}_L(E)`),
                        "（", ref("def_even_edge_subset"), "）を満たすとする。任意の選択 ",
                        math(String.raw`C\in\mathcal C_L(D,E)`),
                        "（", "参照用ノート「不採用経路: 共通辺と単純通過辺を固定した偶部分グラフ対」", "）と、",
                        math(String.raw`\operatorname{Even}_L(H)`), " を満たす任意の部分集合 ",
                        math(String.raw`H\subseteq E`), " について、",
                      ]),
                      displayMath(String.raw`C\mathbin\triangle H\in\mathcal C_L(D,E)`),
                      paragraph([
                        "であり、符号指数（", "参照用ノート「不採用経路: 選択和の符号付き数え上げ表示」", "）は ",
                        math(String.raw`\mathbb Z`), " の合同式",
                      ]),
                      displayMath(String.raw`\vartheta^{a,b}_L(D,E;C\mathbin\triangle H)
\equiv\vartheta^{a,b}_L(D,E;C)
+\varepsilon_{L,\mathrm h}(E)\,\varepsilon_{L,\mathrm v}(H)
+\varepsilon_{L,\mathrm v}(E)\,\varepsilon_{L,\mathrm h}(H)\pmod 2`),
                      paragraph(["を満たす。とくに符号について"]),
                      displayMath(String.raw`(-1)^{\vartheta^{a,b}_L(D,E;C\mathbin\triangle H)}
=(-1)^{\vartheta^{a,b}_L(D,E;C)}\cdot
(-1)^{\varepsilon_{L,\mathrm h}(E)\varepsilon_{L,\mathrm v}(H)
+\varepsilon_{L,\mathrm v}(E)\varepsilon_{L,\mathrm h}(H)}`),
                      paragraph([
                        "が成り立ち、符号の変化は ", math(String.raw`C`), " に依らず ",
                        math(String.raw`H`), " だけで決まる。巻き付き偶奇 ",
                        math(String.raw`\varepsilon_{L,\mathrm h},\varepsilon_{L,\mathrm v}`), " は ",
                        ref("def_torus_winding_parities"),
                        " で定めた。元の主張は有限集合の演算と整数の合同だけで判定でき、実数体も複素数体も現れない。",
                      ]),
      paragraph(["元の証明:"]),
                      paragraph([
                        "この証明の中だけで ", math(String.raw`A:=D\cup C`), "、",
                        math(String.raw`B:=D\cup(E\setminus C)`), " と置き、",
                        math(String.raw`\alpha_{\mathrm h}:=\varepsilon_{L,\mathrm h}(A)`), "、",
                        math(String.raw`\alpha_{\mathrm v}:=\varepsilon_{L,\mathrm v}(A)`), "、",
                        math(String.raw`\beta_{\mathrm h}:=\varepsilon_{L,\mathrm h}(B)`), "、",
                        math(String.raw`\beta_{\mathrm v}:=\varepsilon_{L,\mathrm v}(B)`), "、",
                        math(String.raw`h_{\mathrm h}:=\varepsilon_{L,\mathrm h}(H)`), "、",
                        math(String.raw`h_{\mathrm v}:=\varepsilon_{L,\mathrm v}(H)`), "、",
                        math(String.raw`e_{\mathrm h}:=\varepsilon_{L,\mathrm h}(E)`), "、",
                        math(String.raw`e_{\mathrm v}:=\varepsilon_{L,\mathrm v}(E)`),
                        " と略記する。いずれも ", math(String.raw`\{0,1\}\subset\mathbb N`),
                        " に属する（", ref("def_torus_winding_parities"), "）。",
                      ]),
                      paragraph([
                        "準備として集合の等式を三つ置く。", math(String.raw`C\subseteq E`), "、",
                        math(String.raw`H\subseteq E`), "、", math(String.raw`D\cap E=\varnothing`),
                        " なので、辺 ", math(String.raw`e\in E_L`), " ごとの所属の場合分けにより",
                      ]),
                      displayMath(String.raw`C\mathbin\triangle H\subseteq E,\qquad
D\cup(C\mathbin\triangle H)=A\mathbin\triangle H,\qquad
E\setminus(C\mathbin\triangle H)=(E\setminus C)\mathbin\triangle H`),
                      paragraph([
                        "が成り立つ（対称差・合併・差はいずれも辺ごとの所属だけで決まり、",
                        math(String.raw`D`), " の辺は ", math(String.raw`C,H,E`),
                        " のどれにも属さない）。同じ辺ごとの所属の場合分けを ",
                        math(String.raw`E\setminus C`), " と ", math(String.raw`H`), " に適用すると ",
                        math(String.raw`D\cup\bigl((E\setminus C)\mathbin\triangle H\bigr)=B\mathbin\triangle H`),
                        " も従う。また ", math(String.raw`D`), " の辺は ", math(String.raw`E`),
                        " に属さず所属が変わらない一方、", math(String.raw`E`), " の辺では ",
                        math(String.raw`C`), " との所属が反転するので、同じ場合分けにより ",
                        math(String.raw`A\mathbin\triangle E=D\cup(C\mathbin\triangle E)=D\cup(E\setminus C)=B`),
                        " である。",
                      ]),
                      paragraph([
                        "次に偶性の保存を置く。", math(String.raw`X\subseteq E_L`), " が ",
                        math(String.raw`\operatorname{Even}_L(X)`),
                        " を満たすなら、各頂点 ", math(String.raw`v\in V_L`),
                        " で対称差では両方に属する辺の端点寄与が二度現れて法 2 で消えるので",
                      ]),
                      displayMath(String.raw`d_{X\mathbin\triangle H}(v)\bmod2
=\bigl(d_X(v)+d_H(v)\bigr)\bmod2
=0\quad\bigl(\because\ \blkref{def_edge_subset_incidence_count},\ \blkref{def_even_edge_subset}\text{ と }\operatorname{Even}_L(H)\bigr)`),
                      paragraph([
                        "となり ", math(String.raw`\operatorname{Even}_L(X\mathbin\triangle H)`),
                        " である。さらに、巻き付き偶奇の対称差加法性（",
                        "参照用ノート「不採用経路: 巻き付き偶奇の対称差加法性」",
                        "）を ", math(String.raw`B=A\mathbin\triangle E`), " へ適用して",
                      ]),
                      displayMath(String.raw`\beta_{\mathrm h}\equiv\alpha_{\mathrm h}+e_{\mathrm h}\pmod2,\qquad
\beta_{\mathrm v}\equiv\alpha_{\mathrm v}+e_{\mathrm v}\pmod2`),
                      paragraph([
                        "を得る。第一の主張を示す。", math(String.raw`C\in\mathcal C_L(D,E)`), " より ",
                        math(String.raw`\operatorname{Even}_L(A)`),
                        "（", "参照用ノート「不採用経路: 共通辺と単純通過辺を固定した偶部分グラフ対」", "）なので、偶性の保存により ",
                        math(String.raw`\operatorname{Even}_L(A\mathbin\triangle H)`),
                        " である。準備の等式 ",
                        math(String.raw`D\cup(C\mathbin\triangle H)=A\mathbin\triangle H`), " と ",
                        math(String.raw`C\mathbin\triangle H\subseteq E`), " から ",
                        math(String.raw`C\mathbin\triangle H\in\mathcal C_L(D,E)`),
                        "（", "参照用ノート「不採用経路: 共通辺と単純通過辺を固定した偶部分グラフ対」", "）である。",
                      ]),
                      paragraph(["第二の主張を示す。求めたい値から始める。"]),
                      displayMath(String.raw`\begin{aligned}
\vartheta^{a,b}_L(D,E;C\mathbin\triangle H)
&=\begin{aligned}[t]
&(1+a)\varepsilon_{L,\mathrm h}(A\mathbin\triangle H)+(1+b)\varepsilon_{L,\mathrm v}(A\mathbin\triangle H)
+\varepsilon_{L,\mathrm h}(A\mathbin\triangle H)\,\varepsilon_{L,\mathrm v}(A\mathbin\triangle H)\\
&+(1+a)\varepsilon_{L,\mathrm h}(B\mathbin\triangle H)+(1+b)\varepsilon_{L,\mathrm v}(B\mathbin\triangle H)
+\varepsilon_{L,\mathrm h}(B\mathbin\triangle H)\,\varepsilon_{L,\mathrm v}(B\mathbin\triangle H)
\end{aligned}
&&\bigl(\because\ \text{参照用ノート「不採用経路: 選択和の符号付き数え上げ表示」}\text{ の符号指数の定義と準備の二つの合併の等式}\bigr)\\
&\equiv\begin{aligned}[t]
&(1+a)(\alpha_{\mathrm h}+h_{\mathrm h})+(1+b)(\alpha_{\mathrm v}+h_{\mathrm v})
+(\alpha_{\mathrm h}+h_{\mathrm h})(\alpha_{\mathrm v}+h_{\mathrm v})\\
&+(1+a)(\beta_{\mathrm h}+h_{\mathrm h})+(1+b)(\beta_{\mathrm v}+h_{\mathrm v})
+(\beta_{\mathrm h}+h_{\mathrm h})(\beta_{\mathrm v}+h_{\mathrm v})
\end{aligned}\pmod2
&&\bigl(\because\ \text{参照用ノート「不採用経路: 巻き付き偶奇の対称差加法性」}\text{。合同式は }\mathbb Z\text{ の加法・乗法と両立する}\bigr)\\
&\equiv\vartheta^{a,b}_L(D,E;C)
+2\bigl((1+a)h_{\mathrm h}+(1+b)h_{\mathrm v}+h_{\mathrm h}h_{\mathrm v}\bigr)
+(\alpha_{\mathrm h}+\beta_{\mathrm h})h_{\mathrm v}+(\alpha_{\mathrm v}+\beta_{\mathrm v})h_{\mathrm h}\pmod2
&&\bigl(\because\ \text{展開して }\text{参照用ノート「不採用経路: 選択和の符号付き数え上げ表示」}\text{ の六項をまとめる。}\mathbb Z\text{ の分配則}\bigr)\\
&\equiv\vartheta^{a,b}_L(D,E;C)
+(2\alpha_{\mathrm h}+e_{\mathrm h})h_{\mathrm v}+(2\alpha_{\mathrm v}+e_{\mathrm v})h_{\mathrm h}\pmod2
&&\bigl(\because\ 2\text{ の倍数の消去と }\beta\equiv\alpha+e\text{ の二つの合同式}\bigr)\\
&\equiv\vartheta^{a,b}_L(D,E;C)+e_{\mathrm h}h_{\mathrm v}+e_{\mathrm v}h_{\mathrm h}\pmod2
&&\bigl(\because\ 2\text{ の倍数の消去}\bigr)
\end{aligned}`),
                      paragraph([
                        "最後の右辺は略記を戻せば主張の合同式そのものである。符号の等式は、この合同式の両辺を ",
                        math(String.raw`(-1)`), " の指数に入れると法 2 で等しい指数が同じ符号を与えることから従う。増分 ",
                        math(String.raw`e_{\mathrm h}h_{\mathrm v}+e_{\mathrm v}h_{\mathrm h}`), " は ",
                        math(String.raw`\alpha_{\mathrm h},\alpha_{\mathrm v}`),
                        " を含まないので ", math(String.raw`C`),
                        " に依らない。全過程は有限集合の演算と ", math(String.raw`\mathbb Z`),
                        " の合同だけで閉じ、実数体も複素数体も現れない。",
                      ]),
    ],
  },
  {
    id: "note_kac_ward_contact_pair_switchability_criterion_archived",
    targets: ["def_kac_ward_determinants"],
    title: { text: "不採用経路: 接触対の切り替え可能性の局所判定" },
    body: [
      paragraph(["Pfaffian 経路で平方恒等式を閉じたため、接触平滑化による直接比較は採らない。元の主張と証明を保存する。"]),
      paragraph(["元の主張:"]),

                      paragraph([
                        math(String.raw`\varphi\in\operatorname{Perm}_{\mathrm{nb}}(\vec E_L)`),
                        "（", "参照用ノート「不採用経路: 非後退置換の集合」", "）と、接触対 ",
                        math(String.raw`\{\vec e,\vec f\}\in\operatorname{Ct}(\varphi)`),
                        "（", "参照用ノート「不採用経路: 標準接触対の平滑化」", "）を取る。このとき ",
                        math(String.raw`\{\vec e,\vec f\}`), " が切り替え可能な接触対（",
                        "参照用ノート「不採用経路: 切り替え可能な接触の平滑化」", "）であることと、四つの不等式",
                      ]),
                      displayMath(String.raw`\varphi(\vec f)\ne\iota(\vec e),\qquad
\varphi(\vec e)\ne\iota(\vec f),\qquad
\varphi(\vec f)\ne\vec e,\qquad
\varphi(\vec e)\ne\vec f`),
                      paragraph([
                        "がすべて成り立つことは同値である（", math(String.raw`\iota`), " は ",
                        ref("def_edge_reversal"), "）。とくに、接触対が切り替え可能でないのは、",
                        "一方の辺の像が他方の辺の反転辺または他方の辺自身に一致する場合に限る。",
                      ]),
      paragraph(["元の証明:"]),

                      paragraph([
                        "参照用ノート「不採用経路: 標準接触対の平滑化」", " により ",
                        math(String.raw`\vec e,\vec f\in M(\varphi)`), "、",
                        math(String.raw`\vec e\ne\vec f`), "、",
                        math(String.raw`\operatorname{tgt}(\vec e)=\operatorname{tgt}(\vec f)`),
                        " である。", math(String.raw`\vec e\in M(\varphi)`), " すなわち ",
                        math(String.raw`\varphi(\vec e)\ne\vec e`),
                        "（", "参照用ノート「不採用経路: 動く辺の軌道族による分割」の置換が動かす向き付き辺の集合", "）なので、",
                        "参照用ノート「不採用経路: 非後退置換の集合」", " により ",
                        math(String.raw`\varphi(\vec e)\in\operatorname{Next}(\vec e)`), " であり、",
                        ref("def_nonbacktracking_successors"), " により ",
                        math(String.raw`\operatorname{src}(\varphi(\vec e))=\operatorname{tgt}(\vec e)`),
                        " である。同様に ",
                        math(String.raw`\operatorname{src}(\varphi(\vec f))=\operatorname{tgt}(\vec f)`),
                        " である。",
                      ]),
                      paragraph([
                        "参照用ノート「不採用経路: 切り替え可能な接触の平滑化」", " の三つの条件を順に見る。",
                        "第一の条件 ",
                        math(String.raw`\operatorname{tgt}(\vec e)=\operatorname{tgt}(\vec f)`),
                        " は仮定の接触そのものなので、常に成り立つ。第二の条件の一方の所属を同値変形する。",
                      ]),
                      displayMath(String.raw`\begin{aligned}
\varphi(\vec f)\in\operatorname{Next}(\vec e)
&\Longleftrightarrow
\operatorname{tgt}(\vec e)=\operatorname{src}(\varphi(\vec f))
\ \text{かつ}\ \varphi(\vec f)\ne\iota(\vec e)
&&\bigl(\because\ \blkref{def_nonbacktracking_successors}\bigr)\\
&\Longleftrightarrow
\varphi(\vec f)\ne\iota(\vec e)
&&\bigl(\because\ \operatorname{src}(\varphi(\vec f))=\operatorname{tgt}(\vec f)=\operatorname{tgt}(\vec e)\text{（冒頭の等式と仮定の接触）}\bigr)
\end{aligned}`),
                      paragraph([
                        math(String.raw`\vec e`), " と ", math(String.raw`\vec f`),
                        " を入れ替えて同じ変形を行うと、",
                        math(String.raw`\varphi(\vec e)\in\operatorname{Next}(\vec f)
\Longleftrightarrow\varphi(\vec e)\ne\iota(\vec f)`),
                        " である。第三の条件は ", math(String.raw`\varphi(\vec f)\ne\vec e`),
                        " かつ ", math(String.raw`\varphi(\vec e)\ne\vec f`),
                        " そのものである。したがって三つの条件の連言は四つの不等式の連言と同値である。",
                        "全過程は有限集合の元の比較だけで閉じ、実数体も複素数体も現れない。",
                      ]),
    ],
  },
  {
    id: "note_kac_ward_standard_contact_obstruction_doubled_edge_archived",
    targets: ["def_kac_ward_determinants"],
    title: { text: "不採用経路: 標準接触対の反転像の障害と反転対" },
    body: [
      paragraph(["Pfaffian 経路で平方恒等式を閉じたため、置換の接触平滑化による直接比較は採らない。元の主張と証明を保存する。"]),
      paragraph(["元の主張:"]),
                      paragraph([
                        math(String.raw`\varphi\in\operatorname{Perm}_{\mathrm{nb}}(\vec E_L)`),
                        "（", "参照用ノート「不採用経路: 非後退置換の集合」", "）が接触対を持ち、標準接触対 ",
                        math(String.raw`\{\vec e,\vec f\}:=\operatorname{ct}_{\min}(\varphi)`),
                        "（", "参照用ノート「不採用経路: 標準接触対の平滑化」", "）が、反転像による障害",
                      ]),
                      displayMath(String.raw`\varphi(\vec f)=\iota(\vec e)\quad\text{または}\quad
\varphi(\vec e)=\iota(\vec f)`),
                      paragraph(["を持つとする。このとき"]),
                      displayMath(String.raw`p(\vec e)\in D(\varphi)\quad\text{または}\quad p(\vec f)\in D(\varphi)`),
                      paragraph([
                        "であり、とくに ", math(String.raw`D(\varphi)\ne\varnothing`), " である。ここで台の辺への射影 ",
                        math(String.raw`p(e,d):=e`), " は ", ref("def_oriented_edges"), "、反転対の辺集合 ",
                        math(String.raw`D(\varphi)`), " は ", "参照用ノート「不採用経路: 反転対の辺集合」", " で定めた。したがってこの反転像による障害は、",
                        "反転対を含まないファイバーでは起こらない。全て有限集合の元と部分集合の比較だけで判定できる。",
                        "実数体も複素数体も現れない。",
                      ]),
      paragraph(["元の証明:"]),
                      paragraph([
                        "仮定の二場合を分ける。第一の場合 ", math(String.raw`\varphi(\vec f)=\iota(\vec e)`), " を取る。",
                      ]),
                      paragraph([
                        "もし ", math(String.raw`\iota(\vec e)\notin M(\varphi)`), " なら ", "参照用ノート「不採用経路: 動く辺の軌道族による分割」の置換が動かす向き付き辺の集合", " により ",
                        math(String.raw`\varphi(\iota(\vec e))=\iota(\vec e)=\varphi(\vec f)`), " である。置換の単射性（",
                        ref("def_row_permutation"), "）から ", math(String.raw`\iota(\vec e)=\vec f`), " となるが、これを仮定の等式へ代入すると ",
                        math(String.raw`\varphi(\vec f)=\vec f`), " となり ", math(String.raw`\vec f\in M(\varphi)`), " に反する。よって ",
                        math(String.raw`\iota(\vec e)\in M(\varphi)`), " である。", math(String.raw`\vec e\in M(\varphi)`),
                        " と合わせ、", "参照用ノート「不採用経路: 反転対の辺集合」", " により ", math(String.raw`p(\vec e)\in D(\varphi)`), " である。",
                      ]),
                      paragraph([
                        "第二の場合 ", math(String.raw`\varphi(\vec e)=\iota(\vec f)`), " も ", math(String.raw`\vec e`), " と ",
                        math(String.raw`\vec f`), " を入れ替えた同じ論法により ", math(String.raw`p(\vec f)\in D(\varphi)`), " を与える。",
                        "したがってどちらの場合にも主張の選言が成り立ち、", math(String.raw`D(\varphi)\ne\varnothing`), " である。",
                      ]),
    ],
  },

  {
    id: "note_kac_ward_selection_even_subgraph_simple_transitivity_archived",
    targets: ["def_kac_ward_determinants"],
    title: { text: "不採用経路: 非空な選択集合への偶部分グラフの単純推移的作用" },
    body: [
      paragraph(["Pfaffian 経路で平方恒等式を閉じたため、選択集合による直接比較は採らない。元の定義・主張・証明を保存する。"]),
      paragraph(["元の定義: 辺集合に含まれる偶部分グラフの有限集合"]),

                          paragraph([
                            math(String.raw`L\ge1`), " と辺集合 ", math(String.raw`E\subseteq E_L`),
                            " に対し、", math(String.raw`E`), " に含まれる偶部分グラフの有限集合を",
                          ]),
                          displayMath(String.raw`\mathcal H_L(E):=
\bigl\{\,H\subseteq E\ \bigm|\ \operatorname{Even}_L(H)\,\bigr\}`),
                          paragraph([
                            "と定める。偶部分グラフは ", ref("def_even_edge_subset"),
                            " で定めた。これは有限集合 ", math(String.raw`E`),
                            " の部分集合だけからなるので有限であり、実数体も複素数体も現れない。",
                          ]),
      paragraph(["元の主張: 非空な選択集合では偶部分グラフの対称差作用が単純推移的である"]),

                      paragraph([
                        math(String.raw`L\ge1`), " とし、互いに素な辺集合 ",
                        math(String.raw`D,E\subseteq E_L`), " は ",
                        math(String.raw`\operatorname{Even}_L(E)`), " を満たすとする。選択 ",
                        math(String.raw`C_0\in\mathcal C_L(D,E)`), " を任意に一つ固定すると、写像",
                      ]),
                      displayMath(String.raw`\tau_{C_0}:\mathcal H_L(E)\longrightarrow\mathcal C_L(D,E),
  \qquad \tau_{C_0}(H):=C_0\mathbin\triangle H`),
                      paragraph([
                        "は全単射である。したがって、選択集合が非空なら対称差作用は単純推移的である。",
                        "選択集合は ", "参照用ノート「不採用経路: 共通辺と単純通過辺を固定した偶部分グラフ対」", "、作用する有限集合は ",
                        "上の定義", " で定めた。全て有限集合の演算と ",
                        math(String.raw`\mathbb N`), " の偶奇だけで閉じる。",
                      ]),
      paragraph(["元の証明:"]),

                      paragraph([
                        "まず任意の ", math(String.raw`H\in\mathcal H_L(E)`), " について ",
                        math(String.raw`H\subseteq E`), " かつ ",
                        math(String.raw`\operatorname{Even}_L(H)`), " なので、",
                        "参照用ノート「選択集合への偶部分グラフの対称差作用」", " の第一の主張から ",
                        math(String.raw`C_0\mathbin\triangle H\in\mathcal C_L(D,E)`),
                        " であり、写像は定まる。",
                      ]),
                      paragraph([
                        "任意の ", math(String.raw`C\in\mathcal C_L(D,E)`), " を取り、",
                        math(String.raw`H_C:=C_0\mathbin\triangle C`), " と置く。",
                        math(String.raw`C_0,C\subseteq E`), " なので ", math(String.raw`H_C\subseteq E`),
                        " である。また ", math(String.raw`D\cap E=\varnothing`), " なので、辺ごとの所属の場合分けにより",
                      ]),
                      displayMath(String.raw`\begin{aligned}
  H_C&=C_0\mathbin\triangle C&&\bigl(\because\ H_C\text{ の定義}\bigr)\\
  &=\bigl(D\cup C_0\bigr)\mathbin\triangle\bigl(D\cup C\bigr)
  &&\bigl(\because\ D\cap E=\varnothing,\ C_0,C\subseteq E\text{ と辺ごとの所属の場合分け}\bigr)
  \end{aligned}`),
                      paragraph([
                        "である。", math(String.raw`D\cup C_0`), " と ", math(String.raw`D\cup C`),
                        " は選択集合の定義により偶部分グラフである。各頂点 ", math(String.raw`v\in V_L`),
                        " で共通する接辺の寄与は二度現れて法二で消えるので",
                      ]),
                      displayMath(String.raw`d_{H_C}(v)\bmod2
  =\bigl(d_{D\cup C_0}(v)+d_{D\cup C}(v)\bigr)\bmod2
  =0\qquad\bigl(\because\ \blkref{def_edge_subset_incidence_count},\ \blkref{def_even_edge_subset}\bigr)`),
                      paragraph([
                        "となり ", math(String.raw`H_C\in\mathcal H_L(E)`), " である。対称差の結合則と ",
                        math(String.raw`C_0\mathbin\triangle C_0=\varnothing`), " から",
                      ]),
                      displayMath(String.raw`\begin{aligned}
  \tau_{C_0}(H_C)&=C_0\mathbin\triangle H_C
  &&\bigl(\because\ \tau_{C_0}\text{ の定義}\bigr)\\
  &=C_0\mathbin\triangle(C_0\mathbin\triangle C)
  &&\bigl(\because\ H_C\text{ の定義}\bigr)\\
  &=C&&\bigl(\because\ \text{対称差の結合則と同じ集合の相殺}\bigr)
  \end{aligned}`),
                      paragraph([
                        "なので全射である。最後に ", math(String.raw`H_1,H_2\in\mathcal H_L(E)`),
                        " が ", math(String.raw`\tau_{C_0}(H_1)=\tau_{C_0}(H_2)`), " を満たすなら、両辺と ",
                        math(String.raw`C_0`), " の対称差を取り、同じ結合則と相殺を使って ",
                        math(String.raw`H_1=H_2`), " を得る。よって単射でもあり、全単射である。",
                      ]),
    ],
  },
  {
    id: "note_kac_ward_unswitchable_standard_pair_forces_doubled_edge_archived",
    targets: ["def_kac_ward_determinants"],
    title: { text: "不採用経路: 切り替え不能な標準接触対は反転対の辺を強制する" },
    body: [
      paragraph(["Pfaffian 経路で平方恒等式を閉じたため、置換の接触平滑化による直接比較は採らない。元の主張と証明を保存する。"]),
      paragraph(["元の主張:"]),

                      paragraph([
                        math(String.raw`L\ge2`), " とし、",
                        math(String.raw`\varphi\in\operatorname{Perm}_{\mathrm{nb}}(\vec E_L)`),
                        "（", "参照用ノート「不採用経路: 非後退置換の集合」", "）が接触対を持つとする。標準接触対 ",
                        math(String.raw`\{\vec e,\vec f\}:=\operatorname{ct}_{\min}(\varphi)`),
                        "（", "参照用ノート「不採用経路: 標準接触対の平滑化」", "）が切り替え可能な接触対（",
                        "参照用ノート「不採用経路: 切り替え可能な接触の平滑化」", "）でないならば、",
                      ]),
                      displayMath(String.raw`p(\vec e)\in D(\varphi)\quad\text{または}\quad p(\vec f)\in D(\varphi)`),
                      paragraph([
                        "であり、とくに ", math(String.raw`D(\varphi)\ne\varnothing`),
                        " である。台の辺への射影 ", math(String.raw`p(e,d):=e`), " は ",
                        ref("def_oriented_edges"), "、反転対の辺集合 ", math(String.raw`D(\varphi)`),
                        " は ", "参照用ノート「不採用経路: 反転対の辺集合」", " で定めた。対偶を言い換えると、",
                        math(String.raw`L\ge2`), " で ", math(String.raw`D(\varphi)=\varnothing`),
                        " なら、接触対を持つ任意の非後退置換の標準接触対は切り替え可能である。",
                        "全て有限集合の元と部分集合の比較だけで判定でき、実数体も複素数体も現れない。",
                      ]),
      paragraph(["元の証明:"]),

                      paragraph([
                        "参照用ノート「接触対の切り替え可能性の局所判定」", " により、",
                        math(String.raw`\{\vec e,\vec f\}`), " が切り替え可能でないことは、四つの等式",
                      ]),
                      displayMath(String.raw`\varphi(\vec f)=\iota(\vec e),\qquad
\varphi(\vec e)=\iota(\vec f),\qquad
\varphi(\vec f)=\vec e,\qquad
\varphi(\vec e)=\vec f`),
                      paragraph([
                        "の少なくとも一つが成り立つことと同値である（",
                        math(String.raw`\iota`), " は ", ref("def_edge_reversal"), "）。",
                      ]),
                      paragraph([
                        "まず、任意の向き付き辺 ", math(String.raw`\vec g=(g,d)\in\vec E_L`),
                        " の始点と終点が相異なることを示す。", ref("def_boundary_maps"),
                        " により、横向きの辺 ", math(String.raw`g`), " の二端点 ",
                        math(String.raw`\partial_0(g),\partial_1(g)`),
                        " は行番号が等しく列番号だけが ", math(String.raw`\bar1`),
                        " 異なり、縦向きの辺の二端点は列番号が等しく行番号だけが ",
                        math(String.raw`\bar1`), " 異なる。", math(String.raw`L\ge2`),
                        " のとき整数 ", math(String.raw`1-0=1`), " は ", math(String.raw`L`),
                        " の倍数でないので ", math(String.raw`\bar1\ne\bar0`),
                        "（", ref("def_residue_addition_notation"), "）であり、どちらの向きでも ",
                        math(String.raw`\partial_0(g)\ne\partial_1(g)`), " である。",
                        ref("def_oriented_edge_endpoints"), " により ",
                        math(String.raw`\{\operatorname{src}(\vec g),\operatorname{tgt}(\vec g)\}
=\{\partial_0(g),\partial_1(g)\}`),
                        " なので、", math(String.raw`\operatorname{src}(\vec g)\ne\operatorname{tgt}(\vec g)`),
                        " である。",
                      ]),
                      paragraph([
                        "次に、第三の等式 ", math(String.raw`\varphi(\vec f)=\vec e`),
                        " が起こらないことを示す。起こったと仮定する。",
                        "参照用ノート「不採用経路: 標準接触対の平滑化」", " により ",
                        math(String.raw`\vec f\in M(\varphi)`), " すなわち ",
                        math(String.raw`\varphi(\vec f)\ne\vec f`),
                        "（", "参照用ノート「不採用経路: 動く辺の軌道族による分割」の置換が動かす向き付き辺の集合", "）なので、",
                        "参照用ノート「不採用経路: 非後退置換の集合」", " により ",
                        math(String.raw`\varphi(\vec f)\in\operatorname{Next}(\vec f)`), " であり、",
                        ref("def_nonbacktracking_successors"), " により ",
                        math(String.raw`\operatorname{src}(\varphi(\vec f))=\operatorname{tgt}(\vec f)`),
                        " である。仮定の等式と接触 ",
                        math(String.raw`\operatorname{tgt}(\vec e)=\operatorname{tgt}(\vec f)`),
                        "（", "参照用ノート「不採用経路: 標準接触対の平滑化」", "）を代入すると ",
                        math(String.raw`\operatorname{src}(\vec e)=\operatorname{tgt}(\vec f)=\operatorname{tgt}(\vec e)`),
                        " となり、前段の始点と終点の相異に反する。よって ",
                        math(String.raw`\varphi(\vec f)\ne\vec e`), " である。",
                        math(String.raw`\vec e`), " と ", math(String.raw`\vec f`),
                        " を入れ替えた同じ論法により、第四の等式 ",
                        math(String.raw`\varphi(\vec e)=\vec f`), " も起こらない。",
                      ]),
                      paragraph([
                        "したがって第一または第二の等式、すなわち反転像による障害 ",
                        math(String.raw`\varphi(\vec f)=\iota(\vec e)`), " または ",
                        math(String.raw`\varphi(\vec e)=\iota(\vec f)`), " が成り立つ。",
                        "退避した「標準接触対の反転像の障害は反転対の辺を指し示す」", " により ",
                        math(String.raw`p(\vec e)\in D(\varphi)`), " または ",
                        math(String.raw`p(\vec f)\in D(\varphi)`), " であり、とくに ",
                        math(String.raw`D(\varphi)\ne\varnothing`), " である。",
                        "対偶の言い換えは命題論理による。全過程は有限集合の元の比較と整数の倍数判定だけで閉じる。",
                      ]),
    ],
  },
  {
    id: "note_kac_ward_selection_sum_character_evaluation_archived",
    targets: ["def_kac_ward_determinants"],
    title: { text: "不採用経路: 選択和は空性と巻き付き文字によって評価できる" },
    body: [
      paragraph(["Pfaffian 経路で平方恒等式を閉じたため、置換の位相寄与による直接比較は採らない。元の主張と証明を保存する。"]),
      paragraph(["元の主張:"]),
      paragraph([
                        math(String.raw`L\ge1`), "、", math(String.raw`(a,b)\in\mathcal S`),
                        " とし、互いに素な辺集合 ", math(String.raw`D,E\subseteq E_L`), " は ",
                        math(String.raw`\operatorname{Even}_L(E)`), " を満たすとする。選択集合が空なら",
                      ]),
      displayMath(String.raw`\mathcal U^{a,b}_L(D,E)=0`),
      paragraph([
                        "である。選択集合が空でなく ", math(String.raw`C_0\in\mathcal C_L(D,E)`),
                        " を一つ固定したとき、偶部分グラフ ", math(String.raw`H\in\mathcal H_L(E)`), " の符号を",
                      ]),
      displayMath(String.raw`\chi_E(H):=(-1)^{
\varepsilon_{L,\mathrm h}(E)\varepsilon_{L,\mathrm v}(H)
+\varepsilon_{L,\mathrm v}(E)\varepsilon_{L,\mathrm h}(H)}`),
      paragraph(["と置くと、", math(String.raw`\mathbb Z`), " の等式"]),
      displayMath(String.raw`\mathcal U^{a,b}_L(D,E)=
\begin{cases}
0,
&\exists H_0\in\mathcal H_L(E),\ \chi_E(H_0)=-1,\\[2mm]
(-1)^{\vartheta^{a,b}_L(D,E;C_0)}\,\lvert\mathcal H_L(E)\rvert,
&\forall H\in\mathcal H_L(E),\ \chi_E(H)=1
\end{cases}`),
      paragraph([
                        "が成り立つ。選択和と符号指数は ", "参照用ノート「不採用経路: 共通辺と単純通過辺を固定した符号付き選択和」", " と ",
                        "参照用ノート「不採用経路: 選択和の符号付き数え上げ表示」", " で定めた。したがって選択和は有限集合の空性、",
                        "巻き付き偶奇、有限集合の元数だけで決まり、実数体も複素数体も現れない。",
                      ]),
      paragraph(["元の証明:"]),
      paragraph(["選択集合が空なら、選択和の定義の添字集合が空なので"]),
      displayMath(String.raw`\mathcal U^{a,b}_L(D,E)=0
\qquad\bigl(\because\ \text{参照用ノート「不採用経路: 共通辺と単純通過辺を固定した符号付き選択和」}\text{ の空和}\bigr)`),
      paragraph([
                        "である。以下、選択集合は空でなく ",
                        math(String.raw`C_0`), " を固定する。", "退避した「偶部分グラフ作用の単純推移性」",
                        " の全単射で有限和の添字を取り替え、", "参照用ノート「選択集合への偶部分グラフの対称差作用」",
                        " の符号の等式を各項へ適用すると",
                      ]),
      displayMath(String.raw`\begin{aligned}
\mathcal U^{a,b}_L(D,E)
&=\sum_{C\in\mathcal C_L(D,E)}(-1)^{\vartheta^{a,b}_L(D,E;C)}
&&\bigl(\because\ \text{参照用ノート「不採用経路: 共通辺と単純通過辺を固定した符号付き選択和」}\bigr)\\
&=\sum_{H\in\mathcal H_L(E)}(-1)^{\vartheta^{a,b}_L(D,E;C_0\mathbin\triangle H)}
&&\bigl(\because\ \text{退避した「偶部分グラフ作用の単純推移性」}\text{ による添字の取り替え}\bigr)\\
&=(-1)^{\vartheta^{a,b}_L(D,E;C_0)}
\sum_{H\in\mathcal H_L(E)}\chi_E(H)
&&\bigl(\because\ \text{参照用ノート「選択集合への偶部分グラフの対称差作用」}\text{ の符号の等式}\bigr)
\end{aligned}`),
      paragraph([
                        "まず ", math(String.raw`H_0\in\mathcal H_L(E)`), " が ",
                        math(String.raw`\chi_E(H_0)=-1`), " を満たすとする。任意の ",
                        math(String.raw`H\in\mathcal H_L(E)`), " に対し ",
                        math(String.raw`H\mathbin\triangle H_0`), " は ", math(String.raw`E`),
                        " に含まれ、各頂点で二つの偶次数の和を法二で取るので再び ",
                        math(String.raw`\mathcal H_L(E)`), " に属する。写像 ",
                        math(String.raw`H\mapsto H\mathbin\triangle H_0`),
                        " は同じ集合との対称差を二度取ると元へ戻るため全単射である。巻き付き偶奇の対称差加法性（",
                        "参照用ノート「不採用経路: 巻き付き偶奇の対称差加法性」", "）により",
                      ]),
      displayMath(String.raw`\begin{aligned}
\chi_E(H\mathbin\triangle H_0)
&=\chi_E(H)\,\chi_E(H_0)
&&\bigl(\because\ \text{参照用ノート「不採用経路: 巻き付き偶奇の対称差加法性」}\text{ と }(-1)^{r+s}=(-1)^r(-1)^s\bigr)\\
&=-\chi_E(H)
&&\bigl(\because\ \chi_E(H_0)=-1\bigr)
\end{aligned}`),
      paragraph(["である。よって添字をこの全単射で取り替えると"]),
      displayMath(String.raw`\begin{aligned}
\sum_{H\in\mathcal H_L(E)}\chi_E(H)
&=\sum_{H\in\mathcal H_L(E)}\chi_E(H\mathbin\triangle H_0)
&&\bigl(\because\ \text{有限和の添字の全単射による取り替え}\bigr)\\
&=-\sum_{H\in\mathcal H_L(E)}\chi_E(H)
&&\bigl(\because\ \chi_E(H\mathbin\triangle H_0)=-\chi_E(H)\bigr)\\
&=0
&&\bigl(\because\ \mathbb Z\text{ の四則}\bigr)
\end{aligned}`),
      paragraph([
                        "を得て、最初の鎖から選択和は零である。一方、全ての ",
                        math(String.raw`H\in\mathcal H_L(E)`), " について ", math(String.raw`\chi_E(H)=1`),
                        " なら、有限集合上の定数和により",
                      ]),
      displayMath(String.raw`\begin{aligned}
\mathcal U^{a,b}_L(D,E)
&=(-1)^{\vartheta^{a,b}_L(D,E;C_0)}
\sum_{H\in\mathcal H_L(E)}1
&&\bigl(\because\ \chi_E(H)=1\bigr)\\
&=(-1)^{\vartheta^{a,b}_L(D,E;C_0)}\,\lvert\mathcal H_L(E)\rvert
&&\bigl(\because\ \text{有限集合上の定数和}\bigr)
\end{aligned}`),
      paragraph([
                        "となる。", math(String.raw`\chi_E(H)`), " は常に ", math(String.raw`\{-1,1\}`),
                        " の一方なので、二つの場合は全てを尽くす。",
                      ]),
    ],
  },
  {
    id: "note_kac_ward_doubled_edge_free_fiber_phase_reduction_archived",
    targets: ["def_kac_ward_determinants"],
    title: { text: "不採用経路: 反転対の無いファイバーの位相寄与の簡約" },
    body: [
      paragraph(["Pfaffian 経路で平方恒等式を閉じたため、置換の位相寄与による直接比較は採らない。元の主張と証明を保存する。"]),
      paragraph(["元の主張:"]),
                      paragraph([
                        math(String.raw`L\ge2`), "、", math(String.raw`(a,b)\in\mathcal S`),
                        "（", ref("def_spin_structures"), "）とし、辺集合 ",
                        math(String.raw`E\subseteq E_L`), " は ", math(String.raw`\operatorname{Even}_L(E)`),
                        "（", ref("def_even_edge_subset"), "）を満たすとする。このとき ",
                        math(String.raw`\overline{\mathbb Q}`), " の等式",
                      ]),
                      displayMath(String.raw`\begin{aligned}
\mathcal K^{a,b}_L(\varnothing,E)
&=\sum_{\substack{\varphi\in\mathcal N_L(\varnothing,E)\\N_{\mathrm{ct}}(\varphi)=0}}
\mathcal W^{a,b}_L(\varphi)
+\sum_{\varphi\in\mathcal N_L(\varnothing,E)\cap\mathcal A_L^{(-4)}}
\mathcal W^{a,b}_L(\varphi)\\
&\quad+\sum_{\varphi\in\mathcal N_L(\varnothing,E)\cap\mathcal A_L^{(4)}}
\mathcal W^{a,b}_L(\varphi)
\end{aligned}`),
                      paragraph([
                        "が成り立つ。ファイバーの位相付き寄与は ", "参照用ノート「不採用経路: ファイバーの位相付き寄与」",
                        "、置換一つの位相寄与は ", "参照用ノート「不採用経路: 非後退置換一つの位相寄与」",
                        "、接触対の個数は ", "参照用ノート「不採用経路: 置換の接触対の個数」",
                        "、回転差が正負四である二集合は ", "参照用ノート「不採用経路: 標準対平滑化の非位相反転部分集合への制限」の定義",
                        " で定めた。全て有限集合上の有限和であり、実数体も複素数体も現れない。",
                      ]),
      paragraph(["元の証明:"]),
                      paragraph([
                        math(String.raw`\varphi\in\mathcal N_L(\varnothing,E)`), " を取る。",
                        math(String.raw`N_{\mathrm{ct}}(\varphi)=0`), " でなければ接触対を持つ。さらに ",
                        math(String.raw`D(\varphi)=\varnothing`), " なので、",
                        "退避した主張「切り替え不能な標準接触対は反転対の辺を強制する」の対偶により標準接触対は切り替え可能であり、",
                        math(String.raw`\varphi\in\mathcal A_L`), "（", "参照用ノート「不採用経路: 標準接触対の平滑化」",
                        "）である。", "参照用ノート「不採用経路: 標準対平滑化の非位相反転部分集合への制限」の定義", " により ",
                        math(String.raw`\mathcal A_L`), " は ", math(String.raw`\mathcal B_L`),
                        " と ", math(String.raw`\mathcal A_L^{(-4)}`), " と ",
                        math(String.raw`\mathcal A_L^{(4)}`), " の互いに素な合併である。したがって ",
                        math(String.raw`\mathcal N_L(\varnothing,E)`), " は、主張の右辺に現れる三集合と ",
                        math(String.raw`\mathcal N_L(\varnothing,E)\cap\mathcal B_L`),
                        " の互いに素な合併である。",
                      ]),
                      paragraph([
                        "参照用ノート「不採用経路: 標準対平滑化は位相反転部分集合の上で符号反転対合である」", " により、標準対平滑化 ",
                        math(String.raw`S`), " は ", math(String.raw`\mathcal B_L`),
                        " 上の不動点の無い対合であり、各ファイバーを保ち、位相寄与の符号を反転する。ゆえに ",
                        math(String.raw`\mathcal N_L(\varnothing,E)\cap\mathcal B_L`),
                        " も ", math(String.raw`S`), " で保たれ、その元は二元軌道 ",
                        math(String.raw`\{\varphi,S(\varphi)\}`), " に互いに素に分かれる。各二元軌道について",
                      ]),
                      displayMath(String.raw`\begin{aligned}
\mathcal W^{a,b}_L(\varphi)+\mathcal W^{a,b}_L(S(\varphi))
&=\mathcal W^{a,b}_L(\varphi)-\mathcal W^{a,b}_L(\varphi)
&&\bigl(\because\ \text{参照用ノート「不採用経路: 標準対平滑化は位相反転部分集合の上で符号反転対合である」}\bigr)\\
&=0
&&\bigl(\because\ \overline{\mathbb Q}\text{ の四則}\bigr)
\end{aligned}`),
                      paragraph([
                        "なので、この部分集合にわたる有限和は零である。", "参照用ノート「不採用経路: ファイバーの位相付き寄与」",
                        " の有限和を冒頭の互いに素な合併で分け、この零和を除けば主張の等式を得る。",
                        "全過程は有限集合の分割と代数的数の有限加法だけで閉じる。",
                      ]),
    ],
  },
  {
    id: "note_kac_ward_doubled_edge_fiber_phase_reduction_archived",
    targets: ["def_kac_ward_determinants"],
    title: { text: "不採用経路: 反転対を持つファイバーの位相寄与の簡約" },
    body: [
      paragraph(["Pfaffian 経路で平方恒等式を閉じたため、置換の位相寄与による直接比較は採らない。元の主張と証明を保存する。"]),
      paragraph(["元の主張:"]),

                      paragraph([
                        math(String.raw`L\ge1`), "、", math(String.raw`(a,b)\in\mathcal S`),
                        "（", ref("def_spin_structures"), "）とし、辺集合 ",
                        math(String.raw`D,E\subseteq E_L`), " は ",
                        math(String.raw`D\ne\varnothing`), "、",
                        math(String.raw`D\cap E=\varnothing`), " かつ ",
                        math(String.raw`\operatorname{Even}_L(E)`),
                        "（", ref("def_even_edge_subset"), "）を満たすとする。このとき ",
                        math(String.raw`\overline{\mathbb Q}`), " の等式",
                      ]),
                      displayMath(String.raw`\begin{aligned}
\mathcal K^{a,b}_L(D,E)
&=\sum_{\substack{\varphi\in\mathcal N_L(D,E)\\N_{\mathrm{ct}}(\varphi)=0}}
\mathcal W^{a,b}_L(\varphi)
+\sum_{\varphi\in\mathcal N_L(D,E)\cap\mathcal A_L^{(-4)}}
\mathcal W^{a,b}_L(\varphi)\\
&\quad+\sum_{\varphi\in\mathcal N_L(D,E)\cap\mathcal A_L^{(4)}}
\mathcal W^{a,b}_L(\varphi)
+\sum_{\varphi\in\mathcal N_L(D,E)\cap\mathcal R_L}
\mathcal W^{a,b}_L(\varphi)
\end{aligned}`),
                      paragraph([
                        "が成り立つ。ファイバーの位相付き寄与は ", "参照用ノート「不採用経路: ファイバーの位相付き寄与」",
                        "、置換一つの位相寄与は ", "参照用ノート「不採用経路: 非後退置換一つの位相寄与」",
                        "、接触対の個数は ", "参照用ノート「不採用経路: 置換の接触対の個数」",
                        "、回転差が正負四である二集合は ", "参照用ノート「不採用経路: 標準対平滑化の非位相反転部分集合への制限」の定義",
                        "、標準対が切り替え不能な置換の集合は ", "参照用ノート「不採用経路: 標準対が切り替え不能な置換の集合」",
                        " で定めた。元の主張は有限集合上の有限和だけを用い、実数体も複素数体も現れない。",
                      ]),
      paragraph(["元の証明:"]),

                      paragraph([
                        "仮定 ", math(String.raw`D\ne\varnothing`),
                        " は以下の議論では使わない。辺長が 2 以上の反転対の無いファイバーについては ",
                        "退避した「反転対の無いファイバーの位相寄与の簡約」",
                        " が第四の和の無い形を示している。本主張の議論自体は辺長 1 も扱う。",
                      ]),
                      paragraph([
                        math(String.raw`\varphi\in\mathcal N_L(D,E)`), " を取る。",
                        math(String.raw`N_{\mathrm{ct}}(\varphi)=0`), " でなければ ",
                        math(String.raw`N_{\mathrm{ct}}(\varphi)\ge1`), " であり、",
                        math(String.raw`\varphi\in\mathcal A_L`), " と ",
                        math(String.raw`\varphi\in\mathcal R_L`),
                        "（", "参照用ノート「不採用経路: 標準対が切り替え不能な置換の集合」",
                        "）のちょうど一方が成り立つ。", "参照用ノート「不採用経路: 標準対平滑化の非位相反転部分集合への制限」の定義",
                        " により ", math(String.raw`\mathcal A_L`), " は ", math(String.raw`\mathcal B_L`),
                        " と ", math(String.raw`\mathcal A_L^{(-4)}`), " と ",
                        math(String.raw`\mathcal A_L^{(4)}`), " の互いに素な合併である。したがって ",
                        math(String.raw`\mathcal N_L(D,E)`), " は、主張の右辺に現れる四集合と ",
                        math(String.raw`\mathcal N_L(D,E)\cap\mathcal B_L`),
                        " の互いに素な合併である。",
                      ]),
                      paragraph([
                        "参照用ノート「不採用経路: 標準対平滑化は位相反転部分集合の上で符号反転対合である」", " により、標準対平滑化 ",
                        math(String.raw`S`), " は ", math(String.raw`\mathcal B_L`),
                        " 上の不動点の無い対合であり、元の証明では各ファイバーを保ち、位相寄与の符号を反転する。ゆえに ",
                        math(String.raw`\mathcal N_L(D,E)\cap\mathcal B_L`),
                        " も ", math(String.raw`S`), " で保たれ、その元は二元軌道 ",
                        math(String.raw`\{\varphi,S(\varphi)\}`), " に互いに素に分かれる。各二元軌道について",
                      ]),
                      displayMath(String.raw`\begin{aligned}
\mathcal W^{a,b}_L(\varphi)+\mathcal W^{a,b}_L(S(\varphi))
&=\mathcal W^{a,b}_L(\varphi)-\mathcal W^{a,b}_L(\varphi)
&&\bigl(\because\ \text{参照用ノート「不採用経路: 標準対平滑化は位相反転部分集合の上で符号反転対合である」}\bigr)\\
&=0
&&\bigl(\because\ \overline{\mathbb Q}\text{ の四則}\bigr)
\end{aligned}`),
                      paragraph([
                        "なので、この部分集合にわたる有限和は零である。", "参照用ノート「不採用経路: ファイバーの位相付き寄与」",
                        " の有限和を冒頭の互いに素な合併で分け、この零和を除けば元の主張の等式を得る。",
                        "この退避した論法は有限集合の分割と代数的数の有限加法だけで閉じる。",
                      ]),
    ],
  },
  {
    id: "note_kac_ward_path_reversal_phase_conjugation_archived",
    targets: ["def_kac_ward_determinants"],
    title: { text: "不採用経路: 経路反転による位相寄与の共役" },
    body: [
      paragraph(["Pfaffian 経路で平方恒等式を閉じたため、経路反転による置換の位相寄与の直接比較は採らない。元の主張と証明を保存する。"]),
      paragraph(["元の主張:"]),

                      paragraph([
                        math(String.raw`L\ge1`), "、", math(String.raw`(a,b)\in\mathcal S`),
                        "（", ref("def_spin_structures"), "）とし、",
                        math(String.raw`\varphi\in\operatorname{Perm}_{\mathrm{nb}}(\vec E_L)`),
                        " を取る。このとき ", math(String.raw`\overline{\mathbb Q}`), " の等式",
                      ]),
                      displayMath(String.raw`\mathcal W^{a,b}_L\bigl(\mathcal T(\varphi)\bigr)
=\zeta_8^{-2\Theta(\varphi)}\,\mathcal W^{a,b}_L(\varphi)`),
                      paragraph([
                        "が成り立つ。経路反転は ", "参照用ノート「不採用経路: 置換の経路反転」",
                        "、一歩回転数の総和は ", "参照用ノート「不採用経路: 非後退置換の一歩回転数の総和」",
                        "、位相寄与は ", "参照用ノート「不採用経路: 非後退置換一つの位相寄与」",
                        " で定めた。全て有限集合上の有限積・有限和と代数的数の整数冪だけで閉じ、実数体も複素数体も現れない。",
                      ]),

      paragraph(["元の証明:"]),

                      paragraph([
                        math(String.raw`C\in\mathcal C(\varphi)`), " を取る。写像 ",
                        math(String.raw`\vec h\mapsto\iota(\vec h)`), " は ",
                        ref("claim_reversal_is_involution"), " により ", math(String.raw`C`), " から ",
                        math(String.raw`\iota(C):=\{\iota(\vec h)\mid\vec h\in C\}`),
                        " への全単射である。任意の ", math(String.raw`\vec h\in C`), " について",
                      ]),
                      displayMath(String.raw`\begin{aligned}
\mathcal T(\varphi)\bigl(\iota(\varphi(\vec h))\bigr)
&=\iota\Bigl(\varphi^{-1}\bigl(\iota(\iota(\varphi(\vec h)))\bigr)\Bigr)
&&\bigl(\because\ \text{参照用ノート「不採用経路: 置換の経路反転」}\bigr)\\
&=\iota\bigl(\varphi^{-1}(\varphi(\vec h))\bigr)
&&\bigl(\because\ \blkref{claim_reversal_is_involution}\bigr)\\
&=\iota(\vec h)
&&\bigl(\because\ \varphi^{-1}\circ\varphi\text{ は恒等写像}\bigr)
\end{aligned}`),
                      paragraph([
                        "である。", math(String.raw`\varphi`), " は ", math(String.raw`C`),
                        " をそれ自身へ全単射で写すので、これは ", math(String.raw`\mathcal T(\varphi)`),
                        " が ", math(String.raw`\iota(C)`), " を逆順に巡回することを示す。",
                        "参照用ノート「不採用経路: 動く辺の軌道族による分割」の動く辺の軌道族による分割", " と ", "参照用ノート「不採用経路: 経路反転による非後退置換ファイバーの保存」",
                        " により、", math(String.raw`C\mapsto\iota(C)`), " は ",
                        math(String.raw`\mathcal C(\varphi)`), " から ",
                        math(String.raw`\mathcal C(\mathcal T(\varphi))`), " への全単射である。",
                      ]),
                      paragraph([
                        "次に一つの軌道の遷移成分の積を比較する。有限積の添字を ",
                        math(String.raw`\vec g=\iota(\varphi(\vec h))`), " で付け替える。",
                        ref("claim_reversal_direction_shift"), " と ", ref("def_step_turning"), " の三つの場合から",
                      ]),
                      displayMath(String.raw`\begin{aligned}
\tau\bigl(\iota(\varphi(\vec h)),\iota(\vec h)\bigr)
&=-\tau\bigl(\vec h,\varphi(\vec h)\bigr)
&&\bigl(\because\ \blkref{claim_reversal_direction_shift},\ \blkref{def_step_turning}\text{ の三つの場合}\bigr).
\end{aligned}`),
                      paragraph([
                        "である。また切断線偶奇は向きに依らない（", ref("def_seam_parities"),
                        "）ので ", math(String.raw`\varepsilon_{a,b}(\iota(\vec h))=\varepsilon_{a,b}(\vec h)`),
                        " である。したがって、求めたい積から始めると",
                      ]),
                      displayMath(String.raw`\begin{aligned}
\prod_{\vec g\in\iota(C)}M^{a,b}_{\vec g,\mathcal T(\varphi)(\vec g)}
&=\prod_{\vec h\in C}M^{a,b}_{\iota(\varphi(\vec h)),\iota(\vec h)}
&&\bigl(\because\ \vec h\mapsto\iota(\varphi(\vec h))\text{ による有限積の添字の付け替え}\bigr)\\
&=\prod_{\vec h\in C}\varepsilon_{a,b}(\iota(\vec h))\,
\zeta_8^{\,\tau(\iota(\varphi(\vec h)),\iota(\vec h))}
&&\bigl(\because\ \blkref{def_kac_ward_transition_matrices},\ \text{参照用ノートの元の主張「回転位相は一歩の回転数の冪である」}\bigr)\\
&=\prod_{\vec h\in C}\varepsilon_{a,b}(\vec h)\,
\zeta_8^{-\tau(\vec h,\varphi(\vec h))}
&&\bigl(\because\ \text{上のねじれ符号の不変性と一歩回転数の反転}\bigr)\\
&=\zeta_8^{-2\sum_{\vec h\in C}\tau(\vec h,\varphi(\vec h))}
\prod_{\vec h\in C}\varepsilon_{a,b}(\varphi(\vec h))\,
\zeta_8^{\,\tau(\vec h,\varphi(\vec h))}
&&\bigl(\because\ \varphi:C\to C\text{ によるねじれ符号の有限積の添字の付け替えと指数法則}\bigr)\\
&=\zeta_8^{-2\sum_{\vec h\in C}\tau(\vec h,\varphi(\vec h))}
\prod_{\vec h\in C}M^{a,b}_{\vec h,\varphi(\vec h)}
&&\bigl(\because\ \blkref{def_kac_ward_transition_matrices},\ \text{参照用ノートの元の主張「回転位相は一歩の回転数の冪である」}\bigr)
\end{aligned}`),
                      paragraph([
                        "最後に軌道全体の有限積を取る。",
                      ]),
                      displayMath(String.raw`\begin{aligned}
\mathcal W^{a,b}_L\bigl(\mathcal T(\varphi)\bigr)
&=\prod_{C\in\mathcal C(\varphi)}
\left(-\prod_{\vec g\in\iota(C)}M^{a,b}_{\vec g,\mathcal T(\varphi)(\vec g)}\right)
&&\bigl(\because\ \text{参照用ノート「不採用経路: 非後退置換一つの位相寄与」}\text{ と上の軌道族の全単射}\bigr)\\
&=\prod_{C\in\mathcal C(\varphi)}
\left(-\zeta_8^{-2\sum_{\vec h\in C}\tau(\vec h,\varphi(\vec h))}
\prod_{\vec h\in C}M^{a,b}_{\vec h,\varphi(\vec h)}\right)
&&\bigl(\because\ \text{一つの軌道について示した積の等式}\bigr)\\
&=\zeta_8^{-2\sum_{\vec h\in M(\varphi)}\tau(\vec h,\varphi(\vec h))}
\prod_{C\in\mathcal C(\varphi)}
\left(-\prod_{\vec h\in C}M^{a,b}_{\vec h,\varphi(\vec h)}\right)
&&\bigl(\because\ \text{参照用ノート「不採用経路: 動く辺の軌道族による分割」の動く辺の軌道族による分割}\text{ と有限積の指数法則}\bigr)\\
&=\zeta_8^{-2\Theta(\varphi)}\,\mathcal W^{a,b}_L(\varphi)
&&\bigl(\because\ \text{参照用ノート「不採用経路: 非後退置換の一歩回転数の総和」},\ \text{参照用ノート「不採用経路: 非後退置換一つの位相寄与」}\bigr)
\end{aligned}`),
                      paragraph([
                        "全過程は有限集合上の添字の全単射、整数の有限和、代数的数の有限積と整数冪だけで閉じ、実数体も複素数体も現れない。",
                      ]),

    ],
  },
  {
    id: "note_kac_ward_phase_contribution_signed_rotation_power_archived",
    targets: ["def_kac_ward_determinants"],
    title: { text: "不採用経路: 位相寄与の符号付き回転位相冪" },
    body: [
      paragraph(["Pfaffian 経路で平方恒等式を閉じたため、置換の位相寄与を使う直接比較は採らない。元の主張と証明を保存する。"]),
      paragraph(["元の主張:"]),
                          paragraph([
                            "任意の ", math(String.raw`(a,b)\in\mathcal S`),
                            "（", ref("def_spin_structures"), "）と ",
                            math(String.raw`\varphi\in\operatorname{Perm}_{\mathrm{nb}}(\vec E_L)`),
                            "（", "参照用ノート「不採用経路: 非後退置換の集合」", "）について、",
                          ]),
                          displayMath(String.raw`\mathcal W^{a,b}_L(\varphi)\cdot\zeta_8^{-\Theta(\varphi)}
\in\{-1,1\}`),
                          paragraph([
                            "が成り立つ。位相寄与は ", "参照用ノート「不採用経路: 非後退置換一つの位相寄与」",
                            "、一歩回転数の総和は ", "参照用ノート「不採用経路: 非後退置換の一歩回転数の総和」",
                            " で定めた。", math(String.raw`\zeta_8^4=-1`), " から ",
                            math(String.raw`\zeta_8\ne0`), " なので、負の指数の冪は体 ",
                            math(String.raw`\overline{\mathbb Q}`), " の逆元により定まる。",
                            "とくに ", math(String.raw`\mathcal W^{a,b}_L(\varphi)\ne0`), " である。",
                          ]),
      paragraph(["元の証明:"]),
                          paragraph([
                            "位相寄与を回転位相の冪へ書き直す。求めたい積から始めると",
                          ]),
                          displayMath(String.raw`\begin{aligned}
\mathcal W^{a,b}_L(\varphi)
&=\prod_{C\in\mathcal C(\varphi)}
\left(-\prod_{\vec g\in C}M^{a,b}_{\vec g,\varphi(\vec g)}\right)
&&\bigl(\because\ \text{参照用ノート「不採用経路: 非後退置換一つの位相寄与」}\bigr)\\
&=(-1)^{\lvert\mathcal C(\varphi)\rvert}
\prod_{C\in\mathcal C(\varphi)}\prod_{\vec g\in C}M^{a,b}_{\vec g,\varphi(\vec g)}
&&\bigl(\because\ \overline{\mathbb Q}\text{ の積の可換性と結合性で }-1\text{ の因子をまとめた}\bigr)\\
&=(-1)^{\lvert\mathcal C(\varphi)\rvert}
\prod_{\vec g\in M(\varphi)}M^{a,b}_{\vec g,\varphi(\vec g)}
&&\bigl(\because\ \text{参照用ノート「不採用経路: 動く辺の軌道族による分割」の動く辺の軌道族による分割}\text{ の非交和による有限積の分割}\bigr)\\
&=(-1)^{\lvert\mathcal C(\varphi)\rvert}
\prod_{\vec g\in M(\varphi)}\varepsilon_{a,b}\bigl(\varphi(\vec g)\bigr)\,
\zeta_8^{\,\tau(\vec g,\varphi(\vec g))}
&&\bigl(\because\ \blkref{def_kac_ward_transition_matrices},\ \text{参照用ノートの元の主張「回転位相は一歩の回転数の冪である」}\text{（}\vec g\in M(\varphi)\text{ なら }\varphi(\vec g)\in\operatorname{Next}(\vec g)\text{）}\bigr)\\
&=(-1)^{\lvert\mathcal C(\varphi)\rvert}
\left(\prod_{\vec g\in M(\varphi)}\varepsilon_{a,b}\bigl(\varphi(\vec g)\bigr)\right)
\zeta_8^{\,\Theta(\varphi)}
&&\bigl(\because\ \overline{\mathbb Q}\text{ の積の並べ替えと指数法則、}\text{参照用ノート「不採用経路: 非後退置換の一歩回転数の総和」}\bigr)
\end{aligned}`),
                          paragraph([
                            "である。両辺に ", math(String.raw`\zeta_8^{-\Theta(\varphi)}`),
                            " を掛けると（", math(String.raw`\zeta_8^4=-1`), " から ",
                            math(String.raw`\zeta_8\ne0`), " なので逆元は存在する）、",
                          ]),
                          displayMath(String.raw`\mathcal W^{a,b}_L(\varphi)\cdot\zeta_8^{-\Theta(\varphi)}
=(-1)^{\lvert\mathcal C(\varphi)\rvert}
\prod_{\vec g\in M(\varphi)}\varepsilon_{a,b}\bigl(\varphi(\vec g)\bigr)
\qquad\bigl(\because\ \overline{\mathbb Q}\text{ の逆元と指数法則}\bigr)`),
                          paragraph([
                            "右辺は ", math(String.raw`(-1)^{\lvert\mathcal C(\varphi)\rvert}\in\{-1,1\}`),
                            " と、", ref("def_spin_structures"), " による ",
                            math(String.raw`\varepsilon_{a,b}(\varphi(\vec g))\in\{-1,1\}`),
                            " の有限個の積である。", math(String.raw`\{-1,1\}`),
                            " は整数の積で閉じるので、右辺は ", math(String.raw`\{-1,1\}`),
                            " に属する。とくに零でないから ",
                            math(String.raw`\mathcal W^{a,b}_L(\varphi)\ne0`),
                            " である。全過程は有限集合上の有限積と ",
                            math(String.raw`\overline{\mathbb Q}`),
                            " の四則だけで閉じ、実数体も複素数体も現れない。",
                          ]),
    ],
  },
  {
    id: "note_kac_ward_even_subgraph_pair_stratified_count_archived",
    targets: ["def_even_edge_subset"],
    title: { text: "不採用経路: 偶部分グラフ順序対の母関数の層別" },
    body: [
      paragraph(["Pfaffian 経路で平方恒等式を閉じたため、偶部分グラフ順序対の母関数による直接比較は採らない。元の主張と証明を保存する。"]),
      paragraph(["元の主張:"]),
                      paragraph([math(String.raw`L\ge1`), " とする。このとき ", math(String.raw`\mathbb{Z}[x]`), " の等式"]),
                      displayMath(String.raw`\sum_{\substack{A\subseteq E_L,\ B\subseteq E_L\\ \operatorname{Even}_L(A),\ \operatorname{Even}_L(B)}}x^{\,\lvert A\rvert+\lvert B\rvert}
=\sum_{\substack{D\subseteq E_L,\ E\subseteq E_L\\ D\cap E=\varnothing,\ \operatorname{Even}_L(E)}}\lvert\mathcal C_L(D,E)\rvert\cdot x^{\,2\lvert D\rvert+\lvert E\rvert}`),
                      paragraph([
                        "が成り立つ。偶部分グラフの述語 ", math(String.raw`\operatorname{Even}_L`), " は ",
                        ref("def_even_edge_subset"), "、選択集合 ", math(String.raw`\mathcal C_L(D,E)`),
                        " と対称差 ", math(String.raw`A\mathbin\triangle B`), " は ",
                        "参照用ノート「不採用経路: 共通辺と単純通過辺を固定した偶部分グラフ対」", " で定めた。",
                        math(String.raw`\lvert A\rvert\in\mathbb N`),
                        " は有限集合の元の個数である。両辺の和はいずれも有限集合の上の有限和である。",
                      ]),
      paragraph(["元の証明:"]),
                      paragraph([
                        math(String.raw`A,B\subseteq E_L`), " が ", math(String.raw`\operatorname{Even}_L(A)`),
                        " かつ ", math(String.raw`\operatorname{Even}_L(B)`), " を満たすとし、",
                        math(String.raw`D:=A\cap B`), "、", math(String.raw`E:=A\mathbin\triangle B`),
                        " と置く。集合の恒等式 ",
                        math(String.raw`A\mathbin\triangle B=(A\cup B)\setminus(A\cap B)`),
                        " から ", math(String.raw`D\cap E=\varnothing`), " である。頂点 ",
                        math(String.raw`v\in V_L`),
                        " ごとに、共通辺の端点寄与は対称差で二度現れて法 2 で消えるので",
                      ]),
                      displayMath(String.raw`\begin{aligned}
d_{E}(v)\bmod2
&=\bigl(d_A(v)+d_B(v)\bigr)\bmod2
&&\bigl(\because\ \blkref{def_edge_subset_incidence_count}\text{ と対称差での共通辺の相殺}\bigr)\\
&=0
&&\bigl(\because\ \operatorname{Even}_L(A),\operatorname{Even}_L(B),\ \blkref{def_even_edge_subset}\bigr)
\end{aligned}`),
                      paragraph([
                        "となり ", math(String.raw`\operatorname{Even}_L(E)`),
                        " である。したがって対 ", math(String.raw`(D,E)`),
                        " は右辺の和の添字集合（互いに素で第 2 成分が偶部分グラフである辺集合の順序対の全体）に属する。",
                      ]),
                      paragraph([
                        "さらにこの ", math(String.raw`(A,B)`), " は ", "参照用ノート「不採用経路: 共通辺と単純通過辺を固定した偶部分グラフ対」",
                        " の四条件 ", math(String.raw`\operatorname{Even}_L(A)`), "、",
                        math(String.raw`\operatorname{Even}_L(B)`), "、", math(String.raw`A\cap B=D`), "、",
                        math(String.raw`A\mathbin\triangle B=E`), " をすべて満たすので ",
                        math(String.raw`(A,B)\in\mathcal P_L(D,E)`),
                        " である。逆に、右辺の添字 ", math(String.raw`(D,E)`), " と ",
                        math(String.raw`(A,B)\in\mathcal P_L(D,E)`), " を取ると、同じ定義により ",
                        math(String.raw`A\cap B=D`), " かつ ", math(String.raw`A\mathbin\triangle B=E`),
                        " である。相異なる添字では ", math(String.raw`A\cap B`), " または ",
                        math(String.raw`A\mathbin\triangle B`),
                        " の値が異なるので、二つの添字のファイバーは交わらない。したがって左辺の和が走る順序対の全体は、右辺の添字ごとの ",
                        math(String.raw`\mathcal P_L(D,E)`), " の互いに素な合併である。",
                      ]),
                      paragraph([
                        "次に、右辺の添字 ", math(String.raw`(D,E)`), " と ",
                        math(String.raw`(A,B)\in\mathcal P_L(D,E)`), " について、位数の和を求める。",
                      ]),
                      displayMath(String.raw`\begin{aligned}
\lvert A\rvert+\lvert B\rvert
&=\bigl(\lvert A\setminus B\rvert+\lvert A\cap B\rvert\bigr)+\bigl(\lvert B\setminus A\rvert+\lvert A\cap B\rvert\bigr)
&&\bigl(\because\ A=(A\setminus B)\cup(A\cap B)\text{ と }B=(B\setminus A)\cup(A\cap B)\text{ は互いに素な分割。個数の加法性}\bigr)\\
&=\lvert A\mathbin\triangle B\rvert+2\,\lvert A\cap B\rvert
&&\bigl(\because\ A\mathbin\triangle B=(A\setminus B)\cup(B\setminus A)\text{ は互いに素な分割。}\mathbb N\text{ の四則}\bigr)\\
&=\lvert E\rvert+2\,\lvert D\rvert
&&\bigl(\because\ (A,B)\in\mathcal P_L(D,E)\text{ の条件 }A\cap B=D,\ A\mathbin\triangle B=E.\ \text{退避した偶部分グラフ対の定義}\bigr)
\end{aligned}`),
                      paragraph(["求めたい左辺から始める。"]),
                      displayMath(String.raw`\begin{aligned}
\sum_{\substack{A\subseteq E_L,\ B\subseteq E_L\\ \operatorname{Even}_L(A),\ \operatorname{Even}_L(B)}}x^{\,\lvert A\rvert+\lvert B\rvert}
&=\sum_{\substack{D\subseteq E_L,\ E\subseteq E_L\\ D\cap E=\varnothing,\ \operatorname{Even}_L(E)}}\ \sum_{(A,B)\in\mathcal P_L(D,E)}x^{\,\lvert A\rvert+\lvert B\rvert}
&&\bigl(\because\ \text{上の互いに素な合併で有限和が分かれる}\bigr)\\
&=\sum_{\substack{D\subseteq E_L,\ E\subseteq E_L\\ D\cap E=\varnothing,\ \operatorname{Even}_L(E)}}\ \sum_{(A,B)\in\mathcal P_L(D,E)}x^{\,2\lvert D\rvert+\lvert E\rvert}
&&\bigl(\because\ \text{上の位数の和の等式}\bigr)\\
&=\sum_{\substack{D\subseteq E_L,\ E\subseteq E_L\\ D\cap E=\varnothing,\ \operatorname{Even}_L(E)}}\lvert\mathcal P_L(D,E)\rvert\cdot x^{\,2\lvert D\rvert+\lvert E\rvert}
&&\bigl(\because\ \text{内側の項は }(A,B)\text{ に依らない。}\mathbb{Z}[x]\text{ の分配則}\bigr)\\
&=\sum_{\substack{D\subseteq E_L,\ E\subseteq E_L\\ D\cap E=\varnothing,\ \operatorname{Even}_L(E)}}\lvert\mathcal C_L(D,E)\rvert\cdot x^{\,2\lvert D\rvert+\lvert E\rvert}
&&\bigl(\because\ \text{各添字は }D\cap E=\varnothing\text{ と }\operatorname{Even}_L(E)\text{ を満たすので }\text{退避した偶部分グラフ対の全単射}\bigr)
\end{aligned}`),
                      paragraph([
                        "全ての和は有限集合の上の有限和であり ", math(String.raw`\mathbb{Z}[x]`),
                        " の中で閉じる。実数体も複素数体も現れない。",
                      ]),
    ],
  },
  {
    id: "note_kac_ward_signed_even_subgraph_square_stratified_archived",
    targets: ["def_signed_even_subgraph_polynomial"],
    title: { text: "不採用経路: 符号付き偶部分グラフ多項式の平方の層別" },
    body: [
      paragraph(["Pfaffian 経路で平方恒等式を閉じたため、選択集合による平方の層別は採らない。元の主張と証明を保存する。"]),
      paragraph(["元の主張:"]),
                      paragraph([
                        math(String.raw`L\ge1`), "、", math(String.raw`(a,b)\in\mathcal S`),
                        "（", ref("def_spin_structures"), "）とする。このとき ", math(String.raw`\mathbb Z[x]`), " の等式",
                      ]),
                      displayMath(String.raw`\bigl(Q^{a,b}_L\bigr)^2
=\sum_{\substack{D\subseteq E_L,\ E\subseteq E_L\\ D\cap E=\varnothing,\ \operatorname{Even}_L(E)}}
\mathcal U^{a,b}_L(D,E)\cdot x^{\,2\lvert D\rvert+\lvert E\rvert}`),
                      paragraph([
                        "が成り立つ。符号付き偶部分グラフ多項式は ", ref("def_signed_even_subgraph_polynomial"),
                        "、符号付き選択和は ", "参照用ノート「不採用経路: 共通辺と単純通過辺を固定した符号付き選択和」", " で定めた。",
                      ]),
      paragraph(["元の証明:"]),
                      paragraph([
                        "この証明の中だけで、", math(String.raw`\operatorname{Even}_L(A)`), " を満たす ",
                        math(String.raw`A\subseteq E_L`), " に対する符号の指数を ",
                        math(String.raw`\vartheta_{a,b}(A)`), " と略記する。偶部分グラフの順序対 ",
                        math(String.raw`(A,B)`), " に ", math(String.raw`D:=A\cap B`), "、",
                        math(String.raw`E:=A\mathbin\triangle B`), " を対応させると、",
                        "参照用ノート「不採用経路: 偶部分グラフ順序対の母関数の層別」の証明冒頭により、順序対全体は添字 ",
                        math(String.raw`D\cap E=\varnothing`), "、", math(String.raw`\operatorname{Even}_L(E)`),
                        " ごとの ", math(String.raw`\mathcal P_L(D,E)`), " の互いに素な合併である。同じ証明の位数計算により、各ファイバー上で ",
                        math(String.raw`\lvert A\rvert+\lvert B\rvert=2\lvert D\rvert+\lvert E\rvert`), " である。求めたい左辺から始める。",
                      ]),
                      displayMath(String.raw`\begin{aligned}
\bigl(Q^{a,b}_L\bigr)^2
&=\sum_{\substack{A\subseteq E_L,\ B\subseteq E_L\\
\operatorname{Even}_L(A),\ \operatorname{Even}_L(B)}}
(-1)^{\vartheta_{a,b}(A)+\vartheta_{a,b}(B)}x^{\,\lvert A\rvert+\lvert B\rvert}
&&\bigl(\because\ \blkref{def_signed_even_subgraph_polynomial}\text{ と }\mathbb Z[x]\text{ の分配則}\bigr)\\
&=\sum_{\substack{D\subseteq E_L,\ E\subseteq E_L\\ D\cap E=\varnothing,\ \operatorname{Even}_L(E)}}
\ \sum_{(A,B)\in\mathcal P_L(D,E)}
(-1)^{\vartheta_{a,b}(A)+\vartheta_{a,b}(B)}x^{\,2\lvert D\rvert+\lvert E\rvert}
&&\bigl(\because\ \text{冒頭の互いに素な合併と位数の等式}\bigr)\\
&=\sum_{\substack{D\subseteq E_L,\ E\subseteq E_L\\ D\cap E=\varnothing,\ \operatorname{Even}_L(E)}}
\ \sum_{C\in\mathcal C_L(D,E)}
(-1)^{\vartheta_{a,b}(D\cup C)+\vartheta_{a,b}(D\cup(E\setminus C))}x^{\,2\lvert D\rvert+\lvert E\rvert}
&&\bigl(\because\ \text{退避した偶部分グラフ対の全単射}\text{ の逆写像 }C\mapsto(D\cup C,D\cup(E\setminus C))\bigr)\\
&=\sum_{\substack{D\subseteq E_L,\ E\subseteq E_L\\ D\cap E=\varnothing,\ \operatorname{Even}_L(E)}}
\mathcal U^{a,b}_L(D,E)\cdot x^{\,2\lvert D\rvert+\lvert E\rvert}
&&\bigl(\because\ \text{参照用ノート「不採用経路: 共通辺と単純通過辺を固定した符号付き選択和」}\text{ と }\mathbb Z[x]\text{ の分配則}\bigr)
\end{aligned}`),
                      paragraph([
                        "全ての和は有限集合の上の有限和であり、", math(String.raw`\mathbb Z[x]`),
                        " の四則だけで閉じる。実数体も複素数体も現れない。",
                      ]),
    ],
  },
  {
    id: "note_kac_ward_fiber_phase_weight_real_quadratic_integrality_archived",
    targets: ["def_kac_ward_determinants"],
    title: { text: "不採用経路: ファイバー位相和の実二次整数への所属" },
    body: [
      paragraph(["Pfaffian 経路で平方恒等式を閉じたため、置換のファイバー位相和による比較は採らない。元の主張と証明を保存する。"]),
      paragraph(["元の主張:"]),
                      paragraph([
                        math(String.raw`L\ge1`), "、", math(String.raw`(a,b)\in\mathcal S`),
                        "（", ref("def_spin_structures"), "）とし、辺集合 ",
                        math(String.raw`D,E\subseteq E_L`), " は ",
                        math(String.raw`D\cap E=\varnothing`), " かつ ",
                        math(String.raw`\operatorname{Even}_L(E)`),
                        "（", ref("def_even_edge_subset"), "）を満たすとする。このとき、ある整数 ",
                        math(String.raw`u,v\in\mathbb Z`), " が存在して、",
                        math(String.raw`\overline{\mathbb Q}`), " の等式",
                      ]),
                      displayMath(String.raw`\mathcal K^{a,b}_L(D,E)=u+v\,(\zeta_8-\zeta_8^3)`),
                      paragraph([
                        "が成り立つ。ファイバーの位相付き寄与は ", "参照用ノート「不採用経路: ファイバーの位相付き寄与」",
                        "、原始 8 乗根 ", math(String.raw`\zeta_8`), " は ", ref("def_rotation_phase"),
                        " で定めた。全過程は有限集合上の有限和と代数的数の四則だけで閉じ、",
                        "実数体も複素数体も現れない。",
                      ]),
                          paragraph(["元の証明:"]),
                      paragraph([
                        "準備として ", math(String.raw`\zeta_8`), " の冪の関係を確定する。",
                      ]),
                      displayMath(String.raw`\begin{aligned}
\zeta_8^{8}
&=\bigl(\zeta_8^{4}\bigr)^{2}
&&\bigl(\because\ \text{指数法則 }y^{8}=(y^{4})^{2}\bigr)\\
&=(-1)^{2}
&&\bigl(\because\ \blkref{def_rotation_phase}\text{ の約束 }\zeta_8^{4}=-1\bigr)\\
&=1
&&\bigl(\because\ \overline{\mathbb Q}\text{ の積 }(-1)\cdot(-1)=1\bigr)
\end{aligned}`),
                      paragraph([
                        "同じ約束 ", math(String.raw`\zeta_8^{4}=-1`), " と指数法則から ",
                        math(String.raw`\zeta_8^{5}=-\zeta_8`), "、",
                        math(String.raw`\zeta_8^{6}=-\zeta_8^{2}`), "、",
                        math(String.raw`\zeta_8^{7}=-\zeta_8^{3}`), " である。また ",
                        math(String.raw`\zeta_8^{2}\ne1`), " である（もし ",
                        math(String.raw`\zeta_8^{2}=1`), " なら両辺を二乗して ",
                        math(String.raw`\zeta_8^{4}=1`), " となるが、",
                        math(String.raw`\zeta_8^{4}=-1`), " と体 ",
                        math(String.raw`\overline{\mathbb Q}`), " の標数が ",
                        math(String.raw`0`), " であることから ",
                        math(String.raw`1\ne-1`), " なので矛盾する）。同様に ",
                        math(String.raw`\zeta_8^{2}\ne-1`), " である（もし ",
                        math(String.raw`\zeta_8^{2}=-1`), " なら両辺を二乗して ",
                        math(String.raw`\zeta_8^{4}=1`), " となり同じ矛盾に至る）。",
                      ]),
                      paragraph([
                        "経路反転 ", math(String.raw`\mathcal T`),
                        "（", "参照用ノート「不採用経路: 置換の経路反転」", "）は ",
                        "参照用ノート「不採用経路: 経路反転による非後退置換ファイバーの保存」", " により、ファイバー ",
                        math(String.raw`\mathcal N_L(D,E)`),
                        "（", "退避したファイバーの定義",
                        "）からそれ自身への全単射であり、二回適用すると元に戻る。不動点の集合を",
                      ]),
                      displayMath(String.raw`F:=\bigl\{\varphi\in\mathcal N_L(D,E)\ \bigm|\ \mathcal T(\varphi)=\varphi\bigr\}`),
                      paragraph([
                        "と置く。", math(String.raw`\varphi\in\mathcal N_L(D,E)\setminus F`),
                        " に対し二元集合 ", math(String.raw`\{\varphi,\mathcal T(\varphi)\}`),
                        " を対応させる。", math(String.raw`\mathcal T(\mathcal T(\varphi))=\varphi\ne\mathcal T(\varphi)`),
                        " なので ", math(String.raw`\mathcal T(\varphi)\notin F`),
                        " であり、この二元集合は ", math(String.raw`\mathcal N_L(D,E)\setminus F`),
                        " に含まれる。二つのこの形の集合が交われば、対合性により一致する（共有元 ",
                        math(String.raw`\psi`), " から他方の元は ", math(String.raw`\mathcal T(\psi)`),
                        " として定まるため）。したがって ",
                        math(String.raw`\mathcal N_L(D,E)\setminus F`),
                        " はこの形の二元集合の非交和であり、その族を ", math(String.raw`\mathcal P`),
                        " と置く。有限和を非交和で分割すると",
                      ]),
                      displayMath(String.raw`\mathcal K^{a,b}_L(D,E)
=\sum_{\varphi\in F}\mathcal W^{a,b}_L(\varphi)
+\sum_{P\in\mathcal P}\ \sum_{\varphi\in P}\mathcal W^{a,b}_L(\varphi)
\qquad\bigl(\because\ \text{参照用ノート「不採用経路: ファイバーの位相付き寄与」},\ \text{参照用ノート「不採用経路: 非後退置換一つの位相寄与」}\text{ と有限和の非交和分割}\bigr)`),
                      paragraph([
                        "不動点の加数を見る。", math(String.raw`\varphi\in F`), " を取り、",
                        math(String.raw`s:=\mathcal W^{a,b}_L(\varphi)\cdot\zeta_8^{-\Theta(\varphi)}`),
                        " と置くと、", "参照用ノート「不採用経路: 位相寄与の符号付き回転位相冪」",
                        " により ", math(String.raw`s\in\{-1,1\}`), " であり、両辺に ",
                        math(String.raw`\zeta_8^{\Theta(\varphi)}`), " を掛けて ",
                        math(String.raw`\mathcal W^{a,b}_L(\varphi)=s\,\zeta_8^{\Theta(\varphi)}`),
                        " である。", math(String.raw`\mathcal T(\varphi)=\varphi`), " なので",
                      ]),
                      displayMath(String.raw`\begin{aligned}
s\,\zeta_8^{\Theta(\varphi)}
&=\mathcal W^{a,b}_L\bigl(\mathcal T(\varphi)\bigr)
&&\bigl(\because\ \mathcal T(\varphi)=\varphi\text{ と上の表示}\bigr)\\
&=\zeta_8^{-2\Theta(\varphi)}\,\mathcal W^{a,b}_L(\varphi)
&&\bigl(\because\ \text{参照用ノート「経路反転による位相寄与の共役」}\bigr)\\
&=s\,\zeta_8^{-\Theta(\varphi)}
&&\bigl(\because\ \text{上の表示と指数法則}\bigr)
\end{aligned}`),
                      paragraph([
                        "両辺に ", math(String.raw`s\,\zeta_8^{\Theta(\varphi)}`),
                        " を掛けると、", math(String.raw`s^{2}=1`), " と指数法則から ",
                        math(String.raw`\zeta_8^{2\Theta(\varphi)}=1`),
                        " である。整数の除法で ",
                        math(String.raw`\Theta(\varphi)=4q+r`), "（",
                        math(String.raw`q\in\mathbb Z`), "、",
                        math(String.raw`r\in\{0,1,2,3\}`), "）と書くと",
                      ]),
                      displayMath(String.raw`\begin{aligned}
1=\zeta_8^{2\Theta(\varphi)}
&=\bigl(\zeta_8^{8}\bigr)^{q}\,\zeta_8^{2r}
&&\bigl(\because\ \text{指数法則 }2\Theta(\varphi)=8q+2r\bigr)\\
&=\zeta_8^{2r}
&&\bigl(\because\ \text{準備の }\zeta_8^{8}=1\bigr)
\end{aligned}`),
                      paragraph([
                        "である。", math(String.raw`r=1`), " なら ",
                        math(String.raw`\zeta_8^{2}=1`), " となり準備に矛盾、",
                        math(String.raw`r=2`), " なら ", math(String.raw`\zeta_8^{4}=1`),
                        " となり ", math(String.raw`\zeta_8^{4}=-1`), " と ",
                        math(String.raw`1\ne-1`), " に矛盾、",
                        math(String.raw`r=3`), " なら ",
                        math(String.raw`\zeta_8^{6}=-\zeta_8^{2}=1`), " すなわち ",
                        math(String.raw`\zeta_8^{2}=-1`), " となり準備に矛盾する。よって ",
                        math(String.raw`r=0`), " であり、",
                      ]),
                      displayMath(String.raw`\begin{aligned}
\mathcal W^{a,b}_L(\varphi)
&=s\,\zeta_8^{4q}
&&\bigl(\because\ \Theta(\varphi)=4q\text{ と上の表示}\bigr)\\
&=s\,(-1)^{q}
&&\bigl(\because\ \blkref{def_rotation_phase}\text{ の約束 }\zeta_8^{4}=-1\text{ と指数法則}\bigr)
\end{aligned}`),
                      paragraph([
                        "である。したがって不動点の加数は ",
                        math(String.raw`\{-1,1\}\subset\mathbb Z`), " に属する。",
                      ]),
                      paragraph([
                        "二元軌道の加数を見る。", math(String.raw`P=\{\varphi,\mathcal T(\varphi)\}\in\mathcal P`),
                        " を取り、上と同様に ",
                        math(String.raw`s:=\mathcal W^{a,b}_L(\varphi)\cdot\zeta_8^{-\Theta(\varphi)}\in\{-1,1\}`),
                        "（", "参照用ノート「不採用経路: 位相寄与の符号付き回転位相冪」", "）と置く。",
                      ]),
                      displayMath(String.raw`\begin{aligned}
\sum_{\psi\in P}\mathcal W^{a,b}_L(\psi)
&=\mathcal W^{a,b}_L(\varphi)+\mathcal W^{a,b}_L\bigl(\mathcal T(\varphi)\bigr)
&&\bigl(\because\ P\text{ の二元の列挙}\bigr)\\
&=s\,\zeta_8^{\Theta(\varphi)}+\zeta_8^{-2\Theta(\varphi)}\,s\,\zeta_8^{\Theta(\varphi)}
&&\bigl(\because\ \text{上の表示と }\text{参照用ノート「経路反転による位相寄与の共役」}\bigr)\\
&=s\,\bigl(\zeta_8^{\Theta(\varphi)}+\zeta_8^{-\Theta(\varphi)}\bigr)
&&\bigl(\because\ \overline{\mathbb Q}\text{ の分配則と指数法則}\bigr)
\end{aligned}`),
                      paragraph([
                        "整数の除法で ", math(String.raw`\Theta(\varphi)=8q'+r'`), "（",
                        math(String.raw`q'\in\mathbb Z`), "、",
                        math(String.raw`r'\in\{0,1,\ldots,7\}`), "）と書くと、準備の ",
                        math(String.raw`\zeta_8^{8}=1`), " と指数法則から ",
                        math(String.raw`\zeta_8^{\Theta(\varphi)}=\zeta_8^{r'}`), " かつ ",
                        math(String.raw`\zeta_8^{-\Theta(\varphi)}=\zeta_8^{8-r'}\cdot\bigl(\zeta_8^{8}\bigr)^{-q'-1}=\zeta_8^{8-r'}`),
                        " である。八つの場合を、準備の ",
                        math(String.raw`\zeta_8^{5}=-\zeta_8`), "、",
                        math(String.raw`\zeta_8^{6}=-\zeta_8^{2}`), "、",
                        math(String.raw`\zeta_8^{7}=-\zeta_8^{3}`), "、",
                        math(String.raw`\zeta_8^{8}=1`), " で順に評価する。",
                      ]),
                      displayMath(String.raw`\zeta_8^{r'}+\zeta_8^{8-r'}=
\begin{cases}
1+1=2,&r'=0,\\
\zeta_8+(-\zeta_8^{3})=\zeta_8-\zeta_8^{3},&r'=1,\\
\zeta_8^{2}+(-\zeta_8^{2})=0,&r'=2,\\
\zeta_8^{3}+(-\zeta_8)=-(\zeta_8-\zeta_8^{3}),&r'=3,\\
(-1)+(-1)=-2,&r'=4,\\
(-\zeta_8)+\zeta_8^{3}=-(\zeta_8-\zeta_8^{3}),&r'=5,\\
(-\zeta_8^{2})+\zeta_8^{2}=0,&r'=6,\\
(-\zeta_8^{3})+\zeta_8=\zeta_8-\zeta_8^{3},&r'=7
\end{cases}
\qquad\bigl(\because\ \text{準備の冪の関係と }\overline{\mathbb Q}\text{ の加法}\bigr)`),
                      paragraph([
                        "どの場合も ", math(String.raw`\zeta_8^{r'}+\zeta_8^{8-r'}`),
                        " は ", math(String.raw`u_P+v_P\,(\zeta_8-\zeta_8^{3})`),
                        "（", math(String.raw`u_P\in\{-2,0,2\}`), "、",
                        math(String.raw`v_P\in\{-1,0,1\}`),
                        "）の形である。", math(String.raw`s\in\{-1,1\}`),
                        " を掛けても同じ形に留まる（", math(String.raw`\overline{\mathbb Q}`),
                        " の分配則と整数の積）。",
                      ]),
                      paragraph([
                        "最後に合成する。不動点の加数は整数、二元軌道の加数は ",
                        math(String.raw`u_P+v_P\,(\zeta_8-\zeta_8^{3})`),
                        "（", math(String.raw`u_P,v_P\in\mathbb Z`),
                        "）の形なので、", math(String.raw`\overline{\mathbb Q}`),
                        " の分配則で ", math(String.raw`\zeta_8-\zeta_8^{3}`),
                        " の係数をまとめると、整数の有限和 ",
                        math(String.raw`u,v\in\mathbb Z`), " により",
                      ]),
                      displayMath(String.raw`\mathcal K^{a,b}_L(D,E)=u+v\,(\zeta_8-\zeta_8^{3})
\qquad\bigl(\because\ \text{非交和分割の和と }\overline{\mathbb Q}\text{ の分配則、整数の有限和は整数}\bigr)`),
                      paragraph([
                        "が成り立つ。全過程は有限集合の分割、整数の除法と有限和、",
                        math(String.raw`\overline{\mathbb Q}`),
                        " の四則だけで閉じ、実数体も複素数体も現れない。",
                      ]),
                        ],
  },
  {
    id: "note_kac_ward_fully_unswitchable_contacts_witness_doubled_edges_archived",
    targets: ["def_kac_ward_determinants"],
    title: { text: "不採用経路: 完全に切り替え不能な残余の各接触" },
    body: [
      paragraph(["Pfaffian 経路で平方恒等式を閉じたため、置換の接触対による直接比較は採らない。元の定義・主張・証明を保存する。"]),
      paragraph(["元の定義: 全接触対が切り替え不能な残余の集合"]),
                        paragraph([
                          "有限集合 ", math(String.raw`\mathcal R_L^{\mathrm{lock}}`), " を",
                        ]),
                        displayMath(String.raw`\mathcal R_L^{\mathrm{lock}}
:=\bigl\{\,\varphi\in\mathcal R_L\ \bigm|\
\text{任意の }\{\vec e,\vec f\}\in\operatorname{Ct}(\varphi)\text{ は切り替え可能でない}\,\bigr\}`),
                        paragraph([
                          "と定める。残余の集合 ", math(String.raw`\mathcal R_L`), " は ",
                          "参照用ノート「不採用経路: 標準対が切り替え不能な置換の集合」", "、接触対の集合は ",
                          "参照用ノート「不採用経路: 標準接触対の平滑化」", "、切り替え可能性は ",
                          "参照用ノート「不採用経路: 切り替え可能な接触の平滑化」", " で定めた。所属は有限集合上の全称命題として判定でき、",
                          "実数体も複素数体も現れない。",
                        ]),
      paragraph(["元の主張: 完全に切り替え不能な残余の各接触は反転対の辺を指し示す"]),
                      paragraph([
                        math(String.raw`L\ge2`), "、",
                        math(String.raw`\varphi\in\mathcal R_L^{\mathrm{lock}}`), " とし、任意の接触対 ",
                        math(String.raw`\{\vec e,\vec f\}\in\operatorname{Ct}(\varphi)`), " を取る。このとき",
                      ]),
                      displayMath(String.raw`p(\vec e)\in D(\varphi)\quad\text{または}\quad p(\vec f)\in D(\varphi)`),
                      paragraph([
                        "が成り立つ。台の辺への射影 ", math(String.raw`p`), " は ", ref("def_oriented_edges"),
                        "、反転対の辺集合 ", math(String.raw`D(\varphi)`), " は ", "参照用ノート「不採用経路: 反転対の辺集合」",
                        " で定めた。したがって完全に切り替え不能な残余では、接触対を一つ選ぶたびに、",
                        "その二辺の少なくとも一方が反転対として動いている。全て有限集合の元と部分集合の比較だけで閉じる。",
                      ]),
      paragraph(["元の証明:"]),
                      paragraph([
                        "退避した全接触対が切り替え不能な残余の定義により ",
                        math(String.raw`\{\vec e,\vec f\}`), " は切り替え可能でない。",
                        "参照用ノート「接触対の切り替え可能性の局所判定」", " により、四つの等式",
                      ]),
                      displayMath(String.raw`\varphi(\vec f)=\iota(\vec e),\qquad
\varphi(\vec e)=\iota(\vec f),\qquad
\varphi(\vec f)=\vec e,\qquad
\varphi(\vec e)=\vec f`),
                      paragraph([
                        "の少なくとも一つが成り立つ。ここで ", math(String.raw`\iota`), " は ",
                        ref("def_edge_reversal"), " で定めた。",
                      ]),
                      paragraph([
                        "任意の向き付き辺 ", math(String.raw`\vec g=(g,d)\in\vec E_L`),
                        " について、", ref("def_boundary_maps"), " の二端点は行番号または列番号が ",
                        math(String.raw`\bar1`), " だけ異なる。", math(String.raw`L\ge2`), " では ",
                        math(String.raw`1`), " は ", math(String.raw`L`), " の倍数でないので ",
                        math(String.raw`\bar1\ne\bar0`), "（", ref("def_residue_addition_notation"), "）である。よって ",
                        ref("def_oriented_edge_endpoints"), " により ",
                        math(String.raw`\operatorname{src}(\vec g)\ne\operatorname{tgt}(\vec g)`), " である。",
                      ]),
                      paragraph([
                        "もし ", math(String.raw`\varphi(\vec f)=\vec e`), " なら、接触対の定義（",
                        "参照用ノート「不採用経路: 標準接触対の平滑化」", "）により ", math(String.raw`\vec f\in M(\varphi)`),
                        " である。したがって ", "参照用ノート「不採用経路: 非後退置換の集合」", " と ",
                        ref("def_nonbacktracking_successors"), " により ",
                        math(String.raw`\operatorname{src}(\varphi(\vec f))=\operatorname{tgt}(\vec f)`), " である。",
                        "仮定の等式と接触の等式を代入すると",
                      ]),
                      displayMath(String.raw`\begin{aligned}
\operatorname{src}(\vec e)
&=\operatorname{src}(\varphi(\vec f))
&&\bigl(\because\ \varphi(\vec f)=\vec e\bigr)\\
&=\operatorname{tgt}(\vec f)
&&\bigl(\because\ \text{参照用ノート「不採用経路: 非後退置換の集合」},\ \blkref{def_nonbacktracking_successors}\bigr)\\
&=\operatorname{tgt}(\vec e)
&&\bigl(\because\ \text{参照用ノート「不採用経路: 標準接触対の平滑化」の接触の等式}\bigr)
\end{aligned}`),
                      paragraph([
                        "となり、前段の端点相異に反する。よって ", math(String.raw`\varphi(\vec f)\ne\vec e`),
                        " である。", math(String.raw`\vec e`), " と ", math(String.raw`\vec f`),
                        " を入れ替えた同じ論法により ", math(String.raw`\varphi(\vec e)\ne\vec f`), " である。",
                      ]),
                      paragraph([
                        "したがって反転像による障害 ",
                        math(String.raw`\varphi(\vec f)=\iota(\vec e)`), " または ",
                        math(String.raw`\varphi(\vec e)=\iota(\vec f)`), " が成り立つ。第一の場合、もし ",
                        math(String.raw`\iota(\vec e)\notin M(\varphi)`), " なら ", "参照用ノート「不採用経路: 動く辺の軌道族による分割」の置換が動かす向き付き辺の集合",
                        " により次の式鎖を得る。",
                      ]),
                      displayMath(String.raw`\begin{aligned}
\varphi(\iota(\vec e))
&=\iota(\vec e)
&&\bigl(\because\ \text{参照用ノート「不採用経路: 動く辺の軌道族による分割」の置換が動かす向き付き辺の集合}\bigr)\\
&=\varphi(\vec f)
&&\bigl(\because\ \varphi(\vec f)=\iota(\vec e)\bigr)
\end{aligned}`),
                      paragraph([
                        "置換の単射性（", ref("def_row_permutation"), "）から ",
                        math(String.raw`\iota(\vec e)=\vec f`), "、従って ",
                        math(String.raw`\varphi(\vec f)=\vec f`), " となり ",
                        math(String.raw`\vec f\in M(\varphi)`), " に反する。よって ",
                        math(String.raw`\vec e,\iota(\vec e)\in M(\varphi)`), " であり、",
                        "参照用ノート「不採用経路: 反転対の辺集合」", " により ", math(String.raw`p(\vec e)\in D(\varphi)`),
                        " である。第二の場合も二辺を入れ替えた同じ論法により ",
                        math(String.raw`p(\vec f)\in D(\varphi)`), " を与える。",
                      ]),
    ],
  },
  {
    id: "note_kac_ward_reversal_free_orbit_support_edges_distinct_archived",
    targets: ["def_kac_ward_determinants"],
    title: { text: "不採用経路: 反転対を含まない軌道列の台の辺の相異性" },
    body: [
      paragraph(["Pfaffian 経路で平方恒等式を閉じたため、置換軌道を使う直接比較は採らない。元の主張と証明を保存する。"]),
      paragraph(["元の主張:"]),
                      paragraph([
                        math(String.raw`L\ge1`), " とし、非後退置換 ",
                        math(String.raw`\varphi\in\operatorname{Perm}_{\mathrm{nb}}(\vec E_L)`),
                        "（", "参照用ノート「不採用経路: 非後退置換の集合」",
                        "）を取る。任意の ", math(String.raw`\vec f\in M(\varphi)`),
                        " について ", math(String.raw`\iota(\vec f)\notin M(\varphi)`),
                        " が成り立つ（動く辺の集合が反転対を含まない。動く辺の集合 ",
                        math(String.raw`M(\varphi)`), " は ", "参照用ノート「不採用経路: 動く辺の軌道族による分割」の置換が動かす向き付き辺の集合",
                        "、反転写像 ", math(String.raw`\iota`), " は ", ref("def_edge_reversal"),
                        "）と仮定する。", math(String.raw`\vec e\in M(\varphi)`), " を取り、",
                        math(String.raw`r:=r_{\varphi}(\vec e)`), "（",
                        "元の定義「最小回帰時刻」", "）と置き、軌道列 ",
                        math(String.raw`\gamma_{\varphi}(\vec e)`), "（",
                        "参照用ノート「不採用経路: 軌道列」", "）の第 ", math(String.raw`k`),
                        " 項（", math(String.raw`1\le k\le r`), "）を ",
                        math(String.raw`\varphi^{\circ(k-1)}(\vec e)=(e_k,d_k)\in\vec E_L`),
                        " と書く（", ref("def_oriented_edges"), "）。このとき、任意の ",
                        math(String.raw`j,k\in\mathbb N`), "、",
                        math(String.raw`1\le j\le r`), "、", math(String.raw`1\le k\le r`),
                        " について、", math(String.raw`e_j=e_k`), " ならば ",
                        math(String.raw`j=k`),
                        " である（軌道列の台の辺が相異なる）。",
                      ]),
      paragraph(["元の証明:"]),
                      paragraph([
                        "準備。", "参照用ノート「不採用経路: 非後退置換の集合」", " により ",
                        math(String.raw`\varphi`), " は、任意の ",
                        math(String.raw`\vec f\in\vec E_L`), " について ",
                        math(String.raw`\varphi(\vec f)\ne\vec f\Longrightarrow\varphi(\vec f)\in\operatorname{Next}(\vec f)`),
                        " を満たし、", math(String.raw`\vec e\in M(\varphi)`), " は ",
                        math(String.raw`\varphi(\vec e)\ne\vec e`), " を意味する（",
                        "参照用ノート「不採用経路: 動く辺の軌道族による分割」の置換が動かす向き付き辺の集合", "）。したがって ",
                        "参照用ノート「不採用経路: 動く辺の軌道列の閉路性」",
                        " が適用でき、第一の主張により各項は ",
                        math(String.raw`\varphi\bigl((e_k,d_k)\bigr)\ne(e_k,d_k)`),
                        " を満たす。すなわち各項は ", math(String.raw`M(\varphi)`),
                        " に属する（", "参照用ノート「不採用経路: 動く辺の軌道族による分割」の置換が動かす向き付き辺の集合", "）。第三の主張により ",
                        math(String.raw`r`), " 個の項は相異なる。",
                      ]),
                      paragraph([
                        "本体。", math(String.raw`j,k\in\mathbb N`), "、",
                        math(String.raw`1\le j\le r`), "、", math(String.raw`1\le k\le r`), "、",
                        math(String.raw`e_j=e_k`), " とし、", math(String.raw`j\ne k`),
                        " と仮定して矛盾を導く。", ref("def_oriented_edges"), " により ",
                        math(String.raw`d_j,d_k\in\{0,1\}`),
                        " なので、二つの場合に分ける。",
                      ]),
                      paragraph([
                        "場合 ", math(String.raw`d_j=d_k`), "。対の相等は成分ごとの相等なので、",
                        math(String.raw`e_j=e_k`), " と合わせて ",
                        math(String.raw`(e_j,d_j)=(e_k,d_k)`),
                        " である。これは、準備の「", math(String.raw`r`),
                        " 個の項は相異なる」と ", math(String.raw`j\ne k`), " に矛盾する。",
                      ]),
                      paragraph([
                        "場合 ", math(String.raw`d_j\ne d_k`), "。",
                        math(String.raw`d_j,d_k\in\{0,1\}`), " の相異なる二元なので、",
                        math(String.raw`d_j=0`), " ならば ", math(String.raw`d_k=1=1-d_j`), "、",
                        math(String.raw`d_j=1`), " ならば ", math(String.raw`d_k=0=1-d_j`),
                        " であり、どちらの場合も ", math(String.raw`d_k=1-d_j`), " である。したがって",
                      ]),
                      displayMath(String.raw`\begin{aligned}
(e_k,d_k)
&=(e_j,1-d_j)
&&\bigl(\because\ e_j=e_k\text{（仮定）と }d_k=1-d_j\text{（直前）}\bigr)\\
&=\iota\bigl((e_j,d_j)\bigr)
&&\bigl(\because\ \blkref{def_edge_reversal}\bigr)
\end{aligned}`),
                      paragraph([
                        "である。準備により ", math(String.raw`(e_j,d_j)\in M(\varphi)`),
                        " かつ ", math(String.raw`(e_k,d_k)\in M(\varphi)`), " なので、",
                        math(String.raw`\iota\bigl((e_j,d_j)\bigr)\in M(\varphi)`),
                        " となり、動く辺の集合が反転対を含まないという仮定に矛盾する。",
                      ]),
                      paragraph([
                        "いずれの場合も矛盾したので ", math(String.raw`j=k`),
                        " である。全過程は有限集合の元の有限個の比較だけで閉じ、",
                        "実数体も複素数体も現れない。",
                      ]),
    ],
  },
  {
    id: "note_kac_ward_nonbacktracking_permutation_stratified_count_archived",
    targets: ["def_kac_ward_determinants"],
    title: { text: "不採用経路: 非後退置換の母関数の層別" },
    body: [
      paragraph(["Pfaffian 経路で平方恒等式を閉じたため、置換の母関数による直接比較は採らない。元の主張と証明を保存する。"]),
      paragraph(["元の主張:"]),
                      paragraph([math(String.raw`L\ge1`), " とする。このとき ", math(String.raw`\mathbb Z[x]`), " の等式"]),
                      displayMath(String.raw`\sum_{\varphi\in\operatorname{Perm}_{\mathrm{nb}}(\vec E_L)}
x^{\,\sum_{C\in\mathcal C(\varphi)}\lvert C\rvert}
=\sum_{\substack{D\subseteq E_L,\ E\subseteq E_L\\ D\cap E=\varnothing,\ \operatorname{Even}_L(E)}}
\lvert\mathcal N_L(D,E)\rvert\cdot x^{\,2\lvert D\rvert+\lvert E\rvert}`),
                      paragraph([
                        "が成り立つ。非後退置換の集合は ", "参照用ノート「不採用経路: 非後退置換の集合」",
                        "、軌道族は ", "参照用ノート「不採用経路: 動く辺の軌道族による分割」の動く辺の相異なる軌道の族",
                        "、ファイバー ", math(String.raw`\mathcal N_L(D,E)`), " は ",
                        "退避したファイバーの定義", " で定めた。両辺は有限和なので ",
                        math(String.raw`\mathbb Z[x]`), " の元である。",
                      ]),

      paragraph(["元の証明:"]),
                      paragraph([
                        math(String.raw`\varphi\in\operatorname{Perm}_{\mathrm{nb}}(\vec E_L)`),
                        " を取る。", "参照用ノート「不採用経路: 単純通過の辺集合」", " により ",
                        math(String.raw`D(\varphi)\cap E_1(\varphi)=\varnothing`), " であり、",
                        "「単純通過の辺集合の偶性」を述べた参照用ノート", " により ",
                        math(String.raw`\operatorname{Even}_L(E_1(\varphi))`), " である。したがって ",
                        math(String.raw`\bigl(D(\varphi),E_1(\varphi)\bigr)`),
                        " は右辺の添字集合に属する。また定義から ",
                        math(String.raw`\varphi\in\mathcal N_L\bigl(D(\varphi),E_1(\varphi)\bigr)`),
                        " である。逆に、右辺の添字 ", math(String.raw`(D,E)`), " と ",
                        math(String.raw`\varphi\in\mathcal N_L(D,E)`), " を取れば、",
                        "退避したファイバーの定義", " により ",
                        math(String.raw`D(\varphi)=D`), " かつ ", math(String.raw`E_1(\varphi)=E`),
                        " である。異なる添字のファイバーは、この二値のいずれかが違うので共通元を持たない。従って非後退置換の集合は、右辺の添字に従う ",
                        math(String.raw`\mathcal N_L(D,E)`), " の互いに素な合併である。",
                      ]),
                      paragraph(["求めたい左辺から始める。"]),
                      displayMath(String.raw`\begin{aligned}
\sum_{\varphi\in\operatorname{Perm}_{\mathrm{nb}}(\vec E_L)}
x^{\,\sum_{C\in\mathcal C(\varphi)}\lvert C\rvert}
&=\sum_{\substack{D\subseteq E_L,\ E\subseteq E_L\\ D\cap E=\varnothing,\ \operatorname{Even}_L(E)}}
\ \sum_{\varphi\in\mathcal N_L(D,E)}
x^{\,\sum_{C\in\mathcal C(\varphi)}\lvert C\rvert}
&&\bigl(\because\ \text{上の互いに素な合併で有限和が分かれる}\bigr)\\
&=\sum_{\substack{D\subseteq E_L,\ E\subseteq E_L\\ D\cap E=\varnothing,\ \operatorname{Even}_L(E)}}
\ \sum_{\varphi\in\mathcal N_L(D,E)}x^{\,2\lvert D\rvert+\lvert E\rvert}
&&\bigl(\because\ D(\varphi)=D,\ E_1(\varphi)=E\text{ と }\text{参照用ノート「不採用経路: 軌道の長さの総和は反転対と単純通過で数えられる」}\bigr)\\
&=\sum_{\substack{D\subseteq E_L,\ E\subseteq E_L\\ D\cap E=\varnothing,\ \operatorname{Even}_L(E)}}
\lvert\mathcal N_L(D,E)\rvert\cdot x^{\,2\lvert D\rvert+\lvert E\rvert}
&&\bigl(\because\ \text{内側の項は }\varphi\text{ に依らない。}\mathbb Z[x]\text{ の分配則}\bigr)
\end{aligned}`),
                      paragraph([
                        "全ての和は有限集合の上の有限和であり、有限集合の数え上げと ",
                        math(String.raw`\mathbb Z[x]`), " の四則で完結する。実数体と複素数体は使わない。",
                      ]),

    ],
  },
  {
    id: "note_kac_ward_reversal_free_orbit_vertex_simple_decomposition_archived",
    targets: ["def_kac_ward_determinants"],
    title: { text: "不採用経路: 反転対のない軌道の頂点単純閉路分解" },
    body: [
      paragraph(["Pfaffian 経路で平方恒等式を閉じたため、置換軌道を頂点単純閉路へ分解する直接比較は採らない。元の主張と証明を保存する。"]),
      paragraph(["元の主張:"]),
                      paragraph([
                        math(String.raw`L\ge1`), " とし、非後退置換 ",
                        math(String.raw`\varphi\in\operatorname{Perm}_{\mathrm{nb}}(\vec E_L)`),
                        "（", "参照用ノート「不採用経路: 非後退置換の集合」",
                        "）を取る。任意の ", math(String.raw`\vec f\in M(\varphi)`),
                        " について ", math(String.raw`\iota(\vec f)\notin M(\varphi)`),
                        " が成り立つ。これは動く辺の集合が反転対を含まないという仮定である（動く辺の集合 ",
                        math(String.raw`M(\varphi)`), " は ", "参照用ノート「不採用経路: 動く辺の軌道族による分割」の置換が動かす向き付き辺の集合",
                        "、反転写像 ", math(String.raw`\iota`), " は ", ref("def_edge_reversal"),
                        "）と仮定する。", math(String.raw`\vec e\in M(\varphi)`),
                        " を取り、軌道列を ",
                        math(String.raw`\gamma:=\gamma_{\varphi}(\vec e)`), "（",
                        "参照用ノート「不採用経路: 軌道列」",
                        "）と置く。このとき、ある自然数 ", math(String.raw`n\in\mathbb N`), "、",
                        math(String.raw`1\le n`),
                        " と、台の辺が相異なる閉じた非後退辺列の有限列 ",
                        math(String.raw`(\delta_1,\ldots,\delta_n)`),
                        " が存在して、次の三つが成り立つ。",
                      ]),
                      list([
                        [
                          "任意の ", math(String.raw`i\in\{1,\ldots,n\}`), " について ",
                          math(String.raw`n_{\mathrm{ct}}(\delta_i)=0`),
                          "、すなわち通過の頂点は相異なる（接触対数は ",
                          ref("def_contact_pair_count"), "）。",
                        ],
                        [
                          "各 ", math(String.raw`\delta_i`),
                          " の台の辺集合は互いに交わらず、それらの合併は ",
                          math(String.raw`\gamma`), " の台の辺集合に等しい。",
                        ],
                        [
                          "切断線偶奇について自然数の偶奇の組の等式 ",
                          math(String.raw`\left(\left(\sum_{i=1}^{n}h(\delta_i)\right)\bmod2,
\left(\sum_{i=1}^{n}v(\delta_i)\right)\bmod2\right)=\bigl(h(\gamma),v(\gamma)\bigr)`),
                          " が成り立つ（二つの切断線偶奇は ",
                          ref("def_edge_sequence_seam_parities"), "）。",
                        ],
                      ]),
      paragraph(["元の証明:"]),
                      paragraph([
                        "準備。", "参照用ノート「不採用経路: 非後退置換の集合」", " により ",
                        math(String.raw`\varphi`), " は、任意の ",
                        math(String.raw`\vec f\in\vec E_L`), " について ",
                        math(String.raw`\varphi(\vec f)\ne\vec f\Longrightarrow\varphi(\vec f)\in\operatorname{Next}(\vec f)`),
                        " を満たし、", math(String.raw`\vec e\in M(\varphi)`), " は ",
                        math(String.raw`\varphi(\vec e)\ne\vec e`), " を意味する（",
                        "参照用ノート「不採用経路: 動く辺の軌道族による分割」の置換が動かす向き付き辺の集合", "）。したがって ",
                        "参照用ノート「不採用経路: 動く辺の軌道列の閉路性」",
                        " が適用でき、第二の主張により ", math(String.raw`\gamma`),
                        " は閉じた非後退辺列である（", ref("def_closed_nonbacktracking_walk"),
                        "）。",
                      ]),
                      paragraph([
                        "本体。動く辺の集合が反転対を含まないという仮定の下で、",
                        "退避した「反転対を含まない軌道列の台の辺の相異性」により ",
                        math(String.raw`\gamma`),
                        " の台の辺は相異なる。準備と合わせて、", math(String.raw`\gamma`),
                        " は台の辺が相異なる閉じた非後退辺列なので、",
                        "参照用ノート「接触点分割の旧帰納法」",
                        " の仮定を満たす。その結論が与える自然数 ", math(String.raw`n`),
                        "、", math(String.raw`1\le n`), " と有限列 ",
                        math(String.raw`(\delta_1,\ldots,\delta_n)`),
                        " は、主張の三条件そのものを満たす。全過程は有限集合の数え上げと",
                        "自然数の演算だけで閉じ、実数体も複素数体も現れない。",
                      ]),
    ],
  },
  {
    id: "note_kac_ward_cut_flag_congruence_start_recovery_archived",
    targets: ["def_kac_ward_determinants"],
    title: { text: "不採用経路: 切断旗の合同条件による始点復元" },
    body: [
      paragraph(["Pfaffian 経路で平方恒等式を閉じたため、切断旗による支持係数の再構成は採らない。元の主張と証明を保存する。"]),
      paragraph(["元の主張:"]),
                      paragraph([
                        math(String.raw`L,n\in\mathbb N`), "、", math(String.raw`2\le L`), " とし、",
                        math(String.raw`i\in\{0,\ldots,n-1\}`), " ごとに累積変位 ",
                        math(String.raw`\delta_i\in\mathbb Z`), " と切断旗 ",
                        math(String.raw`(z_i,\ell_i)\in\{0,1\}^2`), " を取り、",
                        math(String.raw`z_i\ell_i=0`), " とする。整数 ", math(String.raw`u`),
                        " の ", math(String.raw`0`), " 以上 ", math(String.raw`L-1`),
                        " 以下の剰余を ", math(String.raw`[u]_L`), " と書く。始点候補の集合を",
                      ]),
                      displayMath(String.raw`S:=\left\{r\in\{0,\ldots,L-1\}:
\forall i,\quad
\bigl(z_i=1\Longleftrightarrow[r+\delta_i]_L=0\bigr)\ \land
\bigl(\ell_i=1\Longleftrightarrow[r+\delta_i]_L=L-1\bigr)
\right\}`),
                      paragraph(["と定める。また、正の切断旗が強制する剰余類の集合と、負の切断旗が除外する剰余類の集合を"]),
                      displayMath(String.raw`\begin{aligned}
F&:=\left\{[-\delta_i]_L:z_i=1\right\}
\cup\left\{[L-1-\delta_i]_L:\ell_i=1\right\},\\
B&:=\left\{[-\delta_i]_L:z_i=0\right\}
\cup\left\{[L-1-\delta_i]_L:\ell_i=0\right\}
\end{aligned}`),
                      paragraph(["と定める。このとき整数の有限集合の等式"]),
                      displayMath(String.raw`S=\left\{r\in\{0,\ldots,L-1\}:
\bigl(\forall f\in F,\ r=f\bigr)\ \land\ r\notin B
\right\}`),
                      paragraph([
                        "が成り立つ。したがって始点候補は、方向列の累積変位から作った有限個の等式と除外条件だけで復元でき、",
                        "トーラスの全頂点を先に列挙する必要はない。扱う量は有限集合と整数の剰余だけであり、実数体も複素数体も現れない。",
                      ]),

      paragraph(["元の証明:"]),
                      paragraph([math(String.raw`r\in\{0,\ldots,L-1\}`), " を固定する。まず ", math(String.raw`r\in S`), " とする。任意の ", math(String.raw`f\in F`), " を取る。"]),
                      list([
                        [
                          math(String.raw`f=[-\delta_i]_L`), " かつ ", math(String.raw`z_i=1`), " となる ", math(String.raw`i`), " がある場合、",
                          math(String.raw`r`), " が満たす切断旗の同値条件から ", math(String.raw`[r+\delta_i]_L=0`), " である。よって ",
                          displayMath(String.raw`\begin{aligned}
r&=[-\delta_i]_L&&\bigl(\because\ [r+\delta_i]_L=0\text{ の合同式の移項}\bigr)\\
&=f&&\bigl(\because\ f=[-\delta_i]_L\text{ の仮定}\bigr)
\end{aligned}`),
                        ],
                        [
                          math(String.raw`f=[L-1-\delta_i]_L`), " かつ ", math(String.raw`\ell_i=1`), " となる ", math(String.raw`i`), " がある場合も、",
                          math(String.raw`[r+\delta_i]_L=L-1`), " から ",
                          displayMath(String.raw`\begin{aligned}
r&=[L-1-\delta_i]_L&&\bigl(\because\ [r+\delta_i]_L=L-1\text{ の合同式の移項}\bigr)\\
&=f&&\bigl(\because\ f=[L-1-\delta_i]_L\text{ の仮定}\bigr)
\end{aligned}`),
                        ],
                      ]),
                      paragraph([
                        "従って ", math(String.raw`\forall f\in F,\ r=f`), " である。一方、もし ", math(String.raw`r\in B`), " なら、",
                        "ある負の切断旗に対応する剰余が ", math(String.raw`r`), " に等しい。零側なら ", math(String.raw`[r+\delta_i]_L=0`),
                        "、末尾側なら ", math(String.raw`[r+\delta_i]_L=L-1`), " となり、対応する旗が ", math(String.raw`0`),
                        " であることと ", math(String.raw`S`), " の同値条件が矛盾する。従って ", math(String.raw`r\notin B`), " である。",
                      ]),
                      paragraph([
                        "逆に ", math(String.raw`\forall f\in F,\ r=f`), " かつ ", math(String.raw`r\notin B`), " とする。任意の ", math(String.raw`i`),
                        " を取る。", math(String.raw`z_i=1`), " なら ", math(String.raw`[-\delta_i]_L\in F`), " なので ",
                        math(String.raw`r=[-\delta_i]_L`), " である。従って",
                      ]),
                      displayMath(String.raw`\begin{aligned}
[r+\delta_i]_L
&=[[-\delta_i]_L+\delta_i]_L&&\bigl(\because\ r=[-\delta_i]_L\bigr)\\
&=0&&\bigl(\because\ \text{剰余の定義}\bigr).
\end{aligned}`),
                      paragraph([
                        "逆に ",
                        math(String.raw`z_i=0`), " なら ", math(String.raw`[-\delta_i]_L\in B`), " であり、",
                        math(String.raw`r\notin B`), " から ", math(String.raw`r\ne[-\delta_i]_L`), "、従って ",
                        math(String.raw`[r+\delta_i]_L\ne0`), " である。同じ議論を ", math(String.raw`\ell_i`), " と ",
                        math(String.raw`[L-1-\delta_i]_L`), " へ適用すると、", math(String.raw`\ell_i=1\Longleftrightarrow[r+\delta_i]_L=L-1`),
                        " を得る。よって ", math(String.raw`r\in S`), " である。両包含から表示した集合の等式を得る。",
                      ]),

    ],
  },
  {
    id: "note_kac_ward_path_reversal_contact_pair_preservation_archived",
    targets: ["def_kac_ward_determinants"],
    title: { text: "不採用経路: 経路反転と接触対の対応" },
    body: [
      paragraph(["Pfaffian 経路で平方恒等式を閉じたため、接触対の経路反転軌道による直接比較は採らない。元の主張と証明を保存する。"]),
      paragraph(["元の主張:"]),
                      paragraph([
                        math(String.raw`L\ge1`), " とし、",
                        math(String.raw`\varphi\in\operatorname{Perm}_{\mathrm{nb}}(\vec E_L)`),
                        "（", "参照用ノート「不採用経路: 非後退置換の集合」", "）を取る。接触対 ",
                        math(String.raw`P=\{\vec e,\vec f\}\in\operatorname{Ct}(\varphi)`),
                        "（", "参照用ノート「不採用経路: 標準接触対の平滑化」", "）に対し、二元部分集合",
                      ]),
                      displayMath(String.raw`\Psi_{\varphi}(P):=\bigl\{\,\iota\bigl(\varphi(\vec e)\bigr),\
\iota\bigl(\varphi(\vec f)\bigr)\,\bigr\}`),
                      paragraph([
                        "を定める（", math(String.raw`\iota`), " は ", ref("def_edge_reversal"),
                        "、経路反転 ", math(String.raw`\mathcal T`), " は ",
                        "参照用ノート「不採用経路: 置換の経路反転」", "）。このとき",
                      ]),
                      list([
                        [math(String.raw`\Psi_{\varphi}`), " は ",
                          math(String.raw`\operatorname{Ct}(\varphi)`), " から ",
                          math(String.raw`\operatorname{Ct}(\mathcal T(\varphi))`),
                          " への全単射であり、その逆写像は ",
                          math(String.raw`\Psi_{\mathcal T(\varphi)}`), " である。"],
                        [math(String.raw`N_{\mathrm{ct}}(\mathcal T(\varphi))=N_{\mathrm{ct}}(\varphi)`),
                          " である（", "参照用ノート「不採用経路: 置換の接触対の個数」", "）。"],
                        [math(String.raw`P`), " が ", math(String.raw`\varphi`),
                          " の切り替え可能な接触対（", "参照用ノート「不採用経路: 切り替え可能な接触の平滑化」",
                          "）であることと、", math(String.raw`\Psi_{\varphi}(P)`), " が ",
                          math(String.raw`\mathcal T(\varphi)`),
                          " の切り替え可能な接触対であることは同値である。"],
                      ]),
                      paragraph([
                        "この判定は有限集合の元の比較だけで足り、実数体も複素数体も使わない。",
                      ]),
      paragraph(["元の証明:"]),
                      paragraph([
                        "準備として三つの事実を置く。第一に、任意の ",
                        math(String.raw`\vec g\in M(\varphi)`), "（", "参照用ノート「不採用経路: 動く辺の軌道族による分割」の置換が動かす向き付き辺の集合",
                        "）について ", math(String.raw`\varphi(\vec g)\in M(\varphi)`),
                        " である。実際、もし ",
                        math(String.raw`\varphi\bigl(\varphi(\vec g)\bigr)=\varphi(\vec g)`),
                        " なら ", math(String.raw`\varphi`), " の単射性（", ref("def_row_permutation"),
                        "）から ", math(String.raw`\varphi(\vec g)=\vec g`), " となり、",
                        math(String.raw`\vec g\in M(\varphi)`), " に反する。第二に、任意の ",
                        math(String.raw`\vec g\in\vec E_L`), " について、",
                      ]),
                      displayMath(String.raw`\begin{aligned}
\mathcal T(\varphi)\bigl(\iota(\varphi(\vec g))\bigr)
&=\iota\Bigl(\varphi^{-1}\Bigl(\iota\bigl(\iota(\varphi(\vec g))\bigr)\Bigr)\Bigr)
&&\bigl(\because\ \text{参照用ノート「不採用経路: 置換の経路反転」}\bigr)\\
&=\iota\bigl(\varphi^{-1}\bigl(\varphi(\vec g)\bigr)\bigr)
&&\bigl(\because\ \blkref{claim_reversal_is_involution}\bigr)\\
&=\iota(\vec g)
&&\bigl(\because\ \varphi^{-1}\circ\varphi\text{ は恒等写像（逆写像の定義）}\bigr)
\end{aligned}`),
                      paragraph([
                        "である。第三に、任意の ", math(String.raw`\vec g\in\vec E_L`), " について ",
                        math(String.raw`\operatorname{tgt}(\iota(\vec g))=\operatorname{src}(\vec g)`),
                        " である（", ref("def_edge_reversal"), " と ",
                        ref("def_oriented_edge_endpoints"),
                        " により、反転は二つの端点写像の値を入れ替える）。",
                      ]),
                      paragraph([
                        "第一の主張を示す。", math(String.raw`P=\{\vec e,\vec f\}\in\operatorname{Ct}(\varphi)`),
                        " を取る。", "参照用ノート「不採用経路: 標準接触対の平滑化」", " により ",
                        math(String.raw`\vec e,\vec f\in M(\varphi)`), "、",
                        math(String.raw`\vec e\ne\vec f`), "、",
                        math(String.raw`\operatorname{tgt}(\vec e)=\operatorname{tgt}(\vec f)`),
                        " である。準備の第一の事実により ",
                        math(String.raw`\varphi(\vec e),\varphi(\vec f)\in M(\varphi)`), " なので、",
                        "参照用ノート「不採用経路: 経路反転による非後退置換ファイバーの保存」", " の第一の主張により ",
                        math(String.raw`\iota(\varphi(\vec e)),\iota(\varphi(\vec f))\in M(\mathcal T(\varphi))`),
                        " である。", math(String.raw`\iota`), " と ", math(String.raw`\varphi`),
                        " はともに単射（", ref("claim_reversal_is_involution"), "、",
                        ref("def_row_permutation"), "）なので ",
                        math(String.raw`\iota(\varphi(\vec e))\ne\iota(\varphi(\vec f))`),
                        " である。終点の一致を確かめる。",
                      ]),
                      displayMath(String.raw`\begin{aligned}
\operatorname{tgt}\bigl(\iota(\varphi(\vec e))\bigr)
&=\operatorname{src}\bigl(\varphi(\vec e)\bigr)
&&\bigl(\because\ \text{準備の第三の事実}\bigr)\\
&=\operatorname{tgt}(\vec e)
&&\bigl(\because\ \vec e\in M(\varphi)\text{ と }\text{参照用ノート「不採用経路: 非後退置換の集合」},\ \blkref{def_nonbacktracking_successors}\bigr)\\
&=\operatorname{tgt}(\vec f)
&&\bigl(\because\ \text{接触の仮定。参照用ノート「不採用経路: 標準接触対の平滑化」}\bigr)\\
&=\operatorname{src}\bigl(\varphi(\vec f)\bigr)
&&\bigl(\because\ \vec f\in M(\varphi)\text{ と }\text{参照用ノート「不採用経路: 非後退置換の集合」},\ \blkref{def_nonbacktracking_successors}\bigr)\\
&=\operatorname{tgt}\bigl(\iota(\varphi(\vec f))\bigr)
&&\bigl(\because\ \text{準備の第三の事実}\bigr)
\end{aligned}`),
                      paragraph([
                        "したがって ", math(String.raw`\Psi_{\varphi}(P)\in\operatorname{Ct}(\mathcal T(\varphi))`),
                        " であり、", math(String.raw`\Psi_{\varphi}`), " は ",
                        math(String.raw`\operatorname{Ct}(\varphi)`), " から ",
                        math(String.raw`\operatorname{Ct}(\mathcal T(\varphi))`),
                        " への写像である。", "参照用ノート「不採用経路: 経路反転による非後退置換ファイバーの保存」",
                        " により ", math(String.raw`\mathcal T(\varphi)\in\operatorname{Perm}_{\mathrm{nb}}(\vec E_L)`),
                        " かつ ", math(String.raw`\mathcal T(\mathcal T(\varphi))=\varphi`),
                        " なので、同じ構成を ", math(String.raw`\mathcal T(\varphi)`), " へ適用すると ",
                        math(String.raw`\Psi_{\mathcal T(\varphi)}`), " は ",
                        math(String.raw`\operatorname{Ct}(\mathcal T(\varphi))`), " から ",
                        math(String.raw`\operatorname{Ct}(\varphi)`), " への写像である。合成を計算する。",
                      ]),
                      displayMath(String.raw`\begin{aligned}
\Psi_{\mathcal T(\varphi)}\bigl(\Psi_{\varphi}(P)\bigr)
&=\bigl\{\,\iota\Bigl(\mathcal T(\varphi)\bigl(\iota(\varphi(\vec e))\bigr)\Bigr),\
\iota\Bigl(\mathcal T(\varphi)\bigl(\iota(\varphi(\vec f))\bigr)\Bigr)\,\bigr\}
&&\bigl(\because\ \Psi\text{ の定義の二回の適用}\bigr)\\
&=\bigl\{\,\iota(\iota(\vec e)),\ \iota(\iota(\vec f))\,\bigr\}
&&\bigl(\because\ \text{準備の第二の事実}\bigr)\\
&=\{\vec e,\vec f\}
&&\bigl(\because\ \blkref{claim_reversal_is_involution}\bigr)\\
&=P
&&\bigl(\because\ P=\{\vec e,\vec f\}\text{ の定義}\bigr)
\end{aligned}`),
                      paragraph([
                        "同じ計算を ", math(String.raw`\mathcal T(\varphi)`), " と ",
                        math(String.raw`\mathcal T(\mathcal T(\varphi))=\varphi`), " の順で行うと ",
                        math(String.raw`\Psi_{\varphi}\circ\Psi_{\mathcal T(\varphi)}`), " も ",
                        math(String.raw`\operatorname{Ct}(\mathcal T(\varphi))`),
                        " の恒等写像である。互いに逆写像を持つ写像は全単射なので、第一の主張が従う。",
                      ]),
                      paragraph([
                        "第二の主張は、二つの有限集合 ",
                        math(String.raw`\operatorname{Ct}(\varphi)`), " と ",
                        math(String.raw`\operatorname{Ct}(\mathcal T(\varphi))`),
                        " の間に全単射があるので元の個数が等しいこと（",
                        "参照用ノート「不採用経路: 置換の接触対の個数」", "）そのものである。",
                      ]),
                      paragraph([
                        "第三の主張を示す。", "参照用ノート「接触対の切り替え可能性の局所判定」",
                        " を ", math(String.raw`\mathcal T(\varphi)`), " と接触対 ",
                        math(String.raw`\Psi_{\varphi}(P)=\{\iota(\varphi(\vec e)),\iota(\varphi(\vec f))\}`),
                        " へ適用すると、切り替え可能性は四つの不等式の連言と同値である。各不等式を同値変形する。",
                      ]),
                      displayMath(String.raw`\begin{aligned}
\mathcal T(\varphi)\bigl(\iota(\varphi(\vec f))\bigr)\ne\iota\bigl(\iota(\varphi(\vec e))\bigr)
&\Longleftrightarrow
\iota(\vec f)\ne\varphi(\vec e)
&&\bigl(\because\ \text{準備の第二の事実と }\blkref{claim_reversal_is_involution}\bigr)\\
\mathcal T(\varphi)\bigl(\iota(\varphi(\vec e))\bigr)\ne\iota\bigl(\iota(\varphi(\vec f))\bigr)
&\Longleftrightarrow
\iota(\vec e)\ne\varphi(\vec f)
&&\bigl(\because\ \text{準備の第二の事実と }\blkref{claim_reversal_is_involution}\bigr)\\
\mathcal T(\varphi)\bigl(\iota(\varphi(\vec f))\bigr)\ne\iota(\varphi(\vec e))
&\Longleftrightarrow
\vec f\ne\varphi(\vec e)
&&\bigl(\because\ \text{準備の第二の事実と }\iota\text{ の単射性（}\blkref{claim_reversal_is_involution}\text{）}\bigr)\\
\mathcal T(\varphi)\bigl(\iota(\varphi(\vec e))\bigr)\ne\iota(\varphi(\vec f))
&\Longleftrightarrow
\vec e\ne\varphi(\vec f)
&&\bigl(\because\ \text{準備の第二の事実と }\iota\text{ の単射性（}\blkref{claim_reversal_is_involution}\text{）}\bigr)
\end{aligned}`),
                      paragraph([
                        "右側の四条件の連言は、", "参照用ノート「接触対の切り替え可能性の局所判定」",
                        " が ", math(String.raw`\varphi`), " と ", math(String.raw`P=\{\vec e,\vec f\}`),
                        " について与える四つの不等式 ",
                        math(String.raw`\varphi(\vec f)\ne\iota(\vec e)`), "、",
                        math(String.raw`\varphi(\vec e)\ne\iota(\vec f)`), "、",
                        math(String.raw`\varphi(\vec f)\ne\vec e`), "、",
                        math(String.raw`\varphi(\vec e)\ne\vec f`),
                        " の連言と、順序を入れ替えただけで一致する（等号の否定は両辺の入れ替えで不変である）。",
                        "したがって ", math(String.raw`P`), " の切り替え可能性と ",
                        math(String.raw`\Psi_{\varphi}(P)`),
                        " の切り替え可能性は同値である。全過程は有限集合の写像の合成と元の比較だけで閉じる。",
                      ]),
    ],
  },
  {
    id: "note_kac_ward_selection_complement_sign_preserving_involution_archived",
    targets: ["def_signed_even_subgraph_polynomial"],
    title: { text: "不採用経路: 選択補集合の符号保存対合" },
    body: [
      paragraph(["Pfaffian 経路で平方恒等式を閉じたため、選択補集合の軌道による直接比較は採らない。元の主張と証明を保存する。"]),
      paragraph(["元の主張:"]),
                      paragraph([
                        math(String.raw`L\ge1`), "、", math(String.raw`(a,b)\in\mathcal S`),
                        "（", ref("def_spin_structures"), "）とし、互いに素な辺集合 ",
                        math(String.raw`D,E\subseteq E_L`), " は ", math(String.raw`\operatorname{Even}_L(E)`),
                        "（", ref("def_even_edge_subset"), "）を満たすとする。写像",
                      ]),
                      displayMath(String.raw`\kappa_{D,E}:\mathcal C_L(D,E)\longrightarrow\mathcal C_L(D,E),\qquad
\kappa_{D,E}(C):=E\setminus C`),
                      paragraph(["は対合であり、任意の ", math(String.raw`C\in\mathcal C_L(D,E)`), " について"]),
                      displayMath(String.raw`\vartheta^{a,b}_L\bigl(D,E;\kappa_{D,E}(C)\bigr)
=\vartheta^{a,b}_L(D,E;C)`),
                      paragraph([
                        "が成り立つ。したがって ", math(String.raw`\kappa_{D,E}`), " は二つの符号別選択集合 ",
                        math(String.raw`\mathcal C^{+}_L(D,E;a,b)`), " と ", math(String.raw`\mathcal C^{-}_L(D,E;a,b)`),
                        " をそれぞれ保つ。さらに ", math(String.raw`E\ne\varnothing`), " なら不動点を持たない。選択集合と符号指数は ",
                        "参照用ノート「不採用経路: 選択和の符号付き数え上げ表示」", " で定めた。全て有限辺集合の差・等号と整数の有限演算だけで判定でき、実数体も複素数体も現れない。",
                      ]),
      paragraph(["元の証明:"]),
                      paragraph([
                        math(String.raw`C\in\mathcal C_L(D,E)`), " を取る。", "参照用ノート「不採用経路: 共通辺と単純通過辺を固定した偶部分グラフ対」",
                        " により ", math(String.raw`C\subseteq E`), " かつ ", math(String.raw`\operatorname{Even}_L(D\cup C)`),
                        " である。さらに ", "参照用ノート「不採用経路: 偶部分グラフ対は一方へ入れる単純通過辺の選び方で数えられる」", " の逆写像により ",
                        math(String.raw`\operatorname{Even}_L\bigl(D\cup(E\setminus C)\bigr)`), " である。したがって ",
                        math(String.raw`E\setminus C\in\mathcal C_L(D,E)`), " であり、", math(String.raw`\kappa_{D,E}`),
                        " は選択集合から自分自身への写像として定まる。",
                      ]),
                      paragraph(["補集合を二回取ると、"]),
                      displayMath(String.raw`\begin{aligned}
\kappa_{D,E}\bigl(\kappa_{D,E}(C)\bigr)
&=E\setminus(E\setminus C)
&&\bigl(\because\ \kappa_{D,E}\text{ の定義}\bigr)\\
&=C
&&\bigl(\because\ C\subseteq E\text{ と有限集合の差の定義}\bigr)
\end{aligned}`),
                      paragraph([
                        "なので対合である。符号指数では、", math(String.raw`C`), " を ", math(String.raw`E\setminus C`),
                        " に替えると二つの偶部分グラフ ", math(String.raw`D\cup C`), " と ",
                        math(String.raw`D\cup(E\setminus C)`), " が交換される。符号指数はこの二つに対する同じ三項の和なので、整数の加法の可換性により",
                      ]),
                      displayMath(String.raw`\vartheta^{a,b}_L\bigl(D,E;\kappa_{D,E}(C)\bigr)
=\vartheta^{a,b}_L(D,E;C)
\qquad\bigl(\because\ \text{参照用ノート「不採用経路: 選択和の符号付き数え上げ表示」}\text{ の符号指数の定義と }\mathbb Z\text{ の加法の可換性}\bigr)`),
                      paragraph([
                        "を得る。両辺を ", math(String.raw`(-1)`), " の指数に入れれば符号も等しいので、",
                        math(String.raw`\kappa_{D,E}`), " は正符号集合と負符号集合をそれぞれ保つ。最後に ",
                        math(String.raw`E\ne\varnothing`), " とし、もし ", math(String.raw`\kappa_{D,E}(C)=C`),
                        " なら、", math(String.raw`e\in E`), " を一つ取る。", math(String.raw`e\in C`),
                        " と ", math(String.raw`e\in E\setminus C`), " の一方だけが成り立つ一方、集合の等号から両者は同値となり矛盾する。よって不動点は無い。",
                      ]),
    ],
  },
  {
    id: "note_kac_ward_path_reversal_switchable_classification_archived",
    targets: ["def_kac_ward_determinants"],
    title: { text: "不採用経路: 経路反転による接触対の分類保存" },
    body: [
      paragraph(["Pfaffian 経路で平方恒等式を閉じたため、接触対を分類して経路反転軌道を直接比較する経路は採らない。元の定義・主張・証明を保存する。"]),
      paragraph(["元の定義:"]),
                          paragraph([
                            math(String.raw`\varphi\in\operatorname{Perm}_{\mathrm{nb}}(\vec E_L)`),
                            "（", "参照用ノート「不採用経路: 非後退置換の集合」", "）に対し、切り替え可能な接触対の集合を",
                          ]),
                          displayMath(String.raw`\operatorname{Ct}_{\mathrm{sw}}(\varphi):=\bigl\{\,P\in\operatorname{Ct}(\varphi)\ \bigm|\
P\text{ は }\varphi\text{ の切り替え可能な接触対}\,\bigr\}`),
                          paragraph([
                            "と定め、その元の個数を ",
                            math(String.raw`N_{\mathrm{sw}}(\varphi):=\lvert\operatorname{Ct}_{\mathrm{sw}}(\varphi)\rvert\in\mathbb N`),
                            " と書く（接触対の集合 ", math(String.raw`\operatorname{Ct}(\varphi)`), " は ",
                            "参照用ノート「不採用経路: 標準接触対の平滑化」", "、切り替え可能な接触対は ",
                            "参照用ノート「不採用経路: 切り替え可能な接触の平滑化」",
                            "。ここで二重の縦棒は有限集合の元の個数を表す）。さらに三つの有限集合を",
                          ]),
                          displayMath(String.raw`\begin{aligned}
\mathcal Z_L&:=\bigl\{\,\varphi\in\operatorname{Perm}_{\mathrm{nb}}(\vec E_L)\ \bigm|\ N_{\mathrm{ct}}(\varphi)=0\,\bigr\},\\
\mathcal X_L&:=\bigl\{\,\varphi\in\operatorname{Perm}_{\mathrm{nb}}(\vec E_L)\ \bigm|\ N_{\mathrm{sw}}(\varphi)\ge1\,\bigr\},\\
\mathcal Y_L&:=\bigl\{\,\varphi\in\operatorname{Perm}_{\mathrm{nb}}(\vec E_L)\ \bigm|\ N_{\mathrm{ct}}(\varphi)\ge1,\ N_{\mathrm{sw}}(\varphi)=0\,\bigr\}
\end{aligned}`),
                          paragraph([
                            "と定める（接触対の個数 ", math(String.raw`N_{\mathrm{ct}}`), " は ",
                            "参照用ノート「不採用経路: 置換の接触対の個数」", "）。",
                            math(String.raw`\operatorname{Ct}_{\mathrm{sw}}(\varphi)\subseteq\operatorname{Ct}(\varphi)`),
                            " なので ", math(String.raw`N_{\mathrm{sw}}(\varphi)\le N_{\mathrm{ct}}(\varphi)`),
                            " であり、とくに ", math(String.raw`N_{\mathrm{sw}}(\varphi)\ge1`), " なら ",
                            math(String.raw`N_{\mathrm{ct}}(\varphi)\ge1`), " である。したがって任意の ",
                            math(String.raw`\varphi\in\operatorname{Perm}_{\mathrm{nb}}(\vec E_L)`), " は、",
                            math(String.raw`N_{\mathrm{ct}}(\varphi)=0`), " か、",
                            math(String.raw`N_{\mathrm{ct}}(\varphi)\ge1`), " かつ ",
                            math(String.raw`N_{\mathrm{sw}}(\varphi)\ge1`), " か、",
                            math(String.raw`N_{\mathrm{ct}}(\varphi)\ge1`), " かつ ",
                            math(String.raw`N_{\mathrm{sw}}(\varphi)=0`),
                            " のちょうど一つを満たし、三集合 ",
                            math(String.raw`\mathcal Z_L,\mathcal X_L,\mathcal Y_L`),
                            " は互いに素で、その合併は ",
                            math(String.raw`\operatorname{Perm}_{\mathrm{nb}}(\vec E_L)`),
                            " 全体である。この分類は接触対の集合と各対の切り替え可能性だけで定まり、",
                            "接触対の間の順序（", "参照用ノート「不採用経路: 標準接触対の平滑化」", " の ",
                            math(String.raw`\preceq`),
                            "）を用いない。所属は有限集合の元の比較と自然数の比較で判定でき、実数体も複素数体も現れない。",
                          ]),
      paragraph(["元の主張:"]),
                      paragraph([
                        math(String.raw`L\ge1`), " とし、",
                        math(String.raw`\varphi\in\operatorname{Perm}_{\mathrm{nb}}(\vec E_L)`),
                        "（", "参照用ノート「不採用経路: 非後退置換の集合」", "）を取る。経路反転 ",
                        math(String.raw`\mathcal T`), " は ", "参照用ノート「不採用経路: 置換の経路反転」",
                        "、接触対の対応 ", math(String.raw`\Psi_{\varphi}`), " は ",
                        "参照用ノート「不採用経路: 経路反転と接触対の対応」",
                        "、切り替え可能な接触対の集合 ",
                        math(String.raw`\operatorname{Ct}_{\mathrm{sw}}`), "・その個数 ",
                        math(String.raw`N_{\mathrm{sw}}`), "・三集合 ",
                        math(String.raw`\mathcal Z_L,\mathcal X_L,\mathcal Y_L`), " は ",
                        "上記の定義", " とする。このとき",
                      ]),
                      list([
                        [math(String.raw`\Psi_{\varphi}`), " の ",
                          math(String.raw`\operatorname{Ct}_{\mathrm{sw}}(\varphi)`), " への制限は ",
                          math(String.raw`\operatorname{Ct}_{\mathrm{sw}}(\varphi)`), " から ",
                          math(String.raw`\operatorname{Ct}_{\mathrm{sw}}(\mathcal T(\varphi))`),
                          " への全単射であり、",
                          math(String.raw`N_{\mathrm{sw}}(\mathcal T(\varphi))=N_{\mathrm{sw}}(\varphi)`),
                          " である。"],
                        ["経路反転 ", math(String.raw`\mathcal T`), " は三集合 ",
                          math(String.raw`\mathcal Z_L,\mathcal X_L,\mathcal Y_L`),
                          " のそれぞれから自分自身への写像である。"],
                        ["任意の添字 ", math(String.raw`(D,E)`),
                          "（", "退避したファイバーの定義", "）、任意の ",
                          math(String.raw`(a,b)\in\mathcal S`), "（", ref("def_spin_structures"),
                          "）、任意の ", math(String.raw`\epsilon\in\{-1,1\}`),
                          " と、三集合のいずれか一つ ", math(String.raw`\mathcal P\in\{\mathcal Z_L,\mathcal X_L,\mathcal Y_L\}`),
                          " について、", math(String.raw`\mathcal T`), " は集合 ",
                          math(String.raw`\bigl\{\,\varphi'\in\mathcal N_L(D,E)\cap\mathcal P\ \bigm|\ \mathcal W^{a,b}_L(\varphi')=\epsilon\,\bigr\}`),
                          " の上の対合である（位相寄与 ", math(String.raw`\mathcal W^{a,b}_L`), " は ",
                          "参照用ノート「不採用経路: 非後退置換一つの位相寄与」", "）。"],
                      ]),
                      paragraph([
                        "したがってこの分類は、接触対の間に順序を選ばずに定まり、経路反転で保たれる。",
                        "全て有限集合の写像と円分体 ",
                        math(String.raw`\mathbb Q(\zeta_8)\subseteq\overline{\mathbb Q}`),
                        " の元を比較して判定でき、実数体も複素数体も現れない。",
                      ]),
      paragraph(["元の証明:"]),
                      paragraph([
                        "第一の主張を示す。", math(String.raw`P\in\operatorname{Ct}_{\mathrm{sw}}(\varphi)`),
                        " を取る。", "上記の定義", " により ",
                        math(String.raw`P\in\operatorname{Ct}(\varphi)`), " であり、",
                        math(String.raw`P`), " は ", math(String.raw`\varphi`),
                        " の切り替え可能な接触対である。",
                        "参照用ノート「不採用経路: 経路反転と接触対の対応」",
                        " の第一の主張により ",
                        math(String.raw`\Psi_{\varphi}(P)\in\operatorname{Ct}(\mathcal T(\varphi))`),
                        " であり、第三の主張により ", math(String.raw`\Psi_{\varphi}(P)`), " は ",
                        math(String.raw`\mathcal T(\varphi)`), " の切り替え可能な接触対である。ゆえに ",
                        math(String.raw`\Psi_{\varphi}(P)\in\operatorname{Ct}_{\mathrm{sw}}(\mathcal T(\varphi))`),
                        "（", "上記の定義",
                        "）であり、", math(String.raw`\Psi_{\varphi}`), " の制限は ",
                        math(String.raw`\operatorname{Ct}_{\mathrm{sw}}(\varphi)`), " から ",
                        math(String.raw`\operatorname{Ct}_{\mathrm{sw}}(\mathcal T(\varphi))`),
                        " への写像である。",
                      ]),
                      paragraph([
                        "参照用ノート「不採用経路: 経路反転による非後退置換ファイバーの保存」", " により ",
                        math(String.raw`\mathcal T(\varphi)\in\operatorname{Perm}_{\mathrm{nb}}(\vec E_L)`),
                        " かつ ", math(String.raw`\mathcal T(\mathcal T(\varphi))=\varphi`),
                        " なので、同じ議論を ", math(String.raw`\mathcal T(\varphi)`),
                        " へ適用すると、", math(String.raw`\Psi_{\mathcal T(\varphi)}`), " の制限は ",
                        math(String.raw`\operatorname{Ct}_{\mathrm{sw}}(\mathcal T(\varphi))`), " から ",
                        math(String.raw`\operatorname{Ct}_{\mathrm{sw}}(\varphi)`), " への写像である。",
                        "参照用ノート「不採用経路: 経路反転と接触対の対応」", " の第一の主張により ",
                        math(String.raw`\Psi_{\mathcal T(\varphi)}\circ\Psi_{\varphi}`), " は ",
                        math(String.raw`\operatorname{Ct}(\varphi)`), " の恒等写像、",
                        math(String.raw`\Psi_{\varphi}\circ\Psi_{\mathcal T(\varphi)}`), " は ",
                        math(String.raw`\operatorname{Ct}(\mathcal T(\varphi))`),
                        " の恒等写像なので、部分集合への制限同士の合成もそれぞれ ",
                        math(String.raw`\operatorname{Ct}_{\mathrm{sw}}(\varphi)`), " と ",
                        math(String.raw`\operatorname{Ct}_{\mathrm{sw}}(\mathcal T(\varphi))`),
                        " の恒等写像である。互いに逆写像を持つ写像は全単射なので、制限は全単射である。",
                        "二つの有限集合の間に全単射があるので元の個数は等しく、",
                      ]),
                      displayMath(String.raw`\begin{aligned}
N_{\mathrm{sw}}(\mathcal T(\varphi))
&=\lvert\operatorname{Ct}_{\mathrm{sw}}(\mathcal T(\varphi))\rvert
&&\bigl(\because\ \text{上記の定義}\bigr)\\
&=\lvert\operatorname{Ct}_{\mathrm{sw}}(\varphi)\rvert
&&\bigl(\because\ \Psi_{\varphi}\text{ の制限が全単射}\bigr)\\
&=N_{\mathrm{sw}}(\varphi)
&&\bigl(\because\ \text{上記の定義}\bigr)
\end{aligned}`),
                      paragraph([
                        "である。",
                      ]),
                      paragraph([
                        "第二の主張を示す。三集合の所属条件は、非後退置換であることのほかは ",
                        math(String.raw`N_{\mathrm{ct}}`), " と ", math(String.raw`N_{\mathrm{sw}}`),
                        " についての自然数の等式・不等式だけで書かれている（",
                        "上記の定義", "、",
                        "参照用ノート「不採用経路: 置換の接触対の個数」", "）。",
                        "参照用ノート「不採用経路: 経路反転による非後退置換ファイバーの保存」", " により ",
                        math(String.raw`\mathcal T(\varphi)\in\operatorname{Perm}_{\mathrm{nb}}(\vec E_L)`),
                        " であり、", "参照用ノート「不採用経路: 経路反転と接触対の対応」",
                        " の第二の主張の ",
                        math(String.raw`N_{\mathrm{ct}}(\mathcal T(\varphi))=N_{\mathrm{ct}}(\varphi)`),
                        " と本主張の第一の ",
                        math(String.raw`N_{\mathrm{sw}}(\mathcal T(\varphi))=N_{\mathrm{sw}}(\varphi)`),
                        " を所属条件へ代入すると、",
                        math(String.raw`\varphi\in\mathcal Z_L`), " と ",
                        math(String.raw`\mathcal T(\varphi)\in\mathcal Z_L`), " は同値、",
                        math(String.raw`\varphi\in\mathcal X_L`), " と ",
                        math(String.raw`\mathcal T(\varphi)\in\mathcal X_L`), " は同値、",
                        math(String.raw`\varphi\in\mathcal Y_L`), " と ",
                        math(String.raw`\mathcal T(\varphi)\in\mathcal Y_L`),
                        " は同値である。したがって ", math(String.raw`\mathcal T`),
                        " は三集合のそれぞれから自分自身への写像である。",
                      ]),
                      paragraph([
                        "第三の主張を示す。添字 ", math(String.raw`(D,E)`), "、",
                        math(String.raw`(a,b)\in\mathcal S`), "、",
                        math(String.raw`\epsilon\in\{-1,1\}`), "、",
                        math(String.raw`\mathcal P\in\{\mathcal Z_L,\mathcal X_L,\mathcal Y_L\}`),
                        " を取り、主張の集合の元 ", math(String.raw`\varphi'`), " を取る。",
                        "参照用ノート「不採用経路: 経路反転による非後退置換ファイバーの保存」", " により ",
                        math(String.raw`\mathcal T(\varphi')\in\mathcal N_L(D,E)`), " かつ ",
                        math(String.raw`\mathcal T(\mathcal T(\varphi'))=\varphi'`),
                        " であり、第二の主張により ",
                        math(String.raw`\mathcal T(\varphi')\in\mathcal P`), " である。",
                        "参照用ノート「不採用経路: 経路反転の位相寄与の保存」", " により ",
                        math(String.raw`\mathcal W^{a,b}_L(\mathcal T(\varphi'))=\mathcal W^{a,b}_L(\varphi')=\epsilon`),
                        " なので、", math(String.raw`\mathcal T(\varphi')`),
                        " も主張の集合の元である。二回適用が恒等写像なので、",
                        math(String.raw`\mathcal T`),
                        " の制限はこの集合の上の対合である。なお ",
                        "参照用ノート「不採用経路: 位相寄与は 1 か −1 である」", " により ",
                        math(String.raw`\mathcal W^{a,b}_L(\varphi')\in\{-1,1\}`), " なので、",
                        math(String.raw`\epsilon\in\{-1,1\}`), " の二つの集合は ",
                        math(String.raw`\mathcal N_L(D,E)\cap\mathcal P`),
                        " を尽くす。全過程は有限集合の写像の合成と円分体の元の比較だけで閉じる。",
                      ]),
    ],
  },
  {
    id: "note_kac_ward_path_reversal_phase_preservation_archived",
    targets: ["def_kac_ward_determinants"],
    title: { text: "不採用経路: 経路反転の位相寄与の保存" },
    body: [
      paragraph(["Pfaffian 経路で平方恒等式を閉じたため、経路反転軌道による直接比較は採らない。元の主張と証明を保存する。"]),
      paragraph(["元の主張:"]),
                      paragraph([
                        math(String.raw`L\ge1`), "、", math(String.raw`(a,b)\in\mathcal S`),
                        "（", ref("def_spin_structures"), "）とし、",
                        math(String.raw`\varphi\in\operatorname{Perm}_{\mathrm{nb}}(\vec E_L)`),
                        "（", "参照用ノート「不採用経路: 非後退置換の集合」", "）を取る。このとき ",
                        math(String.raw`\overline{\mathbb Q}`), " の等式",
                      ]),
                      displayMath(String.raw`\mathcal W^{a,b}_L\bigl(\mathcal T(\varphi)\bigr)
=\mathcal W^{a,b}_L(\varphi)`),
                      paragraph([
                        "が成り立つ。したがって、", math(String.raw`D\cap E=\varnothing`), " かつ ",
                        math(String.raw`\operatorname{Even}_L(E)`), "（", ref("def_even_edge_subset"),
                        "）を満たす任意の辺集合 ", math(String.raw`D,E\subseteq E_L`),
                        " について、経路反転 ", math(String.raw`\mathcal T`), " は二つの有限集合",
                      ]),
                      displayMath(String.raw`\bigl\{\,\varphi\in\mathcal N_L(D,E)\ \bigm|\ \mathcal W^{a,b}_L(\varphi)=1\,\bigr\},\qquad
\bigl\{\,\varphi\in\mathcal N_L(D,E)\ \bigm|\ \mathcal W^{a,b}_L(\varphi)=-1\,\bigr\}`),
                      paragraph([
                        "をそれぞれ自分自身へ写す対合である。位相寄与は ",
                        "参照用ノート「不採用経路: 非後退置換一つの位相寄与」",
                        "、経路反転は ", "参照用ノート「不採用経路: 置換の経路反転」",
                        "、ファイバーは ", "退避したファイバーの定義",
                        " で定めた。位相寄与の二つの値は ", "参照用ノート「不採用経路: 位相寄与は 1 か −1 である」",
                        " により尽くされている。全て有限集合上の有限積と代数的数の四則だけで判定でき、実数体も複素数体も現れない。",
                      ]),

      paragraph(["元の証明:"]),
                      paragraph([
                        "まず回転位相の冪 ", math(String.raw`\zeta_8^{-\Theta(\varphi)}`),
                        "（一歩回転数の総和は ", "参照用ノート「不採用経路: 非後退置換の一歩回転数の総和」",
                        "）が ", math(String.raw`\{-1,1\}`), " に属することを示す。",
                        "参照用ノート「不採用経路: 位相寄与の符号付き回転位相冪」", " により ",
                        math(String.raw`\mathcal W^{a,b}_L(\varphi)\ne0`), " なので、求めたい冪から始める。",
                      ]),
                      displayMath(String.raw`\begin{aligned}
\zeta_8^{-\Theta(\varphi)}
&=\mathcal W^{a,b}_L(\varphi)^{-1}\cdot
\Bigl(\mathcal W^{a,b}_L(\varphi)\cdot\zeta_8^{-\Theta(\varphi)}\Bigr)
&&\bigl(\because\ \overline{\mathbb Q}\text{ の逆元と結合則。}\mathcal W^{a,b}_L(\varphi)\ne0\text{ は }\text{参照用ノート「位相寄与の符号付き回転位相冪」}\bigr)\\
&=\mathcal W^{a,b}_L(\varphi)\cdot
\Bigl(\mathcal W^{a,b}_L(\varphi)\cdot\zeta_8^{-\Theta(\varphi)}\Bigr)
&&\bigl(\because\ \mathcal W^{a,b}_L(\varphi)\in\{-1,1\}\text{（}\text{参照用ノート「不採用経路: 位相寄与は 1 か −1 である」}\text{）と }1^{-1}=1,\ (-1)^{-1}=-1\bigr)
\end{aligned}`),
                      paragraph([
                        "右辺は ", math(String.raw`\{-1,1\}`), " の元（",
                        "参照用ノート「不採用経路: 位相寄与は 1 か −1 である」", "）と ",
                        math(String.raw`\{-1,1\}`), " の元（",
                        "参照用ノート「不採用経路: 位相寄与の符号付き回転位相冪」",
                        "）の積であり、", math(String.raw`\{-1,1\}`),
                        " は積で閉じるので、", math(String.raw`\zeta_8^{-\Theta(\varphi)}\in\{-1,1\}`),
                        " である。次に求めたい位相寄与から始める。",
                      ]),
                      displayMath(String.raw`\begin{aligned}
\mathcal W^{a,b}_L\bigl(\mathcal T(\varphi)\bigr)
&=\zeta_8^{-2\Theta(\varphi)}\,\mathcal W^{a,b}_L(\varphi)
&&\bigl(\because\ \text{参照用ノート「経路反転による位相寄与の共役」}\bigr)\\
&=\bigl(\zeta_8^{-\Theta(\varphi)}\bigr)^2\,\mathcal W^{a,b}_L(\varphi)
&&\bigl(\because\ \overline{\mathbb Q}\text{ の指数法則}\bigr)\\
&=1\cdot\mathcal W^{a,b}_L(\varphi)
&&\bigl(\because\ \zeta_8^{-\Theta(\varphi)}\in\{-1,1\}\text{（上で示した）と }1^2=1,\ (-1)^2=1\bigr)\\
&=\mathcal W^{a,b}_L(\varphi)
&&\bigl(\because\ \overline{\mathbb Q}\text{ の単位元}\bigr)
\end{aligned}`),
                      paragraph([
                        "最後に対合の主張を示す。", math(String.raw`D,E`), " を主張のとおり取る。",
                        "参照用ノート「不採用経路: 経路反転による非後退置換ファイバーの保存」", " により ",
                        math(String.raw`\mathcal T`), " はファイバー ", math(String.raw`\mathcal N_L(D,E)`),
                        " から自分自身への全単射であり、二回適用すると恒等写像である。上で示した位相寄与の保存により、",
                        math(String.raw`\mathcal W^{a,b}_L(\varphi)=1`), " なら ",
                        math(String.raw`\mathcal W^{a,b}_L(\mathcal T(\varphi))=1`), "、",
                        math(String.raw`\mathcal W^{a,b}_L(\varphi)=-1`), " なら ",
                        math(String.raw`\mathcal W^{a,b}_L(\mathcal T(\varphi))=-1`),
                        " である。したがって ", math(String.raw`\mathcal T`),
                        " は主張の二つの部分集合をそれぞれ自分自身へ写し、その各々の上で対合である。",
                        "全過程は有限集合上の写像の合成と ", math(String.raw`\overline{\mathbb Q}`),
                        " の四則だけで閉じ、実数体も複素数体も現れない。",
                      ]),

    ],
  },
  {
    id: "note_kac_ward_path_reversal_selection_complement_orbits_archived",
    targets: ["def_kac_ward_determinants"],
    title: { text: "不採用経路: 二つの符号保存対合の軌道分割" },
    body: [
      paragraph(["Pfaffian 経路で平方恒等式を閉じたため、経路反転軌道と選択補集合軌道の直接比較は採らない。元の主張と証明を保存する。"]),
      paragraph(["元の主張:"]),
                      paragraph([
                        math(String.raw`L\ge1`), "、", math(String.raw`(a,b)\in\mathcal S`),
                        "（", ref("def_spin_structures"), "）とし、互いに素な辺集合 ",
                        math(String.raw`D,E\subseteq E_L`), " は ", math(String.raw`\operatorname{Even}_L(E)`),
                        "（", ref("def_even_edge_subset"), "）を満たすとする。", math(String.raw`s\in\{-1,1\}`),
                        " に対し、有限集合",
                      ]),
                      displayMath(String.raw`\begin{aligned}
\mathfrak O^{\mathcal N,s}_L(D,E;a,b)
&:=\Bigl\{\,\{\varphi,\mathcal T(\varphi)\}\ \Bigm|\
\varphi\in\mathcal N_L(D,E),\ \mathcal W^{a,b}_L(\varphi)=s\,\Bigr\},\\
\mathfrak O^{\mathcal C,s}_L(D,E;a,b)
&:=\Bigl\{\,\{C,E\setminus C\}\ \Bigm|\
C\in\mathcal C^s_L(D,E;a,b)\,\Bigr\}
\end{aligned}`),
                      paragraph([
                        "を定める。ここで ", math(String.raw`\mathcal C^1_L:=\mathcal C^+_L`), "、",
                        math(String.raw`\mathcal C^{-1}_L:=\mathcal C^-_L`), " と書く。このとき各集合族は、",
                        "それぞれ対応する符号 ", math(String.raw`s`), " の置換集合と選択集合を互いに素に覆う軌道分割である。",
                        "置換側の各軌道の元の個数は一または二である。選択側の各軌道の元の個数は一または二であり、",
                        math(String.raw`E\ne\varnothing`), " なら全て二である。各軌道上で符号は ", math(String.raw`s`),
                        " に一定である。経路反転と位相寄与は ", "参照用ノート「不採用経路: 経路反転の位相寄与の保存」",
                        "、選択補集合と選択符号は ", "参照用ノート「不採用経路: 選択補集合の符号保存対合」",
                        " で与えられる。全て有限集合の像・等号・元の個数だけで判定できる。",
                      ]),
      paragraph(["元の証明:"]),
                      paragraph([
                        "まず置換側を示す。符号 ", math(String.raw`s`), " の置換 ", math(String.raw`\varphi`),
                        " を取る。", "参照用ノート「不採用経路: 経路反転の位相寄与の保存」", " により ",
                        math(String.raw`\mathcal T(\varphi)`), " も同じファイバーに属して符号 ", math(String.raw`s`),
                        " を持ち、", math(String.raw`\mathcal T(\mathcal T(\varphi))=\varphi`), " である。したがって ",
                        math(String.raw`\{\varphi,\mathcal T(\varphi)\}`), " は符号 ", math(String.raw`s`),
                        " の集合に含まれ、元の個数は一または二である。任意の二軌道が一つの元を共有するとき、",
                        "その共有元に経路反転を適用すれば残る元も一致するので二軌道は等しい。ゆえに軌道族は互いに素で、",
                        "各 ", math(String.raw`\varphi`), " は自分から作った軌道に属するので全体を覆う。",
                      ]),
                      paragraph([
                        "選択側も同じ論法である。", math(String.raw`C\in\mathcal C^s_L(D,E;a,b)`), " を取る。",
                        "参照用ノート「不採用経路: 選択補集合の符号保存対合」", " により ",
                        math(String.raw`E\setminus C`), " は同じ符号集合に属し、",
                      ]),
                      displayMath(String.raw`E\setminus(E\setminus C)=C
\qquad\bigl(\because\ \text{参照用ノート「不採用経路: 選択補集合の符号保存対合」}\bigr)`),
                      paragraph([
                        "従って ",
                        math(String.raw`\{C,E\setminus C\}`), " は一元または二元で、上と同じ対合の論法により、",
                        "これらは符号 ", math(String.raw`s`), " の選択集合を互いに素に覆う。さらに ",
                        math(String.raw`E\ne\varnothing`), " なら同じ既証明により補集合対合は不動点を持たないので、",
                        "各軌道の元の個数は二である。符号一定性は、どちらの軌道も最初から符号 ", math(String.raw`s`),
                        " の集合の部分集合として構成したことによる。",
                      ]),

    ],
  },
  {
    id: "note_kac_ward_weighted_path_reversal_selection_orbit_sums_archived",
    targets: ["def_kac_ward_determinants"],
    title: { text: "不採用経路: 経路反転軌道と選択補集合軌道の重み付き和" },
    body: [
      paragraph(["Pfaffian 経路で平方恒等式を閉じたため、経路反転軌道と選択補集合軌道の直接比較は採らない。元の主張と証明を保存する。"]),
      paragraph(["元の主張:"]),
                      paragraph([
                        math(String.raw`L\ge1`), "、", math(String.raw`(a,b)\in\mathcal S`),
                        " とし、互いに素な辺集合 ", math(String.raw`D,E\subseteq E_L`), " は ",
                        math(String.raw`\operatorname{Even}_L(E)`), " を満たすとする。",
                        math(String.raw`s\in\{-1,1\}`), " と ",
                        math(String.raw`\mathcal P\in\{\mathcal Z_L,\mathcal X_L,\mathcal Y_L\}`), " に対して",
                      ]),
                      displayMath(String.raw`\mathfrak O^{\mathcal P,s}_L(D,E;a,b)
:=\Bigl\{\,O\in\mathfrak O^{\mathcal N,s}_L(D,E;a,b)\ \Bigm|\ O\subseteq\mathcal P\,\Bigr\}`),
                      paragraph([
                        "と定める。各有限軌道 ", math(String.raw`O`), " の重みをその元の個数 ",
                        math(String.raw`w(O):=\lvert O\rvert\in\{1,2\}`), " とする。このとき整数の等式",
                      ]),
                      displayMath(String.raw`\begin{aligned}
\mathcal K^{a,b}_L(D,E)
&=\sum_{\mathcal P\in\{\mathcal Z_L,\mathcal X_L,\mathcal Y_L\}}
\left(\sum_{O\in\mathfrak O^{\mathcal P,1}_L(D,E;a,b)}w(O)
-\sum_{O\in\mathfrak O^{\mathcal P,-1}_L(D,E;a,b)}w(O)\right),\\
\mathcal U^{a,b}_L(D,E)
&=\sum_{O\in\mathfrak O^{\mathcal C,1}_L(D,E;a,b)}w(O)
-\sum_{O\in\mathfrak O^{\mathcal C,-1}_L(D,E;a,b)}w(O)
\end{aligned}`),
                      paragraph([
                        "が成り立つ。軌道族は ", "参照用ノート「不採用経路: 二つの符号保存対合の軌道分割」",
                        "、三分類とその反転不変性は ", "参照用ノート「不採用経路: 経路反転による接触対の分類保存」",
                        "、二つの符号付き数え上げは ", "参照用ノート「不採用経路: ファイバーの位相付き寄与」", " と ",
                        "参照用ノート「不採用経路: 選択和の符号付き数え上げ表示」", " で与えられる。全て有限集合の元の個数と整数の有限和だけで閉じる。",
                      ]),
      paragraph(["元の証明:"]),
                      paragraph([
                        "置換側では、三分類が非後退置換全体を互いに素に覆い、経路反転が各分類を保つ（",
                        "参照用ノート「不採用経路: 経路反転による接触対の分類保存」", "）。さらに符号 ",
                        math(String.raw`s`), " の各部分集合は経路反転軌道に互いに素に分かれ、各軌道上の位相寄与は ",
                        math(String.raw`s`), " に一定である（", "参照用ノート「不採用経路: 二つの符号保存対合の軌道分割」",
                        "）。したがって各分類と符号を固定した有限和は",
                      ]),
                      displayMath(String.raw`\begin{aligned}
\sum_{\substack{\varphi\in\mathcal N_L(D,E)\cap\mathcal P\\
\mathcal W^{a,b}_L(\varphi)=s}}\mathcal W^{a,b}_L(\varphi)
&=\sum_{O\in\mathfrak O^{\mathcal P,s}_L(D,E;a,b)}\ \sum_{\varphi\in O}\mathcal W^{a,b}_L(\varphi)
&&\bigl(\because\ \text{参照用ノート「不採用経路: 二つの符号保存対合の軌道分割」},\ \text{参照用ノート「不採用経路: 経路反転による接触対の分類保存」}\text{ の互いに素な軌道分割}\bigr)\\
&=\sum_{O\in\mathfrak O^{\mathcal P,s}_L(D,E;a,b)}\ \sum_{\varphi\in O}s
&&\bigl(\because\ \text{参照用ノート「不採用経路: 二つの符号保存対合の軌道分割」}\text{ の軌道上の符号一定性}\bigr)\\
&=s\sum_{O\in\mathfrak O^{\mathcal P,s}_L(D,E;a,b)}\lvert O\rvert
&&\bigl(\because\ \text{有限和の分配則}\bigr)\\
&=s\sum_{O\in\mathfrak O^{\mathcal P,s}_L(D,E;a,b)}w(O)
&&\bigl(\because\ w(O)=\lvert O\rvert\text{ の定義}\bigr)
\end{aligned}`),
                      paragraph([
                        "となる。", math(String.raw`s=1,-1`), " の二つを加え、さらに三分類について加えると、",
                        "参照用ノート「不採用経路: ファイバーの位相付き寄与」", " の有限和そのものになり、第一の等式を得る。",
                      ]),
                      paragraph([
                        "選択側でも、各符号集合は選択補集合軌道に互いに素に分かれ、軌道上の符号は一定である（",
                        "参照用ノート「不採用経路: 二つの符号保存対合の軌道分割」", "）。ゆえに",
                      ]),
                      displayMath(String.raw`\begin{aligned}
\bigl\lvert\mathcal C^s_L(D,E;a,b)\bigr\rvert
&=\sum_{O\in\mathfrak O^{\mathcal C,s}_L(D,E;a,b)}\lvert O\rvert
&&\bigl(\because\ \text{参照用ノート「不採用経路: 二つの符号保存対合の軌道分割」}\text{ の互いに素な軌道分割}\bigr)\\
&=\sum_{O\in\mathfrak O^{\mathcal C,s}_L(D,E;a,b)}w(O)
&&\bigl(\because\ w(O)=\lvert O\rvert\text{ の定義}\bigr)
\end{aligned}`),
                      paragraph([
                        "である。", math(String.raw`s=1`), " の等式から ", math(String.raw`s=-1`),
                        " の等式を引き、", "参照用ノート「不採用経路: 選択和の符号付き数え上げ表示」",
                        " を適用すると第二の等式を得る。どちらの重みも軌道の有限な元数であり、実数体も複素数体も現れない。",
                      ]),
    ],
  },
  {
    id: "note_kac_ward_path_reversal_fixed_point_no_single_traversal_archived",
    targets: ["def_kac_ward_determinants"],
    title: { text: "不採用経路: 経路反転の不動点と軌道の元数" },
    body: [
      paragraph(["Pfaffian 経路で平方恒等式を閉じたため、経路反転軌道と選択補集合軌道の直接比較は採らない。元の主張と証明を保存する。"]),
      paragraph(["元の主張:"]),
                      paragraph([
                        math(String.raw`L\ge1`), " とし、",
                        math(String.raw`\varphi\in\operatorname{Perm}_{\mathrm{nb}}(\vec E_L)`),
                        "（", "参照用ノート「不採用経路: 非後退置換の集合」", "）を取る。",
                        math(String.raw`\mathcal T(\varphi)=\varphi`),
                        "（", "参照用ノート「不採用経路: 置換の経路反転」", "）ならば ",
                        math(String.raw`E_1(\varphi)=\varnothing`),
                        "（", "参照用ノート「不採用経路: 単純通過の辺集合」", "）である。",
                        "とくに、互いに素な辺集合 ", math(String.raw`D,E\subseteq E_L`), " が ",
                        math(String.raw`\operatorname{Even}_L(E)`), "（", ref("def_even_edge_subset"),
                        "）と ", math(String.raw`E\ne\varnothing`), " を満たすなら、経路反転はファイバー ",
                        math(String.raw`\mathcal N_L(D,E)`), "（", "退避したファイバーの定義",
                        "）の上に不動点を持たず、任意の ", math(String.raw`(a,b)\in\mathcal S`),
                        "（", ref("def_spin_structures"), "）、",
                        math(String.raw`s\in\{-1,1\}`), "、",
                        math(String.raw`\mathcal P\in\{\mathcal Z_L,\mathcal X_L,\mathcal Y_L\}`),
                        "（", "参照用ノート「不採用経路: 経路反転による接触対の分類保存」の定義", "）について、",
                        math(String.raw`\mathfrak O^{\mathcal N,s}_L(D,E;a,b)`), " と ",
                        math(String.raw`\mathfrak O^{\mathcal P,s}_L(D,E;a,b)`),
                        "（", "参照用ノート「不採用経路: 二つの符号保存対合の軌道分割」", "、",
                        "参照用ノート「不採用経路: 経路反転軌道と選択補集合軌道の重み付き和」の定義",
                        "）の全ての軌道の元の個数は二である。全て有限集合の元の比較だけで判定でき、",
                        "実数体も複素数体も現れない。",
                      ]),

      paragraph(["元の証明:"]),
                      paragraph([
                        "第一の主張を対偶ではなく直接示す。", math(String.raw`\mathcal T(\varphi)=\varphi`),
                        " と仮定し、", math(String.raw`e\in E_1(\varphi)`),
                        " が存在したとして矛盾を導く。", "参照用ノート「不採用経路: 単純通過の辺集合」",
                        " により、二つの向き ", math(String.raw`(e,0),(e,1)`),
                        " のうちちょうど一方だけが ", math(String.raw`M(\varphi)`),
                        "（", "参照用ノート「不採用経路: 動く辺の軌道族による分割」の置換が動かす向き付き辺の集合", "）に属する。属する側を ",
                        math(String.raw`\vec g\in M(\varphi)`), " と書く。動く辺の集合を計算する。",
                      ]),
                      displayMath(String.raw`\begin{aligned}
M(\varphi)
&=M(\mathcal T(\varphi))
&&\bigl(\because\ \mathcal T(\varphi)=\varphi\text{（仮定）}\bigr)\\
&=\{\iota(\vec h)\mid\vec h\in M(\varphi)\}
&&\bigl(\because\ \text{参照用ノート「経路反転によるファイバーの保存」}\text{ の第一の主張}\bigr)
\end{aligned}`),
                      paragraph([
                        "したがって ", math(String.raw`\vec g\in M(\varphi)`), " から ",
                        math(String.raw`\iota(\vec g)\in M(\varphi)`),
                        " が従う（", math(String.raw`\vec g=\iota(\iota(\vec g))`), "。",
                        ref("claim_reversal_is_involution"), "）。よって台の辺 ",
                        math(String.raw`e`), " の上の反転対 ",
                        math(String.raw`\{(e,0),(e,1)\}=\{\vec g,\iota(\vec g)\}`),
                        "（", ref("def_edge_reversal"), "）の両方が ",
                        math(String.raw`M(\varphi)`), " に属し、",
                        "参照用ノート「不採用経路: 反転対の辺集合」", " により ",
                        math(String.raw`e\in D(\varphi)`), " である。これは ",
                        math(String.raw`E_1(\varphi)=E_{\mathrm{supp}}(\varphi)\setminus D(\varphi)`),
                        "（", "参照用ノート「不採用経路: 単純通過の辺集合」", "）と ",
                        math(String.raw`e\in E_1(\varphi)`), " に反する。ゆえに ",
                        math(String.raw`E_1(\varphi)=\varnothing`), " である。",
                      ]),
                      paragraph([
                        "第二の主張を示す。", math(String.raw`\varphi\in\mathcal N_L(D,E)`),
                        " を取ると、", "退避したファイバーの定義", " により ",
                        math(String.raw`E_1(\varphi)=E\ne\varnothing`),
                        " である。もし ", math(String.raw`\mathcal T(\varphi)=\varphi`),
                        " なら第一の主張により ", math(String.raw`E_1(\varphi)=\varnothing`),
                        " となって矛盾するので、", math(String.raw`\mathcal T(\varphi)\ne\varphi`),
                        " である。", "参照用ノート「不採用経路: 二つの符号保存対合の軌道分割」",
                        " の置換側の各軌道は ", math(String.raw`\{\varphi,\mathcal T(\varphi)\}`),
                        " の形なので、その元の個数は二である。三分類で細分した軌道族 ",
                        math(String.raw`\mathfrak O^{\mathcal P,s}_L(D,E;a,b)`), " は ",
                        math(String.raw`\mathfrak O^{\mathcal N,s}_L(D,E;a,b)`), " の部分集合（",
                        "参照用ノート「不採用経路: 経路反転軌道と選択補集合軌道の重み付き和」の定義",
                        " の定義）なので、その軌道の元の個数も二である。",
                      ]),

    ],
  },
  {
    id: "note_kac_ward_fiber_phase_weight_topological_form_archived",
    targets: ["def_kac_ward_determinants"],
    title: { text: "不採用経路: ファイバーの位相付き寄与の位相形" },
    body: [
      paragraph(["Pfaffian 経路で平方恒等式を閉じたため、ファイバーの位相付き寄与による直接比較は採らない。元の主張と証明を保存する。"]),
      paragraph(["元の主張:"]),

                      paragraph([
                        math(String.raw`L\ge1`), "、", math(String.raw`(a,b)\in\mathcal S`),
                        "（", ref("def_spin_structures"), "）とし、辺集合 ",
                        math(String.raw`D,E\subseteq E_L`), " は ",
                        math(String.raw`D\cap E=\varnothing`), " かつ ",
                        math(String.raw`\operatorname{Even}_L(E)`),
                        "（", ref("def_even_edge_subset"), "）を満たすとする。各 ",
                        math(String.raw`\varphi\in\mathcal N_L(D,E)`),
                        "（", "退避したファイバーの定義", "）について写像 ",
                        math(String.raw`\vec e_{\ast}^{\,\varphi}:\mathcal C(\varphi)\to\vec E_L`),
                        " を、各 ", math(String.raw`C\in\mathcal C(\varphi)`),
                        "（", "参照用ノート「不採用経路: 動く辺の軌道族による分割」の動く辺の相異なる軌道の族", "）について ",
                        math(String.raw`\vec e_{\ast}^{\,\varphi}(C)\in C`),
                        " となるように一つ選び、",
                        math(String.raw`\gamma^{\varphi}_C:=\gamma_{\varphi}\bigl(\vec e_{\ast}^{\,\varphi}(C)\bigr)`),
                        "（", "参照用ノート「不採用経路: 軌道列」", "）と置く。このとき ",
                        math(String.raw`\overline{\mathbb Q}`), " の等式",
                      ]),
                      displayMath(String.raw`\mathcal K^{a,b}_L(D,E)
=\sum_{\varphi\in\mathcal N_L(D,E)}\ \prod_{C\in\mathcal C(\varphi)}
\left(-(-1)^{a\,h(\gamma^{\varphi}_C)+b\,v(\gamma^{\varphi}_C)}\,\zeta_8^{\,t_{\circ}(\gamma^{\varphi}_C)}\right)`),
                      paragraph([
                        "が成り立つ。とくに、左辺は基点の選択を含まない式なので（",
                        "参照用ノート「不採用経路: ファイバーの位相付き寄与」",
                        "）、右辺の値は写像の族 ",
                        math(String.raw`\bigl(\vec e_{\ast}^{\,\varphi}\bigr)_{\varphi\in\mathcal N_L(D,E)}`),
                        " の選び方に依らない。二つの切断線偶奇は ",
                        ref("def_edge_sequence_seam_parities"),
                        "、循環総回転数は ", ref("def_cyclic_total_turning"),
                        "、原始 8 乗根 ", math(String.raw`\zeta_8`), " は ", ref("def_rotation_phase"),
                        " である。符号は整数だが、部分集合の鎖 ",
                        math(String.raw`\mathbb Z\subset\mathbb Q\subset\overline{\mathbb Q}`),
                        " により ", math(String.raw`\overline{\mathbb Q}`),
                        " の元として掛ける。全ての和と積は有限であり、実数体も複素数体も現れない。",
                      ]),
      paragraph(["元の証明:"]),

                      paragraph([
                        math(String.raw`\varphi\in\mathcal N_L(D,E)`), " を取る。",
                        "退避したファイバーの定義", " により ",
                        math(String.raw`\varphi\in\operatorname{Perm}_{\mathrm{nb}}(\vec E_L)`),
                        " であり、", "参照用ノート「不採用経路: 非後退置換の集合」", " により ",
                        math(String.raw`\varphi`),
                        " は、動く辺を直ちに引き返さない後続へ写すので、",
                        "参照用ノート「不採用経路: 動く軌道の遷移成分積の位相とねじれへの分解」",
                        " の仮定を満たす。各 ", math(String.raw`C\in\mathcal C(\varphi)`), " は ",
                        "参照用ノート「不採用経路: 動く辺の軌道族による分割」の動く辺の軌道族による分割",
                        " により空でないので基点 ",
                        math(String.raw`\vec e_{\ast}^{\,\varphi}(C)\in C`),
                        " が取れ、", math(String.raw`\mathcal C(\varphi)`), " は同値関係 ",
                        math(String.raw`\sim_{\varphi}`), " の同値類の集合なので ",
                        math(String.raw`O_{\varphi}\bigl(\vec e_{\ast}^{\,\varphi}(C)\bigr)=C`),
                        " である。求めたい値から始める。",
                      ]),
                      displayMath(String.raw`\begin{aligned}
\mathcal K^{a,b}_L(D,E)
&=\sum_{\varphi\in\mathcal N_L(D,E)}\ \prod_{C\in\mathcal C(\varphi)}
\left(-\prod_{\vec e\in C}M^{a,b}_{\vec e,\varphi(\vec e)}\right)
&&\bigl(\because\ \text{参照用ノート「不採用経路: ファイバーの位相付き寄与」}\bigr)\\
&=\sum_{\varphi\in\mathcal N_L(D,E)}\ \prod_{C\in\mathcal C(\varphi)}
\left(-(-1)^{a\,h(\gamma^{\varphi}_C)+b\,v(\gamma^{\varphi}_C)}\,\zeta_8^{\,t_{\circ}(\gamma^{\varphi}_C)}\right)
&&\bigl(\because\ \text{参照用ノート「不採用経路: 動く軌道の遷移成分積の位相とねじれへの分解」}\text{ を基点 }\vec e_{\ast}^{\,\varphi}(C)\text{ へ適用。}O_{\varphi}\bigl(\vec e_{\ast}^{\,\varphi}(C)\bigr)=C\bigr)
\end{aligned}`),
                      paragraph([
                        "和と積の添字集合はすべて有限であり ",
                        math(String.raw`\overline{\mathbb Q}`),
                        " の中で閉じる。実数体も複素数体も現れない。左辺が基点の選択を含まないので、この等式により右辺の値も写像の族の選び方に依らない。",
                      ]),
    ],
  },
  {
    id: "note_kac_ward_two_coordinate_boundary_completeness_archived",
    targets: ["def_kac_ward_determinants"],
    title: { text: "不採用経路: 二次元座標列と境界延長候補の復元" },
    body: [
      paragraph(["Pfaffian 経路で平方恒等式を閉じたため、切断旗から支持を再構成する経路は採らない。元の主張と証明を保存する。"]),
      paragraph(["元の主張:"]),

                      paragraph([
                        math(String.raw`L,n\in\mathbb N`), "、", math(String.raw`2\le L`),
                        " とする。各 ", math(String.raw`i\in\{0,\ldots,n-1\}`), " に対し、行と列の累積変位を ",
                        math(String.raw`\delta_i^{\mathrm r},\delta_i^{\mathrm c}\in\mathbb Z`),
                        "、行と列の零側・末尾側の切断旗を ",
                        math(String.raw`(z_i^{\mathrm r},\ell_i^{\mathrm r}),(z_i^{\mathrm c},\ell_i^{\mathrm c})\in\{0,1\}^2`),
                        " とし、各対で二つの旗が同時に一にならないとする。",
                      ]),
                      paragraph([
                        "参照用ノート「不採用経路: 切断旗の合同条件による始点復元」",
                        " を行の変位と旗へ適用して得る始点剰余類の有限集合を ", math(String.raw`S_{\mathrm r}`),
                        "、列へ適用して得るものを ", math(String.raw`S_{\mathrm c}`), " と書く。また ",
                      ]),
                      displayMath(String.raw`w_L(u):=
\left(\mathbf 1_{[u]_L=0},\mathbf 1_{[u]_L=L-1}\right),\qquad
W_L(u,v):=\bigl(w_L(u),w_L(v)\bigr)`),
                      paragraph([
                        "と定める。記録された四つの切断旗に整合する二次元座標列の集合を ",
                      ]),
                      displayMath(String.raw`\mathcal P:=\left\{
\left(\bigl([r+\delta_i^{\mathrm r}]_L,[c+\delta_i^{\mathrm c}]_L\bigr)\right)_{i=0}^{n-1}:
\begin{array}{l}
r,c\in\{0,\ldots,L-1\},\\
w_L(r+\delta_i^{\mathrm r})=(z_i^{\mathrm r},\ell_i^{\mathrm r})\quad(0\le i<n),\\
w_L(c+\delta_i^{\mathrm c})=(z_i^{\mathrm c},\ell_i^{\mathrm c})\quad(0\le i<n)
\end{array}
\right\}`),
                      paragraph(["とすると、有限集合の等式"]),
                      displayMath(String.raw`\mathcal P=
\left\{
\left(\bigl([r+\delta_i^{\mathrm r}]_L,[c+\delta_i^{\mathrm c}]_L\bigr)\right)_{i=0}^{n-1}:
r\in S_{\mathrm r},\ c\in S_{\mathrm c}
\right\}`),
                      paragraph([
                        "が成り立つ。さらに、内部語の反対端点までの行列変位を ",
                        math(String.raw`(\alpha,\beta)\in\mathbb Z^2`),
                        " とする。この変位は、内部方向列の累積変位へ境界の一辺の変位を足したものである。",
                        "整合する二次元座標列を反対端点まで延長して得る切断旗候補の集合は",
                      ]),
                      displayMath(String.raw`\mathcal B_{\alpha,\beta}=
\left\{W_L(r+\alpha,c+\beta):r\in S_{\mathrm r},\ c\in S_{\mathrm c}\right\}`),
                      paragraph([
                        "に等しい。従って、行と列の有限合同条件を独立に解き、その直積から座標列を作って一辺延長する規則は、",
                        "実現可能な座標列も境界延長候補も落とさず、実現不能な候補を加えない。扱う量は有限集合と整数の剰余だけであり、",
                        "実数体も複素数体も現れない。",
                      ]),
      paragraph(["元の証明:"]),

                      paragraph([
                        "任意の ", math(String.raw`r,c\in\{0,\ldots,L-1\}`), " を取る。",
                        "参照用ノート「不採用経路: 切断旗の合同条件による始点復元」",
                        " を行の累積変位と行の旗へ適用すると、行の全切断旗に整合することと ",
                        math(String.raw`r\in S_{\mathrm r}`), " は同値である。同じ命題を列へ適用すると、列の全切断旗に整合することと ",
                        math(String.raw`c\in S_{\mathrm c}`), " は同値である。よって二つを合わせて",
                      ]),
                      displayMath(String.raw`\begin{aligned}
&\left(
\begin{array}{l}
w_L(r+\delta_i^{\mathrm r})=(z_i^{\mathrm r},\ell_i^{\mathrm r})\quad(0\le i<n),\\
w_L(c+\delta_i^{\mathrm c})=(z_i^{\mathrm c},\ell_i^{\mathrm c})\quad(0\le i<n)
\end{array}
\right)\\
&\qquad\Longleftrightarrow
\bigl(r\in S_{\mathrm r}\ \land\ c\in S_{\mathrm c}\bigr)
&&\bigl(\because\ \text{参照用ノートの始点復元}\text{ を行と列へ独立に適用}\bigr)
\end{aligned}`),
                      paragraph([
                        "を得る。座標列を ", math(String.raw`v_{r,c}:=\bigl([r+\delta_i^{\mathrm r}]_L,[c+\delta_i^{\mathrm c}]_L\bigr)_{i=0}^{n-1}`),
                        " と略記すると、上の同値から",
                      ]),
                      displayMath(String.raw`\begin{aligned}
\mathcal P
&=\{v_{r,c}:r,c\in\{0,\ldots,L-1\},\ r,c\text{ が全切断旗に整合する}\}
&&\bigl(\because\ \mathcal P\text{ の定義}\bigr)\\
&=\{v_{r,c}:r\in S_{\mathrm r},\ c\in S_{\mathrm c}\}
&&\bigl(\because\ \text{参照用ノートの始点復元}\text{ を行と列へ適用した上の同値}\bigr).
\end{aligned}`),
                      paragraph(["この等式は両方向の同値なので、復元規則は座標列を落とさず、余分な座標列も加えない。"]),
                      paragraph([
                        "次に整合する座標列を一つ取り、その始点を ", math(String.raw`(r,c)`),
                        " とする。反対端点は始点から整数変位 ", math(String.raw`(\alpha,\beta)`),
                        " だけ進んだ剰余類なので、その四つの切断旗は ",
                        math(String.raw`W_L(r+\alpha,c+\beta)`), " である。上の座標列の等式により、整合する始点対はちょうど ",
                        math(String.raw`S_{\mathrm r}\times S_{\mathrm c}`), " を尽くす。従って境界延長後の旗の像は",
                      ]),
                      displayMath(String.raw`\begin{aligned}
\mathcal B_{\alpha,\beta}
&=\left\{W_L(r+\alpha,c+\beta):(r,c)\in S_{\mathrm r}\times S_{\mathrm c}\right\}
&&\bigl(\because\ \text{整合する始点対の完全性と整数剰余による一辺延長}\bigr)\\
&=\left\{W_L(r+\alpha,c+\beta):r\in S_{\mathrm r},\ c\in S_{\mathrm c}\right\}
&&\bigl(\because\ \text{直積の所属の定義}\bigr)
\end{aligned}`),
                      paragraph([
                        "である。これは像の等式なので、境界延長候補についても欠落と余分な候補の双方が無い。",
                        "全過程は有限集合の直積、整数の加法と剰余、有限個の等式と除外条件だけで閉じる。",
                      ]),
    ],
  },
  {
    id: "note_kac_ward_cut_candidate_filter_archived",
    targets: ["def_kac_ward_determinants"],
    title: { text: "不採用経路: 実現可能な切断候補の濾過" },
    body: [
      paragraph(["Pfaffian 経路で平方恒等式を閉じたため、切断旗による支持係数の再構成は採らない。元の主張と証明を保存する。"]),
      paragraph(["元の主張:"]),
                      paragraph([
                        math(String.raw`L,n\in\mathbb N`), "、", math(String.raw`2\le L`),
                        " とする。正準巡回支持の二つの切断位置を表す添字集合を ",
                        math(String.raw`K:=\{0,1\}`), " とする。各 ", math(String.raw`k\in K`),
                        " について、復号した空でない内部語の行列累積変位を ",
                        math(String.raw`\delta_i^{\mathrm r,k},\delta_i^{\mathrm c,k}\in\mathbb Z`),
                        "、内部語が記録する行列の零側・末尾側の切断旗を ",
                        math(String.raw`(z_i^{\mathrm r,k},\ell_i^{\mathrm r,k}),(z_i^{\mathrm c,k},\ell_i^{\mathrm c,k})\in\{0,1\}^2`),
                        "（", math(String.raw`0\le i<n`), "）、反対端点までの変位を ",
                        math(String.raw`(\alpha_k,\beta_k)\in\mathbb Z^2`),
                        "、支持が要求する反対端点の四切断旗を ",
                        math(String.raw`q_k\in(\{0,1\}^2)^2`), " とする。",
                      ]),
                      paragraph([
                        "参照用ノート「不採用経路: 二次元座標列と境界延長候補の復元」",
                        " の規則で候補 ", math(String.raw`k`), " の行と列の始点集合を独立に復元し、",
                        "その直積を変位 ", math(String.raw`(\alpha_k,\beta_k)`),
                        " だけ延長して得る四切断旗の有限集合を ", math(String.raw`\mathcal B_k`),
                        " と書く。復元規則が残す切断候補の集合を",
                      ]),
                      displayMath(String.raw`\mathcal R:=\{\,k\in K:q_k\in\mathcal B_k\,\}`),
                      paragraph([
                        "と定める。一方、内部語の全切断旗に整合する始点対が存在し、その始点対を反対端点まで延長した四切断旗が ",
                        math(String.raw`q_k`), " に等しい切断候補の集合を ", math(String.raw`\mathcal G`),
                        " とする。このとき有限集合の等式",
                      ]),
                      displayMath(String.raw`\mathcal G=\mathcal R`),
                      paragraph([
                        "が成り立つ。従って ", math(String.raw`\mathcal R\ne\varnothing`),
                        " ならば、その最小の添字を選ぶ規則は必ず実現可能な切断候補を返す。",
                        "この規則は観測済みの支持を表引きせず、各内部語の有限合同条件だけを使う。",
                        "全ての量は有限集合、整数の加法と剰余、二元集合の順序の中にあり、実数体も複素数体も現れない。",
                      ]),
      paragraph(["元の証明:"]),
                      paragraph([
                        "任意の ", math(String.raw`k\in K`), " を固定する。",
                        math(String.raw`k\in\mathcal G`),
                        " とは、候補 ", math(String.raw`k`), " の内部語の全切断旗に整合する始点対があり、",
                        "その始点対を変位 ", math(String.raw`(\alpha_k,\beta_k)`),
                        " だけ延長した旗が ", math(String.raw`q_k`), " に等しいことである。",
                        "参照用ノート「不採用経路: 二次元座標列と境界延長候補の復元」",
                        " は、整合する始点対が復元した行列始点集合の直積を尽くし、延長後の旗がその直積の像 ",
                        math(String.raw`\mathcal B_k`), " を尽くすことを与える。従って",
                      ]),
                      displayMath(String.raw`\begin{aligned}
k\in\mathcal G
&\Longleftrightarrow q_k\in\mathcal B_k
&&\bigl(\because\ \text{参照用ノート「不採用経路: 二次元座標列と境界延長候補の復元」}\text{ を候補 }k\text{ へ適用}\bigr)\\
&\Longleftrightarrow k\in\mathcal R
&&\bigl(\because\ \mathcal R\text{ の定義}\bigr)
\end{aligned}`),
                      paragraph([
                        "を得る。これは全ての ", math(String.raw`k\in K`), " について成り立つので、外延性により ",
                        math(String.raw`\mathcal G=\mathcal R`), " である。",
                      ]),
                      paragraph([
                        math(String.raw`\mathcal R\ne\varnothing`), " なら、線型順序を持つ有限集合 ", math(String.raw`K=\{0,1\}`),
                        " の空でない部分集合 ", math(String.raw`\mathcal R`), " には最小元がある。",
                        math(String.raw`\mathcal G=\mathcal R`), " により、その最小元は ", math(String.raw`\mathcal G`),
                        " に属するので実現可能である。",
                      ]),
    ],
  },
  {
    id: "note_kac_ward_selected_support_coefficient_reconstruction_archived",
    targets: ["def_kac_ward_determinants"],
    title: { text: "不採用経路: 実現可能な最小切断による支持係数の再構成" },
    body: [
      paragraph(["Pfaffian 経路で平方恒等式を閉じたため、巡回支持の係数を再構成する経路は採らない。元の主張と証明を保存する。"]),
      paragraph(["元の主張:"]),
      paragraph([
        "空でない内部語の巡回・反転軌道の有限集合を ", math(String.raw`\Omega`),
        "、切断候補の添字集合を ", math(String.raw`K:=\{0,1\}`),
        " とする。各 ", math(String.raw`\omega\in\Omega`),
        " について、", "参照用ノート「不採用経路: 実現可能な切断候補の濾過」",
        " が復元した空でない実現可能候補集合を ", math(String.raw`\mathcal R_\omega\subseteq K`),
        "、その最小元を ", math(String.raw`\kappa(\omega):=\min\mathcal R_\omega`),
        " と書く。切断位置を保った係数を ", math(String.raw`c:\Omega\times K\to\mathbb F_2`),
        " とし、", math(String.raw`k\ne\kappa(\omega)`), " ならば ",
        math(String.raw`c(\omega,k)=0`), " と仮定する。巡回軌道の係数を",
      ]),
      displayMath(String.raw`\bar c(\omega):=\sum_{j\in K}c(\omega,j)\in\mathbb F_2`),
      paragraph(["と定める。このとき各切断位置の係数は"]),
      displayMath(String.raw`c(\omega,k)=
\begin{cases}
\bar c(\omega),&k=\kappa(\omega),\\
0,&k\ne\kappa(\omega)
\end{cases}`),
      paragraph([
        "で一意に復元される。各巡回軌道で非零係数を持つ切断位置が実現可能候補の最小元だけなら、",
        "切断前の支持を保存するデータは巡回軌道の係数と有限合同条件から得る最小候補だけである。",
        "二つの正準巡回支持では、軌道への射影がそれぞれ単射であり、",
        "方向上連結する二候補を持つ 489 項の保存済み切断位置が最小候補に一致することを有限検算した。",
        "全ての量は有限集合と ", math(String.raw`\mathbb F_2`), " の有限和の中にあり、実数体も複素数体も現れない。",
      ]),
      paragraph(["元の証明:"]),
      paragraph([math(String.raw`\omega\in\Omega`), " と ", math(String.raw`k\in K`), " を固定する。まず ", math(String.raw`k=\kappa(\omega)`), " とする。"]),
      displayMath(String.raw`\begin{aligned}
\bar c(\omega)
&=\sum_{j\in K}c(\omega,j)
&&\bigl(\because\ \bar c\text{ の定義}\bigr)\\
&=c\bigl(\omega,\kappa(\omega)\bigr)
 +\sum_{\substack{j\in K\\j\ne\kappa(\omega)}}c(\omega,j)
&&\bigl(\because\ \text{有限和の分割}\bigr)\\
&=c\bigl(\omega,\kappa(\omega)\bigr)
&&\bigl(\because\ j\ne\kappa(\omega)\text{ の係数は }0\bigr)\\
&=c(\omega,k)
&&\bigl(\because\ k=\kappa(\omega)\bigr)
\end{aligned}`),
      paragraph([
        "次に ", math(String.raw`k\ne\kappa(\omega)`), " とすると、仮定から ",
        math(String.raw`c(\omega,k)=0`), " である。二つの場合は ", math(String.raw`K`),
        " の全てを尽くす。等式は各 ", math(String.raw`(\omega,k)\in\Omega\times K`),
        " の係数を定めるので再構成は一意である。",
      ]),
    ],
  },
  {
    id: "note_kac_ward_two_support_coefficient_formula_archived",
    targets: ["def_kac_ward_determinants"],
    title: { text: "不採用経路: 二つの正準巡回支持の係数式" },
    body: [
      paragraph(["Pfaffian 経路で平方恒等式を閉じたため、置換展開の支持係数を有限データから再構成する経路は採らない。以下は元の主張と証明を保存したものである。"]),
      paragraph(["元の主張:"]),
                      paragraph([
                        "空でない内部語の巡回・反転軌道の有限集合を ", math(String.raw`\Omega`),
                        "、切断候補の添字集合を ", math(String.raw`K:=\{0,1\}`),
                        " とする。各 ", math(String.raw`\omega\in\Omega`),
                        " について、", "参照用ノート「不採用経路: 実現可能な切断候補の濾過」",
                        " が定める実現可能な最小切断を ", math(String.raw`\kappa(\omega)\in K`),
                        " と書く。二つの正準巡回支持の切断前の係数を ",
                        math(String.raw`c_{\mathrm e},c_{\mathrm{se}}:\Omega\times K\to\mathbb F_2`),
                        " とし、いずれも ", math(String.raw`k\ne\kappa(\omega)`),
                        " なら係数が零であると仮定する。軌道係数を",
                      ]),
                      displayMath(String.raw`\bar c_r(\omega):=\sum_{j\in K}c_r(\omega,j)
\qquad(r\in\{\mathrm e,\mathrm{se}\})`),
                      paragraph([
                        "で定め、二つの支持の対称差の係数を ",
                        math(String.raw`c_{\oplus}(\omega,k):=c_{\mathrm e}(\omega,k)+c_{\mathrm{se}}(\omega,k)`),
                        " とする。このとき、任意の内部語が定める各 ",
                        math(String.raw`(\omega,k)\in\Omega\times K`), " について",
                      ]),
                      displayMath(String.raw`c_{\oplus}(\omega,k)=
\begin{cases}
\bar c_{\mathrm e}(\omega)+\bar c_{\mathrm{se}}(\omega),&k=\kappa(\omega),\\
0,&k\ne\kappa(\omega)
\end{cases}`),
                      paragraph([
                        "が成り立つ。従って二つの支持を合成した係数では、切断位置を保存した表引きを持たず、",
                        "二つの巡回軌道係数の和と、有限合同条件から復元する最小切断だけで書ける。",
                        "保存済みの二つの正準支持では 227 軌道が共通し、その切断位置も一致するので相殺し、",
                        "対称差には 624 軌道が残ることを有限検算している。全ての量は有限集合と ",
                        math(String.raw`\mathbb F_2`), " の有限和の中にあり、", "実数体も複素数体も現れない。",
                      ]),

      paragraph(["元の証明:"]),
                      paragraph([
                        math(String.raw`\omega\in\Omega`), " と ", math(String.raw`k\in K`),
                        " を固定する。まず ", math(String.raw`k=\kappa(\omega)`), " とする。",
                        "上記の支持係数の再構成を二つの係数へそれぞれ適用すると",
                      ]),
                      displayMath(String.raw`\begin{aligned}
c_{\oplus}(\omega,k)
&=c_{\mathrm e}(\omega,k)+c_{\mathrm{se}}(\omega,k)
&&\bigl(\because\ c_{\oplus}\text{ の定義}\bigr)\\
&=\bar c_{\mathrm e}(\omega)+\bar c_{\mathrm{se}}(\omega)
&&\bigl(\because\ \text{上記の支持係数の再構成を二つの係数へ適用}\bigr)
\end{aligned}`),
                      paragraph([
                        "次に ", math(String.raw`k\ne\kappa(\omega)`), " とする。このとき",
                      ]),
                      displayMath(String.raw`\begin{aligned}
c_{\oplus}(\omega,k)
&=c_{\mathrm e}(\omega,k)+c_{\mathrm{se}}(\omega,k)
&&\bigl(\because\ c_{\oplus}\text{ の定義}\bigr)\\
&=0+0
&&\bigl(\because\ k\ne\kappa(\omega)\text{ では二つの係数がともに零}\bigr)\\
&=0
&&\bigl(\because\ \mathbb F_2\text{ の加法単位元}\bigr)
\end{aligned}`),
                      paragraph([
                        "二つの場合は ", math(String.raw`K`),
                        " の全ての元を尽くすので、表示した係数式を得る。",
                      ]),

      paragraph(["この係数式は旧経路の有限支持データにだけ使い、採用した平方恒等式の証明では使わない。"]),
    ],
  },
  {
    id: "note_kac_ward_definition_determinants_even_subgraph_square_observation",
    targets: ["def_kac_ward_determinants"],
    title: { text: "行列式は符号付き偶部分グラフ多項式の平方（観察と経路の確定）" },
    body: [
      paragraph([
        "検証水準の計算として、一辺 ", math(String.raw`L=2,3`),
        " の周期正方格子で四つの Kac--Ward 行列式 ",
        math(String.raw`\det\bigl(I-x\,M^{a,b}\bigr)`),
        " を円分体 ", math(String.raw`\mathbb Q(\zeta_8)`),
        " 係数の多項式として厳密に計算し、全頂点の次数が偶数である台の辺の部分集合",
        "（偶部分グラフ）", math(String.raw`A`), " の切断線偶奇 ",
        math(String.raw`(h(A),v(A))`), " に符号 ",
        math(String.raw`(-1)^{c\,h+d\,v+e\,hv}`), "（", math(String.raw`c,d,e\in\{0,1\}`),
        " の全 8 候補）を付けた多項式の平方と比較した",
        "（sagemath/check/torus-kac-ward-even-subgraph-square）。",
      ]),
      paragraph([
        "結果、四つのスピン構造すべてで等式",
      ]),
      displayMath(String.raw`\det\bigl(I-x\,M^{a,b}\bigr)
=\Bigl(\sum_{A}(-1)^{(1+a)h(A)+(1+b)v(A)+h(A)v(A)}\,x^{|A|}\Bigr)^{2}`),
      paragraph([
        "が成り立った。スピン構造 ", math(String.raw`(0,1)`), " と ",
        math(String.raw`(1,0)`), " では二つの符号候補の平方が一致するが、これは正方トーラスの",
        "軸対称によりホモロジー類 ", math(String.raw`(1,0)`), " と ",
        math(String.raw`(0,1)`),
        " の類別和が多項式として一致するためで、等式の一意性とは矛盾しない。",
      ]),
      paragraph([
        "この観察により、一般の ", math(String.raw`L`), " で証明すべき候補は",
        "「行列式＝符号付き偶部分グラフ多項式の平方」という行列式レベルの恒等式である。",
        "ただし多項式全体の一致だけから、置換展開の個々の両向き項が相殺するか、平方の交差項へ",
        "どのように対応するかは決まらない。この項ごとの対応は一般の恒等式の証明で別に示す必要がある。",
        "反復分解（接触対数の整礎帰納）は、この恒等式の証明の中で各閉路の回転位相符号を",
        "確定するために使う。これは有限標本（", math(String.raw`L=2,3`),
        "）の観察であり、一般の ", math(String.raw`L`), " についてはまだ何も証明していない。",
      ]),
    ],
  },
  {
    id: "note_kac_ward_definition_cyclic_total_turning_vertex_simple_observation",
    targets: ["def_cyclic_total_turning"],
    title: { text: "頂点単純閉路の循環総回転数（証明前の有限標本観察）" },
    body: [
      paragraph([
        "検証水準の計算として、一辺 ", math(String.raw`L=2,3,4`),
        " の周期正方格子で、通過の頂点が相異なる（接触対数零の）閉じた非後退辺列を",
        "全列挙し（基点と向きを区別した数え上げで全 ", math(String.raw`373{,}716`),
        " 本）、循環総回転数 ", math(String.raw`t_{\circ}(\gamma)`),
        " と切断線偶奇 ", math(String.raw`(h(\gamma)\bmod2,\ v(\gamma)\bmod2)`),
        " を突き合わせた（sagemath/check/vertex-simple-cycle-turning）。",
      ]),
      paragraph([
        "結果、次の離散 Whitney の言明が例外なく成り立った。切断線偶奇が ",
        math(String.raw`(0,0)`), " の頂点単純閉路（", math(String.raw`73{,}616`),
        " 本）は ", math(String.raw`t_{\circ}(\gamma)\in\{+4,-4\}`),
        "。切断線偶奇が ", math(String.raw`(0,0)`), " 以外の頂点単純閉路（",
        math(String.raw`300{,}100`), " 本）は ", math(String.raw`t_{\circ}(\gamma)=0`),
        "。この観察は本文の「頂点単純閉路の循環総回転数は切断線偶奇で決まる」で",
        "一般の一辺長について証明済みである。",
      ]),
      paragraph([
        "整数巻き付きベクトルが零の場合は、本文の平面持ち上げと有限セルの二重計数により一般の ",
        math(String.raw`L`), " で ", math(String.raw`t_{\circ}(\gamma)\in\{+4,-4\}`),
        " が証明された。したがって、この場合の回転位相は ",
        math(String.raw`\zeta_8^{\,t_{\circ}(\gamma)}=-1`),
        " である。零でない原始的巻き付きの場合の ",
        math(String.raw`t_{\circ}(\gamma)=0`), " と回転位相 ",
        math(String.raw`+1`),
        " も周期単純路の一側閉包と三周期比較により証明済みである。有限標本（",
        math(String.raw`L=2,3,4`), "）の観察は証明された二場合の両方を検査している。",
      ]),
    ],
  },
  {
    id: "note_kac_ward_claim_parallel_separated_staircases_direct_closure_counterexample",
    targets: ["claim_parallel_separated_staircases_disjoint"],
    title: { text: "二本の反復横断階段を対応点へ結ぶ直接閉包は単純にならない" },
    body: [
      paragraph([
        "周期持ち上げの一周期分と、その横断平行移動を、両端から出した同じ反復横断階段で結ぶ候補は、",
        "既存の分離補題だけでは単純閉路にならない。反例は一辺 ", math(String.raw`L=2`),
        " のトーラス上の頂点列 ",
        math(String.raw`((0,0),(0,1),(1,1),(1,0),(0,0))`),
        " である。この閉路の平面持ち上げの一周期分は",
      ]),
      displayMath(String.raw`(0,0),(0,1),(1,1),(1,0),(2,0)`),
      paragraph([
        "となり、巻き付き数は ", math(String.raw`(w_{\mathrm h},w_{\mathrm v})=(0,1)`),
        "、正の横断階段は左向きである。横断幅を超える二回の平行移動で直接閉包すると、",
        "合成列には、左側の接続階段と平行移動後の持ち上げの交点 ", math(String.raw`(0,-1)`),
        " が二度現れる。したがって「二つの周期持ち上げが互いに交わらないこと」と",
        "「二本の階段が互いに交わらないこと」だけでは、階段と反対側の持ち上げとの交差を排除できない。",
      ]),
      paragraph([
        "この候補は採用しない。閉包を完成させるには、反対側の持ち上げも終点以外で避ける接続路を別に構成し、",
        "その後に四つの部分の交差を組ごとに検査する必要がある。反例は整数格子の有限列だけで完結し、",
        "実数体も複素数体も用いない。",
      ]),
    ],
  },
  {
    id: "note_kac_ward_claim_periodic_lift_closure_turning_difference_cancellation",
    targets: ["def_one_sided_periodic_lift_closure", "def_cyclic_total_turning"],
    title: { text: "周期数を増やした閉包の回転数差では持ち上げの回転数を取り出せない" },
    body: [
      paragraph([
        "周期数 ", math(String.raw`c`), " の閉包と周期数 ", math(String.raw`c+1`),
        " の閉包の循環総回転数を比較する候補は採用しない。接続階段の向きの有限語を ",
        math(String.raw`A`), "、周期持ち上げ一周期分の向きの巡回語を ", math(String.raw`P`),
        " とし、向きを全て反転して順序を逆にした語をそれぞれ ",
        math(String.raw`\overline A,\overline P`), " と書く。閉包の向きの巡回語は、",
      ]),
      displayMath(String.raw`A\,P^{c}\,\overline A\,\overline P^{c}`),
      paragraph([
        "の形である。周期数を一つ増やすと、順向きの周期語 ", math(String.raw`P`),
        " と逆向きの周期語 ", math(String.raw`\overline P`),
        " が一つずつ同時に挿入される。巡回語の回転数和を ", math(String.raw`T`),
        " と書くと、巡回の開始位置をずらしても有限和は変わらず、逆向きでは各回転の符号が反転するので",
      ]),
      displayMath(String.raw`T(P)+T(\overline P)=T(P)-T(P)=0`),
      paragraph([
        "となる。したがって閉包の循環総回転数の差は、元の ", math(String.raw`T(P)`),
        " の値にかかわらず零であり、この差から ", math(String.raw`T(P)=0`),
        " を導くことはできない。SageMath の有限全列挙でも、一辺 ", math(String.raw`L=1,2,3`),
        " の全対象について周期数 ", math(String.raw`c=1,2,3`),
        " の閉包の循環総回転数が一致し、追加された順向き・逆向きの一周期の和が零になることを整数だけで確認した",
        "（sagemath/check/periodic-lift-closure-cycle）。次は、逆向きの周期持ち上げを同時に追加しない一側閉包を構成し、",
        "周期数の差に一周期分だけが残る形へ変える必要がある。",
      ]),
    ],
  },
  {
    id: "note_kac_ward_claim_doubled_edge_fiber_phase_reduction_unlocked_residual_noncancellation",
    targets: ["def_kac_ward_determinants"],
    title: { text: "切り替え可能接触を持つ残余は符号反転対合で相殺できない" },
    body: [
      paragraph([
        "標準対が切り替え不能な残余 ", math(String.raw`\mathcal R_L`),
        " のうち、別の切り替え可能な接触対を持つ部分について、平滑化と両立する接触対の選択規則を",
        "作って符号反転対合で相殺する候補は採用しない。理由は二つある。第一に、切り替え可能な接触対の",
        "辞書式最小を選ぶ規則は平滑化と両立しない。一辺 ", math(String.raw`L=2`),
        " のこの部分 ", math(String.raw`17{,}925`), " 個を厳密に列挙したところ、辞書式最小の",
        "切り替え可能対での平滑化が標準対を切り替え可能へ変えて残余から出すものが ",
        math(String.raw`4{,}638`), " 個、平滑化後に辞書式最小の切り替え可能対が変わるものが ",
        math(String.raw`7{,}935`), " 個あった。",
      ]),
      paragraph([
        "第二に、選択規則の作り方に依らず、相殺そのものが不可能である。ファイバーを保ち",
        "位相寄与の符号を反転する不動点の無い対合がこの部分の上に存在すれば、その位相寄与の総和は",
        "各ファイバー×スピン構造で零になるはずである。ところが一辺 ", math(String.raw`L=2`),
        " の厳密和は、この部分が空でない ", math(String.raw`1{,}288`), " 組中 ",
        math(String.raw`380`), " 組で非零であり、残余 ", math(String.raw`\mathcal R_L`),
        " 全体の総和も ", math(String.raw`1{,}028`), " 組で非零である",
        "（sagemath/check/unlocked-residual-phase-noncancellation）。したがって残余は相殺の対象ではなく、",
        "回転差が正負四の二集合と合わせて、符号付き偶部分グラフ多項式の平方の項と数え上げで",
        "対応づけるべき寄与として扱う。この検算は有限集合の比較と円分体 ",
        math(String.raw`\mathbb Q(\zeta_8)`), " の厳密和だけで完結し、実数体は用いない。",
      ]),
    ],
  },
  {
    id: "note_kac_ward_def_fiber_phase_weight_signed_selection_sum_fiberwise_equality",
    targets: ["def_signed_even_subgraph_polynomial"],
    title: { text: "一辺二では置換ファイバー位相和と偶部分グラフ選択和が添字ごとに一致する" },
    body: [
      paragraph([
        "一般の平方恒等式で目標にすべき対応を確定するため、一辺 ", math(String.raw`L=2`),
        " の全非後退置換を反転対の辺集合 ", math(String.raw`D`), " と単純通過の辺集合 ",
        math(String.raw`E`), " で層別し、置換側の位相和 ",
        math(String.raw`\mathcal K^{a,b}_L(D,E)`), " と偶部分グラフ対側の符号付き選択和 ",
        math(String.raw`\mathcal U^{a,b}_L(D,E)`), " を定義から直接比較した。全 ",
        math(String.raw`609`), " ファイバーと四つのスピン構造、合計 ",
        math(String.raw`2{,}436`), " 件で",
      ]),
      displayMath(String.raw`\mathcal K^{a,b}_L(D,E)=\mathcal U^{a,b}_L(D,E)`),
      paragraph([
        "が成立した（sagemath/archive/kac-ward-fiber-signed-selection-equality）。したがって、",
        "多項式全体の係数をまとめて比較するだけでなく、接触の無い置換、回転差が正負四の置換、",
        "残余を合わせた位相和を、同じ ", math(String.raw`(D,E)`),
        " の選択集合と数え上げで対応づければ平方恒等式へ合成できる。これは一般の ",
        math(String.raw`L`), " に対する証明ではなく、次に構成すべきファイバーごとの全単射または",
        "符号付き数え上げの目標を固定する厳密観察である。計算は有限集合、整数、円分体 ",
        math(String.raw`\mathbb Q(\zeta_8)`), " だけで閉じ、実数体は用いない。",
      ]),
    ],
  },
  {
    id: "note_kac_ward_def_fiber_phase_weight_signed_selection_sum_part_decomposition",
    targets: ["def_signed_even_subgraph_polynomial"],
    title: { text: "一辺二では簡約四部分の位相和がすべて有理整数に落ち回転差二部分は相等である" },
    body: [
      paragraph([
        "一般の数え上げの形を絞るため、一辺 ", math(String.raw`L=2`),
        " の各ファイバー位相和を、位相反転部分集合 ", math(String.raw`\mathcal B_L`),
        " の零和で簡約した後に残る四部分（接触の無い置換、回転差 ", math(String.raw`-4`),
        " の置換、回転差 ", math(String.raw`4`), " の置換、残余 ", math(String.raw`\mathcal R_L`),
        "）へ分解し、全 ", math(String.raw`609`), " ファイバー×四スピン構造 ",
        math(String.raw`2{,}436`), " 組で各部分の位相和を ",
        math(String.raw`\mathbb Q(\zeta_8)`),
        " の厳密和として計算した（sagemath/archive/kac-ward-fiber-phase-part-decomposition）。",
        "三つの観察を得た。第一に、四部分の位相和 ", math(String.raw`2{,}436\times4`),
        " 個はすべて有理整数に落ちた。第二に、回転差 ", math(String.raw`-4`), " と ",
        math(String.raw`4`), " の二部分の位相和は全組で互いに等しかった",
        "（標準対平滑化が両集合を交換し位相寄与を保存することと整合する）。",
        "第三に、接触の無い部分だけで ", math(String.raw`\mathcal U^{a,b}_L(D,E)`),
        " に一致するのは ", math(String.raw`1{,}052`), " 組に留まり、残余の位相和が非零の ",
        math(String.raw`1{,}028`), " 組と回転差二部分の和が非零の ", math(String.raw`464`),
        " 組が残りを埋めた。したがって一般の ", math(String.raw`L`),
        " で立てるべき言明は、円分体の値ではなく整数値の三つの符号付き数え上げ",
        "（接触の無い部分、回転差 ", math(String.raw`4`),
        " の部分の二倍、残余）の和が ", math(String.raw`\mathcal U^{a,b}_L(D,E)`),
        " に等しい、という形になる。これは一般の証明ではなく目標の形を固定する厳密観察である。",
        "計算は有限集合、整数、円分体だけで閉じ、実数体は用いない。",
      ]),
    ],
  },
  {
    id: "note_kac_ward_claim_contact_smoothing_same_pair_involution_lexicographic_choice_counterexample",
    targets: ["def_kac_ward_determinants"],
    title: { text: "辞書式最小の切り替え可能接触対は平滑化で保たれない" },
    body: [
      paragraph([
        "切り替え可能な接触対全体を向き付き辺の固定した辞書式順序で並べ、最小の対を選ぶ規則は、",
        "符号反転対合の標準対として採用しない。同じ対での平滑化は対合であるが、平滑化によって",
        "その対と一辺だけを共有する別の接触対の切り替え可能性が変わり得るため、最小の対そのものは保存されない。",
      ]),
      paragraph([
        "一辺 ", math(String.raw`L=2`), " の全非後退置換 ", math(String.raw`30{,}784`),
        " 個を厳密に列挙したところ、切り替え可能な接触対を持つ置換は ", math(String.raw`29{,}905`),
        " 個あり、そのうち ", math(String.raw`7{,}935`),
        " 個で、辞書式最小対による平滑化の前後に選ばれる対が異なった",
        "（sagemath/check/lexicographic-switchable-contact-choice-counterexample）。",
        "したがって、次に定める標準対は単なる最小化ではなく、平滑化の前後で同じ局所データを選ぶ規則でなければならない。",
        "この検算は有限集合の比較だけで完結し、実数体も複素数体も用いない。",
      ]),
    ],
  },
  {
    id: "note_kac_ward_claim_path_reversal_contact_pair_preservation_standard_classification_counterexample",
    targets: ["def_kac_ward_determinants"],
    title: { text: "標準接触対に依存する分類は経路反転で保たれない" },
    body: [
      paragraph([
        "接触対全体の全単射と各接触対の切り替え可能性の保存から、固定した辞書式順序で選ぶ標準接触対に",
        "依存する分類まで保存されるとは限らない。経路反転が誘導する全単射 ",
        math(String.raw`\Psi_{\varphi}`),
        " は接触対の辞書式順序を保たないからである。したがって、接触の無い部分・回転差が正負四の二部分・残余を",
        "そのまま経路反転軌道の重みに使う経路は採用しない。",
      ]),
      paragraph([
        "一辺 ", math(String.raw`L=2`), " の全非後退置換 ", math(String.raw`30{,}784`),
        " 個を厳密に列挙すると、接触の無い ", math(String.raw`49`), " 個は全て保たれた。一方、残余から位相反転部分へ ",
        math(String.raw`1{,}416`), " 個、残余から回転差 ", math(String.raw`-4`), " と ",
        math(String.raw`4`), " の部分へそれぞれ ", math(String.raw`384`), " 個と ",
        math(String.raw`520`), " 個が移った。位相反転部分から回転差 ", math(String.raw`-4`),
        " へ移るものも ", math(String.raw`136`), " 個あり、回転差 ", math(String.raw`-4`),
        " から ", math(String.raw`4`), " へ移るものは ", math(String.raw`1{,}548`),
        " 個あった（sagemath/check/path-reversal-standard-classification-counterexample）。",
        "これは一般の非保存定理ではなく、候補経路を排除する有限反例である。次は接触対の順序に依らない分類を構成する。",
      ]),
    ],
  },
  {
    id: "note_kac_ward_claim_weighted_path_reversal_selection_orbit_sums_sign_bijection_counterexample",
    targets: [
      "def_kac_ward_determinants",
    ],
    title: { text: "経路反転軌道と選択補集合軌道の符号保存対応は存在しない" },
    body: [
      paragraph([
        "単純通過辺集合 ", math(String.raw`E`), " が空でなければ、経路反転軌道と選択補集合軌道は",
        "どちらも全て二元である。しかし、この元数の一致だけでは、両軌道族の間に符号を保つ全単射が存在するとは限らない。",
        "そのような全単射が存在すれば、各ファイバー・スピン構造・符号について、両側の元数は一致しなければならない。",
      ]),
      paragraph([
        "一辺 ", math(String.raw`L=2`), " の ", math(String.raw`E\ne\varnothing`),
        " である全ファイバーを四つのスピン構造と二つの符号について厳密に列挙すると、符号別元数が一致しない組は ",
        math(String.raw`2{,}744`), " 件あった。置換側が ", math(String.raw`2`), " 元、選択側が ",
        math(String.raw`0`), " 元である最初の例は、反転対の辺集合 ",
        math(String.raw`D=\{h(1,1)\}`), "、単純通過辺集合 ",
        math(String.raw`E=\{v(0,0),v(0,1),v(1,0),v(1,1)\}`),
        "、スピン構造 ", math(String.raw`(a,b)=(0,0)`), "、符号 ", math(String.raw`+1`), " であった",
        "（sagemath/archive/path-reversal-selection-sign-bijection-counterexample）。",
        "従って経路反転軌道全体と選択補集合軌道全体の間に符号と重みを保つ全単射を構成する経路は採用しない。",
        "符号付き総和の一致は、既存の切り替え平滑化による相殺を残したまま直接示す必要がある。",
        "これは一般の不存在定理ではなく、候補経路を排除する有限反例である。",
      ]),
    ],
  },
  {
    id: "note_kac_ward_claim_fully_unswitchable_contacts_witness_doubled_edges_fiber_phase_sums",
    targets: [
      "def_kac_ward_determinants",
      "def_kac_ward_determinants",
    ],
    title: { text: "三分類の部分和はファイバー単位では選択和に一致しない" },
    body: [
      paragraph([
        "ファイバー位相和を順序に依らない三分類（接触なし・切り替え可能対あり・全対切り替え不能）の部分和 ",
        math(String.raw`S_Z,S_X,S_Y`),
        " へ分けると、既知のファイバー一致により各ファイバー・スピン構造で ",
        math(String.raw`S_Z+S_X+S_Y`), " は選択和 ", math(String.raw`U`),
        " に等しい。しかし各部分和が単独でファイバー単位に零（または ", math(String.raw`U`),
        "）になるとは限らない。",
      ]),
      paragraph([
        "一辺 ", math(String.raw`L=2`), " の全 ", math(String.raw`609`),
        " ファイバーと四つのスピン構造の ", math(String.raw`2{,}436`),
        " 組を厳密に列挙すると、", math(String.raw`S_X\ne0`), " が ", math(String.raw`736`),
        " 組、", math(String.raw`S_Y\ne0`), " が ", math(String.raw`648`), " 組、",
        math(String.raw`S_Z\ne U`), " が ", math(String.raw`1{,}384`), " 組あった。",
        math(String.raw`S_Y\ne0`), " の最初の例は ", math(String.raw`D=\{v(0,1)\}`), "、",
        math(String.raw`E=\{h(0,1),h(1,1),v(0,0),v(1,1)\}`), "、",
        math(String.raw`(a,b)=(0,0)`), " で ", math(String.raw`S_Y=-2`), " である",
        "（sagemath/check/fully-unswitchable-fiber-phase-sums）。",
        "したがって、切り替え可能部分も全対切り替え不能な残余も、各部分を保つ固定ファイバー内の符号反転対合だけでは消えない。",
        "ただし、切り替え可能な接触の平滑化は ",
        "参照用ノート「不採用経路: 切り替え可能な接触の平滑化」", " により反転対の辺集合 ",
        math(String.raw`D`), " と単純通過の辺集合 ", math(String.raw`E`),
        " を保つ。この有限観察だけから、異なるファイバーを結ぶ縮約帰納の存在は従わない。",
        "この検算は有限集合の数え上げと ", math(String.raw`\mathbb Q(\zeta_8)`),
        " の等号だけで完結し、浮動小数点は使わない。",
      ]),
    ],
  },
  {
    id: "note_kac_ward_claim_fully_unswitchable_contacts_witness_doubled_edges_splice_reduction_counterexample",
    targets: ["def_kac_ward_determinants"],
    title: { text: "反転対の二方向を巡回から抜く縮約候補は非後退性を保たない" },
    body: [
      paragraph([
        "完全切り替え不能な残余の各接触が指す反転対の辺について、その二方向を置換の巡回から同時に抜き、",
        "各方向の直前の辺を直後の辺へつないで、抜いた二方向を固定点へ戻す縮約候補を調べた。",
        "一辺 ", math(String.raw`L=2`), " で、同じ置換と同じ反転対の重複を除いた ",
        math(String.raw`2{,}912`), " 件の縮約後は全て置換だったが、非後退置換だったのは ",
        math(String.raw`32`), " 件だけであり、反転対の辺集合 ", math(String.raw`D`),
        " だけを一辺減らして単純通過の辺集合 ", math(String.raw`E`),
        " を保つものは一件も無かった（sagemath/check/doubled-edge-splice-reduction）。",
        "従ってこの直接除去は ", math(String.raw`|D|`),
        " に関する一段の縮約には使えない。別の局所操作か、個々の置換ではなくファイバー位相和どうしを結ぶ関係が必要である。",
        "検算は有限集合と有限写像の等号・所属判定だけで完結し、浮動小数点は使わない。",
      ]),
    ],
  },
  {
    id: "note_kac_ward_selection_sum_affine_character",
    targets: [
      "def_signed_even_subgraph_polynomial",
    ],
    title: { text: "選択集合は偶部分グラフの作用による文字和として扱える" },
    body: [
      paragraph([
        "互いに素な辺集合 ", math(String.raw`D,E\subseteq E_L`), " が ",
        math(String.raw`\operatorname{Even}_L(E)`), " を満たすとする。",
        "選択集合 ", math(String.raw`\mathcal C_L(D,E)`), " が空でなければ、",
        math(String.raw`E`), " に含まれる偶部分グラフ ", math(String.raw`H`),
        " は対称差 ", math(String.raw`C\mapsto C\mathbin\triangle H`),
        " によりこの選択集合へ単純推移的に作用する。この作用による選択符号の指数差は",
      ]),
      displayMath(String.raw`\vartheta^{a,b}_L(D,E;C\mathbin\triangle H)-\vartheta^{a,b}_L(D,E;C)
\equiv \varepsilon_{L,\mathrm h}(E)\varepsilon_{L,\mathrm v}(H)
+\varepsilon_{L,\mathrm v}(E)\varepsilon_{L,\mathrm h}(H)\pmod 2`),
      paragraph([
        "であり、右辺は ", math(String.raw`H`), " の文字である。選択集合が空なら選択和は零である。",
        "空でない場合、この文字が非自明なら選択和は零、",
        "自明なら全ての選択が同じ符号を持ち、選択和はその符号と選択集合の元数の積になる。",
        "一辺二の全ファイバーで、単純推移性・指数差・二場合の和を検査する",
        "（sagemath/check/selection-sum-affine-character）。これは選択和を三分類と独立な一つの文字和へまとめ、",
        "ファイバー位相和全体と直接比較する一般証明の部品になる。検算は有限集合、",
        math(String.raw`\mathbb F_2`), " の算術、", math(String.raw`\mathbb Z`),
        " の有限和だけで完結し、浮動小数点は使わない。作用が選択集合を保つことと指数差の文字は、",
        "一般の ", math(String.raw`L`),
        " で本文の主張（偶部分グラフの対称差は選択集合を保ち符号指数を文字だけ動かす）として示した。",
        "単純推移性と選択和の評価も一般の ", math(String.raw`L`),
        " で本文へ命題化した。これらの Lean 二版は未着手である。",
      ]),
    ],
  },
  {
    id: "note_kac_ward_claim_fully_unswitchable_contacts_witness_doubled_edges_same_support_aggregation",
    targets: ["def_kac_ward_determinants"],
    title: { text: "台固定の集約でも三分類の部分和は消えない（全分解の実現は成立）" },
    body: [
      paragraph([
        "選択和の側は偶部分グラフ対 ", math(String.raw`(P,Q)`), " の ",
        math(String.raw`P\cap Q=D`), "、", math(String.raw`P\triangle Q=E`),
        " による分類であり、和集合 ", math(String.raw`P\cup Q=D\cup E`),
        " はファイバーをまたいで共有される。そこで一辺 ", math(String.raw`L=2`),
        " の全ファイバーを台 ", math(String.raw`F=D\cup E`),
        " で束ね、ファイバーは保たず台だけを保つ相殺の単位が成立するかを調べた",
        "（sagemath/check/same-support-fiber-phase-sums）。",
        "台は ", math(String.raw`104`), " 個、四スピン構造で ", math(String.raw`416`),
        " 組である。まず、台の分解 ", math(String.raw`F=D\sqcup E`),
        "（", math(String.raw`E`), " は偶）のうち非後退置換が一つも無い分解は零件であり、",
        "一辺二では全ての分解がファイバーとして実現される。一方、台で集約した三分類の部分和は ",
        math(String.raw`\textstyle\sum S_X\ne0`), " が ", math(String.raw`132`), " 組、",
        math(String.raw`\textstyle\sum S_Y\ne0`), " が ", math(String.raw`248`), " 組、",
        math(String.raw`\textstyle\sum S_Z\ne\sum U`), " が ", math(String.raw`380`),
        " 組あった。従って、固定ファイバー内でも台固定の集約でも、切り替え可能部分と",
        "全対切り替え不能な残余は単独では消えず、分類を保つ符号反転対合は固定ファイバーまたは",
        "台固定の相殺単位では存在しない。一般の辺長の証明は、三分類を混ぜてファイバー位相和の全体と",
        "選択和を直接結ぶ数え上げとして構成する必要がある。",
        "検算は有限集合の数え上げと ", math(String.raw`\mathbb Q(\zeta_8)`),
        " の等号だけで完結し、浮動小数点は使わない。",
      ]),
    ],
  },
  {
    id: "note_kac_ward_claim_selection_sum_character_evaluation_fiber_phase_part_vanishing",
    targets: [
      "def_kac_ward_determinants",
    ],
    title: { text: "文字による消滅は三分類の各部分ごとに成立する（一辺二の全数観察）" },
    body: [
      paragraph([
        "選択和の文字評価は、選択集合が空か文字が非自明なら選択和が零であることを与える。",
        "ファイバー位相和の側で同じ消滅がどの粒度で起きるかを、一辺 ",
        math(String.raw`L=2`), " の全ファイバー×四スピン構造の ", math(String.raw`2{,}436`),
        " 組で調べた（sagemath/archive/fiber-phase-character-vanishing）。種別は、選択集合が空 ",
        math(String.raw`768`), " 組、文字が非自明 ", math(String.raw`192`),
        " 組、文字が自明 ", math(String.raw`1{,}476`), " 組である。",
        "空と非自明文字の全 ", math(String.raw`960`),
        " 組で、三分類（接触なし・切り替え可能対あり・全対切り替え不能）の部分和 ",
        math(String.raw`S_Z,S_X,S_Y`),
        " は全て個別に零であり、非零の部分和は自明文字の組にしか現れない（",
        math(String.raw`S_Z\ne0`), " が ", math(String.raw`92`), " 組、",
        math(String.raw`S_X\ne0`), " が ", math(String.raw`736`), " 組、",
        math(String.raw`S_Y\ne0`), " が ", math(String.raw`648`), " 組）。",
        "従って一辺二では、文字が強制する ", math(String.raw`\mathcal K^{a,b}_L(D,E)=0`),
        " は三分類の各部分ごとに成立しており、一般の辺長でこの消滅を示す文字和・符号反転構造は",
        "部分ごとに探してよい。一方、自明文字の組では ", math(String.raw`S_Z=U`),
        " が ", math(String.raw`1{,}384`),
        " 組で破れるため、非零の値の同定は三分類を混ぜた全体で行う。",
        "検算は ", math(String.raw`\mathbb Z`), " と ", math(String.raw`\mathbb Q(\zeta_8)`),
        " の等号だけで完結し、浮動小数点は使わない。",
      ]),
    ],
  },
  {
    id: "note_kac_ward_claim_selection_even_subgraph_action_character_oriented_edge_conjugation_counterexample",
    targets: [
      "def_signed_even_subgraph_polynomial",
      "def_kac_ward_determinants",
    ],
    title: { text: "偶部分グラフ上の向き反転共役は置換側の文字作用にならない（一辺二の全数反例）" },
    body: [
      paragraph([
        "単純通過辺集合 ", math(String.raw`E`), " に含まれる偶部分グラフ ",
        math(String.raw`H`), " に対し、", math(String.raw`H`),
        " の各辺で二つの向きだけを交換する対合を ", math(String.raw`\rho_H`),
        " とする。選択側の対称差作用に対応する最も直接的な候補として、置換を ",
        math(String.raw`\rho_H\circ\varphi\circ\rho_H`),
        " へ送る共役を一辺二で全数検査した（sagemath/check/even-subgraph-oriented-edge-conjugation）。",
        "全 ", math(String.raw`78{,}752`), " 組で反転対辺集合 ", math(String.raw`D`),
        " と単純通過辺集合 ", math(String.raw`E`), " は保たれたが、",
        math(String.raw`43{,}664`), " 組で非後退性が壊れた。非後退性を保った像でも、期待する文字と",
        "位相寄与の比が一致しないものが四スピン構造を合わせて ", math(String.raw`7{,}680`),
        " 件あった。従って、この共役は空・非自明文字のファイバー位相和を消す作用には使わない。",
        "次は向き付き辺を個別に反転するのではなく、各頂点の入出接続を偶部分グラフに沿って",
        "組み替える作用を調べる。検算は有限集合・有限写像と ",
        math(String.raw`\mathbb Q(\zeta_8)`), " の等号だけで完結し、浮動小数点は使わない。",
      ]),
    ],
  },
  {
    id: "note_kac_ward_claim_selection_even_subgraph_action_character_vertex_rewiring_counterexample",
    targets: [
      "def_signed_even_subgraph_polynomial",
    ],
    title: { text: "頂点の入出接続の組み替えも一様な文字作用にならない（一辺二の全数反例）" },
    body: [
      paragraph([
        "向き付き辺の個別反転の次の候補として、単純通過辺集合 ", math(String.raw`E`),
        " に含まれる偶部分グラフ ", math(String.raw`H`),
        " に沿って各頂点の入出接続を組み替える族を一辺二で全数検査した",
        "（sagemath/check/even-subgraph-vertex-rewiring）。",
        math(String.raw`H`), " の外どうしの遷移は保ち、", math(String.raw`H`),
        " 上の歩道の向き付き辺は全て逆向きへ差し替え、各頂点で残った到着と出発を",
        "直ちに引き返さない任意の全単射で結び直す。巻き付き文字が非自明（",
        math(String.raw`\chi_E(H)=-1`), "）な全 ", math(String.raw`13{,}568`),
        " 組で、各頂点の残った到着と出発の個数は常に釣り合い、非後退置換になる結び直しが",
        "常に存在した（候補総数 ", math(String.raw`38{,}016`),
        "）。しかし四スピン構造すべてで位相寄与の比が ", math(String.raw`-1`),
        " になる候補を持つ組は ", math(String.raw`11{,}904`), " に留まり、",
        math(String.raw`1{,}664`), " 組ではどの候補も位相比 ", math(String.raw`-1`),
        " を実現しない。最初の例は ", math(String.raw`D=\varnothing`), "、",
        math(String.raw`E=\{h(1,0),h(1,1),v(0,1),v(1,1)\}`), "、",
        math(String.raw`H=\{h(1,0),h(1,1)\}`),
        " である。従って、固定した ", math(String.raw`H`),
        " に対する置換ごとの局所的な組み替えでは一様な文字作用は構成できない。",
        "次は、置換ごとに組み替えに使う偶部分グラフを変える割り当て、",
        "または軌道構造まで使う大域的な対応を調べる。検算は有限集合・有限写像と ",
        math(String.raw`\mathbb Q(\zeta_8)`), " の等号だけで完結し、浮動小数点は使わない。",
      ]),
    ],
  },
  {
    id: "note_kac_ward_claim_selection_even_subgraph_action_character_global_rewiring_matching",
    targets: [
      "def_signed_even_subgraph_polynomial",
    ],
    title: { text: "置換ごとに偶部分グラフを選ぶ大域的組み替えは完全マッチングを持つ（一辺二の全数観察）" },
    body: [
      paragraph([
        "固定した偶部分グラフに対する一様な頂点組み替えは全置換で位相を反転しなかったが、",
        "置換ごとに使う偶部分グラフを変えてよい大域的な対応を一辺 ", math(String.raw`L=2`),
        " で調べた（sagemath/check/even-subgraph-global-rewiring-matching）。巻き付き文字が非自明な各ファイバーで、",
        "四スピン構造すべての位相寄与を反転する頂点組み替え候補を辺とする二部グラフを作った。",
        "全 ", math(String.raw`64`), " ファイバー、置換 ", math(String.raw`5{,}248`),
        " 個の全てで完全マッチングが存在し、合計 ", math(String.raw`2{,}624`), " 対を得た。",
        "従って一辺二では、置換ごとに偶部分グラフと組み替えを選べば、四スピン構造に共通する",
        "符号反転対合を構成できる。次はこの有限マッチングが選ぶ偶部分グラフと局所接続の規則を抽出し、",
        "一般の辺長で定義できる大域対応へ持ち上げる。検算は有限集合・有限写像と ",
        math(String.raw`\mathbb Q(\zeta_8)`), " の等号だけで完結し、浮動小数点は使わない。",
      ]),
    ],
  },
  {
    id: "note_kac_ward_claim_selection_even_subgraph_action_character_fiberwise_uniform_matching",
    targets: [
      "def_signed_even_subgraph_polynomial",
    ],
    title: { text: "ファイバーごとに固定した偶部分グラフでは覆えないものが残る（一辺二の全数観察）" },
    body: [
      paragraph([
        "置換ごとに偶部分グラフを選ぶ大域的組み替えの完全マッチングを、どこまで単純化",
        "できるかを一辺 ", math(String.raw`L=2`),
        " で調べた（sagemath/check/even-subgraph-fiberwise-uniform-matching）。",
        "巻き付き文字が非自明な各ファイバーで、", math(String.raw`E`), " に含まれ ",
        math(String.raw`\chi_E(H)=-1`), " となる偶部分グラフ ", math(String.raw`H`),
        " を一つ固定し、そのファイバーの全置換が ", math(String.raw`H`),
        " に沿う頂点組み替えの中に四スピン構造すべてで位相寄与を反転する候補を持つか（一様被覆）を",
        "検査した。全 ", math(String.raw`64`), " ファイバー中 ", math(String.raw`48`),
        " には一様被覆する ", math(String.raw`H`),
        " が存在し、その全てで候補対だけの完全マッチングも成立した。しかし残り ",
        math(String.raw`16`), " ファイバー（最初の例は ", math(String.raw`D=\varnothing`), "、",
        math(String.raw`E=\{h(1,0),h(1,1),v(0,1),v(1,1)\}`),
        "）には一様被覆する ", math(String.raw`H`),
        " が存在しない。従って大域対応の規則は「ファイバーごとに偶部分グラフを一つ選ぶ」までは",
        "単純化できない。従って、検査した頂点組み替え候補族の中では、これらのファイバーを覆うために",
        "置換ごとに偶部分グラフを変える必要がある。",
        "次は覆えない ", math(String.raw`16`),
        " ファイバーで置換ごとの割り当てがどの構造（軌道分解・接触対の配置）に従うかを調べる。",
        "検算は有限集合・有限写像と ", math(String.raw`\mathbb Q(\zeta_8)`),
        " の等号だけで完結し、浮動小数点は使わない。",
      ]),
    ],
  },
  {
    id: "note_kac_ward_claim_selection_even_subgraph_action_character_uncovered_fiber_structure",
    targets: [
      "def_signed_even_subgraph_polynomial",
    ],
    title: { text: "単一の偶部分グラフで覆えないファイバーでは軌道分解が必ず変わる（一辺二の全数観察）" },
    body: [
      paragraph([
        "単一の偶部分グラフでは覆えない一辺 ", math(String.raw`L=2`), " の ",
        math(String.raw`16`), " ファイバーで、置換ごとに偶部分グラフを変える頂点組み替え候補が",
        "従う構造を調べた（sagemath/check/even-subgraph-uncovered-fiber-structure）。対象となる ",
        math(String.raw`2{,}816`), " 置換の符号反転候補を、元と像の軌道長の多重集合が一致する辺へ",
        "制限すると、辺は一つも残らなかった。従って検査した候補族による大域対応は軌道分解を",
        "保存する規則にはできない。接触対が属する二軌道の長さの組と、切り替え可能接触対が属する",
        "二軌道の長さの組をさらに固定しても同じであり、接触対配置を同じ軌道長の組の間で保つ規則にも",
        "できない。次は、候補が軌道をどのように分裂・合併するかを調べる。検算は有限集合・有限写像と ",
        math(String.raw`\mathbb Q(\zeta_8)`), " の等号だけで完結し、浮動小数点は使わない。",
      ]),
    ],
  },
  {
    id: "note_kac_ward_claim_selection_even_subgraph_action_character_orbit_splitting",
    targets: [
      "def_signed_even_subgraph_polynomial",
    ],
    title: { text: "覆えないファイバーの候補は一軌道の二分裂か二軌道の合併に限られる（一辺二の全数観察）" },
    body: [
      paragraph([
        "単一の偶部分グラフでは覆えない一辺 ", math(String.raw`L=2`), " の ",
        math(String.raw`16`), " ファイバーで、符号反転候補が軌道分解をどう変えるかを調べた",
        "（sagemath/check/even-subgraph-orbit-splitting）。各候補辺（元の置換 ",
        math(String.raw`\varphi`), " と像の置換 ", math(String.raw`\psi`), " の対）について、",
        math(String.raw`\psi`), " の動く向き付き辺を（", math(String.raw`E`),
        " 上で向きが反転した分は反転写像で）", math(String.raw`\varphi`),
        " の動く向き付き辺集合へ全単射に引き戻し、二つの軌道分割の重なり二部グラフの連結成分を",
        "分類した。全 ", math(String.raw`4{,}608`),
        " 辺で非自明成分はちょうど一個であり、その形は一つの軌道が二つへ分裂するもの（",
        math(String.raw`4{,}096`), " 辺）か、二つの軌道が一つへ合併するもの（",
        math(String.raw`512`), " 辺）のどちらかに限られる。成分内で軌道長の総和は保存され、",
        "他の軌道は全て不変である。分裂で生じる短い側の軌道長は ",
        math(String.raw`2,4,6`), " のいずれかで、長さ ", math(String.raw`2`),
        " の軌道が生じる分裂が ", math(String.raw`3{,}456`),
        " 辺と大半を占める。従って覆えないファイバーの大域対応の規則は、軌道全体の組み替えでは",
        "なく、一つの軌道の局所的な切断または二つの軌道の局所的な接合として探せる。",
        "検算は有限集合の等号だけで完結し、浮動小数点は使わない。",
      ]),
    ],
  },
  {
    id: "note_kac_ward_claim_selection_even_subgraph_action_character_local_cut_join",
    targets: [
      "def_signed_even_subgraph_polynomial",
    ],
    title: { text: "軌道の分裂・合併で変わる後続遷移は一つまたは二つの頂点に局在する（一辺二の全数観察）" },
    body: [
      paragraph([
        "単一の偶部分グラフでは覆えない一辺 ", math(String.raw`L=2`), " の ",
        math(String.raw`16`), " ファイバーで、像の置換を元の置換の動く向き付き辺集合へ",
        "引き戻して後続辺の違いを調べた（sagemath/check/even-subgraph-orbit-local-cut-join）。",
        "全 ", math(String.raw`4{,}608`), " 候補辺のうち ", math(String.raw`2{,}816`),
        " 本は一つの頂点で二本の後続遷移を変更し、", math(String.raw`1{,}792`),
        " 本は二つの頂点でそれぞれ二本の後続遷移を変更する。それ以外の頂点から出る遷移は",
        "変わらない。元の一軌道の中だけで変更する ",
        math(String.raw`4{,}096`), " 本が二分裂を、異なる二軌道にまたがる交換を含む ",
        math(String.raw`512`), " 本が合併を起こす。従って一般の辺長へ持ち上げる候補は、",
        "一つまたは二つの頂点で二本ずつの後続遷移を変更する局所操作として探せる。検算は有限集合と",
        "有限写像の等号だけで完結し、浮動小数点は使わない。",
      ]),
    ],
  },
  {
    id: "note_kac_ward_claim_selection_even_subgraph_action_character_swap_rule",
    targets: [
      "def_signed_even_subgraph_polynomial",
    ],
    title: { text: "局所変更の交換形だけでは候補を一意に選べない（一辺二の全数観察）" },
    body: [
      paragraph([
        "単一の偶部分グラフでは覆えない一辺 ", math(String.raw`L=2`), " の ",
        math(String.raw`16`), " ファイバーで、局所変更の交換形と置換ごとの候補数を調べた",
        "（sagemath/check/even-subgraph-orbit-swap-rule）。一頂点で二本の後続遷移が変わる ",
        math(String.raw`2{,}816`), " 本は、すべて二本の元の後続を交換する。二頂点で二本ずつ変わる ",
        math(String.raw`1{,}792`), " 本は、各頂点の新しい後続対が他方の元の後続対に丸ごと一致する",
        "交差交換ではない。すべての候補で、各頂点の新しい後続対は自身の元の後続を一本と",
        "他方の元の後続を一本含む。候補元となる置換 ", math(String.raw`2{,}624`),
        " 個のうち、候補が一本だけのものは ", math(String.raw`640`), " 個、二本あるものは ",
        math(String.raw`1{,}984`), " 個だった。一頂点交換の候補数も零本・一本・二本に分かれる。",
        "従って局所形だけでは置換ごとの候補を一意に選べない。次は二頂点変更で交換される",
        "一本ずつを区別する配置と、二候補の間を分ける規則を調べる。検算は有限集合と有限写像の",
        "等号だけで完結し、浮動小数点は使わない。",
      ]),
    ],
  },
  {
    id: "note_kac_ward_claim_selection_even_subgraph_action_character_candidate_discrimination",
    targets: [
      "def_signed_even_subgraph_polynomial",
    ],
    title: { text: "所属の型と軌道形では候補を区別できない（一辺二の全数観察）" },
    body: [
      paragraph([
        "単一の偶部分グラフでは覆えない一辺 ", math(String.raw`L=2`), " の ",
        math(String.raw`16`), " ファイバーで、二頂点変更の受け渡しの配置と、二候補を分ける",
        "不変量を調べた（sagemath/check/even-subgraph-orbit-candidate-discrimination）。",
        "二頂点変更 ", math(String.raw`1{,}792`), " 本の各頂点では、二本の変更到着のうち",
        "ちょうど一本が同じ頂点のもう一方の元の後続を受け取り（交差到着）、もう一本が",
        "他方の頂点の元の後続を受け取る（受領到着）。（交差到着, 受領到着, 輸出後続, ",
        "受領後続）の基底辺の所属（反転対の辺集合 ", math(String.raw`D`), "・単純通過の辺集合 ",
        math(String.raw`E`), "・その外）の型は 4 種にちょうど ", math(String.raw`896`),
        " 頂点ずつ分かれ、外の辺は一度も現れないが、交差到着と受領到着が同所属になる頂点が全 ",
        math(String.raw`3{,}584`), " 頂点中 ", math(String.raw`1{,}792`),
        " あるため、所属の型だけでは交差と受領を区別できない。候補を二本持つ ",
        math(String.raw`1{,}984`), " 置換の二候補を（変更頂点数, 軌道変化の形）で比べると ",
        math(String.raw`1{,}056`), " 対は同形であり、この不変量でも二候補を区別できない。",
        "合併は合併としか対にならず、一頂点と二頂点の混合対は分裂だけに現れる。また一頂点変更 ",
        math(String.raw`2{,}816`), " 本はすべて長さ ", math(String.raw`2`),
        " の軌道を切り出す分裂である。従って候補を分ける規則は、所属の型と軌道形より細かい",
        "配置（切断点の位置・受け渡す辺の同定）まで見る必要がある。検算は有限集合と有限写像の",
        "等号だけで完結し、浮動小数点は使わない。",
      ]),
    ],
  },
  {
    id: "note_kac_ward_claim_selection_even_subgraph_action_character_cut_location",
    targets: [
      "def_signed_even_subgraph_polynomial",
    ],
    title: { text: "二候補の大部分は切断・接合する頂点の位置で区別できる（一辺二の全数観察）" },
    body: [
      paragraph([
        "単一の偶部分グラフでは覆えない一辺 ", math(String.raw`L=2`), " の ",
        math(String.raw`16`), " ファイバーで、候補を二本持つ ", math(String.raw`1{,}984`),
        " 置換の二候補を、変更頂点・変更到着辺・変更後続の順に比較した",
        "（sagemath/check/even-subgraph-orbit-cut-location）。変更頂点集合が異なるものは ",
        math(String.raw`1{,}792`), " 個であり、粗い軌道形では区別できなかった候補を含む大部分は、",
        "切断・接合する頂点の位置まで見れば区別できる。残る ", math(String.raw`192`),
        " 個では、変更する向き付き到着辺の集合、基底辺の多重集合、元の動く向き付き辺集合へ",
        "引き戻した変更後続の対応まで二候補で全て一致した。従ってこの比較で捉える局所操作としては",
        "二候補を区別できず、像側の向きを元側へ戻す前にだけ違いが残る。",
        "次は、位置が異なる二候補から平行移動や回転に依存せず一方を選び、その選択が候補辺の",
        "両端で一致する規則を調べる。検算は有限集合と有限写像の等号だけで完結し、",
        "浮動小数点は使わない。",
      ]),
    ],
  },
  {
    id: "note_kac_ward_claim_selection_even_subgraph_action_character_translation_stabilizer",
    targets: [
      "def_signed_even_subgraph_polynomial",
    ],
    title: { text: "二候補の選択に平行移動の対称性の障害は無い（一辺二の全数観察）" },
    body: [
      paragraph([
        "単一の偶部分グラフでは覆えない一辺 ", math(String.raw`L=2`), " の ",
        math(String.raw`16`), " ファイバーについて、非自明な平行移動（",
        math(String.raw`3`), " 通り）が ", math(String.raw`(D,E)`),
        " を固定するかを全数で調べた",
        "（sagemath/check/even-subgraph-orbit-translation-stabilizer）。どのファイバーも",
        "固定されず、従って ", math(String.raw`(D,E,\varphi)`),
        " を固定する非自明な平行移動は存在せず、候補を二本持つ ", math(String.raw`1{,}984`),
        " 置換のどれについても二候補を入れ替える平行移動はない。すなわち、平行移動と可換な",
        "選択規則が二候補から一方を選ぶことを妨げる対称性の障害は無い。さらに覆えない ",
        math(String.raw`16`), " ファイバーの集合は平行移動で閉じ、大きさ ",
        math(String.raw`4`), " の軌道がちょうど ", math(String.raw`4`),
        " 本に分かれる。ただし、この検算は異なるファイバー間で候補辺集合が平行移動と可換であることを",
        "確かめていないので、代表での選択を残りへ延長できるとは結論しない。次は候補辺集合の",
        "平行移動共変性を調べる。",
        "検算は有限集合と有限写像の等号だけで完結し、浮動小数点は使わない。",
      ]),
      paragraph([
        "続く全数検査では、記録済み候補辺集合が一致したのはファイバーと非自明な平行移動の全 ",
        math(String.raw`48`), " 組中 ", math(String.raw`20`), " 組だけだった。移動した候補辺 ",
        math(String.raw`13{,}824`), " 本はすべて移動先でも符号反転候補として有効だが、そのうち延べ ",
        math(String.raw`3{,}584`), " 本が記録済みの移動先候補辺集合に含まれない。従って非共変性は",
        "候補の幾何ではなく、各偶部分グラフについて最初に見つかった候補だけを記録する縮約に由来する。",
        "次は全ての有効候補を保持した共変な候補辺集合を作り直す。",
      ]),
      paragraph([
        "全ての位相反転候補を保持して重複だけを除いた集合を作り直すと、全 ",
        math(String.raw`48`), " 組で平行移動と可換になった",
        "（sagemath/check/even-subgraph-orbit-all-phase-edges）。候補元は ",
        math(String.raw`2{,}624`), " 置換、異なる候補辺は ", math(String.raw`6{,}400`),
        " 本であり、候補数は一本が ", math(String.raw`640`), " 個、二本が ",
        math(String.raw`768`), " 個、三本が ", math(String.raw`640`), " 個、四本が ",
        math(String.raw`576`), " 個である。一頂点変更は縮約前後で同じ ",
        math(String.raw`2{,}816`), " 本だったが、二頂点変更は ",
        math(String.raw`1{,}792`), " 本から ", math(String.raw`3{,}584`),
        " 本へ、二軌道の合併は ", math(String.raw`512`), " 本から ",
        math(String.raw`1{,}024`), " 本へ増えた。従って縮約は二頂点変更と合併の候補を",
        "半分落としていた。以後はこの共変な全候補集合の上で選択規則を調べる。",
        "検算は有限集合・有限写像と ", math(String.raw`\mathbb{Q}(\zeta_8)`),
        " の等号だけで完結し、浮動小数点は使わない。",
      ]),
      paragraph([
        "共変な全候補集合では、全 ", math(String.raw`6{,}400`),
        " 本の候補辺のどれについても逆向き辺（終点を始点とする候補辺）は集合に含まれず、",
        "候補関係は完全に反対称である",
        "（sagemath/check/even-subgraph-orbit-locality-selection）。候補元 ",
        math(String.raw`2{,}624`), " 置換の一頂点変更の候補の本数は零本が ",
        math(String.raw`576`), " 個、一本が ", math(String.raw`1{,}280`),
        " 個、二本が ", math(String.raw`768`),
        " 個であり、一頂点候補が一意な ", math(String.raw`1{,}280`),
        " 個のうち選んだ先が候補元でないものが ", math(String.raw`640`),
        " 個、選んだ先が候補元だが別の置換を選ぶものが ", math(String.raw`640`),
        " 個で、互いに選び合う対は零である。局在頂点数と軌道変化は平行移動で不変なので",
        "この規則は平行移動と可換だが、両端の一致する選択にはならない。候補関係が",
        "反対称である以上、両端の一致は逆向き辺の相互選択ではなく、候補辺を無向対として",
        "重複なく選ぶこととして問う必要がある。次は選んだ先が別の置換を選ぶ ",
        math(String.raw`640`), " 個の衝突の構造を調べる。",
      ]),
      paragraph([
        "一意な一頂点候補による選択辺 ", math(String.raw`1{,}280`),
        " 本を無向化すると、接する置換は ", math(String.raw`1{,}456`),
        " 個で、連結成分は長さ ", math(String.raw`4`), " の道 ",
        math(String.raw`32`), " 個と、中心から四本の長さ ", math(String.raw`2`),
        " の腕が出る木 ", math(String.raw`144`),
        " 個からなる森である（sagemath/check/even-subgraph-orbit-locality-collision）。",
        "各腕の向きは外端から中間点を経て中心へ向かい、衝突する ",
        math(String.raw`640`),
        " 本はすべて二段目で一意選択を持たない中心へ達する。二段で変更する頂点は全て異なる。",
        "各成分の頂点数は奇数なので、一意な一頂点候補だけからなるこの森には完全マッチングが無い。",
        "従って残りの一頂点候補または二頂点変更候補も必要である。次は各中心に入る腕と、",
        "同じ成分の頂点に接する残りの候補辺の配置を比較する。",
      ]),
      paragraph([
        "衝突森の全 ", math(String.raw`176`),
        " 中心は位相反転候補を一本も持たない置換である",
        "（sagemath/check/even-subgraph-orbit-collision-forest-context）。残りの候補対 ",
        math(String.raw`5{,}120`),
        " 本はどの成分の内部にも一本も残らず、成分に接するものは全て成分の外へ出る。",
        "内訳は、成分から森の外の頂点へ出るものが一頂点変更 ", math(String.raw`1{,}504`),
        " 本・二頂点変更の分裂 ", math(String.raw`1{,}280`), " 本・合併 ",
        math(String.raw`512`), " 本、異なる二成分を結ぶ二頂点変更の分裂が ",
        math(String.raw`640`), " 本、森に触れないものが一頂点変更 ",
        math(String.raw`32`), " 本・二頂点変更の分裂 ", math(String.raw`640`),
        " 本・合併 ", math(String.raw`512`),
        " 本である。外へ出る残候補は道の成分で ", math(String.raw`8`),
        " 本、木の成分で ", math(String.raw`30`),
        " 本と一定であり、各中心には成分の外から候補辺がちょうど ",
        math(String.raw`2`),
        " 本入る。従って奇数頂点の各成分を対で覆うには成分の外と対にする辺が少なくとも一本要る。",
        "各中心には外から入る候補辺が二本ある。次はこの外部辺の相手の",
        "配置から、平行移動と可換な無向対の選択規則を探す。",
      ]),
      paragraph([
        "未被覆の ", math(String.raw`16`),
        " ファイバーは、平行移動による大きさ ", math(String.raw`4`),
        " の軌道を ", math(String.raw`4`),
        " 本なす（sagemath/check/even-subgraph-orbit-translation-covariant-matching）。",
        "各軌道の代表ファイバーで共変な全候補グラフの完全マッチングを一つ構成し、",
        "平行移動で残りへ運ぶと、全 ", math(String.raw`2{,}816`),
        " 置換が ", math(String.raw`1{,}408`),
        " 対へ重複なく分かれた。選ばれた対は全て位相反転候補であり、",
        math(String.raw`16`), " ファイバーと ", math(String.raw`4`),
        " 平行移動の全 ", math(String.raw`64`),
        " 組でマッチングの像が移動先のマッチングと一致した。従って一辺二では、",
        "局所規則に限らなければ、平行移動と可換な符号反転完全マッチングが存在する。",
        "一般の辺長ではファイバーの平行移動作用が自由とは限らないので、次は固定部分を持つ",
        "軌道でも代表上のマッチングを矛盾なく運べる条件を切り出す。",
      ]),
      paragraph([
        "代表上の完全マッチングを軌道へ運べる条件は、固定部分群による不変性である",
        "（sagemath/check/even-subgraph-orbit-transport-stabilizer-condition）。",
        "有限群がファイバーを移し候補グラフを同型で移すとき、代表 ",
        math(String.raw`r`), " の完全マッチング ", math(String.raw`M`),
        " の運搬 ", math(String.raw`g\cdot r\mapsto g\cdot M`),
        " が well-defined であることは、", math(String.raw`M`),
        " が固定部分群 ", math(String.raw`\mathrm{Stab}(r)`),
        " の全元で不変であることと同値である。実際、運搬が well-defined なら恒等元と固定部分群の元を比較して不変性を得る。",
        math(String.raw`g\cdot r=h\cdot r`), " なら ",
        math(String.raw`h^{-1}g\in\mathrm{Stab}(r)`), " なので、逆に固定部分群不変性から ",
        math(String.raw`g\cdot M=h\cdot(h^{-1}g)\cdot M=h\cdot M`),
        " を得て運搬は well-defined になる。そのとき運んだ族は候補辺だけの",
        "完全マッチングで群の全元と可換になる。逆に共変な族はこの運搬に限るので、",
        "共変族の存在は代表の候補グラフに固定部分群不変な完全マッチングが存在することと",
        "同値である。固定部分群が非自明な有限の実例では、各ファイバーが完全マッチングを",
        "二つ持つのに不変なものが無く共変族が存在しないことがあるため、",
        "各ファイバーの完全マッチングの存在だけでは足りない。一辺二の未被覆 ",
        math(String.raw`16`),
        " ファイバーでは平行移動の固定部分群が自明なのでこの条件は空であり、",
        "前段の運搬がそのまま通る。次はこの条件を一般の辺長の平行移動作用へ",
        "適用するため、未被覆ファイバーの固定部分群の非自明性を辺長ごとに調べる。",
        "三つの有限例の全数検査はこの一般証明そのものではなく、不変マッチングが存在する場合と存在しない場合、および自由作用の場合を具体化する検算である。",
      ]),
      paragraph([
        "一辺 ", math(String.raw`L`), " のトーラスの非零平行移動 ",
        math(String.raw`(a,b)`), " の位数を ", math(String.raw`m`),
        " とする。この平行移動は水平辺と垂直辺の各集合へ自由に作用するので、",
        "全ての基底辺軌道の長さは ", math(String.raw`m`), " である。従ってファイバー ",
        math(String.raw`(D,E)`), " が固定されるなら ", math(String.raw`D`), " と ",
        math(String.raw`E`), " はそれぞれ辺軌道の和であり、",
        math(String.raw`m\mid |D|`), " かつ ", math(String.raw`m\mid |E|`),
        " が必要である（sagemath/check/translation-fiber-stabilizer-orbit-divisibility）。",
        "辺長二から八までの全非零平行移動で軌道長と位数の一致を検査した。特に素数辺長では ",
        math(String.raw`L\mid |D|,|E|`), " が必要になる。ただし十分ではない。",
        "一辺二の未被覆ファイバーは全てこの可除条件を満たす一方、実際の固定部分群は自明だった。",
        "次は一般の辺長の候補で、辺数による除外後に ", math(String.raw`D,E`),
        " が辺軌道の和そのものかを調べる。",
      ]),
      paragraph([
        "固定されるファイバー鍵は、軌道の和で尽くされる",
        "（sagemath/check/translation-fixed-fiber-orbit-sum-count）。一辺二の全 ",
        math(String.raw`881`), " 鍵（", math(String.raw`D,E`), " 互いに素・",
        math(String.raw`E`), " 偶部分グラフ）では、各非零平行移動の固定鍵の集合が",
        "「各辺軌道を ", math(String.raw`D`), "・", math(String.raw`E`),
        "・どちらでもない、の三択で割り当て ", math(String.raw`E`),
        " が偶部分グラフになるもの」と全数一致した。個数は軸方向で各 ",
        math(String.raw`45`), "、対角で ", math(String.raw`41`),
        " であり、可除条件だけを満たす ", math(String.raw`441`),
        " 鍵の真部分集合である。一般の辺長でも固定鍵は軌道割当の列挙で数えられ、一辺三の対角で ",
        math(String.raw`189`), "（可除条件だけなら ", math(String.raw`299{,}187`),
        "）、一辺四の対角で ", math(String.raw`881`), "、一辺五では方向により ",
        math(String.raw`4{,}149`), " と ", math(String.raw`3{,}969`),
        " だった。同じ位数でも方向で個数が違うのは偶部分グラフ条件が軌道の幾何に依存するためである。",
        "任意の一辺 ", math(String.raw`L\ge 2`), " と非零平行移動について、一つの辺軌道 ",
        math(String.raw`O`), " を取り ", math(String.raw`(D,E)=(O,\varnothing)`),
        " とすれば非自明な固定鍵になる。従って固定鍵は全ての辺長で非自明に存在するので、",
        "一般の辺長への持ち上げでは固定部分群が",
        "非自明な軌道の運搬条件を避けて通れない。次は固定鍵のうち単一の偶部分グラフで",
        "覆えないものが実際に現れるかを、小さい辺長の未被覆判定と突き合わせて調べる。",
      ]),
      paragraph([
        "一辺 ", math(String.raw`L=2`), " では、単一の偶部分グラフで一様被覆できない ",
        math(String.raw`16`), " ファイバーと、非零平行移動で固定されるファイバーの交わりは",
        "三方向とも空だった（sagemath/check/translation-fixed-uncovered-fiber-intersection）。",
        "固定の数え上げは実際に置換を持つ全 ", math(String.raw`609`),
        " ファイバー鍵の上で行い、固定鍵は二つの軸方向で各 ", math(String.raw`35`),
        "、対角方向で ", math(String.raw`37`), " あるが、未被覆ファイバーは全て平行移動作用が自由である。",
        "従って一辺二の未被覆ファイバーで得た共変マッチングだけから、固定部分群が非自明な",
        "一般の辺長へ規則を延長することはできない。次は固定鍵の候補グラフを直接調べる。",
      ]),
      paragraph([
        "固定部分群が非自明で一様被覆検査の対象になる鍵の候補グラフには、固定部分群不変な完全マッチングが無い",
        "（sagemath/check/translation-fixed-fiber-invariant-matching）。一辺 ",
        math(String.raw`L=2`), " で固定部分群が非自明な鍵は ", math(String.raw`89`),
        " 個あり、うち ", math(String.raw`81`),
        " 個は有効な偶部分グラフを持たず一様被覆検査の対象外である",
        "（対角方向の固定鍵 ", math(String.raw`37`), " 個は全て対象外）。対象に入る",
        "軸方向固定の ", math(String.raw`8`), " 鍵（固定部分群の位数 ", math(String.raw`2`),
        "、ファイバーの大きさ ", math(String.raw`32`), " が ", math(String.raw`4`),
        " 個・", math(String.raw`288`), " が ", math(String.raw`4`),
        " 個）では、位相反転候補辺の完全マッチングは存在するのに、固定部分群で不変な",
        "ものが一つも無い。判定は、不変な完全マッチングの対の両端で点別固定部分群が",
        "一致することから、頂点軌道の商二部グラフの完全マッチングとの一対一対応で行い、",
        "存在しない側は商の完全マッチングの不在で確定した。従って一辺二の時点で、",
        "平行移動群全体と可換な符号反転完全マッチング族は位相反転候補辺からは作れない。",
        "共変性の要求は固定部分群が自明な軌道に限るか、この ", math(String.raw`8`),
        " 鍵で候補辺以外の構造を使う必要がある。次はこの ", math(String.raw`8`),
        " 鍵の商グラフでどの頂点軌道が孤立するかを調べ、共変性を課す部分群を絞る。",
      ]),
      paragraph([
        "商二部グラフで孤立する負位相側の頂点軌道は、固定部分群が置換を点別に固定する軌道と",
        "ちょうど一致する。ファイバーの大きさが ", math(String.raw`32`),
        " の四鍵では正側 ", math(String.raw`4`), " 軌道・負側 ", math(String.raw`8`),
        " 軌道が孤立し、大きさが ", math(String.raw`288`),
        " の四鍵では負側の点別固定 ", math(String.raw`24`),
        " 軌道だけが孤立する。巻き付き文字が非自明な全 ", math(String.raw`64`),
        " 鍵のうち二つの軸平行移動は各 ", math(String.raw`4`),
        " 鍵を固定するが、対角平行移動 ", math(String.raw`(1,1)`),
        " が固定する鍵は零である。従って対角部分群の作用は自由で、各軌道の代表の",
        "完全マッチングを運べば対角部分群と可換な族を作れる。一方、各軸部分群には",
        "孤立軌道を持つ固定鍵がある。よって一辺二で位相反転候補辺だけを使える非自明な",
        "平行移動部分群は対角部分群に絞られる",
        "（sagemath/check/translation-fixed-fiber-invariant-matching）。次はこの対角共変族を",
        "実際に構成し、選択和の文字評価へ合成する。",
      ]),
      paragraph([
        "対角共変族は実在する（sagemath/check/translation-diagonal-covariant-matching）。",
        "一様被覆検査の対象全 ", math(String.raw`64`),
        " 鍵の上で対角平行移動部分群 ", math(String.raw`\{(0,0),(1,1)\}`),
        " の作用は自由で、対角軌道 ", math(String.raw`32`),
        " 個の各代表に全候補辺の完全マッチングを構成して ", math(String.raw`(1,1)`),
        " で運ぶと、", math(String.raw`64`),
        " 鍵全てで候補辺だけの完全マッチング（対の総数 ", math(String.raw`2{,}624`),
        "）になり、族は対角部分群と可換である。候補関係は非対称なので、",
        "正負両側の置換から候補辺を集めて二部グラフを作る必要がある。合成として、",
        "各鍵の四つのねじれ位相和は対ごとの相殺で全て零になるので、巻き付き文字が",
        "非自明な全ファイバーの選択和への寄与は四スピン構造すべてで消える。",
        "軸方向固定の ", math(String.raw`8`),
        " 鍵も対角部分群では自由軌道に入り、この構成で覆われる。",
        "次は一般の辺長で、対角部分群に対応する部分群の固定鍵が零になるかを",
        "小さい辺長で判定する。",
      ]),
      paragraph([
        "対角平行移動で固定され、かつ選択文字が非自明な鍵の有無は辺長の偶奇で変わる",
        "（sagemath/check/translation-diagonal-fixed-nontrivial-character）。",
        "対角平行移動の辺軌道の和として書ける鍵を一辺二から八まで全数検査すると、",
        "偶数辺長では該当する鍵が零だったが、奇数辺長では全基底辺集合を単純通過辺集合とする",
        math(String.raw`(D,E)=(\varnothing,E_L)`),
        " の一鍵が該当した。従って一辺二の自由作用は一般には持ち上がらず、一辺三で既に破れる。",
        "一方、観察した範囲で障害は奇数辺長のこの一鍵だけに集中する。次はこの全辺鍵で、",
        "位相反転候補辺に対角部分群不変な完全マッチングが存在する条件を調べる。",
      ]),
      paragraph([
        "奇数辺長の全辺鍵では、対角固定置換の位相ベクトルの数え上げに障害は現れない",
        "（sagemath/check/translation-diagonal-full-key-fixed-permutation-phase）。",
        "不変なマッチングは固定置換を固定置換同士で対にするしかないので、固定置換の",
        "位相ベクトルの多重集合が符号反転で不変であることが必要条件になる。全辺鍵の",
        "ファイバーは氷型配向（各頂点で入 ", math(String.raw`2`),
        " 出 ", math(String.raw`2`),
        "）と各頂点の入辺から出辺への全単射の組と一対一に対応し、対角固定置換は一辺三・五・七で",
        math(String.raw`80,\ 1{,}088,\ 16{,}640`),
        " 個ある。三つの辺長すべてで多重集合は符号反転不変で、四つのねじれ位相和も零だった。",
        "従って対角部分群の障害はこの水準では検出されない。次は固定置換の間の位相反転候補辺を",
        "構成し、固定置換だけの部分グラフに完全マッチングがあるかを判定する。",
      ]),
      paragraph([
        "一辺三では、前段の頂点組み替え候補だけからなる対角固定置換の部分グラフに",
        "完全マッチングは無い",
        "（sagemath/check/translation-diagonal-full-key-fixed-permutation-matching）。",
        "固定置換 ", math(String.raw`80`), " 個は正負位相側に各 ", math(String.raw`40`),
        " 個あり、候補辺は重複を除いて ", math(String.raw`368`),
        " 本で両側に孤立点は無い。しかし最大マッチングは ", math(String.raw`16`),
        " 対に留まり、未対応の正側頂点から交互路で得る Hall 集合は ",
        math(String.raw`|S|=32`), "、", math(String.raw`|N(S)|=8`),
        " である。従って位相ベクトルの多重集合が符号反転不変であるという必要条件は",
        "十分ではない。次は Hall 障害を担う固定置換の局所形を分類し、候補族を拡張するか",
        "別の相殺構造へ移るかを判定する。",
      ]),
      paragraph([
        "Hall 障害は頂点組み替え候補という局所機構の配向水準の集中に由来し、",
        "相殺構造そのものは固定置換の位相ベクトルの直接対で生き残る",
        "（sagemath/check/translation-diagonal-full-key-hall-structure）。",
        "一辺三の固定置換 ", math(String.raw`80`),
        " 個を不変氷型配向（", math(String.raw`10`), " 個、各 ", math(String.raw`8`),
        " 置換）で分類すると、各配向は正負位相に ", math(String.raw`4+4`),
        " で分かれる。候補辺が使える偶部分グラフ ", math(String.raw`H`),
        "（対角不変・巻き付き文字非自明）は ", math(String.raw`8`),
        " 個で全て使用済みなので、この候補族は拡張できない。配向水準の候補グラフは",
        "次数 ", math(String.raw`8`), " の枢軸配向 ", math(String.raw`2`),
        " 個と次数 ", math(String.raw`2`), " の周辺配向 ", math(String.raw`8`),
        " 個の二重星形で、Hall 集合 ", math(String.raw`S`),
        " は周辺配向の正側全員、", math(String.raw`N(S)`),
        " は枢軸配向の負側全員と一致する。一方、位相ベクトルは二値 ",
        math(String.raw`\{v_0,-v_0\}`), "（", math(String.raw`v_0=(1,-1,-1,1)`),
        "、各 ", math(String.raw`40`),
        " 個）に退化しており、正側は全員 ", math(String.raw`v_0`),
        "、負側は全員 ", math(String.raw`-v_0`),
        " を持つ。従って正側と負側の任意の全単射が四位相を反転する対を与え、",
        "固定点上ではどの全単射も対角平行移動と自明に可換である。整列順の全単射 ",
        math(String.raw`40`),
        " 対を構成し全対の位相反転を検証した。次はこの直接対を非固定軌道の",
        "運搬マッチングと合成し、一辺三の全辺鍵ファイバー全体に対角共変な",
        "符号反転完全マッチングが存在するかを判定する。",
      ]),
      paragraph([
        "一辺三の全辺鍵ファイバー全体には、対角共変な位相反転完全マッチングが存在する",
        "（sagemath/check/translation-diagonal-full-key-covariant-matching）。固定置換 ",
        math(String.raw`80`), " 個には前段の直接対 ", math(String.raw`40`),
        " 対を使う。残る置換は大きさ ", math(String.raw`3`),
        " の自由軌道 ", math(String.raw`25{,}232`),
        " 個に分かれ、位相ベクトル ", math(String.raw`v_0=(1,-1,-1,1)`),
        " と ", math(String.raw`-v_0`), " を持つ軌道が各 ",
        math(String.raw`12{,}616`),
        " 個ある。反対位相の軌道を整列順に対にして代表上の対を平行移動で運ぶと、",
        "固定点の対と合わせて全 ", math(String.raw`75{,}776`),
        " 置換を ", math(String.raw`37{,}888`),
        " 対へ分けられる。全対の位相反転、一回被覆、対角共変性、四位相和の零を",
        "等号 assert で検証した。これは頂点組み替え候補だけに限定しない相殺である。",
        "次は同じ固定点と自由軌道の分解を一般の奇数辺長へ持ち上げられるかを判定する。",
      ]),
      paragraph([
        "全辺鍵の位相ベクトルは符号公式で書ける",
        "（sagemath/check/translation-diagonal-full-key-phase-sign-formula）。",
        "置換 ", math(String.raw`\varphi`), " の位相寄与は、巡回ごとの符号の積 ",
        math(String.raw`(-1)^{c(\varphi)}`), "（", math(String.raw`c`),
        " は巡回数）、回転積の積 ", math(String.raw`(-1)^{T(\varphi)}`),
        "（非後退な閉歩道の四半回転の和は ", math(String.raw`4`),
        " の倍数なので各回転積は ", math(String.raw`\pm1`), "。", math(String.raw`T`),
        " は総回転数）、ねじれ ", math(String.raw`(a,b)`),
        " の縫い目寄与（動く辺集合が全基底辺を各一度ずつ使うので合計 ",
        math(String.raw`(L,L)`), " 本、成分ごとに ",
        math(String.raw`(-1)^{aL+bL}`), "）の三つの積に分解される。従って ",
        math(String.raw`\varepsilon(\varphi)=(-1)^{c(\varphi)+T(\varphi)}`),
        " として、位相ベクトルは奇数辺長で ",
        math(String.raw`\varepsilon(\varphi)\cdot(1,-1,-1,1)`),
        "、偶数辺長で ", math(String.raw`\varepsilon(\varphi)\cdot(1,1,1,1)`),
        " に等しい。一辺三の二値性は偶然ではなく全ての奇数辺長で成り立つ。",
        "一辺二・三の全ファイバーと一辺三・五・七の対角固定置換で公式との一致を",
        "等号 assert で固定した。", math(String.raw`\varepsilon`),
        " の分布は一辺三の全ファイバーで各 ", math(String.raw`37{,}888`),
        "、固定置換の層で一辺三・五・七が各 ", math(String.raw`40,\ 544,\ 8{,}320`),
        " と均衡した（一辺二の全ファイバーは ", math(String.raw`160`), " 対 ",
        math(String.raw`128`),
        " で不均衡だが、偶数辺長は文字が自明なので均衡は要らない）。",
        "従って対角共変な位相反転完全マッチングの一般の奇数辺長への持ち上げは、",
        math(String.raw`\varepsilon`),
        " の個数が軌道サイズの各層で均衡すること、とくにファイバー全体で ",
        math(String.raw`\sum_\varphi\varepsilon(\varphi)=0`),
        " となることへ帰着した。次はこの数え上げの均衡を一般の奇数辺長で示す",
        "構造（符号を反転する明示的な対合など）を探す。",
      ]),
      paragraph([
        "奇数辺長の全辺鍵ファイバーでは、局所対応の交換により ",
        math(String.raw`\varepsilon`), " の総和が零になる",
        "（sagemath/check/translation-full-key-local-pairing-involution）。",
        "氷型配向の頂点で入辺二本が反対方向なら直線型、そうでなければ曲がり型と呼ぶ。",
        "全頂点が直線型なら各頂点は水平二辺が入る型または垂直二辺が入る型であり、",
        "隣接頂点ごとに型が反転する。しかし奇数周期ではこの交互配置は閉じないので、",
        "曲がり型頂点が少なくとも一つある。辞書式最小の曲がり型頂点で入辺二本から",
        "出辺二本への対応を交換すると、配向と選択頂点を保つ不動点のない対合になる。",
        "二像の交換は置換の巡回数の偶奇を反転し、曲がり型の四つの局所方向配置では",
        "交換前後の四半回転和が等しいので総回転数は変わらない。従って ",
        math(String.raw`\varepsilon(\varphi)=(-1)^{c(\varphi)+T(\varphi)}`),
        " は反転し、", math(String.raw`\sum_\varphi\varepsilon(\varphi)=0`),
        " を得る。局所六配置と一辺三の全 ", math(String.raw`75{,}776`),
        " 置換で対合性・ファイバー保存・符号反転を等号 assert で固定した。",
        "この辞書式選択は対角平行移動と可換とは限らないため、次は安定化群の各軌道で",
        "曲がり型頂点を一括交換する形へ持ち上げ、軌道サイズの各層の均衡を示す。",
      ]),
      paragraph([
        "部分群固定集合の一括交換対合により、", math(String.raw`\varepsilon`),
        " の均衡は安定化群位数の各層へ持ち上がる",
        "（sagemath/check/translation-full-key-stabilizer-orbit-involution）。",
        "奇数辺長 ", math(String.raw`L`), " の約数 ", math(String.raw`d`),
        " ごとに位数 ", math(String.raw`d`), " の部分群 ", math(String.raw`H_d`),
        " を固定し、", math(String.raw`H_d`), "-固定集合 ", math(String.raw`F_d`),
        " の上で辞書式最小の曲がり型頂点の ", math(String.raw`H_d`),
        "-軌道（大きさちょうど ", math(String.raw`d`),
        "。対角平行移動は頂点に自由に作用する）を一括交換すると、交換集合が ",
        math(String.raw`H_d`), "-不変なので ", math(String.raw`F_d`),
        " で閉じ、不動点のない対合になる。互換 ", math(String.raw`d`),
        " 個の合成で巡回数の偶奇が ", math(String.raw`d`), " 回反転し、",
        math(String.raw`d`), " が奇数なので ", math(String.raw`\varepsilon`),
        " は反転する。従って各 ", math(String.raw`d\mid L`), " で ",
        math(String.raw`\sum_{\varphi\in F_d}\varepsilon(\varphi)=0`),
        " となり、正確な安定化群位数の層 ",
        math(String.raw`E_d=F_d\setminus\bigcup_{d<d'\mid L}F_{d'}`),
        " でも約数束の Möbius 反転で均衡する。", math(String.raw`\varepsilon`),
        " は平行移動不変なので各軌道サイズの層で正負の軌道が同数になり、正確な",
        "安定化群が等しい反対符号の代表を対にして ",
        math(String.raw`g\cdot r\mapsto g\cdot r'`),
        " と運べば、対角共変な符号反転完全マッチングが一般の奇数辺長で得られる。",
        "一方、置換ごとに自分の安定化群の軌道を交換する操作は対合にならない",
        "（一辺三では固定置換の単頂点交換像 ", math(String.raw`80`),
        " 個で安定化群が保存されない）。部分群を先に固定することが構成の要である。",
        "一辺三の ", math(String.raw`F_3`), "（", math(String.raw`80`),
        " 置換）と一辺五の ", math(String.raw`F_5`), "（", math(String.raw`1{,}088`),
        " 置換）の対合性、一辺三の正確な層の均衡（位数 ", math(String.raw`1`),
        " で各 ", math(String.raw`37{,}848`), "、位数 ", math(String.raw`3`),
        " で各 ", math(String.raw`40`), "）、運んだ ", math(String.raw`37{,}888`),
        " 対の一回被覆・対角共変性・符号反転を等号 assert で固定した。",
        "次はこの共変マッチングを ", math(String.raw`\mathcal K=\mathcal U`),
        " と平方恒等式の合成へつなぐ。",
      ]),
      paragraph([
        "奇数辺長の全辺鍵では、置換側と選択側の寄与がともに零になり、平方恒等式の",
        "同じ次数の項で一致する",
        "（sagemath/check/translation-full-key-square-identity-composition）。",
        "全辺鍵 ", math(String.raw`(D,E)=(\varnothing,E_L)`), " では、前段の対角共変な",
        "符号反転完全マッチングにより四つのスピン構造の位相寄与が対ごとに相殺するので ",
        math(String.raw`\mathcal K^{a,b}_L(\varnothing,E_L)=0`), " である。選択側では奇数辺長ゆえに ",
        math(String.raw`E_L`), " の巻き付き偶奇が ", math(String.raw`(1,1)`), " であり、",
        "水平一周閉路 ", math(String.raw`H_0\subseteq E_L`), " の巻き付き偶奇は ",
        math(String.raw`(1,0)`), " なので ",
        math(String.raw`\chi_{E_L}(H_0)=(-1)^{1\cdot0+1\cdot1}=-1`), " となる。",
        "退避した「選択和は空性と巻き付き文字によって評価できる」により ",
        math(String.raw`\mathcal U^{a,b}_L(\varnothing,E_L)=0`), " であり、従ってこの添字では ",
        math(String.raw`\mathcal K=\mathcal U=0`), " が成り立つ。",
        "参照用ノート「不採用経路: 行列式の位相和の層別」", " と ",
        "参照用ノート「不採用経路: 符号付き偶部分グラフ多項式の平方の層別」の式で、この添字は同じ次数 ",
        math(String.raw`2\lvert D\rvert+\lvert E\rvert=2L^2`), " の項を与え、係数は両側とも零になる。",
        "これは平方恒等式の全辺鍵だけを閉じるものであり、ほかの添字の同定はまだ示していない。",
        "一辺三では全 ", math(String.raw`75{,}776`), " 置換の ", math(String.raw`37{,}888`),
        " 対と全 ", math(String.raw`1{,}024`), " 選択を定義から検査し、四位相の両係数が零、",
        "次数が ", math(String.raw`18`), " で一致することを等号 assert で固定した。",
        "次は全辺鍵以外の平行移動軌道について、置換マッチングと選択文字の零和を同じ添字で対応づける。",
      ]),
      paragraph([
        "非自明な選択文字を持つ鍵は、全辺鍵を除き全て対角部分群の自由軌道に入る",
        "（sagemath/check/translation-nonfull-key-orbit-freeness）。",
        "鍵 ", math(String.raw`(D,E)`), " の選択文字の非自明性は ", math(String.raw`E`),
        " だけで決まる。一辺三の偶部分グラフ（巡回空間の ",
        math(String.raw`2^{10}=1{,}024`), " 個）のうち非自明な文字を持つものは ",
        math(String.raw`346`), " 個で、非自明性は対角平行移動 ", math(String.raw`(1,1)`),
        " と可換（軌道上で一定）である。対角固定の非自明文字の偶部分グラフは全辺集合 ",
        math(String.raw`E_L`), " ただ一つなので、全辺鍵 ",
        math(String.raw`(\varnothing,E_L)`),
        " 以外の非自明文字鍵は全て大きさちょうど ", math(String.raw`3`),
        " の自由な対角軌道に入る。鍵の総数は ",
        math(String.raw`\sum_E 2^{18-\lvert E\rvert}=148{,}033`),
        "、固定鍵は全辺鍵の ", math(String.raw`1`), " 個、自由軌道は ",
        math(String.raw`49{,}344`), " 個である。従って全辺鍵以外の非自明文字鍵では ",
        math(String.raw`\mathcal U^{a,b}_L(D,E)=0`),
        " が文字評価から軌道ごとに一括で従い（",
        "退避した「選択和は空性と巻き付き文字によって評価できる」。文字は軌道上で一定）、",
        math(String.raw`\mathcal K^{a,b}_L(D,E)=0`),
        " は軌道代表一つでの符号反転完全マッチングを自由作用で運べば軌道全体へ広がる",
        "（位相寄与は平行移動共役で不変。一辺二の全鍵と一辺三の全辺鍵で等号 assert 済み）。",
        "素数の奇数辺長では全ての非零対角平行移動が同じ部分群を生成するので、",
        "固定鍵の分類は既存の一辺八までの検査と合わせて一辺五・七も覆う。",
        "最初の未検査は一辺九（真部分群 ", math(String.raw`(3,3)`),
        " の固定集合）である。残る課題は自由軌道の代表での相殺の構成である。",
      ]),
      paragraph([
        "自由軌道の代表鍵での相殺は、交差する水平・垂直の非可縮一周路を単純通過辺集合とする場合には、",
        "一意な局所交換で構成できる",
        "（sagemath/check/translation-crossing-cycles-local-involution）。一辺三で単純通過辺集合 ",
        math(String.raw`E`), " を第 ", math(String.raw`0`), " 行の水平一周路と第 ",
        math(String.raw`0`), " 列の垂直一周路の和とし、反転対辺集合 ", math(String.raw`D`),
        " を補集合の全部分集合に走らせた。実在する全 ", math(String.raw`1{,}442`),
        " 鍵・全 ", math(String.raw`5{,}768`), " 動辺配向のそれぞれに、二本の入方向と",
        "二本の出方向が同じ曲がり二方向になる頂点がちょうど一つある。この頂点の二つの局所全単射を",
        "交換すると、回転位相とねじれ符号を保ち、置換符号だけが反転する。従って全 ",
        math(String.raw`10{,}570{,}752`), " 置換は ", math(String.raw`5{,}285{,}376`),
        " 対へ分かれる。次は任意の非自明文字の偶部分グラフについて、この局所方向型の頂点が",
        "存在する条件を決めるか、存在しない場合の別の局所対合を構成する。",
      ]),
      paragraph([
        "一辺三では、任意の非自明文字の偶部分グラフの全ての均衡配向に曲がり型の次数 ",
        math(String.raw`4`), " 頂点が存在し、局所交換の対合が全ての非自明文字鍵で閉じる",
        "（sagemath/check/translation-nontrivial-key-curved-vertex-involution）。",
        "二本の像の交換で回転数を変えずに完全対合できる局所方向型は、二本の入方向と",
        "二本の出方向が同じ曲がり二方向である四型に限る。反転対辺は同じ頂点へ入方向 ",
        math(String.raw`d`), " と出方向 ", math(String.raw`d+2`),
        " を同時に与えるが、曲がり二方向の対 ", math(String.raw`\{c,c+1\}`),
        " はこの二方向を同時に含めないので、曲がり型頂点は ", math(String.raw`E`),
        " の次数 ", math(String.raw`4`), " 頂点の曲がり配向に限り、",
        math(String.raw`D`), " に依存しない。非自明文字の偶部分グラフ全 ",
        math(String.raw`346`), " 個の均衡配向は合計 ", math(String.raw`2{,}956`),
        " 個で、その全てに曲がり型頂点がある。ファイバーの置換の単純通過部分は ",
        math(String.raw`E`), " の均衡配向を誘導するので、任意の ", math(String.raw`D`),
        " についてファイバーの全置換が曲がり型頂点を持ち、辞書式最小の曲がり型頂点での",
        "局所交換は動辺集合と総回転数を保ち巡回数の偶奇だけを反転する不動点のない対合になる（",
        math(String.raw`D=\varnothing`), " の全ファイバー ", math(String.raw`115{,}688`),
        " 置換と、閉路状の反転対を付けた ", math(String.raw`696`),
        " 置換の全展開で検証した）。従って一辺三では全ての非自明文字鍵で四つのねじれの ",
        math(String.raw`\mathcal K^{a,b}_3(D,E)=0`),
        " が直接従い、軌道代表からの運搬は不要になった。文字評価による ",
        math(String.raw`\mathcal U^{a,b}_3(D,E)=0`),
        "（退避した「選択和は空性と巻き付き文字によって評価できる」）と合わせ、一辺三の非自明文字鍵は平方恒等式の両側で消える。",
        "次は一般の辺長で、非自明文字の偶部分グラフの全ての均衡配向に曲がり型頂点が",
        "存在すること（曲がり型にならない次数 ", math(String.raw`4`),
        " 配置は水平二辺が入り垂直二辺が出る交差二型に限るので、その排除）を証明する。",
      ]),
      paragraph([
        "一般の辺長でも、非自明な選択文字は全ての均衡配向に曲がり型頂点を強制する",
        "（sagemath/check/translation-nontrivial-character-forces-curved-vertex）。",
        "曲がり型頂点が無いと仮定し、任意の偶部分グラフ ", math(String.raw`H\subseteq E`),
        " とその補集合 ", math(String.raw`K:=E\setminus H`), " を取る。",
        math(String.raw`H`), " と ", math(String.raw`K`),
        " が横断する頂点では、一方が水平二辺、他方が垂直二辺を取る。曲がり型が無いので",
        "局所配向は水平二辺が入り垂直二辺が出る型またはその逆であり、",
        math(String.raw`H`), " の入次数と出次数の差は横断頂点だけで ",
        math(String.raw`+2`), " または ", math(String.raw`-2`), "、ほかでは零になる。",
        "有限有向辺集合では入次数と出次数の総和が等しいため、二種の横断頂点は同数であり、",
        "横断頂点数は偶数である。一方、その偶奇はトーラスの交差形式 ",
        math(String.raw`\varepsilon_{\mathrm h}(H)\varepsilon_{\mathrm v}(K)+\varepsilon_{\mathrm v}(H)\varepsilon_{\mathrm h}(K)`),
        " に等しい。", math(String.raw`E=H\mathbin\triangle K`),
        " と交差形式の交代性により、これは選択文字の指数 ",
        math(String.raw`\varepsilon_{\mathrm h}(E)\varepsilon_{\mathrm v}(H)+\varepsilon_{\mathrm v}(E)\varepsilon_{\mathrm h}(H)`),
        " に等しい。従って全ての ", math(String.raw`H\subseteq E`),
        " で文字は ", math(String.raw`1`), " となって自明である。対偶により、非自明文字を持つ ",
        math(String.raw`E`), " の全ての均衡配向には曲がり型頂点が存在する。",
        "一辺三の互いに素な偶部分グラフ対 ", math(String.raw`8{,}589`),
        " 組で交差偶奇の式を、交差型頂点の局所偶部分集合 ", math(String.raw`16`),
        " 件で入出差の分類を等号 assert した。次はこの存在定理と局所交換を合成し、",
        "一般の辺長の全ての非自明文字鍵で ",
        math(String.raw`\mathcal K^{a,b}_L(D,E)=\mathcal U^{a,b}_L(D,E)=0`),
        " を閉じる。",
      ]),
      paragraph([
        "存在定理と局所交換の合成により、一般の辺長 ", math(String.raw`L`),
        " の全ての非自明文字鍵 ", math(String.raw`(D,E)`), " で四つのねじれの ",
        math(String.raw`\mathcal K^{a,b}_L(D,E)=\mathcal U^{a,b}_L(D,E)=0`),
        " が閉じる（sagemath/check/translation-nontrivial-key-general-composition）。",
        "選択側は文字評価そのものである（",
        "退避した「選択和は空性と巻き付き文字によって評価できる」。非自明文字の選択和は辺長によらず零）。置換側は五段の合成である。",
        "ファイバーの各置換は各頂点での非後退局所全単射の積であり、反転対辺は各端点へ",
        "入と出を一本ずつ与えるので、単純通過部分は ", math(String.raw`E`),
        " の均衡配向を誘導する（辺長に依存しない）。非自明文字の ", math(String.raw`E`),
        " の全ての均衡配向には曲がり型の次数 ", math(String.raw`4`),
        " 頂点が存在する（前段の一般証明）。曲がり型頂点は ", math(String.raw`E`),
        " の次数 ", math(String.raw`4`), " 頂点の曲がり配向に限り ",
        math(String.raw`D`), " に依存しない（記号的・局所的）。曲がり型頂点の",
        "非後退局所全単射はちょうど ", math(String.raw`2`),
        " つで、交換は両位置を入れ替える互換であり四半回転和を保つ（記号的・局所的）。",
        "従って辞書式最小の曲がり型頂点での交換は、動辺集合（ゆえに曲がり型頂点集合と",
        "辞書式最小の選択、ねじれ符号の積）と総回転数を保ち、巡回数の偶奇だけを反転する",
        "不動点のない対合になり、位相ベクトルが反転してファイバーの位相和は四つのねじれ",
        "全てで零になる。局所的事実は辺長に依存せず、存在定理は一般証明済みなので、",
        "合成は全ての辺長で成立する。検算では一辺四の偶部分グラフ ",
        math(String.raw`2^{17}=131{,}072`), " 個の文字を全数調査して非自明 ",
        math(String.raw`50{,}320`), " 個を確定し、辺数 ", math(String.raw`8`),
        " 以下の非自明文字が交差一周路対 ", math(String.raw`16`),
        " 個に限ることを確かめ、その全ての ", math(String.raw`D=\varnothing`),
        " ファイバー（", math(String.raw`128`),
        " 置換）と閉路状反転対のファイバー（", math(String.raw`696`),
        " 置換）、一辺五の交差一周路対（", math(String.raw`8`), " 置換と ",
        math(String.raw`696`),
        " 置換）を全展開して、対ごとの位相ベクトル反転・位相和の零・選択和の零を",
        "等号 assert した。これで平方恒等式の層別項のうち非自明文字の添字は一般の",
        "辺長で両側とも零になり、残るのは自明文字の添字の同定である。",
      ]),
      paragraph([
        "自明文字で選択集合が非空な添字では、選択和の絶対値をさらに有限グラフの",
        "巡回階数まで具体化できる。", math(String.raw`E`), " の非孤立頂点集合を ",
        math(String.raw`V(E)`), "、非空連結成分数を ", math(String.raw`c(E)`),
        " とすると、", math(String.raw`E`), " に含まれる偶部分グラフは ",
        math(String.raw`\mathbb F_2`), " 巡回空間なので",
      ]),
      displayMath(String.raw`\left|\mathcal U^{a,b}_L(D,E)\right|
=2^{\lvert E\rvert-\lvert V(E)\rvert+c(E)}`),
      paragraph([
        "となる。一般のファイバー等式で同定すべき置換側の位相和も、同じ符号と",
        "絶対値を持つ必要がある。一辺二では選択集合が非空で文字が自明な ",
        math(String.raw`369`), " ファイバー、四ねじれを含む ",
        math(String.raw`1{,}476`), " 件についてこの値を直接検査した",
        "（sagemath/check/trivial-character-fiber-magnitude）。巡回階数 ",
        math(String.raw`0,1,2,5`),
        " のファイバーはそれぞれ ", math(String.raw`32,320,16,1`),
        " 個で、絶対値は ", math(String.raw`1,2,4,32`),
        " だった。これは一般証明ではなく、次に置換側で構成すべき符号付き数え上げの",
        "値を固定する有限観察である。",
      ]),
      paragraph([
        "置換側の類別の候補として、ファイバーの各置換の単純通過部分が誘導する ",
        math(String.raw`E`), " の均衡配向を、ファイバーの辞書式最小置換の配向と",
        "比較する写像を検査した。二つの均衡配向の不一致辺集合は各頂点で偶数次数",
        "なので、常に ", math(String.raw`E`), " の ", math(String.raw`\mathbb F_2`),
        " 巡回空間の元である（一辺二の全 ", math(String.raw`18{,}880`),
        " 置換で検査）。巡回階数 ", math(String.raw`2`), " 以下の ",
        math(String.raw`368`), " ファイバーでは類が巡回空間の全 ",
        math(String.raw`2^{\lvert E\rvert-\lvert V(E)\rvert+c(E)}`),
        " 元をちょうど尽くし、四ねじれそれぞれで各類の位相和が共通値 ",
        math(String.raw`\mathcal K^{a,b}_L(D,E)/2^{\text{階数}}\in\{+1,-1\}`),
        " に等しい。しかし ", math(String.raw`E`), " が全 ", math(String.raw`8`),
        " 辺の階数 ", math(String.raw`5`), " のファイバーだけは、類が誘導された",
        "均衡配向 ", math(String.raw`18`), " 個に対応して巡回空間 ",
        math(String.raw`32`), " 元を尽くさず、位相和が零の類 ",
        math(String.raw`16`), " 個と ",
        math(String.raw`\mathcal K^{a,b}_L(D,E)/2`), " の類 ", math(String.raw`2`),
        " 個に分かれる（sagemath/check/trivial-character-fiber-orientation-classes）。",
        "従って一般の数え上げは、巡回空間そのものではなく誘導された均衡配向の類を",
        "単位に組む必要がある。これも有限観察であり、次は均衡配向の類ごとの位相和を",
        "配向の局所データ（曲がり・直進の頂点型）で書く一般式を構成する。",
      ]),
      paragraph([
        "均衡配向を固定した類の位相和は、頂点ごとの局所遷移行列式の積へ分解できる。",
        "動辺を固定順序から終点・始点ごとの順序へ並べ替える符号を ",
        math(String.raw`\eta(D,E,o)\in\{+1,-1\}`), "、頂点 ", math(String.raw`v`),
        " へ入る動辺と出る動辺の間の局所遷移行列を ",
        math(String.raw`R_v^{a,b}(D,E,o)`), " とすると、配向 ", math(String.raw`o`),
        " の類の位相和は",
      ]),
      displayMath(String.raw`(-1)^{\lvert 2D\sqcup E\rvert}\eta(D,E,o)
\prod_v\det R_v^{a,b}(D,E,o)`),
      paragraph([
        "である。巡回ごとの負号の積を置換符号へ直し、遷移行列を頂点ごとの対角",
        "ブロックへ並べ替えた式である。一辺二の自明文字・選択非空ファイバーの",
        "均衡配向類 ", math(String.raw`754`), " 件と四ねじれについて、類の直接和と",
        "局所行列式積の一致を検査した。さらに単純通過辺が次数 ", math(String.raw`4`),
        " となる頂点では、入方向が隣り合う曲がり型の局所行列式は零、入方向が",
        "向かい合う直進型の絶対値は ", math(String.raw`2`), " になる。従って曲がり型を",
        "持つ類は零和となり、持たない類の絶対値は ",
        math(String.raw`2^{s(o)}`), "（", math(String.raw`s(o)`),
        " は直進型の次数 ", math(String.raw`4`), " 頂点数）になる。局所型数",
        math(String.raw`(曲がり,直進)=(0,0),(0,4),(4,0)`), " の分布はそれぞれ ",
        math(String.raw`736,2,16`), " 類であり、全辺ファイバーの零和 ",
        math(String.raw`16`), " 類と半値 ", math(String.raw`2`),
        " 類を局所型だけで説明する",
        "（sagemath/check/trivial-character-orientation-local-factor）。次はこの局所",
        "行列式の型分類を一般の辺長へ持ち上げ、自明文字の類和を選択和へ同定する。",
      ]),
      paragraph([
        "局所行列式の型分類は辺長に依存しない。局所遷移行列の成分は入る動辺と",
        "出る動辺の方向差（四半回転数の ", math(String.raw`\zeta_8`), " 冪）だけで",
        "決まり、継ぎ目のねじれ符号は列全体への ", math(String.raw`\pm1`),
        " 倍として掛かって行列式を ", math(String.raw`\pm1`),
        " 倍にしかしないからである。一つの頂点の四つの枠に「無し・二重辺・",
        "単純入・単純出」を割り当てた釣り合い非空局所配置は全部で ",
        math(String.raw`69`), " 件あり、行列式は次のとおり分類される。",
        "曲がり型（四枠単純・入方向が隣接。", math(String.raw`4`), " 件）は零。",
        "直進型（四枠単純・入方向が対向。", math(String.raw`2`), " 件）は ",
        math(String.raw`\pm2\zeta_8^2`), "。単純辺が無く二重辺が奇数本の配置（",
        math(String.raw`8`), " 件）も零だが、これはその頂点で単純次数が零のため、",
        "選択集合が非空な鍵では二重次数の偶数性に反して実現しない。残りの ",
        math(String.raw`55`), " 件は全て ", math(String.raw`\pm\zeta_8^t`),
        "（絶対値 ", math(String.raw`1`), "）である。従って任意の辺長の",
        "選択非空・自明文字の鍵の均衡配向類について、位相和が零になるのは",
        "曲がり型の次数 ", math(String.raw`4`), " 頂点を持つ類にちょうど限られ、",
        "持たない類の位相和の絶対値は ", math(String.raw`2^{s(o)}`),
        " である（sagemath/check/orientation-local-determinant-type-classification）。",
        "次は曲がり型を持たない均衡配向の数え上げと符号を選択和の ",
        math(String.raw`\pm2^{|E|-|V(E)|+c(E)}`), " へ同定する。",
      ]),
      paragraph([
        "一辺二では、この同定に必要な重み付き数と符号を全ファイバーで固定した。",
        "曲がり型頂点を持たない均衡配向 ", math(String.raw`o`), " に、局所行列式の",
        "絶対値 ", math(String.raw`2^{s(o)}`), " を重みとして付けると、",
      ]),
      displayMath(String.raw`\sum_{o:\,\text{曲がり型なし}}2^{s(o)}
=2^{\lvert E\rvert-\lvert V(E)\rvert+c(E)}
=\lvert\mathcal C_L(D,E)\rvert`),
      paragraph([
        "となった。さらに四つのねじれそれぞれで、曲がり型を持たない全配向類の",
        "位相和は同符号で、その符号は選択和 ",
        math(String.raw`\mathcal U_L^{a,b}(D,E)`), " の符号と一致した。従って零和の",
        "曲がり型類を除いた総和は選択和そのものになる",
        "（sagemath/check/trivial-character-curved-free-orientation-weight）。",
        "これは一辺二の有限観察であり、一般の辺長での重み付き全単射と符号の同定は",
        "まだ証明していない。次は重み ", math(String.raw`2^{s(o)}`),
        " を局所選択として展開し、選択集合との全単射を構成する。",
      ]),
      paragraph([
        "局所選択展開の最初の候補として、トレイル台写像を検査し、全単射に",
        "届かない反例を固定した。曲がり型なし配向 ", math(String.raw`o`),
        " と直進型頂点の部分集合 ", math(String.raw`S`), " の対に対し、",
        math(String.raw`E`), " の各辺を ", math(String.raw`o`),
        " の向きに向け、次数 ", math(String.raw`2`),
        " の頂点では一意の出辺へ、直進型頂点では ", math(String.raw`S`),
        " に属せば左折・属さなければ右折の出辺へつなぐと ", math(String.raw`E`),
        " は閉トレイルへ分割される。各トレイルの台は各頂点で偶数次数である。",
        "辞書式最小の辺を向き ", math(String.raw`0`),
        " で通るトレイルの台の合併を ", math(String.raw`C(o,S)`),
        " とすると、これは常に巡回空間の元であり、直進型頂点を持たない階数 ",
        math(String.raw`2`), " 以下の全 ", math(String.raw`368`),
        " ファイバーでは巡回空間への全単射になる（", math(String.raw`E`),
        " はサイクルの直和で、トレイルは成分、", math(String.raw`C`),
        " は成分の向きの符号化）。しかし全辺・階数 ", math(String.raw`5`),
        " のファイバーでは、", math(String.raw`S`), " の元数が奇数だと ",
        math(String.raw`E`), " 全体が ", math(String.raw`1`),
        " 本のトレイルになり、", math(String.raw`C`), " が空集合または ",
        math(String.raw`E`), " へ潰れて（", math(String.raw`8`), " 対 ",
        math(String.raw`1`), " の衝突が ", math(String.raw`2`),
        " つ）、像は ", math(String.raw`18`), " 個で ", math(String.raw`32`),
        " に届かない",
        "（sagemath/check/curved-free-selection-trail-map-counterexample）。",
        "トレイルの台の合併は左右選択の奇偶を保存しないので、一般の構成は",
        "選択の情報を辺集合へ落とす前に保つ別の対応（たとえば配向差と選択ビットを",
        "別々に符号化する対応）を要する。次はその対応を構成する。",
      ]),
      paragraph([
        "一辺二では、配向と局所選択を別々のビットとして保つことで、全 ",
        math(String.raw`369`), " ファイバーを覆う全単射を構成できた。直進型頂点を",
        "持たない ", math(String.raw`368`), " ファイバーでは前のトレイル台写像を使う。",
        "唯一の全辺ファイバーでは、二つの曲がり型なし均衡配向の辞書式順位を ",
        math(String.raw`1`), " ビット、四つの直進型頂点の局所選択を ",
        math(String.raw`4`), " ビットとして保ち、辞書式に定めた巡回空間の ",
        math(String.raw`5`), " 元の基底の係数へ別々に渡す。選択集合の辞書式最小元との",
        "対称差を取ると、合計 ", math(String.raw`768`), " 対が各ファイバーの選択集合を",
        "ちょうど一度ずつ尽くした",
        "（sagemath/check/curved-free-selection-separated-bit-bijection）。",
        "ただし全辺ファイバーの座標化は有限列挙の辞書式順序に依存する。次は一般の",
        "辺長で、配向差と局所選択ビットから巡回空間の基底係数を列挙に頼らず取り出す",
        "規則を構成する。",
      ]),
      paragraph([
        "配向側の座標は、列挙に頼らず成分ごとに取れる。一辺二・一辺三のトーラスの",
        "全偶部分グラフ（", math(String.raw`32`), " 個と ", math(String.raw`1{,}024`),
        " 個）で、各連結成分の曲がり型なし均衡配向は ", math(String.raw`0`),
        " 個か ", math(String.raw`2`),
        " 個であり、", math(String.raw`2`),
        " 個のときは互いの全反転である。従って ", math(String.raw`E`),
        " 全体の曲がり型なし均衡配向は ", math(String.raw`0`), " 個か ",
        math(String.raw`2^{c(E)}`),
        " 個で、二つの配向の不一致辺集合は常に成分の辺集合の合併になる。",
        "また次数勘定の等式 ", math(String.raw`|E|-|V(E)|=n_4(E)`),
        "（", math(String.raw`n_4`), " は次数 ", math(String.raw`4`),
        " の頂点数）から、巡回空間の階数 ", math(String.raw`|E|-|V(E)|+c(E)`),
        " は ", math(String.raw`c(E)+n_4(E)`),
        " に分解し、成分の指示元 ", math(String.raw`c(E)`),
        " 本は巡回空間の一次独立な元である。一辺三で曲がり型なし配向を持たない",
        "非空偶部分グラフは ", math(String.raw`346`),
        " 個で、非自明文字の偶部分グラフの個数 ", math(String.raw`346`),
        " に一致する（非自明文字が曲がり型頂点を強制する定理の逆向きは、",
        "一辺二・一辺三の全数では同値）",
        "（sagemath/check/curved-free-orientation-component-structure）。",
        "残るのは直進型頂点の局所選択ビットから、巡回空間の残り ",
        math(String.raw`n_4`), " 次元の係数を列挙に頼らず取り出す規則である。",
      ]),
      paragraph([
        "残りの座標も、巡回空間の全元を列挙せずに取れる。まず各連結成分の辺指示元を",
        "先頭に置く。辺の固定順序に従う Kruskal 森を作り、各非森辺が定める基本閉路を",
        "順に走査して、先行する元との階数を増やすものだけを加える。基本閉路は巡回空間の",
        "基底なので、これは成分指示元を保った決定的な基底拡張になる。巡回階数が ",
        math(String.raw`c(E)+n_4(E)`), " であることから、追加される基底元はちょうど ",
        math(String.raw`n_4(E)`), " 本である。そこで次数 ", math(String.raw`4`),
        " 頂点を固定順序に並べ、各頂点の局所選択ビットを追加基底元の係数へ順に渡す。",
        "成分反転ビットを先頭の ", math(String.raw`c(E)`), " 係数へ渡す規則と合わせて、",
        "全 ", math(String.raw`c(E)+n_4(E)`), " ビットが巡回空間の係数列を一度ずつ尽くす",
        "（sagemath/check/curved-free-selection-spanning-forest-coordinates）。一辺二では ",
        math(String.raw`23`), " グラフ・", math(String.raw`80`), " 係数列、一辺三では ",
        math(String.raw`677`), " グラフ・", math(String.raw`3{,}136`),
        " 係数列で検査した。基底拡張そのものは一般の有限偶グラフに通用する。残るのは、",
        "各成分の曲がり型なし配向が一般の辺長でも全反転対になることと、この全単射で",
        "位相和の符号が選択和の符号に一致することの証明である。",
      ]),
      paragraph([
        "前者は一般の辺長で証明できる。任意の辺長のトーラスの偶部分グラフ ",
        math(String.raw`E`), "（各頂点の次数は ", math(String.raw`2`), " か ",
        math(String.raw`4`), "）の任意の連結成分 ", math(String.raw`K`),
        " について、曲がり型なし均衡配向の集合は、空であるか、ある配向とその全反転の",
        "ちょうど ", math(String.raw`2`),
        " 元集合である。第一の核は局所決定性である。頂点 ", math(String.raw`v`),
        " に接続する ", math(String.raw`K`), " の辺 ", math(String.raw`e`),
        " の向き（", math(String.raw`v`), " へ入るか ", math(String.raw`v`),
        " から出るか）を一つ与えると、", math(String.raw`v`),
        " での局所状態は一意に決まる。次数 ", math(String.raw`2`),
        " なら均衡（入 ", math(String.raw`1`), " 出 ", math(String.raw`1`),
        "）から他辺の向きが決まる。次数 ", math(String.raw`4`),
        " の頂点はトーラスでは水平二辺と垂直二辺を持ち、曲がり型なしの条件は",
        "入辺二本が同軸であることを要求する。", math(String.raw`e`),
        " が入なら入辺は ", math(String.raw`e`), " の軸の二本、", math(String.raw`e`),
        " が出なら、入辺二本の軸が ", math(String.raw`e`), " の軸だとすると ",
        math(String.raw`e`),
        " 自身が入辺になり矛盾するので、入辺は他軸の二本に限る。第二の核は全反転の",
        "保存である。入と出の交換は均衡性を保ち、入辺二本が同軸なら交換後の入辺",
        "（元の出辺）二本も残りの同軸二本なので曲がり型なし性も保ち、辺が一本でも",
        "あれば元の配向と異なる。第三の核は辺連結性による伝播である。",
        math(String.raw`K`), " の任意の二辺は頂点を共有する辺の列で結ばれるので、",
        "固定した最小辺の向き ", math(String.raw`2`),
        " 通りそれぞれから、局所決定性の帰納で全辺の向きが一意に決まる。従って",
        "曲がり型なし均衡配向は高々 ", math(String.raw`2`),
        " 個で、非空なら全反転の対によりちょうど ", math(String.raw`2`),
        " 個であり、二つの配向の不一致辺集合は成分全体になる。系として、",
        math(String.raw`E`), " 全体の曲がり型なし均衡配向は ", math(String.raw`0`),
        " 個か ", math(String.raw`2^{c(E)}`),
        " 個で、成分反転ビットによる座標化は任意の辺長で成立する。局所決定性と",
        "全反転の交換は局所状態の記号的列挙（軸列 ", math(String.raw`4`),
        " 種・スロットと向きの固定 ", math(String.raw`20`),
        " 件）で、伝播は一辺二・一辺三の全偶部分グラフの相異なる成分（",
        math(String.raw`29`), " 個と ", math(String.raw`934`),
        " 個）で総当たり列挙との集合一致として検査した",
        "（sagemath/check/curved-free-orientation-full-reversal-pair）。",
        "残るのは、生成森座標の全単射で位相和の符号が選択和の符号に一致することの",
        "証明である。",
      ]),
      paragraph([
        "生成森座標を生の置換へ直接持ち上げる符号対応は成立しない。一辺二で、",
        "曲がり型なし均衡配向を誘導する各置換から直進型頂点での左折・右折を読み取り、",
        "成分反転ビットと合わせて生成森基底の係数へ移した。対応する選択集合の項と",
        "置換の位相寄与を四つのねじれで比較すると、全 ",
        math(String.raw`74{,}496`), " 件中 ", math(String.raw`35{,}712`),
        " 件で符号が異なった",
        "（sagemath/check/curved-free-selection-spanning-forest-sign）。従って符号の同定は、",
        "局所遷移行列式の展開前の置換ではなく、相殺を済ませた配向類の局所行列式和を",
        "単位に組まなければならない。次は曲がり型なし配向類の局所行列式和の符号を、",
        "自明な選択文字の共通符号へ直接同定する。",
      ]),
      paragraph([
        "配向類の和を単位に組むと符号は一様になる。自明文字で選択集合が非空な鍵 ",
        math(String.raw`(D,E)`),
        " について、曲がり型なし均衡配向を置換の列挙に頼らず局所決定性の伝播で構成し",
        "（各成分の最小辺の向き ", math(String.raw`2`),
        " 通りから全反転対の定理の帰納で全辺へ延ばす）、各配向類の位相和を",
        "分解済みの局所遷移行列式の積の公式で計算した。構成した配向は成分ごとの向き ",
        math(String.raw`2^{c(E)}`),
        " 個を尽くし、一辺二では置換ファイバーが誘導する曲がり型なし配向の集合に",
        "一致する。選択和の各項 ",
        math(String.raw`w(D\cup C)\,w(D\cup(E\setminus C))`),
        " は全て同じ符号を持ち、全ての曲がり型なし配向類の局所行列式和は、",
        "四つのねじれそれぞれで共通符号 ", math(String.raw`\times\,2^{n_4(E)}`),
        " という同一の値になる（成分反転で不変）。一辺二の全 ",
        math(String.raw`369`), " ファイバー鍵（値の検査 ", math(String.raw`2{,}952`),
        " 件）と、一辺三の ", math(String.raw`D=\varnothing`),
        " の自明文字 ", math(String.raw`677`), " 鍵（選択項 ",
        math(String.raw`12{,}544`), " 項、値の検査 ", math(String.raw`6{,}088`),
        " 件）の全数で検査した",
        "（sagemath/check/curved-free-class-sum-selection-sign）。一辺三では、",
        "非空偶部分グラフで曲がり型なし配向が存在することと文字が自明なことの",
        "同値も全数で照合した。一般の辺長では、配向類の局所行列式和が選択項の",
        "共通符号に一致することの証明が残る。次はこの同定を、局所行列式の因子と",
        "継ぎ目符号・並べ替え符号の積として一般の辺長で証明する。",
      ]),
      paragraph([
        "この同定のうち、四つのねじれへの依存は一般の辺長で分離できる。",
        math(String.raw`A:=D\cup C`), "、",
        math(String.raw`B:=D\cup(E\setminus C)`), " と置くと ",
        math(String.raw`A\mathbin\triangle B=E`), " なので、巻き付き偶奇の対称差加法性により、",
      ]),
      displayMath(String.raw`\begin{aligned}
\frac{w^{a,b}_L(A)w^{a,b}_L(B)}{w^{0,0}_L(A)w^{0,0}_L(B)}
&=(-1)^{a(\varepsilon_{L,\mathrm h}(A)+\varepsilon_{L,\mathrm h}(B))
+b(\varepsilon_{L,\mathrm v}(A)+\varepsilon_{L,\mathrm v}(B))}
&&\bigl(\because\ \text{符号重みの定義と }\mathbb Z\text{ の四則}\bigr)\\
&=(-1)^{a\varepsilon_{L,\mathrm h}(E)+b\varepsilon_{L,\mathrm v}(E)}
&&\bigl(\because\ \text{参照用ノート「不採用経路: 巻き付き偶奇の対称差加法性」}\bigr).
\end{aligned}`),
      paragraph([
        "一方、配向類の局所遷移行列では、スピン構造 ", math(String.raw`(a,b)`),
        " の継ぎ目符号は出る動辺の列全体へ掛かる。各局所行列式から列ごとに括り出すと、",
        "全動辺集合 ", math(String.raw`2D\sqcup o(E)`), " にわたる積になる。",
        math(String.raw`D`), " の各辺は二つの向きで現れ、反転しても切断線偶奇は変わらないため、",
        "その寄与は二乗されて ", math(String.raw`1`), " になる。",
        math(String.raw`E`), " の各辺は配向 ", math(String.raw`o`),
        " が選んだ一方向だけで現れ、反転によらない切断線偶奇の和は ",
        math(String.raw`\varepsilon_{L,\mathrm h}(E),\varepsilon_{L,\mathrm v}(E)`), " である。従って",
      ]),
      displayMath(String.raw`\mathcal L^{a,b}_L(D,E,o)
=(-1)^{a\varepsilon_{L,\mathrm h}(E)+b\varepsilon_{L,\mathrm v}(E)}
\mathcal L^{0,0}_L(D,E,o)
\qquad\bigl(\because\ \text{局所行列式の列ごとの継ぎ目符号の括り出し}\bigr)`),
      paragraph([
        "となる。ここで ", math(String.raw`\mathcal L^{a,b}_L(D,E,o)`),
        " は配向類の局所行列式和である。動辺の並べ替え符号と ",
        math(String.raw`(-1)^{\lvert2D\sqcup E\rvert}`),
        " はスピン構造に依らないので比から消える。よって配向類の和と選択項は同じ継ぎ目文字を受け、",
        "符号同定は未ねじれ ", math(String.raw`(a,b)=(0,0)`),
        " の場合だけを証明すれば四つ全てへ移る。有限検算では一辺二の全対象と一辺三の ",
        math(String.raw`D=\varnothing`), " の対象でこの比を照合した",
        "（sagemath/check/curved-free-class-sum-seam-twist-factor）。残る一般証明は、",
        "未ねじれの局所回転因子と動辺の並べ替え符号の積を、選択項の共通符号へ同定する部分である。",
      ]),
      paragraph([
        "同定の標的である選択項の共通符号は、一般の辺長で閉じた式を持つ。",
        math(String.raw`A:=D\cup C`), " と置くと、任意の鍵と任意の選択集合 ",
        math(String.raw`C`), " について、巻き付き偶奇 ",
        math(String.raw`\varepsilon_{L,\mathrm h},\varepsilon_{L,\mathrm v}\in\{0,1\}`),
        " の対称差加法性だけから",
      ]),
      displayMath(String.raw`\begin{aligned}
w^{a,b}_L(A)\,w^{a,b}_L(A\mathbin\triangle E)
&=(-1)^{(1+a)\varepsilon_{L,\mathrm h}(E)+(1+b)\varepsilon_{L,\mathrm v}(E)
+\varepsilon_{L,\mathrm h}(E)\varepsilon_{L,\mathrm v}(E)}
\cdot(-1)^{\langle A,E\rangle}
&&\bigl(\because\ \text{参照用ノート「不採用経路: 巻き付き偶奇の対称差加法性」}
\text{ と }\mathbb F_2\text{ の分配則}\bigr)
\end{aligned}`),
      paragraph([
        "が成り立つ。ここで ",
        math(String.raw`\langle A,E\rangle:=\varepsilon_{L,\mathrm h}(A)\varepsilon_{L,\mathrm v}(E)
+\varepsilon_{L,\mathrm h}(E)\varepsilon_{L,\mathrm v}(A)\in\{0,1\}`),
        " は巻き付きベクトルの交差対である。導出は指数の ", math(String.raw`\mathbb F_2`),
        " 計算一つで済む: 一次の項は ",
        math(String.raw`\varepsilon(A)+\varepsilon(A\mathbin\triangle E)=\varepsilon(E)`),
        " へ落ち、積の項は ",
        math(String.raw`\varepsilon_{\mathrm h}(A)\varepsilon_{\mathrm v}(A)
+(\varepsilon_{\mathrm h}(A)+\varepsilon_{\mathrm h}(E))(\varepsilon_{\mathrm v}(A)+\varepsilon_{\mathrm v}(E))
=\varepsilon_{\mathrm h}(E)\varepsilon_{\mathrm v}(E)+\langle A,E\rangle`),
        " へ落ちる。選択集合を巡回空間の元 ", math(String.raw`z`),
        " だけ動かすと交差対は ", math(String.raw`\langle z,E\rangle`),
        " だけ変わるので、選択文字が自明な鍵ではどの基本閉路とも交差対が零になり、",
        "選択項は ", math(String.raw`C`), " に依らない共通符号",
      ]),
      displayMath(String.raw`(-1)^{(1+a)\varepsilon_{L,\mathrm h}(E)+(1+b)\varepsilon_{L,\mathrm v}(E)
+\varepsilon_{L,\mathrm h}(E)\varepsilon_{L,\mathrm v}(E)}
\cdot(-1)^{\langle D\cup C_0,\,E\rangle}
\qquad(C_0\text{ は任意の一つの選択集合})`),
      paragraph([
        "を持つ。逆に文字が非自明なら ", math(String.raw`\langle z,E\rangle=1`),
        " の基本閉路 ", math(String.raw`z`), " があり、",
        math(String.raw`C\mapsto C\mathbin\triangle z`),
        " が選択項の符号を反転する不動点なしの対合になって選択和が零になる",
        "（文字による消滅のもう一つの導出）。一辺二の選択非空 ",
        math(String.raw`417`), " 鍵の恒等式 ", math(String.raw`4{,}096`),
        " 件と、一辺三の ", math(String.raw`D=\varnothing`),
        " の全偶部分グラフの恒等式 ", math(String.raw`34{,}352`),
        " 件・自明文字 ", math(String.raw`677`), " 鍵の共通符号・非自明文字 ",
        math(String.raw`346`), " 鍵の対合消滅 ", math(String.raw`21{,}808`),
        " 件を全数で検査した（sagemath/check/selection-common-sign-closed-formula）。",
        "残る一般証明は、未ねじれの配向類の局所行列式和 ",
        math(String.raw`\mathcal L^{0,0}_L(D,E,o)`),
        " の符号がこの閉じた式に一致することの証明である。",
      ]),
      paragraph([
        "未ねじれの符号同定は、一つの偶奇恒等式へ還元できる。曲がり型のない均衡配向 ",
        math(String.raw`o`), " に対し、動辺の固定順序から終点別の行順序へ移す置換の",
        "反転数偶奇を ", math(String.raw`r(o)`), "、始点別の列順序へ移す置換の",
        "反転数偶奇を ", math(String.raw`c(o)`), " とする。局所行列式の積を ",
        math(String.raw`2^{n_4(E)}`), " で割った値は ", math(String.raw`1`),
        " または ", math(String.raw`-1`), " なので、それを ",
        math(String.raw`(-1)^{q(o)}`), " と書く。局所行列式への分解式から",
      ]),
      displayMath(String.raw`\mathcal L^{0,0}_L(D,E,o)
=2^{n_4(E)}(-1)^{\lvert2D\sqcup o(E)\rvert+r(o)+c(o)+q(o)}
\qquad\bigl(\because\ \text{参照用ノート「不採用経路: 行列式の位相和の層別」}
\text{ と局所行列式の積への分解}\bigr)`),
      paragraph([
        "を得る。従って残る一般証明は、任意の選択集合 ", math(String.raw`C_0`),
        " に対する一つの ", math(String.raw`\mathbb F_2`), " 恒等式",
      ]),
      displayMath(String.raw`\lvert2D\sqcup o(E)\rvert+r(o)+c(o)+q(o)
\equiv \varepsilon_{L,\mathrm h}(E)+\varepsilon_{L,\mathrm v}(E)
+\varepsilon_{L,\mathrm h}(E)\varepsilon_{L,\mathrm v}(E)
+\langle D\cup C_0,E\rangle\pmod 2`),
      paragraph([
        "だけである。左辺の四因子を別々に計算し、局所行列式和の再構成と右辺との一致を、",
        "一辺二の全対象と一辺三の ", math(String.raw`D=\varnothing`),
        " の自明文字対象で検査した",
        "（sagemath/check/curved-free-class-sign-parity-reduction）。交差対項 ",
        math(String.raw`\langle D\cup C_0,E\rangle`),
        " は、一辺三の ", math(String.raw`D=\varnothing`),
        " の自明文字対象では選択集合が巡回空間の元になるため恒等的に零である。",
        "巻き付き偶奇が非零の自明文字 ", math(String.raw`E`), " に二重辺 ",
        math(String.raw`D=\{d\}`),
        " を付けた一辺三の鍵で、交差対が ", math(String.raw`1`), " の ",
        math(String.raw`336`), " 件と ", math(String.raw`0`), " の ",
        math(String.raw`324`), " 件の両方でも恒等式が成り立つことを検査した",
        "（sagemath/check/parity-identity-doubled-edge-crossing）。次はこの偶奇恒等式を、",
        "辺ごとの寄与とトーラスの二つの切断線の寄与へ分けて一般に証明する。",
      ]),
      paragraph([
        "二つの並べ替え符号は、有向辺対ごとの反転指示値へ展開できる。動辺の固定順序を ",
        math(String.raw`\vec e_1<\cdots<\vec e_m`), "、終点別の行順序の鍵を ",
        math(String.raw`R(\vec e):=(\operatorname{tgt}(\vec e),\vec e)`),
        "、始点別の列順序の鍵を ",
        math(String.raw`C(\vec e):=(\operatorname{src}(\vec e),\vec e)`), " と置けば、",
      ]),
      displayMath(String.raw`\begin{aligned}
r(o)
&\equiv\sum_{1\le i<j\le m}[R(\vec e_i)>R(\vec e_j)]\pmod 2
&&\bigl(\because\ \text{反転数の定義}\bigr)\\
c(o)
&\equiv\sum_{1\le i<j\le m}[C(\vec e_i)>C(\vec e_j)]\pmod 2
&&\bigl(\because\ \text{反転数の定義}\bigr)
\end{aligned}`),
      paragraph([
        "となる。各和を、少なくとも一方の辺が基本領域の水平または垂直の切断線を通る辺対と、",
        "どちらも切断線を通らない内部辺対へ分ける。また ", math(String.raw`q(o)`),
        " は、全頂点の局所行列式の積から従来どおり求める。従って左辺は、動辺数、内部辺対、",
        "切断線辺対、局所位相の四寄与へ分かれる。この分解前後の一致と標的の巻き付き・交差対の式との一致を、",
        "一辺二の全対象、一辺三の ", math(String.raw`D=\varnothing`),
        " の自明文字対象、二重辺を持つ一辺三の対象で検査する",
        "（sagemath/check/parity-identity-pair-and-seam-decomposition）。残る一般証明は、",
        "内部辺対と局所位相の合成、および二本の切断線に触れる辺対の和が",
        "巻き付き偶奇と交差対を与えることの二つに分かれる。",
      ]),
      paragraph([
        "ただし内部側の合成偶奇（動辺数＋内部辺対の反転和＋局所位相の ",
        math(String.raw`\mathbb F_2`), " 和）は、鍵 ",
        math(String.raw`(D,E)`), " だけでは決まらない。一辺二では ",
        math(String.raw`8`), " 鍵、一辺三の ", math(String.raw`D=\varnothing`),
        " の自明文字では ", math(String.raw`21`),
        " 鍵で、同じ鍵の曲がり型なし均衡配向の間でこの偶奇の値が異なる。値が配向に",
        "よらず一定の鍵に限っても、", math(String.raw`E`),
        " の巻き付き偶奇と切断線に触れる辺数の偶奇・その二項係数の偶奇が全て同じで",
        "値が異なる鍵の組が存在する",
        "（sagemath/check/parity-identity-interior-orientation-dependence）。",
        "従って一般証明は、内部寄与を配向と独立な不変量として切断線寄与から分離する",
        "形では組めず、成分反転で内部側の変化と切断線側の変化が相殺することを示して",
        "任意の一つの配向での評価へ帰着させる形で組む。",
      ]),
      paragraph([
        "この帰着に必要な変化の相殺は、有限系の全成分反転で成立する。曲がり型なし",
        "均衡配向 ", math(String.raw`o`), " の辺連結成分 ", math(String.raw`K`),
        " を全反転した配向を ", math(String.raw`o^K`), " とする。動辺数は変わらず、",
        "内部側（動辺数＋内部辺対＋局所位相）の変化と切断線辺対の変化が ",
        math(String.raw`\mathbb F_2`), " で等しいため、両者は全体で相殺する。",
        "一辺二の全対象と一辺三の ", math(String.raw`D=\varnothing`),
        " の自明文字対象について、全ての曲がり型なし均衡配向と全ての成分反転で検査した",
        "（sagemath/check/parity-identity-component-reversal-cancellation）。",
      ]),
      paragraph([
        "帰着の標準形には、各辺連結成分の最小辺の向きを ", math(String.raw`0`),
        " に固定した曲がり型なし均衡配向を選ぶ。全反転対の定理から標準形は各鍵で",
        "一意に存在する。任意の曲がり型なし均衡配向は、標準形との不一致辺集合が",
        "成分の合併になり、その成分を一つずつ全反転する列で標準形へ到達する。",
        "成分反転は偶奇恒等式の左辺を変えないので、恒等式の成立は標準形での評価",
        "一つに帰着し、標準形での左辺は標的 ",
        math(String.raw`\varepsilon_{L,\mathrm h}(E)+\varepsilon_{L,\mathrm v}(E)
+\varepsilon_{L,\mathrm h}(E)\varepsilon_{L,\mathrm v}(E)
+\langle D\cup C_0,E\rangle`),
        " に一致する。標準形の一意存在・差集合の成分合併性・反転列の到達・",
        "標準形での恒等式を、一辺二の全対象と一辺三の ",
        math(String.raw`D=\varnothing`), " の自明文字対象で検査した",
        "（sagemath/check/parity-identity-standard-orientation-reduction）。",
      ]),
      paragraph([
        "ただし標準形を選んでも、四寄与は巻き付き偶奇二つと交差対だけから",
        "個別には決まらない。同じ三つ組に複数の四寄与の組が属する反例があり、",
        "一辺二では該当する三つ組が ", math(String.raw`7`), " 類、一辺三では ",
        math(String.raw`4`), " 類ある。四寄与の異なる組は一辺二で ",
        math(String.raw`8`), " 種類、一辺三で ", math(String.raw`12`),
        " 種類現れる。一方、その総和は全件で標的の位相式に",
        "一致する（sagemath/check/parity-identity-standard-contributions-not-topological）。",
        "従って一般証明には、標準形の幾何を記録する追加統計を導入し、",
        "四寄与の途中で相殺する規則が必要である。",
      ]),
      paragraph([
        "その追加統計は、鍵から大域的に計算できる偶奇の線型結合では足りない。鍵 ",
        math(String.raw`(D,E)`),
        " から機械的に計算できる幾何統計 ", math(String.raw`15`),
        " 本（辺数・二重辺数・巻き付き偶奇・交差対・成分数・頂点数・次数 ",
        math(String.raw`4`),
        " 頂点数の各偶奇とその積）を候補基底に並べ、四寄与とその二寄与和が ",
        math(String.raw`\mathbb F_2`),
        " 線型結合で書けるかを一辺二の全鍵と一辺三の ",
        math(String.raw`D=\varnothing`),
        " の自明文字鍵の全データで解くと、書けるのは動辺数（",
        math(String.raw`=|E|`),
        " の偶奇）と総和（標的の位相式）だけで、残る三寄与と三通りの二寄与和は",
        "いずれも書けない",
        "（sagemath/check/parity-identity-standard-form-statistics）。",
        "従って、少なくともこの候補基底だけから四寄与を個別に復元する経路は使えない。",
        "次に、辺対ごとの寄与を逐次相殺する局所対応を調べる。",
      ]),
      paragraph([
        "その対応を同じ頂点に接する辺だけで組むことはできない。標準形配向について、",
        "終点順序と始点順序の反転指示値の和が ", math(String.raw`1`),
        " になる有向辺対を全て取り出すと、端点を共有しない対が一辺二で ",
        math(String.raw`868`), " 対、一辺三で ", math(String.raw`5{,}340`),
        " 対現れる（sagemath/check/parity-identity-pair-locality）。",
        "従って、寄与する切断線対と内部対を直接対応させる規則は、",
        "離れた辺対も扱う必要がある。次は非共有端点対を相対座標で分類する。",
      ]),
      paragraph([
        "その相対座標分類の結果は次のとおりである。反転指示値の和は二つの有向辺だけで",
        "決まる関数なので、端点を共有しない有向辺対を相対座標の類（二辺の種類・向きと",
        "位置の差ベクトル mod ", math(String.raw`L`),
        "）で分類すると、各類はちょうど一つの対角平行移動軌道になる。寄与は類の上で",
        "一定ではない（混在する類が一辺三で ", math(String.raw`28`),
        "、一辺七で ", math(String.raw`268`),
        "）ので、相対座標だけによる対ごとの直接対応は組めない。一方、平行移動不変量は",
        "軌道合計の偶奇であり、辺長が偶数（", math(String.raw`L=2,4,6`),
        "）では全ての類で偶、辺長が奇数（", math(String.raw`L=3,5,7`),
        "）では奇の類が ", math(String.raw`20,\ 80,\ 172`),
        " 個現れ、それらは水平と垂直の混合対か同じ列内の逆向き垂直対に限る",
        "（同種で同じ向きの対の類は全て偶）。全配置が寄与する類は、辺長 ",
        math(String.raw`3`),
        " 以上では同じ列の逆向き垂直対（相対座標 ", math(String.raw`(0,j)`),
        "、", math(String.raw`j\neq 0`),
        "）にちょうど一致する（sagemath/check/parity-identity-pair-translation-orbit）。",
        "この分類は全有向辺対の上のものなので、鍵の動辺対への適用には動辺集合による",
        "制限を別に扱う必要がある。",
      ]),
      paragraph([
        "動辺集合で制限した非共有端点対の和も、軌道項と座標切断横断項へ正確に分かれる。",
        "各平行移動軌道の辞書式最小の辺対を代表に取ると、その軌道に属する動辺対の寄与の",
        "総和は、代表の寄与と動辺対数の積、終点二つの座標切断横断数、始点二つの座標切断",
        "横断数の三項の和に等しい。これは、二点を同時に平行移動したときの辞書式順序の",
        "変化が、最初に異なる座標で mod ", math(String.raw`L`),
        " の切断を片方だけが横切ることに等しいためである。標準形配向について一辺二の ",
        math(String.raw`369`), " 鍵・動辺対 ", math(String.raw`2{,}952`),
        " と、一辺三の ", math(String.raw`677`), " 鍵・動辺対 ",
        math(String.raw`14{,}472`),
        " で軌道ごとに検査した。一辺三では切断補正が奇になる軌道・鍵の組が ",
        math(String.raw`3{,}374`),
        " 件あるので、軌道代表の寄与だけでは制限和を復元できない",
        "（sagemath/check/parity-identity-active-pair-orbit-cut-decomposition）。",
        "次は共有端点対の寄与と局所位相を合わせ、この切断横断項と標的の巻き付き偶奇・",
        "交差対を結ぶ。",
      ]),
      paragraph([
        "共有端点対の寄与と局所位相は、頂点ごとの局所量へまとまる。端点を共有する",
        "動辺対の反転指示値を共有頂点（二つ共有する対は辞書式最小の共有頂点）へ",
        "割り付け、その頂点の局所行列式と合わせた頂点量 ",
        math(String.raw`w(v)=\det_v\cdot(-1)^{v\text{ へ割り付けた寄与和}}`),
        " を作ると、",
        math(String.raw`w(v)`),
        " は「四つの辺スロットの動辺の出入り」と「四つの切断隣接旗（行・列が ",
        math(String.raw`0`), " か ", math(String.raw`L-1`),
        " か）」の署名だけで決まり、鍵にも位置にも依らない（一辺二は旗つき署名 ",
        math(String.raw`160`), " 類・一辺三は ", math(String.raw`116`),
        " 類で混在零）。切断隣接旗を落とした局所配置だけでは決まらない",
        "（一辺三では全 ", math(String.raw`14`),
        " 署名が混在）。頂点量の積と非共有端点対の和・動辺数から従来の符号指数が",
        "再構成されることも全鍵で確かめた",
        "（sagemath/check/parity-identity-incident-pair-vertex-locality）。",
        "従って偶奇恒等式の左辺は、切断隣接旗つき署名で決まる頂点局所量と、",
        "非共有端点対の軌道項・座標切断横断項へ完全に局所化された。旗が全て零の",
        "内部署名は一辺三の中央頂点だけから得ており、一般の辺長での規則の同一性は",
        "未検査である。次は切断に触れる項（旗つき頂点量の切断依存部分と座標切断",
        "横断項）を標的の巻き付き偶奇・交差対へ同定する。",
      ]),
      paragraph([
        "切断依存部分だけを取り出す最初の基準は位相量への同定に届かなかった。",
        "同じ局所配置を一辺五の内部頂点へ移した頂点量を基準値とし、実際の頂点量との",
        "符号差を全頂点で足して、非共有端点対の座標切断横断項を加えた。この切断依存項と",
        "残る切断非依存項の和は標的の巻き付き偶奇・交差対の式に一致する。しかし同じ",
        "巻き付き偶奇と交差対を持つ鍵の中でも二項はともに値を変える",
        "（sagemath/check/parity-identity-cut-contribution-topological）。従って、局所配置を",
        "固定した内部頂点の値を引くだけでは切断依存項を位相量へ同定できない。次は二項を",
        "分離せず、切断を横切る辺を動かすときの両者の同時変化を追う。",
      ]),
      paragraph([
        "切断を横切る辺を動かす基本変形（プラケットとの対称差 ",
        math(String.raw`E\mapsto E\triangle P`),
        "）では、頂点項と非共有端点対項の和の変化が近傍だけで決まる。鍵と変形後の鍵の",
        "標準形配向での動辺数・頂点項・非共有端点対項・標的指数の四つの mod ",
        math(String.raw`2`),
        " 変化を全鍵で計算すると、変化の恒等式「動辺数＋頂点項＋対項＝標的指数」は毎回",
        "成り立ち、プラケットの切断旗（行・列が mod ", math(String.raw`L`),
        " で巻き戻るか）と近傍の ", math(String.raw`E,D`),
        " の入り方で分類すれば、二項の和の変化・動辺数の変化・標的指数の変化は全て",
        "分類ごとに一定になる（混在零。一辺二 ", math(String.raw`120`),
        " 変形・一辺三 ", math(String.raw`4{,}914`),
        " 変形、切断に接する変形はそれぞれ ", math(String.raw`90`),
        "・", math(String.raw`2{,}730`),
        "）。一辺三では二項への割り方だけが近傍で決まらない（混在 ",
        math(String.raw`16`),
        " 類）ので、二項は分離せず和として扱う",
        "（sagemath/check/parity-identity-plaquette-deformation）。",
      ]),
      paragraph([
        "ただし、この局所変形則で任意の鍵を切断に接しない代表へ運ぶことはできない。",
        "固定した反転対 ", math(String.raw`D`),
        " ごとに許された鍵をプラケット対称差で結ぶと、一辺三・",
        math(String.raw`D=\varnothing`),
        " では四成分が巻き付き偶奇の四類に一致し、切断辺数零の代表を持つのは",
        "零巻き付きの一成分だけである。さらに一辺二では、零巻き付き ",
        math(String.raw`94`), " 成分のうち ", math(String.raw`48`),
        " 成分にも切断辺数零の代表が無い。従って障害は非零巻き付きだけでなく、",
        math(String.raw`D`),
        " を固定し、曲がり型なし配向を持つ鍵に留める制約からも生じる",
        "（sagemath/check/parity-identity-plaquette-reduction）。次は切断辺を全て消す代わりに、",
        "各巻き付き類と ", math(String.raw`D`),
        " の制約に適合する標準代表を選び、その代表値を直接評価する。",
      ]),
      paragraph([
        "標準代表の最初の候補は直線ループの合併（行ループ＝一つの行の水平辺全部、",
        "列ループ＝一つの列の垂直辺全部の合併）である。直線合併を含む成分では、",
        "代表の四項（動辺数・頂点項・非共有端点対項・標的指数）は行集合・列集合の",
        "位置に依らず、行数・列数（一辺二ではさらに反転対 ", math(String.raw`D`),
        "）だけで決まる（一辺二 ", math(String.raw`105`),
        " 署名・一辺三 ", math(String.raw`7`),
        " 署名で混在零）。一辺三（", math(String.raw`D=\varnothing`),
        "）では直線合併の頂点項・対項は常に零で、動辺数と標的指数は行数と列数の和の",
        "偶奇に一致する。しかし一辺三の巻き付き ", math(String.raw`(1,1)`),
        " の成分は直線合併を含まない（行ループと列ループの合併は非自明文字なので",
        "許される鍵に入らない）。一辺二では ", math(String.raw`324`),
        " 成分のうち直線合併を含むのは ", math(String.raw`108`),
        " 成分だけで、含まない ", math(String.raw`216`),
        " 成分は四つの巻き付き類全てに現れる（", math(String.raw`48,\ 52,\ 52,\ 64`),
        "）。従って直線ループの合併だけでは標準代表系に足りない",
        "（sagemath/check/parity-identity-standard-representative）。次は直線合併を",
        "含まない成分の代表族（交差一周路型や ", math(String.raw`D`),
        " に適合した最小鍵）を特定する。",
      ]),
      paragraph([
        "直線合併を含まない成分では、辺数最小、その中で辞書式最小の代表を選ぶ。",
        "一辺二の未被覆 ", math(String.raw`216`),
        " 成分では全ての代表が四辺からなる連結な単純閉路であり、",
        math(String.raw`|D|=0,1,2,3,4`),
        " の全てが現れる。一辺三の未被覆成分は一つで、その代表は巻き付き偶奇 ",
        math(String.raw`(1,1)`),
        " の六辺単純閉路であり、四項（動辺数・頂点項・非共有端点対項・標的指数）は ",
        math(String.raw`(0,0,1,1)`),
        " になる。従って一辺二・三では、直線ループの合併と、反転対 ",
        math(String.raw`D`),
        " と互いに素で許される鍵をなす単一の単純閉路、という二族で全成分を覆う",
        "（sagemath/check/parity-identity-minimal-standard-representatives）。次は一般の辺長で ",
        math(String.raw`D`),
        " に適合する単純閉路代表の存在条件を記述し、その四項を閉路の方向列から評価する。",
      ]),
      paragraph([
        math(String.raw`E`),
        " が単一の単純閉路である鍵の全て（一辺二 ", math(String.raw`320`),
        " 鍵・一辺三 ", math(String.raw`312`),
        " 鍵）で、四項を方向列由来の統計（定数・", math(String.raw`|E|`),
        "・水平辺数・垂直辺数・巻き付き偶奇二つとその積・角の個数の半分・行 ",
        math(String.raw`0`), " と列 ", math(String.raw`0`),
        " の角の個数・", math(String.raw`|D|`),
        "・選択文字対の項）の ", math(String.raw`\mathbb F_2`),
        " 線型結合として解くと、一辺三（", math(String.raw`D=\varnothing`),
        "）では四項の全てが書け、角の統計は不要で、動辺数 ", math(String.raw`=|E|`),
        "、頂点項 ",
        math(String.raw`=1+|E|+\varepsilon_{\mathrm h}\varepsilon_{\mathrm v}`),
        "、対項 ", math(String.raw`=1+|E|`),
        "、標的指数 ",
        math(String.raw`=|E|+\varepsilon_{\mathrm h}\varepsilon_{\mathrm v}`),
        "（すべて mod ", math(String.raw`2`),
        "）が全鍵で成り立つ。一辺二では動辺数（常に ", math(String.raw`0`),
        "）と標的指数は書けるが、頂点項と非共有端点対項は ", math(String.raw`D`),
        " が動くため候補統計では書けない",
        "（sagemath/check/parity-identity-simple-cycle-key-terms）。従って ",
        math(String.raw`D=\varnothing`),
        " の側は方向列統計だけで閉じる見込みがあり、", math(String.raw`D\neq\varnothing`),
        " の側は ", math(String.raw`D`),
        " と閉路の相対配置を読む統計の追加が要る。次は一般の辺長で ",
        math(String.raw`D`),
        " に適合する単純閉路代表の存在条件を記述する。",
      ]),
      paragraph([
        "一辺 ", math(String.raw`L\ge2`), " で、互いに素な辺集合 ",
        math(String.raw`D,E\subseteq E_L`), " を取り、", math(String.raw`E`),
        " が空でない連結 ", math(String.raw`2`),
        " 正則辺集合、すなわち単一の単純閉路であるとする。辺集合 ",
        math(String.raw`F`), " の奇次数頂点集合を ",
        math(String.raw`\partial F:=\{v\in V_L\mid d_F(v)\equiv1\pmod2\}`),
        " と書けば、選択集合が非空となる必要十分条件は",
      ]),
      displayMath(String.raw`\mathcal C_L(D,E)\ne\varnothing
\quad\Longleftrightarrow\quad
\partial D\subseteq V(E)`),
      paragraph([
        "である。実際、選択 ", math(String.raw`C`), " があれば ",
        math(String.raw`\partial(D\cup C)=\varnothing`), " と ",
        math(String.raw`D\cap C=\varnothing`), " から ",
        math(String.raw`\partial D=\partial C\subseteq V(E)`),
        " である。逆に ", math(String.raw`\partial D\subseteq V(E)`),
        " なら、握手補題により ", math(String.raw`|\partial D|`),
        " は偶数である。閉路を一周し、各頂点で前後二辺の選択の排他的論理和をその頂点の ",
        math(String.raw`\partial D`),
        " への所属に一致させて順に決めると、一周後の整合条件はこの偶数性そのものであり、",
        math(String.raw`\partial C=\partial D`), " を満たす選択を得る。さらに ",
        math(String.raw`E\setminus C`),
        " も解であり、二解の対称差は連結な単純閉路の偶部分グラフなので、空集合か ",
        math(String.raw`E`),
        " 全体に限る。従って選択集合は非空なら、この補集合対のちょうど二元からなる",
        "（sagemath/check/simple-cycle-selector-existence）。この条件は一般の辺長で有限集合の",
        "所属判定だけにより決定できる。次はこの条件を満たす単純閉路を各プラケット変形成分で",
        "選べる条件を調べる。",
      ]),
      paragraph([
        "固定した反転対 ", math(String.raw`D`),
        " ごとのプラケット変形成分の全てについて、単一の単純閉路である代表の有無を",
        "全数で調べた。一辺三（", math(String.raw`D=\varnothing`),
        "）では四成分の全てが単純閉路代表を含む。一辺二では ", math(String.raw`324`),
        " 成分中 ", math(String.raw`287`),
        " 成分が含み、含まない ", math(String.raw`37`),
        " 成分は全て巻き付き偶奇が零で、うち ", math(String.raw`27`),
        " 成分は空集合の ", math(String.raw`E`),
        " を含み、残る ", math(String.raw`10`),
        " 成分の ", math(String.raw`E`),
        " は全て辺連結成分二つ以上である。どの成分も単純閉路の代表か直線ループの",
        "合併の代表を含むので、この二族で代表系は完成し、単純閉路の代表は選択集合の",
        "存在条件 ", math(String.raw`\partial D\subseteq V(E)`),
        " を満たす（sagemath/check/simple-cycle-component-coverage）。次は一辺二で",
        "方向列統計に不足した頂点項・非共有端点対項を、", math(String.raw`D`),
        " と閉路の相対配置を読む統計で書く。",
      ]),
      paragraph([
        "一辺二の単純閉路鍵全 ", math(String.raw`320`),
        " 件について、各頂点に接する上下左右の基底辺が反転対 ",
        math(String.raw`D`), " と単純閉路 ", math(String.raw`E`),
        " のどちらに属するか、および切断への隣接を局所署名として記録した。現れる署名は ",
        math(String.raw`124`), " 種、署名ごとの頂点数の偶奇からなる統計行列の階数は ",
        math(String.raw`89`), " であり、頂点項はその像に属する。得られた一つの表示は ",
        math(String.raw`46`), " 種の署名の個数の偶奇の和である。一辺二では動辺数が常に",
        "偶数なので、非共有端点対項も標的指数とこの頂点項の和で決まる",
        "（sagemath/check/parity-identity-simple-cycle-relative-configuration）。",
        "これは有限列挙による表示の存在確認であり、次は選ばれた署名の共通条件を取り出して、",
        "一般の辺長でも読める頂点ごとの閉じた符号公式へ縮約する。",
      ]),
      paragraph([
        "署名の成分——各頂点の上下左右のスロットの ", math(String.raw`D`),
        " 所属 ", math(String.raw`d_s`), "・", math(String.raw`E`),
        " 所属 ", math(String.raw`e_s`),
        " と切断隣接旗四つ——を ", math(String.raw`\mathbb F_2`),
        " 変数とみなし、次数 ", math(String.raw`k`),
        " 以下の単項式全体を特徴量として頂点項の頂点和表示を解いた。次数 ",
        math(String.raw`1,2`),
        " では切断旗を入れても解が無く、次数 ", math(String.raw`3`),
        " で初めて解ける。支持台を核ベクトルで縮めた表示は ",
        math(String.raw`16`),
        " 項で、次数 ", math(String.raw`3`),
        " の項は全て上・下・左スロットの所属変数一つずつの積、切断旗は ",
        math(String.raw`e_{\mathrm{up}}\cdot\mathrm{row0}`), " と ",
        math(String.raw`e_{\mathrm{left}}\cdot\mathrm{col0}`),
        " の二項にだけ現れる",
        "（sagemath/check/parity-identity-simple-cycle-local-sign-formula）。",
        "頂点項は二スロットの相関では書けず三スロットの相関を要する。次はこの式が",
        "一般の辺長の単純閉路鍵でも成り立つかを、一辺三以上の ",
        math(String.raw`D\ne\varnothing`),
        " を含む鍵の族で検査し、成り立つ形へ整える。",
      ]),
      paragraph([
        "この ", math(String.raw`16`),
        " 項式を一辺三の自明文字単純閉路と、選択集合が非空で ",
        math(String.raw`1\le |D|\le2`),
        " である全 ", math(String.raw`6{,}453`),
        " 鍵へ代入すると、", math(String.raw`3{,}246`),
        " 鍵で頂点項と一致しなかった。従って一辺二で得た式は重複隣接に依存し、",
        "一般辺長の公式にはならない",
        "（sagemath/check/parity-identity-simple-cycle-local-sign-formula-extension）。",
        "次は一辺二と一辺三を同時に満たす局所特徴を解く。",
      ]),
      paragraph([
        "一辺二の全 ", math(String.raw`320`),
        " 鍵と一辺三の全対象鍵（", math(String.raw`D=\varnothing`),
        " の ", math(String.raw`312`), " 件と選択集合が非空の ",
        math(String.raw`1\le|D|\le2`), " の ", math(String.raw`6{,}453`),
        " 件）を一つの ", math(String.raw`\mathbb F_2`),
        " 線型系に載せると、奇数回現れる署名の集合が等しく頂点項が異なる",
        "直接衝突は無い（相異なる奇署名集合 ", math(String.raw`7{,}084`),
        " 種）が、現れる署名 ", math(String.raw`274`),
        " 種に値を自由に割り当てても線型系（階数 ", math(String.raw`246`),
        "）に解が無い。従って上下左右のスロットの所属と切断隣接旗の ",
        math(String.raw`12`),
        " 変数の関数の頂点和では、両辺長の頂点項を同時に書けない",
        "（sagemath/check/parity-identity-simple-cycle-joint-local-sign-formula）。",
        "頂点署名は基底辺の所属しか見ないため、一辺二で対向スロットが同じ",
        "基底辺を指す重複隣接の情報が落ちている。次は署名に重複隣接旗を",
        "加えて同時に解けるかを検査する。",
      ]),
      paragraph([
        "対向スロットが同じ無向端点対を持つことを表す重複隣接旗二つを",
        "署名へ加えると、一辺二と一辺三の署名は分離する。しかし現れる署名 ",
        math(String.raw`394`), " 種・階数 ", math(String.raw`323`),
        " の合同線型系に解は無い。辺長ごとに分けると、一辺二は署名 ",
        math(String.raw`124`), " 種・階数 ", math(String.raw`89`),
        " で解を持つ一方、一辺三は署名 ", math(String.raw`270`),
        " 種・階数 ", math(String.raw`234`),
        " で単独でも解を持たない",
        "（sagemath/check/parity-identity-simple-cycle-joint-duplicate-adjacency）。",
        "従って不足は重複隣接の識別ではなく、", math(String.raw`D\ne\varnothing`),
        " の鍵で閉路上を伝播する選択情報を頂点局所署名が持たないことにある。",
        "次は選択集合の局所所属を署名へ加えて検査する。",
      ]),
      paragraph([
        "辞書式最小の選択 ", math(String.raw`C`),
        " への所属 ", math(String.raw`c_s`),
        " を加えた ", math(String.raw`16`),
        " 変数の頂点署名でも、合同線型系（署名 ", math(String.raw`452`),
        " 種・階数 ", math(String.raw`408`),
        "）に解は無い。一辺二は署名 ", math(String.raw`172`),
        " 種・階数 ", math(String.raw`122`),
        " で解を持つが、一辺三は署名 ", math(String.raw`432`),
        " 種・階数 ", math(String.raw`378`),
        " で単独でも解を持たない",
        "（sagemath/check/parity-identity-simple-cycle-selector-membership）。",
        "従って一辺三の ", math(String.raw`D\ne\varnothing`),
        " の鍵の頂点項は、選択を含めても頂点局所署名では決まらない。",
        "不足は頂点単位の情報ではなく閉路に沿って伝わる大域情報にある。",
        "次は閉路を ", math(String.raw`\partial D`),
        " の頂点で切った弧ごとの寄与など、頂点より粗い局所単位での",
        "分解を検査する。",
      ]),
      paragraph([
        "単純閉路 ", math(String.raw`E`), " を ",
        math(String.raw`\partial D`),
        " の頂点で切り、辞書式最小の選択 ", math(String.raw`C`),
        " を含む頂点署名を閉路順に並べた有限列を弧型とした。向きの反転を",
        "同じ弧型として、一辺二・三の全 ", math(String.raw`7{,}085`),
        " 鍵を合同線型系に載せると、弧型 ", math(String.raw`6{,}421`),
        " 種・階数 ", math(String.raw`5{,}983`),
        " で解を持ち、直接衝突は無かった。一つの解の支持台は ",
        math(String.raw`2{,}769`),
        " 弧型である（sagemath/check/parity-identity-simple-cycle-boundary-arc-decomposition）。",
        "従って頂点局所署名に欠けていた閉路順序を弧の有限列として保持すれば、",
        "頂点項は弧型ごとの値の和へ分解できる。ただし完全な署名列を使う存在確認で",
        "あって閉じた公式ではない。次は弧の長さ・曲がり・端点の ",
        math(String.raw`D/C`), " 配置・切断横断数へ署名を圧縮する。",
      ]),
      paragraph([
        "弧署名の三水準の圧縮はいずれも分解を保たない。counts（弧の長さ・",
        "曲がり型頂点数・切断旗総数・両端頂点の完全署名の対）は型 ",
        math(String.raw`8{,}890`), " 種・階数 ", math(String.raw`5{,}898`),
        "・直接衝突 ", math(String.raw`243`),
        " 件、turnword（曲がり/直進の型の列・切断旗総数・端点署名対）は型 ",
        math(String.raw`9{,}225`), " 種・階数 ", math(String.raw`6{,}198`),
        "・直接衝突 ", math(String.raw`160`),
        " 件、turnwrapword（頂点ごとの型と切断旗の列・端点署名対）は型 ",
        math(String.raw`9{,}998`), " 種・階数 ", math(String.raw`6{,}708`),
        "・直接衝突 ", math(String.raw`65`),
        " 件で、いずれも合同線型系に解が無い",
        "（sagemath/check/parity-identity-simple-cycle-arc-signature-compression）。",
        "とくに内部頂点の ", math(String.raw`D/C`),
        " 所属だけを落とす turnwrapword も失敗するため、閉じた弧公式には",
        "内部頂点の所属情報の一部を残す必要がある。次は直接衝突を比較し、",
        "内部所属情報のどの位置が必要かを切り分ける。",
      ]),
      paragraph([
        "内部頂点へ所属情報を戻す四変種も、どれも分解を保たない。曲がり/直進の型と",
        "切断旗に、四スロットの ", math(String.raw`D`), " 所属を加えると型 ",
        math(String.raw`10{,}059`), " 種・階数 ", math(String.raw`6{,}760`),
        "・直接衝突 ", math(String.raw`25`), " 件、", math(String.raw`C`),
        " 所属を加えると型 ", math(String.raw`10{,}030`), " 種・階数 ",
        math(String.raw`6{,}740`), "・直接衝突 ", math(String.raw`48`),
        " 件、両方を加えると型 ", math(String.raw`10{,}075`), " 種・階数 ",
        math(String.raw`6{,}776`), "・直接衝突 ", math(String.raw`16`),
        " 件、型を四スロットの ", math(String.raw`E`),
        " 所属（名前順）へ置き換えて向きだけを戻すと型 ",
        math(String.raw`10{,}061`), " 種・階数 ", math(String.raw`6{,}771`),
        "・直接衝突 ", math(String.raw`16`),
        " 件で、四変種とも合同線型系に解が無い",
        "（sagemath/check/parity-identity-simple-cycle-arc-interior-membership）。",
        "従って足りないのは所属だけでも向きだけでもなく、",
        "向きと所属を同時に保つ完全署名との残差である。",
      ]),
      paragraph([
        "残差の切り分けとして完全署名の側から落とすと、内部頂点でスロット名順の ",
        math(String.raw`E`), " 所属（向き）・切断旗に ", math(String.raw`D`),
        " 所属を組で添えた圧縮は型 ", math(String.raw`10{,}098`),
        " 種・階数 ", math(String.raw`6{,}799`),
        "・直接衝突なしで合同線型系に解を持ち、頂点項の弧分解が保たれる。",
        math(String.raw`C`), " 所属も添えた圧縮と型の種数・階数が一致するので、",
        math(String.raw`C`), " 所属は向き・切断旗・", math(String.raw`D`),
        " 所属から決まる情報を加えていない。一方 ", math(String.raw`C`),
        " 所属だけを添えると型 ", math(String.raw`10{,}061`), " 種・階数 ",
        math(String.raw`6{,}771`), "・直接衝突 ", math(String.raw`16`),
        " 件で解が無く、向き・両所属を保って切断旗だけを落とすと型 ",
        math(String.raw`9{,}787`), " 種・階数 ", math(String.raw`6{,}491`),
        "・直接衝突なしで解を持つ",
        "（sagemath/check/parity-identity-simple-cycle-arc-orientation-membership）。",
        "従って必要なのは弧に沿った向きと ", math(String.raw`D`),
        " 所属の組の並びであり、選択 ", math(String.raw`C`),
        " の情報は落とせる。次はこの orient_d 署名の解の支持台を調べ、",
        "弧型ごとの値を閉じた式へ近づける。",
      ]),
      paragraph([
        "orient_d 署名の解の支持台を核ベクトルの貪欲な縮約で小さくすると、",
        "生の解の ", math(String.raw`2{,}904`), " 弧型（核の次元 ",
        math(String.raw`3{,}299`), "）が ", math(String.raw`2{,}519`),
        " 弧型（閉路型 ", math(String.raw`87`), "・弧型 ",
        math(String.raw`2{,}432`), "）へ縮まる。語長は ",
        math(String.raw`1`), " から ", math(String.raw`8`),
        " まで全域に分布し（最多は語長 ", math(String.raw`4`), " の ",
        math(String.raw`531`), " 種）、内部頂点の ", math(String.raw`D`),
        " 所属が全て空の型は ", math(String.raw`79`),
        "、切断旗が全て空の型は ", math(String.raw`20`),
        " に留まる（sagemath/check/parity-identity-simple-cycle-arc-orientation-support）。",
        "従って支持台のほとんどが ", math(String.raw`D`),
        " 所属と切断旗の両方に関与し、弧型ごとの値の閉じた式の候補は向きだけでは",
        "書けない。次は支持台を語長で層別し、語長の短い弧型（語長 ",
        math(String.raw`1`), " が ", math(String.raw`222`),
        " 種）から値の規則を読み取る。",
      ]),
      paragraph([
        "語長 ", math(String.raw`1`), " の弧型は全 ",
        math(String.raw`1{,}249`), " 種（閉路型は無い）で、うち縮約代表の",
        "支持台は ", math(String.raw`222`),
        " 種である。単一ステップの向き・切断旗・", math(String.raw`D`),
        " 所属と両端点の完全署名の ", math(String.raw`44`),
        " 特徴ビットは直接衝突を持たない（同じビット列に異なる値が",
        "割り当たることはない）が、縮約代表の値は定数項つきの一次式",
        "（階数 ", math(String.raw`37`),
        "）でも、相異なる二成分の積を加えた二次式（",
        math(String.raw`990`), " 特徴・階数 ", math(String.raw`439`),
        "）でも書けない",
        "（sagemath/check/parity-identity-simple-cycle-arc-orientation-length-one-rule）。",
        "値は解空間の代表の取り方（貪欲な縮約の順序）に依存するので、",
        "次は代表を固定せず、語長 ", math(String.raw`1`),
        " の制限が低次式になる解が解空間に存在するかを、式の係数も",
        "未知数に加えた連立 ", math(String.raw`\mathbb F_2`),
        " 線型系で判定する。",
      ]),
      paragraph([
        "代表を固定せず、弧型ごとの値と式の係数を同時に未知数とする連立 ",
        math(String.raw`\mathbb F_2`),
        " 線型系（orient_d 合同系＋語長 ", math(String.raw`1`),
        " の各弧型での「値＝定数項つき低次式」の等式）で判定すると、",
        "一次式（定数項＋ ", math(String.raw`44`), " 係数。未知数 ",
        math(String.raw`10{,}143`), "・階数 ", math(String.raw`7{,}988`),
        "）は非可解で、語長 ", math(String.raw`1`),
        " の制限が一次式になる解は解空間のどこにも存在しない",
        "（代表の取り方の問題ではない）。一方、相異なる二成分の積 ",
        math(String.raw`946`), " を加えた二次式（", math(String.raw`990`),
        " 特徴。未知数 ", math(String.raw`11{,}089`), "・階数 ",
        math(String.raw`8{,}020`), "）は可解で、語長 ", math(String.raw`1`),
        " の弧型の値が単一ステップと両端点の特徴ビットの二次式で書ける解が",
        "存在する",
        "（sagemath/check/parity-identity-simple-cycle-arc-orientation-length-one-existence）。",
        "次はその二次式の解を一つ構成して係数の形を読み、語長 ",
        math(String.raw`2`), " 以上の弧型の値の規則へ延ばせるかを調べる。",
      ]),
      paragraph([
        "二次式の解を、解の取り方に依存しない正準代表として一つ構成した。",
        "係数座標（定数項 ", math(String.raw`1`), "・一次 ",
        math(String.raw`44`), "・相異なる積 ", math(String.raw`946`),
        " の計 ", math(String.raw`991`),
        "）へ射影した核（次元 ", math(String.raw`946`),
        "）の既約階段基底で特殊解の係数部分を消去すると、剰余類だけで",
        "決まる代表が得られ、その形は定数項 ", math(String.raw`0`),
        "・一次項 ", math(String.raw`0`), " 個・二次項 ",
        math(String.raw`16`),
        " 個で、全ての二次項が切断旗を含む積（端点第二成分の切断旗を",
        "含むものが全 ", math(String.raw`16`),
        " 項）である。核のどのベクトルも動かさない強制された係数は ",
        math(String.raw`0`),
        " 個なので個々の係数は解空間の不変量ではないが、この二次式が定める",
        "語長 ", math(String.raw`1`),
        " の値を合同系へ代入しても残りは可解である",
        "（sagemath/check/parity-identity-simple-cycle-arc-orientation-length-one-quadratic-solution）。",
        "次は同じ正準化を語長 ", math(String.raw`2`),
        " の弧型へ延ばし、切断旗に局在した二次式の形が語長を跨いで",
        "保たれるかを調べる。",
      ]),
      paragraph([
        "同じ正準化を語長 ", math(String.raw`2`),
        " の弧型（弧型 ", math(String.raw`1{,}842`), " 種・閉路型 ",
        math(String.raw`16`),
        " 種）へ延ばした。二つのステップと両端点の ",
        math(String.raw`56`),
        " 特徴ビットについて、一次式（定数項＋ ", math(String.raw`56`),
        " 係数。未知数 ", math(String.raw`10{,}155`), "・階数 ",
        math(String.raw`8{,}520`),
        "）は非可解だが、相異なる二成分の積 ", math(String.raw`1{,}540`),
        " を加えた二次式（未知数 ", math(String.raw`11{,}695`),
        "・階数 ", math(String.raw`8{,}622`),
        "）は可解である。係数座標へ射影した核（次元 ",
        math(String.raw`1{,}468`),
        "）で消去した正準代表は定数項 ", math(String.raw`0`),
        "・一次項 ", math(String.raw`0`), " 個・二次項 ",
        math(String.raw`39`),
        " 個で、切断旗を含む積は ", math(String.raw`25`),
        " 個に留まり、語長 ", math(String.raw`1`),
        " で見えた切断旗への完全な局在は語長 ", math(String.raw`2`),
        " では保たれない。強制された係数は ", math(String.raw`0`),
        " 個で、正準代表の二次式が定める語長 ", math(String.raw`2`),
        " の値を合同系へ代入しても残りは可解である",
        "（sagemath/check/parity-identity-simple-cycle-arc-orientation-length-two-quadratic-solution）。",
        "次は正準代表ではなく解空間そのものの側で、切断旗非関与の二次項を",
        "消せる解が存在するか（局在が正準化の副作用か、解空間の障害か）を",
        "判定する。",
      ]),
      paragraph([
        "一辺二・三の対象鍵に対するプログラミングによる検証では、語長 ",
        math(String.raw`2`), " の切断旗非関与の二次係数 ",
        math(String.raw`780`), " 個を零に固定しても連立系は可解だった。",
        "定数項と一次係数も零に固定できるので、正準代表に現れた局在の破れは、",
        "この形の解の不存在を意味しない",
        "（sagemath/check/parity-identity-simple-cycle-arc-orientation-length-two-wrap-localization）。",
      ]),
      paragraph([
        "同じ対象鍵で、語長 ", math(String.raw`1`), " と ", math(String.raw`2`),
        " の両方にこの拘束を同時に課した単一の連立系も可解である。",
        "拘束前は ", math(String.raw`10{,}176`), " 行、拘束 ",
        math(String.raw`1{,}378`), " 本を加えた後は ", math(String.raw`11{,}554`),
        " 行で、未知数 ", math(String.raw`12{,}686`), "、階数 ",
        math(String.raw`11{,}194`), " となる。従って両語長の弧型の値を同時に",
        "切断旗を含む二次単項式だけの和で書く単一の解が存在する",
        "（sagemath/check/parity-identity-simple-cycle-arc-orientation-length-one-two-joint-localization）。",
        "これは列挙した有限集合についてのプログラミングによる検証であり、",
        "一般の辺長や全語長についての証明ではない。",
      ]),
      paragraph([
        "同じ有限データで語長 ", math(String.raw`3`), " の弧型 ",
        math(String.raw`2{,}044`), " 種にも同時に局在を課すと非可解になる。",
        "零に固定する係数を除いた連立系は ", math(String.raw`12{,}220`),
        " 行・未知数 ", math(String.raw`12{,}458`), " で、係数行列の階数 ",
        math(String.raw`11{,}612`), " に対し、拡大係数行列の階数は ",
        math(String.raw`11{,}613`), " である。プログラミングによる検証では、",
        "係数行列との積が零、右辺との積が一となる左核ベクトルも確認した",
        "（sagemath/check/parity-identity-simple-cycle-arc-orientation-length-three-joint-localization）。",
        "従って語長一・二・三を同時に切断旗を含む二次項だけの和で書く候補は採用できない。",
        "語長三だけの局在については、次の有限検算で切り分ける。",
      ]),
      paragraph([
        "同じ有限データで語長 ", math(String.raw`3`), " だけに局在を課しても非可解である。",
        "語長一・二を含む他の弧型と閉路型の値を全て自由に残した連立系は ",
        math(String.raw`9{,}129`), " 行・未知数 ", math(String.raw`11{,}248`),
        " で、係数行列と拡大係数行列の階数はそれぞれ ",
        math(String.raw`8{,}816`), " と ", math(String.raw`8{,}817`), " だった。",
        "プログラミングによる検証では、係数行列との積が零、右辺との積が一となる",
        "左核ベクトルも得た。この証拠は鍵の式 ", math(String.raw`12`),
        " 本と弧型の局在式 ", math(String.raw`8`), " 本を足して矛盾を出す",
        "（sagemath/check/parity-identity-simple-cycle-arc-orientation-length-three-wrap-localization）。",
        "従って前回の障害は、語長一・二との同時拘束だけに起因するものではない。",
        "切断旗を含まない項も許した二次式の不存在までは結論していない。",
        "局在条件の障害と次数二の障害は、次の有限検算で切り分ける。",
      ]),
      paragraph([
        "語長三だけで定数項・一次項・全ての二次項を許すと、同じ有限データの系は可解になる。",
        "連立系は ", math(String.raw`9{,}129`), " 行・未知数 ", math(String.raw`12{,}445`),
        " で、係数行列と拡大係数行列の階数はともに ", math(String.raw`8{,}828`), " だった。",
        "プログラミングによる検証では、得た解から各鍵の弧を再生成し、全 ",
        math(String.raw`7{,}085`), " 鍵の頂点項を復元した",
        "（sagemath/check/parity-identity-simple-cycle-arc-orientation-length-three-quadratic-existence）。",
        "従って次数二そのものが障害ではなく、前回の係数の零固定条件が障害である。",
        "ただし定数項・一次項・切断旗を含まない二次項のどれを追加すれば足りるかは未判定である。",
        "次は定数項と一次項を零に固定して、全ての二次項だけで可解かを切り分ける。",
        "一般の辺長の証明と Lean 二版は未追加である。",
      ]),
      paragraph([
        "同じ有限データでは、定数項・一次項を零に固定しても語長三の値を二次項だけで書ける。",
        "相異なる二成分の積だけを残した連立系は ", math(String.raw`9{,}129`),
        " 行・未知数 ", math(String.raw`12{,}376`), " で、係数行列と拡大係数行列の階数はともに ",
        math(String.raw`8{,}828`), " だった。プログラミングによる検証では、各弧型を式で評価したうえで、全 ",
        math(String.raw`7{,}085`), " 鍵の値を復元した",
        "（sagemath/check/parity-identity-simple-cycle-arc-orientation-length-three-pure-quadratic-existence）。",
        "得た一解は二次項 ", math(String.raw`109`), " 個を持ち、そのうち切断旗を含む積は ",
        math(String.raw`67`), " 個である。この項数は得た一解の観測で、最小項数や個々の係数の不可欠性ではない。",
        "従って定数項と一次項は不要だが、前述の局在系の非可解性と合わせると、",
        "切断旗を含まない二次項を全て除くことはできない。",
        "次は解空間でそれらの項を特徴の種類ごとに零固定し、どの種類を残す必要があるかを切り分ける。",
        "結果は一辺二・三の有限集合に限られ、一般命題と Lean 二版は未追加である。",
      ]),
      paragraph([
        "切断旗を含まない二次項を、二重辺・単一辺・選択辺への所属の組で六種類に分け、",
        "各種類の係数をそれぞれ単独で全て零に固定した。単一辺所属同士の積 ",
        math(String.raw`190`), " 項を除いた系だけが非可解で、係数行列の階数は ",
        math(String.raw`8{,}826`), "、拡大階数は ", math(String.raw`8{,}827`), " だった。",
        "プログラミングによる検証では、鍵の式 ", math(String.raw`40`), " 本と弧型の式 ",
        math(String.raw`28`), " 本を足すと係数側が零、右辺が一になる左核の矛盾証拠を確認した。",
        "他の五種類はそれぞれ単独では全て除け、両階数は ", math(String.raw`8{,}828`),
        "、全 ", math(String.raw`7{,}085`), " 鍵の値を復元できた",
        "（sagemath/check/parity-identity-simple-cycle-arc-orientation-length-three-quadratic-kind-removal）。",
        "従ってこの有限集合の純二次式表示には、切断旗を含まない単一辺所属同士の積が少なくとも一項必要である。",
        "個々の係数の不可欠性と他の五種類の同時除去は未判定である。",
        "次は切断旗を含まない積を単一辺所属同士だけに限っても足りるかを判定する。",
        "一般の辺長の命題と Lean 二版は未追加である。",
      ]),
      paragraph([
        "切断旗を含む積と単一辺所属同士の積だけを残し、他の五種類を同時に除いた系も可解だった。",
        "一辺二・三の既存 ", math(String.raw`7{,}085`), " 鍵に対して、",
        math(String.raw`9{,}129`), " 行・", math(String.raw`11{,}438`), " 未知数の系を作ると、",
        "係数行列と拡大係数行列の階数はともに ", math(String.raw`8{,}825`), " となった。",
        "プログラミングによる検証では、各弧型を二次式で評価し、全鍵の値を復元した",
        "（sagemath/check/parity-identity-simple-cycle-arc-orientation-length-three-single-membership-sufficiency）。",
        "得た一解は切断旗を含む積 ", math(String.raw`83`), " 項と単一辺所属同士の積 ",
        math(String.raw`21`), " 項からなる。項数の最小性は示していない。",
        "従って非切断項には単一辺所属同士の積だけで足りる。切断旗と二重辺・選択辺所属との積は残しており、",
        "二重辺・選択辺の所属ビット自体を除けるとは述べていない。",
        "次はその非切断項を同じ内部頂点または同じ切断端点のものだけに制限しても足りるかを判定する。",
        "結論は既存の有限鍵集合に限られ、一般の辺長の命題と Lean 二版は未追加である。",
      ]),
      paragraph([
        "同じ署名位置の四方向内だけに非切断項を制限しても可解だった。語の三位置と二つの端点を五つのブロックとして区別し、",
        "切断旗を含む積 ", math(String.raw`1{,}150`), " 項と各ブロック内の単一辺所属同士の積 ",
        math(String.raw`30`), " 項だけを許した。異なるブロック間の非切断項 ", math(String.raw`160`),
        " 項を除いた系は ", math(String.raw`9{,}129`), " 行・", math(String.raw`11{,}278`),
        " 未知数で、係数行列と拡大係数行列の階数はともに ", math(String.raw`8{,}819`), " だった。",
        "プログラミングによる検証で全 ", math(String.raw`7{,}085`), " 鍵の値を復元した",
        "（sagemath/check/parity-identity-simple-cycle-arc-orientation-length-three-same-position-sufficiency）。",
        "一解の非零項は切断旗を含む積 ", math(String.raw`104`), " 項と語の同じ位置の単一辺所属同士の積 ",
        math(String.raw`5`), " 項で、端点ブロック内の非切断項は零だった。項数の最小性は主張しない。",
        "語は切断の始点を含み終点を含まない。語と端点対を別々に正準化するので、同一の実頂点を表す位置同士を同定する操作は追加していない。",
        "各許可積は一つの頂点の署名内にあり、この制限での可解性は同じ頂点内の非切断項による十分性を与える。",
        "切断旗を含む項は異なる位置間にも残る。次は非切断項を語の三位置に限り、同じ四方向の組の係数を三位置で共通にしても可解かを判定する。",
        "結果は一辺二・三の有限集合だけに限り、一般命題と Lean 二版は未追加である。",
      ]),
      paragraph([
        "語長三の非切断項を語の三位置に限り、同じ方向対の係数を三位置で共通にしても可解だった。",
        "切断旗を含む積の係数 ", math(String.raw`1{,}150`), " 個は個別に自由とし、",
        "非切断項には上・下・左・右の相異なる二方向の組ごとに六つの共通係数を用いた。",
        "端点内の非切断項・定数項・一次項は零である。系は ", math(String.raw`9{,}129`),
        " 行・", math(String.raw`11{,}254`), " 未知数で、両階数は ", math(String.raw`8{,}817`), " だった。",
        "プログラミングによる検証で、解の残差が零であることと全 ", math(String.raw`7{,}085`),
        " 鍵の復元を確認した（sagemath/check/parity-identity-simple-cycle-arc-orientation-length-three-shared-direction-coefficients）。",
        "得た一解は切断旗を含む積 ", math(String.raw`101`), " 項と、各語位置の上辺所属と左辺所属の積の和からなる。",
        "従ってこの有限集合では、その語位置和を非切断項に固定しても足りる。係数の一意性と項数の最小性は主張しない。",
        "方向対どうしの係数一致や、切断旗を含む項の位置非依存性は課していない。",
        "次は語長一・二・三で同じ非切断項を固定し、残差を各語長の切断旗を含む二次式で同時に表せるかを判定する。",
        "結果は一辺二・三の有限集合だけに限り、一般命題と Lean 二版は未追加である。",
      ]),
      paragraph([
        "語長一・二・三で非切断項を各語位置の上辺所属と左辺所属の積の和へ固定する単一系は非可解だった。",
        "各語長の切断旗を含む相異なる二ビットの積には別々の自由係数を許し、定数項・一次項・他の非切断項は零にした。",
        "他の語長と閉路型の値は自由未知数のままである。系は ", math(String.raw`12{,}220`),
        " 行・", math(String.raw`12{,}458`), " 未知数で、係数行列の階数は ", math(String.raw`11{,}612`),
        "、拡大係数行列の階数は ", math(String.raw`11{,}613`), " だった。",
        "プログラミングによる検証で左核の矛盾証拠も確認した",
        "（sagemath/check/parity-identity-simple-cycle-arc-orientation-short-word-fixed-interior）。",
        "保存した証拠は鍵の式 ", math(String.raw`947`), " 本と追加制約 ", math(String.raw`1{,}942`),
        " 本を足すと左辺が零、右辺が一になるもので、台の最小性は主張しない。",
        "従って、この非切断項を短い三語長へ同時に適用する形は候補から除く。どの語長が単独で矛盾するかは今回判定していない。",
        "次は語長一・二の非切断項を零とする既存の局在形を保ち、語長三にだけ固定非切断項を加えた単一系を判定する。",
        "結果は一辺二・三の既存の有限鍵集合に限られ、一般の辺長の命題と Lean 二版は未追加である。",
      ]),
      paragraph([
        "語長一・二では非切断項を零とし、語長三にだけ上辺所属と左辺所属の積の語位置和を固定しても、単一系は非可解だった。",
        "各語長には切断旗を含む相異なる二ビットの積だけを自由係数で許し、他の語長と閉路型は自由未知数のままにした。",
        "一辺二・三の既存 ", math(String.raw`7{,}085`), " 鍵に対する系は ", math(String.raw`12{,}220`),
        " 行・", math(String.raw`12{,}458`), " 未知数で、階数は ", math(String.raw`11{,}612`),
        "、拡大階数は ", math(String.raw`11{,}613`), " である。",
        "プログラミングによる検証では鍵の式 ", math(String.raw`947`), " 本と追加制約 ",
        math(String.raw`1{,}942`), " 本を足すと左辺が零、右辺が一になる矛盾証拠を確認した",
        "（sagemath/check/parity-identity-simple-cycle-arc-orientation-length-three-fixed-interior-joint）。",
        "この組合せを一般式の候補から除く。語長一・二のどちらの局在制約が単独で障害になるか、証拠の台が最小かは判定していない。",
        "結果はこの有限鍵集合に限られ、一般の辺長の命題と Lean 二版は未追加である。",
      ]),
      paragraph([
        "語長二の局在制約を外し、語長一の局在形と語長三の固定非切断項だけを同時に課す系は可解だった。",
        "語長二を含む他の語長と閉路型の値は自由未知数のままである。一辺二・三の既存 ",
        math(String.raw`7{,}085`), " 鍵に対する系は ", math(String.raw`10{,}378`), " 行・",
        math(String.raw`11{,}698`), " 未知数で、係数行列と拡大係数行列の階数はともに ",
        math(String.raw`10{,}011`), " だった。プログラミングによる検証で全鍵の復元を確認し、解を保存した",
        "（sagemath/check/parity-identity-simple-cycle-arc-orientation-length-one-three-fixed-interior）。",
        "一解の切断旗を含む積は語長一で ", math(String.raw`122`), " 項、語長三で ",
        math(String.raw`242`), " 項であり、項数の最小性と係数の一意性は主張しない。",
        "従って語長一の局在形だけは語長三の固定項と両立する。語長二の局在条件を戻すと前回の非可解な系になる。",
        "次は逆に語長一の制約を外し、語長二の局在形と語長三の固定項だけが両立するかを判定する。",
        "結果はこの有限鍵集合に限られ、一般の辺長の命題と Lean 二版は未追加である。",
      ]),
      paragraph([
        "語長一の制約を外し、語長二の局在形と語長三の固定非切断項だけを課す系も可解だった。",
        "語長一を含む他の語長と閉路型の値は自由未知数であり、二つの語長には別々の係数を許す。",
        "一辺二・三の既存 ", math(String.raw`7{,}085`), " 鍵に対する系は ",
        math(String.raw`10{,}971`), " 行・", math(String.raw`12{,}008`), " 未知数で、両階数は ",
        math(String.raw`10{,}625`), " だった。プログラミングによる検証で全鍵の復元を確認し、解を保存した",
        "（sagemath/check/parity-identity-simple-cycle-arc-orientation-length-two-three-fixed-interior）。",
        "一解の切断旗を含む積は語長二で ", math(String.raw`304`), " 項、語長三で ",
        math(String.raw`197`), " 項であり、最小性と一意性は主張しない。",
        "既存の語長一・二だけ、語長一・三だけの可解性と合わせ、三条件はどの二つも両立し、三つを同時に課す場合だけ両立しない。",
        "別々の系で得た解の同一性は主張しない。次は語長一の局在形と語長三の固定項を保ち、語長二には非切断項も含む純二次式を許した単一系の可解性を判定する。",
        "結果はこの有限鍵集合に限られ、一般の辺長の命題と Lean 二版は未追加である。",
      ]),
      paragraph([
        "語長一の切断旗局在と語長三の固定非切断項を保つ限り、語長二に非切断項も含む全ての純二次項を許しても、単一系は非可解だった。",
        "三語長の定数項と一次項は零とし、係数は語長ごとに独立、他の語長と閉路型の値は自由未知数に保った。",
        "一辺二・三の既存 ", math(String.raw`7{,}085`), " 鍵に対する系は ",
        math(String.raw`12{,}220`), " 行・", math(String.raw`13{,}238`), " 未知数で、係数行列の階数は ",
        math(String.raw`11{,}826`), "、拡大係数行列の階数は ", math(String.raw`11{,}827`), " だった",
        "（sagemath/check/parity-identity-simple-cycle-arc-orientation-length-two-pure-quadratic-joint）。",
        "プログラミングによる検証で、鍵の式 ", math(String.raw`1{,}003`), " 本と追加制約 ",
        math(String.raw`2{,}094`), " 本を足すと左辺が零、右辺が一になる証拠を保存し照合した。台の最小性は主張しない。",
        "従って語長二の非切断項を解放するだけでは障害を除けない。語長二単独の二次式の非存在は結論しない。",
        "次は語長三の固定項を保ち、語長一・二の両方に非切断項も含む純二次式を許した単一系を判定する。",
        "この有限鍵集合に限った結果であり、一般の辺長の命題と Lean 二版は未追加である。",
      ]),
    ],
  },
  {
    id: "note_kac_ward_dual_cell_component_archived",
    targets: ["claim_cell_set_boundary_coefficients"],
    title: { text: "不採用経路: 閉歩道を避ける双対辺の到達セル集合" },
    body: [
      paragraph(["本文のどの主定理の証明の閉包にも入らない（主定理から証明の引用をたどって届かない）ので、2026-12-04 の研究管理の決定に従い本文から移した。元の定義・主張と証明を保存する。Lean は lean/archive/kac-ward-unused-claims/、SageMath の検算は sagemath/archive/ に保管する。"]),
      paragraph(["元の定義「閉歩道を避けるセル間の双対一歩」:"]),

                        paragraph([
                          "任意の ", math(String.raw`L\ge1`), "、閉じた非後退辺列 ",
                          math(String.raw`\gamma=(\vec e_1,\ldots,\vec e_m)`), " を取る。セルの添字集合を ",
                          math(String.raw`\mathcal Q_L:=(\mathbb Z/L\mathbb Z)^2`), " とし、任意のセル ",
                          math(String.raw`p,q\in\mathcal Q_L`),
                          " について、辺を横断する双対一歩 ", math(String.raw`p\mathrel{D_\gamma}q`),
                          " を次で定める。辺の名前は ", ref("claim_edge_row_partition"),
                          "、基底辺は ", ref("def_oriented_edges"), " による。",
                        ]),
                        displayMath(String.raw`\begin{aligned}
p\mathrel{D_\gamma}q\quad\Longleftrightarrow\quad
&\exists i,j\in\mathbb Z/L\mathbb Z:\
  (\forall t\in I_m\ \operatorname{base}(\vec e_t)\ne n_{\mathrm h}(i,j))\ \land\
  \{p,q\}=\{(i,j),(i-1,j)\}\\
&\quad\lor\ \exists i,j\in\mathbb Z/L\mathbb Z:\
  (\forall t\in I_m\ \operatorname{base}(\vec e_t)\ne n_{\mathrm v}(i,j))\ \land\
  \{p,q\}=\{(i,j-1),(i,j)\}.
\end{aligned}`),
                        paragraph([
                          "ここで両端の集合の等号は両順序を許すという意味である。",
                          math(String.raw`L=1`), " で両側のセルが一致しても、横辺と縦辺は別々に判定する。",
                        ]),
                      
      paragraph(["元の定義「閉歩道を避けて到達できるセル集合」:"]),

                        paragraph([
                          "セル ", math(String.raw`p_0\in\mathcal Q_L`), " を選ぶ。",
                          "元の定義「閉歩道を避けるセル間の双対一歩」",
                          " の双対一歩を有限回つなぎ、零歩も許して ",
                          math(String.raw`p_0`), " から到達できるセルの集合を",
                        ]),
                        displayMath(String.raw`S_\gamma(p_0):=\{q\in\mathcal Q_L\mid
\exists k\in\mathbb N\ \exists c:\{0,\ldots,k\}\to\mathcal Q_L:\
c(0)=p_0,\ c(k)=q,\ \forall t\in\mathbb N\ (t<k\Rightarrow c(t)\mathrel{D_\gamma}c(t+1))\}`),
                        paragraph(["と定める。添字 ", math(String.raw`p_0`), " は選んだ始点を表す。", math(String.raw`\mathcal Q_L`), " は有限なので ", math(String.raw`S_\gamma(p_0)`), " も有限である。"]),
                      
      paragraph(["元の主張「双対一歩で到達できるセル集合は一歩で閉じる」:"]),

                      paragraph([
                        "任意の ", math(String.raw`p_0\in\mathcal Q_L`), "、",
                        math(String.raw`p\in S_\gamma(p_0)`), "、",
                        math(String.raw`q\in\mathcal Q_L`), " について、",
                        math(String.raw`p\mathrel{D_\gamma}q`), " ならば ",
                        math(String.raw`q\in S_\gamma(p_0)`), " である。",
                      ]),
                    
      paragraph(["元の証明:"]),

                      paragraph([
                        math(String.raw`p\in S_\gamma(p_0)`), " と ",
                        math(String.raw`p\mathrel{D_\gamma}q`), " を仮定する。",
                        "到達路の末尾にこの一歩を足せば ",
                        math(String.raw`q\in S_\gamma(p_0)`), " である（", "元の定義「閉歩道を避けて到達できるセル集合」", "）。",
                        "対偶として、集合の外への双対一歩は存在しない。",
                        "有限セルと有限路の操作だけを用い、実数体と複素数体は現れない。",
                      ]),
                    
      paragraph(["元の主張「双対一歩で閉じた真のセル集合は非連結性を与える」:"]),

                      paragraph([
                        "任意の ", math(String.raw`L\ge1`), "、閉じた非後退辺列 ",
                        math(String.raw`\gamma`), "、セル集合 ", math(String.raw`S\subseteq\mathcal Q_L`),
                        " とセル ", math(String.raw`p_0\in S`), " を取る。任意の ",
                        math(String.raw`p\in S`), " と ", math(String.raw`q\in\mathcal Q_L`),
                        " について ", math(String.raw`p\mathrel{D_\gamma}q\Rightarrow q\in S`),
                        " と仮定する。さらに ", math(String.raw`q_0\in\mathcal Q_L\setminus S`),
                        " を取る。このとき ", math(String.raw`S_\gamma(p_0)\ne\mathcal Q_L`), " である。",
                      ]),
                    
      paragraph(["元の証明:"]),

                      paragraph([
                        "元の定義「閉歩道を避けて到達できるセル集合」", " の到達路の長さ ",
                        math(String.raw`k\in\mathbb N`), " について帰納する。零歩では到達セルは ",
                        math(String.raw`p_0\in S`), " である。", math(String.raw`k`),
                        " 歩後のセルが ", math(String.raw`S`), " に属するなら、仮定した一歩の閉性により ",
                        math(String.raw`k+1`), " 歩後のセルも ", math(String.raw`S`),
                        " に属する。従って ", math(String.raw`S_\gamma(p_0)\subseteq S`),
                        " となる。", math(String.raw`q_0\notin S`), " なら ",
                        math(String.raw`q_0\notin S_\gamma(p_0)`),
                        " なので、到達集合は全セル集合と等しくない。有限路と集合の包含だけを使う。",
                      ]),
                    
    ],
  },
  {
    id: "note_kac_ward_single_cell_standard_dual_height_seam_archived",
    targets: ["def_standard_dual_height"],
    title: { text: "不採用経路: 辺長一の標準双対路の切断線一歩" },
    body: [
      paragraph(["本文のどの主定理の証明の閉包にも入らない（主定理から証明の引用をたどって届かない）ので、2026-12-04 の研究管理の決定に従い本文から移した。元の主張と証明を保存する。Lean は lean/archive/kac-ward-unused-claims/、SageMath の検算は sagemath/archive/ に保管する。"]),
      paragraph(["元の主張「辺長一の標準双対路の切断線一歩」:"]),

                      paragraph(["辺長 ", math(String.raw`L=1`), " の閉じた非後退辺列 ", math(String.raw`\gamma`),
                        " を取り、横・縦切断線偶奇 ", math(String.raw`h(\gamma)=v(\gamma)=0`),
                        " とする（", ref("def_closed_nonbacktracking_walk"), "、", ref("def_edge_sequence_seam_parities"), "）。",
                        "唯一のセルの高さ ", math(String.raw`f_\gamma(0,0)\in\{0,1\}`),
                        " と、横・縦の基底辺の通過偶奇について（", ref("def_standard_dual_height"), "、",
                        ref("def_walk_base_edge_parity"), "）、"]),
                      displayMath(String.raw`N_\gamma(n_{\mathrm h}(0,0))=N_\gamma(n_{\mathrm v}(0,0))=0`),
                      paragraph(["が成り立ち、切断線を越える両方向の一歩は同じセルへ戻る。すなわち "]),
                      displayMath(String.raw`f_\gamma(0,0)=\bigl(f_\gamma(0,0)+N_\gamma(n_{\mathrm h}(0,0))\bigr)\bmod2
=\bigl(f_\gamma(0,0)+N_\gamma(n_{\mathrm v}(0,0))\bigr)\bmod2`),
                      paragraph(["であり、どちらの方向でも高さは変わらない。"]),
                    
      paragraph(["元の証明:"]),

                      paragraph(["辺長一では各方向の全周は対応する基底辺一つからなる。",
                        ref("claim_closed_walk_horizontal_column_parity_zero"), " と ",
                        ref("claim_closed_walk_vertical_row_parity_zero"), " を唯一の列・行に適用すると、"]),
                      displayMath(String.raw`\begin{aligned}
N_\gamma(n_{\mathrm h}(0,0))
&=\left(\sum_{r=0}^{0}N_\gamma(n_{\mathrm h}(r,0))\right)\bmod2
&&\bigl(\because\ \blkref{def_walk_base_edge_parity}\text{ と一項の和}\bigr)\\
&=0&&\bigl(\because\ \blkref{claim_closed_walk_horizontal_column_parity_zero}\bigr)\\
N_\gamma(n_{\mathrm v}(0,0))
&=\left(\sum_{c=0}^{0}N_\gamma(n_{\mathrm v}(0,c))\right)\bmod2
&&\bigl(\because\ \blkref{def_walk_base_edge_parity}\text{ と一項の和}\bigr)\\
&=0&&\bigl(\because\ \blkref{claim_closed_walk_vertical_row_parity_zero}\bigr)
\end{aligned}`),
                      paragraph(["唯一のセルの高さは空和で零である（", ref("def_standard_dual_height"), "）。",
                        "横・縦の通過偶奇の零をそれぞれ代入すると、"]),
                      displayMath(String.raw`\begin{aligned}
\bigl(f_\gamma(0,0)+N_\gamma(n_{\mathrm h}(0,0))\bigr)\bmod2
&=f_\gamma(0,0)\bmod2&&\bigl(\because\ \text{上の横辺の零}\bigr)\\
&=f_\gamma(0,0)&&\bigl(\because\ \blkref{def_standard_dual_height}\bigr)\\
\bigl(f_\gamma(0,0)+N_\gamma(n_{\mathrm v}(0,0))\bigr)\bmod2
&=f_\gamma(0,0)\bmod2&&\bigl(\because\ \text{上の縦辺の零}\bigr)\\
&=f_\gamma(0,0)&&\bigl(\because\ \blkref{def_standard_dual_height}\bigr)
\end{aligned}`),
                    
    ],
  },
  {
    id: "note_kac_ward_walk_equals_cell_boundary_winding_zero_archived",
    targets: ["def_signed_edge_coefficient"],
    title: { text: "不採用経路: 境界鎖と係数が一致する閉歩道の巻き付き" },
    body: [
      paragraph(["本文のどの主定理の証明の閉包にも入らない（主定理から証明の引用をたどって届かない）ので、2026-12-04 の研究管理の決定に従い本文から移した。元の主張と証明を保存する。Lean は lean/archive/kac-ward-unused-claims/、SageMath の検算は sagemath/archive/ に保管する。"]),
      paragraph(["元の主張「境界鎖と係数が一致する閉歩道の巻き付きは零である」:"]),

                      paragraph([
                        "任意の ", math(String.raw`L\ge1`), "、閉じた非後退辺列 ",
                        math(String.raw`\gamma=(\vec e_1,\ldots,\vec e_m)`), "（",
                        ref("def_closed_nonbacktracking_walk"), "）、有限セル集合 ",
                        math(String.raw`S\subset(\mathbb Z/L\mathbb Z)^2`), " について、",
                        "すべての ", math(String.raw`e\in E_L`), " で ",
                        math(String.raw`[\gamma]_e=[\partial_\square S]_e`), " ならば、",
                      ]),
                      displayMath(String.raw`w_{\mathrm h}(\gamma)=0,\qquad w_{\mathrm v}(\gamma)=0\quad\text{in }\mathbb Z`),
                      paragraph([
                        "が成り立つ。係数は ", ref("def_signed_edge_coefficient"),
                        "、巻き付き数は ", ref("def_directed_winding_numbers"), " による。",
                        "閉路が実際にあるセル集合の境界と一致することは、この主張の仮定である。",
                      ]),
                    
      paragraph(["元の証明:"]),

                      paragraph([
                        "任意の辺 ", math(String.raw`e\in E_L`), " と向き付き辺 ",
                        math(String.raw`\vec f\in\vec E_L`), " について、",
                        "横・縦切断線指示値は向きに依存せず基底辺だけで決まる（",
                        ref("def_seam_parities"), "）。有限和を辺ごとに集めると、横方向は",
                      ]),
                      displayMath(String.raw`\begin{aligned}
w_{\mathrm h}(\gamma)
&=\sum_{t=1}^{m}c_{\mathrm h}(\vec e_t)(1-2d(\vec e_t))
&&\bigl(\because\ \blkref{def_directed_winding_numbers}\bigr)\\
&=\sum_{e\in E_L}[\gamma]_e\,c_{\mathrm h}(e,0)
&&\bigl(\because\ \blkref{def_signed_edge_coefficient}\text{ と有限和の再添字付け}\bigr)\\
&=\sum_{e\in E_L}[\partial_\square S]_e\,c_{\mathrm h}(e,0)
&&\bigl(\because\ [\gamma]_e=[\partial_\square S]_e\text{ を各辺へ適用}\bigr)\\
&=\sum_{\vec f\in\partial_\square S}c_{\mathrm h}(\vec f)(1-2d(\vec f))
&&\bigl(\because\ \blkref{def_signed_edge_coefficient}\text{ と有限和の再添字付け}\bigr)\\
&=0
&&\bigl(\because\ \blkref{claim_finite_cell_set_boundary_winding_zero}\bigr)
\end{aligned}`),
                      paragraph(["である。縦方向は同じ有限和を縦切断線指示値で評価する。"]),
                      displayMath(String.raw`\begin{aligned}
w_{\mathrm v}(\gamma)
&=\sum_{t=1}^{m}c_{\mathrm v}(\vec e_t)(1-2d(\vec e_t))
&&\bigl(\because\ \blkref{def_directed_winding_numbers}\bigr)\\
&=\sum_{e\in E_L}[\gamma]_e\,c_{\mathrm v}(e,0)
&&\bigl(\because\ \blkref{def_signed_edge_coefficient}\text{ と有限和の再添字付け}\bigr)\\
&=\sum_{e\in E_L}[\partial_\square S]_e\,c_{\mathrm v}(e,0)
&&\bigl(\because\ [\gamma]_e=[\partial_\square S]_e\text{ を各辺へ適用}\bigr)\\
&=\sum_{\vec f\in\partial_\square S}c_{\mathrm v}(\vec f)(1-2d(\vec f))
&&\bigl(\because\ \blkref{def_signed_edge_coefficient}\text{ と有限和の再添字付け}\bigr)\\
&=0
&&\bigl(\because\ \blkref{claim_finite_cell_set_boundary_winding_zero}\bigr)
\end{aligned}`),
                      paragraph(["有限集合の整数係数と有限和だけを用い、実数体も複素数体も現れない。"]),
                    
    ],
  },
  {
    id: "note_kac_ward_closed_walk_rotation_phase_sign_archived",
    targets: ["def_closed_walk_rotation_number"],
    title: { text: "不採用経路: 閉歩道の回転位相積の符号と横断のない反例" },
    body: [
      paragraph(["本文のどの主定理の証明の閉包にも入らない（主定理から証明の引用をたどって届かない）ので、2026-12-04 の研究管理の決定に従い本文から移した。元の二つの主張と証明を保存する。Lean は lean/archive/kac-ward-unused-claims/、SageMath の検算は sagemath/archive/ に保管する。"]),
      paragraph(["元の主張「閉歩道の回転位相積は回転数の符号である」:"]),

                        paragraph([
                          "任意の閉じた非後退辺列 ", math(String.raw`\gamma=(\vec e_1,\ldots,\vec e_m)`),
                          " について、", math(String.raw`\overline{\mathbb Q}`), " の等式",
                        ]),
                        displayMath(String.raw`\left(\prod_{k=1}^{m-1}\rho(\vec e_k,\vec e_{k+1})\right)
\rho(\vec e_m,\vec e_1)=(-1)^{\operatorname{rot}(\gamma)}`),
                        paragraph(["が成り立つ。左辺は閉歩道の全接続の回転位相積である。"]),
                      
      paragraph(["元の証明:"]),

                        displayMath(String.raw`\begin{aligned}
\left(\prod_{k=1}^{m-1}\rho(\vec e_k,\vec e_{k+1})\right)\rho(\vec e_m,\vec e_1)
&=\zeta_8^{\,t_{\circ}(\gamma)}
&&\bigl(\because\ \text{参照用ノートの元の主張「閉歩道の回転位相積は循環総回転数の冪である」}\bigr)\\
&=\zeta_8^{\,4\operatorname{rot}(\gamma)}
&&\bigl(\because\ \blkref{def_closed_walk_rotation_number}\bigr)\\
&=\left(\zeta_8^4\right)^{\operatorname{rot}(\gamma)}
&&\bigl(\because\ \overline{\mathbb Q}^{\times}\text{ の整数指数の積の法則}\bigr)\\
&=(-1)^{\operatorname{rot}(\gamma)}
&&\bigl(\because\ \zeta_8^4=-1\text{、}\blkref{def_rotation_phase}\bigr)
\end{aligned}`),
                        paragraph([
                          "全過程は代数的数の整数冪だけで閉じ、実数体も複素数体も現れない。トーラス上では、この符号を自己交差数だけで表す平面の式は成り立たず、巻き付き偶奇による補正が必要である。たとえば自己交差のない水平一周路は回転数 0 である。後続では補正項を明示して自己交差偶奇と比較する。",
                        ]),
                      
      paragraph(["元の主張「横断のない閉歩道にも単純閉路の符号公式への反例がある」:"]),

                      paragraph([
                        math(String.raw`L=2`), " とする。向き付き辺を ",
                        math(String.raw`n_{\mathrm h}(i,j,+),n_{\mathrm v}(i,j,+)`),
                        " とその反転 ", math(String.raw`n_{\mathrm h}(i,j,-),n_{\mathrm v}(i,j,-)`),
                        " で書く（", ref("def_oriented_edges"), "、", ref("def_edge_reversal"), "）。辺列",
                      ]),
                      displayMath(String.raw`\gamma_{\mathrm c}:=\bigl(
n_{\mathrm h}(0,0,+),n_{\mathrm h}(0,1,+),n_{\mathrm v}(0,0,+),
n_{\mathrm h}(1,0,+),n_{\mathrm h}(1,1,+),n_{\mathrm v}(0,0,-)
\bigr)`),
                      paragraph([
                        "は向き付き辺の重複を持たない閉じた非後退辺列であり、台の番号付き辺には重複がある。横断数は ",
                        math(String.raw`c(\gamma_{\mathrm c})=0`), "、切断線偶奇は ",
                        math(String.raw`(h(\gamma_{\mathrm c}),v(\gamma_{\mathrm c}))=(0,0)`),
                        "、回転数は ", math(String.raw`\operatorname{rot}(\gamma_{\mathrm c})=0`), " である。したがって",
                      ]),
                      displayMath(String.raw`\left(\prod_{k=1}^{5}\rho(\vec e_k,\vec e_{k+1})\right)
\rho(\vec e_6,\vec e_1)=1\ne-1=(-1)^{1+h(\gamma_{\mathrm c})+v(\gamma_{\mathrm c})+h(\gamma_{\mathrm c})v(\gamma_{\mathrm c})}`),
                      paragraph([
                        "である。ゆえに横断数が零であることだけから、単純閉路に成り立つ回転位相の符号表示を導いてはならない。",
                      ]),
                    
      paragraph(["元の証明:"]),

                      paragraph([
                        "始点を順に書くと ",
                        math(String.raw`(0,0),(0,1),(0,0),(1,0),(1,1),(1,0)`),
                        " であり、最後の辺の終点は ", math(String.raw`(0,0)`),
                        " である。隣り合う辺は同じ番号付き辺の反転対ではないので、",
                        ref("def_closed_nonbacktracking_walk"), " により閉じた非後退辺列である。六つの向き付き辺は相異なるが、第三項と第六項は同じ番号付き辺 ",
                        math(String.raw`n_{\mathrm v}(0,0)`), " の反転対である。",
                      ]),
                      paragraph([
                        "同じ頂点を二度通る二箇所では、いずれの通過も少なくとも一方が曲がる。したがって ",
                        ref("def_index_pair_crossing"), " の『二つの通過がともに直進する』という条件を満たす添字対はなく、",
                        math(String.raw`c(\gamma_{\mathrm c})=0`), " である（", ref("def_closed_walk_crossing_number"), "）。",
                      ]),
                      paragraph(["六つの接続の一歩の回転数は順に ", math(String.raw`0,1,-1,0,-1,1`), " なので、"]),
                      displayMath(String.raw`\begin{aligned}
t_{\circ}(\gamma_{\mathrm c})
&=0+1+(-1)+0+(-1)+1
&&\bigl(\because\ \blkref{def_cyclic_total_turning}\text{ と }\blkref{def_step_turning}\bigr)\\
&=0
&&\bigl(\because\ \mathbb Z\text{ の加法}\bigr),\\
\operatorname{rot}(\gamma_{\mathrm c})
&=t_{\circ}(\gamma_{\mathrm c})/4
&&\bigl(\because\ \blkref{def_closed_walk_rotation_number}\bigr)\\
&=0
&&\bigl(\because\ 0/4=0\text{ in }\mathbb Z\bigr).
\end{aligned}`),
                      paragraph([
                        "横の切断線を横切るのは二番目と五番目の辺だけであり（", math(String.raw`s(j)=1=L-1`),
                        " の横辺）、縦の切断線を横切る辺は無い（二つの縦辺はいずれも ", math(String.raw`s(i)=0\ne L-1`),
                        "）。よって二つの偶奇は次の通りである。",
                      ]),
                      displayMath(String.raw`\begin{aligned}
h(\gamma_{\mathrm c})
&=(0+1+0+0+1+0)\bmod2
&&\bigl(\because\ \blkref{def_edge_sequence_seam_parities}\bigr)\\
&=0
&&\bigl(\because\ 2\bmod2=0\bigr),\\
v(\gamma_{\mathrm c})
&=(0+0+0+0+0+0)\bmod2
&&\bigl(\because\ \blkref{def_edge_sequence_seam_parities}\bigr)\\
&=0
&&\bigl(\because\ 0\bmod2=0\bigr).
\end{aligned}`),
                      paragraph(["従って"]),
                      displayMath(String.raw`\begin{aligned}
\left(\prod_{k=1}^{5}\rho(\vec e_k,\vec e_{k+1})\right)\rho(\vec e_6,\vec e_1)
&=(-1)^{\operatorname{rot}(\gamma_{\mathrm c})}
&&\bigl(\because\ \text{元の主張「閉歩道の回転位相積は回転数の符号である」}\bigr)\\
&=(-1)^0
&&\bigl(\because\ \operatorname{rot}(\gamma_{\mathrm c})=0\bigr)\\
&=1
&&\bigl(\because\ \overline{\mathbb Q}\text{ の零乗}\bigr)\\
&\ne-1
&&\bigl(\because\ \overline{\mathbb Q}\text{ の標数は }0\bigr)\\
&=(-1)^{1+0+0+0\cdot0}
&&\bigl(\because\ (-1)^1=-1\bigr).
\end{aligned}`),
                      paragraph([
                        "となる。反例の原因は横断ではなく、二つの頂点で曲がる通過どうしが接していることである。全計算は有限トーラス、整数、代数的数だけで閉じ、実数体も複素数体も現れない。",
                      ]),
                    
    ],
  },
  {
    id: "note_kac_ward_claim_signed_even_subgraph_duality_sign_archived",
    targets: ["claim_signed_even_subgraph_duality_up_to_sign"],
    title: { text: "不採用経路: 自己双対変換の符号の確定" },
    body: [
      paragraph(["どの証明もこの符号の確定を引かないので本文に置かない。元の主張と証明を保存する。"]),
      paragraph(["元の主張:"]),

                  paragraph([
                    "辺長 ", math(String.raw`L\in\mathbb N_{\ge1}`), " とスピン構造 ",
                    math(String.raw`(a,b)\in\mathcal S`), " を任意に取り、",
                    math(String.raw`N:=L^2`), " と置く。",
                    ref("claim_signed_even_subgraph_duality_up_to_sign"), " の符号は",
                  ]),
                  displayMath(String.raw`\epsilon_L^{a,b}=\begin{cases}-1&((a,b)=(0,0)),\\1&((a,b)\ne(0,0))\end{cases}`),
                  paragraph(["である。従って、係数を ", math(String.raw`\overline{\mathbb Q}`), " に送った多項式について"]),
                  displayMath(String.raw`(1+x)^{2N}Q_L^{a,b}(\mathrm{KW}(x))=\epsilon_L^{a,b}2^NQ_L^{a,b}(x)\quad\text{in }\overline{\mathbb Q}[x].`),
                  paragraph(["実数体・複素数体は使わない。"]),
      paragraph(["元の証明:"]),

                  paragraph([
                    "まず ", math(String.raw`(a,b)\ne(0,0)`), " とする。臨界点 ",
                    math(String.raw`x_c\in\overline{\mathbb Q}`), " は ", ref("def_critical_point"),
                    " により定まり、", math(String.raw`x_c^2+2x_c-1=0`), "、",
                    math(String.raw`\mathrm{KW}(x_c)=x_c`), " および ",
                    math(String.raw`(1+x_c)^2=2`), " は ", ref("def_critical_point"), " に従う。",
                    math(String.raw`x_c=0`), " なら ", math(String.raw`x_c^2+2x_c-1=-1\ne0`),
                    " となるので ", math(String.raw`x_c\ne0`), " である。",
                    math(String.raw`x_c^2=1`), " なら",
                  ]),
                  displayMath(String.raw`\begin{aligned}
2x_c
&=(x_c^2+2x_c-1)-(x_c^2-1)
&&\bigl(\because\ \overline{\mathbb Q}\text{ の四則}\bigr)\\
&=0-0
&&\bigl(\because\ x_c^2+2x_c-1=0,\ x_c^2=1\bigr)\\
&=0
&&\bigl(\because\ \overline{\mathbb Q}\text{ の四則}\bigr)
\end{aligned}`),
                  paragraph([
                    "となり ", math(String.raw`x_c=0`), " に戻って矛盾するので、",
                    math(String.raw`x_c^2\ne1`), " である。従って ",
                    math(String.raw`\overline{\mathbb Q}`), " は体なので ",
                    math(String.raw`x_c(1-x_c^2)\ne0`), " である。",
                    "任意の ", math(String.raw`(\varpi,\varsigma)\in\mathcal U_a\times\mathcal W_b`),
                    " を取る。", ref("claim_twisted_modes_are_double_roots"), " により ",
                    math(String.raw`\varpi,\varsigma\in\mu_{2L}`), " であり、",
                    math(String.raw`2L\in\mathbb N_{\ge1}`), " である。",
                    ref("def_real_closed_subfield"), " の一意表示により ",
                    math(String.raw`\varpi=\alpha+\beta\omega`), "、",
                    math(String.raw`\varsigma=\gamma+\delta\omega`), " と書ける（",
                    math(String.raw`\alpha,\beta,\gamma,\delta\in R`), "）。",
                    ref("claim_root_of_unity_inverse_is_real_closed_conjugate"),
                    " を指数 ", math(String.raw`2L`), " で二つのモードへ適用すると",
                  ]),
                  displayMath(String.raw`\alpha^2+\beta^2=1,\quad\varpi^{-1}=\alpha-\beta\omega,\qquad
\gamma^2+\delta^2=1,\quad\varsigma^{-1}=\gamma-\delta\omega.`),
                  paragraph([
                    ref("claim_real_closed_sum_of_two_squares_is_square"), " により、",
                    math(String.raw`(1-\alpha)^2+\beta^2=c_\varpi\cdot c_\varpi`), " と ",
                    math(String.raw`(1-\gamma)^2+\delta^2=c_\varsigma\cdot c_\varsigma`),
                    " を満たす ", math(String.raw`c_\varpi,c_\varsigma\in R`), " を取る。",
                  ]),
                  displayMath(String.raw`\begin{aligned}
2-\varpi-\varpi^{-1}
&=2-(\alpha+\beta\omega)-(\alpha-\beta\omega)
&&\bigl(\because\ \varpi\text{ の表示と }\blkref{claim_root_of_unity_inverse_is_real_closed_conjugate}\bigr)\\
&=2-2\alpha
&&\bigl(\because\ \overline{\mathbb Q}\text{ の加法}\bigr)\\
&=1-2\alpha+(\alpha^2+\beta^2)
&&\bigl(\because\ \alpha^2+\beta^2=1\bigr)\\
&=(1-\alpha)^2+\beta^2
&&\bigl(\because\ R\text{ の分配律}\bigr)\\
&=c_\varpi\cdot c_\varpi
&&\bigl(\because\ c_\varpi\text{ の取り方}\bigr),\\[4pt]
2-\varsigma-\varsigma^{-1}
&=2-(\gamma+\delta\omega)-(\gamma-\delta\omega)
&&\bigl(\because\ \varsigma\text{ の表示と }\blkref{claim_root_of_unity_inverse_is_real_closed_conjugate}\bigr)\\
&=2-2\gamma
&&\bigl(\because\ \overline{\mathbb Q}\text{ の加法}\bigr)\\
&=1-2\gamma+(\gamma^2+\delta^2)
&&\bigl(\because\ \gamma^2+\delta^2=1\bigr)\\
&=(1-\gamma)^2+\delta^2
&&\bigl(\because\ R\text{ の分配律}\bigr)\\
&=c_\varsigma\cdot c_\varsigma
&&\bigl(\because\ c_\varsigma\text{ の取り方}\bigr),\\[4pt]
\Delta(x_c;\varpi,\varsigma)
&=(x_c^2+2x_c-1)^2+x_c(1-x_c^2)\bigl((2-\varpi-\varpi^{-1})+(2-\varsigma-\varsigma^{-1})\bigr)
&&\bigl(\because\ \blkref{claim_dispersion_positive_decomposition}\bigr)\\
&=x_c(1-x_c^2)\bigl((2-\varpi-\varpi^{-1})+(2-\varsigma-\varsigma^{-1})\bigr)
&&\bigl(\because\ x_c^2+2x_c-1=0,\ \blkref{def_critical_point}\bigr)\\
&=x_c(1-x_c^2)\bigl(c_\varpi\cdot c_\varpi+c_\varsigma\cdot c_\varsigma\bigr)
&&\bigl(\because\ \text{上の二つの等式}\bigr).
\end{aligned}`),
                  paragraph([
                    "仮に ", math(String.raw`\Delta(x_c;\varpi,\varsigma)=0`), " とする。",
                    math(String.raw`x_c(1-x_c^2)\ne0`), " なので ",
                    math(String.raw`c_\varpi\cdot c_\varpi+c_\varsigma\cdot c_\varsigma=0`),
                    " であり、", ref("claim_real_closed_sum_of_two_squares_zero"), " により ",
                    math(String.raw`c_\varpi=c_\varsigma=0`), " である。すると ",
                    math(String.raw`(1-\alpha)^2+\beta^2=0\cdot0=0`), " なので、",
                    ref("claim_real_closed_sum_of_two_squares_zero"), " を ",
                    math(String.raw`1-\alpha,\beta\in R`), " へ適用して ",
                    math(String.raw`\alpha=1`), "、", math(String.raw`\beta=0`), "、従って ",
                    math(String.raw`\varpi=1+0\cdot\omega=1`), " である。同様に ",
                    math(String.raw`\varsigma=1`), " である。しかし ",
                    math(String.raw`(a,b)\ne(0,0)`), " なので ",
                    ref("def_horizontal_twisted_modes"), " と ", ref("def_vertical_twisted_modes"),
                    " により ", math(String.raw`(1,1)\notin\mathcal U_a\times\mathcal W_b`),
                    " である（", math(String.raw`1^L=1\ne-1`), "）。ゆえに各分散因子は零でない。",
                    ref("claim_dispersion_mode_product"), " と ",
                    ref("claim_determinant_signed_even_subgraph_square"), " から",
                  ]),
                  displayMath(String.raw`\begin{aligned}
Q_L^{a,b}(x_c)^2
&=D_L^{a,b}(x_c)
&&\bigl(\because\ \blkref{claim_determinant_signed_even_subgraph_square}\bigr)\\
&=\prod_{(\varpi,\varsigma)\in\mathcal U_a\times\mathcal W_b}\Delta(x_c;\varpi,\varsigma)
&&\bigl(\because\ \blkref{claim_dispersion_mode_product}\bigr)\\
&\ne0
&&\bigl(\because\ \text{非零因子の有限積は非零}\bigr).
\end{aligned}`),
                  paragraph([
                    "従って ", math(String.raw`Q_L^{a,b}(x_c)\ne0`), " である。",
                    ref("claim_signed_even_subgraph_duality_up_to_sign"), " を ",
                    math(String.raw`x=x_c`), " で評価すると",
                  ]),
                  displayMath(String.raw`\begin{aligned}
2^NQ_L^{a,b}(x_c)
&=(1+x_c)^{2N}Q_L^{a,b}(\mathrm{KW}(x_c))
&&\bigl(\because\ (1+x_c)^2=2,\ \mathrm{KW}(x_c)=x_c\bigr)\\
&=\epsilon_L^{a,b}2^NQ_L^{a,b}(x_c)
&&\bigl(\because\ \blkref{claim_signed_even_subgraph_duality_up_to_sign}\bigr).
\end{aligned}`),
                  displayMath(String.raw`\begin{aligned}
\epsilon_L^{a,b}
&=\frac{\epsilon_L^{a,b}2^NQ_L^{a,b}(x_c)}{2^NQ_L^{a,b}(x_c)}
&&\bigl(\because\ Q_L^{a,b}(x_c)\ne0,\ 2^N\ne0\bigr)\\
&=\frac{2^NQ_L^{a,b}(x_c)}{2^NQ_L^{a,b}(x_c)}
&&\bigl(\because\ \text{直前の等式}\bigr)\\
&=1
&&\bigl(\because\ Q_L^{a,b}(x_c)\ne0,\ 2^N\ne0\bigr).
\end{aligned}`),
                  paragraph([
                    "次に ", math(String.raw`(a,b)=(0,0)`), " とする。",
                    ref("def_signed_even_subgraph_polynomial"), " より、空の偶部分グラフだけが定数項へ寄与し、",
                    math(String.raw`Q_L^{a,b}(0)=1`), " は四つのスピン構造すべてで成り立つ。",
                    "上の三つの符号と ", ref("claim_signed_even_subgraph_duality_up_to_sign"),
                    " を ", math(String.raw`x=0`), " で評価すると、非自明な三つの ",
                    math(String.raw`(a,b)`), " について ", math(String.raw`Q_L^{a,b}(1)=2^N`), " である。",
                    ref("claim_finite_torus_polynomial"), "、", ref("claim_coefficient_representation"),
                    " と ", ref("claim_coefficient_sum"), " により",
                  ]),
                  displayMath(String.raw`\begin{aligned}
Q_L^{0,0}(1)
&=2Z_L(1)-\sum_{(a,b)\in\mathcal S\setminus\{(0,0)\}}Q_L^{a,b}(1)
&&\bigl(\because\ \blkref{claim_finite_torus_polynomial}\bigr)\\
&=2\cdot2^N-3\cdot2^N
&&\bigl(\because\ \blkref{claim_coefficient_representation},\ \blkref{claim_coefficient_sum}\text{ と上の三つの評価}\bigr)\\
&=-2^N
&&\bigl(\because\ \mathbb Z\text{ の四則}\bigr)
\end{aligned}`),
                  paragraph([
                    "一方、", ref("claim_signed_even_subgraph_duality_up_to_sign"),
                    " を ", math(String.raw`x=0`), "、", math(String.raw`(a,b)=(0,0)`),
                    " で評価すると",
                  ]),
                  displayMath(String.raw`\begin{aligned}
Q_L^{0,0}(1)
&=(1+0)^{2N}Q_L^{0,0}(\mathrm{KW}(0))
&&\bigl(\because\ \mathrm{KW}(0)=1,\ \blkref{def_kw_dual_transform}\bigr)\\
&=\epsilon_L^{0,0}2^NQ_L^{0,0}(0)
&&\bigl(\because\ \blkref{claim_signed_even_subgraph_duality_up_to_sign}\bigr)\\
&=\epsilon_L^{0,0}2^N
&&\bigl(\because\ Q_L^{0,0}(0)=1,\ \blkref{def_signed_even_subgraph_polynomial}\bigr)
\end{aligned}`),
                  displayMath(String.raw`\begin{aligned}
\epsilon_L^{0,0}
&=\frac{Q_L^{0,0}(1)}{2^N}
&&\bigl(\because\ Q_L^{0,0}(1)=\epsilon_L^{0,0}2^N,\ 2^N\ne0,\ \blkref{claim_signed_even_subgraph_duality_up_to_sign}\bigr)\\
&=-1
&&\bigl(\because\ Q_L^{0,0}(1)=-2^N,\ 2^N\ne0,\ \blkref{claim_finite_torus_polynomial},\ \blkref{claim_coefficient_representation},\ \blkref{claim_coefficient_sum}\bigr)
\end{aligned}`),
    ],
  },
  {
    id: "note_kac_ward_claim_tagged_difference_orbit_separation_archived",
    targets: ["claim_tagged_difference_active_mate_restrictions"],
    title: { text: "不採用経路: 交互二歩の二つの軌道の分離" },
    body: [
      paragraph(["どの証明も交互二歩の軌道の分離を引かないので本文に置かない。元の主張と証明を保存する。"]),
      paragraph(["元の主張:"]),

                      paragraph([ref("claim_tagged_difference_active_mate_restrictions"), " の活動点 ", math(String.raw`\vec e\in V_{\mathcal A}`), " と二歩置換 ", math(String.raw`F_{\mathcal A}`), " について、"]),
                      displayMath(String.raw`\operatorname{Orb}_{F_{\mathcal A}}(\vec e)\cap\operatorname{Orb}_{F_{\mathcal A}}(m_D(\vec e))=\varnothing.`),
                      paragraph(["軌道は ", ref("def_finite_permutation_orbit"), " の意味である。辺長一で長短の対の端点が一致しても、標識と二歩の順序は保持する。"]),
      paragraph(["元の証明:"]),

                      paragraph([ref("claim_tagged_difference_active_mate_restrictions"), " の制限 ", math(String.raw`m_D^{\mathcal A},m_{\mathcal D_0}^{\mathcal A}`), " は、", math(String.raw`D`), " と基準完全マッチング ", math(String.raw`\mathcal D_0`), "（", ref("claim_reference_long_matching"), "）の相手写像を有限集合 ", math(String.raw`V_{\mathcal A}`), " へ制限したものである。", ref("claim_perfect_matching_involution"), " により各制限は不動点のない対合である。"]),
                      paragraph([ref("claim_tagged_difference_active_mate_restrictions"), " の定義から、その二対合の合成は ", math(String.raw`F_{\mathcal A}`), " である。よって ", ref("claim_matching_pair_orbit_separation"), " を第一の相手 ", math(String.raw`m_D^{\mathcal A}`), "、第二の相手 ", math(String.raw`m_{\mathcal D_0}^{\mathcal A}`), " に適用すると、", math(String.raw`m_D^{\mathcal A}(\vec e)=m_D(\vec e)`), " だから表示した空共通部分を得る。使った集合は有限であり、実数体と複素数体は現れない。"]),
    ],
  },
  {
    id: "note_kac_ward_claim_tagged_matching_short_pair_count_archived",
    targets: ["claim_tagged_matching_even_complement"],
    title: { text: "不採用経路: 短い標識の対の個数" },
    body: [
      paragraph(["どの証明も短い標識の対の個数を引かないので本文に置かない。元の主張と証明を保存する。"]),
      paragraph(["元の主張:"]),

                      paragraph([ref("claim_tagged_matching_expansion"), " の標識付き完全マッチング ", math(String.raw`(D,T)`), " を取り、その項が零でないとする。", math(String.raw`T`), " は短い標識の対の集合であり、", ref("def_tagged_matching_complement_edges"), " の補辺は ", math(String.raw`P(D,T)\subseteq E_L`), " である。このとき自然数として"]),
                      displayMath(String.raw`|T|=|P(D,T)|`),
                      paragraph(["が成り立つ。"]),
      paragraph(["元の証明:"]),

                      paragraph(["補辺の各辺には端点番号 ", math(String.raw`0,1`), " による二つの向きがある。", ref("claim_perfect_matching_enumeration_complete"), " の完全列挙により、各向き付き辺は ", math(String.raw`D`), " のただ一つの昇順対 ", math(String.raw`r=(\vec e,\vec f)\in E_D`), " に現れる。この対の寄与を ", math(String.raw`c(r):=[p(\vec e)\in P(D,T)]+[p(\vec f)\in P(D,T)]\in\mathbb N`), " と置く（", math(String.raw`p`), " は ", ref("def_oriented_edges"), " の台への射影、", math(String.raw`[\,\cdot\,]`), " は真なら一、偽なら零）。"]),
                      paragraph([math(String.raw`r\in E_D\setminus T`), " なら、", ref("claim_tagged_matching_nonzero_support"), " より ", math(String.raw`\vec f=\iota(\vec e)`), " であり、二つの向きの台は同じ辺で、そこに長い標識の対があるので ", ref("def_tagged_matching_complement_edges"), " より補辺に入らず、", math(String.raw`c(r)=0`), " である。", math(String.raw`r\in T`), " なら、", math(String.raw`\vec e`), " の台が補辺に入らないとすると、その台の長い標識の対が ", ref("claim_tagged_matching_nonzero_support"), " より ", math(String.raw`\vec e`), " を含み、", math(String.raw`\vec e`), " がただ一つの対に現れることに反する。", math(String.raw`\vec f`), " も同じなので ", math(String.raw`c(r)=2`), " である。したがって"]),
                      displayMath(String.raw`\begin{aligned}
2|P(D,T)|
&=\#\{(e,a)\in\vec E_L\mid e\in P(D,T)\}&&\bigl(\because\ \blkref{def_tagged_matching_complement_edges}\text{ と二つの端点番号}\bigr)\\
&=\sum_{r\in E_D}c(r)&&\bigl(\because\ \blkref{claim_perfect_matching_enumeration_complete}\text{ の完全列挙}\bigr)\\
&=\sum_{r\in T}2&&\bigl(\because\ \blkref{claim_tagged_matching_nonzero_support}\text{ と上の }c(r)\text{ の値}\bigr)\\
&=2|T|&&\bigl(\because\ \text{定数の有限和}\bigr).
\end{aligned}`),
                      displayMath(String.raw`|P(D,T)|=|T|\qquad\bigl(\because\ 2|P(D,T)|=2|T|\text{ と自然数の二倍の消去}\bigr)`),
                      paragraph(["辺長一でも同一の二元集合に長短の別の標識を付けて数え、二つの向きを区別するため、同じ計数が成り立つ。"]),
    ],
  },
  {
    id: "note_kac_ward_claim_tagged_difference_two_step_orbit_archived",
    targets: ["claim_tagged_difference_active_mate_restrictions"],
    title: { text: "不採用経路: 活動点上の交互二歩の周期軌道" },
    body: [
      paragraph(["どの証明も交互二歩の写像とその正の帰還を引かないので本文に置かない。元の主張の該当部分と証明を保存する。"]),
      paragraph(["写像 "]),
                      displayMath(String.raw`F_{\mathcal A}(\vec e):=m_{\mathcal D_0}^{\mathcal A}(m_D^{\mathcal A}(\vec e))\qquad(\vec e\in V_{\mathcal A})`),
                      paragraph(["を定める。", math(String.raw`F_{\mathcal A}:V_{\mathcal A}\to V_{\mathcal A}`), " は置換であり、各 ", math(String.raw`\vec e\in V_{\mathcal A}`), " について、ある ", math(String.raw`n\in\mathbb N_{\ge1}`), " が存在して ", math(String.raw`F_{\mathcal A}^{[n]}(\vec e)=\vec e`), " となる。反復は ", ref("def_finite_map_iteration"), " による。長短の対が同じ二元集合を持つ辺長一でも、二つの相手写像を順に適用する。実数体と複素数体は現れない。"]),
      paragraph(["二写像の合成 ", math(String.raw`F_{\mathcal A}`), " の逆写像は ", math(String.raw`m_D^{\mathcal A}\circ m_{\mathcal D_0}^{\mathcal A}`), " であり、", math(String.raw`F_{\mathcal A}`), " は置換である。"]),
                      paragraph(["活動点集合は ", ref("def_tagged_difference_active_vertices"), " により有限集合 ", math(String.raw`\vec E_L`), " の部分集合である。", ref("claim_finite_permutation_positive_return"), " を置換 ", math(String.raw`F_{\mathcal A}`), " と始点 ", math(String.raw`\vec e`), " に適用し、正の帰還時刻 ", math(String.raw`n`), " を得る。長短の標識は二つの相手写像の適用順を定めるので、二元集合の一致によって二歩を消していない。"]),
    ],
  },
  {
    id: "note_kac_ward_claim_reference_matching_constant_term_archived",
    targets: ["claim_reference_matching_sign_and_long_contribution"],
    title: { text: "不採用経路: 基準マッチングの長い標識の項は一" },
    body: [
      paragraph(["どの証明も基準マッチングに長い標識を付けた項そのものの値を引かないので本文に置かない。元の主張の該当部分と証明を保存する。"]),
      paragraph([ref("claim_tagged_matching_expansion"), " のこの項を、昇順対集合 ", math(String.raw`E_{\mathcal D_0}`), " と符号因子 ", math(String.raw`c_{\mathcal D_0}`), " で"]),
                      displayMath(String.raw`M_{\mathcal D_0,\varnothing}(x):=c_{\mathcal D_0}(-1)^{|\varnothing|}
\left(\prod_{(\vec e,\vec f)\in E_{\mathcal D_0}\setminus\varnothing}\mathsf L_{\vec e,\vec f}\right)
\left(\prod_{(\vec e,\vec f)\in\varnothing}\mathsf S_{\vec e,\vec f}\right)\in\overline{\mathbb Q}[x]`),
      paragraph(["と置くと、", math(String.raw`M_{\mathcal D_0,\varnothing}(x)=1`), " である。"]),
                      paragraph([
                        "この項は短い標識を持たない。",
                        ref("def_qbar_polynomial_pfaffian"), " の符号因子は整数の符号を定数多項式へ送ったものである。有限積と符号の等号から",
                      ]),
                      displayMath(String.raw`\begin{aligned}
M_{\mathcal D_0,\varnothing}(x)
&=c_{\mathcal D_0}(-1)^{|\varnothing|}
\left(\prod_{(\vec e,\vec f)\in E_{\mathcal D_0}\setminus\varnothing}\mathsf L_{\vec e,\vec f}\right)
\left(\prod_{(\vec e,\vec f)\in\varnothing}\mathsf S_{\vec e,\vec f}\right)
&&\bigl(\because\ M_{\mathcal D_0,\varnothing}\text{ の定義}\bigr)\\
&=c_{\mathcal D_0}\prod_{e\in E_L}\mathsf L_{(e,0),(e,1)}
&&\bigl(\because\ \text{零乗と空積、上で求めた }E_{\mathcal D_0}\bigr)\\
&=C(\operatorname{sgn}(\mathcal D_0))
\prod_{e\in E_L}\mathsf L_{(e,0),(e,1)}
&&\bigl(\because\ \blkref{def_qbar_polynomial_pfaffian}\text{ の符号因子}\bigr)\\
&=1\cdot\prod_{e\in E_L}1
&&\bigl(\because\ \text{上の符号と長い寄与}\bigr)\\
&=1
&&\bigl(\because\ \text{有限積の単位元}\bigr)
\end{aligned}`),
    ],
  },
  {
    id: "note_kac_ward_claim_twisted_fourier_left_inverse_archived",
    targets: ["claim_twisted_fourier_right_inverse"],
    title: { text: "不採用経路: 双対 Fourier 行列から作った逆候補は左逆である" },
    body: [
      paragraph(["どの証明も左逆の等式を引かないので本文に置かない。正方行列では右逆から左逆が従う。元の主張と証明を保存する。"]),
      paragraph(["元の主張:"]),

                  paragraph([
                    "辺長 ", math(String.raw`L\in\mathbb N_{\ge1}`), "、スピン構造 ",
                    math(String.raw`(a,b)\in\mathcal S`), " と ", ref("claim_edge_mode_index_bijection"),
                    " の全単射 ", math(String.raw`\kappa:\vec E_L\to\mathcal M_{a,b}`),
                    " を任意に固定する。", ref("def_twisted_fourier_matrix"), " と ",
                    ref("def_dual_fourier_matrix_inverse_candidate"), " の ",
                    math(String.raw`\overline{\mathbb Q}`), " 係数行列について",
                  ]),
                  displayMath(String.raw`G^{a,b,\kappa}F^{a,b,\kappa}=I_{\vec E_L}`),
                  paragraph(["が成り立つ。実数体・複素数体は使わない。"]),
      paragraph(["元の証明:"]),

                  paragraph([
                    "任意の ", math(String.raw`\vec g,\vec h\in\vec E_L`), " を取る。",
                    math(String.raw`\kappa(\vec g)=(\varpi,\varsigma,\delta)`), "、",
                    math(String.raw`\kappa(\vec h)=(\varpi',\varsigma',\delta')`),
                    " と書く。", math(String.raw`\delta\ne\delta'`), " の場合は ",
                    "「異なる方向の双対 Fourier ベクトルの内積は零である」", "、",
                    math(String.raw`\delta=\delta'`), " の場合は ",
                    "「同方向の双対 Fourier ベクトルの内積はモードを直交させる」",
                    " を使う。全単射 ", math(String.raw`\kappa`), " により二つのモード添字が等しいことと ",
                    math(String.raw`\vec g=\vec h`), " は同値である。",
                    "角括弧 ", math(String.raw`[\vec g=\vec h]`), " は等しいとき一、異なるとき零の ",
                    math(String.raw`\overline{\mathbb Q}`), " の値を表す。",
                  ]),
                  displayMath(String.raw`\begin{aligned}
(G^{a,b,\kappa}F^{a,b,\kappa})_{\vec g,\vec h}
&=\sum_{\vec e\in\vec E_L}G^{a,b,\kappa}_{\vec g,\vec e}F^{a,b,\kappa}_{\vec e,\vec h}
&&\bigl(\because\ \text{行列積の定義}\bigr)\\
&=L^{-2}\sum_{\vec e\in\vec E_L}
\bar\psi^{\varpi,\varsigma,\delta}(\vec e)
\psi^{\varpi',\varsigma',\delta'}(\vec e)
&&\bigl(\because\ \blkref{def_dual_fourier_matrix_inverse_candidate},\ \blkref{def_twisted_fourier_matrix}\bigr)\\
&=L^{-2}L^2\,[\vec g=\vec h]
&&\bigl(\because\ \text{「異なる方向の双対 Fourier ベクトルの内積は零である」},\ \text{「同方向の双対 Fourier ベクトルの内積はモードを直交させる」},\ \kappa\text{ の単射性}\bigr)\\
&=[\vec g=\vec h]
&&\bigl(\because\ L\ge1\text{ と }\overline{\mathbb Q}\text{ の四則}\bigr)\\
&=(I_{\vec E_L})_{\vec g,\vec h}
&&\bigl(\because\ \text{恒等行列の定義}\bigr).
\end{aligned}`),
    ],
  },
  {
    id: "note_kac_ward_claim_same_direction_dual_inner_orthogonality_archived",
    targets: ["claim_twisted_fourier_right_inverse"],
    title: { text: "不採用経路: 同方向の双対 Fourier ベクトルの内積はモードを直交させる" },
    body: [
      paragraph(["この直交性を引くのは左逆の等式の証明だけで、左逆の等式も本文に置かないので、本文に置かない。元の主張と証明を保存する。"]),
      paragraph(["元の主張:"]),

                  paragraph([
                    "辺長 ", math(String.raw`L\in\mathbb N_{\ge1}`), "、スピン構造 ",
                    math(String.raw`(a,b)\in\mathcal S`), "、二つのモード ",
                    math(String.raw`(\varpi,\varsigma),(\varpi',\varsigma')\in\mathcal U_a\times\mathcal W_b`),
                    " と方向番号 ", math(String.raw`\delta\in\mathbb Z/4\mathbb Z`), " を任意に取る。このとき ",
                    math(String.raw`\overline{\mathbb Q}`), " の有限和について",
                  ]),
                  displayMath(String.raw`\sum_{\vec e\in\vec E_L}
\bar\psi^{\varpi,\varsigma,\delta}(\vec e)
\psi^{\varpi',\varsigma',\delta}(\vec e)
=\begin{cases}L^2,&(\varpi,\varsigma)=(\varpi',\varsigma'),\\
0,&(\varpi,\varsigma)\ne(\varpi',\varsigma').\end{cases}`),
                  paragraph([
                    "二つのベクトルは ", ref("def_dual_endpoint_mode_vector"), " と ",
                    ref("def_endpoint_mode_vector"), " に従う。右辺の自然数は ",
                    math(String.raw`\mathbb N\hookrightarrow\overline{\mathbb Q}`),
                    " で移した値である。実数体・複素数体は使わない。",
                  ]),
      paragraph(["元の証明:"]),

                  paragraph([
                    math(String.raw`r:=\varpi'/\varpi`), " と ",
                    math(String.raw`t:=\varsigma'/\varsigma`), " を ",
                    math(String.raw`\overline{\mathbb Q}`), " に置く。モードは零でないので商が定義できる。",
                    "「同じねじれの二つのモードの比は一の冪根である」", " より ",
                    math(String.raw`r,t\in\mu_L`), " である。",
                    ref("claim_target_direction_bijection"), " で終点と方向を再添字付けすると、",
                    ref("def_lattice"), " と ", ref("def_residue_maps"),
                    " により二つの座標の代表はそれぞれ ",
                    math(String.raw`0,\ldots,L-1`), " を一度ずつ走る。",
                  ]),
                  displayMath(String.raw`\begin{aligned}
\sum_{\vec e\in\vec E_L}\bar\psi^{\varpi,\varsigma,\delta}(\vec e)
\psi^{\varpi',\varsigma',\delta}(\vec e)
&=\sum_{(i,j)\in V_L}\varpi^{-s(j)}\varsigma^{-s(i)}
(\varpi')^{s(j)}(\varsigma')^{s(i)}
&&\bigl(\because\ \blkref{claim_target_direction_bijection},\ \blkref{def_dual_endpoint_mode_vector},\ \blkref{def_endpoint_mode_vector}\bigr)\\
&=\sum_{(i,j)\in V_L}r^{s(j)}t^{s(i)}
&&\bigl(\because\ r=\varpi'/\varpi,\ t=\varsigma'/\varsigma\text{ と体の冪法則}\bigr)\\
&=\sum_{i=0}^{L-1}\sum_{j=0}^{L-1}r^jt^i
&&\bigl(\because\ \blkref{def_lattice},\ \blkref{def_residue_maps}\text{ の代表による再添字付け}\bigr)\\
&=\left(\sum_{j=0}^{L-1}r^j\right)
\left(\sum_{i=0}^{L-1}t^i\right)
&&\bigl(\because\ \overline{\mathbb Q}\text{ の有限和の分配律}\bigr).
\end{aligned}`),
                  paragraph([
                    math(String.raw`r=1`), " なら ",
                    math(String.raw`\sum_{j=0}^{L-1}r^j=L`), " である。",
                    math(String.raw`r\ne1`), " なら ", "参照用ノートの元の主張「1 でない 1 の冪根の、冪の有限和は零元である」",
                    " によりその和は零である。縦の ", math(String.raw`t`), " も同じである。",
                    "また、分母が零でないので ", math(String.raw`r=1\iff\varpi'=\varpi`),
                    " および ", math(String.raw`t=1\iff\varsigma'=\varsigma`),
                    " が体の四則から従う。ゆえに上の積はモードの組が等しい場合だけ ",
                    math(String.raw`L^2`), " であり、それ以外は零である。",
                  ]),
    ],
  },
  {
    id: "note_kac_ward_claim_distinct_direction_dual_inner_zero_archived",
    targets: ["claim_twisted_fourier_right_inverse"],
    title: { text: "不採用経路: 異なる方向の双対 Fourier ベクトルの内積は零である" },
    body: [
      paragraph(["この零を引くのは左逆の等式の証明だけで、左逆の等式も本文に置かないので、本文に置かない。元の主張と証明を保存する。"]),
      paragraph(["元の主張:"]),

                  paragraph([
                    "辺長 ", math(String.raw`L\in\mathbb N_{\ge1}`), "、スピン構造 ",
                    math(String.raw`(a,b)\in\mathcal S`), "、二つのモード ",
                    math(String.raw`(\varpi,\varsigma),(\varpi',\varsigma')\in\mathcal U_a\times\mathcal W_b`),
                    " と相異なる方向番号 ",
                    math(String.raw`\delta,\delta'\in\mathbb Z/4\mathbb Z`), " を任意に取る。",
                    "このとき ", math(String.raw`\overline{\mathbb Q}`), " の有限和について",
                  ]),
                  displayMath(String.raw`\sum_{\vec e\in\vec E_L}
\bar\psi^{\varpi,\varsigma,\delta}(\vec e)
\psi^{\varpi',\varsigma',\delta'}(\vec e)=0`),
                  paragraph([
                    "が成り立つ。向き付き辺集合は ", ref("def_oriented_edges"),
                    "、二つのベクトルは ", ref("def_dual_endpoint_mode_vector"),
                    " と ", ref("def_endpoint_mode_vector"), " に従う。",
                    "実数体・複素数体は使わない。",
                  ]),
      paragraph(["元の証明:"]),

                  paragraph([
                    "任意の ", math(String.raw`\vec e\in\vec E_L`), " を取る。",
                    math(String.raw`\operatorname{dir}(\vec e)=\delta`),
                    " なら ", math(String.raw`\operatorname{dir}(\vec e)\ne\delta'`),
                    " であり、そうでなければ双対ベクトルの成分が零である。",
                    "したがって各項は零である。",
                  ]),
                  displayMath(String.raw`\begin{aligned}
\sum_{\vec e\in\vec E_L}\bar\psi^{\varpi,\varsigma,\delta}(\vec e)
\psi^{\varpi',\varsigma',\delta'}(\vec e)
&=\sum_{\vec e\in\vec E_L}0
&&\bigl(\because\ \blkref{def_dual_endpoint_mode_vector},\ \blkref{def_endpoint_mode_vector}\text{ と }\delta\ne\delta'\bigr)\\
&=0&&\bigl(\because\ \overline{\mathbb Q}\text{ の有限和の零元}\bigr).
\end{aligned}`),
    ],
  },
  {
    id: "note_kac_ward_claim_twisted_mode_ratio_root_archived",
    targets: ["claim_twisted_fourier_right_inverse"],
    title: { text: "不採用経路: 同じねじれの二つのモードの比は一の冪根である" },
    body: [
      paragraph(["この比の主張を引くのは同じ方向の双対内積の直交性の証明だけで、それも本文に置かないので、本文に置かない。元の主張と証明を保存する。"]),
      paragraph(["元の主張:"]),

                  paragraph([
                    "辺長 ", math(String.raw`L\in\mathbb N_{\ge1}`), " とスピン構造 ",
                    math(String.raw`(a,b)\in\mathcal S`), " を任意に取る。横モード ",
                    math(String.raw`\varpi,\varpi'\in\mathcal U_a`), " と縦モード ",
                    math(String.raw`\varsigma,\varsigma'\in\mathcal W_b`), " について",
                  ]),
                  displayMath(String.raw`\varpi'/\varpi\in\mu_L,\qquad\varsigma'/\varsigma\in\mu_L`),
                  paragraph([
                    "が成り立つ。モード集合は ", ref("def_horizontal_twisted_modes"), " と ",
                    ref("def_vertical_twisted_modes"), "、一の冪根は ",
                    ref("def_root_of_unity_set"), " に従う。比は ",
                    math(String.raw`\overline{\mathbb Q}`), " の元であり、実数体・複素数体は使わない。",
                  ]),
      paragraph(["元の証明:"]),

                  paragraph([
                    ref("def_horizontal_twisted_modes"), " より ",
                    math(String.raw`\varpi^L=(\varpi')^L=(-1)^a`), " である。",
                    math(String.raw`(-1)^a\ne0`), " なので ",
                    math(String.raw`\varpi\ne0`), " であり、商を取れる。",
                  ]),
                  displayMath(String.raw`\begin{aligned}
(\varpi'/\varpi)^L
&=(\varpi')^L/\varpi^L&&\bigl(\because\ \overline{\mathbb Q}\text{ の冪の商法則}\bigr)\\
&=(-1)^a/(-1)^a&&\bigl(\because\ \blkref{def_horizontal_twisted_modes}\bigr)\\
&=1&&\bigl(\because\ (-1)^a\ne0\text{ と体の四則}\bigr)
\end{aligned}`),
                  paragraph([
                    ref("def_root_of_unity_set"), " より ",
                    math(String.raw`\varpi'/\varpi\in\mu_L`), " である。",
                    ref("def_vertical_twisted_modes"), " より ",
                    math(String.raw`\varsigma^L=(\varsigma')^L=(-1)^b`), " である。",
                    math(String.raw`(-1)^b\ne0`), " なので縦モードの商を取れる。",
                  ]),
                  displayMath(String.raw`\begin{aligned}
(\varsigma'/\varsigma)^L
&=(\varsigma')^L/\varsigma^L&&\bigl(\because\ \overline{\mathbb Q}\text{ の冪の商法則}\bigr)\\
&=(-1)^b/(-1)^b&&\bigl(\because\ \blkref{def_vertical_twisted_modes}\bigr)\\
&=1&&\bigl(\because\ (-1)^b\ne0\text{ と体の四則}\bigr)
\end{aligned}`),
                  paragraph([
                    ref("def_root_of_unity_set"), " より ",
                    math(String.raw`\varsigma'/\varsigma\in\mu_L`), " である。",
                  ]),
    ],
  },
  {
    id: "note_kac_ward_claim_dispersion_algebraic_onsager_form_archived",
    targets: ["claim_onsager_hyperbolic_integral_form"],
    title: { text: "不採用経路: 分散因子と Onsager 表示の代数的対応" },
    body: [
      paragraph(["どの証明もこの代数的な書換えを引かないので本文に置かない。Onsager 表示の証明は実数の側で同じ書換えを行う。元の主張と証明を保存する。"]),
      paragraph(["元の主張:"]),

                  paragraph([
                    math(String.raw`q\in\overline{\mathbb Q}\setminus\{0\}`), " と ",
                    math(String.raw`\varpi,\varsigma\in\overline{\mathbb Q}\setminus\{0\}`),
                    " を取る。以下の四つの量はすべて ", math(String.raw`\overline{\mathbb Q}`),
                    " に属する。",
                  ]),
                  displayMath(String.raw`C_2(q):=\frac{1+q^2}{2q},\quad S_2(q):=\frac{1-q^2}{2q},\quad c:\overline{\mathbb Q}\setminus\{0\}\to\overline{\mathbb Q},\quad c(z):=\frac{z+z^{-1}}2\quad(z\in\overline{\mathbb Q}\setminus\{0\}).`),
                  paragraph([
                    "このとき次の等式が ", math(String.raw`\overline{\mathbb Q}`), " で成り立つ。左辺は ",
                    ref("claim_mode_small_matrix_determinant_dispersion"),
                    " の多項式を ", math(String.raw`x=q`), " で評価した値である。",
                  ]),
                  displayMath(String.raw`(1+q^2)^2-q(1-q^2)(\varpi+\varpi^{-1}+\varsigma+\varsigma^{-1})=4q^2\bigl(C_2(q)^2-S_2(q)(c(\varpi)+c(\varsigma))\bigr).`),
                  paragraph([
                    math(String.raw`C_2,S_2,c`), " はそれぞれ設計ノートの ",
                    math(String.raw`\cosh 2K,\sinh 2K,\cos\theta`),
                    " に対応する代数的略記であり、解析関数や実数の角を定義しない。",
                  ]),
      paragraph(["元の証明:"]),

                  displayMath(String.raw`\begin{aligned}
4q^2\bigl(C_2(q)^2-S_2(q)(c(\varpi)+c(\varsigma))\bigr)
&=4q^2\left(\frac{(1+q^2)^2}{4q^2}-\frac{1-q^2}{2q}\left(\frac{\varpi+\varpi^{-1}}2+\frac{\varsigma+\varsigma^{-1}}2\right)\right)
&&\bigl(\because\ C_2,S_2,c\text{ の定義}\bigr)\\
&=(1+q^2)^2-q(1-q^2)\bigl((\varpi+\varpi^{-1})+(\varsigma+\varsigma^{-1})\bigr)
&&\bigl(\because\ \overline{\mathbb Q}\text{ の四則と }q\ne0\bigr)\\
&=(1+q^2)^2-q(1-q^2)(\varpi+\varpi^{-1}+\varsigma+\varsigma^{-1})
&&\bigl(\because\ \overline{\mathbb Q}\text{ の結合律}\bigr).
\end{aligned}`),
    ],
  },
  {
    id: "note_kac_ward_rotation_phase_turning_power_archived",
    targets: ["def_rotation_phase"],
    title: { text: "不採用経路: 回転位相の積を総回転数の冪で書く三つの主張" },
    body: [
      paragraph(["本文のどの主定理の証明の閉包にも入らない（どの証明からも引かれない）ので、本文から移した。非零項の位相の計算は、回転位相の定義と一歩で方向番号が一歩の回転数だけ進むことから閉路ごとに直接行い、ここの三つの主張を引かない。元の三つの主張と証明を保存する。Lean は lean/archive/kac-ward-unused-claims/、SageMath の検算は sagemath/archive/ に保管する。"]),
      paragraph(["元の主張「回転位相は一歩の回転数の冪である」:"]),
                            paragraph([
                              "任意の ", math(String.raw`\vec e\in\vec E_L`), " と ",
                              math(String.raw`\vec f\in\operatorname{Next}(\vec e)`),
                              " について、", math(String.raw`\overline{\mathbb Q}`), " の等式",
                            ]),
                            displayMath(String.raw`\rho(\vec e,\vec f)=\zeta_8^{\,\tau(\vec e,\vec f)}`),
                            paragraph([
                              "が成り立つ。左辺は ", ref("def_rotation_phase"),
                              "、右辺の指数は整数 ", math(String.raw`\tau(\vec e,\vec f)\in\{0,1,-1\}`),
                              "（", ref("def_step_turning"), "）であり、負の指数の冪は体 ",
                              math(String.raw`\overline{\mathbb Q}`), " の逆元による（",
                              math(String.raw`\zeta_8^4=-1`), " より ",
                              math(String.raw`\zeta_8\ne0`), " なので逆元は存在する）。",
                            ]),
      paragraph(["元の証明:"]),
                            paragraph([
                              ref("def_rotation_phase"), " と ", ref("def_step_turning"),
                              " の三つの場合は同じ場合分けなので、場合ごとに示す。直進（",
                              math(String.raw`\operatorname{dir}(\vec f)=\operatorname{dir}(\vec e)`),
                              "）の場合は",
                            ]),
                            displayMath(String.raw`\begin{aligned}
\rho(\vec e,\vec f)
&=1
&&\bigl(\because\ \blkref{def_rotation_phase}\text{ の直進の場合}\bigr)\\
&=\zeta_8^{\,0}
&&\bigl(\because\ \overline{\mathbb Q}\text{ の零乗 }y^{0}=1\bigr)\\
&=\zeta_8^{\,\tau(\vec e,\vec f)}
&&\bigl(\because\ \blkref{def_step_turning}\text{ の直進の場合}\bigr)
\end{aligned}`),
                            paragraph([
                              "である。左回転（",
                              math(String.raw`\operatorname{dir}(\vec f)=\operatorname{dir}(\vec e)+1`),
                              "）の場合は",
                            ]),
                            displayMath(String.raw`\begin{aligned}
\rho(\vec e,\vec f)
&=\zeta_8
&&\bigl(\because\ \blkref{def_rotation_phase}\text{ の左回転の場合}\bigr)\\
&=\zeta_8^{\,1}
&&\bigl(\because\ \overline{\mathbb Q}\text{ の一乗 }y^{1}=y\bigr)\\
&=\zeta_8^{\,\tau(\vec e,\vec f)}
&&\bigl(\because\ \blkref{def_step_turning}\text{ の左回転の場合}\bigr)
\end{aligned}`),
                            paragraph([
                              "である。右回転（",
                              math(String.raw`\operatorname{dir}(\vec f)=\operatorname{dir}(\vec e)-1`),
                              "）の場合は",
                            ]),
                            displayMath(String.raw`\begin{aligned}
\rho(\vec e,\vec f)
&=\zeta_8^{-1}
&&\bigl(\because\ \blkref{def_rotation_phase}\text{ の右回転の場合}\bigr)\\
&=\zeta_8^{\,\tau(\vec e,\vec f)}
&&\bigl(\because\ \blkref{def_step_turning}\text{ の右回転の場合}\bigr)
\end{aligned}`),
                            paragraph([
                              "である。三つの場合が ", ref("def_rotation_phase"),
                              " の後続辺を尽くすので主張を得る。全過程は場合分けと ",
                              math(String.raw`\overline{\mathbb Q}`),
                              " の冪だけで閉じ、実数体も複素数体も現れない。",
                            ]),
      paragraph(["元の主張「回転位相の積は総回転数の冪である」:"]),
                        paragraph([
                          "任意の非後退辺列 ",
                          math(String.raw`\gamma=(\vec e_1,\ldots,\vec e_m)`),
                          "（", ref("def_nonbacktracking_edge_sequence"),
                          "）について、", math(String.raw`\overline{\mathbb Q}`), " の等式",
                        ]),
                        displayMath(String.raw`\prod_{k=1}^{m-1}\rho(\vec e_k,\vec e_{k+1})
=\zeta_8^{\,t(\gamma)}`),
                        paragraph([
                          "が成り立つ。左辺は回転位相（", ref("def_rotation_phase"),
                          "）の有限積（", math(String.raw`m=1`), " のときは空積 ",
                          math(String.raw`1`), "）、右辺の指数は総回転数 ",
                          math(String.raw`t(\gamma)\in\mathbb Z`), "（",
                          ref("def_total_turning"), "）である。",
                          "したがって回転位相の積は、辺列そのものではなく一つの整数 ",
                          math(String.raw`t(\gamma)`), " だけで決まる。",
                        ]),
      paragraph(["元の証明:"]),
                        paragraph([
                          "辺の本数 ", math(String.raw`m`), " についての帰納法で示す。",
                          "底 ", math(String.raw`m=1`), " の場合は",
                        ]),
                        displayMath(String.raw`\begin{aligned}
\prod_{k=1}^{0}\rho(\vec e_k,\vec e_{k+1})
&=1
&&\bigl(\because\ \text{空積の約束}\bigr)\\
&=\zeta_8^{\,0}
&&\bigl(\because\ \overline{\mathbb Q}\text{ の零乗 }y^{0}=1\bigr)\\
&=\zeta_8^{\,t(\gamma)}
&&\bigl(\because\ \blkref{def_total_turning}\text{ の空和の約束}\bigr)
\end{aligned}`),
                        paragraph([
                          "である。帰納段では ", math(String.raw`m\ge2`), " とし、短くした列 ",
                          math(String.raw`\gamma':=(\vec e_1,\ldots,\vec e_{m-1})`),
                          " について主張が成り立つと仮定する。",
                          math(String.raw`\gamma`), " が非後退辺列なので ",
                          math(String.raw`\gamma'`),
                          " も非後退辺列である（非後退の条件を課す添字の範囲が狭まるだけである）。このとき",
                        ]),
                        displayMath(String.raw`\begin{aligned}
\prod_{k=1}^{m-1}\rho(\vec e_k,\vec e_{k+1})
&=\left(\prod_{k=1}^{m-2}\rho(\vec e_k,\vec e_{k+1})\right)\cdot\rho(\vec e_{m-1},\vec e_m)
&&\bigl(\because\ \text{有限積から末尾の因子を分離}\bigr)\\
&=\zeta_8^{\,t(\gamma')}\cdot\rho(\vec e_{m-1},\vec e_m)
&&\bigl(\because\ \text{帰納法の仮定}\bigr)\\
&=\zeta_8^{\,t(\gamma')}\cdot\zeta_8^{\,\tau(\vec e_{m-1},\vec e_m)}
&&\bigl(\because\ \text{元の主張「回転位相は一歩の回転数の冪である」}\bigr)\\
&=\zeta_8^{\,t(\gamma')+\tau(\vec e_{m-1},\vec e_m)}
&&\bigl(\because\ \zeta_8\ne0\text{ と体 }\overline{\mathbb Q}\text{ の整数指数の指数法則 }y^{r}y^{s}=y^{r+s}\bigr)\\
&=\zeta_8^{\,t(\gamma)}
&&\bigl(\because\ \blkref{def_total_turning}\text{ の有限和から末尾の項を分離}\bigr)
\end{aligned}`),
                        paragraph([
                          "となり、帰納段が閉じる。したがってすべての ",
                          math(String.raw`m\ge1`),
                          " について主張が成り立つ。全過程は整数の有限和と ",
                          math(String.raw`\overline{\mathbb Q}`),
                          " の冪だけで閉じ、実数体も複素数体も現れない。",
                          "後続の閉歩道の回転位相の計算は、この等式を通じて整数 ",
                          math(String.raw`t(\gamma)`), " の計算に帰着する。",
                        ]),
      paragraph(["元の主張「閉歩道の回転位相積は循環総回転数の冪である」:"]),
                        paragraph([
                          "任意の閉じた非後退辺列 ",
                          math(String.raw`\gamma=(\vec e_1,\ldots,\vec e_m)`),
                          "（", ref("def_closed_nonbacktracking_walk"), "）について、",
                          math(String.raw`\overline{\mathbb Q}`), " の等式",
                        ]),
                        displayMath(String.raw`\left(\prod_{k=1}^{m-1}\rho(\vec e_k,\vec e_{k+1})\right)
\rho(\vec e_m,\vec e_1)
=\zeta_8^{\,t_{\circ}(\gamma)}`),
                        paragraph([
                          "が成り立つ。左辺は閉歩道を一周するすべての接続の回転位相を一度ずつ掛けた値であり、",
                          "右辺の指数は整数 ", math(String.raw`t_{\circ}(\gamma)`),
                          "（", ref("def_cyclic_total_turning"), "）である。",
                        ]),
      paragraph(["元の証明:"]),
                        displayMath(String.raw`\begin{aligned}
\left(\prod_{k=1}^{m-1}\rho(\vec e_k,\vec e_{k+1})\right)\rho(\vec e_m,\vec e_1)
&=\zeta_8^{\,t(\gamma)}\rho(\vec e_m,\vec e_1)
&&\bigl(\because\ \text{元の主張「回転位相の積は総回転数の冪である」}\bigr)\\
&=\zeta_8^{\,t(\gamma)}\zeta_8^{\,\tau(\vec e_m,\vec e_1)}
&&\bigl(\because\ \text{元の主張「回転位相は一歩の回転数の冪である」}\bigr)\\
&=\zeta_8^{\,t(\gamma)+\tau(\vec e_m,\vec e_1)}
&&\bigl(\because\ \zeta_8\ne0\text{ と }\overline{\mathbb Q}\text{ の整数指数の指数法則}\bigr)\\
&=\zeta_8^{\,t_{\circ}(\gamma)}
&&\bigl(\because\ \blkref{def_cyclic_total_turning}\bigr)
\end{aligned}`),
                        paragraph([
                          "となる。全過程は整数の加法と代数的数の冪だけで閉じ、実数体も複素数体も現れない。",
                          "この等式により、閉歩道の回転位相積と自己交差符号の比較は、循環総回転数の整数計算へ帰着する。",
                        ]),
    ],
  },
  {
    id: "note_kac_ward_definition_vertex_local_pairing_choices_card_archived",
    targets: ["def_vertex_local_pairing_choices"],
    title: { text: "参照用: 頂点ごとの局所対合の選択数は局所選択数の積である" },
    body: [
      paragraph(["どの証明もこの個数の等式を引かないので本文に置かない。局所対合の符号付き和は、", ref("def_vertex_local_pairing_choices"), " の集合が各頂点の局所対合集合の直積であることだけを使う。元の主張と証明を保存する。元のラベルは claim_vertex_local_pairing_product。"]),
      paragraph(["元の主張: ", ref("def_vertex_local_pairing_choices"), " の集合 ", math(String.raw`\mathcal C(P)`), " について"]),
      displayMath(String.raw`|\mathcal C(P)|=\prod_{v\in V_L}|\mathcal K(S_v(P))|.`),
      paragraph(["元の証明: 各頂点 ", math(String.raw`v\in V_L`), " で局所対合 ", math(String.raw`\kappa_v\in\mathcal K(S_v(P))`), " を一つ選んだ族は、定義により ", math(String.raw`\mathcal C(P)`), " の元である。逆に ", math(String.raw`\mathcal C(P)`), " の元を各頂点へ射影すれば、各 ", math(String.raw`\mathcal K(S_v(P))`), " の元を一つずつ得る。二操作は各頂点で互いに逆なので一対一対応である。有限集合 ", math(String.raw`V_L`), " 上の直積を、一つの頂点を追加するごとに積の原理で数える。"]),
      displayMath(String.raw`\begin{aligned}
|\mathcal C(P)|
&=\prod_{v\in V_L}|\mathcal K(S_v(P))|
&&\bigl(\because\ \mathcal C(P)\text{ の定義と有限集合の積の原理}\bigr).
\end{aligned}`),
    ],
  },
  {
    id: "note_kac_ward_reversed_parallel_staircase_turning_zero_archived",
    targets: ["claim_lattice_turning_weight_step_turning_agreement", "claim_lattice_turning_weight_reversal"],
    title: { text: "参照用: 反転平行階段の循環総回転数は零である" },
    body: [
      paragraph(["符号反転平行階段の証明が引いていたのはこの主張の結論ではなく、証明の中の回転の重みと一歩の回転数の照合と、逆順の組の回転の重みの打ち消しだった。二つを ", ref("claim_lattice_turning_weight_step_turning_agreement"), " と ", ref("claim_lattice_turning_weight_reversal"), " として本文に立てたので、どの証明からも引かれなくなったこの主張を本文から移した。元のラベルは claim_reversed_parallel_staircase_turning_zero。Lean は lean/archive/kac-ward-unused-claims/、SageMath の検算は sagemath/archive/ に保管する。"]),
      paragraph(["元の主張:"]),

                      paragraph([
                        "正の平行階段（", ref("def_winding_parallel_staircase"), "）を逆向きに読む。",
                        math(String.raw`n:=n_{\parallel}\ge1`), " と略記し、トーラス射影（",
                        ref("def_plane_unit_path_torus_projection"), "）を ",
                        math(String.raw`R:=\Pi(G^{\gamma}_n,G^{\gamma}_{n-1},\ldots,G^{\gamma}_0)
=(\vec r_1,\ldots,\vec r_n)`), " と置く。この閉じた非後退辺列について、",
                      ]),
                      displayMath(String.raw`t_{\circ}(R)=0.`),
      paragraph(["元の証明:"]),

                      paragraph([
                        "巻き付き数を ", math(String.raw`w_{\mathrm h},w_{\mathrm v}\in\mathbb Z`),
                        "、その絶対値を ", math(String.raw`H,V\in\mathbb N`), "、積を ",
                        math(String.raw`A=w_{\mathrm h}w_{\mathrm v}\in\mathbb Z`), " と略記する。",
                        "反転後の二つの区間の長さ ", math(String.raw`p,q\in\mathbb N`),
                        " と歩 ", math(String.raw`a,b\in\mathbb Z^2`), " を",
                      ]),
                      displayMath(String.raw`(p,q,a,b):=
\begin{cases}
(LV,LH,(-\varepsilon(w_{\mathrm v}),0),(0,-\varepsilon(w_{\mathrm h}))),&A>0,\\
(LH,LV,(0,-\varepsilon(w_{\mathrm h})),(-\varepsilon(w_{\mathrm v}),0)),&A\le0
\end{cases}`),
                      paragraph([
                        "で定める。従って ", math(String.raw`p+q=n\ge1`), " である。",
                        "元の階段は先に ", math(String.raw`q`), " 歩だけ ", math(String.raw`-b`),
                        "、続いて ", math(String.raw`p`), " 歩だけ ", math(String.raw`-a`),
                        " へ進む。区間の境界を含めて隣接差を確かめるため、整数格子の列 ",
                        math(String.raw`F_j:=\begin{cases}jB,&j\le q,\\qB+(j-q)C,&j>q\end{cases}`),
                        " を ", math(String.raw`B=-b,\ C=-a`), " で置く。",
                        ref("def_winding_parallel_staircase"), " の座標式はこの ", math(String.raw`F_j`),
                        " と一致する。任意の ", math(String.raw`j\in\{0,\ldots,n-1\}`), " について、",
                      ]),
                      displayMath(String.raw`\begin{aligned}
F_{j+1}-F_j
&=\begin{cases}(j+1)B-jB,&j<q,\\qB+C-qB,&j=q,\\
(qB+(j+1-q)C)-(qB+(j-q)C),&j>q\end{cases}
&&\bigl(\because\ F\text{ の定義を代入}\bigr)\\
&=\begin{cases}((j+1)-j)B,&j<q,\\C,&j=q,\\
((j+1-q)-(j-q))C,&j>q\end{cases}
&&\bigl(\because\ \mathbb Z^2\text{ の分配則と共通項の相殺}\bigr)\\
&=\begin{cases}B,&j<q,\\C,&j\ge q\end{cases}
&&\bigl(\because\ \mathbb Z\text{ の減法}\bigr)
\end{aligned}`),
                      paragraph([
                        "反転した歩を ", math(String.raw`u_s:=G^{\gamma}_{n-1-s}-G^{\gamma}_{n-s}\in\mathbb Z^2`),
                        "（", math(String.raw`0\le s<n`), "）と置く。直前の式の ",
                        math(String.raw`j=n-1-s`), " への代入により、",
                      ]),
                      displayMath(String.raw`\begin{aligned}
u_s
&=-(G^{\gamma}_{n-s}-G^{\gamma}_{n-1-s})
&&\bigl(\because\ \mathbb Z^2\text{ の減法と加法逆元}\bigr)\\
&=\begin{cases}-B,&n-1-s<q,\\-C,&n-1-s\ge q\end{cases}
&&\bigl(\because\ \text{直前の隣接差の式}\bigr)\\
&=\begin{cases}a,&s<p,\\b,&s\ge p\end{cases}
&&\bigl(\because\ n=p+q,\ B=-b,\ C=-a\text{ を代入}\bigr)
\end{aligned}`),
                      paragraph([
                        "現れる歩は単位歩（", ref("claim_winding_parallel_staircase_step_increase"),
                        "）である。同じ主張で正の歩の平行座標が増加するので、反転歩では減少する。",
                        math(String.raw`0\le s<n`), " に対し、",
                      ]),
                      displayMath(String.raw`\begin{aligned}
\operatorname{par}_{\gamma}(u_s)
&=\operatorname{par}_{\gamma}(G^{\gamma}_{n-1-s})-\operatorname{par}_{\gamma}(G^{\gamma}_{n-s})
&&\bigl(\because\ \blkref{def_winding_parallel_coordinate}\text{ の加法性}\bigr)\\
&<0&&\bigl(\because\ \blkref{claim_winding_parallel_staircase_step_increase}\bigr).
\end{aligned}`),
                      paragraph([
                        "二つの反転歩が ", math(String.raw`u_t=-u_s`), " を満たすと仮定すると、",
                      ]),
                      displayMath(String.raw`\begin{aligned}
\operatorname{par}_{\gamma}(u_t)&=\operatorname{par}_{\gamma}(-u_s)
&&\bigl(\because\ u_t=-u_s\text{ を代入}\bigr)\\
&=-\operatorname{par}_{\gamma}(u_s)
&&\bigl(\because\ \blkref{def_winding_parallel_coordinate}\text{ の加法性}\bigr)\\
&>0&&\bigl(\because\ \operatorname{par}_{\gamma}(u_s)<0\text{ と整数の順序}\bigr)
\end{aligned}`),
                      paragraph([
                        "となり、直前の負値に反する。従って内部の隣接歩も末歩と始歩も逆向きではない。",
                        "端点の差は ", math(String.raw`-B_{\gamma}=(-Lw_{\mathrm v},-Lw_{\mathrm h})`),
                        " だから射影後は閉じる（", ref("def_plane_unit_path_torus_projection"), "）。",
                        math(String.raw`R`), " は閉じた非後退辺列である。",
                        "整数ベクトル ", math(String.raw`u=(u_1,u_2),v=(v_1,v_2)\in\mathbb Z^2`),
                        " の表を ", math(String.raw`\vartheta(u,v):=u_2v_1-u_1v_2\in\mathbb Z`),
                        " と置く。四つの単位歩 ", math(String.raw`u`),
                        " と、直進・左回転・右回転の三場合を代入すると、",
                      ]),
                      displayMath(String.raw`\vartheta(u,v)
=\begin{cases}0,&v=u,\\1,&v=(u_2,-u_1),\\-1,&v=(-u_2,u_1)\end{cases}
\qquad\bigl(\because\ \vartheta\text{ の定義に四方向と三つの回転を代入}\bigr)`),
                      paragraph([
                        "これは一歩の回転数（", ref("def_step_turning"), "）の三場合と一致する。",
                        "射影は歩の方向を保つ（", ref("def_plane_unit_path_torus_projection"),
                        "）ので、循環総回転数は次の整数の有限和である。",
                      ]),
                      displayMath(String.raw`t_{\circ}(R)
=\sum_{s=0}^{n-2}\vartheta(u_s,u_{s+1})+\vartheta(u_{n-1},u_0)
\qquad\bigl(\because\ \blkref{def_cyclic_total_turning}\text{ と直前の回転数の照合}\bigr).`),
                      paragraph([
                        math(String.raw`n=1`), " の内部和は空和の零とする。同じ歩の寄与は、",
                      ]),
                      displayMath(String.raw`\begin{aligned}
\vartheta(a,a)&=a_2a_1-a_1a_2
&&\bigl(\because\ \vartheta\text{ の定義}\bigr)\\
&=0&&\bigl(\because\ \mathbb Z\text{ の乗法の交換律と減法}\bigr).
\end{aligned}`),
                      paragraph([
                        math(String.raw`b`), " についても同じである。まず ", math(String.raw`p=0`),
                        " または ", math(String.raw`q=0`), " の場合を扱う。全歩はそれぞれ ",
                        math(String.raw`b`), " または ", math(String.raw`a`),
                        " に等しいので、その共通の歩を ", math(String.raw`d\in\mathbb Z^2`), " と書くと、",
                      ]),
                      displayMath(String.raw`\begin{aligned}
t_{\circ}(R)
&=\sum_{s=0}^{n-2}\vartheta(d,d)+\vartheta(d,d)
&&\bigl(\because\ \text{全ての }u_s=d\text{ を代入}\bigr)\\
&=\sum_{s=0}^{n-2}0+0
&&\bigl(\because\ \vartheta(d,d)=0\bigr)\\
&=0&&\bigl(\because\ \text{零の有限和}\bigr).
\end{aligned}`),
                      paragraph([
                        "次に ", math(String.raw`p,q\ge1`), " の場合を扱う。内部で歩が変わる添字は ",
                        math(String.raw`s=p-1`), " だけである。", math(String.raw`s<p-1`),
                        " では隣接歩はともに ", math(String.raw`a`), "、", math(String.raw`s\ge p`),
                        " ではともに ", math(String.raw`b`), " であるから、",
                      ]),
                      displayMath(String.raw`\begin{aligned}
\sum_{s=0}^{n-2}\vartheta(u_s,u_{s+1})
&=\vartheta(a,b)
&&\bigl(\because\ \text{唯一の非零になり得る項 }s=p-1\text{ を取り出す}\bigr),\\
\vartheta(u_{n-1},u_0)&=\vartheta(b,a)
&&\bigl(\because\ p,q\ge1\text{ と歩の二場合の式}\bigr).
\end{aligned}`),
                      paragraph(["逆順の接合では符号が反転する。"]),
                      displayMath(String.raw`\begin{aligned}
\vartheta(b,a)&=b_2a_1-b_1a_2
&&\bigl(\because\ \vartheta\text{ の定義}\bigr)\\
&=a_1b_2-a_2b_1
&&\bigl(\because\ \mathbb Z\text{ の乗法の交換律}\bigr)\\
&=-(a_2b_1-a_1b_2)
&&\bigl(\because\ \mathbb Z\text{ の減法と加法逆元}\bigr)\\
&=-\vartheta(a,b)
&&\bigl(\because\ \vartheta\text{ の定義}\bigr).
\end{aligned}`),
                      displayMath(String.raw`\begin{aligned}
t_{\circ}(R)&=\vartheta(a,b)+\vartheta(b,a)
&&\bigl(\because\ \text{内部和と閉じる項の二等式を代入}\bigr)\\
&=\vartheta(a,b)-\vartheta(a,b)
&&\bigl(\because\ \text{直前の符号反転}\bigr)\\
&=0&&\bigl(\because\ \mathbb Z\text{ の加法逆元の相殺}\bigr).
\end{aligned}`),
                      paragraph(["二場合で全てを尽くした。全過程は整数格子・有限列・整数の有限和で閉じ、実数体も複素数体も現れない。"]),
    ],
  },
]);
