# Push to GitHub Script
# این اسکریپت پروژه را به GitHub push می‌کند

Write-Host "================================================" -ForegroundColor Cyan
Write-Host "   Push WaveloT.tech to GitHub" -ForegroundColor Cyan
Write-Host "================================================" -ForegroundColor Cyan
Write-Host ""

# دریافت username GitHub از کاربر
Write-Host "لطفاً username GitHub خود را وارد کنید:" -ForegroundColor Yellow
$username = Read-Host "GitHub Username"

if ([string]::IsNullOrWhiteSpace($username)) {
    Write-Host "❌ Username خالی است! اسکریپت متوقف شد." -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "📂 رفتن به پوشه پروژه..." -ForegroundColor Yellow
Set-Location "C:\Users\Alibexar\Downloads\helder-—-product-launch"

Write-Host "🔗 اضافه کردن GitHub remote..." -ForegroundColor Yellow
$repoUrl = "https://github.com/$username/wavelo.git"
Write-Host "   Repository: $repoUrl" -ForegroundColor Cyan

# حذف remote قبلی (اگر وجود دارد)
git remote remove origin 2>$null

# اضافه کردن remote جدید
git remote add origin $repoUrl

if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ خطا در اضافه کردن remote!" -ForegroundColor Red
    exit 1
}

Write-Host "✅ Remote اضافه شد!" -ForegroundColor Green
Write-Host ""

Write-Host "📦 Commit کردن تغییرات..." -ForegroundColor Yellow
git add -A
git commit -m "Ready for Vercel deployment" -ErrorAction SilentlyContinue

Write-Host "🚀 Push به GitHub..." -ForegroundColor Yellow
Write-Host ""
Write-Host "   ⚠️ اگر authentication خواست:" -ForegroundColor Yellow
Write-Host "   - Username: $username" -ForegroundColor Cyan
Write-Host "   - Password: Personal Access Token خود را وارد کنید" -ForegroundColor Cyan
Write-Host ""

git branch -M main
git push -u origin main

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "================================================" -ForegroundColor Cyan
    Write-Host "   ✅ موفق! پروژه به GitHub push شد" -ForegroundColor Green
    Write-Host "================================================" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "🌐 ریپازیتوری شما:" -ForegroundColor Yellow
    Write-Host "   https://github.com/$username/wavelo" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "📝 مرحله بعدی:" -ForegroundColor Yellow
    Write-Host "   1. به https://vercel.com/new بروید" -ForegroundColor White
    Write-Host "   2. ریپازیتوری 'wavelo' را import کنید" -ForegroundColor White
    Write-Host "   3. روی Deploy کلیک کنید" -ForegroundColor White
    Write-Host ""
    Write-Host "🎉 تمام!" -ForegroundColor Green
} else {
    Write-Host ""
    Write-Host "================================================" -ForegroundColor Red
    Write-Host "   ❌ خطا در push!" -ForegroundColor Red
    Write-Host "================================================" -ForegroundColor Red
    Write-Host ""
    Write-Host "💡 راه‌حل‌های احتمالی:" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "1️⃣ مطمئن شوید ریپازیتوری را در GitHub ساختید:" -ForegroundColor White
    Write-Host "   https://github.com/new" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "2️⃣ از Personal Access Token استفاده کنید:" -ForegroundColor White
    Write-Host "   GitHub > Settings > Developer settings > Tokens" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "3️⃣ از GitHub Desktop استفاده کنید:" -ForegroundColor White
    Write-Host "   https://desktop.github.com" -ForegroundColor Cyan
    Write-Host ""
}

Write-Host ""
Write-Host "Press any key to exit..."
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
