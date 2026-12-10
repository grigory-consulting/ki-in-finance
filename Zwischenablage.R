library(data.table)
library(ggplot2)
set.seed(1)
farben <- c(navy = "#183b66", blau = "#2459a6", hell = "#8fb3e3")
theme_set(theme_minimal(base_size = 12))
dateien <- c(
  fx   = "data/marktdaten/ecb_eurofxref-hist.csv",
  yc   = "data/marktdaten/ecb_YC_spot_AAA_1Y-5Y-10Y_from-2015-01-01.csv",
  exr  = "data/formate/ecb_EXR_D.USD.EUR.SP00.A_2025.csv",
  bbk  = "data/marktdaten/bbk_BBSIS_term-structure_federal-securities_10Y_daily_from-2015-01-01.csv",
  mic  = "data/formate/ISO10383_MIC.csv",
  lei  = "data/formate/gleif_lei-record_506700GE1G29325QX363.json",
  pain = "data/iso20022/pain001_beispiel.xml",
  xsd_iso = "data/iso20022/iso20022_pain.001.001.09.xsd"
)
ust_dateien <- sprintf("data/marktdaten/ust_daily-par-yield-curve_%d.csv", 2022:2026)
stopifnot("Dateien fehlen: Arbeitsverzeichnis muss labs/ sein" =
          all(file.exists(c(dateien, ust_dateien))))
dir.create("out", showWarnings = FALSE)



fx <- fread(dateien[["fx"]], na.strings = "N/A")
