library(shiny)

source("R/questions.R", local = TRUE)
source("R/helpers.R", local = TRUE)
source("R/google_analytics.R", local = TRUE)
source("R/ui.R", local = TRUE)
source("R/server.R", local = TRUE)

shinyApp(ui = app_ui(), server = app_server)
