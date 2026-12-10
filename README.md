# KI in Finance: Kursumgebung

Kursmaterial für das Seminar „KI in Finance: Analyse, Vorhersage & Risikomanagement“.

Folien zum Mitlesen: <https://grigory-consulting.github.io/ki-in-finance/>

Folien als PDF: <https://grigory-consulting.github.io/ki-in-finance/ki-in-finance-folien.pdf>

Das Archiv `ki-in-finance-ohne-loesungen.zip` liegt im neuesten Release. Es enthält die Übungsfassungen der Labs, Lab 0 (Setup-Check), `labs/install.R`, die Kursdaten, Agenda, Übungsübersicht und die Folien ohne Notes. Lösungen sind nicht enthalten.

## Einrichten

1. Archiv aus dem neuesten Release laden und entpacken. Es entsteht der Ordner `ki-in-finance/`.
2. R 4.3 oder neuer, Positron und die Quarto-Kommandozeile ab 1.4 installieren.
3. Im Ordner `ki-in-finance/labs/`:
   - `Rscript install.R`
   - `.env.example` nach `.env` kopieren (den Schlüssel gibt es zu Kursbeginn)
   - `quarto render lab_0_setup_check.qmd` und die Ampeltabelle prüfen

Die Herkunft und die Nutzungsbedingungen der Daten stehen in `labs/data/README.md`.
