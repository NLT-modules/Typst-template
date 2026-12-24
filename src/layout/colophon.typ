#import "huisstijl.typ": blauw

#let datum(waarde) = {
  let delen = str(waarde).split("-")
  let maanden = ("januari", "februari", "maart", "april", "mei", "juni",
                 "juli", "augustus", "september", "oktober", "november", "december")
  if delen.len() == 3 and delen.at(1).match(regex("^(0?[1-9]|1[012])$")) != none {
    delen.first() + " " + maanden.at(int(delen.at(1)) - 1) + " " + delen.last()
  } else { waarde }
}

#let render_colophon_page(
  content: none, authors: (), publication_date: none, cover_description: none,
  doi: none, isbn: none, printer: none, publisher: none, document_license: none,
  copyright: none, custom_text: none, company_logo: none, show_publication_info: true,
  show_cover_description: false, show_confidentiality_statement: false,
  confidentiality_statement: none, show_watermark: false,
) = {
  let gegevens = (
    ("Ontwikkeld door", if type(authors) == array { authors.join(", ") } else { authors }),
    ("Publicatiedatum", if publication_date != none { datum(publication_date) }),
    ("Omslag", if show_cover_description { cover_description }),
    ("Uitgever", publisher), ("Druk", printer), ("ISBN", isbn), ("DOI", doi),
    ("Licentie", document_license),
  ).filter(paar => paar.last() not in (none, "", ()))
  let publicatie = show_publication_info and (gegevens != () or copyright != none)
  if content != none or publicatie or custom_text != none or company_logo != none or show_watermark or show_confidentiality_statement {
    pagebreak(weak: true)
    // Het colofon hoort bij de eerste Word-sectie, met een bredere tekstkolom.
    set page(margin: (top: 52pt, left: 81pt, bottom: 58pt, right: 39pt))
    set text(size: 11pt, bottom-edge: -0.3em)
    set par(spacing: 6pt)
    block(sticky: true, below: 6pt, move(dx: -21pt, text(14pt, weight: "bold", fill: blauw, [Colofon])))
    // Het domeinenoverzicht heeft in het colofon een eenvoudig zwart raster.
    set table(stroke: 0.5pt + black, fill: none)
    show table.cell.where(y: 0): set text(10pt, weight: "regular", fill: black, tracking: 0pt)
    if content != none { content }
    if publicatie and gegevens != () {
      v(8pt)
      grid(columns: (auto, 1fr), column-gutter: 14pt, row-gutter: 2pt,
           ..gegevens.map(paar => (strong(paar.first()), [#(paar.last())])).flatten())
    }
    if company_logo != none {
      v(8pt)
      image(company_logo, width: 3cm, height: 1.35cm, fit: "contain")
    }
    if show_confidentiality_statement and confidentiality_statement != none {
      parbreak()
      strong(confidentiality_statement)
    }
    if (publicatie and copyright != none) or custom_text != none or show_watermark {
      v(1fr)
      set text(size: 10pt, style: "italic", bottom-edge: -0.405em)
      if publicatie and copyright != none { par(copyright) }
      if custom_text != none { par(custom_text.split("\n").join(linebreak())) }
      if show_watermark { par([Opgemaakt met #link("https://mystmd.org")[MyST] en #link("https://typst.app")[Typst].]) }
    }
  }
}
