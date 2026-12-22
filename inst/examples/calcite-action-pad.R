library(shiny)
devtools::load_all()

ui <- calcite_shell(
  calcite_panel(
    heading = "action-pad example",

    calcite_action_pad(
      id = "demo",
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
