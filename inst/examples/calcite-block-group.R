library(shiny)
devtools::load_all()

ui <- calcite_shell(
  calcite_panel(
    heading = "block-group example",

    calcite_block_group(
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
