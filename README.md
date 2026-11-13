# Planner Tugas Kuliah

## Identitas

- **Nama:** <ISI NAMA SAYA>
- **NIM:** 4243550020
- **Mata Kuliah:** Pemrograman Mobile (3KOM40215)
- **Tugas:** Tugas Rutin 7

## Tangkapan Layar

Saya akan mengisi gambar tangkapan layar sendiri.

![Halaman daftar tugas](docs/daftar.png)

![Form tambah tugas](docs/tambah.png)

![Halaman statistik](docs/statistik.png)

## Letak State

```mermaid
graph TD
    A[PlannerApp] --> B[Provider: TugasModel]
    B --> C[Daftar TugasKuliah]
    B --> D[HalamanDaftar]
    B --> E[HalamanTambah]
    B --> F[HalamanStatistik]
    D --> G[Filter lokal: setState]
    E --> H[Input dan tanggal lokal]
    B --> I[jumlahAktif turunan]
    I --> J[Badge: context.select]
```

| State | Letak | Alasan |
| --- | --- | --- |
| Filter (semua/aktif/selesai) | Lokal, `setState` di `HalamanDaftar` | Hanya dipakai satu halaman. |
| Tanggal terpilih dan isi `TextEditingController` | Lokal di `HalamanTambah` | Hanya dipakai selama formulir dibuka. |
| Daftar `TugasKuliah` | Bersama, `TugasModel` (Provider) di atas pohon | Dipakai tiga halaman dan badge. |
| `jumlahAktif` untuk badge | Turunan dari `TugasModel`, dibaca dengan `context.select` | Badge cukup menerima perubahan jumlah tugas aktif. |

## Lifecycle dan Pilihan State Management

Di halaman tambah, dua TextEditingController dibuat di initState karena keduanya mengelola isi kolom judul dan mata kuliah selama halaman hidup. Membuat controller sekali saat State dibuat membuat nilainya tetap terhubung dengan TextFormField ketika widget dibangun ulang. Saat halaman dilepas, dispose memanggil dispose pada masing-masing controller sebelum meneruskan pemanggilan ke super.dispose. Ini penting agar listener dan resource yang dipakai controller tidak tertinggal. Pemilihan tenggat menggunakan showDatePicker yang asynchronous. Pengguna bisa saja menutup halaman sebelum dialog selesai, jadi setelah await saya memeriksa mounted. Kalau State sudah tidak terpasang, proses berhenti dan tidak menjalankan setState pada objek yang sudah tidak aktif.

Untuk state aplikasi, saya memilih Provider dengan TugasModel berbasis ChangeNotifier. Polanya cukup sederhana untuk proyek ini dan kode tambah, toggle selesai, hapus, serta ringkasan tetap terkumpul di satu tempat. Provider juga tidak menambah banyak boilerplate: halaman membaca perubahan dengan watch, sementara badge mengambil jumlah aktif secara lebih spesifik lewat select. Model tidak membutuhkan widget Flutter untuk diuji, jadi logika dapat dites dengan flutter_test tanpa membangun UI. Untuk skala planner tugas kuliah ini, satu model bersama sudah mudah dipahami dan dirawat. Filter daftar dan tanggal formulir tetap lokal karena hanya relevan saat pengguna berada di halaman masing-masing.

## Pernyataan Penggunaan AI

Sebagian kode dan dokumentasi dibuat dengan bantuan AI agent (VS Code) dan telah saya tinjau serta uji.
