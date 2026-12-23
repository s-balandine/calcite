test_that("calcite_dropzone returns a calcite_component tagList", {
  el <- calcite_dropzone("upload")
  expect_s3_class(el, "calcite_component")
  html <- as.character(el)
  expect_true(grepl('id="upload"', html, fixed = TRUE))
  expect_true(grepl("calcite-dz-zone", html, fixed = TRUE))
  expect_true(grepl("calcite-dz-title", html, fixed = TRUE))
  expect_true(grepl("calcite-dz-subtitle", html, fixed = TRUE))
})

test_that("calcite_dropzone attaches its own css and js dependencies", {
  el <- calcite_dropzone("upload")
  deps <- htmltools::findDependencies(el)
  dz <- Filter(function(d) identical(d$name, "calcite-dropzone-binding"), deps)
  expect_length(dz, 1)
  expect_true("calcite-dropzone.css" %in% dz[[1]]$stylesheet)
  expect_true("calcite-dropzone.js" %in% dz[[1]]$script)
})

test_that("accepted icons block is rendered when accept is given", {
  el <- calcite_dropzone("u", accept = c(".csv", ".geojson", ".xlsx"))
  html <- as.character(el)
  expect_true(grepl("calcite-dz-accepted", html, fixed = TRUE))
  expect_true(grepl('icon="file-csv"', html, fixed = TRUE))
  expect_true(grepl('icon="file-code"', html, fixed = TRUE))
  expect_true(grepl('icon="file-spreadsheet"', html, fixed = TRUE))
})

test_that("no accepted icons block when accept is NULL or '*'", {
  html_null <- as.character(calcite_dropzone("u"))
  expect_false(grepl("calcite-dz-accepted", html_null, fixed = TRUE))
  html_star <- as.character(calcite_dropzone("u", accept = "*"))
  expect_false(grepl("calcite-dz-accepted", html_star, fixed = TRUE))
})

test_that("accept attribute is passed to the native file input", {
  html <- as.character(calcite_dropzone("u", accept = c(".csv", ".tsv")))
  expect_true(grepl('accept=".csv,.tsv"', html, fixed = TRUE))
})

test_that("calcite_dropzone validates its arguments", {
  expect_error(calcite_dropzone(123))
  expect_error(calcite_dropzone("u", accept = 123))
})
