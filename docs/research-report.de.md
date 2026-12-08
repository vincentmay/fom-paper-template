# Prüfung einer modernen Projektarbeitsvorlage

Stand: 23.10.2026. Dieser Bericht ist die Recherche und Bestandsprüfung vor dem Bau dieser Vorlage; er ist als historisches Dokument erhalten. Die Vorlage selbst wurde danach in einem eigenen Arbeitsschritt erstellt. Für diese Veröffentlichung wurden Angaben zu privaten Arbeiten, Repositorys und lokalen Pfaden entfernt.

## Ergebnis und Aussagekraft

Die alte Vorlage sollte neu aufgebaut werden. Das folgt aus konkreten Problemen: nicht reproduzierbarer unveränderter Referenzstand, widersprüchliche Stilvorgaben, große vermischte Konfiguration und unzweckmäßige Buildskripte. Das Alter von LaTeX allein ist kein Auswahlkriterium.

Die engere Wahl ist **natives Typst**, **Quarto mit Typst** und **modernes LuaLaTeX/Biber** als Referenz. Für eine schlanke, hauptsächlich PDF liefernde Vorlage hat natives Typst den einfachsten Aufbau. Quarto lohnt sich, wenn Markdown, zusätzliche Ausgabeformate und wissenschaftliche Auswertungen tatsächlich genutzt werden. LaTeX bleibt sinnvoll, wenn eine konkrete Vorgabe oder übernommene komplexe Funktion damit wesentlich zuverlässiger umsetzbar ist. Das ist eine fachliche Vorauswahl, kein gemessener Sieger: Neue Kandidaten wurden hier weder installiert noch mit synthetischen Arbeiten verglichen. Die Umsetzung soll die Auswahl am repräsentativen Dokument belegen und anschließend **eine** Standardlösung liefern.

Als Referenz dienten zwei 2026 an der FOM eingereichte Arbeiten (eine Große Seminararbeit und eine Projektarbeit als Gruppenarbeit), beide mit derselben verbreiteten LaTeX-Vorlage aus der Community gesetzt. Sie sind privat und nicht Teil dieses Repositorys. Die Abgabe-PDFs lagen nicht vor; beide Arbeiten wurden aus ihren Quellen neu gebaut. Das ergibt **neu gebaute, unsignierte Prüfkopien**, keinen Nachweis der historischen Abgabefassungen. Inhalt und Satzregeln der Arbeiten wurden nicht korrigiert. Die Projektarbeit erweitert den Funktionsbedarf um Arbeitspakete, Planungsdiagramme und umfangreiche Bildanhänge.

## Maßgebliche FOM-Unterlagen

Der angemeldete [Leitfadenbereich](https://oc-digital.de/node/6199) lieferte den vollständigen IT-/Ingenieurwesen-Leitfaden. **Titelseite: März 2024, Version 1.4**, trotz älterem Dateinamen. Er wurde als Text gelesen; Titelseite und repräsentative Typografie-/Zitierseiten zusätzlich gerendert und angesehen. Die Datei liegt nicht in Git; ihren SHA-256-Präfix nennt [requirements.md](requirements.md#documents) (`e9eace77045a`).

Zusätzlich liegt der allgemeine Leitfaden, Stand Januar 2024, lokal vor. Er wird nicht mit dem fachbereichsspezifischen IT-Leitfaden vermischt. Die konkrete Prüfungsordnung, Modulaufgabe und abweichende Lehrendenvorgaben bestimmen den tatsächlichen Einzelfall. Der IT-Leitfaden sagt ausdrücklich, dass abweichende Vorgaben der Prüfenden verbindlich sind (§7.1). Eine universelle, von der Hochschule bestätigte Vorlage lässt sich daraus nicht behaupten.

Seiten unten sind **gedruckte Seiten**; bei diesem PDF ist die physische PDF-Seite jeweils acht höher.

| Gegenstand | Befund im IT-Leitfaden | Konsequenz für die Vorlage |
|---|---|---|
| Reihenfolge und Geltung | §7.1, S.40: Prüfungsordnung beachten, abweichende Vorgaben der Prüfenden verbindlich | Profil mit dokumentierter Herkunft, Datum und projektbezogenen Abweichungen |
| Papier und Ränder | §5.2.1, S.15: A4; Richtwerte oben/links 4 cm, unten/rechts 2 cm; Kopf-/Fußposition 2 cm | Diese Richtwerte als sichtbare Standardwerte; Abweichungen konfigurierbar |
| Breite | S.15 nennt etwa 140 mm Textbreite, die genannten A4-Ränder ergeben rechnerisch 150 mm | Unstimmigkeit dokumentieren; keine scheinbar exakte gleichzeitige Erfüllung behaupten |
| Text | §5.2.2, S.16: 12 pt Times New Roman, 1,5-zeilig; andere Schriften angepasst, Beispiel Arial 11 pt | Schrift tatsächlich prüfen; Ersatzschrift nicht unbemerkt als TNR ausgeben; Fontrechte beachten |
| Fußnoten und Abstände | S.16–18: Fußnoten einzeilig TNR 10 pt oder Arial 9,5 pt; Überschriften/Beschriftungen davor 12 pt, danach 6 pt; Absätze davor 0, danach 6 pt; Blocksatz | Am gerenderten PDF prüfen; Typst-leading oder CSS-line-height nicht ungeprüft mit Word-Zeilenabstand gleichsetzen |
| Gliederung | S.11–14, 16–17: Verzeichnisse im Inhaltsverzeichnis, keine Gliederungsnummer; Vorspann im Allgemeinen römisch, Text ab 1 arabisch; keine einzelne Untergliederung | Automatische Nummerierung/Verzeichnisse; unbenutzte Verzeichnisse weglassen |
| Grafiken und Tabellen | §2.3/§5.7, S.4 und 22–26: nummeriert, im Text referenziert; Tabellenüberschrift darüber, Abbildungsbeschriftung darunter | Querverweise und lange Beschriftungen exemplarisch prüfen |
| Zitationsstil | §6.2, S.34–36: Fußnoten oder Kurz-/Klammerbelege; IEEE, Harvard und APA beschrieben; innerhalb einer Arbeit einheitlich | Kein eigener zwingender FOM-2018-Stil ableitbar; Standardstil bewusst auswählen, ggf. konkrete Modulvorgabe überschreibt ihn |
| Fundstellen | S.35: Seitenangaben bei jedem Stil erforderlich | Seitenlokatoren in Beispielen und Prüfungen; seitenlose Quellen als gesonderten Fall behandeln, keine Seiten erfinden |
| Übernahmen | S.34: Text/Bild/Ton/Daten/Software referenzieren; Anpassungen kenntlich machen; auf „Eigene Darstellung“ verzichten | Eigene Herkunft intern erfassen; diesen Zusatz nicht standardmäßig unter eigene Bilder drucken |
| Literaturdaten | §6.3, S.37–38: grundsätzlich ein Verzeichnis; vollständige Daten, DOI wenn vorhanden und präzise URL bei Internetbezug | DOI/URL nicht pauschal unterdrücken; echte Metadaten behalten; konsistenter Druckstil |
| KI-Nutzung | §6.1/6.2.4, S.33, 36–37: Nutzung kennzeichnen, Verzeichnis nach Literatur, genaue Toolfassung und Kurzform der Prompts ohne Antworten im Anhang | Modell/Version, Datum, Zweck und Prompt-Kurzform dokumentierbar; keine erfundene Modellversion und kein pauschaler kompletter Chat-Export |
| PDF | §5.10.2, S.31: Schriften eingebettet, durchsuchbar, druck-/extrahierbar, ungeschützt; möglichst PDF/A-nah | Prüfen und genaue Aussage berichten; PDF/A-Einstellung allein ersetzt keine Validierung, vollständige Zertifizierung nicht als allgemeine Pflicht ausgeben |
| Weitere Abgabedaten | §5.10/7.3, S.30–31, 42–43: native flüchtige Quellen, Daten, Code etc. archivieren und je Fall mit abgeben | Abgabepaket pro Modul definieren; PDF ist Hauptziel, nicht automatisch einzige Datei |
| Erklärung | §7.2, S.40–41: offizielle Erklärung, am Ende ohne Nummer/TOC-Eintrag | Offizielle Fassung als projektbezogene Eingabe; keine erfundene Erklärung, Unterschrift oder Zustimmung einsetzen |

Die Campus-Seite [KI in Prüfungen](https://oc-digital.de/node/6326) verlangt Absprache und Transparenz. Die erlaubte Unterstützung einer Projektarbeit ist nicht mit erlaubter KI während einer Klausur gleichzusetzen. Ob für die geprüften Arbeiten zusätzliche Modulvorgaben galten, wurde nicht vollständig nachgewiesen.

## Vergleich der relevanten Lösungsfamilien

Verglichen wurden Einrichtung auf Windows/Linux/macOS, editierbare und versionierbare Quellen, Literaturlokatoren, Bild-/Tabellenverweise, Formatkontrolle, Vorschau, Wartbarkeit und Anschluss an offizielle CLI-Agenten. Die folgenden Bewertungen sind begründete Einschätzungen anhand der Primärdokumentation; keine erfundenen Benchmarks oder Volltests sämtlicher Produkte.

| Lösung | Stärken für diesen Fall | Aufwand / Grenze | Bewertung |
|---|---|---|---|
| **LuaLaTeX + Biber + latexmk** | Sehr umfassender wissenschaftlicher Satz; vorhandene `.tex`/`.bib`-Bestände und komplexe Anpassungen weiter nutzbar; LaTeX Workshop mit Vorschau/SyncTeX | TeX-Distribution, Pakete, Biber und Buildsteuerung; alte Vorlage nicht automatisch einwandfrei; `latexmk` benötigt Perl, hier nicht vorhanden | Ernsthafter Vergleichskandidat; gute Rückfalloption bei konkreten Typst-Lücken |
| **Tectonic** | Automatisierter TeX-Ansatz, bedarfsbezogene Ressourcen, kompakter Einstieg | XeTeX-basierter Ansatz, kein Ersatz für jede LuaLaTeX-Funktion; Biber-/Bestandskompatibilität gesondert nachzuweisen | Vereinfachung innerhalb der TeX-Familie prüfen, keine neue Autorensprache und kein belegter direkter Ersatz dieser Vorlage |
| **Natives Typst** | Lokale CLI, textbasierte Quellen, Watch/Editorvorschau; integrierte Bibliografie aus BibLaTeX/Hayagriva und CSL; Lokatoren und Querverweise | Eigene Sprache und Umstellung der Vorlage; alte BibLaTeX-Makros nicht übertragbar; Schriften, Zeilenabstand und verwendeter Stil praktisch prüfen | Engere Wahl für eine schlanke PDF-zentrierte Vorlage |
| **Quarto + Typst** | Markdown mit wissenschaftlichen Verweisen; Quarto bündelt Pandoc und Typst; PDF, HTML, DOCX und ausführbare Auswertungen möglich; reiner Text braucht keine R-/Python-Ausführung | Zusätzliche Konvertierungs-/Vorlagenebene; nicht jeder Markdown- oder LaTeX-Spezialfall übertragbar; native Typst-Zitation und optionales citeproc nicht unbemerkt mischen | Engere Wahl, wenn der breitere Autorenablauf den Zusatzaufwand rechtfertigt |
| **Quarto + LaTeX** | Markdown-/Auswertungsablauf mit reifem TeX-Satz und Bibliografieoptionen | Quarto plus TeX-Installation; reduziert nicht automatisch den gesamten Einrichtungsaufwand | Alternative bei benötigten LaTeX-Funktionen und gewünschtem Markdown |
| **Pandoc direkt** | Schlanker universeller Konverter, CSL-Zitation und unterschiedliche PDF-Backends | Vorlagen, Vorschau, Querverweisablauf und Projektkonventionen selbst zusammensetzen; komplexe Formate können verlustbehaftet konvertieren | Sinnvoll als Baustein; gegenüber Quarto hier erst bei nachgewiesen einfacherem Ablauf bevorzugen |
| **MyST / Jupyter Book** | Wissenschaftliches Markdown, strukturierte Projekte, Web- und Dokumentausgaben | PDF benötigt weiterhin LaTeX oder Typst, laut MyST-Dokumentation separat; zusätzliche Autoren-/Buildschicht | Relevant bei wissenschaftlichen Websites/Notebooks; für diese erste PDF-Vorlage kein belegter Zusatznutzen |
| **HTML/CSS + Vivliostyle oder Paged.js** | Webtechniken, lokale JS-Werkzeuge und CSS-Paginierung; Seiten-/Querverweise möglich | Bibliografie/CSL, akademische Ausnahmen und PDF-Prüfungen als zusätzliche Pipeline integrieren; Bildschirm-CSS allein reicht nicht | Nicht ungeeignet, aber ein eigener wissenschaftlicher Publikationsaufbau wäre zu begründen |
| **HTML/CSS + WeasyPrint** | Lokaler HTML/CSS-PDF-Renderer; aktuell auch Windows-Standalone-Programm | Bibliografie/Querverweislogik zusätzlich; Python-Einbettung braucht native Bibliotheken, Standalone vermeidet Teile dieses Aufwands | Gut bei bestehendem HTML-Publikationssystem; hier kein belegter Vorteil gegenüber integrierten Satzsystemen |
| **HTML/CSS + Prince** | Spezialisierter kommerzieller Paged-Media-Renderer | Kosten/Lizenz; kostenlose Variante setzt Logo, das nicht entfernt werden darf; Literaturpipeline zusätzlich | Für diese Vorlage keine erste Wahl ohne konkreten Zusatznutzen |
| **Word + Zotero** | Direkte Bearbeitung und Vorschau; etablierte Bibliografie-Plugins; verbreiteter Austausch mit Lehrenden | Desktop-Word nicht nativ auf allen drei Zielsystemen; DOCX-Versionierung und reproduzierbare automatische Felder/Layouts gesondert prüfen | Gute Wahl bei Word-Pflicht oder gewünschter gemeinsamer visueller Bearbeitung; beides hier nicht bestätigt |
| **LibreOffice Writer + Zotero** | Alle drei Systeme; Styles, Bibliografieintegration und PDF-Export; keine proprietäre Word-Lizenz nötig | ODT/DOCX samt Feldern und Layout als Agenten-/Git-Artefakt aufwendiger zu prüfen als Klartext; Office-Automation nicht grundsätzlich unmöglich | Echte Alternative für visuellen Office-Ablauf, aktuell nicht der gewünschte Schwerpunkt |
| **AsciiDoc + Asciidoctor PDF** | Strukturierter Klartext; direkter PDF-Satz über Ruby/Prawn; Dokumentationsfunktionen | Wissenschaftliche CSL-/Zitationsanforderungen als zusätzliche Integration prüfen | Gut für technische Dokumentation; kein nachgewiesener Vorteil für diese Literaturarbeit |
| **ConTeXt / LuaMetaTeX** | Leistungsfähiger aktiver TeX-basierter Satz, Publikations-/Layoutfunktionen | Eigene Konventionen und Umstellung; kein durch diesen Anwendungsfall begründeter Vorteil gegenüber den engeren Kandidaten | Berücksichtigt, aber kein Standardvorschlag |

Overleaf, LyX, VS Code/LaTeX Workshop, Tinymist und der Typst-Webeditor sind **Editoren beziehungsweise Betriebsformen**, nicht jeweils eigene Satzsysteme. Ein gehosteter Editor kann lokale Installation ersparen, verlangt aber passende Konto-, Material- und gegebenenfalls Aborechte. Eine Browserlösung ist nicht allein deshalb die bessere Grundlage für lokale Claude-Code-/Codex-Projekte. Klassische DTP-Werkzeuge wie InDesign/Scribus wurden wegen ihres Schwerpunkts auf visueller Seitengestaltung statt des hier benötigten Literatur-/Klartextablaufs nicht als erste Implementierungskandidaten vertieft.

### Warum noch keine endgültige Wahl?

Die FOM-Vorgaben verlangen kein exotisches Paket, das LaTeX zwingend machen würde. Umgekehrt beweisen Featurelisten nicht, dass Typst oder Quarto die tatsächlichen Schrift-/Zeilenabstände, Zitatvarianten und Verzeichnisse bereits korrekt ausgeben. Die Umsetzung soll einen kleinen repräsentativen Fall verwenden: Text mit echten Seitenlokatoren, direkte/indirekte Zitate, Onlinequelle, gleiche Autoren/Jahre, lange URL, Abbildung mit Herkunft, Tabelle, Fußnote, Querverweise, Verzeichnisse, KI-Verzeichnis und Anhang. Synthetische Inhalte und eindeutig als Testdaten erkennbare Bibliografie reichen für Techniktests; tatsächliche Behauptungen brauchen echte Quellen.

Danach eine Standardlösung, eine kurze begründete Entscheidung und reproduzierbare Einrichtung. Kein dauerhaftes Produkt mit drei parallelen Vorlagen und keinem klaren Standard. Installationsumfang, Erst-/Folgebuild und Vorschau nur als gemessen ausgeben, wenn tatsächlich gemessen; unterstützte Plattformen von den unter Windows geprüften Plattformen unterscheiden.

## Befunde an der alten LaTeX-Vorlage

Geprüft wurden die Quellen und neu gebauten PDFs der beiden Referenzarbeiten. Die Befunde beschreiben die gemeinsame LaTeX-Vorlage und ihre Konfiguration, keine Bewertung der Arbeiten.

| Priorität | Befund | Einordnung |
|---|---|---|
| Hoch | Der unveränderte LuaLaTeX-Build bricht ab, weil git-ignorierte Dateien fehlen (Logo, Unterschriftsbild) | Unveränderter Git-Stand nicht reproduzierbar; Prüfkopien erst nach Ergänzen eines Logos und Ersatz der Unterschrift durch einen sichtbaren Prüfhinweis gebaut |
| Hoch | Die Dokumentation einer Arbeit nennt APA 7; die Konfiguration verwendet `ext-authoryear-icomp`, Fußnoten-Autocite und Anpassungen für den allgemeinen Leitfaden von 2018 | Widerspruch zwischen dokumentiertem Ziel und Konfiguration |
| Mittel | Hauptdatei mit über 700 Zeilen aus Stil, Sprachlogik, Farben, Listingdefinitionen und projektspezifischem Aufbau | Inhalt und Format zu stark vermischt; neue Vorlage deutlich kleiner und konfigurierbar aufbauen |
| Mittel | Generische 12-pt-Dokumentklasse, `helvet` mit Skalierung 0,9 und Sans-Serif als Grundschrift | Exakte Entsprechung zum Beispiel Arial 11 pt nicht belegt; tatsächliche PDF-Schriften messen statt aus Paketnamen folgern |
| Mittel | Literaturkonfiguration `doi=false` und weitere Feldunterdrückung; getrennte Internetteile | Aktueller IT-Leitfaden nennt DOI/URL und grundsätzlich ein Verzeichnis; historische Anpassungen nicht blind übernehmen |
| Mittel | KI-Verzeichnis ohne genaue Modellfassung | Gegen IT-Leitfaden S. 37 unvollständig; ein Prompt-Anhang ist ein brauchbarer Ausgangspunkt |
| Mittel | Buildskripte prüfen keine Fehler, löschen Hilfsdateien und Logs oder erzwingen feste Mehrfachläufe | Ein einfacher reproduzierbarer Build, nützliche Diagnose und inkrementelle Vorschau fehlen |

Buildversuch mit MiKTeX/LuaLaTeX, `--disable-installer --no-shell-escape -interaction=nonstopmode -halt-on-error`: unverändert Exit 1, nach den beschriebenen zwei Anpassungen mit LuaLaTeX/Biber Exit 0. Keine Pakete automatisch nachinstalliert und keine Inhalte an externe Modelle zu Testzwecken versandt. Der Befund belegt dieses konkrete Setup, keine generelle Unbrauchbarkeit von LaTeX.

### Geprüfte PDF-Ausgabe

Metadaten- und Textprüfung der ganzen Dateien, visuelle Stichproben einzelner Seiten; kein vollständiges wissenschaftliches oder visuelles Seitengutachten.

- Die PDFs sind A4, unverschlüsselt und textuell extrahierbar; alle Schriften sind eingebettet. Nimbus Sans und weitere TeX-Schriften werden verwendet, nicht exakt die im Leitfaden beispielhaft genannte Arial. Nicht getaggt, PDF-Version 1.5; keine PDF/A-Validierung durchgeführt.
- **Layoutbefund:** Abbildungsbeschriftungen stehen über der Grafik. Die neue Vorlage muss beim IT-Leitfaden die Position unter Abbildungen umsetzen. Die alte Ausgabe darf deshalb nicht unverändert als Sollbild gelten.
- Das Literaturverzeichnis ist lesbar, aber nicht in APA 7 gesetzt; DOI fehlen im Druck trotz vorhandener Metadaten.
- Es bestehen Layoutwarnungen und ein nicht aufgelöster Hyperlink im Abkürzungsverzeichnis. Erfolgreicher Build bedeutet nicht fehlerfreie Verweise.
- Die Projektarbeit enthält Verzeichnisse, tiefe Gliederung, Abkürzungen, Formeln, Arbeitspaket- und Deliverabletabellen, ein Gantt-Diagramm und einen großen Bildanhang. Das Gantt-Diagramm passt auf die Seite, hat aber im Verhältnis zum Fließtext sehr kleine Beschriftungen; reine Passform ist kein Lesbarkeitsnachweis.

Konsequenz: Die neue Vorlage soll neben einer Literaturarbeit auch eine technische Projektdokumentation abdecken können. Repräsentative Diagramme, Tabellen, Quelltext, Formeln, Verzeichnisse und Anhänge gehören in die Abnahme; eine Migration der Arbeiten ist nicht beauftragt. Die alte LaTeX-Vorlage steht unter MIT-Lizenz; bei Übernahme einschlägiger Teile wäre der Lizenzhinweis zu erhalten (übernommen wurde nichts). Daraus folgen keine Rechte an Logos, Studienarbeiten, Screenshots oder Unterschriften.

## Literaturrecherche ist eine eigene Integration

Die Vorlage muss standardisierte Literaturdaten und präzise Fundstellen verarbeiten können. `.bib`, CSL-JSON und gegebenenfalls RIS-Import über einen Literaturmanager sind etablierte Wege. Zotero ist eine sinnvolle **Option**, keine notwendige eigene Cloud und kein bereits beschlossener Pflichtdienst. Metadatenimporte von gelesenen Volltexten unterscheiden; Seitenumfang im Literaturdatensatz ist nicht die Belegseite einer Aussage.

Die [EBSCO-Standardlizenz](https://legal.ebsco.com/license-agreement) enthält eine KI-Verarbeitungsbeschränkung. Ein normaler FOM-VPN-Zugang belegt deshalb keine Erlaubnis, Datenbankinhalte an einen Agenten zu geben. Die offizielle [AI-Exchange-MCP-Integration](https://developer.ebsco.com/ebscohost-ai-exchange/docs/how-ai-exchange-works) unterscheidet Rechte-gesteuerte Metadaten/Links und zugelassene Antworterzeugung; FOM-Freischaltung und Vertrag sind ungeklärt. Die [Campus-Bedingungen im Datenbankbereich](https://oc-digital.de/node/6195) untersagen insbesondere systematischen automatisierten Download und Weiterverteilung. Kein Login-, VPN-, Scraping- oder Lizenz-Workaround ist Teil des Vorlagenauftrags.

Ein funktionierender Import-/Zitationsablauf kann und soll jetzt fertig werden. Autonome Volltextrecherche im FOM-EBSCO-Zugang darf dadurch nicht als bereits gelöst gelten. Offene/anderweitig erlaubte Quellen, offizielle Exporte und freigegebene APIs bleiben mögliche Zugangswege; Rechte pro Quelle beachten. Abbildungen brauchen neben einem Zitat gegebenenfalls weitere Nutzungsprüfung.

## Abnahmekriterien für die neue Vorlage

Ziel ist eine bereinigte, einfach verwendbare Vorlage: kurze Einrichtung, schnelle nachvollziehbare Vorschau und PDF-Erstellung, Literaturintegration, projektbezogene FOM-Regeln und Agentenarbeit mit gewöhnlichen Dateien. Architektur und Werkzeuge sind frei wählbar; dieser Bericht liefert Kriterien statt einer vorgeschriebenen Schrittfolge.

Ergebnis: ein Standardweg, bearbeitbare synthetische Beispielarbeit, geprüfte PDF, kurze deutsche Anleitung, nachvollziehbare technische Entscheidung und ehrlicher Prüfbericht. Relevante Fehler (fehlender Zitierschlüssel, ungültiger Querverweis, fehlende Grafik) sollen auffallen. Textprüfung und gerenderte Seitenprüfung ergänzen sich. Format-/Zitationsprüfung ist kein automatisches wissenschaftliches Gutachten.

Keine vorhandene Arbeit, Signatur, persönliche Stammdaten, Kursunterlagen, lizenzierte Volltexte oder FOM-Originalleitfäden in Git kopieren. Herkunft/Lizenz etwa übernommener Vorlagenteile klären; bei fehlender Lizenz keine pauschale Neulizenzierung. Aus der alten Arbeit nur den erforderlichen Funktionsbedarf ableiten. Keine automatische Abgabe oder Nachricht an Dritte.

### Primärquellen zum Werkzeugvergleich

- LaTeX: [latexmk](https://ctan.org/pkg/latexmk/), [LaTeX Workshop](https://github.com/James-Yu/LaTeX-Workshop/wiki/Compile), [TinyTeX](https://yihui.org/tinytex/), [Tectonic](https://tectonic-typesetting.github.io/en-US/). TinyTeX ist eine kleinere Distribution, kein Wegfall aller Pakete oder Werkzeuge.
- Typst: [Bibliografie/CSL](https://typst.app/docs/reference/model/bibliography/), [Zitate und supplement](https://typst.app/docs/reference/model/cite/), [Seiteneinrichtung](https://typst.app/docs/guides/page-setup/).
- Quarto: [Typst-Backend einschließlich gebündelter CLI](https://quarto.org/docs/output-formats/typst.html), [Zitation](https://quarto.org/docs/authoring/footnotes-and-citations), [wissenschaftlicher Editorablauf](https://quarto.org/docs/manuscripts/authoring/vscode.html), [PDF-Engines](https://quarto.org/docs/output-formats/pdf-engine).
- Markdown: [Pandoc und Konvertierungsgrenzen](https://pandoc.org/MANUAL.html), [MyST PDF benötigt Satzengine](https://mystmd.org/guide/creating-pdf-documents).
- HTML/CSS: [Vivliostyle CLI](https://docs.vivliostyle.org/en/cli/getting-started/), [Paged.js Querverweise](https://pagedjs.org/en/documentation/-cross-references/), [WeasyPrint Installation, auch Windows-Standalone](https://doc.courtbouillon.org/weasyprint/stable/first_steps.html), [Prince-Lizenz](https://www.princexml.com/purchase/license_faq/).
- Office/Literatur: [Zotero Word/LibreOffice/Docs](https://www.zotero.org/support/word_processor_integration), [Importformate](https://www.zotero.org/support/kb/importing_standardized_formats), [LibreOffice PDF-Export](https://help.libreoffice.org/latest/en-US/text/shared/01/ref_pdf_export_general.html).
- Weitere Satzsysteme: [Asciidoctor PDF/Ruby/Prawn](https://docs.asciidoctor.org/pdf-converter/latest/), [ConTeXt/LuaMetaTeX Originaldokumentation](https://www.pragma-ade.com/overview.htm).

Live-Releasestand am Recherchetag (nur ermittelt, nicht installiert): Typst 0.15.1, Quarto 1.10.19, Tectonic 0.17.0, Vivliostyle CLI 11.4.0. Versionen vor tatsächlicher Einrichtung erneut prüfen und für reproduzierbare Builds festhalten. Downloads/CI-Werkzeuge auf konkrete Versionen beziehungsweise Commit-IDs fixieren; ausführbare Inhaltsdateien nicht ungeprüft starten.
