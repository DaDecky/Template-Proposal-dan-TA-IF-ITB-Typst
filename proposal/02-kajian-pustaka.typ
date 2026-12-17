= Kajian Pustaka

Pilih pustaka yang berkaitan langsung dengan masalah dan solusi yang dikaji. Bab ini bertujuan untuk

- menjelaskan teori dan pekerjaan yang perlu dipahami pembaca,
- menguraikan hasil penelitian, tugas akhir, atau tesis yang membahas persoalan serupa, serta
- menunjukkan persoalan dalam rumusan masalah yang belum terselesaikan.

== Contoh Subbab
Ganti judul subbab sesuai topik kajian. Sertakan sumber ketika menjelaskan suatu konsep. Misalnya, bahas pembelajaran mesin secara umum @mitchell1997learning, lalu jelaskan batasan struktur pohon dalam pembentukan konsep @mckusick1991constraints.

=== Contoh Subbab
Gunakan subbab ini untuk membahas topik yang lebih khusus. Misalnya, bandingkan pendekatan untuk merekomendasikan halaman web berdasarkan minat pengguna @balabanovic1998surf @pazzani1997profiles.

#block(breakable: false)[
  *Contoh Gambar dan Tabel*

  @retorik menunjukkan tahapan konstruksi koleksi retorik kalimat.
  #figure(
    image("../assets/retorik-kalimat.png", width: 9.68375cm),
    caption: [Tahapan konstruksi koleksi retorik kalimat],
  ) <retorik>
]

@marc menunjukkan pengelompokan tag MARC-21.
#figure(
  table(
    columns: (auto, 1fr),
    table.header([*Nomor Tag*], [*Keterangan*]),
    [0xx], [Kendali informasi, nomor dan kode],
    [1xx], [_Main entry_],
    [2xx], [Judul, edisi, cetakan],
    [3xx], [Deskripsi fisik],
    [4xx], [Pernyataan seri],
    [5xx], [Catatan],
    [6xx], [_Subject added entries_],
    [7xx], [_Added entries_ selain dari _subject added entries_],
    [8xx], [_Series added entry_],
    [9xx], [Definisi lokal],
  ),
  caption: [Pengelompokan Tag MARC-21],
) <marc>
