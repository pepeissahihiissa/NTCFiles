# --- 設定 ---
$inputGltf = "NewSponza_Main_glTF_003.gltf"
$outputGltf = "NewSponza_Main_glTF_003_dds.gltf"
$texDir = "textures"         # 元のテクスチャフォルダ
$ddsDir = "textures_dds"     # DDS保存先フォルダ

# 1. DDS出力フォルダ作成
if (!(Test-Path $ddsDir)) { New-Item -ItemType Directory $ddsDir }

# 2. texconv で PNG を BC7 一括変換
Write-Host "Converting PNGs to BC7 DDS..." -ForegroundColor Cyan
& texconv.exe -f BC7_UNORM -y -o $ddsDir "$texDir\*.png"

# 3. .gltf ファイルの文字列を置換
Write-Host "Updating glTF references..." -ForegroundColor Cyan
(Get-Content $inputGltf) `
    -replace "$texDir/", "$ddsDir/" `
    -replace "\.png", ".dds" | `
    Set-Content $outputGltf

Write-Host "Done! Output: $outputGltf" -ForegroundColor Green