// IF4091 reguler individu 2026. Mandiri dari template laporan akhir.
#let lampiran(body) = {
  pagebreak(weak: true)
  counter(heading).update(0)
  set heading(outlined: false, supplement: [Lampiran], numbering: (..ns) => {
    if ns.pos().len() == 1 { "Lampiran " + numbering("A.", ..ns) }
    else { numbering("A.1", ..ns) }
  })
  body
}

#let if-proposal(
  title: "<Judul proposal>", author: "<Nama mahasiswa>", nim: "<NIM>",
  advisor1: "<Nama pembimbing>", nip1: "<NIP pembimbing>",
  advisor2: none, nip2: none, date: "........................", month-year: "<Bulan Tahun>",
  abbreviations: none, terms: none, font: "Liberation Serif", body,
) = {
  assert((advisor2 == none) == (nip2 == none), message: "Lengkapi nama dan NIP pembimbing II.")
  set document(title: title, author: author)
  set page(paper: "a4", margin: (left: 4cm, rest: 3cm), numbering: none)
  set text(font: font, size: 12pt, lang: "id")
  set par(justify: false, leading: 0.9em)
  let judul = text(size: 14pt, weight: "bold", upper(title))
  let nama = [
    Oleh\
    #text(size: 14pt, weight: "bold", upper(author))\
    NIM: #nim
  ]
  align(center)[
    #v(0.5cm)
    #judul
    #v(1fr)
    Disusun sebagai syarat kelulusan mata kuliah\
    IF4091/Penyusunan Proposal
    #v(1fr)
    #nama
    #v(1fr)
    #image("../assets/logo-itb.jpg", height: 3.5cm)
    #v(1fr)
    #text(size: 12pt, weight: "bold")[
      PROGRAM STUDI TEKNIK INFORMATIKA\
      SEKOLAH TEKNIK ELEKTRO & INFORMATIKA\
      INSTITUT TEKNOLOGI BANDUNG\
      #month-year
    ]
  ]
  pagebreak()
  let tanda(label, person, nip) = align(center)[
    #label,
    #v(2.6cm)
    #person\
    NIP. #nip
  ]
  align(center)[
    #v(0.5cm)
    #judul
    #v(1fr)
    #nama
    #v(0.7cm)
    Program Studi Teknik Informatika\
    Sekolah Teknik Elektro dan Informatika\
    Institut Teknologi Bandung
    #v(1fr)
    Bandung, #date\
    Mengetahui,
    #if advisor2 == none {
      tanda("Pembimbing", advisor1, nip1)
    } else {
      grid(columns: (1fr, 1fr), gutter: 8pt,
        tanda("Pembimbing I", advisor1, nip1),
        tanda("Pembimbing II", advisor2, nip2))
    }
    #v(1fr)
  ]
  set page(numbering: "i", number-align: center + bottom)
  counter(page).update(1)
  let daftar(title, contents) = {
    pagebreak(weak: true)
    align(center, text(size: 14pt, weight: "bold", title))
    v(1em)
    contents
  }
  daftar[DAFTAR ISI][#outline(title: none, depth: 3)]
  context {
    let apps = query(heading.where(supplement: [Lampiran]))
    if apps.len() > 0 {
      daftar[DAFTAR LAMPIRAN][
        #for h in apps {
          let loc = h.location()
          let ns = counter(heading).at(loc)
          link(loc)[#numbering(h.numbering, ..ns) #h.body #box(width: 1fr, repeat[.]) #counter(page).at(loc).first()]
          parbreak()
        }
      ]
    }
    for (kind, title) in ((image, [DAFTAR GAMBAR]), (table, [DAFTAR TABEL])) {
      let target = figure.where(kind: kind)
      let items = query(target).filter(f => f.caption != none and f.outlined)
      if items.len() > 0 {
        daftar(title, {
          for f in items {
            let loc = f.location()
            let ch = counter(heading).at(loc).first()
            let n = counter(target).at(loc).first()
            link(loc)[#f.supplement #numbering("I.1", ch, n) #f.caption.body #box(width: 1fr, repeat[.]) #counter(page).at(loc).first()]
            parbreak()
          }
        })
      }
    }
  }
  if abbreviations != none { daftar([DAFTAR SINGKATAN], abbreviations) }
  if terms != none { daftar([DAFTAR ISTILAH], terms) }
  set page(numbering: "1")
  counter(page).update(1)
  set par(justify: true, leading: 1.25em, first-line-indent: (amount: 1.25cm, all: true))
  show enum: set par(first-line-indent: 0pt)
  show list: set par(first-line-indent: 0pt)
  show bibliography: set par(first-line-indent: 0pt, leading: 0.7em, justify: false)
  set heading(numbering: (..ns) => {
    if ns.pos().len() == 1 { "BAB " + numbering("I", ..ns) }
    else { numbering("I.1", ..ns) }
  })
  show heading.where(level: 1): it => {
    counter(figure.where(kind: image)).update(0)
    counter(figure.where(kind: table)).update(0)
    pagebreak(weak: true)
    v(1cm)
    align(center)[
      #set par(first-line-indent: 0pt)
      #text(size: 14pt, weight: "bold")[
        #if it.numbering != none {
          counter(heading).display(it.numbering)
          [\ ]
        }
        #upper(it.body)
      ]
    ]
    v(1.5em)
  }

  show heading.where(level: 2): it => block(width: 100%, breakable: false, sticky: true, above: 1.5em, below: 1em)[
    #set par(first-line-indent: 0pt)
    #text(size: 12pt, weight: "bold")[
      #if it.numbering != none {
        counter(heading).display(it.numbering)
        [ ]
      }
      #it.body
    ]
  ]

  show heading.where(level: 3): it => block(width: 100%, breakable: false, sticky: true, above: 1.2em, below: 0.8em)[
    #set par(first-line-indent: 0pt)
    #text(size: 12pt, weight: "bold")[
      #if it.numbering != none {
        counter(heading).display(it.numbering)
        [ ]
      }
      #it.body
    ]
  ]

  set figure.caption(separator: [. ])
  show figure.where(kind: table): set figure.caption(position: top)
  show figure.where(kind: image): set figure(supplement: [Gambar])
  show figure.where(kind: table): set figure(supplement: [Tabel])
  set figure(numbering: n => context {
    let ch = counter(heading).get().first()
    numbering("I.1", ch, n)
  })
  show figure: set par(justify: false, leading: 0.5em, first-line-indent: 0pt)
  set table(align: left, stroke: 0.5pt)
  show table.cell: set text(size: 10.5pt)
  body
}
