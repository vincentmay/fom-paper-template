// Title pages after the samples of the guidelines, measured in the
// guidelines' PDFs (docs/requirements.md, Measured layout). Every line sits
// at the sample's distance from the baseline above it, in the sample's size
// relative to the text size. Optional fields are skipped when they are
// `none`; the space of a skipped line is kept, so the rest stays in place.
//   thesis: IT guideline Anhang I (general Anhang 4 shows the same page)
//   it: other IT papers, the fields of 5.1 in the layout of Anhang I
//   general: other papers, general guideline Anhang 3 (left-aligned)

// Baseline position of a line box: 0.934 em below its top, 0.216 em above
// its bottom (Word's single line of Times New Roman and Arial).
#let _ascent = 0.934
#let _descent = 0.216

// Lines given as (distance from the previous baseline, size, body). The
// first distance is measured from the top of the text area. Multi-line
// bodies are set at 1.5 lines; the next distance counts from their last
// baseline.
#let _stack(lines) = {
  set text(top-edge: _ascent * 1em, bottom-edge: -_descent * 1em)
  set par(leading: 0.575em, spacing: 0pt, justify: false)
  let pending = 0pt
  let previous = none
  for (distance, size, body) in lines {
    pending += distance
    if body == none { continue }
    let above = if previous == none { 0pt } else { _descent * previous }
    v(pending - above - _ascent * size)
    block(above: 0pt, below: 0pt, text(size: size, body))
    previous = size
    pending = 0pt
  }
}

#let _shrink(lines) = {
  layout(size => {
    let height = measure(_stack(lines), width: size.width).height
    if height <= size.height { return _stack(lines) }
    let elastic = lines
      .map(((d, ..)) => d)
      .filter(d => d.to-absolute() >= 10mm)
      .fold(0pt, (a, b) => a + b.to-absolute())
    let factor = calc.max(0, 1 - (height - size.height) / elastic)
    _stack(lines.map(((d, ..rest)) => {
      let d = d.to-absolute()
      (if d >= 10mm { d * factor } else { d }, ..rest)
    }))
  })
}

// The lines of `_stack` at the samples' distances. If they do not fit on the
// page (many rows in group work, a long title), the large gaps (10 mm and
// more) shrink by the same factor until they do.
#let _fit(lines) = {
  // Distances of skipped lines at the end take no space.
  while lines.len() > 0 and lines.last().last() == none { _ = lines.pop() }
  context if target() != "paged" { _stack(lines) } else { _shrink(lines) }
}

// Rows of label and value; the value starts 40.06 mm from the margin (IT
// Anhang I). A value with several lines becomes several rows.
#let _rows(rows, first, pitch, size) = {
  let lines = ()
  for (label, value) in rows.filter(((_, value)) => value != none) {
    let parts = if type(value) == array { value } else { (value,) }
    for (i, part) in parts.enumerate() {
      let distance = if lines.len() == 0 { first } else { pitch }
      let cells = (if i == 0 { label } else { [] }, part)
      lines.push((
        distance,
        size,
        {
          set align(left)
          grid(columns: (40.06mm, 1fr), ..cells)
        },
      ))
    }
  }
  lines
}

#let title-page(
  terms: none,
  variant: "it",
  title: none,
  subtitle: none,
  document-type: none,
  university: none,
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
  confidential: false,
  // Top margin of the page; the samples' positions count from the edge.
  top-margin: 4cm,
) = {
  let t = terms
  // IT guideline 7.2: the title page points to the confidentiality notice.
  let notice = if confidential { strong(t.confidential) }

  if variant == "general" {
    // Anhang 3: left-aligned at the margin, the upper part bold, all in the
    // text size; the sample's first line is 22.95 mm below the top of the
    // page box and the lines follow at whole lines of 9.4 mm (1.5 lines and
    // 6 pt).
    set align(left)
    if logo != none {
      logo
    }
    let rows = (
      (t.supervisor-general, supervisor),
      (t.author-general, authors.map(a => a.name)),
      (t.student-id-short, authors.map(a => a.student-id)),
      (t.submission-date-general, date),
    )
    _fit(
      (
        (if logo != none { 12.34mm } else { 22.95mm }, 1em, strong(university)),
        (18.84mm, 1em, strong(t.part-time-program)),
        (
          9.40mm,
          1em,
          strong((degree, study-program).filter(x => x != none).join(" ")),
        ),
        (18.84mm, 1em, if semester != none { strong(semester) }),
        (
          47.13mm,
          1em,
          strong[#document-type #if course != none [#t.in-module #course]],
        ),
        (28.23mm, 1em, strong(title)),
        (9.40mm, 1em, if subtitle != none { strong(subtitle) }),
      )
        + _rows(rows + details, 28.28mm - 9.40mm, 7.31mm, 1em),
    )
    return
  }

  // Anhang I: centered, sizes of the sample (14, 11, 12, 10 pt at a 12 pt
  // text), the logo's top 65.2 mm and the university's baseline 103.34 mm
  // below the top edge; the rows at the margin, 7.32 mm apart.
  set align(center)
  if logo != none {
    std.place(top + center, dy: 65.2mm - top-margin, logo)
  }
  let big = 14.04 / 12 * 1em
  let middle = 11.04 / 12 * 1em
  let small = 9.96 / 12 * 1em
  let rows = if variant == "thesis" {
    (
      (t.first-examiner, supervisor),
      (t.student-id, authors.first().student-id),
      (t.submission-date, date),
    )
  } else {
    let team = if authors.len() == 1 {
      ((t.student-id, authors.first().student-id),)
    } else {
      ((t.team, authors.map(a => [#a.name (#a.student-id)])),)
    }
    (
      ((t.supervisor, supervisor),)
        + team
        + ((t.completed, (place, date).filter(x => x != none).join(", ")),)
    )
  }
  let single = authors.len() == 1
  let lines = (
    (103.34mm - top-margin, big, strong(university)),
    (8.42mm, middle, study-center),
    (16.68mm, 1em, strong(document-type)),
    (7.70mm, small, if study-program != none [#t.in-program #study-program]),
    (
      15.84mm,
      small,
      if variant == "thesis" { t.for-degree } else if (
        course != none
      ) { t.in-course },
    ),
    (8.59mm, big, if variant == "thesis" { degree } else { course }),
    (16.59mm, small, t.on-topic),
    (7.96mm, 1em, strong(title)),
    (7.96mm, 1em, subtitle),
    (
      if subtitle != none { 16.22mm } else { 8.26mm },
      small,
      if single {
        t.by
      },
    ),
    (7.96mm, 1em, if single { authors.first().name }),
  )
  _fit(
    lines
      + _rows(rows + details, 24.68mm, 7.32mm, small)
      + ((2 * 7.32mm, 1em, notice),),
  )
}
