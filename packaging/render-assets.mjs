// ストア（MSIX）用のロゴを src/Veilr/Resources/veilr-icon.svg から作る
// 使い方: node packaging/render-assets.mjs <playwright のあるフォルダ>（例: C:\workspace\laxshmate）
// 作り直すときだけ流す（作った PNG はコミットしてある）
import { createRequire } from 'node:module'
import fs from 'node:fs'
import path from 'node:path'

const root = path.resolve(path.dirname(new URL(import.meta.url).pathname.replace(/^\/([A-Za-z]:)/, '$1')), '..')
const require = createRequire(path.join(process.argv[2] ?? process.cwd(), 'package.json'))
const { chromium } = require('playwright')

const svg = fs.readFileSync(path.join(root, 'src/Veilr/Resources/veilr-icon.svg'), 'utf8')
const out = path.join(root, 'packaging/Assets')

// [ファイル名, 幅, 高さ, アイコンの大きさ（割合）]
const square = (name, size, ratio = 1) => [name, size, size, ratio]
const targets = [
    // タスクバー・スタートの一覧（44x44）。targetsize は余白なし、scale は余白あり
    ...[16, 24, 32, 48, 256].flatMap((s) => [square(`Square44x44Logo.targetsize-${s}.png`, s), square(`Square44x44Logo.targetsize-${s}_altform-unplated.png`, s)]),
    square('Square44x44Logo.scale-100.png', 44, 0.8),
    square('Square44x44Logo.scale-200.png', 88, 0.8),
    // スタートのタイル
    square('Square150x150Logo.scale-100.png', 150, 0.6),
    square('Square150x150Logo.scale-200.png', 300, 0.6),
    ['Wide310x150Logo.scale-100.png', 310, 150, 0.6],
    ['Wide310x150Logo.scale-200.png', 620, 300, 0.6],
    // ストアの一覧・インストーラー
    square('StoreLogo.scale-100.png', 50),
    square('StoreLogo.scale-200.png', 100),
]

const browser = await chromium.launch(process.env.PLAYWRIGHT_CHROMIUM_PATH ? { executablePath: process.env.PLAYWRIGHT_CHROMIUM_PATH } : {})
const page = await browser.newPage()
for (const [name, w, h, ratio] of targets) {
    const icon = Math.round(Math.min(w, h) * ratio)
    await page.setViewportSize({ width: w, height: h })
    await page.setContent(
        `<html><body style="margin:0;width:${w}px;height:${h}px;display:flex;align-items:center;justify-content:center;background:transparent">` +
            svg.replace('<svg ', `<svg style="width:${icon}px;height:${icon}px" `) +
            '</body></html>',
    )
    await page.screenshot({ path: path.join(out, name), omitBackground: true })
}
await browser.close()
console.log(`${targets.length} 枚を ${out} に書き出しました`)
