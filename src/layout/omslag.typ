#import "../assets/assets.typ": resolve_logo_for_layout
#import "huisstijl.typ": blauw

#let kiem = image("../assets/brand_assets/kiem.svg", width: 17.77mm, alt: "NLT")

// Pas bij een lange titel alleen de lettergrootte aan. De foto en logo’s
// blijven zo op dezelfde positie als in de Word-template.
#let omslagtitel(titel) = layout(size => {
  let tekst = upper(titel)
  let grootte = 50pt
  // Een lang Nederlands samenstellingswoord kan breder zijn dan het titelvak.
  if type(tekst) == str {
    let breedte = tekst.split().map(woord => measure(text(grootte, woord)).width)
    if breedte != () and calc.max(..breedte) > size.width {
      grootte *= size.width / calc.max(..breedte)
    }
  }
  while grootte > 1pt and measure(text(grootte, tekst), width: size.width).height > size.height {
    grootte -= 1pt
  }
  text(grootte, tekst)
})

#let voorkant(titel, ondertitel: none, foto: none, logo: none, partner: none) = {
  set page(margin: 0pt, footer: none, numbering: none)
  set par(justify: false, linebreaks: "optimized", leading: 0em)
  set text(fill: blauw, weight: "bold", hyphenate: false)
  place(top + left, dx: 10.1%, dy: 9%,
    block(width: 81%, height: 17.5%, omslagtitel(titel)))
  if foto != none {
    place(top + center, dy: 26.2%, image(resolve_logo_for_layout(foto),
      width: 87%, height: 37.25%, fit: "cover", alt: titel))
  }
  if ondertitel != none {
    place(top + right, dx: -10.1%, dy: 71.5%,
      block(width: 80%, align(right, text(14pt, upper(ondertitel)))))
  }
  if logo != none {
    place(top + left, dx: 10.1%, dy: 87.8%,
      image(resolve_logo_for_layout(logo), width: 27%, height: 5.75%, fit: "contain", alt: "NLT"))
  }
  place(bottom + center, dy: -1.2%, kiem)
  if partner != none {
    place(top + right, dx: -7%, dy: 87%,
      image(resolve_logo_for_layout(partner), width: 29%, height: 8%, fit: "contain"))
  }
}

#let achterkant() = {
  set page(margin: 0pt, footer: none, numbering: none)
  pagebreak(to: "even", weak: true)
  place(bottom + center, kiem)
}
