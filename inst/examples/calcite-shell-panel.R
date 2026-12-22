library(shiny)
devtools::load_all()

ui <- calcite_shell(
  calcite_panel(
    heading = "shell-panel example",

    calcite_shell_panel(
      id = "demo",
      action_bar = "action-bar content"
    ),

    h4("Component state"),
    verbatimTextOutput("state")
  )
)

server <- function(input, output, session) {
  output$state <- renderPrint({
    input$demo
  })
}

shinyApp(ui, server)
