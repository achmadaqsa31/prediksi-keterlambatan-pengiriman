# Pembagian Tugas Kelompok – CRISP-DM

**Judul:** Prediksi Risiko Keterlambatan Pengiriman untuk Mendukung Pengambilan Keputusan dalam Manajemen Rantai Pasok Menggunakan Metode CRISP-DM
**Dataset:** DataCo Smart Supply Chain for Big Data Analysis (Kaggle) dengan target `Late_delivery_risk` (0/1)

## Ringkasan Pembagian

| | Anggota 1 | Anggota 2 | Anggota 3 |
|---|---|---|---|
| **Peran** | Project Lead, Business & Deployment | Data Analyst | ML Engineer |
| **Fase utama** | 1. Business Understanding, 6. Deployment | 2. Data Understanding, 3. Data Preparation | 4. Modeling, 5. Evaluation |
| **Tugas tambahan** | Kelola repo GitHub, gabungkan laporan akhir | Grafik EDA untuk laporan & slide | Interpretasi model (SHAP) untuk laporan |
| **Me-review PR milik** | Anggota 3 | Anggota 1 | Anggota 2 |
| **Bab laporan** | Bab 1 Pendahuluan, Bab 5 Kesimpulan | Bab 3 Metodologi (data) | Bab 4 Hasil & Pembahasan |
| **Perkiraan porsi** | ±33% | ±33% | ±33% |

Setiap anggota **memiliki** fase-fasenya sendiri, tetapi semua anggota **me-review** pekerjaan anggota lain lewat Pull Request. Dengan begitu semua orang memahami keseluruhan proyek dan siap ditanya dosen.

---

## Anggota 1 – Project Lead, Business Understanding & Deployment

### Persiapan GitHub (Minggu 1, hari pertama)
- [ ] Buat repo `prediksi-keterlambatan-pengiriman`, unggah kerangka ini, undang Anggota 2 & 3 sebagai *collaborator*
- [ ] Jalankan `scripts/buat_issues.sh` untuk membuat label, milestone, dan issue
- [ ] Buat **GitHub Projects** (board: *To Do / In Progress / Review / Done*) dan masukkan semua issue
- [ ] (Opsional) Aktifkan *branch protection* di `main`: wajib PR + 1 approval

### Fase 1 – Business Understanding → `docs/01_business_understanding.md`
- [ ] Latar belakang: dampak keterlambatan pengiriman pada rantai pasok (kepuasan pelanggan, biaya, reputasi)
- [ ] Tujuan bisnis: mendeteksi pesanan berisiko terlambat **sebelum dikirim**
- [ ] Tujuan data mining: klasifikasi biner `Late_delivery_risk`
- [ ] Pertanyaan penelitian (faktor penyebab, model terbaik, pemanfaatan untuk keputusan)
- [ ] Kriteria sukses bisnis & teknis (mis. target Recall / F1), **disepakati bersama** Anggota 3
- [ ] Sumber daya, asumsi, batasan, risiko proyek
- [ ] Studi literatur singkat (3–5 jurnal tentang prediksi keterlambatan / supply chain + CRISP-DM)

### Fase 6 – Deployment → `app/app.py`, `reports/`
- [ ] Kerangka aplikasi Streamlit sejak Minggu 2 (boleh pakai model *dummy* dulu)
- [ ] Form input pesanan (Shipping Mode, Market, Order Region, Category, Customer Segment, tanggal order, dll.) → output **Berisiko / Tidak** + probabilitas
- [ ] (Opsional) Upload CSV banyak pesanan → tabel prediksi yang bisa diunduh
- [ ] Hubungkan model final dan pipeline preprocessing dari Anggota 2 & 3
- [ ] Susun **rekomendasi keputusan** untuk manajer berdasarkan hasil evaluasi (mis. pemilihan shipping mode, prioritas region/pasar berisiko tinggi)
- [ ] Rencana *monitoring* & pemeliharaan model (retrain berkala)
- [ ] Lengkapi README (cara menjalankan, screenshot aplikasi)
- [ ] Gabungkan laporan akhir dan siapkan slide presentasi

---

## Anggota 2 – Data Understanding & Data Preparation

### Fase 2 – Data Understanding → `notebooks/02_data_understanding.ipynb`
- [ ] Muat `DataCoSupplyChainDataset.csv` (`encoding="latin-1"`), cek jumlah baris/kolom dan tipe data
- [ ] Buat **kamus data** dari `DescriptionDataCoSupplyChain.csv`
- [ ] Laporan kualitas data: *missing value* (mis. `Order Zipcode`, `Product Description`), duplikat, kolom konstan, outlier
- [ ] Distribusi target `Late_delivery_risk`: seimbang atau tidak?
- [ ] EDA: tingkat keterlambatan per `Shipping Mode`, `Market`, `Order Region`, `Customer Segment`, `Category Name`, `Type`, bulan/hari order
- [ ] Korelasi fitur numerik (heatmap)
- [ ] **Identifikasi kolom leakage**: `Days for shipping (real)`, `Delivery Status`, `shipping date (DateOrders)`, dan periksa `Order Status`
- [ ] Identifikasi kolom data pribadi/tidak relevan (email, password, nama, alamat, URL gambar produk)
- [ ] Simpan grafik penting ke `reports/figures/`

### Fase 3 – Data Preparation → `notebooks/03_data_preparation.ipynb`, `src/preprocessing.py`
- [ ] Hapus kolom leakage, data pribadi, ID, dan kolom tidak relevan
- [ ] Tangani *missing value*
- [ ] *Feature engineering* dari `order date (DateOrders)`: bulan, hari dalam minggu, jam, akhir pekan
- [ ] *Encoding*: one-hot untuk kategori sedikit (`Shipping Mode`, `Market`, `Customer Segment`, `Type`), frequency/target encoding untuk kategori banyak (`Order Region`, `Order Country`, `Category Name`)
- [ ] *Scaling* fitur numerik (untuk Logistic Regression)
- [ ] Split data latih/uji **stratified 80:20** dengan `random_state` tetap
- [ ] Bungkus langkah-langkah di atas dalam `ColumnTransformer`/`Pipeline` scikit-learn di `src/preprocessing.py` supaya bisa dipakai ulang oleh Anggota 3 & aplikasi Anggota 1
- [ ] Simpan data hasil ke `data/processed/` dan dokumentasikan daftar fitur final

---

## Anggota 3 – Modeling & Evaluation

### Fase 4 – Modeling → `notebooks/04_modeling.ipynb`, `models/`
- [ ] Minggu 1: buat **baseline cepat** dari data mentah (cukup buang kolom leakage) supaya tidak menunggu Fase 3 selesai
- [ ] Siapkan fungsi evaluasi bersama di `src/evaluate.py` (metrik, confusion matrix, ROC)
- [ ] Latih minimal 4 model: **Logistic Regression, Decision Tree, Random Forest, XGBoost**
- [ ] *Cross-validation* (mis. 5-fold stratified)
- [ ] *Hyperparameter tuning* (GridSearchCV / RandomizedSearchCV) untuk 1–2 model terbaik
- [ ] Simpan model terbaik + pipeline ke `models/model_final.joblib`, lalu bagikan ke Anggota 1 (file model tidak di-commit jika besar; unggah ke Google Drive atau GitHub Release)

### Fase 5 – Evaluation → `notebooks/05_evaluation.ipynb`
- [ ] Tabel perbandingan: Accuracy, Precision, Recall, F1-score, ROC-AUC
- [ ] Confusion matrix & kurva ROC semua model
- [ ] *Feature importance* + **SHAP** → faktor paling berpengaruh terhadap keterlambatan
- [ ] Cek *overfitting* (skor latih vs uji)
- [ ] Bandingkan hasil dengan **kriteria sukses** Fase 1: tercapai atau tidak?
- [ ] Interpretasi bisnis: arti *False Negative* (pesanan terlambat tidak terdeteksi) vs *False Positive*
- [ ] *Review* proses: apakah ada langkah yang perlu diulang (kembali ke Fase 3)?
- [ ] Simpan grafik ke `reports/figures/`

---

## Jadwal (4 Minggu)

| Minggu | Anggota 1 | Anggota 2 | Anggota 3 |
|---|---|---|---|
| **1** | Setup repo & board, Fase 1, studi literatur | Fase 2: load data, kamus data, kualitas data, EDA | Pelajari dataset, baseline cepat, `src/evaluate.py` |
| **2** | Bab 1 laporan, kerangka aplikasi Streamlit | Fase 3: cleaning, feature engineering, pipeline | Fase 4: latih 4 model dengan data hasil Fase 3 |
| **3** | Integrasi model ke aplikasi, rekomendasi bisnis | Bab 3 laporan, bantu interpretasi EDA vs SHAP | Tuning, Fase 5: evaluasi & SHAP |
| **4** | **Semua:** finalisasi laporan & slide, review silang, latihan presentasi, rilis `v1.0` | | |

Ketergantungan antarfase: **Fase 3 → Fase 4 → Fase 6**. Baseline Anggota 3 dan aplikasi *dummy* Anggota 1 dibuat lebih awal supaya tidak ada yang menunggu.

---

## Aturan Kerja di GitHub

1. **Jangan kerja langsung di `main`.** Buat branch per tugas, contoh:
   `fase1/business-understanding`, `fase2/eda`, `fase3/preprocessing`, `fase4/modeling`, `fase5/evaluation`, `fase6/streamlit-app`
2. **Satu notebook = satu pemilik.** File `.ipynb` sulit di-*merge*; jangan dua orang mengedit notebook yang sama.
3. **Commit kecil & jelas**, contoh: `fase2: tambah grafik keterlambatan per shipping mode`
4. **Pull Request** → minta review dari reviewer di tabel ringkasan → merge setelah disetujui. Tulis `Closes #<nomor issue>` di deskripsi PR agar issue tertutup otomatis.
5. **Jangan commit dataset** (`data/` sudah di `.gitignore`). File CSV ini besar; GitHub menolak file di atas 100 MB.
6. Pindahkan kartu issue di **GitHub Projects** sesuai statusnya, karena dosen bisa melihat kontribusi tiap anggota dari *Insights → Contributors* dan riwayat issue/PR.
