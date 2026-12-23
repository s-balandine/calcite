# Optional visual (pixel) tests for calcite_dropzone() states.
# Skipped unless chromote + magick are installed, NOT_CRAN is true and the
# calcite CDN is reachable.

# Compare a generated screenshot to a reference image. Missing reference is
# created (snapshot-style) and the test is skipped. `tolerance` is the max
# allowed normalised pixel distortion (0 = identical).
expect_dropzone_screenshot <- function(state, tolerance = 0.02) {
  # Reference images live OUTSIDE _snaps so testthat's snapshot cleanup does
  # not delete them (they are managed here, not via expect_snapshot()).
  ref_dir <- test_path("dropzone-images")
  dir.create(ref_dir, showWarnings = FALSE, recursive = TRUE)
  ref_file <- file.path(ref_dir, paste0(state, ".png"))

  png_bytes <- tryCatch(dropzone_screenshot_png(state), error = function(e) NULL)
  if (is.null(png_bytes)) {
    skip("could not render screenshot (no network / chromote)")
  }

  if (!file.exists(ref_file)) {
    writeBin(png_bytes, ref_file)
    skip("reference image created; re-run to compare")
  }

  ref <- magick::image_read(ref_file)
  got <- magick::image_read(png_bytes)

  # Normalise sizes so a small viewport difference does not fail everything.
  got <- magick::image_resize(got, magick::geometry_size_pixels(
    magick::image_info(ref)$width, magick::image_info(ref)$height
  ))

  dist <- attr(magick::image_compare(ref, got, metric = "AE"), "distortion")
  expect_lt(dist, tolerance)
}

test_that("dropzone screenshot - valid state matches reference", {
  skip_if_not(dropzone_can_screenshot())
  expect_dropzone_screenshot("valid")
})

test_that("dropzone screenshot - invalid state matches reference", {
  skip_if_not(dropzone_can_screenshot())
  expect_dropzone_screenshot("invalid")
})

test_that("dropzone screenshot - uploading state matches reference", {
  skip_if_not(dropzone_can_screenshot())
  expect_dropzone_screenshot("uploading")
})
