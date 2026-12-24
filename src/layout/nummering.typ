#import "huisstijl.typ": blauw, verwijzing

// MyST gebruikt strings als figuursoort. Een gewone Typst-figuur gebruikt
// de elementfunctie (image of table). Beide krijgen dezelfde Nederlandse naam.
#let soortnaam(soort, standaard) = {
  if soort in (image, "figure") { [Figuur] }
  else if soort in (table, "table") { [Tabel] }
  else { standaard }
}

#let hoofdstuknummer(locatie, nummer) = {
  let hoofdstuk = counter(heading).at(locatie).first()
  if hoofdstuk > 0 { return str(hoofdstuk) + "." + str(nummer) }
  str(nummer)
}

#let nummering(body) = {
  show heading.where(level: 1): set heading(numbering: "1", supplement: [Hoofdstuk])
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    for soort in (image, "figure", table, "table", "vraag") {
      counter(figure.where(kind: soort)).update(0)
    }
    counter(math.equation).update(0)
    it
  }

  set figure(numbering: n => context hoofdstuknummer(here(), n), gap: 6pt)
  set math.equation(numbering: n => context [(#hoofdstuknummer(here(), n))])
  show figure: set align(left)
  show figure.caption: set align(left)
  show figure.caption: it => verwijzing([
    #if it.numbering != none [
      #soortnaam(it.kind, it.supplement)~#context it.counter.display(it.numbering)
    ]
    #it.body
  ])

  show figure.where(kind: "vraag"): it => block(width: 100%, above: 8pt, below: 8pt)[
    #text(12pt, weight: "bold", fill: blauw, context it.counter.display(it.numbering)) #it.body
  ]

  // MyST vult voor @labels al Engelse tekst en een lokaal nummer in.
  // Laat expliciete linktekst intact en bereken automatische nummers bij het doel.
  show link: it => {
    let delen = it.body.at("children", default: ())
    if type(it.dest) == label and delen.len() == 3 and delen.at(1) == [~] and (
      delen.first() in ([Figure], [Table], [Exercise], [Equation], [Figuur], [Tabel], [Vraag])
    ) and delen.last().at("text", default: "").match(regex("^[0-9.]+$")) != none {
      ref(it.dest)
    } else { it }
  }

  // Een verwijzing kan in een ander hoofdstuk staan dan haar doel.
  show ref: it => {
    let doel = it.element
    if doel == none or it.form == "page" or doel.func() not in (figure, math.equation) or doel.numbering == none {
      verwijzing(it)
    } else {
      let locatie = doel.location()
      let is-figuur = doel.func() == figure
      let naam = if it.supplement != auto {
        if type(it.supplement) == function { it.supplement(doel) } else { it.supplement }
      } else if is-figuur {
        soortnaam(doel.kind, doel.supplement)
      } else { [Vergelijking] }
      let teller = if is-figuur { doel.counter } else { counter(math.equation) }
      let nummer = hoofdstuknummer(locatie, teller.at(locatie).first())
      let voor = if naam != none and naam != [] { [#naam~] }
      verwijzing(link(locatie, [#voor#nummer]))
    }
  }
  body
}
