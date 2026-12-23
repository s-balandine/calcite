#' Create a Calcite Dropzone Component
#'
#' Creates a Calcite-styled drag and drop zone for uploading files, of any type
#' unless `accept` restricts them. Files are split into binary chunks on the
#' client (`File.slice()` + `fetch()`) and POSTed sequentially to a per-session
#' dynamic endpoint, then assembled on disk. Because of this chunking, uploads
#' are **not** limited by `options(shiny.maxRequestSize)`. `input$<id>` is
#' populated with the uploaded file metadata (see Details). Upload progress is
#' displayed by the component itself.
#'
#' `calcite_dropzone()` is a plain component: no Shiny module and no server-side
#' helper are needed. The `id` you give it is used as the Shiny input id, and the
#' dropped/selected file is read from `input$<id>` on the server.
#'
#' @param id Component ID (required for Shiny reactivity). Becomes the Shiny
#'   input id holding the uploaded file.
#' @param label Text displayed as the main dropzone title.
#' @param subtitle Text displayed under the title.
#' @param accept Optional character vector of accepted file types passed to
#'   the underlying file input (e.g. `c(".csv", ".tsv")` or `c("image/*")`).
#'   When `NULL` (the default) or `"*"`, any file type is accepted.
#'
#' @details
#' ## Shiny Integration
#'
#' `input$<id>` is a one-row data frame describing the uploaded file:
#'
#' - `name` - The filename provided by the browser
#' - `size` - File size in bytes
#' - `type` - MIME type
#' - `path` - Path to a temporary file containing the uploaded data
#'
#' The path column is named `path` (not `datapath`) because Shiny reserves
#' `datapath` for its own upload mechanism and rejects custom inputs that expose
#' it.
#'
#' The temporary file is removed when the Shiny session ends.
#'
#' **Usage in server:**
#' ```r
#' observeEvent(input$my_upload, {
#'   read.csv(input$my_upload$path)
#' })
#' ```
#'
#' @export
#' @return `calcite_dropzone()` returns an object of class
#'   `calcite_component` (subclass of `shiny.tag`).
#' @references [Official Documentation](https://developers.arcgis.com/calcite-design-system/components/)
#' @examples
#' if (interactive()) {
#'   library(shiny)
#'
#'   ui <- calcite_shell(
#'     calcite_panel(
#'       heading = "File Upload",
#'       calcite_dropzone("upload"),
#'       uiOutput("result")
#'     )
#'   )
#'
#'   server <- function(input, output, session) {
#'     output$result <- renderUI({
#'       req(input$upload)
#'       sprintf("%s (%s octets)", input$upload$name, input$upload$size)
#'     })
#'   }
#'
#'   shinyApp(ui, server)
#' }
# Map a file extension / MIME type to a Calcite icon name. Mirrors the
# `iconForFile()` logic in inst/www/calcite-dropzone.js.
.calcite_icon_for_type <- function(type) {
  t <- tolower(trimws(sub("^\\.", "", type %||% "")))
  if (!nzchar(t)) return("file")

  if (grepl("^(csv|tsv|txt)$", t) || startsWith(t, "text/")) return("file-csv")
  if (grepl("^(png|jpg|jpeg|gif|bmp|webp|svg|tif|tiff)$", t) ||
      startsWith(t, "image/")) {
    return("image")
  }
  if (grepl("^(mp4|mov|avi|mkv|webm)$", t) || startsWith(t, "video/")) {
    return("video")
  }
  if (grepl("^(mp3|wav|ogg|flac|aac)$", t) || startsWith(t, "audio/")) {
    return("audio")
  }
  if (t == "pdf" || t == "application/pdf") return("file-pdf-data")
  if (grepl("^(zip|gz|tar|rar|7z)$", t)) return("file-archive")
  if (grepl("^(json|geojson|xml|yaml|yml)$", t)) return("file-code")
  if (grepl("^(xlsx|xls|ods)$", t)) return("file-spreadsheet")
  "file"
}

# Deduplicated Calcite icon names for a vector of accepted types.
.calcite_icons_for_accept <- function(accept) {
  if (is.null(accept) || !length(accept) || identical(accept, "*")) {
    return(character())
  }
  unique(vapply(accept, .calcite_icon_for_type, character(1), USE.NAMES = FALSE))
}

calcite_dropzone <- function(
  id,
  label = "Glissez un fichier ici ou cliquez pour parcourir",
  subtitle = "Fichiers volumineux pris en charge",
  accept = NULL
) {
  # Validate arguments
  checkmate::assertString(id)
  checkmate::assertString(label, null.ok = TRUE)
  checkmate::assertString(subtitle, null.ok = TRUE)
  checkmate::assertCharacter(accept, null.ok = TRUE)

  dropzone_binding <- htmltools::htmlDependency(
    name = "calcite-dropzone-binding",
    version = calcite_version(),
    src = c(file = system.file("www", package = "calcite")),
    script = "calcite-dropzone.js",
    stylesheet = "calcite-dropzone.css"
  )

  # Build an accept attribute value (e.g. ".csv,.tsv" or "image/*")
  accept_str <- if (is.null(accept)) {
    NULL
  } else if (identical(accept, "*")) {
    NULL
  } else {
    paste(accept, collapse = ",")
  }

  # Row of Calcite icons for the accepted file types (kepler.gl style). Only
  # shown at rest (hidden during an upload and on the final state).
  icons <- .calcite_icons_for_accept(accept)
  accepted_icons <- if (length(icons)) {
    htmltools::div(
      class = "calcite-dz-accepted",
      lapply(icons, function(ic) {
        htmltools::tag(
          "calcite-icon",
          list(icon = ic, scale = "m", class = "calcite-dz-accepted-icon")
        )
      })
    )
  } else {
    NULL
  }

  zone <- htmltools::div(
    id = id,
    class = "calcite-dz-zone",
    htmltools::tags$input(
      type = "file",
      style = "display: none;",
      accept = accept_str
    ),
    htmltools::tag(
      "calcite-icon",
      list(icon = "upload-to", scale = "l", class = "calcite-dz-icon")
    ),
    htmltools::tags$p(class = "calcite-dz-title", label),
    htmltools::tags$p(class = "calcite-dz-subtitle", subtitle),
    accepted_icons,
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

  res <- htmltools::tagList(
    zone,
    dropzone_binding,
    calcite_dependency()
  )
  class(res) <- c("calcite_component", class(res))
  res
}


# --- Server-side machinery ---------------------------------------------------
#
# `calcite_dropzone()` needs no server helper: on the first "init" event the
# input handler registers a dynamic HTTP endpoint with `session$registerDataObj`
# and sends its URL back to the client. The client then POSTs binary chunks
# (File.slice + fetch) sequentially; the receiver appends them to a temp file
# with writeBin(), and the final "done" event yields the assembled file.

# Per-session upload state lives on `session$userData$calcite_dropzone` (a named
# list keyed by component id). This keeps each Shiny session isolated: state is
# freed automatically when the session ends, and there is no cross-session /
# cross-user confusion.
.calcite_dropzone_store <- function(session, create = FALSE) {
  store <- session$userData$calcite_dropzone
  if (is.null(store) && create) {
    store <- new.env(parent = emptyenv())
    session$userData$calcite_dropzone <- store
  }
  store
}

# A receiver is the `filterFunc` passed to registerDataObj(). `data` is the
# shared state environment; `req` is the httpuv request. It returns an
# httpResponse() with a small JSON body {ok, offset, complete}.
.calcite_dropzone_receiver <- function(state, req) {
  # Only accept POST
  if (!identical(toupper(req$REQUEST_METHOD), "POST")) {
    return(shiny::httpResponse(
      405, "application/json",
      '{"ok":false,"error":"method not allowed"}'
    ))
  }

  # Read the raw binary body (one chunk)
  input <- req$rook.input
  bytes <- raw(0)
  if (!is.null(input)) {
    repeat {
      buf <- input$read(2^16)
      if (!length(buf)) break
      bytes <- c(bytes, buf)
    }
  }

  # Expected chunk index from a query parameter (?index=N). Out-of-order
  # chunks are rejected so the client can retry the same slice.
  index <- suppressWarnings(as.integer(req$HTTP_X_CHUNK_INDEX %||% NA))
  if (is.na(index)) {
    # Fall back to a query string param parsed from PATH_INFO is not available
    # here (Shiny strips it); the client always sends the header.
    index <- state$next_index
  }

  if (index != state$next_index) {
    return(shiny::httpResponse(
      409, "application/json",
      sprintf('{"ok":false,"expected":%.0f,"got":%.0f}', as.numeric(state$next_index), as.numeric(index))
    ))
  }

  # Append the chunk to disk via writeBin()
  ok <- tryCatch({
    con <- file(state$path, open = "ab")
    on.exit(close(con), add = TRUE)
    writeBin(bytes, con)
    TRUE
  }, error = function(e) FALSE)

  if (!ok) {
    return(shiny::httpResponse(
      500, "application/json", '{"ok":false,"error":"write failed"}'
    ))
  }

  state$next_index <- state$next_index + 1L
  state$bytes_written <- state$bytes_written + length(bytes)

  # NOTE: use %.0f (not %d) for the byte counters: they are doubles and can
  # exceed the 32-bit integer range (files > ~2 GiB), where sprintf("%d", ...)
  # errors and would make every chunk fail.
  body <- sprintf(
    '{"ok":true,"index":%.0f,"offset":%.0f,"size":%.0f}',
    as.numeric(index), state$bytes_written, state$size
  )
  shiny::httpResponse(200, "application/json", body)
}

# Input handler for "<id>:calcite.dropzone". `session` is the ShinySession.
.calcite_dropzone_input_handler <- function(value, session, name) {
  id <- name
  action <- value$action %||% ""

  if (identical(action, "init")) {
    store <- .calcite_dropzone_store(session, create = TRUE)

    # Fresh upload state + on-disk temp file
    old <- store[[id]]
    if (!is.null(old) && !is.null(old$path) && file.exists(old$path)) {
      unlink(old$path)
    }

    ext <- tools::file_ext(value$name %||% "")
    path <- tempfile(fileext = if (nzchar(ext)) paste0(".", ext) else "")

    state <- new.env(parent = emptyenv())
    state$id <- id
    state$name <- value$name %||% "file"
    state$size <- as.numeric(value$size %||% 0)
    state$type <- value$type %||% ""
    state$path <- path
    state$next_index <- 0
    state$bytes_written <- 0

    store[[id]] <- state

    # Register the dynamic upload endpoint for this session+id
    url <- session$registerDataObj(
      name = paste0("calcite-dropzone-", id),
      data = state,
      filterFunc = .calcite_dropzone_receiver
    )

    # Send the upload URL back to the client
    session$sendCustomMessage(
      paste0("calcite-dropzone-url-", id),
      list(url = url, chunkSize = 1024 * 1024)
    )

    # Remove temp files when the session ends (once per session)
    if (!isTRUE(session$userData$calcite_dropzone_cleanup)) {
      session$userData$calcite_dropzone_cleanup <- TRUE
      session$onSessionEnded(function() {
        store <- session$userData$calcite_dropzone
        if (is.null(store)) return()
        for (k in ls(store)) {
          st <- store[[k]]
          if (!is.null(st$path) && file.exists(st$path)) unlink(st$path)
          store[[k]] <- NULL
        }
      })
    }

    return(NULL)
  }

  if (identical(action, "done")) {
    store <- .calcite_dropzone_store(session)
    state <- if (is.null(store)) NULL else store[[id]]
    if (is.null(state)) {
      return(NULL)
    }
    # Hand back the assembled file metadata. NOTE: the path column is named
    # `path` (not `datapath`) on purpose: Shiny forbids custom inputs from
    # exposing a `datapath` element unless it wrote the file itself (see
    # `ShinySession$checkFileDatapaths`), so we use a neutral name.
    out <- data.frame(
      name = state$name,
      size = state$bytes_written,
      type = state$type,
      path = state$path,
      stringsAsFactors = FALSE
    )
    return(out)
  }

  if (identical(action, "cancel")) {
    store <- .calcite_dropzone_store(session)
    if (is.null(store)) {
      return(NULL)
    }
    state <- store[[id]]
    if (!is.null(state) && !is.null(state$path) && file.exists(state$path)) {
      unlink(state$path)
    }
    store[[id]] <- NULL
    return(NULL)
  }

  NULL
}

