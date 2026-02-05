# 📌 Cron Job Automation & Data Cleansing

Project ini bertujuan untuk mengotomatisasi proses pengambilan (collection) data dari resource tertentu menggunakan cron job, menyimpannya ke dalam sistem file, serta melakukan data cleansing otomatis dengan menghapus file yang sudah berumur lebih dari satu bulan

---

## 🎯 Tujuan

- Mengimplementasikan cron job untuk collection data otomatis
- Menyimpan data hasil collection dalam format CSV
- Mengelola data lama menggunakan data cleansing automation
- Memastikan script berjalan stabil tanpa intervensi manual

---

## Teknologi yang Digunakan

- Linux / Unix Environment
- Bash Script
- Cron (crontab)
- curl
- Filesystem (local storage)

---

## 📥 Script Collection Data

`collect_data.sh`

- Mengambil data dari resource tertentu
- Menyimpan data ke /home/cron
- Format nama file:

```bash
cron_{date}_{hours}.csv

# contoh
cron_12192024_15.00.csv
```

Mekanisme:
- Menggunakan `curl` untuk mengambil data
- Penamaan file berdasarkan tanggal & jam eksekusi
- Logging aktivitas ke `cron.log`

---

## ⏰ Cron Job Collection Data

Cron job dijalankan 3 kali sehari, pada:

- 08.00 WIB
- 12.00 WIB
- 15.00 WIB

## 📌 Konfigurasi Crontab

```bash
# permission
chmod +x /home/cron/collect_data.sh

# run
0 8 * * * ./collect_data.sh
0 12 * * * ./collect_data.sh
0 15 * * * ./collect_data.sh
```

Catatan:
Cron mengikuti timezone server
Pastikan timezone diset ke Asia/Jakarta

## 🧹 Script Data Cleansing

`clean_old_data.sh`

- Menghapus file collection data yang berumur lebih dari 30 hari
- Menjaga storage tetap bersih dan efisien
- Logging aktivitas ke cleanup.log

Mekanisme:
- Menggunakan perintah `find`
- Filter file dengan pola `cron_*.csv`
- Parameter `-mtime +30` untuk file lebih dari 1 bulan

---

## ⏳ Cron Job Data Cleansing

Data cleansing dijalankan otomatis setiap hari.

Konfigurasi Crontab:

```bash
# permission
chmod +x ./clean_old_data.sh

# run
0 1 * * * ./clean_old_data.sh
```

Artinya:
Dijalankan setiap hari pukul 01.00
Tidak mengganggu proses collection data

