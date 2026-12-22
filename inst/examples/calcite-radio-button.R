library(shiny)
devtools::load_all()

ui <- calcite_shell(
  calcite_panel(
    heading = "radio-button example",

    calcite_radio_button(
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
