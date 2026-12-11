bewertung <- data.frame(truth = y_test, rf = p_rf, xgb = p_xgb)
metriken <- rbind(
  data.frame(modell = "Random Forest",
             pr_auc  = pr_auc(bewertung, truth, rf,  event_level = "second")$.estimate,
             roc_auc = roc_auc(bewertung, truth, rf, event_level = "second")$.estimate),
  data.frame(modell = "xgboost",
             pr_auc  = pr_auc(bewertung, truth, xgb,  event_level = "second")$.estimate,
             roc_auc = roc_auc(bewertung, truth, xgb, event_level = "second")$.estimate)
)
metriken

wichtig <- sort(rf$variable.importance, decreasing = TRUE)
ggplot(data.frame(feature = names(wichtig), wert = wichtig), aes(x = reorder(feature, wert), y = wert)) +
  geom_col(fill = farben["blau"]) + coord_flip() +
  labs(x = NULL, y = "Impurity-Wichtigkeit", title = "Random Forest: Wichtigkeit der Features")

