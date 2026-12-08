// The FOM guidelines the template implements and the paper types it knows.
// Which guideline applies depends on the Hochschulbereich; the module's
// lecturer or the first examiner decides (docs/requirements.md). Module,
// examiner and examination-office requirements take precedence over both.
//
// Both profiles have the same fields, in the same order; the comments name
// the section of the guideline. Layout (template/lib.typ) and document
// checks (template/checks.typ) read these fields instead of comparing
// guideline names.

#let guidelines = (
  // Leitfaden zur Gestaltung wissenschaftlicher Arbeiten, Dekanate
  // Wirtschaftsinformatik und Ingenieurwesen, Version 1.4, März 2024.
  it: (
    // Citation. 2.7, 6.2: footnotes, short reference (Harvard/APA) or IEEE.
    citation-styles: (
      footnote: "styles/it-footnote.csl",
      harvard: "styles/it-harvard.csl",
      ieee: "styles/ieee-de.csl",
    ),
    // 6.2.4: AI tools in the text and in the KI-Verzeichnis.
    ai-style: "styles/it-ai.csl",
    // Title page. 5.1: layout of papers other than theses.
    title-page: "it",
    // Fields the build reports when missing: 5.1 for papers, Anhang I for
    // theses.
    title-page-fields: (
      paper: ("supervisor", "date", "place", "study-program", "student-ids"),
      thesis: ("supervisor", "date", "degree", "study-program", "student-ids"),
    ),
    // Text and footnote size per font. 5.2.2: 12 pt Times New Roman with
    // 10 pt footnotes; other fonts adjusted, "z. B. Arial in 11 pt" with
    // 9.5 pt footnotes.
    font-sizes: (
      "Times New Roman": (text: 12pt, footnote: 10pt),
      Arial: (text: 11pt, footnote: 9.5pt),
    ),
    // Sperrvermerk. 5.1, 7.2: directly after the title page, without page
    // number and TOC entry, announced on the title page.
    confidentiality: "after-title",
    // 7.2: the sample says „Die vorliegende Arbeit“.
    confidentiality-subject: [Arbeit],
    // Front matter. 3: a preface is not listed in the table of contents.
    preface-outlined: false,
    // 5.9.1: Algorithmenverzeichnis "wenn mehrere Algorithmen aufgeführt
    // werden".
    algorithm-list-min: 2,
    // Headings of lists (keys of template/i18n.typ): 5.1, 5.8, 6.2.4.
    symbols-title: "symbols",
    ai-tools-title: "ai-tools",
    // Headings. 5.2.3: bold, larger than the text, decreasing with the level
    // (sizes as multiples of the text size; the guideline's own headings are
    // 1.48, 1.27 and 1.09 times its text).
    heading-sizes: (1.4, 1.2, 1.1, 1),
    // Figures. 2.3, 5.7: figures are captioned below, everything else above.
    figure-caption: bottom,
    // Tables. 5.6, samples Tabelle 1, 2, 4: a 0.5 pt rule below the header
    // row and below the table, none above.
    table-stroke: "rules",
    // 6.2: sources of figures and tables are cited like in the text.
    source-line: false,
    // No indentation of formulas prescribed.
    formula-indent: none,
    // 6.2: long quotes indented and in italics.
    quote-italic: true,
    // Bibliography. 6.3: one alphabetical list ("Im Allgemeinen reicht es
    // aus, ein einziges Quellenverzeichnis zu erstellen"). No rule on gaps:
    // a blank line between initial letters as the general guideline asks
    // (2.6), not with numeric styles.
    bibliography-letter-groups: true,
    online-sources-section: false,
    // No hanging indent prescribed; the samples of Anhang II indent 7.5 mm.
    bibliography-indent: 7.5mm,
    // Back matter. 2.1, 5.1: bibliography, KI-Verzeichnis, appendices; 6.3:
    // "auch andere Anordnungen" are allowed (`back-matter` in main.typ).
    back-matter: ("bibliography", "source-list", "ai-tools", "appendix"),
    back-matter-fixed: false,
    // 7.2: declaration as last page, recommended for practical reasons; the
    // sample has lines for „Ort, Datum“ and „Unterschrift“.
    declaration: true,
    signature-layout: "lines",
    // Rules tested by the document checks.
    checks: (
      // 6.2.4: AI tools are named in the running text, the prompts are
      // listed in the appendix.
      ai-in-text: true,
      ai-prompt-appendix: true,
      footnote-form: false,
      keyword: false,
      chapter-introduction: false,
      text-before-figure: false,
    ),
  ),
  // Leitfaden zur formalen Gestaltung von Seminar- und Abschlussarbeiten,
  // Stand Januar 2024 (PDF revised 13.05.2026), for the programmes in its
  // Anhang 13 (Wirtschaft & Management, Gesundheit & Soziales, Recht).
  general: (
    // Citation. 3.2: Chicago-Style in footnotes or Harvard-Style in the text.
    citation-styles: (
      footnote: "styles/general-footnote.csl",
      harvard: "styles/general-harvard.csl",
    ),
    // 1.6, 2.9: AI applications with system, version and date.
    ai-style: "styles/general-ai.csl",
    // Title page. Anhang 3: left-aligned, upper part bold.
    title-page: "general",
    // 2.1, Anhang 3 and 4.
    title-page-fields: (
      paper: ("supervisor", "date", "degree", "student-ids"),
      thesis: ("supervisor", "date", "degree", "study-program", "student-ids"),
    ),
    // Text and footnote size per font. 1.2 no. 2: 12 pt Times New Roman
    // with 10 pt footnotes, "z. B. Arial in 11,5 pt" with 9.5 pt footnotes.
    font-sizes: (
      "Times New Roman": (text: 12pt, footnote: 10pt),
      Arial: (text: 11.5pt, footnote: 9.5pt),
    ),
    // Sperrvermerk. 1.1, 1.3: after the lists, with roman page number and
    // TOC entry.
    confidentiality: "before-text",
    // 1.3: the sample says „Die vorliegende Abschlussarbeit“.
    confidentiality-subject: [Abschlussarbeit],
    // Front matter. 2.2: the TOC lists every part except title page, TOC and
    // declaration.
    preface-outlined: true,
    // Algorithms are not mentioned; the list appears like the others.
    algorithm-list-min: 1,
    // 2.5: „Formel- und Symbolverzeichnis“; 2.9: „KI-Hilfsmittelverzeichnis“.
    symbols-title: "symbols-general",
    ai-tools-title: "ai-tools-general",
    // Headings. 1.2 no. 8: bold and left-aligned, no size given; the
    // guideline's own headings keep the text size.
    heading-sizes: (1, 1, 1, 1),
    // Figures. 2.3, 2.5, Anhang 5–7: captions above figures, tables and
    // formulas, left-aligned and bold (1.2 no. 8), source line "Quelle: …"
    // below.
    figure-caption: top,
    // Tables. Anhang 6: a grid of thin lines.
    table-stroke: "grid",
    source-line: true,
    // 2.5: formulas indented by 1 cm and set off by double line spacing.
    formula-indent: 1cm,
    // 3.1: long quotes single-spaced; letters reproduced exactly.
    quote-italic: false,
    // Bibliography. 2.6: blank line between initial letters,
    // "Internetquellen" at the end.
    bibliography-letter-groups: true,
    online-sources-section: true,
    // 2.6: hanging indent of 1 cm.
    bibliography-indent: 1cm,
    // Back matter. 1.1: appendix before the bibliography,
    // KI-Hilfsmittelverzeichnis last.
    back-matter: ("appendix", "bibliography", "source-list", "ai-tools"),
    back-matter-fixed: true,
    // 2.10: declaration not attached, confirmed at registration and upload;
    // Anhang 8 places „Ort, Datum“ and „Unterschrift“ without lines.
    declaration: false,
    signature-layout: "labels",
    // Rules tested by the document checks.
    checks: (
      // 1.6: AI applications are cited like sources.
      ai-in-text: false,
      ai-prompt-appendix: false,
      // 3.2: footnotes start with a capital letter and end with a period,
      // several sources in one footnote are in chronological order.
      footnote-form: true,
      // 3.2: footnote citations name a Stichwort (BibLaTeX `shorttitle`).
      keyword: true,
      // 1.1, footnote 2: a short introduction before the first subsection.
      chapter-introduction: true,
      // 2.3: a section does not start with a figure.
      text-before-figure: true,
    ),
  ),
)

// Paper types (RPO Bachelor § 15, § 30; FPO Informatik Anlage 1): label on
// the title page, whether it is a thesis (title page after IT Anhang I and
// general Anhang 4, one author) and the default scope. Scope, deadline and
// further parts otherwise come from the module description.
#let paper-types = (
  projektarbeit: (de: [Projektarbeit], en: [Project Report], thesis: false),
  kleine-seminararbeit: (
    de: [Seminararbeit],
    en: [Seminar Paper],
    thesis: false,
  ),
  grosse-seminararbeit: (
    de: [Seminararbeit],
    en: [Seminar Paper],
    thesis: false,
  ),
  hausarbeit: (de: [Hausarbeit], en: [Term Paper], thesis: false),
  expose: (de: [Exposé], en: [Exposé], thesis: false),
  // RPO Bachelor (Studienstart ab WS23, Fassung 01.03.2026) § 30: "in der
  // Regel 6.000 bis 12.000 Wörtern", for theses registered after 01.03.2026.
  bachelor-thesis: (
    de: [Bachelor-Thesis],
    en: [Bachelor Thesis],
    thesis: true,
    word-limit: (6000, 12000),
  ),
  master-thesis: (de: [Master-Thesis], en: [Master Thesis], thesis: true),
)

