# Template Typst untuk Proposal dan Tugas Akhir Informatika ITB

> [!WARNING]
> **Work in Progress (WIP)**<br>
> Template ini merupakan proyek independen mahasiswa Teknik Informatika STEI ITB dan masih dalam pengembangan aktif. Tata letak dan penomoran dapat berubah. Sebelum mengumpulkan naskah, periksa kembali PDF Anda dengan acuan mata kuliah dan arahan dosen.
>
> **Khusus laporan TA**, format dan susunan bab mungkin belum sesuai dengan ketentuan tahun akademik 2026/2027. Kami masih menunggu template resmi untuk tahun akademik tersebut.

> [!TIP]
> **Feel free to contribute!**<br>
> Teman-teman mahasiswa dan alumni dipersilakan [membuka issue](https://github.com/DaDecky/Template-Proposal-dan-TA-IF-ITB-Typst/issues/new) atau mengirim pull request. Jika ada perbedaan format, sertakan contoh halaman dan bagian acuan yang relevan agar kami mudah memeriksanya.

---

Template ini membantu mahasiswa Program Studi Sarjana Teknik Informatika ITB menyusun **Proposal Tugas Akhir IF4091** dan **Laporan Tugas Akhir** menggunakan [Typst](https://typst.app/). Keduanya memiliki berkas utama dan folder bab terpisah sehingga Anda dapat menyimpan proposal saat mulai menulis laporan.

**[Lihat contoh proposal (PDF)](proposal.pdf)** · [Unduh acuan Word IF4091 reguler individu 2026](reference/Template-Proposal-IF4091-Reguler-Individu-2026.docx)

## Template Proposal IF4091

Contoh proposal mengikuti susunan dokumen Word dari mata kuliah Penyusunan Proposal. Template menyediakan halaman sampul, lembar pengesahan untuk satu atau dua pembimbing, daftar isi, dan daftar pustaka bergaya APA. Nomor gambar dan tabel mengikuti bab secara otomatis.

| Bab | Isi | Berkas |
|---|---|---|
| I. Pendahuluan | Latar belakang, rumusan masalah, tujuan dan ukuran keberhasilan, batasan masalah, serta metodologi | [01-pendahuluan.typ](proposal/01-pendahuluan.typ) |
| II. Kajian Pustaka | Contoh subbab, sitasi, gambar, tabel, dan rujukan silang | [02-kajian-pustaka.typ](proposal/02-kajian-pustaka.typ) |
| III. Analisis Masalah dan Rancangan Solusi | Analisis masalah, alternatif solusi, dan alasan pemilihan rancangan | [03-rancangan.typ](proposal/03-rancangan.typ) |
| IV. Rencana Pelaksanaan | Jadwal pengerjaan, lima risiko utama, dan rencana mitigasi | [04-rencana.typ](proposal/04-rencana.typ) |

## Cara Menggunakan

### 1. Siapkan Typst dan periksa font

Unduh atau klon repositori ini. Untuk kompilasi lokal, [pasang Typst](https://github.com/typst/typst#installation), lalu jalankan perintah berikut di terminal.

```sh
typst fonts
```

Jika **Times New Roman** muncul dalam daftar, Anda sudah bisa melanjutkan. Typst membaca font yang tersedia di komputer secara otomatis. Berkas font tidak disertakan dalam repositori.

<details>
<summary>Bagaimana jika Times New Roman tidak terdeteksi?</summary>

Jika Anda sudah memiliki berkas font (.ttf), Anda bisa langsung memberi tahu Typst lokasi foldernya tanpa memasang font ke sistem. Ganti `/lokasi/font` dengan folder yang berisi berkas font Anda.

```sh
typst compile --font-path "/lokasi/font" proposal.typ
```

Anda juga dapat memasang Times New Roman dari sumber berlisensi melalui pengelola font sistem operasi, lalu membuka ulang editor dan memeriksa kembali `typst fonts`.

Jika muncul peringatan `unknown font family`, PDF mungkin tetap dibuat dengan font pengganti. Periksa kembali tata letaknya sebelum mengumpulkan proposal.

</details>

### 2. Isi identitas dan judul

Buka [proposal.typ](proposal.typ) dan sesuaikan data pada blok berikut.

```typst
#show: if-proposal.with(
  title: "Judul Proposal Tugas Akhir",
  author: "Nama Mahasiswa",
  nim: "135XXXXX",
  advisor1: "Nama Pembimbing I, Gelar",
  nip1: "NIP Pembimbing I",
  advisor2: none,
  nip2: none,
  date: "Tanggal Pengesahan",
  month-year: "Bulan Tahun",
)
```

Jika ada pembimbing kedua, isi `advisor2` dan `nip2` dengan nama dan NIP dalam tanda petik. Lembar pengesahan akan menyesuaikan secara otomatis.

### 3. Tulis isi proposal

- Ganti panduan dan contoh di folder [proposal/](proposal/) dengan naskah Anda. Pengaturan tata letak tersimpan di [template/if-proposal.typ](template/if-proposal.typ).
- Tambahkan referensi ke [references.bib](references.bib). Misalnya, tulis `@mitchell1997learning` untuk mengutip buku contoh di Bab II.
- Sesuaikan [lampiran](proposal/lampiran.typ) atau hapus baris `#lampiran(include "proposal/lampiran.typ")` dari `proposal.typ` jika tidak diperlukan.
- Daftar gambar, tabel, dan lampiran mengikuti isi naskah. Untuk menambahkan daftar singkatan atau istilah, aktifkan parameter `abbreviations` atau `terms` di `proposal.typ`.

### 4. Buat PDF dan lihat pratinjau

Jalankan salah satu perintah berikut dari direktori utama repositori.

| Tujuan | Perintah |
|---|---|
| Membuat atau memperbarui `proposal.pdf` | `typst compile proposal.typ` |
| Memperbarui PDF setiap kali berkas disimpan | `typst watch proposal.typ` |
| Membuat PDF dengan Make | `make proposal` |

Jika menggunakan VS Code atau Cursor, pasang ekstensi [Tinymist](https://marketplace.visualstudio.com/items?itemName=myriad-dreamin.tinymist). Buka `proposal.typ`, lalu pilih **Show Typst Preview** agar Anda dapat melihat proposal lengkap sambil menyunting tiap bab.

---

## Laporan Tugas Akhir

Untuk mulai menulis laporan, isi [ta.typ](ta.typ) dan sesuaikan bab di [chapters/](chapters/). Jalankan `typst compile ta.typ` atau `make ta` untuk menghasilkan [ta.pdf](ta.pdf). Perintah `make` tanpa target dan `make build` juga menyusun laporan TA.

[Contoh laporan TA (PDF)](ta.pdf) · [Pedoman Penulisan Laporan TA 2024](reference/Pedoman%20Penulisan%20Laporan%20TA-2024.pdf)

Ekspor LaTeX untuk laporan TA masih eksperimental. Perintah `make export` memerlukan Pandoc dan pdfLaTeX. Periksa kembali hasil konversi di `latex-export/`, terutama tabel, persamaan, dan sitasi.
