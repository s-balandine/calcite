test_that("receiver reassembles chunks in order via writeBin", {
  st <- mock_state(size = 5)
  on.exit(unlink(st$path), add = TRUE)

  r0 <- .calcite_dropzone_receiver(st, mock_rook_req(charToRaw("he"), 0))
  expect_equal(r0$status, 200)
  r1 <- .calcite_dropzone_receiver(st, mock_rook_req(charToRaw("llo"), 1))
  expect_equal(r1$status, 200)

  expect_equal(rawToChar(readBin(st$path, "raw", n = 100)), "hello")
  expect_equal(st$bytes_written, 5)
  expect_equal(st$next_index, 2)
})

test_that("receiver returns 409 with expected index when out of order", {
  st <- mock_state(size = 10)
  on.exit(unlink(st$path), add = TRUE)

  r <- .calcite_dropzone_receiver(st, mock_rook_req(charToRaw("xx"), 3))
  expect_equal(r$status, 409)
  expect_true(grepl('"ok":false', r$content, fixed = TRUE))
  expect_true(grepl('"expected":0', r$content, fixed = TRUE))
})

test_that("receiver rejects non-POST with 405", {
  st <- mock_state(size = 1)
  on.exit(unlink(st$path), add = TRUE)

  req <- mock_rook_req(charToRaw("x"), 0)
  req$REQUEST_METHOD <- "GET"
  r <- .calcite_dropzone_receiver(st, req)
  expect_equal(r$status, 405)
})

test_that("receiver JSON handles sizes beyond 32-bit integer range", {
  st <- mock_state(size = 5e9)
  on.exit(unlink(st$path), add = TRUE)

  r <- .calcite_dropzone_receiver(st, mock_rook_req(charToRaw("hi"), 0))
  expect_equal(r$status, 200)
  expect_true(grepl('"size":5000000000', r$content, fixed = TRUE))
})
