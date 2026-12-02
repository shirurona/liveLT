# Makefile for building Marp slides inside docker-compose

SLIDE ?= slide.md
SERVICE := marp
THEME ?= ./custom.css

# 出力ファイル名（SLIDE の拡張子を差し替えてプロジェクト直下に生成する）
NAME := $(basename $(notdir $(SLIDE)))

# marp-cli は entrypoint の gosu で MARP_USER に降格して実行する。
# 実行ユーザーの uid:gid を compose に渡し、出力ファイルをホスト所有にする。
export HOST_UID := $(shell id -u)
export HOST_GID := $(shell id -g)

.PHONY: all pdf html pptx serve clean build-image help

help: ## ヘルプを表示
	@echo "Marp スライド作成環境"
	@echo ""
	@echo "使い方:"
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | \
		awk 'BEGIN {FS = ":.*?## "}; {printf "  make %-15s %s\n", $$1, $$2}'

all: pdf html ## PDFとHTMLの両方を生成

build-image: ## Dockerイメージをビルド
	docker compose build --pull --no-cache $(SERVICE)

# Build PDF (プロジェクト直下に出力)
pdf: ## PDFファイルを生成 (例: make pdf SLIDE=slides.md)
	docker compose run --rm $(SERVICE) $(SLIDE) --theme $(THEME) --html -o $(NAME).pdf --allow-local-files

# Build HTML (single-file HTML)
# Marp は HTML 出力時にローカル画像をインライン化せず相対パス（images/...）のまま書き出す。
# プロジェクト直下に出力すれば images/ がそのまま引けるので画像が表示される。
html: ## HTMLファイルを生成 (例: make html SLIDE=slides.md)
	docker compose run --rm $(SERVICE) $(SLIDE) --theme $(THEME) --html -o $(NAME).html --allow-local-files

# Build PPTX (各スライドを画像として貼り込むため、PowerPoint 上で文字は編集できない)
pptx: ## PPTXファイルを生成 (例: make pptx SLIDE=slides.md)
	docker compose run --rm $(SERVICE) $(SLIDE) --theme $(THEME) --html --pptx -o $(NAME).pptx --allow-local-files

# Serve with live preview on port 18080
serve: ## リアルタイムプレビューを起動 (http://localhost:18080)
	docker compose run --rm --service-ports $(SERVICE) --server . --theme $(THEME) --html --allow-local-files

# Stop all running marp-cli containers
stop: ## Dockerコンテナを停止
	docker ps -q --filter "ancestor=local/marp-cli:latest" | xargs -r docker stop

# Clean generated files
clean: ## 生成されたファイル（直下の PDF / HTML / PPTX）を削除
	rm -f $(NAME).pdf $(NAME).html $(NAME).pptx