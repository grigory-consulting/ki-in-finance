



fit_logit <- fit(wf_logit, train)
tidy(fit_logit) |> arrange(desc(abs(estimate))) |> slice_head(n = 8) |>
  mutate(across(c(estimate, std.error, statistic), ~ round(.x, 3)), p.value = signif(p.value, 2))
