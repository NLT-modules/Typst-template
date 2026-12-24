#import "layout/cover.typ": cover_page
#import "layout/titlepage.typ": title_page
#import "layout/frontmatter.typ": render_frontmatter, default_frontmatter_order
#import "layout/bibliography.typ": render_bibliography
#import "assets/assets.typ": resolve_logo_for_layout

#import "layout/omslag.typ": voorkant, achterkant
#import "layout/huisstijl.typ": basisstijl, paginanummer, vraag, theorie, opdracht, weetje, blok, naast-elkaar, rijkop
#import "layout/nummering.typ": nummering

// MyST geeft de waarden door vanuit template.typ. Zonder MyST zijn dezelfde
// onderdelen als Typst-functies te gebruiken met #import "src/main.typ": *.
#let nlt_template(
  // Algemene modulegegevens.
  title: "NLT-lesmodule",
  subtitle: none,
  authors: (),
  isbn: none,
  contributors: (),
  affiliation_catalog: (),
  affiliations: (),
  date: none,
  doi: none,
  document_license: none,
  keywords: (),

  thesis_degree: none,
  thesis_program: none,
  thesis_track: none,
  thesis_faculty: none,
  thesis_institution: none,
  thesis_defense_date: none,

  // Optioneel voorwerk.
  abstract: none,
  preface: none,
  acknowledgements: none,
  dedication: none,
  colophon: none,

  // Pagina-indeling.
  paper_size: "a4",
  margin_top_cm: 2.54cm,
  margin_bottom_cm: 2.54cm,
  margin_left_cm: 2.54cm,
  margin_right_cm: 2.54cm,

  // Open Sans wordt alleen via het systeem gebruikt. De overige fonts zitten in Typst.
  font_body: ("Open Sans", "Libertinus Serif"),
  font_mono: "DejaVu Sans Mono",
  font_math: "New Computer Modern Math",
  font_size_pt: 11pt,
  line_spacing_em: 0em,

  logo: "src/assets/brand_assets/nlt.png",

  show_cover_full: true,
  show_back_cover: true,
  show_title_page: false,
  show_contributor_affiliations: true,
  frontmatter_order: default_frontmatter_order,
  show_toc: true,
  show_list_of_figures: false,
  show_list_of_tables: false,
  toc_depth: 2,
  show_verso_blank_page_statement: false,
  verso_blank_page_statement: "Deze pagina is bewust leeg gelaten.",

  // Omslag.
  cover_page_variant: "nlt",
  module_classes: none,
  cover_partner_logo: none,
  show_cover_subtitle: true,
  cover_background_image: auto,
  cover_graphical_appearance: "white-on-dark",
  cover_graphical_alignment: "left",
  cover_logo_alignment: "left",
  cover_title_text_color: none,
  cover_bottom_text_color: none,
  cover_title_weight: "regular",
  cover_subtitle_weight: "regular",
  cover_author_weight: "regular",
  cover_author_style: "normal",
  cover_title_font: auto,
  cover_title_box_color: none,
  cover_title_box_text: none,
  cover_title_box_opacity_pct: 55,
  show_cover_bottom_ribbon: false,
  cover_bottom_ribbon_color: none,
  cover_bottom_ribbon_opacity_pct: 55,
  cover_logo_variant: none,
  cover_logo_width: 2cm,
  cover_footer_bar: false,
  cover_footer_bar_height: 2cm,
  cover_logo_white: "src/assets/brand_assets/international-logo_white_rgb.svg",
  cover_logo_black: "src/assets/brand_assets/international-logo_black_rgb.svg",
  cover_logo_text: none,
  cover_bottom_block_dy_cm: -1.5cm,

  // Optionele extra titelpagina.
  title_page_variant: "formal",
  title_page_basic_title_alignment: "left",
  title_page_basic_table_alignment: "left",
  title_page_logo_alignment: "center",
  title_page_formal_statement: none,
  title_page_title_font: auto,
  logo_titlepage_width: 3.9cm,

  // Colofon.
  show_colophon_publication_info: true,
  show_colophon_cover_description: false,
  colophon_cover_description: none,
  show_colophon_confidentiality_statement: false,
  colophon_confidentiality_statement: "Deze module is vertrouwelijk.",
  colophon_printer: none,
  colophon_publisher: none,
  colophon_copyright: none,
  colophon_custom_text: none,
  colophon_company_logo: none,
  show_colophon_watermark: false,

  // Bronnen.
  bibliography_file: none,
  show_bibliography: true,
  bibliography_title: "Bronnen",
  bibliography_style: "chicago-author-date",
  bibliography_numbered_heading: false,
  body,
) = {
  set document(title: title, author: authors, keywords: keywords)
  set page(
    paper: paper_size, numbering: "1", footer: none, footer-descent: 8pt,
    margin: (top: margin_top_cm, bottom: margin_bottom_cm,
             left: margin_left_cm, right: margin_right_cm),
  )
  show: inhoud => basisstijl(inhoud, font_body, font_size_pt, line_spacing_em, font_mono, font_math)

  if show_cover_full and cover_page_variant == "nlt" {
    let regel = if module_classes != none {
      "NLT lesmodule voor " + module_classes
    } else if subtitle != none { subtitle } else { "NLT lesmodule" }
    voorkant(
      title,
      ondertitel: if show_cover_subtitle { regel },
      foto: if cover_background_image == auto { "src/assets/template_figures/onderzoek.jpeg" }
            else { cover_background_image },
      logo: logo,
      partner: cover_partner_logo,
    )
  } else if show_cover_full {
    cover_page(
      title,
      subtitle: subtitle,
      authors: authors,
      variant: cover_page_variant,
      image_path: if cover_background_image == auto { "src/assets/template_figures/defaultcover.jpg" } else { cover_background_image },
      graphical_appearance: cover_graphical_appearance,
      title_text_color: cover_title_text_color,
      bottom_text_color: cover_bottom_text_color,
      title_box_color: cover_title_box_color,
      title_box_opacity_pct: cover_title_box_opacity_pct,
      title_weight: cover_title_weight,
      cover_title_font: if cover_title_font == auto { font_body } else { cover_title_font },
      subtitle_weight: cover_subtitle_weight,
      author_weight: cover_author_weight,
      author_style: cover_author_style,
      show_subtitle: show_cover_subtitle,
      page_alignment: cover_graphical_alignment,
      cover_logo_alignment: cover_logo_alignment,
      title_box_text: cover_title_box_text,
      logo_text: cover_logo_text,
      show_bottom_ribbon: show_cover_bottom_ribbon,
      bottom_ribbon_color: cover_bottom_ribbon_color,
      bottom_ribbon_opacity_pct: cover_bottom_ribbon_opacity_pct,
      logo_variant: cover_logo_variant,
      cover_logo_width: cover_logo_width,
      cover_footer_bar: cover_footer_bar,
      cover_footer_bar_height: cover_footer_bar_height,
      logo_white: cover_logo_white,
      logo_black: cover_logo_black,
      bottom_block_dy: cover_bottom_block_dy_cm,
      logo: resolve_logo_for_layout(logo),
    )
  }

  if show_title_page {
    title_page(
      title,
      title_page_title_font: if title_page_title_font == auto { font_body } else { title_page_title_font },
      subtitle: subtitle,
      authors: authors,
      isbn: isbn,
      doi: doi,
      affiliations: affiliations,
      degree: thesis_degree,
      program: thesis_program,
      track: thesis_track,
      faculty: thesis_faculty,
      institution: thesis_institution,
      defense_date: thesis_defense_date,
      contributors: contributors,
      affiliation_catalog: affiliation_catalog,
      show_contributor_affiliations: show_contributor_affiliations,
      logo: resolve_logo_for_layout(logo),
      variant: title_page_variant,
      basic_title_alignment: title_page_basic_title_alignment,
      basic_table_alignment: title_page_basic_table_alignment,
      logo_alignment: title_page_logo_alignment,
      logo_titlepage_width: logo_titlepage_width,
      start_on_new_page: show_cover_full,
      formal_statement: title_page_formal_statement,
    )
  }

  // Voorwerk en inhoudsopgave.
  render_frontmatter(
    abstract: abstract,
    keywords: keywords,
    preface: preface,
    acknowledgements: acknowledgements,
    dedication: dedication,
    colophon: colophon,
    publication: (
      authors: authors,
      publication_date: date,
      doi: doi,
      isbn: isbn,
      document_license: document_license,
      cover_description: colophon_cover_description,
      printer: colophon_printer,
      publisher: colophon_publisher,
      copyright: colophon_copyright,
      custom_text: colophon_custom_text,
      company_logo: resolve_logo_for_layout(colophon_company_logo),
      show_publication_info: show_colophon_publication_info,
      show_cover_description: show_colophon_cover_description,
      show_confidentiality_statement: show_colophon_confidentiality_statement,
      confidentiality_statement: colophon_confidentiality_statement,
      show_watermark: show_colophon_watermark,
    ),
    frontmatter_order: frontmatter_order,
    show_toc: show_toc,
    show_list_of_figures: show_list_of_figures,
    show_list_of_tables: show_list_of_tables,
    toc_depth: toc_depth,
  )

  // Tel vanaf de voorkant door, ook als het voorwerk meer pagina’s beslaat.
  set page(footer: paginanummer)
  if show_verso_blank_page_statement {
    context if calc.even(here().page()) {
      align(center + horizon, text(9pt, verso_blank_page_statement))
      pagebreak()
    }
  }
  nummering(body)
  render_bibliography(
    bibliography_file: bibliography_file,
    show_bibliography: show_bibliography,
    bibliography_title: bibliography_title,
    bibliography_style: bibliography_style,
    bibliography_numbered_heading: bibliography_numbered_heading,
  )

  if show_back_cover { achterkant() }
}

// Bestaande Typst-projecten kunnen hun oude import blijven gebruiken.
#let thesis_template = nlt_template
