// Startbestand voor Typst. Voer in deze map 'typst compile leerling.typ' uit.
#import "src/main.typ": *

#let moduletitel = "Vul hier de moduletitel in"
#let klassen = "[klassen]"

#show: nlt_template.with(
  title: moduletitel,
  module_classes: klassen,
  // Kies desgewenst eigen bestanden, gerekend vanaf de projectmap.
  // cover_background_image: "omslag.jpg",
  // cover_partner_logo: "organisatie.svg",

  // Vul de gegevens in en controleer de certificering en rechten voor publicatie.
  colophon: [
    #set par(spacing: 12pt)
    De module #if moduletitel == "Vul hier de moduletitel in" { "[modulenaam]" } else { moduletitel } is bestemd voor de lessen Natuur, Leven en Technologie (NLT).
    De module is op \[datum\] gecertificeerd door de Certificeringscommissie voor
    gebruik in de volgende domeinen.

    #table(
      columns: (auto, 1fr, 1fr, 1fr),
      [Havo/vwo], [\[Domein en titel\]], [\[Domein en titel\]], [\[Domein en titel\]],
    )

    \[Beschrijf het verband met de duurzame ontwikkelingsdoelen en het bijbehorende cluster.\]

    Voor de totstandkoming van deze module is gebruikgemaakt van het volgende materiaal. \
    \[Materiaal, auteurs en instellingen\]

    De module is gecertificeerd tot \[datum\] met certificeringsnummer \[nummer\].
    De originele gecertificeerde module is beschikbaar via
    #link("http://module-database.betavak-nlt.nl")[module-database.betavak-nlt.nl].

    De module is ontwikkeld door \
    \[Naam, instelling of bedrijf\]

    Met begeleiding van \
    \[Naam, instelling of bedrijf\]

    Met medewerking van \[naam, instelling of bedrijf\]

    De volgende personen en instellingen hebben commentaar geleverd. \
    \[Naam, instelling of bedrijf\]

    Aangepaste versies van deze module mogen alleen verspreid worden, indien in dit
    colofon vermeld wordt dat het een aangepaste versie betreft, onder vermelding van
    de naam van de auteur van de wijzigingen.
  ],
  colophon_copyright: "Copyright © [jaartal] Vereniging NLT, Utrecht",
  colophon_custom_text: "Deze module is tot stand gekomen onder verantwoordelijkheid van de Vereniging NLT en met medefinanciering en in opdracht van [bedrijf, instelling]. Deze heeft de copyrights overgedragen aan de Vereniging NLT. De auteurs hebben bij de ontwikkeling van de module gebruik gemaakt van materiaal van derden en daarvoor toestemming verkregen. Bij het achterhalen en voldoen van de rechten op teksten, illustraties, enz. is de grootst mogelijke zorgvuldigheid betracht. Mochten er desondanks personen of instanties zijn die rechten menen te kunnen doen gelden op tekstgedeeltes, illustraties, enz. van een module, dan worden zij verzocht zich in verbinding te stellen met Vereniging NLT. De module is met zorg samengesteld en getest. Vereniging NLT en auteurs aanvaarden geen enkele aansprakelijkheid voor onjuistheden en/of onvolledigheden in de module. Ook aanvaarden Vereniging NLT en auteurs geen enkele aansprakelijkheid voor enige schade, voortkomend uit (het gebruik van) deze module. Niets uit deze uitgave mag worden verveelvoudigd, door middel van druk, fotokopieën, geautomatiseerde gegevensbestanden of op welke andere wijze ook zonder voorafgaande schriftelijke toestemming van Vereniging NLT.",

  preface: [
    == Titel van de module-inleiding
    Beschrijf het vraagstuk waar de leerlingen mee aan de slag gaan.
    Welke keuze moeten ze aan het einde van de module kunnen onderbouwen?

    Vertel de leerlingen hoe ze dit boekje gebruiken, wat ze nodig hebben en
    wanneer ze zelfstandig of in een groep werken.
  ],
)

= Hoofdstuktitel <hoofdstuk>
== Onderwerptitel
=== Paragraaftitel
De inhoudsopgave toont de hoofdstukken en de onderwerpen. Deze paragraaftitel
en de tussentitel hieronder blijven buiten de inhoudsopgave.

==== Tussentitel
Gebruik _nadruk_ voor een belangrijk begrip. Verwijs met een label naar een
vraag, tabel of afbeelding. Het nummer wordt automatisch bijgewerkt.

#vraag[Welke waarneming wil je verklaren?] <eerste-vraag>
#vraag[Hoe kun je je verklaring voor @eerste-vraag toetsen?]

#quote(block: true)[Een citaat staat in donkerblauw en cursief.]

== Lijsten en tabellen
==== Benodigdheden
- een meetinstrument
- een schrift en een pen

==== Werkwijze
+ Noteer de eenheid en de nauwkeurigheid van je instrument.
+ Herhaal de meting drie keer en vul @metingen in.

#figure(
  table(
    columns: (1.2fr, 1fr, 1fr, 1fr),
    table.header([Meetpunt], [Meting 1], [Meting 2], [Meting 3]),
    rijkop[Punt A], [], [], [],
    rijkop[Punt B], [], [], [],
  ),
  caption: [Resultaten van de drie metingen],
) <metingen>

= Blokken

// Kies voor elk type blok één vaste variant. De zes voorbeelden zijn onafhankelijk.
#weetje(variant: 1, titel: [Weetje])[
  De grijze achtergrond loopt aan beide kanten 15 mm door in de marge.
]
#theorie(variant: 2, titel: [Theorie met grijze rand])[
  Bij een witte achtergrond sluit een illustratie op wit papier aan op de tekst.
]
#theorie(variant: 3, titel: [Theorie in twee kolommen])[
  #naast-elkaar[
    === Gemiddelde
    Tel de meetwaarden op en deel de som door het aantal metingen.
  ][
    === Spreidingsbreedte
    Trek de kleinste meetwaarde van de grootste meetwaarde af.
  ]

  Gebruik beide uitkomsten om de meetpunten te vergelijken.
]
#opdracht(variant: 4, titel: [Opdracht met lichtgroene rand])[
  #vraag[Bereken voor elk meetpunt uit @metingen het gemiddelde.]
]
#opdracht(variant: 5)[
  #vraag[Bij welk meetpunt is de spreidingsbreedte het grootst?]
  #vraag[Wat betekent dat voor je conclusie?]
]
#blok([Let op], variant: 6)[
  Vergelijk alleen waarden die in dezelfde eenheid zijn uitgedrukt.
]

= Foto’s en illustraties

== Afbeeldingen uitlijnen
Plaats foto's naast elkaar met een smalle tussenruimte. De foto eronder
gebruikt de volle breedte van beide kolommen samen.

#figure(
  block(width: 75%, grid(
    columns: (1fr, 1fr), gutter: 8pt,
    image("src/assets/template_figures/werkbank.jpeg", width: 100%, alt: "Leerlingen aan een werkbank"),
    image("src/assets/template_figures/meetopstelling.jpeg", width: 100%, alt: "Leerlingen met een meetopstelling"),
    grid.cell(colspan: 2, image("src/assets/template_figures/onderzoek.jpeg",
      width: 100%, alt: "Een leerling onderzoekt een vloeistof")),
  )),
  kind: image,
  caption: [Leerlingen aan het werk],
) <fotos>

#vraag[Welke instrumenten herken je op @fotos?]
