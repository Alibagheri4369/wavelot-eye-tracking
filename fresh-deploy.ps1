# Fresh Deployment - Start from scratch
Write-Host "🧹 Cleaning old deployment data..." -ForegroundColor Yellow
Remove-Item -Recurse -Force .vercel -ErrorAction SilentlyContinue

Write-Host "✅ Clean!" -ForegroundColor Green
Write-Host ""

Write-Host "🚀 Starting Fresh Deployment..." -ForegroundColor Cyan
Write-Host ""

# Change to project directory and deploy
Set-Location "C:\Users\Alibexar\Downloads\helder-—-product-launch"

# Deploy without any cached data
vercel --scope alibagheri4369-gmailcoms-projects

Write-Host ""
Write-Host "🎉 Deployment Complete!" -ForegroundColor Green
