# Report Template

課題資料から必要な章と提出物を判断し、指定されたファイル名と形式で完成させる LuaLaTeX レポート環境である。作成手順は汎用的な Agent Skills 形式で `.agents/skills/` に配置している。

## Quick Start

1. `personal.example.tex` を `personal.tex` にコピーし、氏名・学籍番号・所属を書く（`personal.tex` は `.gitignore` 済みでコミットされない）。
2. 課題文、実験データ、提出条件を `docs/` に置く。
3. 使用する画像、コード、その他の素材を `assets/` に置く。
4. Agent にレポート作成を依頼する。
5. 資料に形式指定がなければ、通常レポートか簡易レポートかを選択する。
6. 完成後は Agent が案内した `out/` のファイルをそのまま提出する。

## Submission Requirements

Agent は本文を書く前に、課題資料から次の条件を確認する。

- 提出するファイルの種類と個数
- 指定されたファイル名と拡張子
- ソースコード、データ、画像などの同梱要否
- 個別提出または ZIP 提出の指定
- ZIP の名前と内部ディレクトリ構成
- ファイルサイズ、ページ数、文字コードなどの制限

たとえば PDF 名が `<学籍番号>_report.pdf` と指定されている場合は、次のコマンドで生成できる。

```sh
make REPORT_NAME="<学籍番号>_report.pdf"
```

ZIP が唯一の提出物なら `out/` には指定名の ZIP だけを残す。複数ファイルを個別提出する課題では、指定されたファイルだけを `out/` 直下へ配置する。

## Directory Layout

```text
.
├── .agents/skills/  Agent Skills 互換の作成手順と章別規則
├── personal.example.tex  本人情報の雛形（personal.tex は Git 管理外）
├── main.tex         レポート本文
└── Makefile         LuaLaTeX ビルド設定
```

本人情報と実験環境は Git 管理外の `personal.tex` にだけ書く（ルールは `AGENTS.md` の Personal Information Rule を参照）。課題ごとの情報は Markdown、PDF、画像など任意の形式で `docs/` に追加できる。

## Report Types

| 種別 | 表紙 | 冒頭 | 章構成 |
|---|---|---|---|
| 通常レポート | あり | 課題指定の表紙 | 資料から必要な章を選択 |
| 簡易レポート | なし | 題目、学籍番号、氏名、提出日 | 原則として目的、データ、考察 |

課題資料に章構成の指定がある場合は、その名称と順序を優先する。本文の目次ページは、要求された場合または長いレポートで必要な場合だけ追加する。

## Skills

最初に `report-authoring` と `report-submission` が全体構成と提出物を判断する。その後、採用する章の skill だけを読む。

| Skill | 用途 |
|---|---|
| `report-metadata` | 表紙と簡易ヘッダー |
| `report-section-purpose` | 目的 |
| `report-section-theory` | 原理・理論 |
| `report-section-environment` | 実験・実行環境 |
| `report-section-assignment` | 課題内容・要求仕様 |
| `report-section-method` | 実施内容・方法 |
| `report-section-results` | データ・結果 |
| `report-section-discussion` | 考察 |
| `report-figures-tables` | 表・図 |
| `report-code-equations` | コード・数式 |
| `report-citations` | 引用・参考文献 |

## Build Commands

| コマンド | 動作 |
|---|---|
| `make` | `out/report.pdf` を生成する |
| `make REPORT_NAME="指定名.pdf"` | 指定された名前で PDF を生成する |
| `make watch` | 変更を監視し、`tmp/main.pdf` を更新する |
| `make clean` | TeX 補助ファイルを削除する |
| `make distclean` | 補助ファイルと対象 PDF を削除する |

ビルドには `latexmk`、LuaLaTeX、`ltjsarticle` および `main.tex` に記載された TeX パッケージが必要である。
