# Pertemuan 8 - Manajemen Data User & Admin (Flutter CRUD)

Aplikasi Flutter untuk mencoba metode HTTP **GET, POST, PUT, PATCH, DELETE**
pada data User dan Admin. Data User diambil dari REST API
[JSONPlaceholder](https://jsonplaceholder.typicode.com), lalu setiap perubahan
disimpan secara lokal supaya tidak hilang.

## Ketentuan Tugas dari NIM
- **NIM:** 20240801085 (N = 58)
- **ID User khusus:** 1499 + 58 = **1557**
- **ID Admin khusus:** 792 + 58 = **850**

## Fitur

### Tab User
- **GET:** daftar user dari API, kalau offline otomatis pakai data lokal
- **POST:** tombol "POST (ID 1557)" membuka dialog tambah user (ID default 1557)
- **PUT:** ubah nama, email, dan kota (lewat menu titik tiga di tiap user)
- **PATCH:** ubah nama dengan akhiran " - Flutter Developer" (lewat menu titik tiga)
- **DELETE:** hapus user dengan dialog konfirmasi
- Tombol "Detail ID 1557" untuk lompat ke detail user milik NIM

### Tab Admin
- Daftar admin, termasuk Admin ID 850
- **DELETE** dengan dialog konfirmasi
- Tombol "Hapus Admin ID 850" dan "Detail ID 850"
- Tombol "Reset Data Admin Default"

### Fitur Umum
- Navigasi bawah (`NavigationBar`) untuk pindah antara tab User dan Admin
- Halaman detail: User (ID, Nama, Email, Kota) dan Admin (ID, Nama, Email, Departemen)
- Ikon info di AppBar menampilkan lokasi file penyimpanan lokal
- Ikon reset di AppBar mengembalikan semua data ke versi awal
- Material 3 dengan warna dasar indigo

## Cara Kerja Penyimpanan
- **User:** data awal diambil dari `GET /users` (batas waktu 4 detik). Kalau gagal,
  dipakai data bawaan. Setelah itu semua perubahan ditulis ke penyimpanan lokal.
- **Admin:** daftar admin berasal dari data bawaan di aplikasi karena JSONPlaceholder
  tidak punya endpoint `/admins`. Aplikasi tetap mengirim `DELETE /admins/{id}`,
  tapi penghapusan yang benar-benar berlaku adalah di data lokal.
- **Lokasi penyimpanan:** file `users.json` dan `admins.json` di folder dokumen
  aplikasi (Android, iOS, desktop). Di Web dipakai `localStorage` lewat
  `shared_preferences`.
- JSONPlaceholder hanya mensimulasikan POST, PUT, PATCH, dan DELETE, jadi
  perubahan tidak benar-benar tersimpan di server. Itu sebabnya perlu penyimpanan lokal.

## Struktur Proyek

```text
lib/
├── constants.dart            # userId = 1557, adminId = 850, baseUrl
├── models/
│   ├── user.dart             # model User
│   ├── user_model.dart       # re-export user.dart (kompatibilitas)
│   └── admin.dart            # model Admin
├── services/
│   ├── user_service.dart     # CRUD user + penyimpanan lokal
│   ├── admin_service.dart    # data & hapus admin + penyimpanan lokal
│   └── api_service.dart      # re-export kedua service
├── screens/
│   ├── user_tab_screen.dart
│   ├── admin_tab_screen.dart
│   └── detail_screen.dart
├── l10n/                     # file terjemahan EN/ID (belum dipasang ke UI)
└── main.dart                 # entry point, NavigationBar, reset & info storage
```

## Dependensi
`http`, `path_provider`, `shared_preferences`, `url_launcher`, `intl`,
`flutter_localizations`

## Cara Menjalankan

```bash
git clone https://github.com/nadhifshoeemagoldist-wq/nadhif-shoeema-goldist_kelompok-4_kh002.git
cd nadhif-shoeema-goldist_kelompok-4_kh002/flutter-tugas-pertemuan8
flutter pub get
flutter run
```
