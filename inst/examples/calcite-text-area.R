library(shiny)
devtools::load_all()

ui <- calcite_shell(
  calcite_panel(
    heading = "text-area example",

    calcite_text_area(
      id = "demo",
      label_content = "label-content content",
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
