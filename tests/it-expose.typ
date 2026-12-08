// IT guideline, footnote citation, Exposé: the smallest document, without
// KI-Verzeichnis and appendix, with the bibliography as a section of the
// text (`bibliography-here`) and the optional look of the submitted LaTeX
// papers (header rule, bold TOC chapters, small captions, italic authors).
// Run by tests/run.sh.

#import "/template/lib.typ": bibliography-here, paper

#show: paper.with(
  guideline: "it",
  paper-type: "expose",
  title: [Ein synthetisches Exposé],
  study-program: [Informatik],
  course: [Exposé],
  authors: ((name: "Alex Beispiel", student-id: "111111"),),
  supervisor: "Prof. Dr. Erika Test",
  date: "23. Oktober 2026",
  place: "Musterstadt",
  bibliography: "/references.bib",
  header-rule: true,
  toc-bold-chapters: true,
  small-captions: true,
  italic-authors: true,
)

= Problemstellung

Ein Satz mit Quelle.#footnote[Vgl. @mustermann2024plausibilitaet[S.~47].]

= Vorgehen

Ein weiterer Satz.

= Literatur
#bibliography-here()
