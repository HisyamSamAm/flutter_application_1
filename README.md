# 📦 LogiTrack - Aplikasi Pengiriman Kurir

Aplikasi mobile untuk membantu kurir mengelola tugas pengiriman barang.

## ✨ Apa yang Bisa Dilakukan?

- 🔐 **Login** - Masuk ke aplikasi dengan email dan password
- 📊 **Lihat Daftar Tugas** - Melihat semua tugas pengiriman
- 📦 **Detail Pengiriman** - Cek nomor resi, penerima, dan status
- 🔄 **Update Otomatis** - Data langsung dari server

## 📱 Cara Menggunakan

### 1. Halaman Login
- Isi email dan password
- Klik tombol **LOGIN**
- Otomatis masuk ke Dashboard

### 2. Dashboard (Halaman Utama)
- Lihat daftar tugas pengiriman
- Ada 3 tombol di atas:
  - **📋 Icon List** = Lihat daftar pengiriman detail
  - **🔬 Tombol Hijau** = Demo cara data bekerja
  - **🚪 Logout** = Keluar dari aplikasi

### 3. Demo Model Class (Tombol Hijau)
**Untuk melihat cara data dari server ditampilkan:**
- Klik tombol hijau "DEMO MODEL CLASS"
- Tunggu 2 detik loading
- Lihat data pengiriman:
  - Nomor resi (contoh: LOG-8821)
  - Nama penerima
  - Status: Terkirim ✅ atau Proses 🔄
- Klik card untuk lihat detail lengkap

### 4. Daftar Pengiriman
- Klik icon list di pojok kanan atas
- Lihat semua pengiriman dengan:
  - 🚚 Icon truk
  - Nomor resi
  - Alamat tujuan
  - Status pengiriman

## 📂 File-File Penting

```
lib/
├── main.dart                     # File utama aplikasi
├── login_page.dart               # Halaman Login
├── dashboard_page.dart           # Halaman Dashboard (utama)
│
├── models/
│   └── delivery_task.dart        # Data pengiriman (resi, penerima, status)
│
├── services/
│   └── logitrack_api_service.dart   # Ambil data dari server
│
├── pages/
│   ├── delivery_list_page.dart      # Daftar pengiriman
│   └── logitrack_demo_page.dart     # Demo cara kerja data
│
└── widgets/
    └── delivery_item_card.dart      # Tampilan card pengiriman
```

## 🎯 Contoh Data yang Ditampilkan

Aplikasi menampilkan data pengiriman seperti:

```
Nomor Resi: LOG-8821
Penerima: Budi Santoso
Status: Sedang Dikirim
```

Data ini diambil langsung dari server dan ditampilkan di aplikasi.

### Error: HTTP request gagal
Pastikan internet aktif. API yang digunakan:
- Dashboard: `https://jsonplaceholder.typicode.com/todos`
- Demo: Data mock (tidak perlu internet)

### Data tidak muncul
Pastikan koneksi internet aktif

### Lupa password
Pakai password apa saja minimal 6 karakter (aplikasi belum pakai database)

## 📝 Catatan

Aplikasi ini dibuat untuk tugas Mata Kuliah Pemrograman Mobile.
Saat ini masih menggunakan data contoh dari internet.