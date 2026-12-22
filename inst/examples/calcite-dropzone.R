library(shiny)
library(calcite)

options(shiny.maxRequestSize = 10 * 1024^2)

ui <- calcite_shell(
  calcite_navigation(
    slot = "header",
    calcite_navigation_logo(
      slot = "logo",
      heading = "Importateur de Fichiers",
      description = "Interface Calcite Design System"
    )
  ),
  div(
    style = "max-width: 650px; margin: 40px auto; padding: 0 20px;",
    calcite_dropzone_ui("fichier"),
    br(),
    uiOutput("resultat_ui")
  )
)

server <- function(input, output, session) {
  fichier <- calcite_dropzone_server("fichier")

  output$resultat_ui <- renderUI({
    req(fichier())
    f <- fichier()
    tagList(
      calcite_notice(
        kind = "success",
        icon = "check-circle",
        open = TRUE,
        div(slot = "title", "Fichier reçu"),
        div(
          slot = "message",
          sprintf(
            "%s (%s octets) enregistré dans %s",
            f$name,
            format(f$size, big.mark = " "),
            f$datapath
          )
        )
      )
    )
  })
}

shinyApp(ui, server)
