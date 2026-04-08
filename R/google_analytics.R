HARDCODED_GA_MEASUREMENT_ID <- "G-3FSSJWF03W" # e.g. "G-XXXXXXXXXX"

ga4_ui_head <- function() {
  mid <- Sys.getenv("GA_MEASUREMENT_ID", "")
  if (!nzchar(mid)) {
    mid <- HARDCODED_GA_MEASUREMENT_ID
  }
  if (!nzchar(mid)) {
    return(tagList())
  }
  tagList(
    tags$script(async = NA, src = paste0("https://www.googletagmanager.com/gtag/js?id=", mid)),
    tags$script(HTML(sprintf(
      "window.dataLayer=window.dataLayer||[];function gtag(){dataLayer.push(arguments);}gtag('js',new Date());gtag('config','%s');",
      mid
    )))
  )
}

ga4_message_handler_script <- function() {
  tags$script(HTML(
    "Shiny.addCustomMessageHandler('quiz_complete_analytics', function(msg) {
      if (typeof gtag !== 'function') return;
      var name = msg.ga_event_name || 'quiz_complete';
      gtag('event', name, {
        quiz_version: String(msg.quiz_version),
        score_correct: Number(msg.score_correct),
        duration_seconds: Number(msg.duration_seconds),
        max_score: Number(msg.max_score)
      });
    });"
  ))
}
