-- =========================================================
-- 01_skema_database.sql
-- Proyek Portofolio SQL: Sistem Inventaris & Audit Apotek
-- =========================================================

CREATE TABLE IF NOT EXISTS kategori (
    id_kategori INTEGER PRIMARY KEY,
    nama_kategori TEXT NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS obat (
    kode_sku TEXT PRIMARY KEY,
    nama_obat TEXT NOT NULL,
    id_kategori INTEGER NOT NULL,
    satuan TEXT NOT NULL,
    wajib_resep INTEGER NOT NULL DEFAULT 0 CHECK (wajib_resep IN (0, 1)),
    stok_awal INTEGER NOT NULL CHECK (stok_awal >= 0),
    harga_satuan REAL NOT NULL CHECK (harga_satuan >= 0),
    batas_stok_minimal INTEGER NOT NULL CHECK (batas_stok_minimal >= 0),
    tanggal_kedaluwarsa TEXT NOT NULL,
    FOREIGN KEY (id_kategori) REFERENCES kategori(id_kategori)
);

CREATE TABLE IF NOT EXISTS mutasi_stok (
    id_transaksi TEXT PRIMARY KEY,
    tanggal_transaksi TEXT NOT NULL,
    kode_sku TEXT NOT NULL,
    jenis_mutasi TEXT NOT NULL CHECK (jenis_mutasi IN ('MASUK', 'KELUAR')),
    jumlah INTEGER NOT NULL CHECK (jumlah > 0),
    saluran TEXT NOT NULL,
    catatan TEXT,
    FOREIGN KEY (kode_sku) REFERENCES obat(kode_sku)
);