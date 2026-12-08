= Bildschirmansichten des Prototyps <app-screens>

== Übersicht der Sensoren <app-screens-overview>

@fig-dashboard zeigt die Übersichtsseite des Prototyps mit dem Zustand aller Sensoren.

#figure(
  image(
    "/figures/dashboard.png",
    width: 100%,
    alt: "Synthetische Übersichtsseite mit sechs Sensorkacheln, von denen Sensor S3 als auffällig markiert ist.",
  ),
  caption: [Übersichtsseite des Prototyps (synthetische Ansicht)],
) <fig-dashboard>

== Protokollausschnitt <app-screens-log>

@lst-log zeigt einen Ausschnitt des Protokolls verworfener Werte im Syslog-Format.

#figure(
  ```text
  <12>1 2026-10-14T13:05:00Z gh-pruefdienst plausibility - - - S3 value=41.8 z=3.4 rejected
  <12>1 2026-10-14T13:10:00Z gh-pruefdienst plausibility - - - S3 value=42.6 z=3.1 rejected
  <14>1 2026-10-14T14:00:00Z gh-pruefdienst plausibility - - - run finished checked=72 rejected=2
  ```,
  caption: [Ausschnitt aus dem Protokoll],
) <lst-log>
