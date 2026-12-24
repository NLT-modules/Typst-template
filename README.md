# NLT-lesmodule voor leerlingen

Deze template volgt de opmaak van *NLT module template leerling.docx*. Kies één van de twee ingangen.

| Werkwijze | Begin hier | Uitvoer |
| --- | --- | --- |
| Direct in Typst | [leerling.typ](leerling.typ) | Invulmodel met colofon, voorwoord, blokken en fotovoorbeeld |
| Markdown met MyST | [example/myst.yml](example/myst.yml) | Uitgewerkte voorbeeldmodule *Water onder de loep* |

## Direct in Typst

Open de projectmap in een Typst-editor en kies `leerling.typ` als hoofdbestand. Lokaal kan het ook met dit commando in de projectmap.

```sh
typst compile leerling.typ
```

Pas bovenaan de moduletitel en de klassen aan. Vul de gegevens tussen vierkante haken in het colofon in. Controleer de certificering en de rechtenverklaring voor je de module publiceert. De teksten in het invulmodel zijn gebaseerd op het aangeleverde Word-bestand.

Geef een eigen foto en desgewenst een tweede logo op met `cover_background_image` en `cover_partner_logo`. Gebruik voor deze opties paden vanaf de projectmap, bijvoorbeeld `"foto/omslag.jpg"`. De foto vult het vaste beeldvak. Een liggend beeld met een breedte-hoogteverhouding van ongeveer 1,65 past het beste.

## Met MyST

Open de map `example` en bouw de PDF.

```sh
cd example
myst build --typst
```

Het resultaat staat in `example/exports/nlt-leerling.pdf`. Gebruik `myst.yml` voor de titel en hoofdstukvolgorde, `people.yml` voor auteurs, `options.yml` voor de klassen en `nlt_template.yml` voor de PDF-instellingen. Het colofon en het voorwoord staan in `content/parts`. Voor een bestaand MyST-project kun je [typst_export.yml](typst_export.yml) opnemen via `extends`. Pas het pad bij `template` aan naar de map waarin `template.yml` staat.

**Een nieuw MyST-hoofdstuk** begint met een titel. Zet het volgende fragment direct eronder. MyST 1.12 geeft elk hoofdstuk een eigen Typst-bestand. De regel zorgt dat de tabellen, vragen en blokken van dat hoofdstuk de NLT-opmaak gebruiken.

````md
# Hoofdstuktitel

```{raw:typst}
#import "src/myst.typ": *
```

## Onderwerp

:::{exercise}
:label: vraag-doorzicht

Wat vertelt het doorzicht je over het water?
:::

Vergelijk je antwoord op @vraag-doorzicht met dat van een klasgenoot.
````

Zie [onderzoek.md](example/content/chapters/onderzoek.md) voor een figuur en een theorieblok, en [metingen.md](example/content/chapters/metingen.md) voor een tabel en twee vragen in één opdracht. MyST kan bij de eerste export van een Markdown-tabel het Typst-pakket `tablex` ophalen.

## Stijlen gebruiken

De inhoudsopgave toont standaard kopniveau 1 en 2. Hoofdstukken beginnen op een nieuwe pagina. Verwijzingen volgen de nummering per hoofdstuk. De paginanummers staan aan de buitenzijde van de spread. De achterkant staat op een even pagina met alleen het NLT-beeldmerk.

| Element | Typst | MyST |
| --- | --- | --- |
| Hoofdstuk, onderwerp, paragraaf, tussentitel | `=` t/m `====` | `#` t/m `####` |
| Vraag met label | `#vraag[Leg uit.] <v1>` | `{exercise}` met `:label: v1` |
| Verwijzing | `@v1` | `@v1` |
| Theorie | `#theorie[...]` | `{note}` |
| Opdracht | `#opdracht[...]` | `{important}` |
| Weetje | `#weetje[...]` | `{tip}` |
| Aanwijzing of waarschuwing | `#blok([Let op], variant: 6)[...]` | `{hint}` of `{warning}` |
| Citaat | `#quote(block: true)[...]` | `>` |
| Twee kolommen in een blok | `#naast-elkaar[...][...]` | Via `{raw:typst}` |

De zes blokvarianten staan naast elkaar in de bron van `leerling.typ`. Varianten 1 en 3 hebben een grijs of lichtgroen vlak. Varianten 2, 4, 5 en 6 hebben een witte achtergrond en een grijze, lichtgroene, groene of oranje rand. Gebruik bijvoorbeeld `#theorie(titel: [Licht], variant: 4)[...]`. Een bloktitel verschijnt niet in de inhoudsopgave.

## Lettertypen en controle

De template gebruikt Open Sans als het al beschikbaar is. Er is geen lettertype-installatie, fontmap of omgevingsvariabele nodig. Zonder Open Sans meldt Typst een waarschuwing en gebruikt het de meegeleverde Libertinus Serif. Daardoor kunnen regels anders afbreken. Je kunt in dat geval ook expliciet `font_body: "Libertinus Serif"` instellen. Formules en code gebruiken de ingebouwde New Computer Modern Math en DejaVu Sans Mono.

Getest met Typst 0.15.1 en MyST 1.12.0. Met PyMuPDF kun je vanuit de projectmap `python tests/check.py` uitvoeren. De test bouwt het invulmodel met en zonder systeemlettertypen en de MyST-voorbeeldmodule. Hij controleert onder meer de paginavolgorde, kopkleuren, verwijzingen en vraagnummers.

De foto's en het NLT-logo komen uit de Word-template. De vectorvormen van het kiemplantje zijn overgenomen uit hetzelfde document.
