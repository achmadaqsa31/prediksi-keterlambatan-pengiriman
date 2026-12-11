# Prediksi Risiko Keterlambatan Pengiriman untuk Mendukung Pengambilan Keputusan dalam Manajemen Rantai Pasok Menggunakan Metode CRISP-DM

Proyek kelompok yang memprediksi apakah sebuah pesanan **berisiko terlambat dikirim** (`Late_delivery_risk` = 1) atau tidak, memakai dataset
[DataCo Smart Supply Chain for Big Data Analysis](https://www.kaggle.com/datasets/shashwatwork/dataco-smart-supply-chain-for-big-data-analysis) dari Kaggle, dengan alur kerja **CRISP-DM**.

## Anggota & Penanggung Jawab

| Anggota | Peran | Fase CRISP-DM | Reviewer PR |
|---|---|---|---|
| **Anggota 1** – [@achmadaqsa31](https://github.com/achmadaqsa31) | Project Lead, Business & Deployment | 1. Business Understanding, 6. Deployment | Anggota 2 |
| **Anggota 2** – [@aulyapopi18](https://github.com/aulyapopi18) | Data Analyst | 2. Data Understanding, 3. Data Preparation | Anggota 3 |
| **Anggota 3** – [@cyrillaryd](https://github.com/cyrillaryd) | ML Engineer | 4. Modeling, 5. Evaluation | Anggota 1 |

Rincian tugas, checklist, jadwal, dan aturan Git ada di **[docs/PEMBAGIAN_TUGAS.md](docs/PEMBAGIAN_TUGAS.md)**.

## Tahapan CRISP-DM

| Fase | Output utama | File |
|---|---|---|
| 1. Business Understanding | Tujuan bisnis, tujuan data mining, kriteria sukses | `docs/01_business_understanding.md` |
| 2. Data Understanding | Kamus data, laporan kualitas data, EDA, daftar kolom *leakage* | `notebooks/02_data_understanding.ipynb` |
| 3. Data Preparation | Data bersih, fitur baru, pipeline preprocessing, data latih/uji | `notebooks/03_data_preparation.ipynb`, `src/preprocessing.py` |
| 4. Modeling | Beberapa model terlatih + tuning, model terbaik disimpan | `notebooks/04_modeling.ipynb`, `models/` |
| 5. Evaluation | Tabel metrik, confusion matrix, ROC, feature importance, kesesuaian dengan tujuan bisnis | `notebooks/05_evaluation.ipynb`, `reports/figures/` |
| 6. Deployment | Aplikasi Streamlit, rekomendasi keputusan, laporan akhir | `app/app.py`, `reports/` |

## Struktur Repositori

```
prediksi-keterlambatan-pengiriman/
├── data/
│   ├── raw/            # dataset asli dari Kaggle (TIDAK di-commit)
│   └── processed/      # hasil preprocessing (TIDAK di-commit)
├── docs/
│   ├── 01_business_understanding.md
│   └── PEMBAGIAN_TUGAS.md
├── notebooks/          # 02_... s.d. 05_... (satu notebook = satu pemilik)
├── src/                # kode Python yang dipakai ulang (preprocessing, training)
├── models/             # model tersimpan (.joblib)
├── app/                # aplikasi Streamlit
├── reports/
│   └── figures/        # grafik untuk laporan
├── scripts/
│   └── buat_issues.sh  # membuat label, milestone & issue di GitHub
├── requirements.txt
└── README.md
```

## Cara Menjalankan

1. Clone repo lalu pasang dependensi:
   ```bash
   pip install -r requirements.txt
   ```
2. Unduh dataset dari Kaggle dan taruh `DataCoSupplyChainDataset.csv` serta `DescriptionDataCoSupplyChain.csv` di `data/raw/`.
   Baca CSV dengan `encoding="latin-1"`.
3. Jalankan notebook berurutan: `02` → `03` → `04` → `05`.
4. Jalankan aplikasi:
   ```bash
   streamlit run app/app.py
   ```

## Catatan Penting: Data Leakage

Kolom berikut **diketahui setelah barang dikirim**, jadi **tidak boleh** dipakai sebagai fitur:
`Days for shipping (real)`, `Delivery Status`, `shipping date (DateOrders)`.
Periksa juga `Order Status`. Kalau kolom ini ikut dipakai, akurasi akan tampak sangat tinggi padahal model tidak berguna untuk memprediksi sebelum pengiriman.
