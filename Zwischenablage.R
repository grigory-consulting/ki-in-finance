library(tidymodels)   # rsample, recipes, parsnip, workflows, tune, yardstick
library(readxl)
library(probably)     # Kalibrierung: cal_estimate_logistic, cal_apply, cal_plot_breaks
library(xgboost)      # Version 3: xgb.train mit xgb.params, xgboost(x, y)
library(shapviz)      # SHAP: sv_importance, sv_dependence, sv_waterfall
tidymodels_prefer()
sapply(c("tidymodels", "xgboost", "probably", "yardstick", "shapviz"), function(p) 



  d <- raw |>
  rename(ausfall_num = `default payment next month`) |>
  mutate(
    EDUCATION = if_else(EDUCATION %in% c(0, 5, 6), 4, EDUCATION),
    MARRIAGE  = if_else(MARRIAGE == 0, 3, MARRIAGE),
    SEX       = factor(SEX, levels = c(1, 2), labels = c("m", "w")),
    EDUCATION = factor(EDUCATION, levels = 1:4, labels = c("grad", "uni", "oberschule", "sonst")),
    MARRIAGE  = factor(MARRIAGE, levels = 1:3, labels = c("verheiratet", "ledig", "sonst")),
    ausfall   = factor(if_else(ausfall_num == 1, "ja", "nein"), levels = c("ja", "nein"))
  ) |>
  select(-ausfall_num)
d |> count(EDUCATION, name = "n") |> mutate(ausfallquote = round(tapply(d$ausfall == "ja", d$EDUCATION, mean), 3))
