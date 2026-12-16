# اسکریپت دیپلوی خودکار WaveloT.tech روی Vercel
# PowerShell Script

Write-Host "================================================" -ForegroundColor Cyan
Write-Host "   WaveloT.tech - Vercel Deployment Script" -ForegroundColor Cyan
Write-Host "================================================" -ForegroundColor Cyan
Write-Host ""

# بررسی نصب Vercel CLI
Write-Host "🔍 Checking Vercel CLI..." -ForegroundColor Yellow
$vercelInstalled = Get-Command vercel -ErrorAction SilentlyContinue

if (-not $vercelInstalled) {
    Write-Host "❌ Vercel CLI not found. Installing..." -ForegroundColor Red
    npm install -g vercel
} else {
    $vercelVersion = vercel --version
    Write-Host "✅ Vercel CLI is installed: $vercelVersion" -ForegroundColor Green
}

Write-Host ""

# بررسی وضعیت Git
Write-Host "🔍 Checking Git status..." -ForegroundColor Yellow
$gitStatus = git status --porcelain

if ($gitStatus) {
    Write-Host "⚠️  Uncommitted changes detected. Committing..." -ForegroundColor Yellow
    git add -A
    git commit -m "Pre-deployment commit: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')"
    Write-Host "✅ Changes committed" -ForegroundColor Green
} else {
    Write-Host "✅ Git repository is clean" -ForegroundColor Green
}

Write-Host ""

# دیپلوی روی Vercel
Write-Host "🚀 Starting Vercel deployment..." -ForegroundColor Yellow
Write-Host ""
Write-Host "   Project Name: wavelo" -ForegroundColor Cyan
Write-Host "   Framework: Vite (React + TypeScript)" -ForegroundColor Cyan
Write-Host "   Build Command: npm run build" -ForegroundColor Cyan
Write-Host "   Output Directory: dist" -ForegroundColor Cyan
Write-Host ""

# دیپلوی با تایید خودکار
Write-Host "📦 Deploying to Vercel..." -ForegroundColor Magenta
vercel --prod --yes

Write-Host ""
Write-Host "================================================" -ForegroundColor Cyan
Write-Host "   ✅ Deployment Complete!" -ForegroundColor Green
Write-Host "================================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "🌐 Your site should be live at:" -ForegroundColor Yellow
Write-Host "   https://wavelo.vercel.app" -ForegroundColor Cyan
Write-Host ""
Write-Host "📊 Check deployment status:" -ForegroundColor Yellow
Write-Host "   vercel ls" -ForegroundColor Cyan
Write-Host ""
Write-Host "📝 View deployment logs:" -ForegroundColor Yellow
Write-Host "   vercel logs" -ForegroundColor Cyan
Write-Host ""
