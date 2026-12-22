library(shiny)
devtools::load_all()

ui <- calcite_shell(
  calcite_panel(
    heading = "dialog example",

    calcite_dialog(
      id = "demo",
      custom_content = "custom-content content",
      action_bar = "action-bar content",
      alerts = "alerts content",
      content_bottom = "content-bottom content",
      content_top = "content-top content",
      header_actions_start = "header-actions-start content",
      header_actions_end = "header-actions-end content",
      header_content = "header-content content",
      header_top = "header-top content",
      header_menu_actions = "header-menu-actions content",
      heading = "heading content",
      description = "description content",
      fab = "fab content",
      footer = "footer content",
      footer_end = "footer-end content",
      footer_start = "footer-start content"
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
