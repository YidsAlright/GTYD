@echo off
rem ===== PENGATURAN MANUAL: ubah nama dan IP server di sini =====
set "GTYD_NAME=GTYD"
set "GTYD_IP=192.168.1.12"
rem ============================================================
title %GTYD_NAME% - Host Windows
net session >nul 2>&1
if errorlevel 1 (
  echo Meminta izin Administrator...
  powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
  exit /b
)
echo.
echo   %GTYD_NAME% - Growtopia Private Server  (IP %GTYD_IP%)
echo   1 = Pasang host %GTYD_NAME%
echo   2 = Hapus host %GTYD_NAME% (kembali ke Growtopia asli)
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
        Write-Host ('Host ' + $env:GTYD_NAME + ' sudah dihapus.') -ForegroundColor Green
    } else {
        $ip = $env:GTYD_IP.Trim()
        if ($ip -notmatch '^\d{1,3}(\.\d{1,3}){3}$') { throw 'IP server di bagian atas file .bat belum benar.' }
        $add = @('growtopia1.com', 'growtopia2.com', 'www.growtopia1.com', 'www.growtopia2.com' | ForEach-Object { $ip + ' ' + $_ })
        Copy-Item -LiteralPath $hosts -Destination ($hosts + '.sebelum-gtyd') -Force
        Set-Content -LiteralPath $hosts -Value ($keep + $add) -Encoding ASCII
        Write-Host ('Host ' + $env:GTYD_NAME + ' terpasang:') -ForegroundColor Green
        $add | ForEach-Object { Write-Host "  $_" }
    }
    ipconfig /flushdns | Out-Null
    Write-Host 'Selesai. Buka Growtopia sekarang.'
} catch {
    Write-Host ('GAGAL: ' + $_.Exception.Message) -ForegroundColor Red
}
