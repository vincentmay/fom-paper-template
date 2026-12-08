// FOM paper template: page layout, typography, front and back matter.
// Manuscript content and project settings live outside this directory
// (see main.typ). The layout follows the FOM guideline selected with
// `guideline` (template/guidelines.typ, docs/requirements.md); module,
// examiner and examination-office requirements take precedence.
//
// main.typ and the chapters import everything from this file: `paper` and
// the elements of template/components.typ.

#import "@preview/glossarium:0.5.10": (
  make-glossary, print-glossary, register-glossary,
)
#import "@preview/wordometer:0.1.6": word-count-of
#import "bibliography.typ": (
  bibliography-data, document-bibliography, read-entries, render-bibliography,
)
#import "components.typ": (
  authored-by, bibliography-here, caption-source, fom-confidentiality-notice,
  fom-declaration, full-page, signature-lines,
)
#import "guidelines.typ": guidelines, paper-types
#import "i18n.typ": terms
#import "title-page.typ": title-page as _title-page
#import "util.typ": (
  find-labeled, plain-text, settings, trim-space, with-title-row,
)

// Kinds of figures that get their own list in the front matter.
#let _figure-lists = (
  (key: "figures", kind: image),
  (key: "tables", kind: table),
  (key: "listings", kind: raw),
  (key: "algorithms", kind: "algorithm"),
)

// Appendix numbering: level-1 headings become "Anhang I", "Anhang II", ...
// with capital roman numerals (IT guideline 5.1, general guideline 2.8).
#let _appendix(body, t) = {
  counter(heading).update(0)
  set heading(
    numbering: (..n) => numbering("I.1", ..n),
    supplement: t.appendix,
  )
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block[#t.appendix #counter(heading).display(): #it.body]
  }
  body
}

// Number of references (@key) in the counted text, outside footnotes,
// figures and text marked <no-wc>; wordometer skips references, but each
// prints at least one word.
#let _count-refs(it) = {
  if type(it) == array { return it.map(_count-refs).sum(default: 0) }
  if type(it) != content { return 0 }
  if it.func() in (footnote, figure, math.equation, raw) { return 0 }
  if it.at("label", default: none) == <no-wc> { return 0 }
  if it.func() == ref { return 1 }
  it.fields().values().map(_count-refs).sum(default: 0)
}

// Abbreviation and symbol list layout: short form and meaning in two columns.
#let _print-list-entry(entry) = grid(
  columns: (5em, 1fr),
  column-gutter: 1em,
  entry.short, entry.long,
)

/// Main template function. Apply with `#show: paper.with(..)` in main.typ;
/// main.typ lists every setting with its allowed values.
#let paper(
  // Guideline of the Hochschulbereich: "it" or "general".
  guideline: "it",
  // One of the keys of `paper-types` in template/guidelines.typ.
  paper-type: none,
  // Allowed styles depend on the guideline; `auto` is "footnote". A
  // root-relative CSL path is only for a style prescribed by the module.
  citation-style: auto,
  // Title page
  title: none,
  subtitle: none,
  document-type: auto,
  university: [FOM Hochschule für Oekonomie & Management],
  study-center: none,
  study-program: none,
  course: none,
  degree: none,
  semester: none,
  authors: (),
  supervisor: none,
  date: none,
  place: none,
  details: (),
  logo: none,
  title-page: auto,
  // Optional pages
  confidentiality-notice: none,
  preface: none,
  declaration: auto,
  // Abbreviations: array of glossarium entries (key, short, long)
  abbreviations: (),
  // Glossary (IT guideline 5.1): array of entries (key, short, description)
  glossary: (),
  // Formula symbols: array of (symbol, meaning) pairs, listed as given
  symbols: (),
  // Back matter: root-relative paths of .bib files and appendix content
  bibliography: none,
  source-list: none,
  ai-tools: none,
  appendix: none,
  // Order of the back matter; `auto` is the guideline's order. Only the IT
  // guideline allows another one (6.3).
  back-matter: auto,
  // Scope of the text part in words, (min, max); `auto` from paper-type.
  word-limit: auto,
  // Typography and layout
  lang: "de",
  region: "DE",
  // "Times New Roman" or "Arial"; sizes `auto` are the guideline's sizes for
  // the font (`font-sizes` in template/guidelines.typ).
  font: "Times New Roman",
  font-size: auto,
  footnote-size: auto,
  code-size: 10pt,
  // Baseline distance in the text as a multiple of 12 pt, the reference size
  // of both guidelines: fonts set smaller keep about 37 lines per page.
  line-spacing: 1.5,
  margin: (top: 4cm, bottom: 2cm, left: 4cm, right: 2cm),
  two-sided: false,
  chapter-pagebreak: true,
  // Details of the look of two submitted LaTeX papers. Each is off by
  // default because the FOM samples show otherwise (docs/user-guide.de.md):
  // a rule below the page number, bold chapter entries without dot leaders
  // in the table of contents, captions in a smaller size with a bold label
  // (IT only) and author names in italics (IT only).
  header-rule: false,
  toc-bold-chapters: false,
  small-captions: false,
  italic-authors: false,
  body,
) = {
  assert(
    lang in terms,
    message: "unsupported lang '"
      + lang
      + "', use one of: "
      + terms.keys().join(", "),
  )
  assert(
    guideline in guidelines,
    message: "set `guideline` to one of: " + guidelines.keys().join(", "),
  )
  assert(
    paper-type in paper-types,
    message: "set `paper-type` to one of: " + paper-types.keys().join(", "),
  )
  assert(authors.len() > 0, message: "set at least one entry in `authors`")
  let g = guidelines.at(guideline)
  let kind = paper-types.at(paper-type)
  // RPO Bachelor § 19: theses are excluded from group work.
  assert(
    not kind.thesis or authors.len() == 1,
    message: "a thesis has exactly one author (RPO § 19)",
  )
  let style-name = if citation-style == auto { "footnote" } else {
    citation-style
  }
  assert(
    style-name in g.citation-styles or style-name.ends-with(".csl"),
    message: "citation-style '"
      + style-name
      + "' is not allowed by the "
      + guideline
      + " guideline; use one of: "
      + g.citation-styles.keys().join(", "),
  )
  let t = terms.at(lang)
  let word-limit = if word-limit == auto {
    kind.at("word-limit", default: none)
  } else { word-limit }
  // IT guideline 5.2.2, general guideline 1.2 no. 2: other fonts than Times
  // New Roman are set in an adjusted size, e.g. Arial 11 pt (IT) or 11.5 pt
  // (general), footnotes 9.5 pt.
  let sizes = g.font-sizes.at(
    if type(font) == array { font.first() } else { font },
    default: none,
  )
  assert(
    sizes != none or (font-size != auto and footnote-size != auto),
    message: "the "
      + guideline
      + " guideline names sizes for "
      + g.font-sizes.keys().join(" and ")
      + "; set font-size and footnote-size for other fonts",
  )
  let font-size = if font-size == auto { sizes.text } else { font-size }
  let footnote-size = if footnote-size == auto { sizes.footnote } else {
    footnote-size
  }
  // The general guideline sets captions bold in the text size (1.2 no. 8)
  // and author names in italics (2.6, 3.2) already.
  assert(
    not (small-captions and g.source-line),
    message: "small-captions is not allowed with the general guideline: captions are bold in the text size (1.2 no. 8)",
  )
  assert(
    not (italic-authors and g.source-line),
    message: "italic-authors is for the IT guideline; the general guideline's styles set authors in italics already",
  )
  let back-matter = if back-matter == auto { g.back-matter } else {
    assert(
      not g.back-matter-fixed,
      message: "the "
        + guideline
        + " guideline prescribes the order of the back matter; remove `back-matter`",
    )
    assert(
      back-matter.sorted() == g.back-matter.sorted(),
      message: "list each of "
        + g.back-matter.join(", ")
        + " once in `back-matter`",
    )
    back-matter
  }
  // Both guidelines give Word's paragraph settings (docs/requirements.md,
  // Measured layout). A single line of Times New Roman or Arial is 1.15 em
  // high with the baseline 0.934 em below its top; „1,5-zeilig“ adds half a
  // line below every line. Each line box spans the whole line, so
  // paragraphs, headings and captions only add their spacing before and
  // after, and Typst keeps the larger of two adjacent spacings, like Word.
  let single-line = 1.15em
  let ascent = 0.934em
  let line-box(spacing) = (
    top-edge: ascent,
    bottom-edge: ascent - spacing * single-line,
  )
  let single = line-box(1)
  let paragraph-gap = 6pt
  let heading-gap = 12pt
  // One line of the text, 20.7 pt for 12 pt at 1.5 lines.
  let text-line = line-spacing * 1.15 * font-size

  // Citation styles (docs/decisions.md). IEEE in English uses Typst's style.
  let style = if style-name in g.citation-styles {
    if style-name == "ieee" and lang != "de" { "ieee" } else {
      read(g.citation-styles.at(style-name), encoding: none)
    }
  } else { style-name }
  // Option `italic-authors`: author names in italics in citations and
  // bibliography, as in the general guideline's styles.
  let style = if italic-authors and type(style) == bytes {
    let source = str(style)
    for name in ("author-short", "author-full", "author-family") {
      source = source.replace(
        "<text macro=\"" + name + "\"/>",
        "<text macro=\"" + name + "\" font-style=\"italic\"/>",
      )
    }
    bytes(source)
  } else { style }
  let ai-style = read(g.ai-style, encoding: none)
  if bibliography != none {
    bibliography-data.update((
      paths: bibliography,
      style: style,
      letter-groups: g.bibliography-letter-groups,
      online-title: if g.online-sources-section { t.online-sources },
      // A blank line at 1.5-fold spacing between initial letters (general
      // guideline 2.6, Anhang 12), each line followed by 6 pt.
      group-gap: paragraph-gap + text-line + paragraph-gap,
      // „Internetquellen“ 15.79 mm below the last entry at 12 pt (Anhang 12).
      title-gap: (15.79mm / 12pt - 1.15) * font-size,
    ))
  }

  // General guideline 1.2 no. 10: the scope refers to the text part without
  // figures, tables, formulas, appendix and lists; footnotes are counted
  // separately because no guideline says whether they count.
  let excluded = (figure, math.equation, raw, <no-wc>)
  let all-words = word-count-of(body, exclude: excluded).words
  let text-words = word-count-of(body, exclude: excluded + (footnote,)).words
  let given-fields = (
    supervisor: supervisor != none,
    date: date != none,
    place: place != none,
    degree: degree != none,
    study-program: study-program != none,
    student-ids: authors.all(a => a.at("student-id", default: none) != none),
  )
  let document-settings = (
    guideline: guideline,
    paper-type: paper-type,
    citation-style: style-name,
    authors: authors.len(),
    ai-keys: if ai-tools != none { read-entries(ai-tools).keys() } else { () },
    // Missing title page fields; `none` when a provided page replaces it.
    missing-title-fields: if title-page == auto {
      g
        .title-page-fields
        .at(if kind.thesis { "thesis" } else { "paper" })
        .filter(field => not given-fields.at(field))
    },
    word-limit: word-limit,
    words: text-words + _count-refs(body),
    footnote-words: all-words - text-words,
  )
  settings.update(document-settings)
  [#metadata(document-settings) <template-settings>]

  set document(
    title: title,
    author: authors.map(a => a.name),
  )
  set page(
    paper: "a4",
    margin: if two-sided {
      (
        top: margin.top,
        bottom: margin.bottom,
        inside: margin.left,
        outside: margin.right,
      )
    } else { margin },
    // The header line starts 2 cm below the top edge, Word's „Abstand vom
    // Seitenrand der Kopfzeile“ (IT guideline 5.2.1, general 1.2 no. 9).
    header-ascent: margin.top - 2cm - 1.15 * font-size,
    footer: none,
    // Page numbers centered on the text block, 1 cm right of the page's
    // middle (general guideline 1.2 no. 10; the IT guideline names no
    // position); two-sided outside (IT guideline 5.2.1).
    header: context {
      if page.numbering != none {
        set text(..single)
        let n = counter(page).display(page.numbering)
        if not two-sided { align(center, n) } else if calc.even(
          here().page(),
        ) { align(left, n) } else { align(right, n) }
        // Option `header-rule`.
        if header-rule {
          std.place(bottom, dy: 2pt, line(length: 100%, stroke: 0.4pt))
        }
      }
    },
  )

  // Text and paragraphs in Word's line boxes. No hanging punctuation:
  // justified lines end exactly at the right margin.
  set text(
    font: font,
    size: font-size,
    lang: lang,
    region: region,
    ..line-box(line-spacing),
    overhang: false,
  )
  // 0 pt before, 6 pt after a paragraph (IT 5.3, general 1.2 no. 2a).
  set par(justify: true, leading: 0pt, spacing: paragraph-gap)
  // Keep page and section locators together with their number ("S. 12").
  show regex("\b(S|Abschn|Kap|Nr)\. \d"): it => it.text.replace(
    " ",
    sym.space.nobreak,
  )

  // Headings: decimal numbering up to level 4, deeper levels unnumbered.
  set heading(numbering: (..n) => if n.pos().len() <= 4 {
    numbering("1.1", ..n)
  })
  // 12 pt before and 6 pt after (IT 5.2.2–5.2.3, general 1.2 no. 2b); at the
  // top of a page the spacing before is dropped, as in the general
  // guideline itself.
  let (h1, h2, h3, h4) = g.heading-sizes
  show heading: set text(size: font-size)
  show heading.where(level: 1): set text(size: h1 * font-size)
  show heading.where(level: 2): set text(size: h2 * font-size)
  show heading.where(level: 3): set text(size: h3 * font-size)
  show heading.where(level: 4): set text(size: h4 * font-size)
  show heading: set par(justify: false)
  show heading: set block(above: heading-gap, below: paragraph-gap)
  show heading.where(level: 1): it => {
    if chapter-pagebreak { pagebreak(weak: true) }
    it
  }

  // Figures, tables, listings, algorithms and formulas. Captions of tables,
  // listings, algorithms and formulas go above; figure captions below with
  // the IT guideline (2.3, 5.7) and above with the general guideline (2.3).
  // Captions like headings: 12 pt before, 6 pt after (IT 5.2.2, general 1.2
  // no. 2b). A caption above its figure starts the block; one below it
  // follows the figure at 12 pt.
  let caption-top(kind) = kind != image or g.figure-caption == top
  show figure.where(kind: image): set figure(gap: if g.figure-caption == top {
    paragraph-gap
  } else { heading-gap })
  set figure(gap: paragraph-gap)
  show figure.caption: set par(justify: false)
  // Option `small-captions` (IT only): the caption one step smaller with a
  // bold label, like LaTeX's small captions.
  show figure.caption: it => if small-captions {
    set text(size: 10.95 / 12 * font-size)
    context [#strong[#it.supplement #it.counter.display(
          it.numbering,
        )#it.separator]#it.body]
  } else { it }
  // As content, the separator's space merges with a space at the start of a
  // caption written over several lines (`caption: [⏎ Text ⏎]`).
  set figure.caption(separator: [: ])
  show figure.where(kind: image): set figure.caption(position: g.figure-caption)
  show figure.where(kind: table): set figure.caption(position: top)
  show figure.where(kind: raw): set figure.caption(position: top)
  show figure.where(kind: raw): set figure(supplement: t.listing)
  // Pseudocode algorithms (IT guideline 5.9.1): `figure(kind: "algorithm", ..)`
  // around a raw block, which gets line numbers like a listing.
  show figure.where(kind: "algorithm"): set figure(supplement: t.algorithm)
  show figure.where(kind: "algorithm"): set figure.caption(position: top)
  show figure.where(kind: "algorithm"): set block(breakable: true)
  // Captioned formulas (general guideline 2.5): `figure(kind: "formula", ..)`
  // around a block equation.
  show figure.where(kind: "formula"): set figure(supplement: t.formula)
  show figure.where(kind: "formula"): set figure.caption(position: top)
  // Long listings may continue on the next page instead of leaving a gap.
  show figure.where(kind: raw): set block(breakable: true)
  // Keeps a caption above a listing on the page where the listing starts.
  show figure.caption.where(position: top): it => block(sticky: true, it)
  // General guideline 1.2 no. 8, 2.3: captions left-aligned and bold, the
  // source in a line "Quelle: …" directly below the figure.
  show figure: it => {
    if not g.source-line or it.caption == none { return it }
    let source = find-labeled(it.caption.body, <caption-source>)
    block(breakable: it.kind in (raw, "algorithm", table), width: 100%, {
      // Caption, body and source touch except for the explicit 6 pt.
      set block(above: 0pt, below: 0pt)
      set align(left)
      {
        show <caption-source>: none
        strong(it.caption)
      }
      // A formula brings its own 6 pt before and after.
      if it.kind != "formula" { v(paragraph-gap) }
      align(if it.kind in (image, "formula") { center } else { left }, it.body)
      if source != none {
        if it.kind != "formula" { v(paragraph-gap) }
        // A single-spaced line (Anhang 5, 6).
        set text(..single)
        par(justify: false)[#t.source: #source]
      }
    })
  }
  // Tables as in the samples: IT 5.6 (Tabelle 1, 2, 4) a 0.5 pt rule below
  // the header row and below the table, general Anhang 6 a grid. The text
  // keeps size and line spacing; cells have 1 mm side padding and none
  // above or below, as in Anhang 6. A table with its own `stroke` keeps it.
  let table-rules = (_, y) => (top: if y == 1 { 0.5pt } else { none })
  set table(
    stroke: if g.table-stroke == "grid" { 0.5pt } else { table-rules },
    inset: (x: 1mm, y: 0pt),
    // Figures center their body; table cells should not inherit that.
    align: start,
  )
  show table: it => if it.stroke == table-rules {
    block(stroke: (bottom: 0.5pt), it)
  } else { it }
  show table: set par(justify: false)
  // A table moves to the next page as a whole. One that is longer than a
  // page continues on the next page, where its title is repeated with
  // „(Fortsetzung)“ above the repeated header row (IT guideline 5.6); the
  // checks recommend splitting it (7.4).
  show figure.where(kind: table): set block(breakable: true)
  set table.cell(breakable: false)
  // (HTML export, used by the tests, has no pages to measure.)
  show figure.where(kind: table): it => context {
    if target() != "paged" { return it }
    layout(size => {
      if measure(it, width: size.width).height <= size.height {
        return block(breakable: false, it)
      }
      let start = it.location()
      // The title without its source, which stays at the first caption.
      let title = {
        show <caption-source>: none
        let number = numbering(it.numbering, ..it.counter.at(start))
        [#it.supplement~#number#it.caption.separator#trim-space(
            it.caption.body,
          ) #t.continued]
      }
      // As wide as the text, like the caption, also above a narrow table.
      let continued = context if here().page() != start.page() {
        let side = if g.source-line { left } else { center }
        let title-block = block(width: size.width, below: paragraph-gap, align(
          side,
          if g.source-line { strong(title) } else { title },
        ))
        box(
          height: measure(title-block).height + paragraph-gap,
          std.place(side + top, title-block),
        )
      }
      [#metadata(none) <template-long-table>]
      show table: tbl => if (
        tbl.at("label", default: none) == <template-continued>
      ) { tbl } else { with-title-row(tbl, continued, table-rules) }
      it
    })
  }
  // Spacing around figures: 12 pt before a caption that leads, 6 pt after
  // (IT 5.2.2, general 1.2 no. 2b). As the outermost rule, so that blocks
  // inside a figure do not inherit it; glossary entries are figures too and
  // keep the spacing of their list.
  show figure: it => {
    if it.kind not in (image, table, raw, "algorithm", "formula") { return it }
    block(
      above: if caption-top(it.kind) { heading-gap } else { paragraph-gap },
      below: paragraph-gap,
      breakable: it.kind in (raw, "algorithm", table),
      width: 100%,
      it,
    )
  }

  // Code: smaller monospace text with line numbers in block listings.
  show raw: set text(size: code-size)
  // Listings single-spaced; the IT samples (5.9.2) set code lines close.
  show raw.where(block: true): set text(..single)
  show raw.where(block: true): set par(justify: false)
  show raw.where(block: true): it => {
    // A grid keeps wrapped long lines indented next to their line number.
    show raw.line: line => box(width: 100%, grid(
      columns: (1.5em, 1fr),
      column-gutter: 0.8em,
      align(right, text(fill: luma(110), str(line.number))), line.body,
    ))
    block(width: 100%, align(left, it))
  }

  set math.equation(numbering: "(1)")
  // Formulas are set off by double line spacing and indented by 1 cm
  // (general guideline 2.5): the formula takes a line of double spacing,
  // with 6 pt before and after like a paragraph (measured against the
  // guideline's own sample, 2.5).
  show math.equation.where(block: true): it => {
    if g.formula-indent == none { return it }
    block(
      above: paragraph-gap,
      below: paragraph-gap,
      // The formula's line is a double line: half a line more below it than
      // below a line of the text.
      inset: (bottom: (2 - line-spacing) * single-line),
      {
        set block(above: 0pt, below: 0pt)
        set align(left)
        pad(left: g.formula-indent, it)
      },
    )
  }
  // Long quotes: italic with the IT guideline (6.2), single-spaced with the
  // general guideline (3.1).
  show quote.where(block: true): set text(style: if g.quote-italic {
    "italic"
  } else { "normal" })
  show quote.where(block: true): set text(..if g.quote-italic {
    line-box(line-spacing)
  } else { single })
  // Lists as in the general guideline itself (no rule): the marker at the
  // margin, the text 1 cm in, 6 pt after each item.
  let marker(body) = box(width: 1cm, align(start, body))
  set list(indent: 0pt, body-indent: 0pt, spacing: paragraph-gap, marker: (
    marker[•],
    marker[–],
  ))
  set enum(
    indent: 0pt,
    body-indent: 0pt,
    spacing: paragraph-gap,
    numbering: (..n) => marker(numbering("1.", n.pos().last())),
  )
  // Footnotes: 10 pt (Arial 9.5 pt), single-spaced (IT 5.2.2, general 1.2
  // no. 2c), left-aligned as the general guideline recommends; number at
  // the margin, text 5 mm in, separator 50.8 mm × 0.6 pt, as in the general
  // guideline itself.
  show footnote.entry: set text(size: footnote-size, ..single)
  // The separator at least 6.9 mm below the last text baseline, the first
  // footnote's baseline 5.33 mm below the separator (measured there).
  set footnote.entry(
    gap: 0pt,
    clearance: 6.9mm - (line-spacing * 1.15 - 0.934) * font-size,
    separator: block(height: 5.33mm - 0.934 * footnote-size, line(
      length: 50.8mm,
      stroke: 0.6pt,
    )),
  )
  // Footnote numbers as Word's superscript: two thirds of the size, raised
  // by a third (0.37 em in the text, 0.35 em in the footnote, measured).
  set super(typographic: false, size: 0.66em, baseline: -0.36em)
  show footnote.entry: set par(justify: false, spacing: 0pt)
  // Number in a column of its own, wrapped lines aligned with the text.
  show footnote.entry: it => {
    let loc = it.note.location()
    let number = numbering(it.note.numbering, ..counter(footnote).at(loc))
    let width = 5mm
    // The marker tells the document checks where the footnote area of a
    // page begins; an entry may move to the next page after its mark.
    par(hanging-indent: width)[#metadata(none) <template-footnote-entry>#box(
        width: width,
        link(loc, super(number)),
      )#it.note.body]
  }

  // Bibliographies single-spaced (general guideline 2.6) with 6 pt after
  // each entry and ragged right (Anhang 12); long URLs would otherwise
  // stretch the word spacing.
  show std.bibliography: set text(..single)
  show std.bibliography: set par(justify: false, spacing: paragraph-gap)
  show std.bibliography: set block(spacing: paragraph-gap)
  // Hanging indent: general guideline 2.6 1 cm, IT Anhang II 7.5 mm. Typst
  // sets each entry as a block indented by 1.5em that starts with h(-1.5em).
  let typst-indent = 1.5em
  show std.bibliography: it => {
    let indent = g.bibliography-indent
    show block: entry => {
      if entry.inset != (left: 0% + typst-indent) { return entry }
      let (_, ..rest) = entry.body.children
      block(inset: (left: indent), [#h(-indent)#rest.join()])
    }
    it
  }

  // Lists of figures etc. show the caption only, not appended sources.
  show outline: it => {
    show <caption-source>: none
    it
  }
  // Only numbered headings of the text part appear in the table of contents
  // (IT guideline 5.2.3); the lists, the bibliography and other parts of the
  // front and back matter are listed without number (5.1).
  let unnumbered-in-text = heading
    .where(numbering: none)
    .after(<template-main-start>)
    .before(<template-main-end>)
  show outline.entry: it => {
    if (
      it.element.func() == heading and it.element in query(unnumbered-in-text)
    ) {
      return none
    }
    // Table of contents as in the general guideline itself (no rule): the
    // number of level n at (n - 1) × 3.875 mm, its text at n × 7.75 mm,
    // dot leaders to the page number at the right margin. Option
    // `toc-bold-chapters`: level 1 bold without leaders.
    let bold = toc-bold-chapters and it.level == 1
    let fill = if bold { h(1fr) } else { box(width: 1fr, it.fill) }
    let tail = [#sym.space#fill#sym.space#sym.wj#it.page()]
    if (
      it.element.func() == heading
        and it.element.numbering != none
        and it.element.supplement != t.appendix
    ) {
      let number-x = (it.level - 1) * 3.875mm
      let width = (it.level + 1) * 3.875mm
      let entry = block(inset: (left: number-x), par(
        hanging-indent: width,
      )[#box(
          width: width,
          it.prefix(),
        )#it.body()#tail])
      return link(it.element.location(), if bold { strong(entry) } else {
        entry
      })
    }
    if it.element.func() == heading and it.element.numbering == none {
      let entry = block[#it.body()#tail]
      return link(it.element.location(), if bold { strong(entry) } else {
        entry
      })
    }
    if it.element.func() == figure {
      link(it.element.location(), it.indented([#it.prefix():], {
        trim-space(it.body())
        sym.space
        box(width: 1fr, it.fill)
        sym.space
        sym.wj
        it.page()
      }))
    } else if (
      it.element.func() == heading
        and it.element.supplement == t.appendix
        and it.level == 1
    ) {
      link(it.element.location(), block[#t.appendix #it.prefix(): #it.inner()])
    } else { it }
  }

  // The list is sorted by the printed short form (IT guideline 2.5) unless
  // an entry sets its own `sort` value.
  let (abbreviations, glossary) = (abbreviations, glossary).map(list => (
    list.map(entry => (sort: lower(plain-text(entry.short))) + entry)
  ))
  show: make-glossary
  register-glossary(abbreviations + glossary)

  let confidentiality-page = if confidentiality-notice != none {
    heading(
      numbering: none,
      outlined: g.confidentiality == "before-text",
      t.confidentiality,
    )
    confidentiality-notice
  }

  // ---- Front matter: title page counts as page I but shows no number. ----
  {
    set page(numbering: none)
    if title-page == auto {
      _title-page(
        terms: t,
        variant: if kind.thesis { "thesis" } else { g.title-page },
        title: title,
        subtitle: subtitle,
        document-type: if document-type == auto { kind.at(lang) } else {
          document-type
        },
        university: university,
        study-center: study-center,
        study-program: study-program,
        course: course,
        degree: degree,
        semester: semester,
        authors: authors,
        supervisor: supervisor,
        date: date,
        place: place,
        details: details,
        logo: logo,
        top-margin: margin.top,
        confidential: (
          confidentiality-notice != none and g.confidentiality == "after-title"
        ),
      )
    } else { title-page }
    // IT guideline 7.2: the notice follows the title page and does not take
    // part in the page count.
    if g.confidentiality == "after-title" and confidentiality-page != none {
      pagebreak(weak: true)
      confidentiality-page
    }
  }
  set page(numbering: "I")
  counter(page).update(2)

  if preface != none {
    heading(numbering: none, outlined: g.preface-outlined, t.preface)
    preface
  }
  // Entries at 1.5 lines, 6 pt before level 1 and after level 2, as in the
  // general guideline itself; the lists of figures etc. without extra space.
  show outline.entry: set block(above: 0pt, below: 0pt)
  {
    show outline.entry.where(level: 1): set block(above: paragraph-gap)
    show outline.entry.where(level: 2): set block(below: paragraph-gap)
    outline(title: t.contents, depth: 4)
  }
  for figure-list in _figure-lists {
    let min = if figure-list.kind == "algorithm" {
      g.algorithm-list-min
    } else { 1 }
    context if query(figure.where(kind: figure-list.kind)).len() >= min {
      heading(numbering: none, t.at(figure-list.key))
      outline(title: none, target: figure.where(kind: figure-list.kind))
    }
  }
  // Entries of the lists below follow each other like lines of the text
  // (glossarium wraps each one in a figure, which would get the spacing of
  // figures).
  let list-spacing(gap, body) = {
    show figure: set block(above: gap, below: gap)
    set block(spacing: gap)
    body
  }
  // Lists the abbreviations that are referenced in the text with @key.
  // Pass `abbreviations: ()` to omit the list entirely.
  if abbreviations.len() > 0 {
    heading(numbering: none, t.abbreviations)
    list-spacing(0pt, print-glossary(
      abbreviations,
      disable-back-references: true,
      user-print-title: _print-list-entry,
    ))
  }
  // Terms with their description and the pages where they are used (IT
  // guideline 5.1: „auf das erste Erscheinen des Begriffs im Text zu
  // verweisen“).
  if glossary.len() > 0 {
    heading(numbering: none, t.glossary)
    list-spacing(paragraph-gap, print-glossary(
      glossary,
      deduplicate-back-references: true,
      user-print-title: entry => strong(entry.short),
      description-separator: h(0.6em),
    ))
  }
  if symbols.len() > 0 {
    heading(numbering: none, t.at(g.symbols-title))
    list-spacing(0pt, for (symbol, meaning) in symbols {
      _print-list-entry((short: symbol, long: meaning))
    })
  }
  // General guideline 1.1, 1.3: the notice precedes the text, with a roman
  // page number and a TOC entry.
  if g.confidentiality == "before-text" and confidentiality-page != none {
    pagebreak(weak: true)
    confidentiality-page
  }

  // ---- Main matter: arabic page numbers starting at 1. ----
  set page(numbering: "1")
  counter(page).update(1)
  [#metadata(none) <template-main-start>]
  body
  [#metadata(none) <template-main-end>]

  // ---- Back matter in the order of the guideline. ----
  let parts = (
    // Unless `bibliography-here()` placed it in the text.
    bibliography: if bibliography != none {
      context if query(<bibliography-here>).len() == 0 {
        heading(numbering: none, t.bibliography)
        document-bibliography()
      }
    },
    source-list: if source-list != none {
      heading(numbering: none, t.source-list)
      render-bibliography(source-list, style)
    },
    ai-tools: if ai-tools != none {
      heading(numbering: none, t.at(g.ai-tools-title))
      render-bibliography(ai-tools, ai-style)
    },
    appendix: if appendix != none { _appendix(appendix, t) },
  )
  for part in back-matter { parts.at(part) }

  // The declaration is attached without page number or TOC entry (IT
  // guideline 7.2). In group work, each author signs a copy of their own.
  let declaration = if declaration != auto { declaration } else if (
    not g.declaration
  ) { none } else if authors.len() == 1 { fom-declaration() } else {
    authors.map(a => fom-declaration(name: a.name)).join(pagebreak())
  }
  if declaration != none {
    set page(numbering: none)
    pagebreak(weak: true)
    declaration
  }
}
