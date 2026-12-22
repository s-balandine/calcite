#' Create a Calcite Dropzone Module
#'
#' Creates a Shiny module that provides a Calcite-styled drag and drop zone for
#' uploading large files, of any type unless `accept` restricts them. Files are
#' transferred in sequential chunks (1 Mo by default) so that they can exceed
#' the standard Shiny upload limit. Progress, retries on network failure and
#' cancellation are handled by the module.
#'
#' @param id Module namespace ID (a character scalar).
#' @param label Text displayed as the main dropzone title.
#' @param subtitle Text displayed under the title.
#' @param accept Optional character vector of accepted file types passed to
#'   the underlying file input (e.g. `c(".csv", ".tsv")` or `c("image/*")`).
#'   When `NULL` (the default) or `"*"`, any file type is accepted.
#'
#' @details
#' ## Shiny Integration
#'
#' `calcite_dropzone_ui()` and `calcite_dropzone_server()` form a Shiny module.
#' The server function returns a reactive value holding a list describing the
#' last uploaded file:
#'
#' - `name` - The filename provided by the browser
#' - `size` - File size in bytes
#' - `datapath` - Path to a temporary file containing the assembled data
#'
#' The temporary file is overwritten on each new upload and is removed from the
#' server when the user cancels the transfer.
#'
#' **Usage in server:**
#' ```r
#' uploaded <- calcite_dropzone_server("my_upload")
#'
#' observeEvent(uploaded(), {
#'   read.csv(uploaded()$datapath)
#' })
#' ```
#'
#' @export
#' @return `calcite_dropzone_ui()` returns an object of class
#'   `calcite_component` (subclass of `shiny.tag`).
#'   `calcite_dropzone_server()` returns a reactive value holding the uploaded
#'   file metadata, or `NULL`.
#' @references [Official Documentation](https://developers.arcgis.com/calcite-design-system/components/)
#' @examples
#' if (interactive()) {
#'   library(shiny)
#'
#'   ui <- calcite_shell(
#'     calcite_panel(
#'       heading = "File Upload",
#'       calcite_dropzone_ui("upload"),
#'       uiOutput("result")
#'     )
#'   )
#'
#'   server <- function(input, output, session) {
#'     files <- calcite_dropzone_server("upload")
#'
#'     output$result <- renderUI({
#'       req(files())
#'       sprintf("%s (%s octets)", files()$name, files()$size)
#'     })
#'   }
#'
#'   shinyApp(ui, server)
#' }
calcite_dropzone_ui <- function(
  id,
  label = "Glissez un fichier volumineux ici ou cliquez pour parcourir",
  subtitle = "Fichiers volumineux découpés automatiquement",
  accept = NULL
) {
  # Validate arguments
  checkmate::assertString(id)
  checkmate::assertString(label, null.ok = TRUE)
  checkmate::assertString(subtitle, null.ok = TRUE)
  checkmate::assertCharacter(accept, null.ok = TRUE)

  ns <- shiny::NS(id)

  dropzone_binding <- htmltools::htmlDependency(
    name = "calcite-dropzone-binding",
    version = calcite_version(),
    src = c(file = system.file("www", package = "calcite")),
    script = "calcite-dropzone.js",
    stylesheet = "calcite-bindings.css"
  )

  # Build an accept attribute value (e.g. ".csv,.tsv" or "image/*")
  accept_str <- if (is.null(accept)) {
    NULL
  } else if (identical(accept, "*")) {
    NULL
  } else {
    paste(accept, collapse = ",")
  }

  zone <- htmltools::div(
    id = ns("dropzone"),
    class = "calcite-dz-zone",
    htmltools::tags$input(
      type = "file",
      style = "display: none;",
      accept = accept_str
    ),
    htmltools::tag("calcite-icon", list(icon = "upload-to", scale = "l")),
    htmltools::tags$p(class = "calcite-dz-title", label),
    htmltools::tags$p(class = "calcite-dz-subtitle", subtitle),
    htmltools::div(
      class = "calcite-dz-progress-area",
      htmltools::tag(
        "calcite-progress",
        list(type = "determinate", value = "0", text = "0 %")
      )
    ),
    htmltools::tag(
      "calcite-button",
      list(
        kind = "danger",
        appearance = "outline",
        scale = "s",
        `icon-start` = "x-circle",
        `data-role` = "cancel",
        style = "display: none; margin-top: 8px;",
        "Annuler le transfert"
      )
    )
  )

  # Validation message following the calcite input pattern: a
  # <calcite-input-message> driven by a `status` ("idle"/"valid"/"invalid")
  # and an `icon`, hidden until the JS reports a state.
  validation <- htmltools::tag(
    "calcite-input-message",
    list(
      id = paste0(ns("dropzone"), "-message"),
      status = "idle",
      icon = "information",
      scale = "s",
      style = "display: none;",
      ""
    )
  )

  res <- htmltools::tagList(
    zone,
    validation,
    dropzone_binding,
    calcite_dependency()
  )
  class(res) <- c("calcite_component", class(res))
  res
}


#' @export
#' @rdname calcite_dropzone_ui
calcite_dropzone_server <- function(id) {
  # Validate arguments
  checkmate::assertString(id)

  shiny::moduleServer(id, function(input, output, session) {
    completed_file <- shiny::reactiveVal(NULL)
    current_temp_path <- shiny::reactiveVal(NULL)
    expected_chunk <- shiny::reactiveVal(0)

    # The JS ack handler listens on "<element id>_ack"
    ack_message <- paste0(session$ns("dropzone"), "_ack")

    # Remove the partial file when the user cancels the transfer
    shiny::observeEvent(input$dropzone_cancel, {
      path <- current_temp_path()
      if (!is.null(path) && file.exists(path)) {
        unlink(path)
      }
      current_temp_path(NULL)
      expected_chunk(0)
    })

    # Receive and write chunks sequentially
    shiny::observeEvent(input$dropzone_chunk, {
      chunk <- input$dropzone_chunk

      if (is.null(chunk)) {
        return()
      }

      if (chunk$chunkIndex == 0) {
        old_path <- current_temp_path()
        if (!is.null(old_path) && file.exists(old_path)) {
          unlink(old_path)
        }

        ext <- tools::file_ext(chunk$name)
        temp_file <- tempfile(fileext = if (ext == "") "" else paste0(".", ext))
        current_temp_path(temp_file)
        expected_chunk(0)
      }

      if (chunk$chunkIndex != expected_chunk()) {
        session$sendCustomMessage(ack_message, list(status = "retry"))
        return()
      }

      write_success <- tryCatch({
        raw_bytes <- base64enc::base64decode(chunk$data)
        con <- file(current_temp_path(), open = "ab")
        on.exit(close(con), add = TRUE)
        writeBin(raw_bytes, con)
        TRUE
      }, error = function(e) {
        FALSE
      })

      if (!write_success) {
        session$sendCustomMessage(ack_message, list(status = "retry"))
        return()
      }

      expected_chunk(expected_chunk() + 1)

      if (isTRUE(chunk$isLast)) {
        completed_file(list(
          name = chunk$name,
          size = chunk$size,
          datapath = current_temp_path()
        ))
        current_temp_path(NULL)
      }

      session$sendCustomMessage(ack_message, list(status = "ok"))
    })

    completed_file
  })
}
