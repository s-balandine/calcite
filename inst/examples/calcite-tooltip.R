library(shiny)
devtools::load_all()

ui <- calcite_shell(
  calcite_panel(
    heading = "tooltip example",

    calcite_tooltip(
      id = "demo",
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
