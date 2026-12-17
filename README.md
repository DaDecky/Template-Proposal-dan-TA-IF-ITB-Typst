# Template Typst untuk Proposal IF4091 dan Laporan Tugas Akhir IF ITB

## Pilih dokumen

| Dokumen | Sumber dan isi | Perintah | Hasil |
|---|---|---|---|
| Proposal IF4091 reguler individu 2026 | [proposal.typ](proposal.typ), [bab proposal](proposal/), [gaya proposal](template/if-proposal.typ) | `make proposal` | [proposal.pdf](proposal.pdf) |
| Laporan tugas akhir | [ta.typ](ta.typ), [bab TA](chapters/), [gaya TA](template/if-thesis.typ) | `make ta` atau `make build` | [ta.pdf](ta.pdf) |

Kedua dokumen memakai berkas bab dan PDF terpisah. Keduanya berbagi aset dan basis data pustaka `references.bib`. Perintah `make` tanpa target tetap menyusun laporan TA agar alur lama tetap berjalan.

Untuk membuat PDF, pasang Typst dan font Times New Roman. Jika tidak menggunakan Make, jalankan `typst compile proposal.typ` atau `typst compile ta.typ`. Pandoc hanya diperlukan untuk ekspor LaTeX laporan TA.

### Font untuk kedua dokumen

Acuan Word IF4091 menggunakan Times New Roman sebagai font bawaan. Pedoman TA 2024 menetapkan Times New Roman pada sampul dan memperbolehkan beberapa font untuk isi. Kedua template memakai Times New Roman secara konsisten. Berkas font tidak disertakan.

Pastikan `typst fonts` menampilkan `Times New Roman`. Jika font tersedia di folder terpisah, gunakan `typst compile --font-path /lokasi/font proposal.typ` atau atur `TYPST_FONT_PATHS` saat menjalankan Make. Jika Typst menampilkan peringatan `unknown font family`, periksa font sebelum menyerahkan PDF. Untuk draf, Anda dapat menambahkan `font: "Liberation Serif",` di blok `#show` bila font tersebut tersedia.

## Mulai dengan proposal IF4091

Contoh judul, panduan Bab I–IV, diagram, tabel MARC-21, daftar pustaka, dan lampiran diadaptasi dari acuan Word. Contoh tiap bagian berdiri sendiri. Ganti semuanya sesuai topik proposal Anda. Nomor gambar dan tabel mengikuti bab secara otomatis. Data prosiding McKusick dan Langley mengikuti [arsip IJCAI](https://www.ijcai.org/proceedings/1991/119).

1. Isi identitas dan judul di [proposal.typ](proposal.typ). Jika ada pembimbing kedua, isi nama dan NIP sekaligus.
2. Ganti contoh di [proposal/](proposal/) dan sesuaikan sitasi. Bab IV berisi rencana pelaksanaan, jadwal, serta lima risiko dan mitigasinya. Periksa hasilnya dengan [acuan Word IF4091 reguler individu 2026](reference/Template-Proposal-IF4091-Reguler-Individu-2026.docx).
3. Hapus baris `#lampiran(include "proposal/lampiran.typ")` jika lampiran tidak diperlukan. Daftar lampiran, gambar, dan tabel mengikuti isi. Parameter `abbreviations` dan `terms` mengaktifkan daftar singkatan dan istilah.
4. Jalankan `make proposal` atau `typst watch proposal.typ`. Di Tinymist, buka pratinjau dari `proposal.typ`.

## Melanjutkan ke laporan TA

Nama sumber dan keluaran Typst untuk laporan berubah dari `main.typ` dan `main.pdf` menjadi `ta.typ` dan `ta.pdf`. Sesuaikan perintah kompilasi atau konfigurasi editor yang masih merujuk nama lama. Ekspor LaTeX tetap memakai `latex-export/main.tex` dan `latex-export/main.pdf`.

Pertahankan berkas proposal. Isi identitas di [ta.typ](ta.typ) dan pindahkan materi yang masih relevan ke [chapters/](chapters/). Tulis implementasi dan evaluasi di Bab IV, lalu kesimpulan dan saran di Bab V. Jalankan `make ta`. Periksa kembali pedoman yang berlaku pada semester pengerjaan TA.

> ⚠️ **DISCLAIMER / WORK IN PROGRESS (WIP)**  
> Template ini masih dalam tahap **pengembangan aktif (Work in Progress)** dan merupakan proyek eksperimental independen untuk mahasiswa Teknik Informatika STEI ITB.  
> 
> Beberapa bagian tata letak, fungsi penomoran, atau alur ekspor ke LaTeX mungkin masih memiliki kekurangan atau sewaktu-waktu mengalami *breaking change*. Selalu periksa kembali dokumen hasil kompilasi PDF dengan pedoman penulisan resmi program studi.  
> 
> 💡 **Feel Free to Contribute!**  
> Jika Anda menemukan bug, anomali formatting, atau memiliki ide perbaikan (tata letak, sitasi, maupun skrip ekspor), silakan buat **Pull Request (PR)** atau buka **Issue**. Kontribusi dari teman-teman mahasiswa dan alumni sangat diapresiasi!

---

Template Typst untuk penyusunan **Laporan Tugas Akhir (TA) Program Studi Sarjana Teknik Informatika**, Sekolah Teknik Elektro dan Informatika (STEI), Institut Teknologi Bandung (ITB).

Template ini dirancang agar:
1. **Performa Tinggi**: Menggunakan engine Typst (berbasis Rust) dengan kompilasi cepat (~10-30 ms pada live reload) dan sintaks bersih.
2. **Sesuai Pedoman Resmi TA IF ITB**: Mengacu langsung pada berkas acuan resmi `reference/Pedoman Penulisan Laporan TA-2024.pdf`:
   - Margin format 4-3-3-3 (Kiri 4 cm, Atas 3 cm, Kanan 3 cm, Bawah 3 cm).
   - Font bawaan Times New Roman 12 pt, spasi 1.5 baris, perataan rata kanan-kiri (*justified*).
   - Format penomoran judul bab baku: `BAB I PENDAHULUAN`, subbab `I.1`, subsubbab `I.1.1`.
   - Penomoran gambar, tabel, dan persamaan berbasis bab (`Gambar X.Y`, `Tabel X.Y`, `(X.Y)`) serta lampiran (`Gambar A.Y`, `Tabel A.Y`).
   - Format Daftar Gambar dan Daftar Tabel rapi dengan perataan rata kiri dan *hanging indent*.
   - Lambang Ganesha ITB tepat 3.5 cm pada sampul luar.
   - Halaman depan (Abstrak, Kata Pengantar, Daftar Isi, Daftar Gambar, Daftar Tabel) bernomor Romawi kecil (`iii` dst.), bagian bab bernomor Arab (`1`, `2`, dst.).
   - Struktur 5 bab baku IF ITB:
     * BAB I: Pendahuluan (6 subbab wajib: Latar Belakang, Rumusan Masalah, Tujuan, Batasan Masalah, Metodologi, Sistematika Pembahasan).
     * BAB II: Studi Literatur.
     * BAB III: Analisis dan Perancangan Solusi.
     * BAB IV: Implementasi dan Evaluasi.
     * BAB V: Kesimpulan dan Saran.
3. **[TODO / Eksperimental] Konversi ke LaTeX Otomatis**: Mendukung ekspor otomatis bab-bab naskah ke format LaTeX (`.tex`) menggunakan skrip bawaan (`./export-to-latex.sh`). Fitur ini masih dalam tahap penyempurnaan aktif (WIP).

---

## Struktur folder laporan TA

```text
.
├── ta.typ                  # Berkas dokumen utama (metadata & pemanggilan bab)
├── ta.pdf                  # Pratinjau PDF hasil kompilasi
├── export-to-latex.sh        # Skrip otomatis ekspor Typst ke LaTeX (.tex)
├── template/
│   └── if-thesis.typ         # Tata letak, halaman muka, & aturan format IF ITB
├── chapters/                 # Berkas isi naskah per bab
│   ├── 01-pendahuluan.typ
│   ├── 02-studi-literatur.typ
│   ├── 03-analisis-perancangan.typ
│   ├── 04-implementasi-evaluasi.typ
│   └── 05-kesimpulan-saran.typ
├── assets/
│   └── logo-itb.jpg          # Lambang resmi Ganesha ITB (tinggi 3.5 cm)
├── reference/
│   └── Pedoman Penulisan Laporan TA-2024.pdf # Dokumen acuan resmi IF ITB
└── .vscode/
    └── settings.json         # Konfigurasi auto-export PDF di VSCode (Tinymist)
```

---

## Cara menggunakan template laporan TA

### 1. Prasyarat
Pastikan Typst dan Times New Roman sudah terpasang.

### 2. Mengisi Data Dokumen
Buka berkas `ta.typ`, lalu sesuaikan parameter pada blok berikut:
```typst
#show: if-thesis.with(
  title: "JUDUL TUGAS AKHIR ANDA",
  title-en: "YOUR THESIS TITLE IN ENGLISH",
  author: "NAMA LENGKAP",
  nim: "135XXXXX",
  advisor1: "Nama Pembimbing I, Gelar",
  nip1: "NIP Pembimbing I",
  advisor2: none, // Isi jika ada pembimbing kedua
  nip2: none,
  date: "Tanggal Pengesahan",
  month-year: "Bulan Tahun",
  ...
)
```

### 3. Kompilasi PDF
- **Kompilasi Manual**:
  ```bash
  typst compile ta.typ ta.pdf
  ```
- **Kompilasi Otomatis (Watch Mode / Live Reload)**:
  ```bash
  typst watch ta.typ
  ```
  Setiap kali berkas `.typ` disimpan, berkas `ta.pdf` akan langsung diperbarui.

- **Di VSCode / Cursor (Alur Menulis & Live Preview)**:
  1. Pasang ekstensi **Tinymist Typst** (`myriad-dreamin.tinymist`).
  2. Buka berkas `ta.typ`, lalu buka live preview (klik ikon **Show Typst Preview** di pojok kanan atas editor).
  3. Buka dan sunting berkas bab yang ingin dikerjakan di dalam folder `chapters/` (misalnya `01-pendahuluan.typ`). Pratinjau di samping akan tetap terkunci (*pinned*) menampilkan naskah laporan utuh secara *live*.
  4. Setiap kali berkas disimpan (`Ctrl + S`), berkas `ta.pdf` akan otomatis diekspor dan diperbarui.

---

## Ekspor ke Format LaTeX (Eksperimental / WIP)

> ⚠️ **Catatan / TODO**: Fitur ekspor otomatis ke LaTeX ini masih bersifat **eksperimental (Work in Progress)** dan terus disempurnakan. Hasil konversi mungkin memerlukan penyesuaian manual terutama pada macro khusus, tabel kompleks, atau pemformatan sitasi sebelum dikompilasi dengan pdflatex.

Jika sewaktu-waktu naskah ingin dialihkan atau dimasukkan ke template LaTeX resmi ITB, jalankan:
```bash
./export-to-latex.sh
```
Skrip akan mengonversi semua bab di dalam folder `chapters/*.typ` menjadi berkas LaTeX (`.tex`) di dalam folder `latex-export/`:
- `= Pendahuluan` otomatis menjadi `\chapter{Pendahuluan}`
- `== Latar Belakang` otomatis menjadi `\section{Latar Belakang}`
- Formula matematika, tabel, dan daftar terkonversi ke sintaks LaTeX standar.
