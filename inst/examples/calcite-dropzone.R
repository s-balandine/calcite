library(shiny)
library(calcite)

options(shiny.maxRequestSize = 10 * 1024^2)
options(shiny.autoreload = TRUE)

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
    calcite_dropzone(
      id = "fichier",
      label = "Glissez un fichier ici ou cliquez pour parcourir",
      subtitle = "Fichiers volumineux pris en charge",
      accept = c(".csv", ".tsv", ".txt", ".json")
    ),
    br(),
    uiOutput("resultat_ui")
  )
)

server <- function(input, output, session) {
  # No server helper needed: `input$fichier` is a one-row data frame
  # (name, size, type, path). `path` is the temp file on the server.
  output$resultat_ui <- renderUI({
    req(input$fichier)
    f <- input$fichier
    calcite_card(
      heading = "Fichier reçu",
      description = sprintf(
        "%s (%s octets)",
        f$name,
        format(f$size, big.mark = " ")
      ),
      p(f$path)
    )
  })
}

shinyApp(ui, server)
