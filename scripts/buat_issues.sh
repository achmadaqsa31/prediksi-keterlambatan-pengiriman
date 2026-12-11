#!/usr/bin/env bash
# Membuat label, milestone (6 fase CRISP-DM), dan issue untuk tiap anggota.
# Syarat: GitHub CLI (https://cli.github.com) sudah login (`gh auth login`),
# dan perintah ini dijalankan dari dalam folder repo yang sudah di-push ke GitHub.
#
# Pemakaian:
#   A1=username1 A2=username2 A3=username3 bash scripts/buat_issues.sh

set -euo pipefail

A1="${A1:?Isi A1=username GitHub Anggota 1}"
A2="${A2:?Isi A2=username GitHub Anggota 2}"
A3="${A3:?Isi A3=username GitHub Anggota 3}"

M1="Fase 1 - Business Understanding"
M2="Fase 2 - Data Understanding"
M3="Fase 3 - Data Preparation"
M4="Fase 4 - Modeling"
M5="Fase 5 - Evaluation"
M6="Fase 6 - Deployment"

echo "== Membuat label =="
gh label create "fase-1" --color "1f77b4" --description "Business Understanding" --force
gh label create "fase-2" --color "ff7f0e" --description "Data Understanding" --force
gh label create "fase-3" --color "2ca02c" --description "Data Preparation" --force
gh label create "fase-4" --color "d62728" --description "Modeling" --force
gh label create "fase-5" --color "9467bd" --description "Evaluation" --force
gh label create "fase-6" --color "8c564b" --description "Deployment" --force
gh label create "laporan" --color "7f7f7f" --description "Penulisan laporan/slide" --force

echo "== Membuat milestone =="
for m in "$M1" "$M2" "$M3" "$M4" "$M5" "$M6" "Finalisasi"; do
  gh api "repos/{owner}/{repo}/milestones" -f title="$m" >/dev/null 2>&1 \
    && echo "  + $m" || echo "  = $m (sudah ada)"
done

issue() { # issue <judul> <label> <milestone> <assignee> <isi>
  gh issue create --title "$1" --label "$2" --milestone "$3" --assignee "$4" --body "$5" >/dev/null
  echo "  + $1"
}

echo "== Membuat issue =="
# Anggota 1
issue "[Fase 1] Latar belakang, tujuan bisnis & tujuan data mining" fase-1 "$M1" "$A1" \
"- [ ] Latar belakang masalah keterlambatan pengiriman
- [ ] Tujuan bisnis
- [ ] Tujuan data mining (klasifikasi \`Late_delivery_risk\`)
- [ ] Pertanyaan penelitian
File: \`docs/01_business_understanding.md\`"
issue "[Fase 1] Kriteria sukses, sumber daya, asumsi & batasan" fase-1 "$M1" "$A1" \
"- [ ] Kriteria sukses bisnis & teknis (disepakati dengan Anggota 3)
- [ ] Sumber daya, asumsi, batasan, risiko"
issue "[Fase 1] Studi literatur (3-5 jurnal)" fase-1 "$M1" "$A1" \
"- [ ] Jurnal prediksi keterlambatan pengiriman / supply chain
- [ ] Jurnal penerapan CRISP-DM"
issue "[Fase 6] Kerangka aplikasi Streamlit" fase-6 "$M6" "$A1" \
"- [ ] Form input pesanan
- [ ] Output Berisiko/Tidak + probabilitas (boleh pakai model dummy dulu)
File: \`app/app.py\`"
issue "[Fase 6] Integrasi model final ke aplikasi" fase-6 "$M6" "$A1" \
"- [ ] Muat pipeline preprocessing + model final
- [ ] (Opsional) Prediksi dari upload CSV"
issue "[Fase 6] Rekomendasi keputusan & rencana monitoring" fase-6 "$M6" "$A1" \
"- [ ] Rekomendasi untuk manajer rantai pasok berdasarkan hasil evaluasi
- [ ] Rencana monitoring & retrain model"

# Anggota 2
issue "[Fase 2] Load data, kamus data & laporan kualitas data" fase-2 "$M2" "$A2" \
"- [ ] Muat CSV (encoding latin-1), cek shape & tipe data
- [ ] Kamus data dari DescriptionDataCoSupplyChain.csv
- [ ] Missing value, duplikat, kolom konstan, outlier
File: \`notebooks/02_data_understanding.ipynb\`"
issue "[Fase 2] EDA keterlambatan pengiriman" fase-2 "$M2" "$A2" \
"- [ ] Distribusi target
- [ ] Tingkat keterlambatan per Shipping Mode, Market, Order Region, Customer Segment, Category, waktu order
- [ ] Heatmap korelasi
- [ ] Simpan grafik ke \`reports/figures/\`"
issue "[Fase 2] Identifikasi kolom leakage & kolom tidak relevan" fase-2 "$M2" "$A2" \
"- [ ] Days for shipping (real), Delivery Status, shipping date (DateOrders), cek Order Status
- [ ] Data pribadi (email, password, nama, alamat) & kolom tidak relevan"
issue "[Fase 3] Cleaning & feature engineering" fase-3 "$M3" "$A2" \
"- [ ] Hapus kolom leakage/pribadi/ID
- [ ] Tangani missing value
- [ ] Fitur waktu dari order date (bulan, hari, jam, weekend)
File: \`notebooks/03_data_preparation.ipynb\`"
issue "[Fase 3] Pipeline encoding, scaling & split data" fase-3 "$M3" "$A2" \
"- [ ] Encoding kategori (one-hot / frequency)
- [ ] Scaling numerik
- [ ] Split stratified 80:20
- [ ] Pipeline di \`src/preprocessing.py\`"

# Anggota 3
issue "[Fase 4] Baseline cepat & fungsi evaluasi bersama" fase-4 "$M4" "$A3" \
"- [ ] Baseline dari data mentah (tanpa kolom leakage)
- [ ] \`src/evaluate.py\`: metrik, confusion matrix, ROC"
issue "[Fase 4] Melatih 4 model klasifikasi" fase-4 "$M4" "$A3" \
"- [ ] Logistic Regression, Decision Tree, Random Forest, XGBoost
- [ ] Stratified 5-fold cross-validation
File: \`notebooks/04_modeling.ipynb\`"
issue "[Fase 4] Hyperparameter tuning & simpan model final" fase-4 "$M4" "$A3" \
"- [ ] GridSearchCV / RandomizedSearchCV
- [ ] Simpan \`models/model_final.joblib\` dan bagikan ke Anggota 1"
issue "[Fase 5] Perbandingan metrik, confusion matrix & ROC" fase-5 "$M5" "$A3" \
"- [ ] Accuracy, Precision, Recall, F1, ROC-AUC
- [ ] Cek overfitting
File: \`notebooks/05_evaluation.ipynb\`"
issue "[Fase 5] Feature importance, SHAP & evaluasi terhadap tujuan bisnis" fase-5 "$M5" "$A3" \
"- [ ] Faktor paling berpengaruh
- [ ] Bandingkan dengan kriteria sukses Fase 1
- [ ] Interpretasi False Negative vs False Positive"

# Bersama
for a in "$A1" "$A2" "$A3"; do
  issue "[Laporan] Bab laporan & slide bagian @$a" laporan "Finalisasi" "$a" \
"- [ ] Tulis bab laporan sesuai pembagian di docs/PEMBAGIAN_TUGAS.md
- [ ] Slide presentasi bagian sendiri
- [ ] Review bab anggota lain"
done

echo "Selesai. Buka tab Issues & Projects di GitHub."
