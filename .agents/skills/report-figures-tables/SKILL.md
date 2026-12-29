---
name: report-figures-tables
description: レポートで表、図、グラフ、画像、スクリーンショットを掲載するときに使用する。LaTeX 記法、参照、単位、配置、説明方法を示す。
---

# Figures and Tables

## Figure

画像は `assets/` に置き、内容、向き、解像度、不要な個人情報がないことを確認する。本文で目的を説明してから図を置き、図の後で読み取れる事実を述べる。

```latex
処理結果を図\ref{fig:result}に示す。

\begin{figure}[H]
  \centering
  \includegraphics[width=0.8\linewidth]{assets/result.png}
  \caption{処理結果}
  \label{fig:result}
\end{figure}
```

`\label{}` は `\caption{}` の直後に置く。複数画像を直接比較する必要がある場合だけ、プリアンブルへ `\usepackage{subcaption}` を追加して `subfigure` を使用する。

## Table

列見出しに量と単位を示し、単位を各セルへ繰り返さない。縦罫線は原則として使わず、`booktabs` で整える。

```latex
測定結果を表\ref{tab:measurement}に示す。

\begin{table}[H]
  \centering
  \caption{測定結果}
  \label{tab:measurement}
  \begin{tabular}{S[table-format=2.1] S[table-format=1.2]}
    \toprule
    {時間 / \si{\second}} & {電圧 / \si{\volt}} \\
    \midrule
    10.0 & 1.24 \\
    20.0 & 1.87 \\
    \bottomrule
  \end{tabular}
\end{table}
```

数値列には可能な範囲で `siunitx` の `S` 列を使用する。表の内容を本文で全て読み上げず、目的に関係する値と傾向を述べる。

## Checks

- 全ての表と図に内容を表すキャプションがある。
- 全ての表と図を本文から `\ref{}` で参照している。
- 軸名、凡例、単位、文字サイズを PDF 上で読める。
- 同じデータを理由なく表とグラフの両方で重複させていない。
