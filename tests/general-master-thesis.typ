// General guideline, Harvard-Style, Master-Thesis: title page after
// Anhang 4, no declaration, a missing degree that the checks report. Run by
// tests/run.sh.

#import "/template/lib.typ": paper

#show: paper.with(
  guideline: "general",
  paper-type: "master-thesis",
  citation-style: "harvard",
  title: [Eine synthetische Master-Thesis],
  study-program: [Wirtschaft & Management],
  authors: ((name: "Alex Beispiel", student-id: "111111"),),
  supervisor: "Prof. Dr. Erika Test",
  date: "23.10.2026",
  word-limit: (10, 100),
  bibliography: "/tests/general.bib",
)

= Einleitung

Ein Satz (vgl. @anger2019[S.~12]).
