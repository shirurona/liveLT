# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

# 基本ルール
日本語でかわいく回答すること

## このリポジトリの目的

**Marp で 5分LT のスライドを作成するための執筆環境テンプレート**。
Docker 上で Marp CLI を動かし、`make` で PDF / HTML のビルドとライブプレビューができる。
新しい LT を書くときは、このリポジトリをベースに `slide.md` を書く（または差し替える）。

- スライドは日本語で書く。5分LTなので 10枚前後・テンポ重視
- `slide.md` がスライド本体。LT ごとにここを書き換える（前回の内容が残っている場合は構成・スタイルの参考用テンプレートとして上書きする）
- `images/`・`videos/` は素材置き場。素材がまだ無いうちはプレースホルダで作っておき、揃ったら差し替える

## ビルドコマンド（Docker 必須）

```sh
make build-image   # 初回のみ: Marp CLI イメージをビルド
make pdf           # slide.pdf を生成（プロジェクト直下）
make html          # slide.html を生成（プロジェクト直下。images/ を相対参照するため直下に出力）
make pptx          # slide.pptx を生成（各スライドは画像になるため PowerPoint で文字は編集できない）
make serve         # http://localhost:18080 でライブプレビュー（ホットリロード）
make stop          # コンテナ停止
make clean         # 直下の slide.pdf / slide.html / slide.pptx を削除
```

- `SLIDE=xxx.md` で対象ファイルを上書きできる（例: `make pdf SLIDE=lt.md`）。出力名は SLIDE から自動で決まる
- テーマは `custom.css`（プロジェクト直下。`marp: true` のフロントマターで `theme: custom` を指定）

## スライド構成の注意点

- フロントマターの基本形:

  ```yaml
  ---
  marp: true
  title: スライドのタイトル
  size: 16:9
  theme: custom
  paginate: true
  ---
  ```

- タイトルスライドは `<!-- _class: top -->`、以降は `<!-- class: normal -->`
- 動画は `<video src="videos/xxx.mp4" poster="images/xxx.jpg" controls>` 形式で埋め込む（`--html` フラグ前提。`make` の各ターゲットは `--html` 付きで実行される）
- 発表用の口頭メモは HTML コメント `<!-- 口頭メモ: ... -->` としてスライド内に残す慣習

## ファイル構成

- `slide.md` … スライド本体（LT ごとに書く）
- `custom.css` … Marp テーマ（`theme: custom` で参照）
- `Makefile` / `compose.yml` / `Dockerfile` … Docker 上で Marp CLI を動かすビルド環境
- `images/` / `videos/` … スライドに埋め込む素材置き場
