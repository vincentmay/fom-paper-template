#import "@preview/lilaq:0.6.0" as lq
#import "@preview/timeliney:0.4.0"
#import "@preview/zero:0.7.1": num, set-num

// German decimal comma for `num` and for chart axes (lilaq formats with zero).
#set-num(decimal-separator: ",")
#let percent(x) = num(x, round: (mode: "places", precision: 2, pad: true))

= Umsetzung des Prototyps <sec-implementation>

== Projektplanung <sec-planning>

Die Arbeit ist in drei @wp:pl gegliedert. @tab-wp1 beschreibt exemplarisch das erste @wp, @fig-gantt zeigt die zeitliche Planung aller Pakete.

#figure(
  table(
    columns: (auto, 1fr, auto, 1fr),
    [*AP-Nr.*], [1], [*Dauer*], [10 Tage],
    [*Start*], [05.10.2026], [*Ende*], [16.10.2026],
    [*Beteiligte*], table.cell(colspan: 3)[Erika Musterfrau],
    [*Ergebnis*],
    table.cell(
      colspan: 3,
    )[Anforderungen, Prüfregel und Testdatensatz sind festgelegt.],
  ),
  caption: [Arbeitspaket 1 – Analyse und Datenmodell],
) <tab-wp1>

#figure(
  timeliney.timeline(
    show-grid: true,
    {
      import timeliney: *
      headerline(..range(41, 49).map(w => group(([KW #w], 1))))
      taskgroup(title: [*AP 1 Analyse*], {
        task("Anforderungen", (0, 1), style: (stroke: 3pt + luma(90)))
        task("Testdaten erzeugen", (1, 2), style: (stroke: 3pt + luma(90)))
      })
      taskgroup(title: [*AP 2 Umsetzung*], {
        task("Prüfdienst", (2, 4), style: (stroke: 3pt + luma(90)))
        task("Protokollierung", (3, 5), style: (stroke: 3pt + luma(90)))
      })
      taskgroup(title: [*AP 3 Auswertung*], {
        task("Messreihe auswerten", (5, 6.5), style: (stroke: 3pt + luma(90)))
        task("Bericht", (5.5, 8), style: (stroke: 3pt + luma(90)))
      })
      let dashed = (stroke: (dash: "dashed"))
      milestone(at: 2, style: dashed)[*M1* Datenmodell]
      milestone(at: 6.5, style: dashed)[*M2* Ergebnisse]
    },
  ),
  caption: [Zeitplan der Arbeitspakete in Kalenderwochen 2026],
) <fig-gantt>

== Architektur <sec-architecture>

Der Prototyp besteht aus einem Prüfdienst zwischen Nachrichtenbroker und Datenbank (@fig-architecture). Die Sensoren senden ihre Werte alle fünf Minuten an den Broker; der Prüfdienst übernimmt jeden Wert, entscheidet über seine Plausibilität und schreibt ihn entweder in die Messdatenbank oder in das Protokoll.

#figure(
  image(
    "/figures/architecture.svg",
    width: 100%,
    alt: "Datenfluss von sechs Sensoren über einen MQTT-Broker zum Prüfdienst, der plausible Werte in die Messdatenbank und verworfene Werte in das Protokoll schreibt.",
  ),
  caption: [Datenfluss im Prototyp],
) <fig-architecture>

== Prüfregel <sec-rule>

Für jeden neuen Messwert $x_i$ eines Sensors berechnet der Prüfdienst den $z$-Wert gegenüber den letzten $n$ Werten des Sensors mit dem Mittelwert $macron(x)$ und der Standardabweichung $s$:

$ z_i = (x_i - macron(x)) / s . $ <eq-z>

Ein Wert gilt als unplausibel, wenn $|z_i| > k$ gilt. Wie von Beispiel und Muster vorgeschlagen#footnote[Vgl. @beispiel2023ausreisser[S.~107].], wird $k = 3$ gewählt und das Fenster auf $n = 12$ Werte, also eine Stunde, begrenzt. @alg-rule beschreibt die Prüfung als Pseudocode; zeigt eine Messreihe innerhalb des Fensters keine Streuung, gilt nur ein unveränderter Wert als plausibel (Zeile~6).

#figure(
  kind: "algorithm",
  ```
  Plausibel(x, Fenster, k)
    wenn Fenster weniger als zwei Werte enthält
      gib wahr zurück
    s ← Standardabweichung(Fenster)
    wenn s = 0
      gib (x = letzter Wert des Fensters) zurück
    z ← (x − Mittelwert(Fenster)) / s
    gib |z| ≤ k zurück
  ```,
  caption: [Plausibilitätsprüfung eines Messwerts],
) <alg-rule>

@lst-rule zeigt die Umsetzung von @eq-z in Python.

#figure(
  raw(read("/code/plausibility.py").trim(), lang: "python", block: true),
  caption: [Prüfregel des Prototyps in Python],
) <lst-rule>

== Auswertung der Messreihe <sec-evaluation>

Ausgewertet wird eine synthetische Messreihe über 30 Tage mit 288 Werten pro Sensor und Tag. @tab-rejections fasst die verworfenen Werte je Sensor zusammen; @fig-rejections stellt die Anteile grafisch dar.

#let rows = csv("/data/rejections.csv", row-type: dictionary)
#let share(row) = 100 * int(row.rejected) / int(row.measurements)

#figure(
  table(
    columns: 5,
    align: (left, left, right, right, right),
    table.header[*Sensor*][*Standort*][*Messwerte*][*Verworfen*][*Anteil in %*],
    ..rows
      .map(r => (
        r.sensor,
        r.location,
        r.measurements,
        r.rejected,
        percent(share(r)),
      ))
      .flatten(),
  ),
  caption: [Verworfene Messwerte je Sensor über 30 Tage],
) <tab-rejections>

#figure(
  lq.diagram(
    width: 11cm,
    height: 5.5cm,
    xaxis: (ticks: rows.map(r => r.sensor).enumerate(), subticks: none),
    ylabel: [Anteil verworfen in %],
    lq.bar(range(rows.len()), rows.map(share), fill: luma(120)),
  ),
  caption: [Anteil verworfener Messwerte je Sensor],
) <fig-rejections>

Sensor S3 am Gewächshausdach fällt mit einem Anteil von #percent(share(rows.at(2)))~% deutlich auf. Im synthetischen Datensatz ist dieser Sensor direkter Sonneneinstrahlung ausgesetzt, sodass schnelle Temperatursprünge die Regel auslösen. Hier ist zu prüfen, ob die Regel für diesen Standort ein längeres Fenster benötigt.
