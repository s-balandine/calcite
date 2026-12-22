library(shiny)
devtools::load_all()

ui <- calcite_shell(
  calcite_panel(
    heading = "input-time-picker example",

    calcite_input_time_picker(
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
