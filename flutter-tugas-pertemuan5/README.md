# Pertemuan 5 - Pencatatan Stok Barang (Flutter + Firebase)

Aplikasi form untuk mencatat stok barang. Data yang diisi disimpan ke
**Cloud Firestore**, jadi tersimpan di cloud dan bukan cuma di perangkat.

## Identitas
- **Nama**: Nadhif Shoeema Goldist
- **NIM**: 20240801085
- **Program Studi**: Teknik Informatika

## Fitur
- Form input dengan validasi di setiap kolom
- Date picker untuk tanggal masuk dan tanggal keluar (rentang 2020-2030)
- Tombol simpan berubah jadi loading ("Menyimpan...") selama data dikirim
- Snackbar hijau kalau berhasil, merah kalau gagal

## Kolom & Aturan Validasi

| Kolom | Tipe di Firestore | Aturan |
| --- | --- | --- |
| Nama Barang | string | wajib diisi |
| Tanggal Masuk | string (`dd-MM-yyyy`) | wajib, dipilih lewat date picker |
| Tanggal Keluar | string (`dd-MM-yyyy`) | wajib, dipilih lewat date picker |
| Kode Barang | int | angka, minimal 6 digit, harus berakhiran `085` |
| Jumlah Stok | int | bilangan bulat, tidak boleh negatif |

Aturan akhiran `085` datang dari tugas: 3 digit terakhir NIM (ganjil).
Contoh kode yang valid: `123085`.

Selain kolom di atas, setiap dokumen juga dapat field `waktu` yang diisi otomatis
oleh server (`FieldValue.serverTimestamp()`).

## Firebase
- Project ID: `tugas5-6b4e0`
- Collection: `stok_barang`
- Platform yang sudah dikonfigurasi: Android, iOS, macOS, Web, Windows
  (Linux belum)

File konfigurasi (`firebase_options.dart`, `google-services.json`,
`GoogleService-Info.plist`) sudah disertakan, jadi tidak perlu setup Firebase lagi.

## Struktur

```text
lib/
├── main.dart              # inisialisasi Firebase + halaman form
└── firebase_options.dart  # konfigurasi hasil FlutterFire CLI
firebase.json
android_backup/            # salinan cadangan konfigurasi Gradle
```

## Dependensi
- `firebase_core`
- `cloud_firestore`

## Cara Menjalankan

```bash
git clone https://github.com/nadhifshoeemagoldist-wq/nadhif-shoeema-goldist_kelompok-4_kh002.git
cd nadhif-shoeema-goldist_kelompok-4_kh002/flutter-tugas-pertemuan5
flutter pub get
flutter run
```

Butuh koneksi internet supaya data bisa tersimpan ke Firestore. Kalau muncul
snackbar merah "Gagal menyimpan data", cek koneksi dan rules Firestore di Firebase
Console.
