# Microsoft Store（MSIX）

Veilr は 2 つの形で配る。どちらも同じソースから作る。

| 形 | 作り方 | 配る場所 | 設定の保存先 |
|----|--------|----------|--------------|
| exe（ポータブル） | `build.bat`（リリースは GitHub Actions の release.yml） | Laxshmate・GitHub の Releases | exe の隣の `Veilr_settings.json` |
| MSIX | `packaging\build-msix.ps1` | Microsoft Store | `%LOCALAPPDATA%\Veilr\Veilr_settings.json`（インストール先は書き込めないため。`Helpers/PackageInfo.cs`） |

## ファイル

- `AppxManifest.template.xml` — マニフェストのひな形（`{{...}}` を build-msix.ps1 が埋める）
- `store-identity.json` — Partner Center で名前を予約したときの値（Identity の Name・Publisher・PublisherDisplayName）。無いときは `store-identity.example.json` の仮の値で作る（中身の確認用。ストアには出せない）
- `Assets/` — ロゴ（`render-assets.mjs` で `src/Veilr/Resources/veilr-icon.svg` から作った PNG）
- `out/` — 出力（コミットしない）
- 掲載文の下書きは `docs/store/listing.md`

## 作る

```powershell
.\packaging\build-msix.ps1            # → packaging\out\Veilr_<版>.0_x64.msix
.\packaging\build-msix.ps1 -Arch arm64
```

- 版は `src/Veilr/Veilr.csproj` の `<Version>`（1.0.6 → 1.0.6.0）。ストアに出すたびに上げる（同じ版は出せない）
- 署名しない。ストアが署名する

## 出すまで（初回）

1. Partner Center の開発者登録（個人。運営者がする）
2. アプリの名前「Veilr」を予約 →「製品 ID」の画面の値を `store-identity.json` に書く
3. `build-msix.ps1` で作る → 手元で入れて動かす（下）→ Windows App Certification Kit で確かめる
4. 申請: 価格（無料）・市場・年齢区分・掲載文（`docs/store/listing.md`）・スクリーンショット・パッケージ（.msix）を入れて提出 → 審査（数日）

## 手元で動かす

ストアに出す前に、MSIX の形で動くかを確かめる（設定の保存・設定を変えたあとの再起動・GPU・トレイ）。

- 開発者モードがオンなら: `Add-AppxPackage -Register packaging\out\layout-x64\AppxManifest.xml`（署名なしで入る。消すのは `Get-AppxPackage *Veilr* | Remove-AppxPackage`）
- オフなら: 自己署名の証明書で署名し、その証明書を「信頼されたユーザー」に入れてから `Add-AppxPackage`
