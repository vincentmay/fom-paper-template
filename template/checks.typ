// Document checks, run by the build scripts after compiling:
//   typst eval --in main.typ --input checks=/template/checks.typ \
//     'import sys.inputs.checks: findings; findings()'
// The path is passed as input because Windows PowerShell 5.1 strips quotes
// from native command arguments. The checks run outside the document because
// querying references inside it does not converge.
//
// Each finding is a string starting with "error:", "warning:" or "note:".
// Errors fail the build; the others are printed for review. The rule behind
// each check is listed in docs/requirements.md.

#import "bibliography.typ": bib-entries, numeric-style, online-types, root-path
#import "guidelines.typ": guidelines
#import "i18n.typ": terms
#import "util.typ": find-labeled, plain-text

// Printed page number (e.g. "IV" or "4") of an element.
#let _page(it) = {
  let loc = it.location()
  let style = loc.page-numbering()
  if style == none { return str(loc.page()) }
  numbering(style, ..counter(page).at(loc))
}

// Elements of the main text, between the markers set by `paper`.
#let _main(it) = {
  let start = query(<template-main-start>)
  let end = query(<template-main-end>)
  if start.len() == 0 or end.len() == 0 { return selector(it) }
  selector(it).after(start.first().location()).before(end.first().location())
}

// Position for ordering elements on the pages.
#let _position(it) = {
  let loc = it.location()
  (loc.page(), loc.position().y)
}
#let _before(a, b) = (
  a.at(0) < b.at(0) or (a.at(0) == b.at(0) and a.at(1) < b.at(1))
)

#let _describe(fig) = {
  let name = if fig.has("label") { "<" + str(fig.label) + ">" } else {
    "unlabeled"
  }
  let caption = if fig.caption != none { plain-text(fig.caption.body).trim() }
  let chars = if caption == none { () } else { caption.clusters() }
  let short = chars.slice(0, calc.min(chars.len(), 50)).join(default: "")
  name + " (" + short + ") on page " + _page(fig)
}

#let _figure-kinds = (image, table, raw, "algorithm", "formula")

// Figures, tables, listings, algorithms and formulas must be referenced in
// the text, before or on the page where they appear (IT guideline 2.3, 2.4).
#let _figure-findings() = {
  let refs = query(ref)
  let findings = ()
  for fig in query(figure).filter(f => f.kind in _figure-kinds) {
    if not fig.has("label") {
      findings.push("error: figure without label: " + _describe(fig))
      continue
    }
    let pages = refs
      .filter(r => r.target == fig.label)
      .map(r => r.location().page())
    if pages.len() == 0 {
      findings.push("error: figure never referenced: " + _describe(fig))
    } else if calc.min(..pages) > fig.location().page() {
      findings.push("warning: first reference after " + _describe(fig))
    }
  }
  // Tables longer than a page repeat title and header row (IT guideline
  // 5.6); 7.4 recommends splitting them.
  for marker in query(<template-long-table>) {
    findings.push(
      "note: table longer than a page on page "
        + _page(marker)
        + ": title and header row repeat on the next page (IT guideline 5.6); splitting it is recommended (7.4)",
    )
  }
  findings
}

// The `caption-source` element inside a caption, if any.
#let _source(it) = find-labeled(it, <caption-source>)

// The text written into `caption-source` (kept in a metadata element).
#let _source-body(source) = {
  let children = if source.has("children") { source.children } else { () }
  let data = children.find(c => c.func() == metadata)
  if data == none { [] } else { data.value }
}

// General guideline 2.3, 2.5, 2.8: every figure, table and formula has a
// source line, "Quelle: Eigene Darstellung" for own work. IT guideline 6.2:
// "Eigene Darstellung" is omitted; modified figures say "In Anlehnung an".
#let _source-findings(doc) = {
  let findings = ()
  for fig in query(figure).filter(f => f.kind in (image, table, "formula")) {
    if fig.caption == none { continue }
    let source = _source(fig.caption.body)
    if doc.source-line and source == none {
      findings.push(
        "warning: no source for "
          + _describe(fig)
          + "; add #caption-source[Eigene Darstellung] or the source (general guideline 2.3)",
      )
    }
    if (
      not doc.source-line
        and source != none
        and lower(plain-text(_source-body(source))).trim(regex("[\s.]+"))
          == "eigene darstellung"
    ) {
      findings.push(
        "warning: \"Eigene Darstellung\" for "
          + _describe(fig)
          + "; the IT guideline omits it (6.2)",
      )
    }
  }
  if doc.source-line {
    let equations = query(_main(math.equation.where(block: true))).len()
    let formulas = query(figure.where(kind: "formula")).len()
    if equations > formulas {
      findings.push(
        "warning: "
          + str(equations - formulas)
          + " block equation(s) without caption; put each into #figure(kind: \"formula\", caption: [...]) (general guideline 2.5)",
      )
    }
  }
  findings
}

// A numbered subsection needs at least one sibling (IT guideline 5.2.3,
// general guideline 2.2). The general guideline also asks for a short
// introduction between a heading and its first subsection (1.1, footnote 2)
// and forbids figures at the start of a section (2.3): `chapter-introduction`
// and `text-before-figure` in template/guidelines.typ.
#let _heading-findings(doc) = {
  let headings = query(heading.where(outlined: true)).filter(h => (
    h.numbering != none
  ))
  let findings = ()
  for (i, h) in headings.enumerate() {
    let is-first-child = i > 0 and headings.at(i - 1).level < h.level
    if not is-first-child { continue }
    let siblings = 0
    for other in headings.slice(i + 1) {
      if other.level < h.level { break }
      if other.level == h.level { siblings += 1 }
    }
    if siblings == 0 {
      findings.push(
        "warning: only subsection at its level: "
          + plain-text(h.body)
          + " on page "
          + _page(h),
      )
    }
  }
  let rules = doc.checks
  if not rules.chapter-introduction and not rules.text-before-figure {
    return findings
  }
  let main-headings = query(_main(heading.where(outlined: true)))
  let pars = query(_main(par)).map(_position)
  let has-text(from, to) = pars.any(p => _before(from, p) and _before(p, to))
  if rules.chapter-introduction {
    for (i, h) in main-headings.enumerate().slice(0, -1) {
      let next = main-headings.at(i + 1)
      if next.level > h.level and not has-text(_position(h), _position(next)) {
        findings.push(
          "warning: no introduction between "
            + plain-text(h.body)
            + " and its first subsection on page "
            + _page(h)
            + " (general guideline 1.1)",
        )
      }
    }
  }
  if rules.text-before-figure {
    for fig in query(_main(figure)).filter(f => f.kind in _figure-kinds) {
      let start = _position(fig)
      let previous = main-headings.filter(h => _before(_position(h), start))
      if previous.len() == 0 { continue }
      if not has-text(_position(previous.last()), start) {
        findings.push(
          "warning: section starts with a figure: "
            + _describe(fig)
            + " (general guideline 2.3)",
        )
      }
    }
  }
  findings
}

// Page numbers are required with every style at FOM (IT guideline 6.2).
// Sources without pages (web pages, AI tools) are legitimate, hence a note.
#let _citation-findings(doc) = {
  let keys = query(_main(cite))
    .filter(c => c.supplement == none and str(c.key) not in doc.ai-keys)
    .map(c => str(c.key))
    .dedup()
  if keys.len() == 0 { return () }
  ("note: citations without locator: " + keys.join(", "),)
}

// Entries of all bibliographies, as (style, entries) per bibliography. File
// paths are read from the project root.
#let _read-bibliographies() = query(bibliography).map(b => {
  let entries = (:)
  for source in b.sources {
    let text = if type(source) == bytes { str(source) } else {
      read(root-path(source))
    }
    entries += bib-entries(text)
  }
  (style: b.style, entries: entries)
})

// Typst assigns year suffixes in the order of first citation instead of the
// order of the bibliography (hayagriva#330), so works by the same first
// author from the same year must be checked by hand.
#let _year-suffix-findings(doc) = {
  let groups = (:)
  for bib in doc.bibliographies.filter(b => not numeric-style(b.style)) {
    for key in doc.cited.filter(k => k in bib.entries) {
      let entry = bib.entries.at(key)
      if entry.family == none or entry.year == none { continue }
      let id = entry.family + " " + entry.year
      let keys = groups.at(id, default: ())
      if key not in keys { groups.insert(id, keys + (key,)) }
    }
  }
  groups
    .pairs()
    .filter(((_, keys)) => keys.len() > 1)
    .map(((id, keys)) => (
      "warning: same first author and year ("
        + id
        + "): "
        + keys.join(", ")
        + "; check that the letters a, b, ... in citations and bibliography follow the bibliography order"
    ))
}

// Citation keys in content: citations and references to bibliography keys
// (other references are filtered out by the caller).
#let _cite-keys(it) = {
  if type(it) == array { return it.map(_cite-keys).flatten() }
  if type(it) != content { return () }
  if it.func() == cite { return (str(it.key),) }
  if it.func() == ref { return (str(it.target),) }
  it.fields().values().map(_cite-keys).flatten()
}

// Where citations of the main text are written:
// - footnote styles: in footnotes or caption sources; with the IT guideline
//   AI tools are named in the running text as "(OpenAI, 2023)" (6.2.4);
// - Harvard, IEEE: in the running text, not in footnotes (IT guideline 6.2,
//   general guideline 3.2: styles are not mixed).
// A citation is in a footnote when it lies at or below the first footnote
// entry of its page (marked by `paper`): entries may be printed on the page
// after their mark. Caption sources are matched with their figure by page.
#let _placement-findings(doc) = {
  let note-tops = (:)
  for entry in query(<template-footnote-entry>) {
    let (page, y) = _position(entry)
    let id = str(page)
    note-tops.insert(id, calc.min(note-tops.at(id, default: y), y))
  }
  let in-captions = (:)
  for fig in query(_main(figure)) {
    if fig.caption == none { continue }
    let source = _source(fig.caption.body)
    for key in _cite-keys(source) {
      let id = str(fig.location().page()) + " " + key
      in-captions.insert(id, in-captions.at(id, default: 0) + 1)
    }
  }
  let findings = ()
  for c in query(_main(cite)) {
    if c.at("form", default: "normal") == none { continue }
    let key = str(c.key)
    let (page, y) = _position(c)
    let id = str(page) + " " + key
    // A citation in a caption source is matched with the caption first.
    let in-caption = in-captions.at(id, default: 0) > 0
    if in-caption { in-captions.insert(id, in-captions.at(id) - 1) }
    let top = note-tops.at(str(page), default: none)
    let in-note = not in-caption and top != none and y >= top
    let where = key + " on page " + _page(c)
    let ai-in-text = key in doc.ai-keys and doc.checks.ai-in-text
    if doc.footnote-citations and not ai-in-text {
      if not in-note and not in-caption {
        findings.push(
          "warning: citation outside a footnote: "
            + where
            + "; write #footnote[Vgl. @key[S.~12].]",
        )
      }
    } else if in-note {
      findings.push(if ai-in-text {
        (
          "warning: AI tool cited in a footnote: "
            + where
            + "; the IT guideline names it in the running text as (Herausgeber, Jahr) (6.2.4)"
        )
      } else {
        (
          "warning: citation in a footnote: "
            + where
            + "; with this citation style sources are cited in the running text"
        )
      })
    }
  }
  findings
}

// Footnote rules: a citation that already ends with a period (o. S., f.,
// ff., o. J.) needs no second one; with the general guideline footnotes
// start with a capital letter and end with a period (3.2), and several
// sources in one footnote are in chronological order (3.2): `footnote-form`.
#let _footnote-findings(doc) = {
  let entries = doc.entries
  let ends-with-period(it) = {
    if it.func() not in (cite, ref) { return false }
    let key = str(if it.func() == cite { it.key } else { it.target })
    if key not in entries { return false }
    let supplement = it.at("supplement", default: none)
    if supplement == none { return entries.at(key).year == none }
    plain-text(supplement).trim().ends-with(".")
  }
  let form = doc.checks.footnote-form
  let findings = ()
  for note in query(_main(footnote)) {
    let children = if note.body.has("children") { note.body.children } else {
      (note.body,)
    }
    let visible = children.filter(c => (
      plain-text(c).trim() != "" or c.func() in (cite, ref)
    ))
    for (i, child) in children.slice(0, -1).enumerate() {
      let next = plain-text(children.at(i + 1))
      if ends-with-period(child) and next.starts-with(".") {
        findings.push(
          "warning: double period after a citation in a footnote on page "
            + _page(note),
        )
      }
    }
    if not form or visible.len() == 0 { continue }
    let first = visible.first()
    let first-text = plain-text(first).trim()
    if first.func() not in (cite, ref) and first-text != "" {
      let letter = first-text.first()
      if lower(letter) != upper(letter) and letter == lower(letter) {
        findings.push(
          "warning: footnote on page "
            + _page(note)
            + " does not start with a capital letter (general guideline 3.2)",
        )
      }
    }
    let last = visible.last()
    if not (plain-text(last).trim().ends-with(".") or ends-with-period(last)) {
      findings.push(
        "warning: footnote on page "
          + _page(note)
          + " does not end with a period (general guideline 3.2)",
      )
    }
    let years = _cite-keys(note.body)
      .filter(k => k in entries)
      .map(k => entries.at(k).year)
      .filter(y => y != none)
    if years != years.sorted() {
      findings.push(
        "warning: sources in the footnote on page "
          + _page(note)
          + " are not in chronological order (general guideline 3.2)",
      )
    }
  }
  findings
}

// General guideline 3.2 with footnote citation: every source has a Stichwort,
// the BibLaTeX field `shorttitle`.
#let _keyword-findings(doc) = {
  if not doc.checks.keyword or not doc.footnote-citations { return () }
  let missing = doc
    .cited
    .filter(k => k in doc.entries and k not in doc.ai-keys)
    .filter(k => doc.entries.at(k).shorttitle == none)
  if missing.len() == 0 { return () }
  (
    "warning: no Stichwort (shorttitle) for: "
      + missing.join(", ")
      + " (general guideline 3.2)",
  )
}

// Online sources must also be submitted as files in the ZIP archive (IT
// guideline 5.10.2, 7.3; general guideline 3.2; Leitfaden zur Absolvierung
// der schriftlichen Abschlussprüfung 4a).
#let _online-findings(doc) = {
  let online = doc.cited.filter(k => (
    k in doc.entries and doc.entries.at(k).type in online-types
  ))
  if online.len() == 0 { return () }
  (
    "note: submit these online sources as files (PDF, HTML) in the ZIP archive: "
      + online.join(", "),
  )
}

// IT guideline 6.2.4: the prompts are listed in short form in the appendix.
// RPO Bachelor § 19: in group work each author's part is identifiable.
#let _ai-and-group-findings(doc) = {
  let findings = ()
  let cited-ai = doc.cited.any(k => k in doc.ai-keys)
  if doc.checks.ai-prompt-appendix and cited-ai {
    let appendix-names = terms.values().map(t => t.appendix)
    let prompts = query(heading).any(h => (
      h.supplement in appendix-names
        and lower(plain-text(h.body)).contains("prompt")
    ))
    if not prompts {
      findings.push(
        "warning: AI tools are cited but no appendix lists the prompts; add an appendix \"Übersicht der KI-Prompts\" (IT guideline 6.2.4)",
      )
    }
  }
  if doc.authors > 1 and query(<authored-by>).len() == 0 {
    findings.push(
      "warning: group work without #authored-by(...); each author's part must be identifiable (RPO § 19)",
    )
  }
  findings
}

// Title page fields of the guideline (`title-page-fields` in
// template/guidelines.typ). Not checked when a provided title page replaces
// the generated one.
#let _title-page-findings(doc) = {
  let missing = doc.missing-title-fields
  if missing == none or missing.len() == 0 { return () }
  (
    "warning: title page lacks: "
      + missing.join(", ")
      + " (set them in main.typ)",
  )
}

// Scope of the text part (RPO § 30, module description); see `word-limit`.
#let _scope-findings(doc) = {
  let end = query(<template-main-end>)
  let pages = if end.len() > 0 {
    counter(page).at(end.first().location()).first()
  }
  let summary = (
    str(doc.words)
      + " words in the text part (without footnotes, figures, tables, formulas, code, lists and appendix; footnotes: "
      + str(doc.footnote-words)
      + ")"
      + if pages != none {
        ", " + str(pages) + if pages == 1 { " page" } else { " pages" }
      } else { "" }
  )
  let limit = doc.word-limit
  if limit == none {
    return (
      "note: " + summary + "; set word-limit from the module description",
    )
  }
  let (min, max) = limit
  if doc.words < min or doc.words > max {
    return (
      "warning: "
        + summary
        + ", outside word-limit "
        + str(min)
        + "–"
        + str(max),
    )
  }
  ("note: " + summary + ", within " + str(min) + "–" + str(max),)
}

/// All findings of the document. The document must apply `paper`, which
/// records its settings in the metadata element <template-settings>.
#let findings() = {
  let found = query(<template-settings>)
  if found.len() == 0 {
    return ("error: no template settings found; apply #show: paper.with(...)",)
  }
  let settings = found.first().value
  let bibliographies = _read-bibliographies()
  let entries = (:)
  for bib in bibliographies { entries += bib.entries }
  // Settings, guideline rules and bibliography data shared by the checks.
  let doc = (
    ..settings,
    source-line: guidelines.at(settings.guideline).source-line,
    checks: guidelines.at(settings.guideline).checks,
    footnote-citations: settings.citation-style == "footnote",
    bibliographies: bibliographies,
    entries: entries,
    cited: query(cite).map(c => str(c.key)).dedup(),
  )
  (
    _figure-findings()
      + _source-findings(doc)
      + _heading-findings(doc)
      + _citation-findings(doc)
      + _placement-findings(doc)
      + _footnote-findings(doc)
      + _keyword-findings(doc)
      + _year-suffix-findings(doc)
      + _online-findings(doc)
      + _ai-and-group-findings(doc)
      + _title-page-findings(doc)
      + _scope-findings(doc)
  )
}
