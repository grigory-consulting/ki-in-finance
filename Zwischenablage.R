



fit_logit <- fit(wf_logit, train)
tidy(fit_logit) |> arrange(desc(abs(estimate))) |> slice_head(n = 8) |>
  mutate(across(c(estimate, std.error, statistic), ~ round(.x, 3)), p.value = signif(p.value, 2))




library(scorecard)
# Bereitet Training und Test vor: ohne ID, Ziel als 0/1 mit 1 = Ausfall
dtr <- train |> select(-ID) |> mutate(ausfall = as.integer(ausfall == "ja")) |> as.data.frame()
dte <- test  |> select(-ID) |> mutate(ausfall = as.integer(ausfall == "ja")) |> as.data.frame()
# Teilt jedes Merkmal in Bins und berechnet WoE und IV
bins <- woebin(dtr, y = "ausfall", print_info = FALSE)
# Ersetzt die Rohwerte durch WoE und schätzt die logistische Regression
tr_woe <- woebin_ply(dtr, bins, print_info = FALSE)
te_woe <- woebin_ply(dte, bins, print_info = FALSE)
modell <- glm(ausfall ~ ., family = binomial, data = tr_woe)
karte <- scorecard(bins, modell, points0 = 600, odds0 = 1/19, pdo = 50)
karte$PAY_0
karte$LIMIT_BAL
