library(shiny)
devtools::load_all()

ui <- calcite_shell(
  calcite_panel(
    heading = "card example",

    calcite_card(
      id = "demo",
      thumbnail = "thumbnail content",
      heading = "heading content",
      description = "description content",
      footer_start = "footer-start content",
      footer_end = "footer-end content"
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
