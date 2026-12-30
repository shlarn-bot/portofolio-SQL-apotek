-- =========================================================
-- 02_data_awal.sql
-- Data simulasi operasional Apotek 
-- =========================================================

INSERT OR IGNORE INTO kategori (id_kategori, nama_kategori) VALUES
(1, 'Obat Bebas & Analgesik'),
(2, 'Antibiotik & Resep'),
(3, 'Vitamin & Suplemen'),
(4, 'Alat Kesehatan & BHP');

INSERT OR IGNORE INTO obat (
    kode_sku, nama_obat, id_kategori, satuan, wajib_resep,
    stok_awal, harga_satuan, batas_stok_minimal, tanggal_kedaluwarsa
) VALUES
('APT-001', 'Paracetamol 500mg Strip', 1, 'Strip', 0, 150, 8500, 60, '2027-08-15'),
('APT-002', 'Amoxicillin 500mg Strip', 2, 'Strip', 1, 70, 14500, 35, '2027-04-30'),
('APT-003', 'Vitamin C 1000mg Botol', 3, 'Botol', 0, 45, 42000, 20, '2027-11-20'),
('APT-004', 'Masker Medis 3-Ply Box', 4, 'Box', 0, 30, 28000, 25, '2028-06-01'),
('APT-005', 'Antasida Doen Tablet Strip', 1, 'Strip', 0, 90, 7000, 40, '2027-02-18'),
('APT-006', 'Alcohol Swab Box (100s)', 4, 'Box', 0, 18, 24000, 15, '2027-09-10'),
('APT-007', 'Cetirizine 10mg Strip', 1, 'Strip', 0, 55, 11000, 25, '2027-01-25');

INSERT OR IGNORE INTO mutasi_stok (id_transaksi, tanggal_transaksi, kode_sku, jenis_mutasi, jumlah, saluran, catatan) VALUES
('TRX-101', '2026-12-20', 'APT-001', 'KELUAR', 95, 'Kasir', 'Penjualan harian'),
('TRX-102', '2026-12-21', 'APT-001', 'MASUK', 60, 'Distributor', 'Restock PBF'),
('TRX-103', '2026-12-21', 'APT-002', 'KELUAR', 40, 'Resep', 'Penebusan resep dokter'),
('TRX-104', '2026-12-22', 'APT-004', 'KELUAR', 12, 'Kasir', 'Penjualan umum'),
('TRX-105', '2026-12-23', 'APT-005', 'KELUAR', 58, 'Kasir', 'Keluhan lambung'),
('TRX-106', '2026-12-24', 'APT-003', 'MASUK', 20, 'Distributor', 'Stok suplemen'),
('TRX-107', '2026-12-26', 'APT-006', 'KELUAR', 6, 'Klinik', 'Kebutuhan tindakan'),
('TRX-108', '2026-12-28', 'APT-007', 'KELUAR', 34, 'Kasir', 'Alergi musiman');