.onLoad <- function(libname, pkgname) {
  # Dedicated input handler used by calcite_dropzone(): the client sends chunk
  # progress / lifecycle events as `"<id>:calcite.dropzone"` inputs, which are
  # routed here with the current Shiny session.
  shiny::registerInputHandler(
    "calcite.dropzone",
    .calcite_dropzone_input_handler,
    force = TRUE
  )
}
