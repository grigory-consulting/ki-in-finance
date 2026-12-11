





setorder(tx, nameOrig, step, idx)
tx[, orig_n_prev    := seq_len(.N) - 1L, by = nameOrig]
tx[, orig_sum_prev  := shift(cumsum(amount), 1L, fill = 0), by = nameOrig]
tx[, orig_mean_prev := fifelse(orig_n_prev > 0, orig_sum_prev / orig_n_prev, 0)]
tx[, orig_dt_prev   := step - shift(step, 1L), by = nameOrig]

# 2. Empfängerhistorie
setorder(tx, nameDest, step, idx)
tx[, dest_n_prev    := seq_len(.N) - 1L, by = nameDest]
tx[, dest_sum_prev  := shift(cumsum(amount), 1L, fill = 0), by = nameDest]
tx[, dest_mean_prev := fifelse(dest_n_prev > 0, dest_sum_prev / dest_n_prev, 0)]
tx[, dest_dt_prev   := step - shift(step, 1L), by = nameDest]

# 3. Paarhistorie
setorder(tx, nameOrig, nameDest, step, idx)
tx[, pair_n_prev := seq_len(.N) - 1L, by = .(nameOrig, nameDest)]

# 4. Typ-Basislinie: bisheriger Mittelwert je Typ (ohne die aktuelle Zeile)
setorder(tx, type, step, idx)
tx[, type_mean_prev := shift(cumsum(amount) / seq_len(.N), 1L), by = type]


# 5. Kontohistorie über beide Rollen: jedes Konto taucht als Absender ("aus") und Empfänger ("ein") auf
lang <- rbind(tx[, .(konto = nameOrig, step, idx, amount, rolle = "aus")],
              tx[, .(konto = nameDest, step, idx, amount, rolle = "ein")])
setorder(lang, konto, step, idx)
lang[, konto_n_prev  := seq_len(.N) - 1L, by = konto]
lang[, konto_dt_prev := step - shift(step, 1L), by = konto]
lang[, letzter_eingang := shift(fifelse(rolle == "ein", amount, NA_real_), 1L), by = konto]
lang[, letzter_eingang := nafill(letzter_eingang, type = "locf"), by = konto]
tx <- lang[rolle == "aus", .(idx, konto_n_prev, konto_dt_prev, letzter_eingang)][tx, on = "idx"]
tx[, amt_eq_eingang := as.integer(!is.na(letzter_eingang) & abs(amount - letzter_eingang) < 0.005)]

# Abgeleitete Größen und fehlende Werte (keine Historie = großer Abstand, Verhältnis 1)
setorder(tx, step, idx)
tx[, hour := step %% 24L]
tx[, amt_to_orig_mean := fifelse(orig_mean_prev > 0, amount / orig_mean_prev, 1)]
tx[, amt_to_type_mean := fifelse(is.na(type_mean_prev), 1, amount / type_mean_prev)]
tx[, dest_is_merchant := as.integer(substr(nameDest, 1, 1) == "M")]
for (v in c("orig_dt_prev", "dest_dt_prev", "konto_dt_prev")) set(tx, which(is.na(tx[[v]])), v, 9999)
tx[is.na(letzter_eingang), letzter_eingang := 0]
tx[, c("orig_sum_prev", "dest_sum_prev", "type_mean_prev") := NULL]

features <- c("type", "amount", "hour",
              "orig_n_prev", "orig_mean_prev", "orig_dt_prev", "amt_to_orig_mean",
              "dest_n_prev", "dest_mean_prev", "dest_dt_prev", "pair_n_prev",
              "amt_to_type_mean", "dest_is_merchant",
              "konto_n_prev", "konto_dt_prev", "letzter_eingang", "amt_eq_eingang")

# Sichtprüfung an einer Betrugsepisode: TRANSFER auf ein neues Konto, dann CASH_OUT desselben Betrags
mule <- tx[isFraud == 1 & type == "TRANSFER", nameDest][1]
tx[nameOrig == mule | nameDest == mule,
   .(step, type, amount, nameOrig, nameDest, isFraud, dest_n_prev, konto_n_prev, letzter_eingang, amt_eq_eingang)]
