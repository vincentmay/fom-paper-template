// IT guideline, short reference in the text (Harvard, 6.2.3), kleine
// Seminararbeit: citations in parentheses written by the author, the AI
// tool in the text, a figure source after the caption, and a citation in a
// footnote that the checks report. Set in Arial with a glossary and the
// appendix before the bibliography (6.3). Run by tests/run.sh.

#import "/template/lib.typ": caption-source, paper

#show: paper.with(
  guideline: "it",
  paper-type: "kleine-seminararbeit",
  citation-style: "harvard",
  title: [Kurzbelege im Text],
  study-program: [Informatik],
  course: [Wissenschaftliches Arbeiten],
  authors: ((name: "Alex Beispiel", student-id: "111111"),),
  supervisor: "Prof. Dr. Erika Test",
  date: "23. Oktober 2026",
  place: "Musterstadt",
  word-limit: (20, 200),
  // tests/bom.bib starts with a byte order mark.
  bibliography: ("/references.bib", "/tests/it.bib", "/tests/bom.bib"),
  ai-tools: "/ai-tools.bib",
  appendix: [= Übersicht der KI-Prompts <app-prompts>
    Prompts in Kurzform.],
  back-matter: ("appendix", "bibliography", "source-list", "ai-tools"),
  glossary: (
    (
      key: "messnetz",
      short: "Messnetz",
      description: [Verbund von Sensoren an mehreren Messpunkten.],
    ),
  ),
  font: "Arial",
)

= Einleitung

Sinngemäß (vgl. @mustermann2024plausibilitaet[S.~47]). Wörtlich „Zitat“ (@mustermann2021grundlagen[S.~23]). Vier Autoren (vgl. @alpha2022speicherformate[S.~12]), zwei Autoren (vgl. @beispiel2023ausreisser[S.~104]), drei Autoren (vgl. @satzmuster2020drei[S.~3]), ein Tagungsbeitrag (vgl. @tagung2025beitrag[S.~4]), eine Datei mit Byte Order Mark (vgl. @bom2020erster[S.~2]). Ein @messnetz. KI-Werkzeug @anthropic2026claude.

@fig-quelle zeigt eine Abbildung mit Quelle.

#figure(
  rect(width: 2cm, height: 1cm),
  caption: [Abbildung mit Quelle #caption-source[in Anlehnung an @gerhards2009syslog[S.~5]]],
) <fig-quelle>

// Deliberate mistake that the checks report.
Fußnote mit Quelle.#footnote[Vgl. @gerhards2009syslog[S.~1].]
