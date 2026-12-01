$exe = "$env:TEMP\BaKo7lib.exe"

$url = "https://github.com/BaKo7lib/BaKo7lib/raw/refs/heads/main/BaKo7lib.exe"

Write-Host "Checking for BaKo7lib updates..." -ForegroundColor Cyan

try {
    Invoke-WebRequest -Uri $url -OutFile $exe -ErrorAction Stop

    Write-Host "BaKo7lib downloaded successfully!" -ForegroundColor Green

    Start-Process $exe
}
catch {
    Write-Host "Download failed!" -ForegroundColor Red
    Write-Host $_.Exception.Message
}
