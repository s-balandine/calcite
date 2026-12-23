# Snapshot tests for the rendered dropzone UI in several configurations/states.
# (The interactive upload states are driven client-side by CSS classes; the
# CSS block below snapshots the styles of those states to guard regressions.)

test_that("dropzone UI - rest state, no accept", {
  expect_snapshot(cat(as.character(calcite_dropzone("upload"))))
})

test_that("dropzone UI - rest state with accepted types (icons row)", {
  el <- calcite_dropzone(
    "upload",
    accept = c(".csv", ".geojson", ".json", ".xlsx", ".png")
  )
  expect_snapshot(cat(as.character(el)))
})

test_that("dropzone UI - custom labels and MIME accept", {
  el <- calcite_dropzone(
    "upload",
    label = "Déposez vos données ici",
    subtitle = "CSV ou images uniquement",
    accept = c("text/csv", "image/*")
  )
  expect_snapshot(cat(as.character(el)))
})

test_that("dropzone CSS - upload states (valid/invalid/warning/uploading)", {
  css <- readLines(
    file.path(system.file("www", package = "calcite"), "calcite-dropzone.css")
  )
  # Snapshot only the state-related rules.
  state_rules <- grep(
    "dz-uploading|dz-valid|dz-invalid|dz-warning|calcite-progress",
    css,
    value = TRUE
  )
  expect_snapshot(cat(state_rules, sep = "\n"))
})
