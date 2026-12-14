= Rencana Pelaksanaan
== Jadwal
Uraikan tahapan, ketergantungan, dan keluaran setiap tahap pada @jadwal.
#figure(table(columns: (1fr, 1fr, 1fr),
  table.header([*Tahap*], [*Periode*], [*Keluaran*]),
  [Analisis], [Minggu 1–2], [Kebutuhan pengguna],
  [Pengembangan], [Minggu 3–10], [Prototipe],
  [Evaluasi], [Minggu 11–16], [Laporan hasil],
), caption: [Contoh jadwal pelaksanaan]) <jadwal>
== Risiko
Urutkan lima risiko utama dan tuliskan mitigasi yang dapat dilaksanakan.
#figure(table(columns: (auto, 1fr, 1fr),
  table.header([*No.*], [*Risiko*], [*Mitigasi*]),
  ..range(1, 6).map(n => ([#n], [Uraian risiko], [Rencana mitigasi])).flatten(),
), caption: [Lima risiko utama dan mitigasinya])
