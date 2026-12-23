test_that(".calcite_icon_for_type maps common extensions", {
  expect_equal(.calcite_icon_for_type("csv"), "file-csv")
  expect_equal(.calcite_icon_for_type(".tsv"), "file-csv")
  expect_equal(.calcite_icon_for_type("txt"), "file-csv")
  expect_equal(.calcite_icon_for_type("text/plain"), "file-csv")
  expect_equal(.calcite_icon_for_type("png"), "image")
  expect_equal(.calcite_icon_for_type("image/png"), "image")
  expect_equal(.calcite_icon_for_type("mp4"), "video")
  expect_equal(.calcite_icon_for_type("mp3"), "audio")
  expect_equal(.calcite_icon_for_type("pdf"), "file-pdf-data")
  expect_equal(.calcite_icon_for_type("zip"), "file-archive")
  expect_equal(.calcite_icon_for_type("geojson"), "file-code")
  expect_equal(.calcite_icon_for_type("json"), "file-code")
  expect_equal(.calcite_icon_for_type("xlsx"), "file-spreadsheet")
  expect_equal(.calcite_icon_for_type("unknown"), "file")
  expect_equal(.calcite_icon_for_type(""), "file")
})

test_that(".calcite_icons_for_accept deduplicates and handles empty", {
  expect_equal(.calcite_icons_for_accept(NULL), character())
  expect_equal(.calcite_icons_for_accept("*"), character())
  expect_equal(
    .calcite_icons_for_accept(c(".csv", ".geojson", ".json", ".xlsx", "png")),
    c("file-csv", "file-code", "file-spreadsheet", "image")
  )
})
