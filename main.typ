// Entry point of the paper. Build with `scripts/build.ps1` (Windows) or
// `scripts/build.sh` (Linux/macOS), or preview live with Tinymist in VS Code.
//
// All settings live in the `paper.with(...)` call below; formatting lives in
// template/, the manuscript text in chapters/ and appendix/. The task
// description of the module, the module description and the examiner take
// precedence over the defaults (docs/user-guide.de.md, section 1).

#import "/template/lib.typ": (
  caption-source, fom-confidentiality-notice, fom-declaration, full-page, paper,
  signature-lines,
)

#show: paper.with(
  // Guideline of the Hochschulbereich; the lecturer or first examiner may
  // decide otherwise (docs/requirements.md):
  //   "it"       IT-Management, Ingenieurwesen (Leitfaden März 2024, V. 1.4)
  //   "general"  Wirtschaft & Management, Gesundheit & Soziales, Recht
  //              (Leitfaden zur formalen Gestaltung, Stand Januar 2024)
  guideline: "it",
  // "projektarbeit", "kleine-seminararbeit", "grosse-seminararbeit",
  // "hausarbeit", "expose", "bachelor-thesis", "master-thesis"
  paper-type: "projektarbeit",
  // Citation style allowed by the guideline:
  //   "it":      "footnote" (default), "harvard", "ieee"
  //   "general": "footnote" (default, with Stichwort), "harvard"
  // citation-style: "harvard",
  // Scope of the text part in words, from the module description: e.g.
  // (2700, 3300) for "ca. 3.000 Wörter" with ±10 %. Bachelor theses default
  // to (6000, 12000) (RPO § 30). The synthetic example is much shorter.
  word-limit: (500, 800),
  // Font: "Times New Roman" in 12 pt (default) or "Arial" in the size the
  // guideline names (IT 11 pt, general 11.5 pt; footnotes 9.5 pt):
  // font: "Arial",
  // The look of two submitted LaTeX papers, each off by default because the
  // FOM samples show otherwise (docs/user-guide.de.md, section 1); the last
  // two with the IT guideline only:
  // header-rule: true, toc-bold-chapters: true,
  // small-captions: true, italic-authors: true,

  // Title page (IT guideline 5.1 and Anhang I; general guideline 2.1 and
  // Anhang 3/4). For theses the FOM provides the title page in the online
  // campus; it can replace the generated one:
  // title-page: full-page(image("private/titelblatt.svg")),
  title: [Plausibilitätsprüfung von Sensordaten in einem Gewächshaus-Messnetz],
  subtitle: [Prototyp und Auswertung einer synthetischen Messreihe],
  study-center: [Hochschulzentrum Musterstadt],
  study-program: [Informatik],
  // Lehrveranstaltung or module, for all papers except theses:
  course: [Projektmanagement und Softwareentwicklung],
  // For theses and the general guideline's title page:
  // degree: [Bachelor of Science (B.Sc.)],
  // For the general guideline's seminar title page: semester: "4. Semester",
  authors: (
    (name: "Erika Musterfrau", student-id: "000000"),
  ),
  // Betreuung; for theses the first examiner (Erstgutachter).
  supervisor: "Prof. Dr. Max Beispiel",
  // Use strings for dates like "23. Oktober 2026": in [markup] a leading
  // "23." would start a numbered list.
  date: "23. Oktober 2026",
  // Place of completion, printed with the date (IT guideline 5.1).
  place: "Musterstadt",
  // Further rows below the title page fields, e.g. module-specific ones:
  details: (
    (
      [Hinweis],
      [Synthetische Beispielarbeit der Vorlage; alle Daten sind erfunden.],
    ),
  ),
  // Logo files stay in private/ (not in Git). SVG and PNG work directly;
  // convert a PDF logo first: scripts/pdf-to-svg.ps1 private/fom-logo.pdf
  // The sample of IT Anhang I has a logo 2.58 cm high:
  // logo: image("private/fom-logo.svg", height: 2.58cm),

  // Optional pages. The Sperrvermerk in the guidelines' wording; agree on it
  // with the supervisor and the company:
  // confidentiality-notice: fom-confidentiality-notice(),
  // preface: [ ... ],
  // The declaration is attached as the last page with the IT guideline and
  // omitted with the general one (it is confirmed at exam registration).
  // Place and date can be filled in, a prescribed form replaces it:
  // declaration: fom-declaration(place-date: [Musterstadt, 23.10.2026]),
  // declaration: full-page(image("private/declaration.svg")),
  // declaration: none,

  abbreviations: yaml("abbreviations.yaml"),
  // Glossary (IT guideline 5.1), entries with key, short and description,
  // used in the text with @key like abbreviations:
  // glossary: yaml("glossary.yaml"),
  // List of formula symbols, only if formulas are used extensively:
  // symbols: (($x_i$, [Messwert $i$]), ($s$, [Standardabweichung])),

  // Back matter, placed in the order of the guideline. Paths start with "/"
  // (project root). If the module puts the bibliography into a chapter
  // ("2.4 Literatur"), write `#bibliography-here()` below that heading.
  bibliography: "/references.bib",
  // Quellenverzeichnis for interviews, norms, company documents:
  // source-list: "/sources.bib",
  ai-tools: "/ai-tools.bib",
  // Another order of the back matter, only with the IT guideline (6.3):
  // back-matter: ("appendix", "bibliography", "source-list", "ai-tools"),
  appendix: [
    #include "appendix/01-ai-prompts.typ"
    #include "appendix/02-screens.typ"
  ],
)

#include "chapters/01-introduction.typ"
#include "chapters/02-background.typ"
#include "chapters/03-implementation.typ"
#include "chapters/04-conclusion.typ"
