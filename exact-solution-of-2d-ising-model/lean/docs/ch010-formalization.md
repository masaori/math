# 章 010「偶セクターへの射影と転送行列」の形式化

対象: `structured-latex/content/partition_function_projection_and_jordan_wigner.ts`（2026-10-31 の章立ての組み直しで、旧 `010_transfer_matrix_bridge.ts` の定義・主張はすべてこのファイルへ移った）。

この章は、全スピン反転行列 `ε` の固有値 `+1` の固有空間 `𝓕^{(+)}` への射影子 `P^{(+)} = (I + ε)/2` と
その性質、`(V_1^{(+)})^{1/2}` と偶セクターの転送行列 `V^{(+)} = (V_1^{(+)})^{1/2}V_2(V_1^{(+)})^{1/2}` の定義、
`ε` と `P^{(+)}` が `V_1, V_2, V_1^{(+)}, (V_1^{(+)})^{1/2}` と可換であることを述べる。

本文の主張の Lean は部「分配関数」の章「ε の固有値 +1 の固有空間への射影と Jordan–Wigner 表示」のフォルダ
`PartitionFunction/ProjectionAndJordanWigner/` にある。`(−)` セクターの形式化の記録は `RoutesNotAdopted/MinusSector/` にある。

**`(−)` セクターの退避（2026-09-26）**: 人手の本文は `(+)` セクターだけで述べる形になり、
`P^{(-)}`, `V_1^{(-)}` を使う主張（`sector_replacement_of_V1`, `sector_replacement_pow`,
`partition_function_sector_decomposition`。以前この章の結論だった
`(Z)_ℂ = tr(P^{(+)}(V^{(+)})^{N_row}) + tr(P^{(-)}(V^{(-)})^{N_row})`）と 004 章の
`def_odd_eigenvectors_of_epsilon` / `odd_eigenspace_is_complex_subspace` は参照用ノート
`structured-latex/notes/minus_sector_not_adopted.ts` へ移った。対応する Lean
（`RoutesNotAdopted/MinusSector/ClaimSectorReplacementOfV1.lean`, `RoutesNotAdopted/MinusSector/ClaimPartitionFunctionSectorDecomposition.lean`,
`RoutesNotAdopted/MinusSector/DefinitionOddEigenvectors.lean`, `NecSuf/NegatedVectorsSubmodule.lean`, `RoutesNotAdopted/MinusSector/DefinitionOddEigenvectorsFromNecSuf.lean`）は形式化の記録として残し、
ビルドは通し続ける（下の表の「ノート」の行）。本文の主張の Lean はこれらに依存しない。
境界項の符号を引数に持つ一般形（`H1 M η`, `V1pm`, `V1pmHalf`, `epsProj M η` ほか）は補助として残し、
本文のラベルに対応する `(+)` の定義・主張はその特殊化と定義から一致する。

`V_1, V_2` は 001 章 `def_transfer_matrix` の成分定義（`Ising2D.V1`, `Ising2D.V2`、
`PartitionFunction/TransferMatrixRepresentation/DefinitionTransferMatrix.lean`）ただ 1 つであり、そのパウリ行列表示は 004 章の主張
（`first_transfer_matrix_pauli_form` / `second_transfer_matrix_pauli_form`）である。
以前この章にあった成分定義とパウリ表示の突き合わせ（旧 `V1_component_equals_pauli` /
`V2_component_equals_pauli`）、その前提（`def_config_basis_iso`, `sigma_z_diagonal_action`,
`exp_of_diagonal_matrix`, `two_by_two_transfer_identity`）、分配関数の定義と表式は、人手の本文に
合わせて部「分配関数」の章「転送行列による表示」（`PartitionFunction/TransferMatrixRepresentation/`）へ置いてある
（`exp_of_diagonal_matrix` だけは部「数学的道具立て」の項目なので `MathematicalTools/MatrixExponentialAndCommutators/` にある）。一覧は `lean/README.md` の
「転送行列 `V_1, V_2` の唯一の定義とパウリ行列表示」節にある。

---

## 1. 形式化した定理の一覧

この表の人手証明のラベルのうち本文に無いものは、参照用ノート `claims_unused_by_chapter_goals_not_adopted.ts` へ退避したどの章のゴールの主張からも使われない主張、参照用ノート `minus_sector_not_adopted.ts` へ退避した全スピン反転行列の固有値 −1 の側、参照用ノート `symmetrized_transfer_matrix_on_sector_exponential_form_not_adopted.ts` へ退避した `W P^{(+)}` の `H_1^{(+)}, H_2` による指数表示の主張のものである（退避の記録はノートの各ブロックの冒頭にある）。

| Lean の名前 | 内容 | 人手証明のラベル |
| --- | --- | --- |
| `Ising2D.evenEigenvectors` | **`M≥1` で `𝓕⁽⁺⁾={f∈ℂ^{2^M} \mid εf=f}`** を具体的な行列の数ベクトル作用で定める集合 | `def_even_eigenvectors_of_epsilon` |
| `Ising2D.evenEigenspace` / `evenEigenspace_carrier` | `𝓕^{(+)}` を台集合とする `ℂ`-部分線型空間 | `even_eigenspace_is_complex_subspace` / `def_eigenspaces_of_epsilon` |
| `Ising2D.Y_mul_Z_next_mulVec_mem_sector` / `V1JordanWigner_generator_mulVec_mem_sector` / `V1fixed_generator_mulVec_mem_sector` | **`W` と二つの生成子が固有空間を保つこと**（固有値 `η` の一般形） | `V1_restriction_to_eigenspaces` Step 3 |
| `Ising2D.H1JordanWigner_mulVec_eq_H1` / `V1_generators_mulVec_eq` | **`ηsign=-η` のときの固有ベクトル上の生成子一致**（一般形） | 同 Step 4 |
| `Ising2D.V1_generators_pow_mulVec_eq` / `V1_generator_partialSums_mulVec_eq` / `V1_mulVec_eq_V1pm` | **ベクトル作用の冪を直接帰納し、有限部分和と指数級数の極限を一致させる**（`M>=2`、一般形） | 同 Step 5, 6 |
| `Ising2D.V1_restriction_to_eigenspaces` | **`f ∈ 𝓕^{(+)}` なら `V_1 f = V_1^{(+)} f`**（一般形の `η = 1`。`PartitionFunction/ProjectionAndJordanWigner/ClaimV1RestrictionToEigenspaces.lean`） | `V1_restriction_to_eigenspaces` |
| `Ising2D.instInvertibleTwoTensorPow` | `Mat(2^M,ℂ)` で `2` が可逆 | `def_epsilon_projectors`（`/2` の意味づけ） |
| `Ising2D.epsProjPlus` / `epsProjPlus_eq_epsProj` | **`P^{(+)} = (I + ε)/2`**（一般形 `epsProj M η` の `η = 1`） | `def_epsilon_projectors` |
| `Ising2D.epsilon_sq` | `ε² = I` | `epsilon_square_and_eigenvalues` |
| `Ising2D.epsProjPlus_sq` | `(P^{(+)})² = P^{(+)}` | `epsilon_projector_properties` (1) |
| `Ising2D.epsProjPlus_mulVec_mem` / `epsProjPlus_mulVec_eq_self` / `epsilon_projector_properties_image` | `im P^{(+)} = 𝓕^{(+)}`（2 つの包含と集合の等式） | 同 (2) |
| `Ising2D.V1plusHalf` / `V1plusHalfUnits` | `(V_1^{(+)})^{1/2} := exp((i/2)K_1H_1^{(+)})`（`PartitionFunction/ProjectionAndJordanWigner/DefinitionV1PlusSquareRoot.lean`） | `def_V1_plus_square_root` |
| `Ising2D.V1_plus_square_root_property` | `((V_1^{(+)})^{1/2})^2 = V_1^{(+)}` | `V1_plus_square_root_property` |
| `Ising2D.VPlusOfTransfer` | `V^{(+)} := (V_1^{(+)})^{1/2}V_2(V_1^{(+)})^{1/2}`（`V_2` は `def_transfer_matrix` の `V_2`） | `def_V_plus` |
| `Ising2D.global_spin_flip_kronecker_form` / `Ising2D.epsilon_eq_siteProd` | `ε = σ^x ⊠ ⋯ ⊠ σ^x`（前者が人手の 2 行の鎖と 1 対 1（`M_col = n + 1`）、後者はそれを使う側の一般の `M` の形） | `global_spin_flip_kronecker_form` |
| `Ising2D.epsilon_eq_finiteMatrixProduct` / `Ising2D.sigmaXPrefixProduct_eq_sitePauliProduct` | Lean の `ε`（接頭積 `sigmaXPrefixProduct`）が人手の定義の有限積 `∏_{j=1}^{M_col}σ_j^x` に等しい | `def_global_spin_flip_matrix` |
| `Ising2D.epsilon_commute_sigmaX` | `ε σ^x_k = σ^x_k ε` | `epsilon_commutes_with_site_sigma_x` |
| `Ising2D.epsilon_anticomm_sigmaZ` / `..._sigmaY` | `ε σ^{z,y}_k = -σ^{z,y}_k ε` | `epsilon_anticommutes_with_site_sigma_z` / `epsilon_anticommutes_with_site_sigma_y` |
| `Ising2D.epsilon_anticomm_Z` / `..._Y` | `ε Z_m = -Z_m ε`, `ε Y_m = -Y_m ε`（`Z_m`・`Y_m` の 4 行の鎖は `Z_eq_finiteMatrixProduct` と `finiteMatrixProduct_jwFactor_kronecker_form`） | `epsilon_anticommutes_with_jordan_wigner_Z` / `epsilon_anticommutes_with_jordan_wigner_Y` |
| `Ising2D.epsilon_commute_V1` / `epsilon_commute_V1PauliForm` | **`ε V_1 = V_1 ε`**（前者が `def_transfer_matrix` の `V_1`、後者が右辺の式 `exp(K_1D)`） | `epsilon_commutes_with_V1` |
| `Ising2D.epsilon_commute_V2` / `epsilon_commute_V2PauliForm` / `epsilon_commute_V2H2Form` | **`ε V_2 = V_2 ε`**（前者が `def_transfer_matrix` の `V_2`、後の 2 本が右辺の式） | `epsilon_commutes_with_V2` |
| `Ising2D.epsilon_commute_H1plus` | `ε H_1^{(+)} = H_1^{(+)} ε`（`epsilon_commute_H1` は一般形） | `epsilon_commutes_with_H1_plus` |
| `Ising2D.epsilon_commute_V1plus` / `epsilon_commute_V1plusHalf` | **`ε V_1^{(+)} = V_1^{(+)}ε`, `ε (V_1^{(+)})^{1/2} = ⋯`**（`epsilon_commute_V1pm` / `..._V1pmHalf` は一般形） | `epsilon_commutes_with_V1_plus` / `epsilon_commutes_with_V1_plus_square_root` |
| `Ising2D.commute_epsProjPlus_of_commute_epsilon` / `commute_V1_epsProjPlus` / `commute_V2_epsProjPlus` / `commute_V1plus_epsProjPlus` / `commute_V1plusHalf_epsProjPlus`（`ClaimEpsilonCommutes.lean`） | `P^{(+)}` と `V_1, V_2, V_1^{(+)}, (V_1^{(+)})^{1/2}` の可換性（`commute_*_epsProj` は一般形） | `epsilon_projector_commutes_with_epsilon_commuting_matrix`・`epsilon_projector_commutes_with_V1`・`epsilon_projector_commutes_with_V2`・`epsilon_projector_commutes_with_V1_plus`・`epsilon_projector_commutes_with_V1_plus_square_root` |
| `Ising2D.epsProj_mul_epsProj_neg` / `epsProj_add_epsProj_neg` | `P^{(+)}P^{(-)} = 0`, `P^{(+)} + P^{(-)} = I` | ノート（旧 `epsilon_projector_properties` (1)(2)） |
| `Ising2D.RestrictsOnSector` / `V1_restrictsOnSector_of_opposite_sign` / `V1_restrictsOnEvenSector` / `V1_restrictsOnOddSector`（`ClaimSectorReplacementOfV1.lean`） | 符号つきのセクターごとの制限 | ノート（`sector_replacement_of_V1` の前提） |
| `Ising2D.sector_replacement_of_V1` | `V_1 P^{(±)} = V_1^{(±)} P^{(±)}` | ノート `sector_replacement_of_V1` |
| `Ising2D.sector_replacement_pow` | `(V_1V_2)^n P^{(±)} = (V_1^{(±)}V_2)^n P^{(±)}` | ノート `sector_replacement_pow` |
| `Ising2D.Vsym` / `Vsym_neg_one_eq_VPlusOfTransfer` | `V^{(±)} = (V_1^{(±)})^{1/2} V_2 (V_1^{(±)})^{1/2}`（`ηsign = -1` で本文の `VPlusOfTransfer`） | ノート `partition_function_sector_decomposition` の主張中の定義 |
| `Ising2D.trace_eq_sector_sum` / `trace_epsProj_sym_pow` / `trace_epsProj_sym_pow_eq_plain`（`ClaimPartitionFunctionSectorDecomposition.lean`） | Step 1・Step 3・Step 2 と 3 の合成 | ノート `partition_function_sector_decomposition` |
| `Ising2D.partition_function_sector_decomposition` | `(Z)_ℂ = tr(P^{(+)}(V^{(+)})^{N_row}) + tr(P^{(-)}(V^{(-)})^{N_row})` | ノート `partition_function_sector_decomposition` |
| `Ising2D.symmetrized_transfer_matrix_on_sector_exponential_form`（`ClaimSymmetrizedTransferMatrixOnSectorExponentialForm.lean`） | `M ≥ 2`、`K_2 > 0`（`K_1` は任意の実数）で `W P^{(+)} = exp((i/2)K_1H_1^{(+)}) (2 sinh 2K_2)^{M/2} exp(iK_2^*H_2) exp((i/2)K_1H_1^{(+)}) P^{(+)}` | ノート `symmetrized_transfer_matrix_on_sector_exponential_form` |

必要十分版（`Ising2D/NecSuf/`）:

| Lean の名前 | 内容 |
| --- | --- |
| `Ising2D.NecSuf.prod_entry_eq_zero_of_ne` / `prod_entry_eq_ite`（`SiteDiagonal.lean`） | 因子が全部「対角」なら積も対角 |
| `Ising2D.NecSuf.map_exp_of_continuous`（`ExpDiagonal.lean`） | 連続な環準同型は `exp` と可換 |
| `Ising2D.NecSuf.invProj` / `invProj_sq` / `invProj_mul_invProj_neg` / `invProj_add_invProj_neg` / `commute_invProj` | 対合から作る射影子とその性質 |
| `Ising2D.NecSuf.pow_mul_proj` | 冪等元上での因子の置き換え |
| `Ising2D.NecSuf.mul_pow_conj_left` | `B (BVB)^n = (BBV)^n B` |
| `Ising2D.NecSuf.cycSucc` / `openW` / `openW_snoc`（`TracePathSum.lean`） | 巡回後者と「開いた道」の重み |
| `Ising2D.NecSuf.pow_succ_apply_eq_sum` | `(A^{n+1})_{ij}` は道の重みの総和 |
| `Ising2D.NecSuf.trace_pow_succ` | `tr(A^{n+1})` は閉じた道の重みの総和 |

---

## 2. 2 本立ての対応表と「必要十分版で判明した本質」

この表の人手証明のラベルのうち本文に無いものは、参照用ノート `minus_sector_not_adopted.ts` へ退避した全スピン反転行列の固有値 −1 の側のものである（退避の記録はノートの各ブロックの冒頭にある）。

| 人手証明のラベル | 具体版 | 必要十分版 | 必要十分版で分かったこと |
| --- | --- | --- | --- |
| `epsilon_projector_properties` (1)（とノートの `P^{(+)}P^{(-)} = 0`・`P^{(+)} + P^{(-)} = I`） | `Ising2D.epsProjPlus_sq`（本文の 15 行の鎖を具体版の主張で 1 行ずつ）/ 一般形の記録 `epsProj_sq` / `epsProj_mul_epsProj_neg` / `epsProj_add_epsProj_neg`（具体版。必要十分版の系としての導出は `ClaimEpsilonProjectorsFromNecSuf.lean` の `*_of_necSuf`） | `Ising2D.NecSuf.invProj_sq` ほか（`NecSuf/Projector.lean`） | 効いているのは **`ε² = I` と `2` が可逆であること**だけ。`ε` が Jordan–Wigner 文字列の積であることも、行列であることも、環が可換であることも効いていない |
| `epsilon_projector_commutes_with_epsilon_commuting_matrix` | `Ising2D.commute_epsProjPlus_of_commute_epsilon`（一般形 `commute_epsProj_of_commute_epsilon` の `η = 1`。一般形が本文の 9 行の鎖を辿り、`η` の出し入れの 2 行と `1ε = ε` の段だけが本文に無い。必要十分版の系としての導出は `ClaimEpsilonProjectorsFromNecSuf.lean` の `commute_epsProj_of_commute_epsilon_of_necSuf`） | `Ising2D.NecSuf.commute_invProj` | 「`ε` と可換なら `P^{(+)}` とも可換」に効いているのはスカラー作用と加法の両立則だけ |
| ノート `sector_replacement_pow` | `Ising2D.sector_replacement_pow`（`n` についての帰納法の具体版。必要十分版の系としての導出は `RoutesNotAdopted/MinusSector/ClaimSectorReplacementFromNecSuf.lean` の `sector_replacement_pow_of_necSuf`。`trace_epsProj_sym_pow` の中の対称形の解消の導出 `V1pmHalf_mul_sym_pow_of_necSuf` も同じファイル） | `Ising2D.NecSuf.pow_mul_proj` | 効いているのは「`P` が冪等」「`P` が `V_1, V_2, V_1^{(±)}` と可換」「`V_1P = V_1^{(±)}P`」の 3 点だけ。**`P` が `(I±ε)/2` の形であることすら使わない**。すなわち「偶奇セクター」という言葉のうちこの段で使われている情報は冪等元と可換性だけである |
| ノート `partition_function_sector_decomposition` Step 3 | `Ising2D.trace_epsProj_sym_pow` | `Ising2D.NecSuf.mul_pow_conj_left` | 対称形 `(BV_2B)^n` の解消は**結合律だけ**（原文の「結合法則で括り直すだけ」が文字どおり正しい）。トレース側で追加に要るのは巡回性と `P` と `B` の可換性のみで、`B` が `exp` であることは効いていない |

必要十分版を置かなかった主張とその理由: 本章の主張は上の表のとおり必要十分版を持つか、その系である。
この章から移した主張のうち、`first_transfer_matrix_pauli_form`, `second_transfer_matrix_pauli_form`,
`two_by_two_transfer_identity`, `def_config_basis_iso` は `PartitionFunction/TransferMatrixRepresentation/` に、
`V1_in_Z_Y_epsilon`, `V2_in_Z_Y` は `PartitionFunction/ProjectionAndJordanWigner/` にある。これらで
必要十分版を置かなかった理由は、各 Lean ファイルの冒頭コメントと `lean/README.md` の
「転送行列 `V_1, V_2` の唯一の定義とパウリ行列表示」節に書いた。ただし `two_by_two_transfer_identity` の中間目標
「`exp(tσ^x)` の閉じた形」だけは、必要十分版 `NecSuf/ExpOfInvolution.lean` の系として
`PartitionFunction/TransferMatrixRepresentation/ClaimTwoByTwoTransferIdentityFromNecSuf.lean` で導いている。

---

## 3. 条件と残る同期

| 主張 | 状況 | 記録 |
| --- | --- | --- |
| （ノート）`sector_replacement_of_V1` と、それに依存する `partition_function_sector_decomposition` | **同期済み（形式化の記録）**。`sector_replacement_of_V1` と冪・トレースの補助定理は `M>=2` と `η²=1` を受けて `ηsign=-η` を内部で使い、最終定理も `M>=2` を直接受け取る。下流の `RestrictsOnSector` 仮定は残らない | `docs/tasks/2026-07_lean-ch009-013/001_ch010_sector_replacement_depends_on_unformalized_ch004.md` |
| `V2_in_Z_Y` | **形式化済み**（004 章の主張）。`I_smul_H2_eq_sum_sigmaX` が各サイトの `iZ_mY_m=σ_m^x` を有限和へ持ち上げ、`V2_in_Z_Y` が `def_transfer_matrix` の `V_2` について `second_transfer_matrix_pauli_form` から本文どおりに導く | `Ising2D/PartitionFunction/ProjectionAndJordanWigner/DefinitionH1H2V1V2.lean`・`Ising2D/PartitionFunction/ProjectionAndJordanWigner/ClaimV2InZY.lean` |
| `def_even_eigenvectors_of_epsilon` | **固有値 `+1` の集合定義を同期済み**。`evenEigenvectors` は本文と同じ `M≥1` の下で、`epsilon M *ᵥ f = f` を満たす数ベクトルの集合として定める | `Ising2D/PartitionFunction/ProjectionAndJordanWigner/EvenEigenvectors.lean` |
| `even_eigenspace_is_complex_subspace` | **固有値 `+1` の集合の複素部分線型空間性を同期済み**。本文の零・和・複素スカラー倍に含まれる17段の成分計算を同じ順で `zero_mem_evenEigenvectors`・`add_mem_evenEigenvectors`・`smul_mem_evenEigenvectors` に展開し、同じ集合を台集合とする `evenEigenspace` を構成した。必要十分版は有限添字と可換半環行列だけを仮定して同じ17段を証明し、導出 `evenEigenspace_eq_fixedSubmodule` が具体版との一致を示す | `Ising2D/PartitionFunction/ProjectionAndJordanWigner/EvenEigenvectors.lean`・`Ising2D/NecSuf/FixedVectorsSubmodule.lean`・`Ising2D/PartitionFunction/ProjectionAndJordanWigner/EvenEigenvectorsFromNecSuf.lean` |
| （ノート）`def_odd_eigenvectors_of_epsilon` | **固有値 `-1` の集合定義を同期済み（形式化の記録）**。`oddEigenvectors` は本文と同じ `M≥1` の下で、`epsilon M *ᵥ f = -f` を満たす数ベクトルの集合として定める | `Ising2D/RoutesNotAdopted/MinusSector/DefinitionOddEigenvectors.lean` |
| （ノート）`odd_eigenspace_is_complex_subspace` | **固有値 `-1` の集合の複素部分線型空間性を同期済み（形式化の記録）**。本文の零・和・複素スカラー倍に含まれる20段の成分計算を同じ順で `zero_mem_oddEigenvectors`・`add_mem_oddEigenvectors`・`smul_mem_oddEigenvectors` に展開し、同じ集合を台集合とする `oddEigenspace` を構成した。必要十分版は有限添字と可換環行列だけを仮定して同じ20段を証明し、導出のファイルの `oddEigenspace_eq_negatedSubmodule` が具体版との一致を示す（具体版のファイルは必要十分版を import しない） | `Ising2D/RoutesNotAdopted/MinusSector/DefinitionOddEigenvectors.lean`・`Ising2D/NecSuf/NegatedVectorsSubmodule.lean`・`Ising2D/RoutesNotAdopted/MinusSector/DefinitionOddEigenvectorsFromNecSuf.lean` |
| `epsilon_action_eigenvalues_are_signs` | **固有値候補を同期済み**。具体版は本文と同じ `M≥1`、非零数ベクトル `f`、`epsilon M *ᵥ f = lambda • f` の下で、行列作用の結合律、複素線型性、単位行列の作用を成分和から示し、`epsilon_mul_self` から `f=lambda^2f` を得る。非零成分と複素数の零積の法則から `lambda=1` または `lambda=-1` を示す。必要十分版は二回作用で元へ戻る線型写像、非可換でもよい整域、無ねじれ加群に抽象化した。特殊化定理と必要十分性の記録は専用ファイルへ分離した。固有空間の次元公式は対象外である | `Ising2D/RoutesNotAdopted/ClaimsUnusedByChapterGoals/ClaimEpsilonActionEigenvalues.lean`・`Ising2D/NecSuf/InvolutionEigenvalue.lean`・`Ising2D/RoutesNotAdopted/ClaimsUnusedByChapterGoals/ClaimEpsilonActionEigenvaluesFromNecSuf.lean`・`docs/necsuf-involution-eigenvalue.md` |
| `epsilon_projector_properties` (2) の「`im P^{(+)} = 𝓕^{(+)}`」 | **同期済み**。2 つの包含（`epsProjPlus_mulVec_mem` / `epsProjPlus_mulVec_eq_self`）と、像を数ベクトル空間の部分集合として述べた集合の等式（`epsilon_projector_properties_image`）。人手の (2) の証明は `(P^{(+)})^2 = P^{(+)}` を経由して `ε y = y` を示すが、Lean は一般形の行列の等式 `ε P = ηP`（`epsilon_mul_epsProj`）を `η = 1` で作用させる | `Ising2D/PartitionFunction/ProjectionAndJordanWigner/ClaimEpsilonProjectors.lean` |
| `bridge_000_remark_overview`（旧 010 の章の内容の説明） | 主張ではなく章の概要なので、定理としては形式化していない。2026-10-31 の章立ての組み直しで、説明する中身がすべて別の章へ移ったので本文から外した | 本ファイル |

### mathlib について調べた結果（一次情報）

* `Matrix.exp_diagonal`（`Mathlib/Analysis/Normed/Algebra/MatrixExponential.lean:84`）が存在する。具体版は人手どおりに
  級数の部分和から計算し、これを使うのは導出 `matrixExp_diagonal_of_necSuf`（`ClaimExpOfDiagonalMatrixFromNecSuf.lean`）だけである。
* 一方 `NormedSpace.map_exp`（`Mathlib/Analysis/Normed/Algebra/Exponential.lean:578`）は
  **始域・終域の両方に `NormedRing` を要求する**（同ファイル 504 行目の `variable`）が、
  `Matrix ι ι ℂ` にノルム（Frobenius ノルム `Matrix.frobeniusNormedRing` など）を入れれば `Matrix.diagonalRingHom` にそのまま当たる。
  必要十分版 `NecSuf.map_exp_of_continuous` は終域に `NormedAlgebra ℚ` を仮定し（mathlib の `map_exp` は `Algebra ℚ` だけ）、
  終域 `Matrix ι ι ℂ` にはそのインスタンスが無いので、
  導出は `diagonal` と `exp` の可換性を `Matrix.exp_diagonal` で受ける。この事情は導出のファイル `Ising2D/MathematicalTools/MatrixExponentialAndCommutators/ClaimExpOfDiagonalMatrixFromNecSuf.lean` の冒頭に記録した。
  具体版 `matrixExp_diagonal_apply`（同じフォルダの `ClaimExpOfDiagonalMatrix.lean`）は
  `Matrix.exp_diagonal` も必要十分版も使わず、人手の中間目標（対角行列の積・冪・部分和の成分・極限）を証明の中で順にたどる。
  部分和の極限は Frobenius ノルムを入れた `NormedSpace.exp_series_hasSum_exp'` で得る（このノルムの位相は既定の位相と一致する）。
  なお `second_transfer_matrix_pauli_form` の「1 因子の `exp` をサイト演算子の `exp` にする」段
  （`Ising2D.exp_smul_sigmaX`）は、`Matrix.Norms.Operator` を証明の中だけで有効にし、
  級数 `NormedSpace.exp_series_hasSum_exp'` を連続線型写像で移して極限の一意性で閉じている
  （`PartitionFunction/ProjectionAndJordanWigner/ClaimV1RestrictionToEigenspaces.lean` の `V1_mulVec_eq_V1pm` と同じ手法）。
* `Commute.exp_left` / `Commute.exp_right`（同 228, 235 行目）は位相環の設定で使えるので、
  「`ε` が指数の肩と可換なら `exp` とも可換」はノルムを経由せずに済む。
* 行列の冪のトレースを「道の総和」へ展開する補題は mathlib に**無い**
  （`Matrix.trace_pow` / `Matrix.pow_apply` を `Mathlib/LinearAlgebra/Matrix/Trace.lean`,
  `Mathlib/Data/Matrix/Mul.lean` で検索したが、`Matrix.pow_apply_nonneg` と
  `SimpleGraph.adjMatrix_pow_apply_eq_card_walk` しか無い）。
  そのため `Ising2D/NecSuf/TracePathSum.lean` として自前で証明した
  （`Fin.consEquiv` / `Fin.snocEquiv` による添字の付け替えを使う）。

---

## 4. 検証

```
cd exact-solution-of-2d-ising-model/lean
lake build            # 成功（警告のみ）
./scripts/check-no-sorry.sh   # exit 0
```

`scripts/check-no-sorry.sh` の `targets` には本章の主要定理を追記済み。
数値検証は `sagemath/check/043_claim_transfer_matrix_bridge/`（5 チェック全 PASS）。
