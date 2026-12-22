library(shiny)
devtools::load_all()

ui <- calcite_shell(
  calcite_panel(
    heading = "swatch example",

    calcite_swatch(
      id = "demo",
      image = "image content"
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
