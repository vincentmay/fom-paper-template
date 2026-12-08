// Elements for the manuscript and the settings in main.typ. Each one adapts
// to the guideline and citation style of the document (`paper`).

#import "bibliography.typ": document-bibliography
#import "guidelines.typ": guidelines
#import "i18n.typ": terms
#import "util.typ": settings

/// Places the bibliography of `bibliography` (main.typ) here instead of in
/// the back matter, for module templates that make it a section of a
/// chapter, e.g. „2.4 Literatur“ in the project template of the KI module
/// (module requirements take precedence, IT guideline 7.1). The heading is
/// written in the text:
///
/// ```typ
/// == Literatur
/// #bibliography-here()
/// ```
#let bibliography-here() = [
  #metadata(none) <bibliography-here>
  #document-bibliography()
]

/// Source of a figure, table, listing or formula, written at the end of the
/// caption. It is omitted from the lists of figures and tables and printed
/// as the guideline and citation style require:
/// - IT guideline (6.2), footnote citation: as a footnote after the caption,
///   `caption-source[In Anlehnung an @key[S.~12].]`;
/// - IT guideline, Harvard: in parentheses after the caption,
///   `caption-source[in Anlehnung an @key[S.~12]]`; IEEE: after the caption;
/// - general guideline (2.3): as a line "Quelle: …" below the figure,
///   `caption-source[In Anlehnung an @key[S.~12]]` or
///   `caption-source[Eigene Darstellung]`.
/// The metadata keeps the text for the document checks.
#let caption-source(body) = [#[#metadata(body)#context {
    let s = settings.get()
    if s == none or guidelines.at(s.guideline).source-line {
      body
    } else if s.citation-style == "footnote" {
      footnote(body)
    } else if s.citation-style == "harvard" [(#body)] else { body }
  }] <caption-source>]

/// Names the authors of a section in group work, where individual
/// contributions must be identifiable (RPO Bachelor § 19). Place it directly
/// below a heading.
#let authored-by(..names) = context block(above: 0pt, {
  let prefix = terms.at(text.lang).authored-by
  [#metadata(names.pos()) <authored-by>]
  text(size: 0.9em, style: "italic")[#prefix: #names.pos().join(", ")]
})

/// Places content on a page of its own without margins, header or page
/// number, for example a signed declaration form or the title page that the
/// FOM provides for theses. Images are scaled to fit the whole A4 page; PDF
/// files must be converted with scripts/pdf-to-svg first.
///
/// ```typ
/// declaration: full-page(image("private/declaration.svg")),
/// ```
#let full-page(body) = page(margin: 0pt, header: none, numbering: none, {
  set image(width: 100%, height: 100%, fit: "contain")
  body
})

/// Place/date and signature below a declaration or confidentiality notice,
/// in the layout of the guidelines' samples (docs/requirements.md, Measured
/// layout). All arguments are optional: without them the space stays empty
/// for a handwritten signature on the printout. `name` is printed below the
/// signature label, e.g. in group work. `labels` are the two labels; `auto`
/// gives „(Ort, Datum)“ and „(Eigenhändige Unterschrift)“. `layout`:
/// - `"lines"`: IT guideline 7.2, two lines (0–48.5 mm and 49.4–103.7 mm)
///   20.6 mm below the last text line, the labels 8.3 mm below them;
/// - `"labels"`: general guideline Anhang 8, the labels without lines at
///   5 mm and 98 mm, 28.2 mm below the last text line;
/// - `"inline"`: Sperrvermerk samples (IT 7.2, general 1.3), both labels on
///   one line 16.3 mm below the text;
/// - `auto`: `"lines"` or `"labels"` by the guideline.
/// A signature image does not make the PDF cryptographically signed.
///
/// ```typ
/// #signature-lines(place-date: [Musterstadt, 23.10.2026],
///   signature: image("private/signature.png", height: 1.2cm))
/// ```
#let signature-lines(
  place-date: none,
  signature: none,
  name: none,
  labels: auto,
  layout: auto,
) = context {
  let t = terms.at(text.lang)
  let (place-label, signature-label) = if labels == auto {
    (t.place-date, t.signature)
  } else { labels }
  let s = settings.get()
  let layout = if layout != auto { layout } else if s == none { "lines" } else {
    guidelines.at(s.guideline).signature-layout
  }
  // Word's line box (template/lib.typ): baseline 0.934 em below the top,
  // 0.791 em of a 1.5-spaced line below it.
  set text(top-edge: 0.934em, bottom-edge: -0.216em)
  let below-text = 0.791em.to-absolute()
  let label-ascent = 0.934em.to-absolute()
  let signature-label = if name == none { signature-label } else [
    #signature-label \ #name
  ]
  // The space above the lines or labels holds place, date and signature;
  // it grows when they need more than the sample's distance leaves.
  let filled = (place-date, signature).filter(x => x != none)
  let needed = filled.map(x => measure(x).height).fold(0pt, calc.max)
  let field(x, width, body) = std.place(top + left, dx: x, box(
    width: width,
    height: 100%,
    align(bottom + left, body),
  ))
  if layout == "lines" {
    let area = calc.max(14mm, needed + 1mm)
    let above = calc.max(20.57mm - area - below-text, 6pt)
    block(above: above, below: 0pt, width: 100%, height: area, {
      field(0mm, 48.5mm, place-date)
      field(49.4mm, 54.3mm, signature)
    })
    block(above: 0pt, below: 0pt, width: 100%, height: 8.3mm + 0.216em, {
      std.place(top + left, line(length: 48.5mm, stroke: 0.5pt))
      std.place(top + left, dx: 49.4mm, line(length: 54.3mm, stroke: 0.5pt))
      std.place(top + left, dy: 8.3mm - label-ascent, place-label)
      std.place(top + left, dx: 50mm, dy: 8.3mm - label-ascent, signature-label)
    })
  } else if layout == "labels" {
    let area = calc.max(14mm, needed + 1mm)
    let above = calc.max(28.23mm - area - below-text, 6pt)
    block(above: above, below: 0pt, width: 100%, height: area, {
      field(4.99mm, 90mm, place-date)
      field(98.14mm, 50mm, signature)
    })
    block(above: 0pt, below: 0pt, width: 100%, {
      std.place(top + left, dx: 4.99mm, dy: -label-ascent, place-label)
      std.place(top + left, dx: 98.14mm, dy: -label-ascent, signature-label)
      v(0.216em)
    })
  } else {
    // Both labels on one line, place/date and signature above them.
    let gap = measure[#place-label ].width
    let area = calc.max(16.34mm - below-text - label-ascent, needed + 1mm)
    block(above: 0pt, below: 0pt, width: 100%, height: area, {
      field(0mm, gap, place-date)
      field(gap, 100% - gap, signature)
    })
    block(above: 0pt, below: 0pt)[#place-label #signature-label]
  }
}

/// The declaration of independent work ("Eigenständigkeitserklärung") in the
/// wording of the FOM: IT guideline 7.2 (March 2024, version 1.4), identical
/// to the general guideline (Anhang 8) and to the declaration confirmed at
/// exam registration in the online campus. Below it the lines „Ort, Datum“
/// and „Unterschrift“ as printed there. It is the default last page with the
/// IT guideline; the general guideline does not attach it (2.10). Call it
/// directly to fill in place and date or a signature image (arguments as in
/// `signature-lines`). The wording stays German in every document language
/// and must not be changed; if the examination office prescribes another
/// wording or form, use that instead.
///
/// ```typ
/// declaration: fom-declaration(place-date: [Musterstadt, 23.10.2026]),
/// ```
#let fom-declaration(place-date: none, signature: none, name: none) = {
  set text(lang: "de", region: "DE")
  heading(numbering: none, outlined: false)[Eigenständigkeitserklärung]
  [
    Hiermit versichere ich, dass ich die angemeldete Prüfungsleistung in allen Teilen eigenständig ohne Hilfe von Dritten anfertigen und keine anderen als die in der Prüfungsleistung angegebenen Quellen und zugelassenen Hilfsmittel verwenden werde. Sämtliche wörtlichen und sinngemäßen Übernahmen inklusive KI-generierter Inhalte werde ich kenntlich machen.

    Diese Prüfungsleistung hat zum Zeitpunkt der Abgabe weder in gleicher noch in ähnlicher Form, auch nicht auszugsweise, bereits einer Prüfungsbehörde zur Prüfung vorgelegen; hiervon ausgenommen sind Prüfungsleistungen, für die in der Modulbeschreibung ausdrücklich andere Regelungen festgelegt sind.

    Mir ist bekannt, dass die Zuwiderhandlung gegen den Inhalt dieser Erklärung einen Täuschungsversuch darstellt, der das Nichtbestehen der Prüfung zur Folge hat und daneben strafrechtlich gem. § 156 StGB verfolgt werden kann. Darüber hinaus ist mir bekannt, dass ich bei schwerwiegender Täuschung exmatrikuliert und mit einer Geldbuße bis zu 50.000 EUR nach der für mich gültigen Rahmenprüfungsordnung belegt werden kann.

    Ich erkläre mich damit einverstanden, dass diese Prüfungsleistung zwecks Plagiatsprüfung auf die Server externer Anbieter hochgeladen werden darf. Die Plagiatsprüfung stellt keine Zurverfügungstellung für die Öffentlichkeit dar.
  ]
  signature-lines(
    place-date: place-date,
    signature: signature,
    name: name,
    labels: (terms.de.declaration-place-date, terms.de.declaration-signature),
  )
}

/// The confidentiality notice ("Sperrvermerk") in the wording of the sample
/// in the guidelines (IT 7.2, general 1.3; English: "Confidentiality
/// Clause"), with „(Ort, Datum) (Eigenhändige Unterschrift)“ below it. The
/// template adds the heading and places it as the guideline requires. Agree
/// on it with the supervisor and the company first; the signature is needed
/// on the uploaded PDF unless a signed paper copy is handed in (general 1.3,
/// footnote 21).
///
/// ```typ
/// confidentiality-notice: fom-confidentiality-notice(),
/// ```
#let fom-confidentiality-notice(
  place-date: none,
  signature: none,
  name: none,
) = context {
  let s = settings.get()
  let subject = if s == none { [Arbeit] } else {
    guidelines.at(s.guideline).confidentiality-subject
  }
  if text.lang == "en" [
    The following assignment contains confidential data relating to internal company matters of the company named in the assignment. Therefore, the publication of the thesis is not permitted. Outside the university, the thesis may only be published with the prior written consent of the company.
  ] else [
    Die vorliegende #subject enthält unternehmensinterne Daten des in der Arbeit genannten Unternehmens. Aus diesem Grund ist die Veröffentlichung der Arbeit nicht erlaubt. Die Arbeit darf außerhalb der Hochschule nur mit der ausdrücklichen Genehmigung des Unternehmens veröffentlicht werden.
  ]
  signature-lines(
    place-date: place-date,
    signature: signature,
    name: name,
    layout: "inline",
  )
}
