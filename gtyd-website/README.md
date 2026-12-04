# GTYD Website

Halaman website GTYD (Growtopia Private Server).

Isi folder ini diambil dari `D:\GTYD\server\gtps-http-cpp\public`, tanpa folder `cache`.

- `index.html`: halaman utama
- `assets/`, `branding/`: CSS dan gambar
- `download/GTYD-Windows.bat`: skrip pengaturan hosts untuk pemain PC

## Mengganti nama dan host server (manual)

1. `index.html`, bagian `PENGATURAN MANUAL` di dalam `<script>`:
   - `name`: nama server
   - `ip`: IP server game (daftar host dibuat otomatis dari IP ini)
   - `hostUrl`: `"auto"` = alamat website ini + `/android`, atau link lengkap, atau `""` untuk menyembunyikan
2. `android.txt`: daftar host untuk PowerTunnel (dibuka lewat `https://<website>/android`, diatur oleh `vercel.json`)
3. `download/GTYD-Windows.bat`, dua baris paling atas: `GTYD_NAME` dan `GTYD_IP`.

Kalau IP server berubah, samakan IP di ketiga file itu, lalu upload ulang.
