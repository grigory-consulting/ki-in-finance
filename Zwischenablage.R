grid <- expand.grid(tree_depth=c(3,6), learn_rate=c(0.05, 0.1))


search <- tune_grid(wf_xgb, resamples = folds, grid = grid , metric_set(roc_auc, brier_class),
  control = control_grid(save_pred = TRUE) ) # 3*4 = 12 Trainings 
