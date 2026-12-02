# Marp + Docker Makefile setup

このリポジトリは `slide.md` と `custom.css` を使って、Docker / docker-compose 上で Marp を動かし、
PDF / HTML のビルドとブラウザプレビューを `make` で簡単に行えるようにする構成です。

## 使い方

1. `slide.md` と `custom.css` をルートに置きます。
2. 初回はイメージをビルド:

```sh
make build-image
````

3. PDF を出す:

```sh
make pdf
# 出力: slide.pdf（プロジェクト直下）
```

4. HTML を出す:

```sh
make html
# 出力: slide.html（プロジェクト直下。images/ を相対パスで参照するため直下に置く）
#       PDF/HTML とも make clean で削除できる
```

5. ブラウザでプレビュー（ホストのポート8080でアクセス）:

```sh
make serve
# ブラウザで http://localhost:8080 を開く
```

6. クリーンアップ:

```sh
make clean
```

## 備考 / カスタマイズ

* `Makefile` 中の `SLIDE` は環境変数で上書きできます（出力名は SLIDE から自動で決まり、プロジェクト直下に生成されます）。
* `docker-compose.yml` は現在ローカルの `.` を `/slides` としてマウントするので、
* ファイルを編集すると即座に `make serve` のホットリロードに反映されます（Marp CLI の再読み込み挙動に依存します）。
