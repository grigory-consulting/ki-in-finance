

library(data.table)
library(ranger)
library(xgboost)
library(yardstick)
library(ggplot2)
library(patchwork)

paysim_datei <- "data/betrug/PS_20174392719_1491204439457_log.csv"
synth_datei  <- "data/betrug/transactions_synth.csv"

if (file.exists(paysim_datei)) {
  tx <- fread(paysim_datei, nrows = 1e6)
  quelle <- "PaySim (Kaggle ealaxi/paysim1), Stichprobe der ersten 1.000.000 Zeilen"
} else {
  if (!file.exists(synth_datei)) source("data/betrug/make_transactions.R", local = new.env())
  tx <- fread(synth_datei)
  quelle <- "synthetischer Transaktionsstrom (data/betrug/transactions_synth.csv, Seed 1)"
}
cat("Genutzte Datenquelle:", quelle, "\n")
cat("Zeilen:", nrow(tx), " Spalten:", ncol(tx), " Steps:", min(tx$step), "bis", max(tx$step), "\n")
tx[, idx := .I]   # ursprüngliche Reihenfolge als Tie-Breaker innerhalb eines Steps
head(tx, 5)
