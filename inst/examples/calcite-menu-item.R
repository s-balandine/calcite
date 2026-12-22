library(shiny)
devtools::load_all()

ui <- calcite_shell(
  calcite_panel(
    heading = "menu-item example",

    calcite_menu_item(
      id = "demo",
      submenu_item = "submenu-item content"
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
