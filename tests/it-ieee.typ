// IT guideline, IEEE, große Seminararbeit in English: options that the
// example paper does not use. Team title page, English labels, two-sided
// layout, Sperrvermerk after the title page, preface, authored-by, symbol
// list, IEEE citations with the AI tool in parentheses, two algorithms with
// their list, a full-page declaration form and an appendix with a single
// level, and an unnumbered heading that the TOC omits. Run by
// tests/run.sh.

#import "/template/lib.typ": (
  authored-by, fom-confidentiality-notice, full-page, paper, signature-lines,
)

#show: paper.with(
  guideline: "it",
  paper-type: "grosse-seminararbeit",
  citation-style: "ieee",
  title: [Test Document for Template Options],
  study-program: [Computer Science],
  course: [Sample Module],
  authors: (
    (name: "Alex Example", student-id: "111111"),
    (name: "Sam Sample", student-id: "222222"),
  ),
  supervisor: "Prof. Dr. Jane Doe",
  date: "2026-10-23",
  place: "Sample City",
  confidentiality-notice: fom-confidentiality-notice(
    place-date: [Sample City, 2026-10-23],
  ),
  preface: [A preface is not listed in the table of contents.],
  lang: "en",
  region: "US",
  two-sided: true,
  abbreviations: (),
  symbols: (
    ($x_i$, [Measured value $i$]),
    ($sigma$, [Standard deviation]),
  ),
  declaration: full-page(image("/tests/synthetic-form.svg")),
  word-limit: (300, 500),
  bibliography: "/references.bib",
  ai-tools: "/ai-tools.bib",
  appendix: [
    = Data <app-data>
    Appendix text.

    = Prompts <app-prompts>
    The prompts in short form.
  ],
)

= Introduction <sec-intro>
#authored-by("Alex Example")

Text with a reference to @app-data, a citation @gerhards2009syslog[Sect.~6.2.1] and an AI tool @anthropic2026claude. @alg-sum and @alg-max show algorithms.

#figure(
  kind: "algorithm",
  ```
  Sum(values)
    total ← 0
    for each v in values
      total ← total + v
    return total
  ```,
  caption: [Sum of a list],
) <alg-sum>

#figure(
  kind: "algorithm",
  ```
  Max(values)
    best ← first value
    for each v in values
      if v > best then best ← v
    return best
  ```,
  caption: [Maximum of a list],
) <alg-max>

= Method
#authored-by("Sam Sample", "Alex Example")

#lorem(400)

// Unnumbered headings of the text are not listed in the TOC (5.2.3).
#heading(level: 2, numbering: none)[Unnumbered remark]
#lorem(20)

= Long table

@tab-long is longer than a page: on the next page its title is repeated with „(continued)“ above the header row, and the checks recommend splitting it.

#figure(
  table(
    columns: 2,
    table.header[*Row*][*Value*],
    ..range(1, 71).map(i => ([#i], [#(i * i)])).flatten(),
  ),
  caption: [Squares of the numbers 1 to 70],
) <tab-long>
