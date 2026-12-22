library(shiny)
devtools::load_all()

ui <- calcite_shell(
  calcite_panel(
    heading = "radio-button-group example",

    calcite_radio_button_group(
      id = "demo",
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
