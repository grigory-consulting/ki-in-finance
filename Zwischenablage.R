Aufgabe 3: US-Treasury-Kurven und Bundesbank-Zinsstruktur

3a: Fünf Jahresdateien zusammenführen und Lücken zählen

Lesen Sie die fünf Dateien data/marktdaten/ust_daily-par-yield-curve_2022.csv bis _2026.csv ein und führen Sie sie mit rbindlist(fill = TRUE) zur Tabelle ust zusammen (1.189 Zeilen). Beachten Sie: Das Datum steht im US-Format MM/DD/YYYY, und ab 2025 gibt es eine zusätzliche Spalte „1.5 Month". Zählen Sie die Fehlwerte je Jahr und Spalte in einer Tabelle fehl (nur Einträge größer null) und unterscheiden Sie dabei zwei Ursachen: leere Zellen in der Datei und Spalten, die in der Datei gar nicht vorkommen. Erwartung: 2022 hat 199 leere Zellen in „4 Mo", 2025 hat 31 in „1.5 Month".
