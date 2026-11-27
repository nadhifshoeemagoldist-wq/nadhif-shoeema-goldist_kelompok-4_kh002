<div align="center">

<img src="https://capsule-render.vercel.app/api?type=waving&color=0:02569B,100:13B9FD&height=230&section=header&text=Nadhif%20Shoeema%20Goldist&fontSize=44&fontColor=ffffff&animation=fadeIn&fontAlignY=38&desc=NIM%2020240801085&descAlignY=58&descSize=20" alt="header" width="100%"/>

<a href="https://github.com/nadhifshoeemagoldist-wq/nadhif-shoeema-goldist_kelompok-4_kh002">
  <img src="https://readme-typing-svg.demolab.com?font=Fira+Code&weight=600&size=22&pause=1200&color=13B9FD&center=true&vCenter=true&width=620&lines=Tugas+Mobile+Programming;Flutter+%7C+Dart+%7C+Firebase+%7C+REST+API;Kelompok+4+%E2%80%94+KH002" alt="typing" />
</a>

<br/>

![NIM](https://img.shields.io/badge/NIM-20240801085-02569B?style=for-the-badge)
![Prodi](https://img.shields.io/badge/Teknik_Informatika-13B9FD?style=for-the-badge)
![Kelompok](https://img.shields.io/badge/Kelompok_4-KH002-0175C2?style=for-the-badge)

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=flat-square&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=flat-square&logo=dart&logoColor=white)
![Firebase](https://img.shields.io/badge/Firebase-FFCA28?style=flat-square&logo=firebase&logoColor=black)
![Material 3](https://img.shields.io/badge/Material_3-757575?style=flat-square&logo=materialdesign&logoColor=white)

</div>

---

## Tentang Repo

Repo buat nyimpen tugas-tugas Mobile Programming, semuanya dikerjain pakai Flutter.
Satu folder satu pertemuan, dan masing-masing adalah project Flutter utuh yang
bisa dijalankan sendiri.

Ciri khas tugas dari dosen: hampir semua angka (ukuran widget, ID, aturan validasi)
harus dihitung dari NIM. Jadi angka seperti `19.5` atau `1557` di dalam kode itu bukan
asal, melainkan hasil rumus.

| | |
| :-- | :-- |
| **Nama** | Nadhif Shoeema Goldist |
| **NIM** | 20240801085 |
| **Program Studi** | Teknik Informatika |
| **Kelompok** | 4 (KH002) |

## Alur Belajar

```mermaid
flowchart LR
    A["Pertemuan 3<br/>Layout & Styling"] --> B["Pertemuan 4<br/>Tema & Widget Reusable"]
    B --> C["Pertemuan 5<br/>Form & Firebase"]
    C --> D["Pertemuan 8<br/>REST API & Penyimpanan Lokal"]
    style A fill:#02569B,color:#fff,stroke:none
    style B fill:#0175C2,color:#fff,stroke:none
    style C fill:#FFA000,color:#fff,stroke:none
    style D fill:#13B9FD,color:#fff,stroke:none
```

## Isi Tugas

<details>
<summary><b>Pertemuan 3</b> &nbsp;|&nbsp; Layout & Kartu Profil</summary>
<br/>

Latihan menyusun layout dengan `Scaffold`, `Center`, `Container`, `Column`, dan `Row`.
Kartu profil yang jadi hasilnya dihitung dari digit NIM:

- Lebar kartu = 320 + (digit ke-2 dari belakang x 5) = **360**
- Sudut melengkung = 12 + (digit terakhir x 1.5) = **19.5**
- Ukuran logo = 60 + (digit terakhir x 2) = **70**
- Warna latar ditentukan dari ganjil/genap digit terakhir

Tabel perhitungan lengkap ada di README folder ini.

📂 [`flutter-tugas-pertemuan3`](flutter-tugas-pertemuan3)
</details>

<details>
<summary><b>Pertemuan 4</b> &nbsp;|&nbsp; Personal Profile Card</summary>
<br/>

Kartu profil versi lebih rapi. Kodenya dipecah supaya gampang dirawat, dan ada
tombol yang membuka profil GitHub lewat `url_launcher`.

```text
lib/
├── main.dart             # halaman kartu profil
├── theme/app_theme.dart  # tema aplikasi
└── widgets/app_button.dart  # tombol reusable
```

📂 [`flutter-tugas-pertemuan4`](flutter-tugas-pertemuan4)
</details>

<details>
<summary><b>Pertemuan 5</b> &nbsp;|&nbsp; Stok Barang + Cloud Firestore</summary>
<br/>

Form pencatatan stok barang yang menyimpan data ke collection `stok_barang` di
Firestore, lengkap dengan timestamp dari server.

| Field | Aturan |
| :-- | :-- |
| `nama_barang` | wajib diisi |
| `tanggal_masuk` / `tanggal_keluar` | dipilih lewat date picker |
| `kode_barang` | angka, minimal 6 digit, **harus berakhiran `085`** |
| `jumlah_stok` | bilangan bulat, tidak boleh negatif |

Ada indikator loading dan snackbar sukses/gagal setiap kali data dikirim.

📂 [`flutter-tugas-pertemuan5`](flutter-tugas-pertemuan5)
</details>

<details>
<summary><b>Pertemuan 8</b> &nbsp;|&nbsp; CRUD User & Admin via REST API</summary>
<br/>

Aplikasi untuk menguji **GET, POST, PUT, PATCH, DELETE** ke
[JSONPlaceholder](https://jsonplaceholder.typicode.com).

- Tab **User** dengan ID khusus **1557**, tab **Admin** dengan ID khusus **850**
- Halaman detail untuk user dan admin
- Data disimpan lokal sebagai file JSON, ada tombol reset ke data awal
- Data disimpan lokal dengan `shared_preferences` dan `path_provider`

```text
lib/
├── constants.dart     # ID dari NIM & base URL
├── models/            # User, Admin
├── services/          # pemanggilan API dipisah dari UI
├── screens/           # user tab, admin tab, detail
├── l10n/              # terjemahan ID & EN (belum dipasang ke UI)
└── main.dart
```

📂 [`flutter-tugas-pertemuan8`](flutter-tugas-pertemuan8)
</details>

## Tech Stack

<div align="center">

<img src="https://skillicons.dev/icons?i=flutter,dart,firebase,androidstudio,git,github" alt="tech stack" />

</div>

## Cara Menjalankan

```bash
git clone https://github.com/nadhifshoeemagoldist-wq/nadhif-shoeema-goldist_kelompok-4_kh002.git
cd nadhif-shoeema-goldist_kelompok-4_kh002/flutter-tugas-pertemuan8
flutter pub get
flutter run
```

Ganti nama folder sesuai pertemuan yang ingin dicoba. Butuh Dart `^3.13.3`, kalau
`pub get` error soal versi, jalankan `flutter upgrade` dulu. Pertemuan 5 memakai
Firebase dan konfigurasinya sudah ada di dalam folder.

> **Catatan:** JSONPlaceholder hanya mensimulasikan POST/PUT/PATCH/DELETE dan tidak
> menyimpan perubahan sungguhan, makanya pertemuan 8 menyimpan data secara lokal.

<div align="center">

<br/>

<img src="https://capsule-render.vercel.app/api?type=waving&color=0:13B9FD,100:02569B&height=100&section=footer" alt="footer" width="100%"/>

**Nadhif Shoeema Goldist** &nbsp;·&nbsp; 20240801085 &nbsp;·&nbsp; Teknik Informatika

</div>
