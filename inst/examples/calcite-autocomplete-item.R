library(shiny)
devtools::load_all()

ui <- calcite_shell(
  calcite_panel(
    heading = "autocomplete-item example",

    calcite_autocomplete_item(
      id = "demo",
      content_end = "content-end content",
      content_start = "content-start content"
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
