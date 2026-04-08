app_ui <- function() {
  fluidPage(
    tags$head(
      tags$link(
        rel = "stylesheet",
        href = "https://fonts.googleapis.com/css2?family=Inter:wght@400;600;700&display=swap"
      ),
      tags$style(
        HTML("
          body {
            background: #eef2f7;
            font-family: \"Inter\", system-ui, -apple-system, \"Segoe UI\", Roboto, Helvetica, Arial, sans-serif;
            font-size: 16px;
            line-height: 1.5;
            -webkit-font-smoothing: antialiased;
          }
          button, .btn { font-family: inherit; }

          .page {
            max-width: 860px;
            margin: 28px auto;
            padding: 0 12px;
          }

          .card {
            background: white;
            border-radius: 12px;
            box-shadow: 0 4px 24px rgba(0, 0, 0, 0.08);
            padding: 24px;
            border: 1px solid #e5e7eb;
          }

          .title { margin-top: 0; }
          .q-meta { color: #6b7280; margin-bottom: 8px; }
          .q-prompt {
            white-space: pre-line;
            font-size: 20px;
            margin-bottom: 16px;
            line-height: 1.35;
          }
          .choice-btn { width: 100%; text-align: left; margin-bottom: 10px; }

          .page.page--flush-top { margin-top: 0; padding-top: 0; }
          .page.page--flush-bottom { margin-bottom: 0; padding-bottom: 0; }

          .quiz-tab-shell {
            background: linear-gradient(180deg, #ffffff 0%, #f8fafc 100%);
            border: 1px solid #e2e8f0;
            border-bottom: none;
            border-radius: 16px 16px 0 0;
            box-shadow: 0 4px 18px rgba(15, 23, 42, 0.07);
            overflow: hidden;
            min-height: 64px;
          }

          .quiz-tab-body {
            display: flex;
            flex-wrap: wrap;
            align-items: center;
            justify-content: flex-end;
            gap: 8px 28px;
            padding: 14px 22px;
          }

          .realtime-feedback-bar {
            display: flex;
            flex-direction: column;
            align-items: flex-end;
            gap: 2px;
          }
          .feedback-indicator {
            font-size:20px;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.08em;
            color: #64748b;
          }
          .feedback-value {
            font-size: 30px;
            font-weight: 700;
            color: #1e3a8a;
            font-variant-numeric: tabular-nums;
          }

          .card.card--under-tab {
            border-radius: 0 0 16px 16px;
            border-top: 1px solid #e2e8f0;
            box-shadow: 0 12px 32px rgba(15, 23, 42, 0.1);
            margin-top: 0;
          }
        ")
      ),
      ga4_ui_head()
    ),
    ga4_message_handler_script(),
    uiOutput("realtime_feedback_bar"),
    uiOutput("main_ui")
  )
}
