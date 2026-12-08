#import "/template/lib.typ": caption-source

= Grundlagen der Plausibilitätsprüfung <sec-background>

== Messdaten und Plausibilität <sec-plausibility>

Ein Messwert gilt als plausibel, wenn er mit dem physikalisch möglichen Wertebereich und dem bisherigen Verlauf der Messreihe vereinbar ist#footnote[Vgl. @mustermann2021grundlagen[S.~23--25].]. Mustermann unterscheidet dabei harte Grenzen, etwa eine Bodenfeuchte über 100~%, von statistischen Regeln, die ungewöhnliche Abweichungen vom Mittelwert erkennen.#footnote[Vgl. @mustermann2024plausibilitaet[S.~52].] Für kleine Messnetze empfiehlt sie, mit einer einfachen Regel zu beginnen:

#quote(block: true)[
  „Eine nachvollziehbare einfache Regel ist in kleinen Messnetzen einer komplexen, schwer erklärbaren Regel vorzuziehen.“#footnote[@mustermann2024plausibilitaet[S.~58].]
]

Statistische Verfahren der Ausreißererkennung setzen voraus, dass die Messreihe innerhalb eines Zeitfensters annähernd stationär ist#footnote[Vgl. @beispiel2023ausreisser[S.~104].]. Diese Annahme ist für Gewächshäuser nur abschnittsweise erfüllt, weil Lüftung und Bewässerung den Verlauf sprunghaft verändern.#footnote[Die Bewässerungszeiten sind im synthetischen Datensatz deshalb als bekannte Ereignisse hinterlegt und werden bei der Prüfung ausgeklammert.] Für die Speicherung der Messreihen eignen sich zeilenorientierte Textformate wie @csv, solange die Datenmengen gering bleiben#footnote[Vgl. @alpha2022speicherformate[S.~12].].

== Protokollierung verworfener Werte <sec-logging>

Damit verworfene Werte nachvollziehbar bleiben, protokolliert der Prototyp jede Entscheidung. Als Grundlage dient der Syslog-Standard @rfc~5424, der jeder Meldung einen Schweregrad zuordnet#footnote[Vgl. @gerhards2009syslog[Abschn.~6.2.1].]. @tab-severity zeigt die Schweregrade, von denen der Prototyp nur einen Teil verwendet.

#figure(
  table(
    columns: (auto, auto, 1fr),
    align: (center, left, left),
    table.header[*Code*][*Schweregrad*][*Verwendung im Prototyp*],
    [0], [Emergency], [–],
    [1], [Alert], [–],
    [2], [Critical], [–],
    [3], [Error], [Sensor liefert über längere Zeit keine Werte],
    [4], [Warning], [Messwert als unplausibel verworfen],
    [5], [Notice], [–],
    [6], [Informational], [Prüflauf abgeschlossen],
    [7], [Debug], [Einzelwerte während der Entwicklung],
  ),
  caption: [Schweregrade nach RFC~5424 und ihre Verwendung #caption-source[In Anlehnung an @gerhards2009syslog[Abschn.~6.2.1].]],
) <tab-severity>

Die Codes und Bezeichnungen der ersten beiden Spalten stammen aus dem Standard; die dritte Spalte beschreibt die eigene Zuordnung im Prototyp.
