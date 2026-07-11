library(shiny)
library(mapgl)
library(arcgisutils)
library(arcgislayers)
library(dplyr)
devtools::load_all()

cities <- arc_read(
  "https://services.arcgis.com/P3ePLMYs2RVChkJx/arcgis/rest/services/USA_Major_Cities_/FeatureServer/0"
)

ui <- page_navbar(
  title = "City Services",

  nav_actions = list(
    calcite_action(
      id = "notifications",
      icon = "bell",
      text = "Notifications",
      indicator = TRUE
    ),
    calcite_action(
      id = "help",
      icon = "question",
      text = "Help"
    ),
    calcite_action(
      id = "settings",
      icon = "gear",
      text = "Settings"
    )
  ),

  calcite_shell_panel(
    slot = "panel-start",
    calcite_panel(
      heading = "Controls",
      calcite_block(
        heading = "Filter",
        expanded = TRUE,
        calcite_label(
          "Service type",
          calcite_select(
            id = "service_type",
            label = "Service type",
            calcite_option(label = "Roads", value = "roads"),
            calcite_option(label = "Parks", value = "parks"),
            calcite_option(label = "Transit", value = "transit"),
            calcite_option(label = "Utilities", value = "utilities")
          )
        ),
        calcite_label(
          "Minimum population",
          calcite_slider(
            id = "min_pop",
            min = 0,
            max = 500000,
            value = 0,
            step = 10000
          )
        )
      )
    )
  ),

  calcite_panel(
    heading = "USA Major Cities",
    style = "height: 100%",
    maplibreOutput("map", height = "100%")
  )
)

server <- function(input, output, session) {
  output$map <- renderMaplibre({
    maplibre(style = esri_style("streets", token = auth_user()), bounds = cities) |>
      add_circle_layer(
        id = "cities",
        source = cities,
        circle_color = "#0077cc",
        circle_radius = 4
      )
  })

  observeEvent(input$min_pop, {
    maplibre_proxy("map") |>
      set_filter(
        "cities",
        list(">=", get_column("POPULATION"), input$min_pop$value)
      )
  })
}

shinyApp(ui, server)
