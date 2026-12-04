@echo off
title GTYD - Host Windows
net session >nul 2>&1
if errorlevel 1 (
  echo Meminta izin Administrator...
  powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
  exit /b
)
echo.
echo   GTYD - Growtopia Private Server
echo   1 = Pasang host GTYD
echo   2 = Hapus host GTYD (kembali ke Growtopia asli)
echo.
choice /c 12 /n /m "Pilih 1 atau 2: "
set "HOSTMODE=pasang"
if errorlevel 2 set "HOSTMODE=hapus"
powershell -NoProfile -ExecutionPolicy Bypass -Command "$s = [IO.File]::ReadAllText('%~f0') -split '(?m)^:PS\r?$'; Invoke-Expression $s[1]"
pause
exit /b
:PS
$ErrorActionPreference = 'Stop'
$hosts = Join-Path $env:WINDIR 'System32\drivers\etc\hosts'
try {
    $keep = @(Get-Content -LiteralPath $hosts | Where-Object { $_ -notmatch 'growtopia[12]\.com' })
    if ($env:HOSTMODE -eq 'hapus') {
        Set-Content -LiteralPath $hosts -Value $keep -Encoding ASCII
        Write-Host 'Host GTYD sudah dihapus.' -ForegroundColor Green
    } else {
        [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
        $text = $null
        foreach ($u in 'https://gtyd.my.id/android', 'http://gtyd.my.id/android') {
            try { $text = (Invoke-WebRequest -Uri $u -UseBasicParsing -TimeoutSec 15).Content; break } catch { }
        }
        if ($null -eq $text) { throw 'Tidak bisa mengambil daftar host dari gtyd.my.id. Cek koneksi internet.' }
        if ($text -is [byte[]]) { $text = [Text.Encoding]::UTF8.GetString($text) }
        $add = @($text -split "`r?`n" | Where-Object { $_ -match '^\s*\d{1,3}(\.\d{1,3}){3}\s+\S*growtopia[12]\.com\s*$' } | ForEach-Object { $_.Trim() })
        if ($add.Count -eq 0) { throw 'Daftar host dari server kosong.' }
        Copy-Item -LiteralPath $hosts -Destination ($hosts + '.sebelum-gtyd') -Force
        Set-Content -LiteralPath $hosts -Value ($keep + $add) -Encoding ASCII
        Write-Host 'Host GTYD terpasang:' -ForegroundColor Green
        $add | ForEach-Object { Write-Host "  $_" }
    }
    ipconfig /flushdns | Out-Null
    Write-Host 'Selesai. Buka Growtopia sekarang.'
} catch {
    Write-Host ('GAGAL: ' + $_.Exception.Message) -ForegroundColor Red
}
