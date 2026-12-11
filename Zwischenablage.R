


rezept_fit <- extract_recipe(fit_xgb)
X_train <- bake(rezept_fit, new_data = train) |> select(-ausfall, -ID) |> as.matrix()
X_test  <- bake(rezept_fit, new_data = test)  |> select(-ausfall, -ID) |> as.matrix()

# Trainiert dasselbe Modell direkt mit xgboost, Label 1 = Ausfall
booster <- xgb.train(
  params = xgb.params(objective = "binary:logistic", learning_rate = 0.05, max_depth = 3, nthread = 2),
  data   = xgb.DMatrix(X_train, label = as.integer(train$ausfall == "ja")),
  nrounds = 200)

# Prüft, dass es dasselbe Modell ist: AUC wie im Workflow
roc_auc_vec(test$ausfall, predict(booster, X_test))

# Berechnet exakte SHAP-Werte für alle Testkunden
sv <- shapviz(booster, X_pred = X_test)

# Beeswarm: SHAP-Werte je Merkmal über alle Testkunden
sv_importance(sv, kind = "bee", max_display = 12)

# Beitrag von PAY_0 je Wert
sv_dependence(sv, "PAY_0", color_var = NULL)

pd <- predict(booster, X_test)
zeile <- order(pd)[round(0.1 * length(pd))]
test[zeile, c("ID", "LIMIT_BAL", "AGE", "PAY_0", "PAY_2", "BILL_AMT1", "PAY_AMT1", "ausfall")]
sv_waterfall(sv, row_id = zeile, max_display = 10)
