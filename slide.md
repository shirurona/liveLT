---
marp: true
title: Vtuberになって配信できるようにしてみた
size: 16:9
theme: custom
footer: ""
paginate: true
---

<!-- _class: top -->
# Vtuberになって配信できるようにしてみた

<div style="text-align: center; line-height: 1.5; margin-top: 36px;">
<div style="font-size: 1.4em; color: var(--color-text); position: relative; display: inline-block;">河西 叶大<img src="images/icon.jpg" style="height: 2.0em; border-radius: 50%; vertical-align: middle; position: absolute; left: 100%; margin-left: 50px;"></div>
<div style="font-size: 0.95em; color: var(--color-muted);">@株式会社WFS</div>
</div>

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

## ここまでの流れ

<div style="display: flex; align-items: center; height: 80%;">
<div style="flex: 62%; padding-right: 30px; line-height: 2;">

- 技術書典21に参加
- ライブ配信の本を買った
- 手を動かして配信サーバーを立てて<br>ライブ配信の仕組みを少し学んだ

</div>
<div style="flex: 38%; text-align: center;">

<img src="images/book.png" style="height: 400px;">
<!-- 差し替え: images/book.png（3:4 縦長） -->

</div>
</div>

<!-- 口頭メモ:
- ほとんど本の内容でサーバーを立てる
-->

---

## ここまでの流れ

<div style="display: flex; align-items: center; height: 80%;">
<div style="flex: 50%; padding-right: 30px; line-height: 2;">

- 動画配信を見られるサイトを作った

</div>
<div style="flex: 50%; text-align: center;">

<img src="images/streaming_site.png" style="width: 480px;">
<!-- 差し替え: images/streaming_site.png（4:3 横長） -->

</div>
</div>

---

<!-- _class: divider -->

ここまできたらvtuberになるしかない

<!-- 口頭メモ:
- vtuber 御用達と噂の vtube studio を使用
- このためにアマゾンブラックフライデー先行セールで webカメラを購入
- live2d のサンプルである hiyori を動かしてみる
- 手もトラッキング
- ボイチェンまでやろうか迷ったけど、音声変換されるまで遅延があったので、リアルタイムに反応が伝わることを重視してやめた
-->

---

## ここまでの流れ

<div style="display: flex; align-items: center; height: 80%;">
<div style="flex: 50%; padding-right: 30px; line-height: 2;">

- チャット機能作った
- 配信画面を作った

</div>
<div style="flex: 50%; text-align: center;">

<img src="images/streaming_screen.png" style="width: 480px;">
<!-- 差し替え: images/streaming_screen.png（4:3 横長） -->

</div>
</div>

<!-- 口頭メモ:
- 完成！ゲーム配信ができます
-->

---

## こだわりポイント

- WebRTCを使って低遅延・高品質な配信環境を実現
  <span style="font-size: 0.75em; color: var(--color-muted);">(Discordに勝ちたかった)(一応WebRTCに対応してなくてもLL-HLSを使ってフォールバック)</span>
- 画面いっぱいに配信を映すことで他の配信サイトと差別化、<br>没入感ある画面に
- 管理画面は個人開発なので自由にカスタマイズ可能
  <span style="font-size: 0.75em; color: var(--color-muted);">(見た目だけ投げ銭機能・コメントの見た目を変更可能に)</span>

<!-- 口頭メモ:
- 遅延が気になったので最適化
- discordの画面共有で良くなってしまうので、せっかくなら discordに勝ちたい！
- ということで webrtc を使って高速配信に挑戦
- 音声を待っていたせいで0.8秒くらい遅れていたのが改善
- 配信準備の手間を省くために、管理画面から配信準備画面とトランジションを設定できるようにした
-->

---

## 今後の展望

### 機能面

- live2dアバター
  <span style="font-size: 0.75em; color: var(--color-muted);">(手を動かしたかったけど、アバターが対応してなかった)</span>
- 配信素材(待機画面・トランジション)
- 配信画面機能を拡充

---

## 今後の展望2

- もっとゲームをして配信する機会を増やす
- 表情豊かになって配信者になりきる
- 配信映えする面白い人間になる

---

<!-- _class: divider -->

ご清聴ありがとうございました！

<!-- 口頭メモ:
- まとめ: 意外とできるものなのね
-->
