library(shiny)
devtools::load_all()

ui <- calcite_shell(
  calcite_panel(
    heading = "input example",

    calcite_input(
      id = "demo",
      action = "action content",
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
