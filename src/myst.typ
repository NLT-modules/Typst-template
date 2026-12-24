// MyST 1.12 geeft elk hoofdstuk een eigen import van myst-imports.typ.
// Gebruik hierna deze module om de MyST-hulpfuncties de NLT-stijl te geven.
#import "layout/huisstijl.typ": vraag, theorie, opdracht, weetje, blok, naast-elkaar, rijkop

#let noteBlock(body, heading: [Theorie]) = theorie(body, titel: heading)
#let tipBlock(body, heading: [Weetje]) = weetje(body, titel: heading)
#let importantBlock(body, heading: [Opdracht]) = opdracht(body, titel: heading)
#let warningBlock(body, heading: [Let op]) = blok(heading, body, variant: 6)
#let hintBlock(body, heading: [Aanwijzing]) = blok(heading, body, variant: 4)

// Gebruik de Typst-tabel zodat de stijlen voor cellen en bijschriften ook
// gelden voor Markdown-tabellen. MyST levert de cellen in leesvolgorde aan.
#let cellx = table.cell
#let tablex(columns: 1, header-rows: 1, repeat-header: true, ..cellen) = {
  let inhoud = cellen.pos()
  let einde = 0
  let breedte = 0
  while breedte < columns * header-rows and einde < inhoud.len() {
    breedte += inhoud.at(einde).at("colspan", default: 1)
    einde += 1
  }
  table(
    columns: (1fr,) * columns,
    ..cellen.named(),
    ..if einde > 0 { (table.header(repeat: repeat-header, ..inhoud.slice(0, einde)),) } else { () },
    ..inhoud.slice(einde),
  )
}

// MyST gebruikt proof voor onder meer exercise en solution.
#let proof(body, kind: "proof", heading: [], labelName: none, supplement: [Bewijs], ..opties) = {
  if kind == "exercise" {
    [#vraag[#if heading != [] { [*#heading* ] }#body]#if labelName != none { label(labelName) }]
  } else {
    let titel = if heading != [] { heading } else if kind == "solution" { [Uitwerking] } else { supplement }
    [#figure(kind: kind, supplement: supplement, blok(titel, body, variant: 2))#if labelName != none { label(labelName) }]
  }
}
