<div align="center">

# 桌面歌词浮层（Desktop Lyric Overlay）

再生中の歌詞 1 行をデスクトップに固定する macOS メニューバーユーティリティ。ドラッグ・ロック・クリック透過に対応。

[简体中文](README.md) · [English](README.en.md) · 日本語 · [한국어](README.ko.md)

[![License: PolyForm NC](https://img.shields.io/badge/License-PolyForm%20NC-orange.svg)](LICENSE)
![Platform](https://img.shields.io/badge/macOS%2013%2B-Apple%20Silicon-lightgrey)
[![Latest release](https://img.shields.io/github/v/release/lidegejingHk/desktop-lyric-overlay?label=release&display_name=tag)](https://github.com/lidegejingHk/desktop-lyric-overlay/releases/latest)

</div>

---

## 対応環境

現在は网易云音乐の macOS クライアントのみに対応しています。他の音楽クライアントは未対応です。Apple Silicon（arm64）と macOS 13 以上が必要です。

## インストール

1. [Releases](https://github.com/lidegejingHk/desktop-lyric-overlay/releases/latest) から最新の `DesktopLyricOverlay-*-macos-arm64.zip` をダウンロードし、解凍して「桌面歌词浮层.app」をアプリケーションへ。同じパッケージは[ダウンロードページ](https://desktop-lyric-overlay.pages.dev/)からも取得できます。
2. 初回起動を macOS がブロックしたら、「システム設定 → プライバシーとセキュリティ」で「このまま開く」を選択。
3. アクセシビリティ権限を求められたら、「システム設定 → プライバシーとセキュリティ → アクセシビリティ」で「桌面歌词浮层」を許可し、アプリを再起動。

確認：`shasum -a 256 DesktopLyricOverlay-*.zip` の結果が[ダウンロードページ](https://desktop-lyric-overlay.pages.dev/)の表示と一致すること。

## 更新と移行

- メニューバーの「アップデートを確認…」から更新できます。アクセシビリティ許可は更新後も維持されます。
- 0.5.x 以前（旧名称）は自動更新されません。旧 App を削除し、本バージョンをインストールしてからアクセシビリティを再許可してください。
- build 2/3/4 などの旧テストビルドも build 1 へ自動アップグレードされません。旧 App を削除し、本バージョンをインストールしてからアクセシビリティを再許可してください。

## 安全と免責

- クライアントのローカル再生状態を読み取ります（ファイルは読み取り専用、メモリ内で解析）。再生コントロールは、ユーザーがクリックしたときのみクライアントの「コントロール」メニューを介して実行します。ログイン・アカウント Cookie の読み取り、クライアントへの注入、プレイヤーウィンドウへの盲クリック、VIP/DRM の回避は行いません。歌詞はメモリ内のみにキャッシュします。
- 再生状態はディスクに書き込まれません。歌詞リクエストは music.163.com に曲 ID のみを送信し、毎日の更新確認は appcast のみを取得します。アカウント・Cookie・テレメトリはありません。
- 本プロジェクトは独立したソース公開のサードパーティツールであり、いかなる音楽プラットフォームとも提携していません。無料・非商業・広告なし・アプリ内課金なしです。
- アプリは現状のまま提供され、明示・黙示を問わずいかなる保証も行いません（PolyForm Noncommercial License 1.0.0 参照）。
- ソースコードは学習・参考用です。支払い/DRM の回避、大規模スクレイピング、著作権侵害、第三者規約違反には使用しないでください。利用にはお使いの音楽クライアントの契約が適用されます。

## 謝辞とローカル読み取り

- 再生状態の形式とキーの参考：[CloudLyrics-for-macOS](https://github.com/hellomyonly55/CloudLyrics-for-macOS)。本プロジェクトは同プロジェクトのソースコードをコピーしていません。MIT 表記の全文は [THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md) を参照してください。
- ローカル読み取りにはキャッシュキーが必要です。キーはリポジトリに含まれません。`~/Library/Application Support/DesktopLyricOverlay/config.json` に設定してください：

```json
{
  "localReader": true,
  "cacheKeyHex": "<32 桁の十六進キー>"
}
```

または環境変数 `DESKTOP_LYRIC_OVERLAY_KEY`（32 桁の十六進）を設定します。変更後はアプリを再起動してください。

- キーがない場合、または `"localReader": false` / `DESKTOP_LYRIC_OVERLAY_DISABLE_LOCAL_READER=1` の場合は、ローカルキャッシュを読まず、アクセシビリティのみで動作します。歌詞機能は利用できません。
- PolyForm Noncommercial 1.0.0 です。再配布前にご自身で法務・コンプライアンス確認を行ってください。本リポジトリは法的助言を提供しません。

## CloudLyrics との違い

本プロジェクトは CloudLyrics の fork ではなく、ソースコードもコピーしていません。参照しているのはローカル再生状態 `lastPlaying` の形式とキーのみです。実装は次のように異なります：

<table width="100%">
<thead>
<tr><th width="20%">項目</th><th>比較<img width="420" height="1" alt="" src="assets/spacer.png"></th></tr>
</thead>
<tbody>
<tr><td>アーキテクチャ</td><td><strong>本プロジェクト</strong>：Rust エンジン + Swift/AppKit ホスト、JSON 行で通信する 2 プロセス<br><strong>CloudLyrics</strong>：Swift 6 単一プロセス、SwiftUI/AppKit</td></tr>
<tr><td>対応プレイヤー</td><td><strong>本プロジェクト</strong>：网易云 macOS のみ<br><strong>CloudLyrics</strong>：网易云 + 酷狗</td></tr>
<tr><td>ローカル読み取り</td><td><strong>本プロジェクト</strong>：<code>.log</code> のみ。アクセシビリティの「コントロール」メニューで照合<br><strong>CloudLyrics</strong>：<code>.log</code> + <code>.ldb</code>。<code>playingList</code> を読み、MediaRemote/CoreAudio も使用</td></tr>
<tr><td>歌詞</td><td><strong>本プロジェクト</strong>：网易云 API。直近 1 曲のみメモリにキャッシュ<br><strong>CloudLyrics</strong>：网易云 + LRCLIB。酷狗のローカル KRC/LRC。ディスクキャッシュ</td></tr>
<tr><td>UI</td><td><strong>本プロジェクト</strong>：デスクトップ NSPanel オーバーレイ。ロック・クリック透過・すべての Space<br><strong>CloudLyrics</strong>：メニューバーの歌詞ウィンドウ。1/2 行、翻訳</td></tr>
<tr><td>プラットフォーム</td><td><strong>本プロジェクト</strong>：Apple Silicon、macOS 13+<br><strong>CloudLyrics</strong>：Universal、macOS 14+</td></tr>
<tr><td>キー</td><td><strong>本プロジェクト</strong>：実行時 config/env。未設定時はアクセシビリティのみ<br><strong>CloudLyrics</strong>：ソース内の静的キー</td></tr>
</tbody>
</table>

参考プロジェクト：<https://github.com/hellomyonly55/CloudLyrics-for-macOS>。第三者表記の全文：[THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md)。

## 開発

Rust がローカルファイルを読み取り専用で読み、メモリ内で解析します。Swift/AppKit がオーバーレイを描画します。

```bash
cargo test && ./scripts/test-swift.sh
./scripts/build-app.sh
```

## ライセンス

[PolyForm Noncommercial 1.0.0](LICENSE)；商用利用には作者の書面による許可が必要です。サードパーティの表記は [THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md) を参照してください。
