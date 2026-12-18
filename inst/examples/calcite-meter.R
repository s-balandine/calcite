library(shiny)
devtools::load_all()

ui <- calcite_shell(
  calcite_panel(
    heading = "Meter Demo",

    # Range meter driven by a slider
    calcite_label(
      "Storage used (range meter)",
      calcite_meter(
        id = "storage_meter",
        label = "Storage used",
        value = 40,
        min = 0,
        max = 100,
        low = 25,
        high = 75,
        fill_type = "range",
        value_label = TRUE,
        value_label_type = "units",
        unit_label = "GB"
      )
    ),

    calcite_slider(
      id = "meter_value",
      value = 40,
      min = 0,
      max = 100,
      step = 5
    ),

    tags$br(),

    # Single fill meter with range labels
    calcite_meter(
      id = "single_meter",
      label = "Days with precipitation",
      value = 120,
      min = 0,
      max = 365,
      fill_type = "single",
      range_labels = TRUE,
      range_label_type = "units",
      value_label = TRUE,
      scale = "l"
    ),

    tags$br(),

    verbatimTextOutput("meter_status")
  )
)

server <- function(input, output, session) {
  # Drive the meter from the slider
  observeEvent(input$meter_value$value, {
    update_calcite("storage_meter", value = input$meter_value$value)
  })

  output$meter_status <- renderPrint({
    input$storage_meter
  })
}

shinyApp(ui, server)
