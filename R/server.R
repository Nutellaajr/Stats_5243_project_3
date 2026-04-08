app_server <- function(input, output, session) {

  #creating reactive values to store the state of the quiz 
  rv <- reactiveValues(
    started = FALSE,
    show_progress_ui = FALSE,
    index = 1,
    correct_count = 0,
    started_at = NULL,
    analytics_sent = FALSE
  )

  # Timer tick only affects realtime feedback par output, not the full question UI
  elapsed_seconds <- reactive({
    req(rv$started_at)
    invalidateLater(1000, session)
    as.integer(difftime(Sys.time(), rv$started_at, units = "secs"))
  })

  #variable that signals if the user has answered all questions
  is_done <- reactive({
    rv$index > length(questions)
  })

  #on input$start_btn, the quiz starts + randomly assigns the user to version A or B by using show_progress_ui
  observeEvent(input$start_btn, {
    rv$started <- TRUE
    rv$show_progress_ui <- runif(1) < 0.5
    rv$index <- 1
    rv$correct_count <- 0
    rv$started_at <- Sys.time()
    rv$analytics_sent <- FALSE
  })

  # GA4: one browser event per completed quiz (needs GA_MEASUREMENT_ID in env)
  observeEvent(rv$index, {
    n <- length(questions)
    if (rv$index != n + 1L) {
      return()
    }
    if (!isTRUE(rv$started)) {
      return()
    }
    if (isTRUE(rv$analytics_sent)) {
      return()
    }
    rv$analytics_sent <- TRUE
    total_sec <- as.integer(difftime(Sys.time(), rv$started_at, units = "secs"))
    is_a <- isTRUE(rv$show_progress_ui)
    session$sendCustomMessage(
      "quiz_complete_analytics",
      list(
        ga_event_name = if (is_a) "quiz_complete_A" else "quiz_complete_B",
        quiz_version = if (is_a) "A" else "B",
        score_correct = rv$correct_count,
        duration_seconds = total_sec,
        max_score = n
      )
    )
  })

  #for each choice, it checks if the user's answer is correct and increments the correct count
  for (choice in choices) {
    local({
      current_choice <- choice
      observeEvent(input[[paste0("choice_", current_choice)]], {
        req(rv$started)
        if (is_done()) return()

        q <- questions[[rv$index]]
        if (identical(current_choice, q$correct)) {
          rv$correct_count <- rv$correct_count + 1
        }
        rv$index <- rv$index + 1
      }, ignoreInit = TRUE)
    })
  }

  # Real-time feedback only: re-renders on timer ticks, not the whole quiz card
  output$realtime_feedback_bar <- renderUI({
    if (!rv$started || !rv$show_progress_ui || is_done()) {
      return(NULL)
    }
    div(
      class = "page page--flush-bottom",
      div(
        class = "quiz-tab-shell",
        div(
          class = "quiz-tab-body",
          div(
            class = "realtime-feedback-bar",
            span(class = "feedback-indicator", "Time"),
            span(class = "feedback-value", format_mmss(elapsed_seconds()))
          ),
          div(
            class = "realtime-feedback-bar",
            span(class = "feedback-indicator", "Correct"),
            span(
              class = "feedback-value",
              paste0(rv$correct_count, " / ", rv$index - 1)
            )
          )
        )
      )
    )
  })

  #renders the UI based on the state of the quiz  
  output$main_ui <- renderUI({
    if (!rv$started) { # intro screen
      return(
        div(
          class = "page",
          div(
            class = "card",
            h1(class = "title", "Welcome"),
            p(
              "Hi, you will be taken through exactly 20 questions, and we would really appreciate if you go through all of them. Don't worry, it won't take more than 10 minutes of your time!"
            ),
            actionButton("start_btn", "Start", class = "btn btn-primary")
          )
        )
      )
    }

    if (is_done()) { #after user has answered all quesitons, we show the thank you screen
      total_time <- as.integer(difftime(Sys.time(), rv$started_at, units = "secs"))
      return(
        div(
          class = "page",
          div(
            class = "card",
            h1(class = "title", "Thank you!"),
            p("You have completed all 20 questions. We appreciate your time and effort."),
            p(
              style = "color:rgb(23, 42, 185);",
              paste0("Time taken: ", format_mmss(total_time), ".")
            ),
            p(
              style = "color: rgb(23, 42, 185);",
              paste0(
                "You answered ",
                rv$correct_count,
                " out of ",
                length(questions),
                " correctly."
              )
            )
          )
        )
      )
    }

    #if the user has not answered all questions, we show the question card: 
    q <- questions[[rv$index]] #current question 
    choice_buttons <- lapply(choices, function(ch) { #choice buttons (A, B, C, D)
      actionButton(
        inputId = paste0("choice_", ch),
        label = paste0(ch, ". ", q$options[[ch]]),
        class = "choice-btn btn btn-default"
      )
    })

    card_class <- if (rv$show_progress_ui) "card card--under-tab" else "card"
    page_class <- if (rv$show_progress_ui) "page page--flush-top" else "page"

    div(
      class = page_class,
      div(
        class = card_class,
        p(class = "q-meta", paste0("Question ", rv$index, " of ", length(questions))),
        div(class = "q-prompt", q$prompt),
        do.call(tagList, choice_buttons)
      )
    )
  })
}
