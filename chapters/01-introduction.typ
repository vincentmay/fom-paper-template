= Einleitung <sec-introduction>

== Problemstellung und Zielsetzung <sec-problem>

Kleine Messnetze in Gewächshäusern erfassen Temperatur, Luftfeuchte und Bodenfeuchte in festen Intervallen. Einzelne fehlerhafte Messwerte entstehen dabei regelmäßig, etwa durch Funkstörungen oder verschmutzte Sensoren, und verfälschen nachgelagerte Auswertungen#footnote[Vgl. @mustermann2024plausibilitaet[S.~47].]. Eine automatische Plausibilitätsprüfung soll solche Werte erkennen, bevor sie in Berichte einfließen.

Ziel ist ein Prototyp, der eingehende Messwerte über @mqtt empfängt, mit einer einfachen statistischen Regel prüft und verworfene Werte nachvollziehbar protokolliert. Daraus ergibt sich die Forschungsfrage:

#quote(block: true)[
  Welcher Anteil der Messwerte eines synthetischen Messnetzes wird durch eine $z$-Wert-Regel als unplausibel verworfen, und wie verteilen sich diese Werte auf die Sensoren?
]

== Vorgehen <sec-approach>

Das Vorgehen folgt einem konstruktiven Ansatz: Zunächst werden in @sec-background die Grundlagen der Plausibilitätsprüfung und der Protokollierung dargestellt. @sec-implementation beschreibt Planung, Architektur und Umsetzung des Prototyps und wertet eine synthetische Messreihe aus. @sec-conclusion fasst die Ergebnisse zusammen.

Alle Messdaten dieser Arbeit sind synthetisch erzeugt. Rohdaten und Quelltext werden als ZIP-Archiv gemeinsam mit der Arbeit abgegeben, weil flüchtige Quellen und Rohdaten in ihrem nativen Format zu sichern sind#footnote[Vgl. @beispielorg2025archivierung[o.~S.]].
