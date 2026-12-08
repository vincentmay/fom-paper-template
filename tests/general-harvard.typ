// General guideline, Harvard-Style in the text (3.2), Hausarbeit: citations
// in parentheses written by the author, the AI application in parentheses,
// the source line below a table, and a citation in a footnote that the
// checks report. Run by tests/run.sh.

#import "/template/lib.typ": caption-source, paper

#show: paper.with(
  guideline: "general",
  paper-type: "hausarbeit",
  citation-style: "harvard",
  title: [Belege im Text],
  study-program: [Business Administration],
  degree: [Bachelor of Arts (B.A.)],
  course: [Beispielmodul],
  authors: ((name: "Alex Beispiel", student-id: "111111"),),
  supervisor: "Prof. Dr. Erika Test",
  date: "23.10.2026",
  word-limit: (10, 400),
  bibliography: "/tests/general.bib",
  ai-tools: "/tests/general-ai-tools.bib",
)

= Einleitung

Sinngemäß (vgl. @anger2019[S.~12]). Wörtlich „Zitat“ (@berg2021[S.~15]). Drei Verfasser (vgl. @bunt2017[S.~101]). Online (vgl. @test2025web[o.~S.]). KI (vgl. @chatbot2026[Zugriff am 01.10.2026]). @tab-quelle zeigt eine Tabelle.

#figure(
  table(
    columns: 2,
    [a], [b],
  ),
  caption: [Werte #caption-source[Eigene Darstellung]],
) <tab-quelle>

// Deliberate mistake that the checks report.
Fußnote.#footnote[Vgl. @anger2019[S.~1].]
