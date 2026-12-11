


pr_rf  <- as.data.table(pr_curve(bewertung, truth, rf,  event_level = "second"))[, modell := "Random Forest"]
pr_xgb <- as.data.table(pr_curve(bewertung, truth, xgb, event_level = "second"))[, modell := "xgboost"]
pr_beide <- rbind(pr_rf, pr_xgb)

wahl <- pr_rf[recall >= 0.9 & is.finite(.threshold)][which.max(precision)]
schwelle <- wahl$.threshold
cat(sprintf("Schwelle Random Forest: %.3f | Recall %.3f | Precision %.3f\n", schwelle, wahl$recall, wahl$precision))

ggplot(pr_beide, aes(x = recall, y = precision, colour = modell)) +
  geom_path(linewidth = 0.9) +
  geom_point(data = wahl, aes(x = recall, y = precision), colour = farben["navy"], size = 3, inherit.aes = FALSE) +
  geom_hline(yintercept = mean(test$isFraud), linetype = "dotted", colour = farben["grau"]) +
  scale_colour_manual(values = c("Random Forest" = unname(farben["navy"]), "xgboost" = unname(farben["blau"]))) +
  coord_cartesian(ylim = c(0, 1)) +
  labs(title = "Precision-Recall-Kurven auf dem Test", subtitle = "Punkt: gewählte Schwelle (Recall mindestens 0,9); gepunktet: Betrugsanteil",
       colour = NULL) +
  theme(legend.position = "bottom")

bewertung$pred <- factor(as.integer(bewertung$rf >= schwelle), levels = c(0, 1))
km <- conf_mat(bewertung, truth, pred)
km
cat(sprintf("Recall %.3f | Precision %.3f | Fehlalarme je gefundenem Betrugsfall: %.1f\n",
            recall(bewertung, truth, pred, event_level = "second")$.estimate,
            precision(bewertung, truth, pred, event_level = "second")$.estimate,
            km$table["1", "0"] / km$table["1", "1"]))

regel <- test[, .(recall = sum(isFlaggedFraud == 1 & isFraud == 1) / sum(isFraud),
                  precision = sum(isFlaggedFraud == 1 & isFraud == 1) / max(1, sum(isFlaggedFraud == 1)),
                  markiert = sum(isFlaggedFraud == 1))]
cat(sprintf("Geschäftsregel isFlaggedFraud: Recall %.3f | Precision %.3f | markiert %d Transaktionen\n",
            regel$recall, regel$precision, regel$markiert))
