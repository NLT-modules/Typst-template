#import "colophon.typ": render_colophon_page
#import "nummering.typ": hoofdstuknummer, soortnaam
#import "huisstijl.typ": blauw, paginanummer

#let default_frontmatter_order = ("colophon", "abstract", "preface", "acknowledgements", "dedication")

#let normalize_frontmatter_order(order) = {
  let items = if order == none { () } else if type(order) == str { order.split(",") } else { order }
  let volgorde = items.map(s => s.trim()).dedup()
  for id in volgorde {
    assert(id in default_frontmatter_order, message: "Onbekend onderdeel in frontmatter_order: " + id)
  }
  (volgorde + default_frontmatter_order).dedup()
}

#let inhoudsopgave(titel, doel: heading, diepte: none) = {
  pagebreak(weak: true)
  show heading.where(level: 1): set text(fill: blauw)
  show outline.entry: set text(weight: "bold", size: 10pt, fill: black)
  show outline.entry: set block(above: 12pt, below: 0pt)
  show outline.entry.where(level: 1): set text(size: 12pt)
  show outline.entry.where(level: 1): set block(above: 18pt)
  show outline.entry.where(level: 1): it => {
    let item = it.element
    if item.func() == figure {
      let loc = item.location()
      let nr = hoofdstuknummer(loc, item.counter.at(loc).first())
      link(loc, block(width: 100%)[
        #soortnaam(item.kind, item.supplement)~#nr #item.caption.body
        #h(1fr) #it.page()
      ])
    } else { upper(it) }
  }
  set outline.entry(fill: none)
  outline(title: titel, target: doel, depth: diepte, indent: 0pt)
}

#let render_frontmatter(
  abstract: none, keywords: (), preface: none, acknowledgements: none,
  dedication: none, colophon: none, publication: (:),
  frontmatter_order: default_frontmatter_order, show_toc: true,
  show_list_of_figures: false, show_list_of_tables: false, toc_depth: 2,
) = {
  let delen = (
    preface: ("Voorwoord", preface),
    abstract: ("Samenvatting", abstract),
    acknowledgements: ("Dankwoord", acknowledgements),
    dedication: ("Opdracht", dedication),
  )
  for id in normalize_frontmatter_order(frontmatter_order) {
    if id == "colophon" {
      render_colophon_page(content: colophon, ..publication)
    } else {
      let (titel, inhoud) = delen.at(id)
      if inhoud != none and inhoud != "" {
        pagebreak(weak: true)
        show heading.where(level: 1): it => block(sticky: true, below: 8pt, text(11pt, weight: "regular", fill: black, it.body))
        heading(level: 1, numbering: none, titel)
        inhoud
        if id == "abstract" and keywords != () and keywords != none {
          parbreak()
          [*Trefwoorden:* #if type(keywords) == str { keywords } else { keywords.join(", ") }]
        }
      }
    }
  }

  set page(footer: paginanummer)
  if show_toc { inhoudsopgave("Inhoudsopgave", diepte: toc_depth) }
  if show_list_of_figures {
    inhoudsopgave("Figuren", doel: figure.where(kind: "figure").or(figure.where(kind: image)))
  }
  if show_list_of_tables {
    inhoudsopgave("Tabellen", doel: figure.where(kind: "table").or(figure.where(kind: table)))
  }
}
