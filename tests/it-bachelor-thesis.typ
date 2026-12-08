// IT guideline, footnote citation, Bachelor-Thesis: title page after
// Anhang I, the Sperrvermerk directly after the title page without page
// number, the default word limit of RPO § 30 (reported as outside), and
// the declaration as last page. Run by tests/run.sh.

#import "/template/lib.typ": fom-confidentiality-notice, paper

#show: paper.with(
  guideline: "it",
  paper-type: "bachelor-thesis",
  title: [Eine synthetische Bachelor-Thesis],
  study-center: [Hochschulzentrum Musterstadt],
  study-program: [Informatik],
  degree: [Bachelor of Science (B.Sc.)],
  authors: ((name: "Alex Beispiel", student-id: "111111"),),
  supervisor: "Prof. Dr. Erika Test",
  date: "23.10.2026",
  confidentiality-notice: fom-confidentiality-notice(),
  bibliography: "/references.bib",
)

= Einleitung

Ein Satz.#footnote[Vgl. @mustermann2024plausibilitaet[S.~47].]
