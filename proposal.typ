#import "template/if-proposal.typ": if-proposal, lampiran

#show: if-proposal.with(
  title: "<Contoh judul: Perancangan Antarmuka Sistem Informasi di Puskesmas Daerah Pedesaan Menggunakan User Centered Design>",
  author: "<Nama mahasiswa>",
  nim: "<NIM mahasiswa>",
  advisor1: "<Nama pembimbing I>",
  nip1: "<NIP pembimbing I>",
  // Isi kedua bidang berikut untuk menampilkan dua pembimbing.
  advisor2: none,
  nip2: none,
  date: "<Tanggal pengesahan>",
  month-year: "<Bulan> <Tahun>",
  // abbreviations: [API ...],
  // terms: [Istilah ...],
)

#include "proposal/01-pendahuluan.typ"
#include "proposal/02-kajian-pustaka.typ"
#include "proposal/03-rancangan.typ"
#include "proposal/04-rencana.typ"
#bibliography("references.bib", style: "apa", title: [DAFTAR PUSTAKA])
#lampiran(include "proposal/lampiran.typ")
