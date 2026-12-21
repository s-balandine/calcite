library(shiny)
library(calcite)

# `calcite-flow` only displays the flow item that has `selected` set.
# If no item is selected, the flow selects the *last* item automatically.
# Use `update_calcite()` to change the selected item from the server.

ui <- calcite_shell(
  calcite_shell_panel(
    slot = "panel-end",
    width = "l",

    calcite_flow(
      id = "my_flow",
      calcite_flow_item(
        id = "flow_item_1",
        heading = "Item 1",
        description = "First panel",
        closable = TRUE,
        p("Content for item 1"),
        calcite_button(
          id = "to_item_2",
          slot = "footer-end",
          "Go to item 2"
        )
      ),
      calcite_flow_item(
        id = "flow_item_2",
        heading = "Item 2",
        description = "Second panel",
        closable = TRUE,
        p("Content for item 2"),
        calcite_button(
          id = "to_item_1",
          slot = "footer-end",
          "Go to item 1"
        )
      )
    )
  ),

  calcite_panel(
    heading = "Content",
    h3("Flow Item 1 State"),
    verbatimTextOutput("flow_item_1_output"),

    h3("Flow Item 2 State"),
    verbatimTextOutput("flow_item_2_output")
  )
)

server <- function(input, output, session) {
  output$flow_item_1_output <- renderPrint({
    input$flow_item_1
  })

  output$flow_item_2_output <- renderPrint({
    input$flow_item_2
  })

  # Navigate between items from the server
  observeEvent(input$to_item_2, ignoreInit = TRUE, {
    update_calcite("flow_item_1", selected = FALSE)
    update_calcite("flow_item_2", selected = TRUE)
  })

  observeEvent(input$to_item_1, ignoreInit = TRUE , {
    update_calcite("flow_item_1", selected = TRUE)
    update_calcite("flow_item_2", selected = FALSE)
  })
}

shinyApp(ui, server)
