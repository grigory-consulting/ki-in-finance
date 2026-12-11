bind_rows(oof_logit |> mutate(modell = "Logit"), oof_xgb |> mutate(modell = "XGBoost")) |>
  group_by(modell) |>
  metric_set(roc_auc, pr_auc, brier_class)(truth = ausfall, .pred_ja)




bind_rows(augment(fit_logit, test) |> mutate(modell = "Logit"),
          augment(fit_xgb, test)   |> mutate(modell = "XGBoost")) |>
  group_by(modell) |>
  metric_set(roc_auc, brier_class)(truth = ausfall, .pred_ja)

