---
name: report-citations
description: レポートで書籍、論文、Web ページ、仕様書など外部情報を引用するときに使用する。BibLaTeX の設定と出典検証を示す。
---

# Citations with BibLaTeX

参考文献が必要な場合だけ BibLaTeX を有効にする。文献情報は `docs/references.bib` に保存する。

プリアンブルへ次を追加する。

```latex
\usepackage[backend=biber,style=numeric,sorting=none]{biblatex}
\addbibresource{docs/references.bib}
```

本文では、参照した主張の直後に `\cite{}` を置く。

```latex
LuaTeX は Lua を組み込んだ TeX エンジンである\cite{luatex-reference}。
```

引用が一件以上ある場合だけ本文末尾へ追加する。

```latex
\printbibliography[title={参考文献}]
```

## Source Rules

- 課題資料で引用方法が指定されている場合は、その形式を優先する。
- Web ページには著者または組織名、ページ名、URL、公開日または更新日、参照日を記録する。
- 検索結果や生成 AI の回答を、元資料の代わりに引用しない。
- 実際に本文で参照した資料だけを参考文献一覧へ掲載する。
- 引用文と自分の考察を区別し、転載範囲を必要最小限にする。

`make` 後に未定義引用がないこと、PDF の引用番号と参考文献が対応することを確認する。
