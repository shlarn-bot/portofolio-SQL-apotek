# Sistem Manajemen & Analisis Stok Apotek (SQL Portfolio)

Proyek portofolio SQL dan Python untuk mengelola, memantau, dan menganalisis data inventaris apotek menggunakan **SQLite**. Proyek ini mencakup perancangan skema database relasional, pengisian data awal, kueri analitik operasional (batas stok minimal, kedaluwarsa, dan audit data), serta ekspor ringkasan stok.

## Struktur Proyek

```text
portofolio-sql-apotek/
├── 01_skema_database.sql   # Pembuatan tabel dan relasi database apotek
├── 02_data_awal.sql        # Data awal (seed data) obat, kategori, dan mutasi stok
├── 03_kueri_analisis.sql   # Kueri view ringkasan stok, batas minimal, kedaluwarsa & audit data
├── apotek.db               # File database SQLite
├── apotek.py               # Skrip Python untuk pengelolaan/interaksi database
├── app.py                  # Aplikasi utama Python
└── ekspor/                 # Hasil ekspor data laporan (mis. ringkasan_stok.csv)
