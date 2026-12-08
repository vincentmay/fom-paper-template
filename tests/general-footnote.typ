// General guideline, footnote citation with Stichwort (Chicago-Style, 3.2),
// große Seminararbeit: title page after Anhang 3, captions above with a
// source line, a captioned formula, the bibliography split by initial
// letter with "Internetquellen", the KI-Hilfsmittelverzeichnis, the
// Sperrvermerk before the text, no declaration, and mistakes that the checks
// report. Run by tests/run.sh.

#import "/template/lib.typ": caption-source, fom-confidentiality-notice, paper

#show: paper.with(
  guideline: "general",
  paper-type: "grosse-seminararbeit",
  title: [Fußnoten mit Stichwort],
  study-program: [Business Administration],
  degree: [Bachelor of Arts (B.A.)],
  semester: "4. Semester",
  course: [Beispielmodul],
  authors: ((name: "Alex Beispiel", student-id: "111111"),),
  supervisor: "Prof. Dr. Erika Test",
  date: "23.10.2026",
  confidentiality-notice: fom-confidentiality-notice(),
  word-limit: (40, 400),
  bibliography: "/tests/general.bib",
  ai-tools: "/tests/general-ai-tools.bib",
  appendix: [= Fragebogen <app-fragebogen>
    Ein Anhang steht vor dem Literaturverzeichnis.],
)

= Einleitung

Die Einleitung nennt den Leitfaden. Ein Satz.#footnote[Vgl. @anger2019[S.~12].] Ein Sammelwerk.#footnote[@berg2021[S.~15].] Drei Verfasser.#footnote[Vgl. @bunt2017[S.~101].] Ein Namenszusatz.#footnote[Vgl. @vonschubert2020[S.~3].] Online.#footnote[Vgl. @kaiser2015web[o.~S.]] Chronologisch.#footnote[Vgl. @bunt2017[S.~102]; @anger2019[S.~13].] KI.#footnote[Vgl. @chatbot2026[Zugriff am 01.10.2026].] Siehe @app-fragebogen.

= Hauptteil

Eine Einführung in das Kapitel mit @fig-quelle und @formel-summe.

== Abbildung

Text vor der Abbildung.

#figure(
  rect(width: 2cm, height: 1cm),
  caption: [Konzeption #caption-source[In Anlehnung an @anger2019[S.~8]]],
) <fig-quelle>

#figure(
  kind: "formula",
  $ s = a + b. $,
  caption: [Summe zweier Werte],
) <formel-summe>

== Fehler

// Deliberate mistakes that the checks report.
Falsche Reihenfolge.#footnote[Vgl. @anger2019[S.~1]; @bunt2017[S.~2].] Klein.#footnote[vgl. @berg2021[S.~11].] Ohne Punkt.#footnote[Vgl. @berg2021[S.~12]] Ohne Stichwort.#footnote[Vgl. @ohnestichwort2022[S.~4].]

== Abbildung am Anfang

#figure(
  rect(width: 2cm, height: 1cm),
  caption: [Am Abschnittsanfang #caption-source[Eigene Darstellung]],
) <fig-anfang>

@fig-anfang steht direkt unter der Überschrift.

= Schluss
== Ohne Einführung

Text.

== Zweiter Abschnitt

Text.
