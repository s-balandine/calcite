library(shiny)
devtools::load_all()

ui <- calcite_shell(
  calcite_panel(
    heading = "action-bar example",

    calcite_action_bar(
      id = "demo",
      actions_end = "actions-end content",
      actions_start = "actions-start content",
      expand_tooltip = "expand-tooltip content"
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
