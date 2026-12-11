# SageMath Check: 格子点数あたりの Fisher 零点数の下極限と上極限は 0 以上 2 以下である

**対象ラベル**: `claim_fisher_zero_density_liminf_limsup_bounds`

下極限・上極限は実数体の完備性で定める量（$L\to\infty$）なので、有限の計算では値そのものを確かめられない
（主張の脱出理由に書いたとおり、ここが実数体への脱出である）。この検算は、$L=1,2$ の
$\nu_L(c,r)$ を `QQ` で厳密に求め（$L=3$ は `AA` の厳密比較が長すぎるので除く。
`check/fisher-zero-density-in-rational-disc-le-two` と同じ範囲）、列を $L\le2$ で打ち切った有限の尾部の
最小値 $i_N$・最大値 $s_N$ について、証明の準備（尾部の下限と別の尾部の上限の比較、尾部の下限の下界、
尾部の上限の上界、下極限と上極限の比較）と一続きの各段
$0\le i_1\le\max_N i_N\le\min_M s_M\le s_1\le2$ を有理数の厳密な比較で確かめる。
中心 3 つ × 半径 3 つの有理円板 9 組。浮動小数点は使わない。

```sh
sage sagemath/check/fisher-zero-density-liminf-limsup-bounds/check.sage
```

**2026-12-11 実行: すべて通過（有理円板 9 組、99 検査）。**
