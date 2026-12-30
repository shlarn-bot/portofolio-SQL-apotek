import sqlite3
from pathlib import Path
import pandas as pd
import streamlit as st

st.set_page_config(page_title="Inventaris Apotek", layout="wide")
st.title("Dashboard Inventaris & Audit Apotek")

db_path = Path(__file__).resolve().parent / "apotek.db"
conn = sqlite3.connect(db_path)
df = pd.read_sql_query("SELECT * FROM v_ringkasan_stok_apotek ORDER BY kode_sku;", conn)
conn.close()

df["status_stok"] = df.apply(
    lambda r: "RESTOCK" if r["stok_akhir"] <= r["batas_stok_minimal"] else "AMAN",
    axis=1,
)
df["nilai_inventaris"] = df["stok_akhir"] * df["harga_satuan"]

# Filter & pencarian
col1, col2, col3 = st.columns(3)
cari = col1.text_input("Cari nama obat / SKU")
kategori = col2.selectbox("Kategori", ["Semua"] + sorted(df["nama_kategori"].unique().tolist()))
status = col3.selectbox("Status Stok", ["Semua", "RESTOCK", "AMAN"])

filtered = df.copy()
if cari:
    filtered = filtered[
        filtered["nama_obat"].str.contains(cari, case=False, na=False)
        | filtered["kode_sku"].str.contains(cari, case=False, na=False)
    ]
if kategori != "Semua":
    filtered = filtered[filtered["nama_kategori"] == kategori]
if status != "Semua":
    filtered = filtered[filtered["status_stok"] == status]

# KPI
k1, k2, k3 = st.columns(3)
k1.metric("Total SKU", len(filtered))
k2.metric("Perlu Restock", int((filtered["status_stok"] == "RESTOCK").sum()))
k3.metric("Total Nilai Stok (Rp)", f"{filtered['nilai_inventaris'].sum():,.0f}")

st.dataframe(filtered, use_container_width=True)

st.download_button(
    "Unduh Hasil Filter (CSV)",
    filtered.to_csv(index=False).encode("utf-8"),
    file_name="hasil_filter_apotek.csv",
    mime="text/csv",
)