library(shiny)
devtools::load_all()

ui <- calcite_shell(
  calcite_panel(
    heading = "tabs example",

    calcite_tabs(
      id = "demo",
      title_group = "title-group content"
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
