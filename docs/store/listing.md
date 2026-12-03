# Microsoft Store の掲載（下書き）

Partner Center の「ストア登録情報」に写す文。日本語（ja-JP）と英語（en-US）の 2 つ。
価格は無料（exe 版と同じ。Laxshmate・GitHub の Releases でも無料で配っている）。

## 共通の設定

| 項目 | 値 |
|------|----|
| 名前 | Veilr（Partner Center で予約する） |
| 価格 | 無料 |
| 市場 | EU の 27 か国を除くすべて（2026-12-03 運営者の決定。事業者（trader）と申告し、EU では配らない。EU で配ると住所・電話・メールがストアのページに出るため） |
| カテゴリ | 生産性（Productivity）。サブカテゴリなし |
| 対応言語 | 日本語・英語（マニフェストの Resources と同じ） |
| プライバシーポリシーの URL | https://laxshmate.com/legal/privacy |
| Web サイト | https://laxshmate.com/tools/veilr |
| サポートの連絡先 | https://github.com/laxshmate/Veilr/issues |
| 著作権 | Copyright © 2026 laxshmate |
| 個人情報を集めるか | 集めない（通信するコードがない。マニフェストにネットワークの権限もない） |
| 年齢区分（IARC の質問） | 暴力・性的表現・ギャンブル・利用者どうしのやりとり・位置情報・購入 すべて「いいえ」 |
| 動作環境 | Windows 10（1809 以降）/ 11、x64。GPU 高速化は DirectX 11（Feature Level 11_0 以上）の GPU |
| 制限付きの権限 runFullTrust の説明 | 通常のデスクトップアプリ（WPF）として動き、画面の取り込み（DXGI Desktop Duplication / GDI）で、シートの下の画面の色を処理するために使います。 |

## 日本語（ja-JP）

### 説明

```
Veilr（ヴェイラー）は、画面の上の指定した色（初期設定は赤）を隠したり消したりする Windows のツールです。

画面に重ねた半透明の「シート」の下だけを処理します。勉強用の赤シートの代わりに、Word や PDF の問題の赤い答えを隠すときなどに使えます。

■ 2 つのモード
・シートモード: 乗算で重ねて、同じ色の文字を見えなくします（紙の赤シートと同じ仕組み）
・消去モード: 指定した色を見つけて、まわりの色で塗りつぶして消します

■ できること
・色を 1 つ指定すると、濃い赤・薄い赤など同じ系統の色もまとめて消す
・消し方を 3 つ（Chroma Key / Lab Mask / YCbCr）から選ぶ
・スポイトで画面の色を取る（拡大表示つき）
・自動更新で、動画など動く画面にも追従（GPU を使うと 120fps 以上）
・シートをモニター全体に広げる
・色を消した画面を PNG / JPEG / BMP で保存
・色・位置・大きさ・モードは次に起動したときも同じ
・画面の言語は日本語と英語

■ 安全性
・通信しません。ネットワークにつなぐコードはありません
・画面の取り込みは、シートの下の色を処理するためだけに使います。保存・送信はしません（「画像エクスポート」で自分で保存したときだけファイルになります）
・ソースコードはすべて公開しています（MIT License）: https://github.com/laxshmate/Veilr
```

### 製品の機能（1 行ずつ、200 字まで）

```
シートモード: 乗算で重ねて、指定した色の文字を隠す
消去モード: 指定した色をまわりの色で塗りつぶして消す
同じ系統の色（濃い赤・薄い赤など）をまとめて消す
消し方を 3 つから選べる（Chroma Key / Lab Mask / YCbCr）
スポイトで画面の色を取る（拡大表示つき）
自動更新で動画にも追従（GPU 使用時 120fps 以上）
シートをモニター全体に広げる
色を消した画面を PNG / JPEG / BMP で保存
通信しない。ソースコードを公開（MIT License）
```

### 検索語（7 つまで）

```
赤シート / 色を消す / 暗記 / 勉強 / 画面 フィルター / color eraser / red sheet
```

### 新機能（版を出すたびに書く）

```
Microsoft Store で配り始めました（v1.0.6 と同じ機能です）。
```

## 英語（en-US）

### Description

```
Veilr hides or erases a chosen color (red by default) on your screen.

It processes only the area under a semi-transparent "sheet" you place over the screen. Use it as a digital red study sheet, for example to hide red answers in a Word or PDF worksheet.

- Two modes
  Sheet mode: multiply blend that hides text of the same color (the same principle as a physical red sheet)
  Erase mode: detects the chosen color and fills it with the surrounding colors

- Features
  Pick one color and all its shades (dark red, light red, ...) are erased too
  Three erase algorithms: Chroma Key / Lab Mask / YCbCr
  Eyedropper with zoom preview
  Auto refresh follows videos and other moving content (120 fps+ with the GPU)
  Expand the sheet to cover a whole monitor
  Save the erased image as PNG / JPEG / BMP
  Color, position, size and mode are restored on the next start
  English and Japanese UI

- Privacy and safety
  No network access. There is no networking code.
  Screen capture is used only to process the area under the sheet. Nothing is saved or sent unless you use "Export image".
  All source code is public (MIT License): https://github.com/laxshmate/Veilr
```

### Product features

```
Sheet mode: multiply blend hides text of the chosen color
Erase mode: fills the chosen color with the surrounding colors
Erases all shades of the chosen color at once
Three erase algorithms: Chroma Key / Lab Mask / YCbCr
Eyedropper with zoom preview
Auto refresh follows videos (120 fps+ with the GPU)
Expand the sheet to a whole monitor
Save the erased image as PNG / JPEG / BMP
No network access. Open source (MIT License)
```

### Search terms

```
red sheet / color eraser / hide color / study / flashcard / screen filter / answer hider
```

### What's new

```
Now available on Microsoft Store (same features as v1.0.6).
```

## スクリーンショット（まだ撮っていない）

- 1366×768 以上の PNG（1920×1080 で撮る）。日本語用と英語用を別に撮る（画面の言語を切り替えて）
- 撮るもの（README の GIF と同じ場面）: 1) Word の問題にシートを重ねたところ（シートモードで赤い答えが見えない） 2) 消去モードで空欄になったところ 3) スポイトで色を取るところ 4) 設定の画面
- 撮るのは画面に出られる PC で（画面がロック・リモートのときは画面の取り込みが失敗する）
