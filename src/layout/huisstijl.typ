// Kleuren en typografie uit de Word-stijlen van de NLT-leerlingmodule.
#let blauw = rgb("#181D44")
#let oranje = rgb("#E45926")
#let groen = rgb("#C1D83C")
#let lichtgroen = rgb("#E8F1D3")
#let grijs = rgb("#F2F3F0")

#let bloktitel(body, kleur: blauw) = text(14pt, weight: "bold", fill: kleur, tracking: -0.5pt, body)
#let verwijzing(body) = text(10pt, style: "italic", tracking: 0.75pt, body)

// De tekst blijft op de zetspiegel. Alleen het vlak loopt 15 mm door in de marge.
#let blok(titel, body, variant: 3) = {
  assert(variant in range(1, 7), message: "Kies een blokvariant van 1 t/m 6.")
  let kleur = (grijs, grijs, lichtgroen, lichtgroen, groen, oranje).at(variant - 1)
  let gevuld = variant in (1, 3)
  let rand = if not gevuld { 4.5pt + kleur }
  let uitloop = (x: 15mm)
  block(width: 100%, outset: uitloop, fill: if gevuld { kleur } else { white },
        stroke: rand, above: 14pt, below: 14pt, inset: (bottom: 8pt))[
    #set heading(offset: 2, numbering: none, outlined: false, bookmarked: false)
    #show heading: it => block(sticky: true, above: 6pt, below: 4pt,
      text(weight: "bold", fill: blauw, it.body))
    #block(width: 100%, outset: uitloop, inset: (y: 3pt), fill: kleur,
           sticky: true, below: 6pt)[
      #bloktitel(titel, kleur: if variant == 6 { white } else { blauw })
    ]
    #body
  ]
}

#let theorie(body, titel: [Theorie], variant: 3) = blok(titel, body, variant: variant)
#let opdracht(body, titel: [Opdracht], variant: 5) = blok(titel, body, variant: variant)
#let weetje(body, titel: [Weetje], variant: 1) = blok(titel, body, variant: variant)

// Een eigen figuursoort geeft vragen labels, verwijzingen en een eigen teller.
#let vraag(body) = figure(kind: "vraag", supplement: [Vraag], body)

// Ook bruikbaar buiten een blok, bijvoorbeeld voor een fotopaar.
#let naast-elkaar(..inhoud, tussen: 12pt) = grid(
  columns: (1fr,) * inhoud.pos().len(), gutter: tussen, ..inhoud.pos(),
)

#let rijkop(body) = table.cell(fill: lichtgroen, bloktitel(body))

#let paginanummer = context {
  let buiten = if calc.even(here().page()) { left } else { right }
  align(buiten, text(10pt, counter(page).display("1")))
}

#let basisstijl(body, lettertype, grootte, regelafstand, mono, wiskunde) = {
  // De twee tekstgrenzen samen geven bij 11 pt een basisregel van 16,17 pt.
  set text(lang: "nl", font: lettertype, size: grootte, fill: black,
           top-edge: 1.065em, bottom-edge: -0.405em)
  set par(leading: regelafstand, spacing: 8pt, justify: true, first-line-indent: 0pt)
  set list(marker: [•], indent: 18pt, body-indent: 13.8pt, spacing: regelafstand)
  set enum(indent: 18pt, body-indent: 9pt, spacing: regelafstand)
  show math.equation: set text(font: wiskunde)
  show raw: set text(font: mono, size: grootte - 1pt)
  show raw.where(block: true): set block(inset: (x: 2em))
  show emph: set text(weight: "bold", style: "normal")
  show quote.where(block: true): set text(10pt, fill: blauw, style: "italic")
  show quote.where(block: true): it => {
    if it.attribution != none or it.quotes == true { it }
    else { block(above: 8pt, below: 8pt, it.body) }
  }
  show link: it => if type(it.dest) == label { verwijzing(it) } else { it }

  show heading: set text(weight: "bold", size: grootte, fill: blauw, hyphenate: false)
  show heading: set par(justify: false)
  show heading: set block(above: 8pt, below: 4pt, sticky: true)
  show heading.where(level: 1): set text(size: 24pt, fill: oranje)
  show heading.where(level: 1): set block(above: 18pt)
  show heading.where(level: 1): it => upper(it)
  show heading.where(level: 2): set text(size: 18pt)
  show heading.where(level: 4): set text(weight: "regular")
  show heading.where(level: 4): set block(above: 4pt, below: 2pt)

  set table(fill: (_, y) => if y == 0 { lichtgroen }, stroke: 1pt + groen,
            inset: (x: 5.4pt, y: 1.5pt), align: left + top)
  show table.cell: set text(10pt)
  show table.cell: set par(justify: false)
  show table.cell.where(y: 0): set text(14pt, weight: "bold", fill: blauw, tracking: -0.5pt)
  body
}
