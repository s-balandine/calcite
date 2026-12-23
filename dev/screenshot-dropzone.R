# Generate screenshots of the calcite_dropzone() component in each visual state.
#
# Requires: chromote (headless Chrome) and a network connection (calcite
# components/icons are loaded from the CDN, as in the real component).
#
# Usage: Rscript dev/screenshot-dropzone.R
# Output: images/calcite-dropzone-<state>.png

library(chromote)

css <- paste(
  readLines("inst/www/calcite-dropzone.css", warn = FALSE),
  collapse = "\n"
)

calcite_cdn <- "https://js.arcgis.com/calcite-components/5.2.0"

# One HTML page per state. The state classes match what inst/www/calcite-dropzone.js
# toggles at runtime.
html_for_state <- function(state) {
  icons_row <- if (state %in% c("accepted", "rest")) {
    paste0(
      '<div class="calcite-dz-accepted">',
      '<calcite-icon class="calcite-dz-accepted-icon" icon="file-csv" scale="m"></calcite-icon>',
      '<calcite-icon class="calcite-dz-accepted-icon" icon="file-code" scale="m"></calcite-icon>',
      '<calcite-icon class="calcite-dz-accepted-icon" icon="file-spreadsheet" scale="m"></calcite-icon>',
      '<calcite-icon class="calcite-dz-accepted-icon" icon="image" scale="m"></calcite-icon>',
      "</div>"
    )
  } else {
    ""
  }

  icon <- switch(
    state,
    valid = "check-circle",
    invalid = "exclamation-mark-triangle",
    uploading = "file-csv",
    warning = "upload-to",
    "upload-to"
  )

  if (state == "accepted") icon <- "upload-to"

  title <- switch(
    state,
    uploading = "big-data.csv",
    valid = "Importation terminée : big-data.csv",
    invalid = "Échec du transfert",
    warning = "Transfert annulé",
    "Glissez un fichier ici ou cliquez pour parcourir"
  )

  subtitle <- switch(
    state,
    uploading = "Taille : 128.00 Mo",
    valid = "Glissez un nouveau fichier pour remplacer",
    invalid = "Cliquez ou glissez un fichier pour réessayer",
    warning = "Cliquez ou glissez un fichier pour recommencer",
    "Fichiers volumineux pris en charge"
  )

  state_class <- switch(
    state,
    rest = "",
    accepted = "",
    uploading = " dz-uploading",
    valid = " dz-valid",
    invalid = " dz-invalid",
    warning = " dz-warning"
  )

  progress_style <- if (state %in% c("rest", "accepted")) "display: none;" else "display: block;"
  progress_value <- switch(
    state,
    valid = "100",
    invalid = "42",
    warning = "18",
    uploading = "50",
    "0"
  )
  progress_text <- paste0(progress_value, " %")
  cancel_style <- if (state %in% c("uploading", "invalid", "warning")) {
    "display: inline-block; margin-top: 8px;"
  } else {
    "display: none; margin-top: 8px;"
  }

  sprintf(
    '<!doctype html><html><head><meta charset="utf-8">
    <script type="module" src="%s/"></script>
    <style>%s
      body { margin: 0; padding: 24px; background: #ffffff; font-family: "Avenir Next", Avenir, "Helvetica Neue", sans-serif; }
      .shrink { max-width: 650px; margin: 0 auto; }
    </style></head><body><div class="shrink">
    <div id="upload" class="calcite-dz-zone%s">
      <input type="file" style="display: none;">
      <calcite-icon class="calcite-dz-icon" icon="%s" scale="l"></calcite-icon>
      <p class="calcite-dz-title">%s</p>
      <p class="calcite-dz-subtitle">%s</p>
      %s
      <div class="calcite-dz-progress-area" style="%s">
        <calcite-progress type="determinate" value="%s" text="%s"></calcite-progress>
      </div>
      <calcite-button kind="danger" appearance="outline" scale="s" icon-start="x-circle" data-role="cancel" style="%s">Annuler le transfert</calcite-button>
    </div></div></body></html>',
    calcite_cdn, css,
    state_class, icon, title, subtitle, icons_row,
    progress_style, progress_value, progress_text, cancel_style
  )
}

states <- c("rest", "accepted", "uploading", "valid", "invalid", "warning")

b <- ChromoteSession$new()
b$Page$enable()
b$Emulation$setDeviceMetricsOverride(width = 700, height = 420, deviceScaleFactor = 2, mobile = FALSE)

for (st in states) {
  html <- html_for_state(st)
  b$Page$navigate(paste0("data:text/html;charset=utf-8,", utils::URLencode(html, reserved = TRUE)))
  # Wait for calcite components (async web component upgrade) to be defined.
  b$Runtime$evaluate("new Promise(r => { if (!window.customElements) return r(); customElements.whenDefined('calcite-icon').then(r).catch(r); setTimeout(r, 4000); })")
  Sys.sleep(1.5)
  out <- file.path("images", paste0("calcite-dropzone-", st, ".png"))
  shot <- b$Page$captureScreenshot(format = "png")
  writeBin(base64enc::base64decode(shot$data), out)
  message("Wrote ", out)
}

b$close()
message("Done.")
