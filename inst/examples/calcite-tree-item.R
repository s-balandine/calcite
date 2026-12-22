library(shiny)
devtools::load_all()

ui <- calcite_shell(
  calcite_panel(
    heading = "tree-item example",

    calcite_tree_item(
      id = "demo",
      children = "children content",
      actions_end = "actions-end content"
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
