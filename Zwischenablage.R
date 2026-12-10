library(ellmer)

# Liest LLM_API_KEY aus labs/.env, falls er noch nicht gesetzt ist.
if (is.na(Sys.getenv("LLM_API_KEY", unset = NA))) readRenviron(".env")

# Legt einen Chat mit dem OpenAI-Modell an.
chat <- chat_openai(
  model = "gpt-4.1-mini",
  credentials = function() Sys.getenv("LLM_API_KEY")
)

# Sendet eine Frage und gibt die Antwort aus.
chat$chat("Sag Hallo in einem Satz.")


EST/B.EU000A2X2A25.WT
