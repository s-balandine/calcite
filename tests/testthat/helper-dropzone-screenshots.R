# Screenshot helpers for visual snapshot tests of calcite_dropzone().
#
# These tests are OPTIONAL and skipped unless: chromote + magick installed,
# NOT_CRAN is "true", and the network is reachable (calcite icons come from a
# CDN). They compare a freshly rendered screenshot against the reference images
# in images/calcite-dropzone-<state>.png.

dropzone_can_screenshot <- function() {
  requireNamespace("chromote", quietly = TRUE) &&
    requireNamespace("magick", quietly = TRUE) &&
    identical(Sys.getenv("NOT_CRAN"), "true")
}

# Render one dropzone state with the real package CSS + calcite components and
# return the raw PNG bytes.
dropzone_screenshot_png <- function(state, width = 700, height = 420) {
  css <- paste(
    readLines(system.file("www", "calcite-dropzone.css", package = "calcite"),
              warn = FALSE),
    collapse = "\n"
  )
  cdn <- "https://js.arcgis.com/calcite-components/5.2.0"

  icon <- switch(state, valid = "check-circle",
                 invalid = "exclamation-mark-triangle",
                 uploading = "file-csv", warning = "upload-to", "upload-to")
  title <- switch(state, uploading = "big-data.csv",
                  valid = "Importation terminée : big-data.csv",
                  invalid = "Échec du transfert", warning = "Transfert annulé",
                  "Glissez un fichier ici ou cliquez pour parcourir")
  state_class <- switch(state, uploading = " dz-uploading", valid = " dz-valid",
                        invalid = " dz-invalid", warning = " dz-warning", "")
  value <- switch(state, valid = "100", invalid = "42", warning = "18",
                  uploading = "50", "0")
  progress_style <- if (state %in% c("rest", "accepted")) "display: none;" else "display: block;"

  html <- sprintf(
    '<!doctype html><html><head><meta charset="utf-8">
    <script type="module" src="%s/"></script>
    <style>%s
      body { margin: 0; padding: 24px; background: #ffffff; }
      .shrink { max-width: 650px; margin: 0 auto; }
    </style></head><body><div class="shrink">
    <div id="upload" class="calcite-dz-zone%s">
      <input type="file" style="display: none;">
      <calcite-icon class="calcite-dz-icon" icon="%s" scale="l"></calcite-icon>
      <p class="calcite-dz-title">%s</p>
      <p class="calcite-dz-subtitle">x</p>
      <div class="calcite-dz-progress-area" style="%s">
        <calcite-progress type="determinate" value="%s" text="%s %%"></calcite-progress>
      </div>
      <calcite-button kind="danger" appearance="outline" scale="s" icon-start="x-circle" data-role="cancel" style="display:none; margin-top: 8px;">Annuler le transfert</calcite-button>
    </div></div></body></html>',
    cdn, css, state_class, icon, title, progress_style, value, value
  )

  b <- chromote::ChromoteSession$new()
  on.exit(b$close(), add = TRUE)
  b$Page$enable()
  b$Emulation$setDeviceMetricsOverride(
    width = width, height = height, deviceScaleFactor = 2, mobile = FALSE
  )
  b$Page$navigate(paste0("data:text/html;charset=utf-8,",
                         utils::URLencode(html, reserved = TRUE)))
  b$Runtime$evaluate(paste(
    "new Promise(r => { if (!window.customElements) return r();",
    "customElements.whenDefined('calcite-icon').then(r).catch(r);",
    "setTimeout(r, 4000); })"
  ))
  Sys.sleep(1.5)
  shot <- b$Page$captureScreenshot(format = "png")
  base64enc::base64decode(shot$data)
}
