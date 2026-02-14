# Pet Friendly App - Folder Structure Checker (Windows)
# ตรวจสอบว่าโฟลเดอร์ครบหรือไม่

Write-Host "🔍 Pet Friendly App - Folder Structure Checker" -ForegroundColor Cyan
Write-Host "==============================================" -ForegroundColor Cyan
Write-Host ""

$missing = 0

function Check-Folder {
    param($path)
    if (Test-Path $path) {
        Write-Host "✅ $path" -ForegroundColor Green
        return $true
    } else {
        Write-Host "❌ $path (missing)" -ForegroundColor Red
        $script:missing++
        return $false
    }
}

Write-Host "📁 Checking lib/ folders:" -ForegroundColor Yellow
Check-Folder "lib\config"
Check-Folder "lib\models"
Check-Folder "lib\providers"
Check-Folder "lib\services"
Check-Folder "lib\screens"
Check-Folder "lib\widgets"
Check-Folder "lib\utils"

Write-Host ""
Write-Host "📁 Checking assets/ folders:" -ForegroundColor Yellow
Check-Folder "assets\images"
Check-Folder "assets\icons"

Write-Host ""
Write-Host "📁 Checking test/ folders:" -ForegroundColor Yellow
Check-Folder "test"

Write-Host ""
Write-Host "📄 Checking important files:" -ForegroundColor Yellow
Check-Folder "lib\main.dart"
Check-Folder "pubspec.yaml"

Write-Host ""
Write-Host "==============================================" -ForegroundColor Cyan

if ($missing -eq 0) {
    Write-Host "🎉 All folders and files are present!" -ForegroundColor Green
    Write-Host "✅ You're ready to code!" -ForegroundColor Green
} else {
    Write-Host "⚠️  $missing items are missing" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "To create missing folders, run:" -ForegroundColor Cyan
    Write-Host "New-Item -ItemType Directory -Force -Path 'lib\config'" -ForegroundColor White
    Write-Host "New-Item -ItemType Directory -Force -Path 'lib\models'" -ForegroundColor White
    Write-Host "New-Item -ItemType Directory -Force -Path 'lib\providers'" -ForegroundColor White
    Write-Host "New-Item -ItemType Directory -Force -Path 'lib\services'" -ForegroundColor White
    Write-Host "New-Item -ItemType Directory -Force -Path 'lib\screens'" -ForegroundColor White
    Write-Host "New-Item -ItemType Directory -Force -Path 'lib\widgets'" -ForegroundColor White
    Write-Host "New-Item -ItemType Directory -Force -Path 'lib\utils'" -ForegroundColor White
    Write-Host "New-Item -ItemType Directory -Force -Path 'assets\images'" -ForegroundColor White
    Write-Host "New-Item -ItemType Directory -Force -Path 'assets\icons'" -ForegroundColor White
}

Write-Host ""
