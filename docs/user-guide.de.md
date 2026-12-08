# Anleitung für Schreibende

Kurzanleitung zum Schreiben einer Arbeit mit dieser Vorlage. Einrichtung und Build stehen in der [README](../README.md). Die Beispielarbeit (`main.typ`, `chapters/`, `appendix/`) zeigt die hier genannten Elemente; die [Beispiel-PDF](example-paper.pdf) zeigt das Ergebnis. Welche Regel woher stammt, steht in der [Anforderungsübersicht](requirements.md).

Die Vorlage setzt die beiden FOM-Leitfäden für schriftliche Arbeiten um: den Leitfaden der Hochschulbereiche IT-Management und Ingenieurwesen (März 2024, Version 1.4) und den allgemeinen „Leitfaden zur formalen Gestaltung von Seminar- und Abschlussarbeiten“ (Stand Januar 2024). Aufgabenstellung, Modulbeschreibung, Prüfungsordnung und Vorgaben der Prüfenden gehen vor (IT-Leitfaden 7.1). Die Vorlage bestätigt keine vollständige Konformität.

## 1. Einstellungen für die eigene Arbeit

Alle Einstellungen stehen an einer Stelle: im Aufruf `paper.with(...)` in `main.typ`. Die Kommentare dort nennen die zulässigen Werte.

| Einstellung | Wert | Woher |
|---|---|---|
| `guideline` | `"it"` (IT-Management, Ingenieurwesen, also auch Informatik und Wirtschaftsinformatik) oder `"general"` (Wirtschaft & Management, Gesundheit & Soziales, Recht; Liste im Anhang 13 des allgemeinen Leitfadens) | Hochschulbereich des Studiengangs; die Lehrenden des Moduls bzw. die Erstgutachterin oder der Erstgutachter können einen anderen Leitfaden festlegen |
| `paper-type` | `"projektarbeit"`, `"kleine-seminararbeit"`, `"grosse-seminararbeit"`, `"hausarbeit"`, `"expose"`, `"bachelor-thesis"`, `"master-thesis"` | Prüfungsform im Studienverlauf bzw. in der Modulbeschreibung |
| `citation-style` | IT: `"footnote"` (Standard), `"harvard"`, `"ieee"`; allgemein: `"footnote"` (Standard, mit Stichwort), `"harvard"` | Aufgabenstellung oder Absprache mit der Betreuung; ein Stil pro Arbeit |
| `word-limit` | `(min, max)` in Wörtern, z. B. `(2700, 3300)` für „ca. 3.000 Wörter“ bei ±10 % | Modulbeschreibung oder Aufgabenstellung; Bachelor-Thesis voreingestellt auf 6.000–12.000 (RPO § 30) |
| `title`, `subtitle`, `study-program`, `course`, `degree`, `semester`, `study-center` | Angaben des Titelblatts | Aufgabenstellung, Thema der Anmeldung (bei der Thesis exakt wie angemeldet) |
| `authors` | Name und Matrikelnummer; mehrere Einträge bei Gruppenarbeiten | — |
| `supervisor`, `date`, `place` | Betreuung bzw. Erstgutachter, Abgabe- oder Fertigstellungsdatum, Ort | — |
| `details` | zusätzliche Zeilen auf dem Titelblatt, z. B. Projektkürzel | Vorlage des Moduls |
| `font` | `"Times New Roman"` (Standard, 12 pt, Fußnoten 10 pt) oder `"Arial"` (IT 11 pt, allgemein 11,5 pt, Fußnoten 9,5 pt) | IT-Leitfaden 5.2.2, allgemeiner Leitfaden 1.2 Nr. 2; die Größen setzt die Vorlage |
| `back-matter` | nur IT: andere Reihenfolge von Literaturverzeichnis, Quellenverzeichnis, KI-Verzeichnis und Anhang, z. B. `("appendix", "bibliography", "source-list", "ai-tools")` | IT-Leitfaden 6.3 („auch andere Anordnungen“); der allgemeine Leitfaden schreibt die Reihenfolge vor (1.1) |

Beispiele aus Aufgabenstellungen der Informatik:

- „Projektarbeit, ca. 3.000 Wörter, ca. 8 Wochen Bearbeitungszeit“: `paper-type: "projektarbeit"`, `word-limit: (2700, 3300)`.
- „Große Seminararbeit, ca. 4.000 Wörter“: `paper-type: "grosse-seminararbeit"`, `word-limit: (3600, 4400)`.
- „Seminararbeit mit ca. 2000 Wörtern (+/- 10 %)“ im Modul Wissenschaftliches Arbeiten: `paper-type: "kleine-seminararbeit"`, `word-limit: (1800, 2200)`.
- „pro Bearbeiter ca. 2000 Wörter“ in einer Gruppe von drei: `word-limit: (5400, 6600)`; die Anteile mit `#authored-by` kennzeichnen.

Beträgt der Theorie-Praxis-Transfer laut Modul mindestens 25 % und steht in einem eigenen Gliederungspunkt, ist das eine Aufgabe für die Gliederung; die Vorlage prüft es nicht.

**Titelblatt.** Die Vorlage setzt das Titelblatt nach dem Muster des Leitfadens: bei Abschlussarbeiten Anhang I (IT) bzw. Anhang 4 (allgemein) mit „zur Erlangung des Grades eines“, Erstgutachter, Matrikelnummer und Abgabedatum; bei anderen Arbeiten im IT-Bereich die Angaben aus Abschnitt 5.1 (Betreuung, Ort und Datum der Fertigstellung), im allgemeinen Leitfaden das linksbündige Muster aus Anhang 3 („Berufsbegleitender Studiengang zum …“, Semester, „Seminararbeit in …“). Fehlende Pflichtangaben meldet der Build. Passen viele Zeilen (Projektteam, Zeilen aus `details`) nicht auf die Seite, rücken die großen Abstände des Musters gleichmäßig zusammen; das Titelblatt bleibt eine Seite. Für Abschlussarbeiten stellt die FOM nach der Anmeldung ein Titelblatt im Online-Campus bereit (allgemeiner Leitfaden 2.1); dieses kann das erzeugte ersetzen: PDF nach `private/` legen, mit `scripts/pdf-to-svg.ps1` umwandeln und `title-page: full-page(image("private/titelblatt.svg"))` setzen.

Werte in eckigen Klammern sind Typst-Markup. Beginnt ein Wert mit einer Zahl und einem Punkt (`[4. Semester]`, `[23. Oktober 2026]`), entsteht eine nummerierte Liste; solche Werte als Text in Anführungszeichen schreiben: `"4. Semester"`.

**Aussehen früherer LaTeX-Arbeiten (optional, standardmäßig aus).** Vier Einstellungen geben einer Arbeit das Aussehen der LaTeX-Vorlage, mit der zwei eingereichte Arbeiten gesetzt wurden ([Parity-Bericht](parity-report.md)). Kein FOM-Dokument verlangt sie, und die Muster der FOM zeigen jeweils etwas anderes; deshalb sind sie aus.

| Einstellung | Wirkung | Erlaubt? | Warum standardmäßig aus |
|---|---|---|---|
| `header-rule: true` | Linie unter der Seitenzahl | beide Leitfäden: keine Regel dazu, die Kopfzeile trägt die Seitenzahl (IT 5.2.1, allgemein 1.2 Nr. 10) | der allgemeine Leitfaden, selbst nach seinen Regeln gesetzt, zeigt keine Linie |
| `toc-bold-chapters: true` | Kapitel und Verzeichnisse im Inhaltsverzeichnis fett, ohne Punktlinie | beide: keine Regel zur Gestaltung des Inhaltsverzeichnisses | das Inhaltsverzeichnis des allgemeinen Leitfadens setzt alle Einträge normal mit Punktlinie |
| `small-captions: true` | Beschriftungen eine Stufe kleiner, „Abbildung 1:“ fett | nur IT: keine Regel zu Größe und Schnitt; mit dem allgemeinen Leitfaden nicht erlaubt (Beschriftungen fett in Textgröße, 1.2 Nr. 8), der Build bricht dann ab | die Beschriftungen stehen in Textgröße wie der Text |
| `italic-authors: true` | Verfassernamen in Fußnoten und Literaturverzeichnis kursiv | nur IT: die Form der Zitation ist „gestaltbar“ (6.2.3), einheitlich muss sie sein; beim allgemeinen Leitfaden ohnehin kursiv | die Beispiele des IT-Leitfadens (Abbildung 7, Anhang II) setzen Namen gerade |

## 2. Neue Arbeit anlegen

1. Auf GitHub aus dieser Vorlage ein eigenes (privates) Repository erzeugen und lokal öffnen. Darin wird die eigene Arbeit mit Texten, Daten, Code und Ergebnissen versioniert; Zugangsdaten gehören nie in Git; Unterschriften, lizenzierte Volltexte und offizielle Originale bleiben standardmäßig außerhalb (Abschnitt 9).
2. Die Einstellungen aus Abschnitt 1 in `main.typ` setzen.
3. Die Beispielkapitel in `chapters/` und `appendix/` ersetzen und die `#include`-Zeilen in `main.typ` anpassen. `figures/`, `data/`, `code/`, `references.bib`, `ai-tools.bib` und `abbreviations.yaml` leeren oder ersetzen.
4. Während des Schreibens die Live-Vorschau in VS Code (Tinymist, `Strg+K V`) nutzen; vor der Abgabe `scripts/build.ps1` bzw. `scripts/build.sh` ausführen.

Mit dem allgemeinen Leitfaden in der Einleitung angeben, welchem Leitfaden die Arbeit folgt (Präambel des Leitfadens), z. B.: „Die formale Gestaltung folgt dem Leitfaden zur formalen Gestaltung von Seminar- und Abschlussarbeiten der FOM (Stand Januar 2024).“

## 3. Text schreiben

```typ
= Kapitelüberschrift <sec-kapitel>
Kurze Einführung in das Kapitel.
== Abschnitt
Normaler Absatz. Leerzeile beginnt einen neuen Absatz. *Fett* und _kursiv_ sparsam einsetzen.
Ein Verweis auf @sec-kapitel ergibt „Abschnitt 1“.#footnote[Eine Fußnote.]
```

Kapitel beginnen auf einer neuen Seite. Überschriften bis Ebene 4 werden nummeriert. Ein einzelner Unterabschnitt (3.3.1 ohne 3.3.2) wird beim Build gemeldet, mit dem allgemeinen Leitfaden auch eine fehlende Einführung zwischen Kapitel und erstem Unterabschnitt (2–4 Sätze) und eine Abbildung direkt am Abschnittsanfang. Wörtliche Zitate stehen in deutschen Anführungszeichen; längere Zitate mit `#quote(block: true)[…]`, im IT-Leitfaden eingerückt und kursiv, im allgemeinen einzeilig.

Den **Umfang** gibt der Build bei jedem Lauf aus („… words in the text part …, footnotes: …, … pages“) und warnt außerhalb von `word-limit`. Gezählt wird der Textteil ohne Abbildungen, Tabellen, Formeln, Quelltexte, Verzeichnisse, Literatur und Anhang (allgemeiner Leitfaden 1.2); Fußnoten stehen getrennt daneben, weil kein Leitfaden festlegt, ob sie zählen. Zitate werden nicht als Wörter gezählt, jeder Querverweis und jede Abkürzung mit `@key` als ein Wort. Die Zahl ist deshalb eine gute Näherung, kein exakter Wert eines Textprogramms; bei knappen Grenzen den Text selbst nachzählen. Text, der nicht zählen soll, mit `#[…] <no-wc>` markieren.

## 4. Zitieren

Literatur steht im BibLaTeX-Format in `references.bib` (Zotero, Abschnitt 4.4). Die FOM verlangt bei jedem Zitierstil Seitenangaben; der Build listet Zitate ohne Fundstelle als Hinweis auf. Bei jedem Zitat die **konkrete Belegseite** angeben, nicht den Seitenbereich des ganzen Artikels; Quellen ohne Seiten mit Abschnitt oder `o.~S.` zitieren. Sinngemäße Übernahmen erhalten „Vgl.“, wörtliche Zitate nicht. Nur zitieren, was in der Quelle selbst gelesen wurde.

### 4.1 Fußnoten (`citation-style: "footnote"`, Standard)

Eine Fußnote mit Quelle ist eine normale Typst-Fußnote. Sie beginnt groß und endet mit einem Punkt. Bezieht sie sich auf einen Satz, steht sie vor dem Satzpunkt, bei einem ganzen Absatz nach dem letzten Punkt.

| Eingabe | IT-Leitfaden | Allgemeiner Leitfaden |
|---|---|---|
| `Satz#footnote[Vgl. @key[S.~47].].` | Vgl. Mustermann, E., 2024, S. 47. | Vgl. *Mustermann, E.*, Plausibilität, 2024, S. 47. |
| `„Zitat.“#footnote[@key[S.~58].]` | Mustermann, E., 2024, S. 58. | *Mustermann, E.*, Plausibilität, 2024, S. 58. |
| `#footnote[Vgl. @a[S.~12]; @b[S.~104].]` | Vgl. Alpha, A. et al., 2022, S. 12; Beispiel, M., Muster, L., 2023, S. 104. | Quellen in **chronologischer** Reihenfolge, sonst warnt der Build |
| `#footnote[Vgl. @web[o.~S.]]` | Vgl. Beispielorganisation e.V., 2025, o. S. | Vgl. *Kaiser, K.*, Online, 2015, o. S. |

- **Stichwort (allgemeiner Leitfaden):** Jede Quelle braucht im Feld `shorttitle` ein Stichwort aus ein bis zwei Wörtern, z. B. `shorttitle = {Wissenschaftliches Arbeiten}`. Fehlt es, warnt der Build, und Typst setzt den ganzen Titel ein.
- **„et al.“:** IT-Leitfaden ab vier Autoren, allgemeiner Leitfaden ab drei; im Literaturverzeichnis werden alle genannt. Fehlt das Jahr, erscheint „o. J.“, fehlt der Verfasser, „o. V.“.
- Endet die Fundstelle selbst auf einen Punkt (`o.~S.`, `S.~3~f.`, `S.~3~ff.`), keinen zweiten Punkt setzen; der Build warnt bei „..“.
- Zitate gehören in Fußnoten; der Build warnt bei `@key` im Fließtext (Ausnahme: KI-Werkzeuge im IT-Leitfaden, Abschnitt 6). Namen im Text schreibt man aus („Mustermann unterscheidet …“) und belegt sie in der Fußnote.
- „ebd.“ setzt die Vorlage nicht; beide Leitfäden lassen die wiederholte Kurzangabe zu.

### 4.2 Kurzbeleg im Text (`citation-style: "harvard"`)

Die Klammer und „vgl.“ schreibt man selbst, weil Typst kein Präfix in die Klammer eines Zitats setzen kann:

| Eingabe | IT-Leitfaden | Allgemeiner Leitfaden |
|---|---|---|
| `… Text (vgl. @key[S.~47]).` | (vgl. Mustermann, 2024, S. 47) | (vgl. Mustermann, 2024, S. 47) |
| `„Zitat“ (@key[S.~58]).` | (Mustermann, 2024, S. 58) | (Mustermann, 2024, S. 58) |

Mehrere Autoren erscheinen als „Beispiel und Muster“, ab vier (IT) bzw. drei (allgemein) als „Alpha et al.“. Fußnoten dienen dann nur Anmerkungen; ein Zitat in einer Fußnote meldet der Build. Das Literaturverzeichnis hat im allgemeinen Leitfaden kein Stichwort.

### 4.3 IEEE (`citation-style: "ieee"`, nur IT-Leitfaden)

Zitiert wird im Fließtext mit `@key[S.~12]` (ergibt „[3, S. 12]“); „vgl.“ steht vor der Klammer. Die Quellen werden nach der ersten Zitierung nummeriert.

Ein Wechsel des Stils bedeutet, die Zitate umzuschreiben (Fußnoten gegen Klammern). Schreibt ein Modul einen anderen Stil vor, kann `citation-style` auf eine CSL-Datei im Projekt zeigen (`"/styles/name.csl"`).

### 4.4 Literaturverzeichnis und Zotero

- **IT-Leitfaden:** eine alphabetische Liste, z. B. „Mustermann, Erika (2024): Titel, in: Zeitschrift, 12 (2024), Nr. 3, S. 45–67“, Webseiten mit „<URL> [Zugriff am 23.10.2026]“, DOI als Link; zwischen den Anfangsbuchstaben eine Leerzeile wie im allgemeinen Leitfaden (nicht bei IEEE).
- **Literaturverzeichnis als Kapitel:** Verlangt die Vorlage des Moduls das Literaturverzeichnis an einer Stelle im Text (etwa „2.4 Literatur“ in der Projektvorlage des Moduls KI), unter der eigenen Überschrift `#bibliography-here()` schreiben (Import aus `/template/lib.typ`); im Nachspann entfällt es dann.
- **Allgemeiner Leitfaden:** Verfasser kursiv, „(Stichwort, Jahr):“, hängender Einzug 1 cm, eine Leerzeile zwischen den Anfangsbuchstaben, Webseiten in einem eigenen Abschnitt „Internetquellen“ am Ende mit „<URL> (2015-09-30) [Zugriff 2026-10-20]“, Beiträge in Sammelwerken mit „in: *Herausgeber* (Hrsg.), Titel, Jahr, S. …“. Zeitschriftentitel in abgekürzter Form direkt in `journaltitle` schreiben (Typst übernimmt `shortjournal` nicht). Gibt es zu einem Beitrag aus einem Sammelwerk auch das Sammelwerk selbst als Eintrag, beide zitieren oder den Herausgeber-Eintrag mit `@book` und `editor` anlegen.
- **Gleicher Erstautor im selben Jahr:** Der Build warnt. Typst 0.15 vergibt die Buchstaben (2024a, 2024b) nach der Reihenfolge der ersten Zitierung statt nach dem Literaturverzeichnis; das ist ein bekannter Fehler der Zitier-Engine. Die Buchstaben von Hand prüfen, Jahr oder andere Angaben nicht verändern.
- **Quellenverzeichnis:** Interviews, Normen und Unternehmensunterlagen gehören nach dem allgemeinen Leitfaden (2.7) in ein eigenes Quellenverzeichnis: in eine zweite Datei schreiben und `source-list: "/sources.bib"` setzen. Interviews werden mit der Fundstelle im Anhang zitiert, z. B. `@interview[im Anhang Nr.~2, S.~67]`, das Protokoll steht im Anhang.
- Zotero mit [Better BibTeX](https://retorque.re/zotero-better-bibtex/): Sammlung rechtsklicken → *Sammlung exportieren* → *Better BibLaTeX*, *Keep updated* aktivieren, Ziel `references.bib`. Bei `@report` und `@thesis` das Institut bzw. die Hochschule als `publisher` eintragen; Berichtsnummern mit Bindestrich in `type` statt `number`. Preprints als `@misc` mit DOI übernehmen.

## 5. Abbildungen, Tabellen, Quelltext, Formeln

```typ
@fig-aufbau zeigt den Aufbau.
#figure(
  image("/figures/aufbau.svg", width: 80%),
  caption: [Aufbau des Messnetzes #caption-source[In Anlehnung an @key[S.~12].]],
) <fig-aufbau>
```

- Jede Abbildung, Tabelle, jedes Listing, jeder Algorithmus und jede beschriftete Formel braucht ein Label (`<fig-…>`, `<tab-…>`, …) und einen Verweis im Text **vor oder auf derselben Seite**. Fehlende Verweise lassen den Build scheitern.
- **Beschriftungen:** IT-Leitfaden: Abbildungen darunter, alles andere darüber. Allgemeiner Leitfaden: alle darüber, linksbündig und fett. Die Vorlage setzt das je nach `guideline`.
- **Quellen** stehen in `#caption-source[…]` am Ende der Beschriftung und erscheinen nicht in den Verzeichnissen. Was darin steht, hängt vom Leitfaden ab:

  | | Eingabe | Ausgabe |
  |---|---|---|
  | IT, Fußnoten | `#caption-source[In Anlehnung an @key[S.~12].]` | Fußnote an der Beschriftung |
  | IT, Harvard | `#caption-source[in Anlehnung an @key[S.~12]]` | in Klammern nach der Beschriftung |
  | IT, IEEE | `#caption-source[in Anlehnung an @key[S.~12]]` | nach der Beschriftung |
  | allgemein | `#caption-source[In Anlehnung an @key[S.~12]]` bzw. `#caption-source[Eigene Darstellung]` | Zeile „Quelle: …“ unter der Abbildung |

  Eigene Darstellungen erhalten im IT-Leitfaden **keinen** Zusatz (der Build warnt bei „Eigene Darstellung“), im allgemeinen Leitfaden **immer** „Eigene Darstellung“ (der Build warnt bei fehlender Quelle).
- Grafiken bevorzugt als SVG, Bildschirmfotos als PNG; `alt:` mit einer kurzen Beschreibung angeben. PDF-Grafiken einmal umwandeln, weil die Vorlage PDF/A erzeugt: `scripts/pdf-to-svg.ps1 figures/diagramm.pdf` (Linux/macOS: `scripts/pdf-to-svg.sh`; andere Seite mit `-Page 3` bzw. `--page 3`). Texte werden dabei zu Kurven.
- Abbildungen und Tabellen wandern als Ganzes auf die nächste Seite, wenn sie nicht mehr passen. Eine Tabelle, die länger als eine Seite ist, läuft auf der nächsten Seite weiter; dort stehen wie in IT-Leitfaden 5.6 verlangt der Titel mit „(Fortsetzung)“ und die Kopfzeile (`table.header(…)`) erneut, Zeilen werden nicht geteilt. Der Build empfiehlt trotzdem, lange Tabellen aufzuteilen (7.4). Linien: IT wie die Beispiele in 5.6 (je eine Linie unter der Kopfzeile und unter der Tabelle), allgemein ein Gitter wie in Anhang 6; eine Tabelle mit eigenem `stroke` behält genau diese Linien. Daten können aus CSV-Dateien gelesen werden (Kapitel 3 der Beispielarbeit).
- Quelltext: `raw(read("/code/datei.py").trim(), lang: "python", block: true)` in eine `figure`; Zeilen werden nummeriert, die Liste heißt Quelltextverzeichnis. Verlangt ein Modul Code als Abbildung, `figure(raw(…), kind: image)` schreiben.
- Algorithmen als Pseudocode (IT-Leitfaden 5.9.1): ein Codeblock in `figure(kind: "algorithm", …)`; Titel darüber, Zeilennummern. Das Algorithmenverzeichnis erscheint ab zwei Algorithmen.
- Formeln: `$ z_i = (x_i - macron(x)) / s $ <eq-z>`, Verweis mit `@eq-z`; sie werden fortlaufend nummeriert. Der allgemeine Leitfaden (2.5) verlangt Beschriftung und Quelle:
  ```typ
  #figure(
    kind: "formula",
    $ (a + b)^2 = a^2 + 2 a b + b^2. $,
    caption: [Erste binomische Formel #caption-source[In Anlehnung an @key[S.~44]]],
  ) <formel-binom>
  ```
  Die Vorlage rückt die Formel um 1 cm ein; der Build warnt bei Formeln ohne Beschriftung.
- Diagramme und Gantt-Diagramme: Beispiele mit den Paketen lilaq und timeliney in `chapters/03-implementation.typ`.

## 6. KI-Nutzung

KI ist in schriftlichen Arbeiten in Absprache mit den Lehrenden erlaubt, in Klausuren nicht; die Nutzung ist kenntlich zu machen (Online-Campus „KI in Prüfungen“). Die Kennzeichnung ersetzt keine wissenschaftliche Quelle.

**IT-Leitfaden (6.2.4):**

1. Werkzeug in `ai-tools.bib` als `@manual` eintragen, Modellfassung in `edition`, Art in `type` (Beispiel in der Datei).
2. Im **Fließtext** nennen: `… @anthropic2026claude …` ergibt „(Anthropic, 2026)“, bei jedem Zitierstil, auch in Arbeiten mit Fußnoten. Der Build warnt bei KI-Zitaten in Fußnoten.
3. Das KI-Verzeichnis nach dem Literaturverzeichnis folgt dem Beispiel des Leitfadens: „Anthropic. (2026). Claude Opus 5.5 (Modellkennung …) [Großes Sprachmodell]. (https://…)“.
4. Im Anhang die Prompts in Kurzform ohne Antworten auflisten, Überschrift z. B. „Übersicht der KI-Prompts“ (Beispiel: `appendix/01-ai-prompts.typ`). Fehlt ein solcher Anhang, warnt der Build.

**Allgemeiner Leitfaden (1.6, 2.9):**

1. Werkzeug als `@manual` mit `title` (System) und `edition` (Version) eintragen.
2. Wie eine Quelle zitieren, mit dem Datum der Kommunikation als Fundstelle: `#footnote[Vgl. @chatgpt[Zugriff am 01.11.2023].]` ergibt „Vgl. ChatGPT, Version 3.5, Zugriff am 01.11.2023.“; unverändert übernommene Inhalte ohne „Vgl.“, mit Harvard in Klammern im Text.
3. Das KI-Hilfsmittelverzeichnis listet „ChatGPT, Version 3.5“. Rechtschreibprüfung und Recherchewerkzeuge gehören nicht hinein.
4. Generierte, paraphrasierte oder übersetzte Texte als PDF in den ZIP-Ordner legen.

Zugang zu Datenbanken über das Hochschulnetz ist keine Erlaubnis, deren Inhalte in KI-Werkzeuge zu geben; Datenschutz und Urheberrecht gelten auch hier.

## 7. Abkürzungen und Verzeichnisse

Abkürzungen in `abbreviations.yaml` eintragen und im Text mit `@key` verwenden: Die erste Verwendung ergibt „Message Queuing Telemetry Transport (MQTT)“, jede weitere „MQTT“. Das Abkürzungsverzeichnis enthält nur verwendete Einträge, alphabetisch nach der Kurzform. In Beschriftungen die Abkürzung als normalen Text schreiben. Allgemein übliche Abkürzungen (z. B., usw.) gehören nicht hinein; nach dem allgemeinen Leitfaden dagegen auch Abkürzungen aus dem Literaturverzeichnis (Zeitschriftentitel). In zusammengesetzten Wörtern den Bindestrich mit `\` abtrennen: `@w3c\-Empfehlung`.

| Verzeichnis | Erscheint, wenn … |
|---|---|
| Abbildungs-, Tabellen-, Quelltextverzeichnis | mindestens ein Element dieser Art vorkommt |
| Algorithmenverzeichnis | IT: mindestens zwei Algorithmen („wenn mehrere“, 5.9.1); allgemein: einer |
| Abkürzungsverzeichnis | `abbreviations` Einträge hat; es listet die verwendeten |
| Symbolverzeichnis bzw. „Formel- und Symbolverzeichnis“ (allgemein) | `symbols` gesetzt ist |
| Quellenverzeichnis | `source-list` gesetzt ist |

Alle Verzeichnisse stehen ohne Nummer im Inhaltsverzeichnis. Überschriften ohne Nummer im Textteil (`#heading(numbering: none)[…]`) stehen nicht darin (IT-Leitfaden 5.2.3).

**Glossar** (IT-Leitfaden 5.1): Begriffe mit `key`, `short` (der Begriff) und `description` in eine Datei `glossary.yaml` schreiben, `glossary: yaml("glossary.yaml")` setzen und im Text wie Abkürzungen mit `@key` verwenden. Das Glossar steht nach dem Abkürzungsverzeichnis und nennt zu jedem verwendeten Begriff die Seiten, auf denen er vorkommt. Ein Stichwortverzeichnis ist nicht eingebaut.

## 8. Gruppenarbeiten

Mehrere Personen in `authors` eintragen; das Titelblatt zeigt das Projektteam mit Matrikelnummern. Die Anteile müssen nach Abschnitten oder Seiten zuzuordnen sein (RPO § 19): unter der Überschrift `#authored-by("Name")` setzen. Fehlt das, warnt der Build. Abschlussarbeiten sind keine Gruppenarbeiten; eine Thesis mit mehreren Personen bricht den Build ab.

## 9. Anhang, Sperrvermerk, Erklärung, Logo

**Anhang:** Inhalt in `appendix: [ #include "appendix/…" ]` in `main.typ`. Kapitel werden als „Anhang I“, „Anhang II“ nummeriert. Die Vorlage setzt den Anhang an die Stelle, die der Leitfaden vorsieht: IT nach dem KI-Verzeichnis, allgemein vor dem Literaturverzeichnis. Mit dem IT-Leitfaden ist auch eine andere Reihenfolge erlaubt (6.3), etwa der Anhang vor dem Literaturverzeichnis: `back-matter: ("appendix", "bibliography", "source-list", "ai-tools")`. Abbildungen und Tabellen im Anhang werden wie im Text beschriftet und belegt.

**Sperrvermerk:** nur in Absprache mit Betreuung und Unternehmen. `confidentiality-notice: fom-confidentiality-notice()` setzt den Wortlaut des Leitfadens und darunter wie in den Mustern „(Ort, Datum) (Eigenhändige Unterschrift)“ in einer Zeile; ein mit dem Unternehmen vereinbarter Text kann stattdessen als Inhalt stehen. IT: direkt nach dem Titelblatt ohne Seitenzahl und Inhaltsverzeichniseintrag, das Titelblatt zeigt „Sperrvermerk beachten!“. Allgemein: nach den Verzeichnissen vor dem Text mit römischer Seitenzahl im Inhaltsverzeichnis; ohne unterschriebene Papierfassung braucht die PDF eine eingescannte Unterschrift (Fußnote 21): `fom-confidentiality-notice(signature: image("private/signature.png", height: 1.2cm))`. Beim Upload der Thesis die Zugriffsrechte „Sperrvermerk“ wählen.

Dateien mit Unterschriften, ausgefüllte Formulare und Logos gehören in den Ordner `private/`, der von Git ausgeschlossen ist. Sollen sie im eigenen privaten Repository doch versioniert werden, ist das eine bewusste Entscheidung der Autorin oder des Autors und setzt die nötigen Rechte voraus. Zugangsdaten gehören nie in Git.

### Erklärung

Die Eigenständigkeitserklärung wird seit dem 01.03.2024 bei der Prüfungsanmeldung im Online-Campus bestätigt; eine handschriftliche Unterschrift ist nicht nötig (Online-Campus „KI in Prüfungen“, RPO §§ 15, 32).

- **IT-Leitfaden:** Die Vorlage fügt sie trotzdem als letztes Blatt ein, wie 7.2 es empfiehlt, im Wortlaut des Leitfadens, ohne Seitenzahl und ohne Eintrag im Inhaltsverzeichnis, mit den Linien für „Ort, Datum“ und „Unterschrift“ an der Stelle des Musters; bei Gruppenarbeiten ein Blatt pro Person. Der Text wird nicht verändert und bleibt auch in englischen Arbeiten deutsch.
- **Allgemeiner Leitfaden:** Sie wird nicht beigefügt (2.10). Verlangt die Betreuung sie doch: `declaration: fom-declaration()`, mit „Ort, Datum“ und „Unterschrift“ wie in Anhang 8.

Ort und Datum vorab eintragen: `declaration: fom-declaration(place-date: [Musterstadt, 23.10.2026])`. Eine eingefügte Unterschrift nur, wenn sie zugelassen ist: zusätzlich `signature: image("private/signature.png", height: 1.2cm)`. Gibt der Prüfungsausschuss einen anderen Wortlaut oder ein Formular vor, dieses verwenden:

```typ
declaration: full-page(image("private/declaration.svg")),
```

Dazu das PDF-Formular ausfüllen, mit *Drucken* → *Microsoft Print to PDF* (macOS: *Als PDF sichern*) die Formularfelder fest übernehmen und mit `scripts/pdf-to-svg.ps1 private/declaration.pdf` umwandeln; weitere Seiten mit `-Page 2` und `+` aneinanderhängen. Ein eingescanntes Formular geht auch direkt als PNG oder JPG. Ein eingefügtes Unterschriftsbild erzeugt kein kryptografisch signiertes PDF; eine vorhandene Signatur geht beim Einbinden verloren. Keine Erklärung: `declaration: none`.

### Logo

Die Muster der Leitfäden zeigen das FOM-Logo, vorgeschrieben ist es nicht. Soll eines auf das Titelblatt, die Nutzungsrechte beachten, die Datei nach `private/` legen, ein PDF-Logo mit `scripts/pdf-to-svg.ps1 private/fom-logo.pdf` umwandeln und `logo: image("private/fom-logo.svg", height: 2.58cm)` setzen; so groß und an dieser Stelle (oben 6,52 cm vom Blattrand) zeigt es das Muster in IT-Anhang I.

## 10. Vor der Abgabe

1. `scripts/build.ps1` bzw. `scripts/build.sh` ohne Fehler ausführen und jede Warnung und jeden Hinweis prüfen: Umfang, fehlende Angaben auf dem Titelblatt, Zitate an der falschen Stelle, „same first author and year“ (Buchstaben a/b), Online-Quellen.
2. Die PDF vollständig ansehen: Seitenumbrüche, große Lücken vor Abbildungen, Trennungen (höchstens drei getrennte Zeilen in Folge), einzelne Zeilen am Seitenanfang oder -ende. Sonderzeichen, die Times New Roman nicht enthält (etwa ◐), setzt Typst ohne Warnung in einer Ersatzschrift.
3. Literaturangaben stichprobenartig mit den Originalen vergleichen.
4. Online-Quellen (der Build listet sie auf), Rohdaten, Auswertungsskripte, Interviewtranskripte und Quelltexte als ZIP-Archiv zusammenstellen (Leitfaden ZIP-Erstellung im Online-Campus); bei Abschlussarbeiten als PDF, sonst nach Aufgabenstellung.
5. Bei der Thesis: Milestone-Thesis-Gespräch protokolliert und hochgeladen (Voraussetzung für den Upload), Low-Risk-Checkliste bei empirischen Arbeiten berücksichtigt.
6. Die PDF aus `build/main.pdf` fristgerecht über den Studienverlauf hochladen; für die Thesis 10–15 Minuten einplanen. Die Vorlage gibt nichts automatisch ab.

Die PDF ist PDF/A-2b mit eingebetteten Schriften, unverschlüsselt und durchsuchbar, wie IT-Leitfaden 5.10.2 und der Leitfaden zur Abschlussprüfung es verlangen. Abstände und Positionen folgen den Zahlen der Leitfäden und, wo diese keine nennen, dem nächsten FOM-Muster; jeder Wert steht mit Quelle und Messung in der [Anforderungsübersicht](requirements.md#measured-layout). „1,5-zeilig“ ist Words „1,5 Zeilen“ (20,7 pt bei Times New Roman 12 pt), wie im allgemeinen Leitfaden selbst; das ergibt gut 32 Zeilen je Seite. Absätze: 6 pt danach; Überschriften und Beschriftungen: 12 pt davor, 6 pt danach. Die Kopfzeile beginnt 2 cm unter dem Blattrand, die Seitenzahl steht mittig über dem Text, bei zweiseitigem Druck außen. Arial: `font: "Arial"` (die Größen ergeben sich aus dem Leitfaden).
