library(tidymodels)   # rsample, recipes, parsnip, workflows, tune, yardstick
library(readxl)
library(probably)     # Kalibrierung: cal_estimate_logistic, cal_apply, cal_plot_breaks
library(xgboost)      # Version 3: xgb.train mit xgb.params, xgboost(x, y)
library(shapviz)      # SHAP: sv_importance, sv_dependence, sv_waterfall
tidymodels_prefer()
sapply(c("tidymodels", "xgboost", "probably", "yardstick", "shapviz"), function(p) 
