// IT guideline, footnote citation, Projektarbeit in a group: footnote
// citations, the KI-Verzeichnis with the AI tool in the running text, the
// document checks for citations and the declaration in group work. Run by
// tests/run.sh, which lists the expected text and findings.

#import "/template/lib.typ": authored-by, caption-source, paper

#show: paper.with(
  guideline: "it",
  paper-type: "projektarbeit",
  title: [Zitiertest],
  study-program: [Informatik],
  course: [Beispielmodul],
  authors: (
    (name: "Alex Beispiel", student-id: "111111"),
    (name: "Sam Muster", student-id: "222222"),
  ),
  supervisor: "Prof. Dr. Erika Test",
  date: "23. Oktober 2026",
  place: "Musterstadt",
  bibliography: ("/references.bib", "/tests/it.bib"),
  ai-tools: "/ai-tools.bib",
)

= Zitate
#authored-by("Alex Beispiel")

Indirekt.#footnote[Vgl. @alpha2022speicherformate[S.~12].]
Direkt.#footnote[@mustermann2021grundlagen[S.~23--25].]
Mehrere Quellen.#footnote[Vgl. @alpha2022speicherformate[S.~12]; @beispiel2023ausreisser[S.~104--107].]
Drei Autoren.#footnote[Vgl. @satzmuster2020drei[S.~3].]
Online ohne Datum.#footnote[Vgl. @blog2026ohnedatum[o.~S.]]
Online mit Datum.#footnote[Vgl. @beispielorg2025archivierung[o.~S.]]
KI-Werkzeug im Fließtext @anthropic2026claude.

// Same first author and year, cited against the order of the bibliography.
Zweiter Titel.#footnote[Vgl. @muster2024zweiter[S.~2].]
Erster Titel.#footnote[Vgl. @muster2024erster[S.~1].]

@tab-quelle zeigt eine Quelle in der Beschriftung.

#figure(
  table(
    columns: 2,
    [a], [b],
  ),
  caption: [Tabelle mit Quelle #caption-source[In Anlehnung an @gerhards2009syslog[S.~5].]],
) <tab-quelle>

// Deliberate mistakes that the checks report.
Fließtext @gerhards2009syslog[S.~1].
Doppelter Punkt.#footnote[Vgl. @gerhards2009syslog[S.~3~ff.].]
KI in der Fußnote.#footnote[Vgl. @anthropic2026claude.]
@fig-eigen zeigt eine eigene Darstellung.

#figure(
  rect(width: 2cm, height: 1cm),
  caption: [Eigene Abbildung #caption-source[Eigene Darstellung]],
) <fig-eigen>

// Footnotes at the end of a full page: their entries continue on the next
// page, where the checks must still see the citations as footnotes.
#pagebreak()
#v(20cm)
Satz am Seitenende.#footnote[Vgl. @mustermann2024plausibilitaet[S.~48]. #lorem(30)]#footnote[Vgl. @mustermann2021grundlagen[S.~24]. #lorem(30)]#footnote[Vgl. @beispiel2023ausreisser[S.~105]. #lorem(30)]
