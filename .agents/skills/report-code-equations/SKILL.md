---
name: report-code-equations
description: レポートでソースコード、実行例、アルゴリズム、数式、単位を掲載するときに使用する。LaTeX 記法と本文からの参照方法を示す。
---

# Code and Equations

## Code

短い識別子やコマンド名は `\texttt{}` を使用する。複数行のコードは `lstlisting` を使用する。

```latex
実装した主要処理をリスト\ref{lst:process}に示す。

\begin{lstlisting}[language=Python,caption={主要処理},label={lst:process}]
def process(values):
    return sum(values) / len(values)
\end{lstlisting}
```

`assets/` のソースコードを掲載する場合は、本文へ重複して転記せず読み込む。

```latex
使用したプログラムをリスト\ref{lst:program}に示す。

\lstinputlisting[
  language=Python,
  caption={使用したプログラム},
  label={lst:program}
]{assets/program.py}
```

提出物としてソースコードが要求される場合は、PDF への掲載とは別に `report-submission` skill に従って実体ファイルを含める。

## Equations

本文中の短い式は `$...$`、参照しない独立式は `equation*`、参照する独立式は `equation` を使用する。

```latex
出力電圧 $V$ は、式\ref{eq:voltage}で求められる。

\begin{equation}
  V = RI
  \label{eq:voltage}
\end{equation}
```

記号は式の前後で定義する。値と単位には `\SI{3.3}{\volt}`、単位だけなら `\si{\volt}` を使用する。式変形を示す場合は、各段階の目的が分かる範囲に留める。

## Checks

- 全てのリストと参照対象の式を本文から参照する。
- コードが `assets/` の実体と一致する。
- 数式の変数、添字、単位が本文と一貫している。
