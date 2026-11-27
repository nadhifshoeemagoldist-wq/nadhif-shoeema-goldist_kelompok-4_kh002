<div align="center">

<img src="https://capsule-render.vercel.app/api?type=waving&color=0:02569B,100:13B9FD&height=200&section=header&text=Mobile%20Programming&fontSize=42&fontColor=ffffff&animation=fadeIn&fontAlignY=40&desc=Kelompok%204%20%E2%80%94%20KH002&descAlignY=60&descSize=18" alt="header" width="100%"/>

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=flat-square&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=flat-square&logo=dart&logoColor=white)
![Firebase](https://img.shields.io/badge/Firebase-FFCA28?style=flat-square&logo=firebase&logoColor=black)
![Material 3](https://img.shields.io/badge/Material_3-757575?style=flat-square&logo=materialdesign&logoColor=white)

</div>

Kumpulan tugas mata kuliah Mobile Programming yang dikerjakan dengan Flutter.
Setiap pertemuan berada di folder terpisah dan dapat dijalankan secara mandiri.
Sebagian besar nilai di dalam kode, seperti ukuran widget, ID, dan aturan
validasi, diturunkan dari NIM sesuai ketentuan tugas.

| | |
| :-- | :-- |
| **Nama** | Nadhif Shoeema Goldist |
| **NIM** | 20240801085 |
| **Program Studi** | Teknik Informatika |
| **Kelompok** | 4 (KH002) |

## Daftar Tugas

```mermaid
flowchart LR
    A["Pertemuan 3<br/>Layout"] --> B["Pertemuan 4<br/>Tema & Komponen"]
    B --> C["Pertemuan 5<br/>Form & Firebase"]
    C --> D["Pertemuan 8<br/>REST API & CRUD"]
    style A fill:#02569B,color:#fff,stroke:none
    style B fill:#0175C2,color:#fff,stroke:none
    style C fill:#FFA000,color:#fff,stroke:none
    style D fill:#13B9FD,color:#fff,stroke:none
```

<details>
<summary><b>Pertemuan 3</b> — Layout dan kartu profil</summary>
<br/>

Menyusun kartu profil mahasiswa dengan `Scaffold`, `Center`, `Container`,
`Column`, dan `Row`. Atribut tampilan dihitung dari digit NIM, antara lain
lebar kartu 360, sudut melengkung 19.5, dan ukuran logo 70. Rincian
perhitungan ada di README folder ini.

[`flutter-tugas-pertemuan3`](flutter-tugas-pertemuan3)
</details>

<details>
<summary><b>Pertemuan 4</b> — Personal profile card</summary>
<br/>

Kartu profil dengan kode yang dipisah ke tema (`theme/app_theme.dart`) dan
tombol reusable (`widgets/app_button.dart`). Tombolnya membuka profil GitHub
melalui `url_launcher`.

[`flutter-tugas-pertemuan4`](flutter-tugas-pertemuan4)
</details>

<details>
<summary><b>Pertemuan 5</b> — Pencatatan stok barang dengan Cloud Firestore</summary>
<br/>

Form input stok barang yang menyimpan data ke collection `stok_barang`.
Setiap kolom divalidasi, misalnya kode barang harus berupa angka minimal
6 digit dan berakhiran `085`, sedangkan jumlah stok tidak boleh negatif.
Tanggal dipilih lewat date picker.

[`flutter-tugas-pertemuan5`](flutter-tugas-pertemuan5)
</details>

<details>
<summary><b>Pertemuan 8</b> — CRUD User dan Admin via REST API</summary>
<br/>

Pengujian metode GET, POST, PUT, PATCH, dan DELETE ke
[JSONPlaceholder](https://jsonplaceholder.typicode.com) dengan ID khusus
User 1557 dan Admin 850. Perubahan data disimpan lokal dalam bentuk file JSON,
dan tersedia tombol untuk mengembalikan data ke kondisi awal. Logika jaringan
dipisah ke folder `services/`.

[`flutter-tugas-pertemuan8`](flutter-tugas-pertemuan8)
</details>

## Tech Stack

<div align="center">

<img src="https://skillicons.dev/icons?i=flutter,dart,firebase,androidstudio,git,github" alt="tech stack" />

</div>

## Menjalankan Project

```bash
git clone https://github.com/nadhifshoeemagoldist-wq/nadhif-shoeema-goldist_kelompok-4_kh002.git
cd nadhif-shoeema-goldist_kelompok-4_kh002/flutter-tugas-pertemuan8
flutter pub get
flutter run
```

Ganti nama folder sesuai pertemuan yang ingin dijalankan. Project membutuhkan
Dart SDK `^3.13.3`. Konfigurasi Firebase untuk pertemuan 5 sudah disertakan di
dalam folder tersebut.

<div align="center">

<br/>

<img src="https://capsule-render.vercel.app/api?type=waving&color=0:13B9FD,100:02569B&height=90&section=footer" alt="footer" width="100%"/>

</div>
