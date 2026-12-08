// Helpers shared by the template modules and the document checks.

// Settings of the current document, set by `paper` (template/lib.typ) and
// read by the components and, through the metadata element
// <template-settings>, by the document checks. `none` outside `paper`.
#let settings = state("fom-paper-settings", none)

/// Plain text of a string or content, e.g. of an abbreviation or a caption,
/// for sorting and messages. Elements without text give "".
#let plain-text(it) = {
  if type(it) == str { return it }
  if type(it) != content { return "" }
  if it.has("text") { return it.text }
  if it.has("children") { return it.children.map(plain-text).join() }
  if it.has("body") { return plain-text(it.body) }
  ""
}

/// The first element labeled `target` inside content, searching all fields;
/// `none` if there is none.
#let find-labeled(it, target) = {
  if type(it) == array {
    for child in it {
      let found = find-labeled(child, target)
      if found != none { return found }
    }
    return none
  }
  if type(it) != content { return none }
  if it.at("label", default: none) == target { return it }
  find-labeled(it.fields().values(), target)
}

/// Content without spaces at its start and end, e.g. a caption written over
/// several lines (`caption: [⏎ Text ⏎]`).
#let trim-space(it) = {
  if type(it) != content or not it.has("children") { return it }
  let children = it.children
  while children.len() > 0 and children.first() == [ ] {
    children = children.slice(1)
  }
  while children.len() > 0 and children.last() == [ ] {
    children = children.slice(0, -1)
  }
  children.join()
}

/// A table with an extra first header row that holds `title` (content that
/// shows only on continuation pages) above its own header rows, so that the
/// title repeats with the header (IT guideline 5.6). `default-rules` is the
/// template's default stroke function; its rules move down one row.
#let with-title-row(tbl, title, default-rules) = {
  let fields = tbl.fields()
  let children = fields.remove("children")
  let _ = fields.remove("label", default: none)
  let columns = fields.at("columns", default: 1)
  let n = if type(columns) == int { columns } else { columns.len() }
  let header = children.find(c => c.func() == table.header)
  let rows = children.filter(c => c.func() != table.header)
  let header-cells = if header == none { () } else { header.children }
  let title-cell = table.cell(colspan: n, stroke: none, inset: 0pt, title)
  let default = tbl.stroke == default-rules
  if default {
    fields.insert("stroke", (x, y) => default-rules(x, y - 1))
  }
  let result = [#table(
    ..fields,
    table.header(title-cell, ..header-cells),
    ..rows,
  ) <template-continued>]
  if default { block(stroke: (bottom: 0.5pt), result) } else { result }
}
