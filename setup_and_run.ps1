# Check if Node.js is installed
Write-Host "🔍 Checking for Node.js..." -ForegroundColor Cyan

try {
    $npmVersion = npm --version
    Write-Host "✅ Node.js is already installed (npm v$npmVersion)" -ForegroundColor Green
}
catch {
    Write-Host "⚠️ Node.js is NOT installed or not in PATH." -ForegroundColor Yellow
    Write-Host "🔄 Attempting to install Node.js (LTS) via Windows Package Manager (winget)..." -ForegroundColor Cyan
    
    try {
        # Try to install Node.js LTS using winget
        winget install -e --id OpenJS.NodeJS.LTS
        
        # Refresh environment variables to pick up the new PATH
        $env:Path = [System.Environment]::GetEnvironmentVariable("Path","Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path","User")
        
        Write-Host "✅ Node.js installation command completed." -ForegroundColor Green
        Write-Host "⚠️ YOU MUST RESTART YOUR TERMINAL NOW to use the new 'npm' command." -ForegroundColor Yellow
        Write-Host "Please restart this terminal and run this script again." -ForegroundColor Yellow
        exit
    }
    catch {
        Write-Host "❌ Cloud not install Node.js automatically." -ForegroundColor Red
        Write-Host "👉 Please install it manually from: https://nodejs.org/" -ForegroundColor White
        exit
    }
}

# Install Backend Dependencies
Write-Host "`n📦 Installing Backend Dependencies..." -ForegroundColor Cyan
Push-Location "backend"
try {
    npm install
}
catch {
    Write-Host "❌ Failed to install backend dependencies." -ForegroundColor Red
    Pop-Location
    exit
}
Pop-Location

# Install Frontend Dependencies
Write-Host "`n📦 Installing Frontend Dependencies..." -ForegroundColor Cyan
Push-Location "frontend"
try {
    npm install
}
catch {
    Write-Host "❌ Failed to install frontend dependencies." -ForegroundColor Red
    Pop-Location
    exit
}
Pop-Location

Write-Host "`n🎉 Setup complete!" -ForegroundColor Green
Write-Host "🚀 Starting Application..." -ForegroundColor Cyan

# Start Backend (in background)
Start-Process -FilePath "npm" -ArgumentList "run dev" -WorkingDirectory "$PSScriptRoot\backend" -NoNewWindow
Write-Host "✅ Backend server started" -ForegroundColor Green

# Start Frontend (this will keep the script running or open browser)
Write-Host "✅ Starting Frontend server..." -ForegroundColor Green
Set-Location "frontend"
npm run dev
