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
   - `hostUrl`: link host untuk PowerTunnel, kosongkan `""` untuk menyembunyikan
2. `download/GTYD-Windows.bat`, dua baris paling atas: `GTYD_NAME` dan `GTYD_IP`.

Simpan lalu upload ulang kedua file itu.
