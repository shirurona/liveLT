---
marp: true
title: Googleマップのタイムラインデータで見る、私の生態
size: 16:9
theme: custom
footer: ""
paginate: true
---

<!-- _class: top -->
# Googleマップのタイムラインデータで<br>見る、私の生態

## ―位置情報 2年9ヶ月分から行動特性を可視化する―

<div style="text-align: center; line-height: 1.5; margin-top: 36px;">
<div style="font-size: 1.4em; color: var(--color-text); position: relative; display: inline-block;">河西 叶大<img src="images/icon.jpg" style="height: 2.0em; border-radius: 50%; vertical-align: middle; position: absolute; left: 100%; margin-left: 50px;"></div>
<div style="font-size: 0.95em; color: var(--color-text-muted);">@株式会社WFS</div>
</div>

<!-- 口頭メモ:
- 今日は私の位置情報 2年9ヶ月分を晒します
- せっかくなのでエンジニアリングから少し離れた話を
-->

---

<!-- class: normal -->

## 自己紹介

<div style="font-size: 1.1em; line-height: 1.8;">

<span style="color: var(--color-accent);font-weight: 700;">氏名</span>：河西叶大

<span style="color: var(--color-accent);font-weight: 700;">所属</span>：株式会社WFS / 第1スタジオ部 / 
Tempest サーバーエンジニア

<span style="color: var(--color-accent);font-weight: 700;">趣味</span>：

- **AC音ゲー**　DDR / SDVX / GITADORA / pop'n music etc….
- **エンジニアリング**　効率化とWebアプリ開発をしています
- **旅行**　直近では西武線スタンプラリーに行ってきました

</div>

<img src="images/icon.jpg" style="position: absolute; top: 180px; right: 470px; height: 130px; object-fit: cover;">
<img src="images/IMG_0020.JPG" style="position: absolute; top: 180px; right: 150px; height: 180px; object-fit: cover;">
<img src="images/IMG_0022.JPG" style="position: absolute; top: 410px; right: 100px; height: 200px; object-fit: cover;">

---

<!-- class: normal -->

## Googleマップの<br>タイムライン機能とは

![bg right:45%](images/IMG_0033.PNG)

<div style="display: flex; flex-direction: column; justify-content: center; height: 78%; padding-right: 20px;">

<div style="font-size: 1.3em; font-weight: 700; line-height: 1.55;">
行った場所・移動した経路を<br><span style="color: var(--color-accent);">自動で記録</span>してくれる機能
</div>

<div style="margin-top: 45px; font-size: 1.0em; line-height: 1.9;">

- スマホを持ち歩くだけで勝手に記録される
- データは **JSON形式でエクスポート**できる

</div>

</div>

---

## Googleマップタイムラインデータを集める

<div style="display: flex; align-items: center; height: 80%;">
<div style="flex:58%; padding-right: 30px;">

<div style="line-height: 2;">

- データの保存先は**端末**（クラウドではない）
→ スマホの機種変更で**データが途切れる**

</div>

<div style="margin-top: 55px; text-align: center;">
<span style="color: var(--color-accent); font-size: 1.4em; font-weight: 700;">古いスマホを発掘してデータを救出！</span>
</div>

</div>
<div style="flex: 30%; text-align: center;">

![w:300](images/IMG_0039.JPG)

</div>
</div>

<!-- 口頭メモ:
- Google maps のタイムライン知ってる人🙋
- 機能の特徴を2つ口頭で:
  - デフォルトではオフ（自分で有効化が必要）
  - 保存先は端末（クラウドではなく手元のスマホ）
- 学生時代のデータは前のスマホに眠っていて、救出に苦労した（一言だけ）
-->

---

<!-- _class: divider -->

統計データを見る

---

## 私のタイムラインデータ

<div style="text-align: center; margin-top: 90px;">

<div style="display: flex; justify-content: center; gap: 90px; align-items: flex-start;">
<div>
<div style="font-size: 2.6em; font-weight: 700; color: var(--color-accent);">2年9ヶ月</div>
<div style="margin-top: 6px; font-size: 0.7em; color: var(--color-text-muted);">898日分（2023/09/21 ～ 2026/06/14）</div>
</div>
<div>
<div style="font-size: 2.6em; font-weight: 700; color: var(--color-accent);">地球🌍 約1.7周</div>
<div style="margin-top: 6px; font-size: 0.7em; color: var(--color-text-muted);">総移動距離 66,611km</div>
</div>
</div>

<div style="margin-top: 70px;">

学生時代 2年5ヶ月 ／ 東京に来てから 4ヶ月

</div>

</div>

<!-- 口頭メモ:
- 総移動距離は GeoJSON 軌跡の全セグメント合計（約66,611km）。地球1周 約40,075km なので約1.7周
- 「2年9ヶ月で地球1.7周分も動いてた」と一言そえる
- 友達と行った沖縄旅行で場所の記録を残したくて<br>タイムライン機能を**ON**にしたのがはじまり
-->

---

## 行った場所の広がり

<div style="display: flex; align-items: center; height: 82%; gap: 20px;">
<div style="flex: 52%; text-align: center;">

![h:440px](images/prefecture_map.png)

</div>
<div style="flex: 48%; padding-right: 70px;">

<div style="text-align: center; font-size: 1.1em; line-height: 1.8;">
<div style="color: var(--color-accent); font-weight: 700;">最北端</div>
<div>ナイタイテラス　<span style="font-size: 0.75em; color: var(--color-text-muted);">北海道上士幌町</span></div>
<div style="margin-top: 40px; color: var(--color-accent); font-weight: 700;">最南端</div>
<div>平和祈念公園　<span style="font-size: 0.75em; color: var(--color-text-muted);">沖縄県糸満市</span></div>
</div>

</div>
</div>

<!-- 口頭メモ:
- 行った都道府県を塗った地図。端っこは旅行の外れ値（北海道と沖縄）、普段の生活圏は函館
- 地球1.7周の壮大さのあと、地図で「実は国内」とスケールを落ち着かせ、次の函館ランキングへつなぐ
- 最南端が沖縄＝最初にONにした沖縄旅行の話にもつながる
-->

---

<!-- _class: divider -->

訪問場所で見る私の特徴

---

## 遊びに行った場所ランキング

<div style="text-align: center; margin-top: 80px; font-size: 1.3em; font-weight: 700; line-height: 1.7;">

大学・職場・自宅を除いた<br>
純粋に<span style="color: var(--color-accent);">「遊びに行った場所」</span>の<br>訪問回数ランキング！

</div>

<div style="text-align: center; color: var(--color-text-muted); font-size: 0.8em; margin-top: 40px;">

データ期間 2023-09-21 〜 2026-06-14（898日分）／お出かけ 775回

</div>

<!-- 口頭メモ:
- 誤検出（家の前の信号待ちで来店扱い等）は最初に除いてあります
- 深掘りは時間の都合でカット
-->
---
<!-- _class: divider -->

## 第3位　🥉

---

## 第3位　🥉

<div style="text-align: center; margin-top: 60px;">

# テキサス函館

![bg right:40%](images/IMG_0035.PNG)

<div style="font-size: 2.2em; font-weight: 700; color: var(--color-accent); margin-top: 20px;">46回</div>

<div style="margin-top: 30px; color: #7f8c8d;">ゲームセンター</div>

</div>

<!-- 口頭メモ:
- ゲーセンその1
- 厳密にはシエスタ ハコダテ48回が3位だが、ゲーセン2連発の流れを優先して採用
-->
---

<!-- _class: divider -->

## 第2位　🥈

---

## 第2位　🥈

<div style="text-align: center; margin-top: 60px;">

# ラウンドワン函館店

![bg right:40%](images/IMG_0036.PNG)

<div style="font-size: 2.2em; font-weight: 700; color: var(--color-accent); margin-top: 20px;">58回</div>

<div style="margin-top: 30px; color: #7f8c8d;">ゲームセンター</div>

</div>

<!-- 口頭メモ:
- ゲーセンその2
- テキサスと合わせてゲーセン2店舗で104回
-->

---

<!-- _class: divider -->

## 第1位　🥇

---

## 第1位　🥇

<div style="text-align: center; margin-top: 40px;">

# MEGAドン・キホーテ函館店

![bg right:40%](images/IMG_0037.PNG)

<div style="font-size: 2.6em; font-weight: 700; color: var(--color-accent); margin-top: 20px;">239回</div>

<div style="margin-top: 24px; font-size: 1.2em;">2位の<strong>約4倍</strong>で圧勝🎉</div>

</div>

<!-- 口頭メモ:
- 「2位の4倍です」
- 全店舗合算だと255回
- ピークは19時台（50回）、深夜（22時〜4時）も6回
- シエスタ48回・ラッピ42回は口頭の添えネタに
-->

---

<!-- _class: divider -->

可視化で見る私の生態

---

## 移動経路の可視化

<div style="margin-top: 30px; font-size: 1.15em; line-height: 1.9;">

移動データを地図ツール **kepler.gl** に読み込むと
地図上で動きを**アニメーション再生**できる

</div>


<!-- 口頭メモ:
- ここではスクショを出さず、実演で初めて画面を見せてインパクトを出す
- 仕込み: タイムラインJSON→GeoJSONに変換し、kepler.gl にレイヤー/フィルタ設定済みのタブを用意。本番は再生ボタンだけ
- one_day を東京版→函館版の順に1回ずつ再生する
- 朝に大学へ伸びる線の束、19時にドンキへ伸びる線…生活リズムが地図に浮かぶ
-->
<!-- 録画版に差し替える場合（東京/函館の2本想定）: <video src="videos/kepler_one_day_tokyo.mp4" poster="images/kepler_one_day_tokyo.jpg" controls></video> -->

---

## 移動経路の可視化

<div style="margin-top: 30px; font-size: 1.15em; line-height: 1.9;">

移動データを地図ツール **kepler.gl** に読み込むと
地図上で動きを**アニメーション再生**できる

</div>

<div style="text-align: center; margin-top: 40px; font-size: 1.35em; font-weight: 700; line-height: 1.4;">

898日分の移動を1日に重ねて<br>
<span style="color: var(--color-accent);">東京</span> と <span style="color: var(--color-accent);">函館</span>、2つの生活圏で再生！

</div>

<!-- 口頭メモ:
- ここではスクショを出さず、実演で初めて画面を見せてインパクトを出す
- 仕込み: タイムラインJSON→GeoJSONに変換し、kepler.gl にレイヤー/フィルタ設定済みのタブを用意。本番は再生ボタンだけ
- one_day を東京版→函館版の順に1回ずつ再生する
- 朝に大学へ伸びる線の束、19時にドンキへ伸びる線…生活リズムが地図に浮かぶ
-->
<!-- 録画版に差し替える場合（東京/函館の2本想定）: <video src="videos/kepler_one_day_tokyo.mp4" poster="images/kepler_one_day_tokyo.jpg" controls></video> -->

---

## dawarich

<div style="margin-top: 20px; font-size: 1.05em;">

セルフホストでロケーション履歴を記録・可視化できる **OSS**
Webとネイティブアプリで統計データを見られる

</div>

<div style="margin-top: 50px;">

![](images/2026-06-14_213322.png)

</div>

<!-- 口頭メモ:
- kepler.gl で地図を見せたあとに「自分でもやれるOSS」として紹介
- images/dawarich_stats_*.png（これからセットアップして撮影）
- 統計画面を数枚ドンと見せて驚かせる
-->

---

## dawarich

<div style="display: flex; align-items: center; height: 100%;">
<div style="flex: 50%; text-align: center;">

![w:300px](images/IMG_0041.PNG)

</div>
<div style="flex: 50%; text-align: center;">

![w:300px](images/IMG_0040.PNG)

</div>
</div>

---

## まとめ

<div style="margin-top: 40px; font-size: 1.1em; line-height: 1.9;">

- 旅行の記録がデータで残るから、**思い出を振り返れる**
- 位置情報を可視化すると、**生態が見られて面白い！**
- 自宅サーバーでホストして統計データを見られる **dawarich** もおすすめ

</div>

<!-- 口頭メモ:
- 今回は2年9ヶ月分のデータを可視化したけど、これからも続けたらもっとデータが増えて面白くなる
- 旅行とかに行けばいくほどおもしろく。
- ただし位置情報を常にオンにするのでバッテリー消費が大きくなる点に注意
-->

---

## まとめ

<div style="margin-top: 40px; font-size: 1.1em; line-height: 1.9;">

- 旅行の記録がデータで残るから、**思い出を振り返れる**
- 位置情報を可視化すると、**生態が見られて面白い！**
- 自宅サーバーでホストして統計データを見られる **dawarich** もおすすめ

</div>

<div style="text-align: center; margin-top: 50px; font-size: 1.25em;">

<span style="color: var(--color-accent); font-weight: 700;">みんなもタイムライン機能オンにしよう！<br>タイムラインデータ持っている人は可視化してみてください！</span>

</div>

<!-- 口頭メモ:
- 今回は2年9ヶ月分のデータを可視化したけど、これからも続けたらもっとデータが増えて面白くなる
- 旅行とかに行けばいくほどおもしろく。
- ただし位置情報を常にオンにするのでバッテリー消費が大きくなる点に注意
-->

---

<!-- _class: divider -->

ご清聴ありがとうございました！
