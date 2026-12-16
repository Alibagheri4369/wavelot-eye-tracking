# Auto Deploy Script for Vercel
Write-Host "🚀 Starting Automatic Deployment..." -ForegroundColor Cyan
Write-Host ""

# Inputs for Vercel CLI
$inputs = @"
n
wavelo
./
"@

# Run vercel with inputs
$inputs | vercel --scope alibagheri4369-gmailcoms-projects

Write-Host ""
Write-Host "✅ Deployment initiated!" -ForegroundColor Green
