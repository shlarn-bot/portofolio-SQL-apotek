import csv
import sqlite3
from pathlib import Path

FOLDER_DASAR = Path(__file__).resolve().parent
LOKASI_DB = FOLDER_DASAR / "apotek.db"
FOLDER_EKSPOR = FOLDER_DASAR / "ekspor"


def jalankan_file_sql(koneksi: sqlite3.Connection, path_sql: Path) -> None:
    teks_sql = path_sql.read_text(encoding="utf-8")
    koneksi.executescript(teks_sql)


def ekspor_kueri(koneksi: sqlite3.Connection, kueri: str, file_csv: Path) -> None:
    kursor = koneksi.execute(kueri)
    baris = kursor.fetchall()
    header = [kolom[0] for kolom in kursor.description]
    with file_csv.open("w", newline="", encoding="utf-8") as f:
        penulis = csv.writer(f)
        penulis.writerow(header)
        penulis.writerows(baris)


def utama() -> None:
    FOLDER_EKSPOR.mkdir(exist_ok=True)
    koneksi = sqlite3.connect(LOKASI_DB)
    try:
        jalankan_file_sql(koneksi, FOLDER_DASAR / "01_skema_database.sql")
        jalankan_file_sql(koneksi, FOLDER_DASAR / "02_data_awal.sql")
        teks_kueri = (FOLDER_DASAR / "03_kueri_analisis.sql").read_text(encoding="utf-8")
        pernyataan_view = teks_kueri.split("-- 1. Daftar obat/alkes")[0]
        koneksi.executescript(pernyataan_view)

        ekspor_kueri(
            koneksi,
            "SELECT * FROM v_ringkasan_stok_apotek ORDER BY kode_sku;",
            FOLDER_EKSPOR / "ringkasan_stok.csv",
        )
        ekspor_kueri(
            koneksi,
            """
            SELECT kode_sku, nama_obat, nama_kategori, stok_akhir, batas_stok_minimal
            FROM v_ringkasan_stok_apotek
            WHERE stok_akhir <= batas_stok_minimal
            ORDER BY stok_akhir ASC;
            """,
            FOLDER_EKSPOR / "peringatan_restock.csv",
        )
        ekspor_kueri(
            koneksi,
            """
            SELECT
                nama_kategori,
                COUNT(*) AS total_sku,
                SUM(stok_akhir * harga_satuan) AS nilai_inventaris
            FROM v_ringkasan_stok_apotek
            GROUP BY nama_kategori
            HAVING SUM(stok_akhir * harga_satuan) > 0
            ORDER BY nilai_inventaris DESC;
            """,
            FOLDER_EKSPOR / "valuasi_kategori.csv",
        )
        koneksi.commit()
        print("Ekspor selesai ke folder:", FOLDER_EKSPOR)
    finally:
        koneksi.close()


if __name__ == "__main__":
    utama()