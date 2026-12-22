library(shiny)
devtools::load_all()

ui <- calcite_shell(
  calcite_panel(
    heading = "autocomplete example",

    calcite_autocomplete(
      id = "demo",
      content_bottom = "content-bottom content",
      content_top = "content-top content",
      label_content = "label-content content"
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
