// BibLaTeX parsing shared by the template and the document checks, and the
// layout of bibliographies. The patterns fit the one-field-per-line format of
// Zotero and Better BibTeX exports; entries that do not match are skipped.

// Root-relative path, as Typst resolves paths from the calling file.
#let root-path(path) = if path.starts-with("/") { path } else { "/" + path }

// One path or an array of paths, as root-relative paths.
#let _root-paths(paths) = {
  let paths = if type(paths) == array { paths } else { (paths,) }
  paths.map(root-path)
}

/// BibLaTeX types of online sources, listed separately in the general
/// guideline (2.6) and to be submitted as files (IT guideline 5.10.2).
#let online-types = ("online", "www", "electronic")

// Sort letter of a family name: particles in lower case ("von", "van") are
// skipped (general guideline 2.6), umlauts sort with their base letter.
#let _initial(name) = {
  let words = name.split(" ").filter(w => w != "")
  let main = words.find(w => upper(w.first()) == w.first())
  let letter = upper((if main == none { name } else { main }).first())
  (Ä: "A", Ö: "O", Ü: "U").at(letter, default: letter)
}

/// Entries of a BibLaTeX source: key → (key, type, source, family, initial,
/// year, shorttitle). `family` is the first author's or editor's family name in
/// lower case, `source` the entry's own BibLaTeX text.
#let bib-entries(source) = {
  // Some exports start with a byte order mark, which would hide the first
  // entry from the pattern below.
  let source = source.trim("\u{feff}", at: start)
  let entries = (:)
  for chunk in source.split(regex("(?m)^\s*@")).slice(1) {
    let head = chunk.match(regex("^(\w+)\s*\{\s*([^,\s]+)\s*,"))
    if head == none { continue }
    let kind = lower(head.captures.first())
    if kind in ("comment", "string", "preamble") { continue }
    let field(name) = {
      let m = chunk.match(regex("(?im)^\s*" + name + "\s*=\s*(.+?),?\s*$"))
      if m != none {
        m.captures.first().trim(regex("^[\"{]|[\"}]$"), repeat: false)
      }
    }
    let names = field("author")
    if names == none { names = field("editor") }
    let family = if names == none { none } else {
      // {Organisation} is one literal name; otherwise "Family, Given and ...".
      let first = names.split(regex("\s+and\s+")).first()
      let family = if names.starts-with("{") {
        names.split("}").first()
      } else if first.contains(",") { first.split(",").first() } else {
        first.split(" ").last()
      }
      family.replace(regex("[{}]"), "").trim()
    }
    let year = none
    for name in ("date", "year") {
      let value = field(name)
      let m = if value != none { value.match(regex("\d{4}")) }
      if year == none and m != none { year = m.text }
    }
    let key = head.captures.at(1)
    entries.insert(key, (
      key: key,
      type: kind,
      source: "@" + chunk,
      family: if family != none { lower(family) },
      // Works without author sort under "o. V." (general guideline 3.2).
      initial: if family != none { _initial(family) } else { "O" },
      year: year,
      shorttitle: field("shorttitle"),
    ))
  }
  entries
}

/// Entries of one .bib file or an array of them, given as root-relative
/// paths.
#let read-entries(paths) = {
  let entries = (:)
  for path in _root-paths(paths) { entries += bib-entries(read(path)) }
  entries
}

/// Whether a citation style numbers its entries, like IEEE (CSL
/// `citation-format="numeric"`). `style` as passed to `bibliography`.
#let numeric-style(style) = {
  let source = if type(style) == bytes { str(style) } else if (
    type(style) == str and style.ends-with(".csl")
  ) { read(root-path(style)) }
  if source == none { return str(style).contains("ieee") }
  source.contains("citation-format=\"numeric\"")
}

/// A bibliography without its own heading, from one .bib file or an array of
/// them. `letter-groups`: a blank line (`group-gap`) between initial letters
/// (general guideline 2.6, Anhang 12); not for numeric styles.
/// `online-title`: online sources in a section of their own with this
/// title, after the other entries (general guideline 2.6). Every group is a
/// bibliography of its own; Typst resolves each citation in the one that
/// contains its key, and groups without cited entries stay empty.
#let render-bibliography(
  paths,
  style,
  letter-groups: false,
  online-title: none,
  group-gap: 0pt,
  // Space above the online-sources title.
  title-gap: auto,
) = {
  let paths = _root-paths(paths)
  let letter-groups = letter-groups and not numeric-style(style)
  if not letter-groups and online-title == none {
    bibliography(paths, style: style, title: none)
    return
  }
  let entries = read-entries(paths).values()
  // Sections: one, or the printed works and then the online sources.
  let sections = if online-title == none { ((none, entries),) } else {
    (
      (none, entries.filter(e => e.type not in online-types)),
      (online-title, entries.filter(e => e.type in online-types)),
    )
  }
  let cited(group) = {
    let keys = query(cite).map(c => str(c.key))
    group.any(entry => entry.key in keys)
  }
  for (title, section) in sections {
    let groups = if not letter-groups { (section,) } else {
      let result = (:)
      for entry in section {
        let letter = entry.initial
        result.insert(letter, result.at(letter, default: ()) + (entry,))
      }
      result.pairs().sorted(key: ((letter, _)) => letter).map(((_, g)) => g)
    }
    if title != none and section.len() > 0 {
      context if cited(section) {
        block(
          above: if title-gap == auto { group-gap } else { title-gap },
          sticky: true,
          strong(title),
        )
      }
    }
    for (i, group) in groups.enumerate() {
      // The gap goes before every group that follows a printed group.
      context if (
        cited(group) and groups.slice(0, i).any(other => cited(other))
      ) { v(group-gap, weak: true) }
      bibliography(
        bytes(group.map(entry => entry.source).join("
")),
        style: style,
        title: none,
      )
    }
  }
}

// The bibliography of the document (`bibliography` in main.typ) with its
// style and layout, recorded by `paper`.
#let bibliography-data = state("fom-paper-bibliography", none)

/// Renders the bibliography recorded in `bibliography-data`, without heading.
#let document-bibliography() = context {
  let b = bibliography-data.get()
  assert(b != none, message: "set `bibliography` in main.typ")
  render-bibliography(
    b.paths,
    b.style,
    letter-groups: b.letter-groups,
    online-title: b.online-title,
    group-gap: b.group-gap,
    title-gap: b.title-gap,
  )
}
