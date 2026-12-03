# Microsoft Store 用の MSIX を作る（exe 版の build.bat とは別。どちらも同じソースから作る）
#   .\packaging\build-msix.ps1                 # store-identity.json の値で作る（ストアに出す .msix）
#   .\packaging\build-msix.ps1 -Arch arm64     # ARM 版
# 出力: packaging\out\Veilr_<版>_<arch>.msix（署名しない。ストアに出すとストアが署名する）
# store-identity.json が無いときは store-identity.example.json の仮の値で作る（中身の確認用。ストアには出せない）
param(
    [ValidateSet('x64', 'arm64')] [string] $Arch = 'x64'
)
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$pkg = $PSScriptRoot
$out = Join-Path $pkg 'out'
$layout = Join-Path $out "layout-$Arch"

# 版は csproj の <Version>（1.0.6 → 1.0.6.0。ストアは 4 つ目を 0 にする決まり）
[xml] $csproj = Get-Content (Join-Path $root 'src\Veilr\Veilr.csproj')
$ver = ($csproj.Project.PropertyGroup | Where-Object { $_.Version } | Select-Object -First 1).Version
$version = "$ver.0"

$idFile = Join-Path $pkg 'store-identity.json'
if (-not (Test-Path $idFile)) {
    Write-Warning 'store-identity.json がないので仮の値で作ります（ストアには出せません）。Partner Center で名前を予約したら値を書いてください'
    $idFile = Join-Path $pkg 'store-identity.example.json'
}
$id = Get-Content $idFile -Raw -Encoding UTF8 | ConvertFrom-Json

# makeappx.exe（Windows SDK の新しい版）
$makeappx = Get-ChildItem "${env:ProgramFiles(x86)}\Windows Kits\10\bin\10.*\x64\makeappx.exe" -ErrorAction SilentlyContinue |
    Sort-Object { [version]$_.Directory.Parent.Name } | Select-Object -Last 1
if (-not $makeappx) { throw 'makeappx.exe が見つかりません。Windows SDK を入れてください' }
$makepri = Join-Path $makeappx.DirectoryName 'makepri.exe'

# 1) 発行（自己完結。MSIX は 1 つの exe にまとめず、フォルダのまま入れる）
#    .NET の他の言語のリソース（ko・de など）は入れない。入れると、ストアが対応言語に数えてしまう（Veilr は日本語と英語だけ）
if (Test-Path $layout) { Remove-Item $layout -Recurse -Force }
dotnet publish (Join-Path $root 'src\Veilr') -c Release -r "win-$Arch" --self-contained -p:PublishSingleFile=false '-p:SatelliteResourceLanguages=ja%3Ben' -o $layout
if ($LASTEXITCODE -ne 0) { throw 'dotnet publish に失敗しました' }
Get-ChildItem $layout -Filter *.pdb | Remove-Item

# 2) ロゴとマニフェスト
Copy-Item (Join-Path $pkg 'Assets') (Join-Path $layout 'Assets') -Recurse
$manifest = (Get-Content (Join-Path $pkg 'AppxManifest.template.xml') -Raw -Encoding UTF8).
    Replace('{{IdentityName}}', $id.IdentityName).
    Replace('{{Publisher}}', [Security.SecurityElement]::Escape($id.Publisher)).
    Replace('{{PublisherDisplayName}}', [Security.SecurityElement]::Escape($id.PublisherDisplayName)).
    Replace('{{Version}}', $version).
    Replace('{{Arch}}', $Arch)
[IO.File]::WriteAllText((Join-Path $layout 'AppxManifest.xml'), $manifest, (New-Object Text.UTF8Encoding $false))

# 3) リソースの索引（resources.pri）。ロゴの scale-200・targetsize-48 などをここから選ぶので、無いと makeappx が通らない
$priConfig = Join-Path $out 'priconfig.xml'
& $makepri createconfig /cf $priConfig /dq ja-JP_en-US /pv 10.0.0 /o | Out-Null
if ($LASTEXITCODE -ne 0) { throw 'makepri createconfig に失敗しました' }
& $makepri new /pr $layout /cf $priConfig /mn (Join-Path $layout 'AppxManifest.xml') /of (Join-Path $layout 'resources.pri') /o | Out-Null
if ($LASTEXITCODE -ne 0) { throw 'makepri new に失敗しました' }

# 4) 包む
$msix = Join-Path $out "Veilr_${version}_$Arch.msix"
& $makeappx.FullName pack /d $layout /p $msix /o
if ($LASTEXITCODE -ne 0) { throw 'makeappx に失敗しました' }
Write-Host "できました: $msix" -ForegroundColor Green

