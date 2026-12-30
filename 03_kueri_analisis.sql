-- =========================================================
-- 03_kueri_analisis.sql
-- Kueri Operasional, Batas Stok Minimal, Kedaluwarsa & Audit Data
-- =========================================================

CREATE VIEW IF NOT EXISTS v_ringkasan_stok_apotek AS
SELECT
    o.kode_sku,
    o.nama_obat,
    k.nama_kategori,
    o.wajib_resep,
    o.stok_awal,
    COALESCE(SUM(CASE WHEN m.jenis_mutasi = 'MASUK' THEN m.jumlah ELSE 0 END), 0) AS total_masuk,
    COALESCE(SUM(CASE WHEN m.jenis_mutasi = 'KELUAR' THEN m.jumlah ELSE 0 END), 0) AS total_keluar,
    o.stok_awal
      + COALESCE(SUM(CASE WHEN m.jenis_mutasi = 'MASUK' THEN m.jumlah ELSE 0 END), 0)
      - COALESCE(SUM(CASE WHEN m.jenis_mutasi = 'KELUAR' THEN m.jumlah ELSE 0 END), 0) AS stok_akhir,
    o.batas_stok_minimal,
    o.harga_satuan,
    o.tanggal_kedaluwarsa
FROM obat o
JOIN kategori k ON o.id_kategori = k.id_kategori
LEFT JOIN mutasi_stok m ON o.kode_sku = m.kode_sku
GROUP BY
    o.kode_sku, o.nama_obat, k.nama_kategori, o.wajib_resep,
    o.stok_awal, o.batas_stok_minimal, o.harga_satuan, o.tanggal_kedaluwarsa;

-- 1. Daftar obat/alkes yang perlu restock segera
SELECT kode_sku, nama_obat, nama_kategori, stok_akhir, batas_stok_minimal
FROM v_ringkasan_stok_apotek
WHERE stok_akhir <= batas_stok_minimal
ORDER BY stok_akhir ASC;

-- 2. Pemantauan kedaluwarsa (60 hari dari 2026-12-29)
SELECT kode_sku, nama_obat, stok_akhir, tanggal_kedaluwarsa
FROM v_ringkasan_stok_apotek
WHERE tanggal_kedaluwarsa <= DATE('2026-12-29', '+60 days')
ORDER BY tanggal_kedaluwarsa ASC;

-- 3. Nilai inventaris per kategori
SELECT
    nama_kategori,
    COUNT(*) AS total_sku,
    SUM(stok_akhir * harga_satuan) AS nilai_inventaris
FROM v_ringkasan_stok_apotek
GROUP BY nama_kategori
HAVING SUM(stok_akhir * harga_satuan) > 0
ORDER BY nilai_inventaris DESC;